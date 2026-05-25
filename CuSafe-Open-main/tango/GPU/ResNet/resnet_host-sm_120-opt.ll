; ModuleID = './resnet_host-sm_120.ll'
source_filename = "resnet_host.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21executeFirstLayerCUDAPfS_S_S_iiiiiii(ptr noundef readnone captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #0 !dbg !11 {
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
  %12 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %13 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %14 = add i32 %13, %12, !dbg !15
  %15 = add i32 %cusan_tid_x, %14, !dbg !15
  %16 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %17 = mul i32 %cusan_blk_z, %16, !dbg !15
  %18 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %19 = add i32 %18, %17, !dbg !15
  %20 = add i32 %cusan_blk_x, %19, !dbg !15
  %21 = mul i32 %20, %blockSize, !dbg !15
  %22 = add i32 %15, %21, !dbg !15
  %cusan_epochIdx = urem i32 %22, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %23 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %23, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid114 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid114, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %11
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !20
  %26 = mul i32 %10, %25, !dbg !23
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !24
  %28 = mul i32 %10, %27, !dbg !27
  %29 = icmp slt i32 %26, %7, !dbg !28
  %30 = icmp slt i32 %28, %8
  %31 = and i1 %29, %30, !dbg !29
  br i1 %31, label %32, label %.loopexit11, !dbg !29

32:                                               ; preds = %mem.cont
  %33 = add nsw i32 %26, %10
  %34 = icmp sgt i32 %10, 0, !dbg !30
  br i1 %34, label %35, label %.loopexit11, !dbg !31

35:                                               ; preds = %32
  %36 = mul i32 %6, 3
  %37 = add nsw i32 %28, %10
  %38 = sub nsw i32 %8, %5
  %39 = sub nsw i32 %7, %5
  %40 = mul nuw nsw i32 %24, 147
  %41 = add nuw i32 %40, 49, !dbg !31
  %42 = add nuw i32 %40, 98, !dbg !31
  %43 = mul nsw i32 %7, %24
  br label %44, !dbg !31

44:                                               ; preds = %64, %35
  %45 = phi i32 [ %26, %35 ], [ %65, %64 ]
  %46 = mul nsw i32 %45, %4, !dbg !32
  %47 = sub nsw i32 %46, %5, !dbg !33
  %48 = mul i32 %47, %36, !dbg !34
  %49 = tail call i32 @llvm.smax.i32(i32 %48, i32 0), !dbg !35
  %50 = icmp slt i32 %46, %5
  %51 = sub nsw i32 %5, %46
  %52 = sub nsw i32 7, %51
  %53 = mul nsw i32 %51, 7
  %54 = select i1 %50, i32 %53, i32 0
  %55 = select i1 %50, i32 %52, i32 7
  %56 = icmp sgt i32 %45, %39
  %57 = add i32 %54, %40, !dbg !36
  %58 = add nuw i32 %49, 1
  %59 = add i32 %41, %54
  %60 = add nuw i32 %49, 2
  %61 = add i32 %42, %54
  %62 = add i32 %45, %43
  %63 = mul i32 %62, %8
  br label %67, !dbg !36

64:                                               ; preds = %mem.cont128
  %65 = add nsw i32 %45, 1, !dbg !37
  %66 = icmp slt i32 %65, %33, !dbg !30
  br i1 %66, label %44, label %.loopexit11.loopexit, !dbg !31, !llvm.loop !38

67:                                               ; preds = %mem.cont128, %44
  %68 = phi i32 [ %28, %44 ], [ %111, %mem.cont128 ]
  %69 = mul nsw i32 %68, %4, !dbg !41
  %70 = sub nsw i32 %69, %5, !dbg !42
  %71 = mul nsw i32 %70, 3, !dbg !43
  %72 = tail call i32 @llvm.smax.i32(i32 %71, i32 0), !dbg !44
  %73 = icmp slt i32 %69, %5, !dbg !45
  %74 = sub nsw i32 %5, %69, !dbg !45
  %75 = sub nsw i32 7, %74, !dbg !45
  %76 = select i1 %73, i32 %74, i32 0, !dbg !45
  %77 = select i1 %73, i32 %75, i32 7, !dbg !45
  %78 = icmp sgt i32 %68, %38, !dbg !46
  br i1 %78, label %79, label %82, !dbg !46

79:                                               ; preds = %67
  %80 = udiv i32 %72, 3, !dbg !47
  %81 = sub nsw i32 %6, %80, !dbg !48
  br label %82, !dbg !49

82:                                               ; preds = %79, %67
  %83 = phi i32 [ %81, %79 ], [ %77, %67 ], !dbg !50
  br i1 %56, label %84, label %87, !dbg !51

84:                                               ; preds = %82
  %85 = sdiv i32 %49, %36, !dbg !52
  %86 = sub nsw i32 %6, %85, !dbg !53
  br label %87, !dbg !54

87:                                               ; preds = %84, %82
  %88 = phi i32 [ %86, %84 ], [ %55, %82 ], !dbg !50
  %89 = icmp sgt i32 %88, 0, !dbg !55
  br i1 %89, label %90, label %.loopexit10, !dbg !56

90:                                               ; preds = %87
  %91 = icmp sgt i32 %83, 0
  %92 = add nuw i32 %72, %49
  %93 = add i32 %57, %76
  %94 = add nuw i32 %58, %72
  %95 = add i32 %59, %76
  %96 = add i32 %60, %72
  %97 = add i32 %61, %76
  br label %98, !dbg !56

98:                                               ; preds = %.loopexit, %90
  %99 = phi i32 [ 0, %90 ], [ %114, %.loopexit ]
  %100 = phi float [ 0.000000e+00, %90 ], [ %113, %.loopexit ]
  br i1 %91, label %101, label %.loopexit, !dbg !57

101:                                              ; preds = %98
  %102 = mul nsw i32 %99, %6
  %103 = mul nuw nsw i32 %99, 7
  %104 = add i32 %93, %103
  %105 = add i32 %95, %103
  %106 = add i32 %97, %103
  br label %116, !dbg !57

.loopexit10.loopexit:                             ; preds = %.loopexit
  br label %.loopexit10, !dbg !58

.loopexit10:                                      ; preds = %.loopexit10.loopexit, %87
  %107 = phi float [ 0.000000e+00, %87 ], [ %113, %.loopexit10.loopexit ], !dbg !59
  %108 = add nsw i32 %68, %63, !dbg !58
  %109 = sext i32 %108 to i64, !dbg !60
  %110 = getelementptr inbounds float, ptr %3, i64 %109, !dbg !60
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !61
  %cusan_gepPtrInt = ptrtoint ptr %110 to i64, !dbg !61
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !61
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !61
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !61
  %cusan_dynOff17 = add i64 %cusan_dynOff, 41, !dbg !61
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff17, !dbg !61
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !61
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !61
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !61
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !61
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !61
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !61
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !61
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !61
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !61
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !61
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !61
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !61
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !61
  %cusan_isLocalShifted115 = lshr i64 %cusan_ptrInt, 48, !dbg !61
  %cusan_isLocal116 = and i64 %cusan_isLocalShifted115, 1, !dbg !61
  %cusan_dynOff117 = mul i64 %cusan_isLocal116, 8, !dbg !61
  %cusan_dynOff118 = add i64 %cusan_dynOff117, 41, !dbg !61
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !61
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !61
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !61
  %cusan_isLocali1 = trunc i64 %cusan_isLocal116 to i1, !dbg !61
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !61
  %cusan_tagPart119 = lshr i64 %cusan_ptrInt, %cusan_dynOff118, !dbg !61
  %cusan_tag120 = and i64 %cusan_tagPart119, 63, !dbg !61
  %cusan_alignMask = shl i64 8, %cusan_tag120, !dbg !61
  %cusan_alignMask121 = sub i64 %cusan_alignMask, 1, !dbg !61
  %cusan_alignMask122 = xor i64 %cusan_alignMask121, -1, !dbg !61
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask122, !dbg !61
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !61
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !61
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !61
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !61
  %cusan_isInvalid123 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !61
  %cusan_accessOff124 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !61
  %cusan_isInvalidLeft125 = icmp slt i64 %cusan_accessOff124, 8, !dbg !61
  %cusan_isInvalid126 = or i1 %cusan_isInvalid123, %cusan_isInvalidLeft125, !dbg !61
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid126, %cusan_isInvalidPtr, !dbg !61
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !61
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn127, label %mem.cont128, !dbg !61, !prof !19

mem.cont128:                                      ; preds = %cusan_warn127, %.loopexit10
  store float %107, ptr %cusan_rawPtr, align 4, !dbg !61, !tbaa !62, !cusan_instrumented !14
  %111 = add nsw i32 %68, 1, !dbg !66
  %112 = icmp slt i32 %111, %37, !dbg !67
  br i1 %112, label %67, label %64, !dbg !36, !llvm.loop !68

.loopexit.loopexit:                               ; preds = %mem.cont314
  br label %.loopexit, !dbg !70

.loopexit:                                        ; preds = %.loopexit.loopexit, %98
  %113 = phi float [ %100, %98 ], [ %150, %.loopexit.loopexit ], !dbg !50
  %114 = add nuw nsw i32 %99, 1, !dbg !70
  %115 = icmp eq i32 %114, %88, !dbg !55
  br i1 %115, label %.loopexit10.loopexit, label %98, !dbg !56, !llvm.loop !71

116:                                              ; preds = %mem.cont314, %101
  %117 = phi i32 [ 0, %101 ], [ %151, %mem.cont314 ]
  %118 = phi float [ %100, %101 ], [ %150, %mem.cont314 ]
  %119 = add i32 %117, %102, !dbg !73
  %120 = mul i32 %119, 3, !dbg !73
  %121 = add i32 %92, %120, !dbg !74
  %122 = sext i32 %121 to i64, !dbg !75
  %123 = getelementptr inbounds float, ptr %1, i64 %122, !dbg !75
  %cusan_origPtrInt18 = ptrtoint ptr %1 to i64, !dbg !75
  %cusan_gepPtrInt19 = ptrtoint ptr %123 to i64, !dbg !75
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !75
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !75
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !75
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !75
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !75
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !75
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !75
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !75
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !75
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !75
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !75
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !75
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !75
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !75
  %cusan_ptrInt129 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !75
  %cusan_isInvalidPtr130 = icmp uge i64 %cusan_ptrInt129, -9223372036854775808, !dbg !75
  %cusan_rawPtrInt131 = and i64 %cusan_ptrInt129, -1152640029630136321, !dbg !75
  %cusan_rawPtr132 = inttoptr i64 %cusan_rawPtrInt131 to ptr, !dbg !75
  %cusan_isLocalShifted133 = lshr i64 %cusan_ptrInt129, 48, !dbg !75
  %cusan_isLocal134 = and i64 %cusan_isLocalShifted133, 1, !dbg !75
  %cusan_dynOff135 = mul i64 %cusan_isLocal134, 8, !dbg !75
  %cusan_dynOff136 = add i64 %cusan_dynOff135, 41, !dbg !75
  %cusan_ptrEpoch137 = lshr i64 %cusan_ptrInt129, 54, !dbg !75
  %cusan_ptrEpochCast138 = trunc i64 %cusan_ptrEpoch137 to i8, !dbg !75
  %cusan_isEpochInvalid139 = icmp ugt i8 %cusan_ptrEpochCast138, %cusan_epochRem, !dbg !75
  %cusan_isLocali1140 = trunc i64 %cusan_isLocal134 to i1, !dbg !75
  %cusan_isEpochInvalidOrPtr141 = and i1 %cusan_isEpochInvalid139, %cusan_isLocali1140, !dbg !75
  %cusan_tagPart142 = lshr i64 %cusan_ptrInt129, %cusan_dynOff136, !dbg !75
  %cusan_tag143 = and i64 %cusan_tagPart142, 63, !dbg !75
  %cusan_alignMask144 = shl i64 8, %cusan_tag143, !dbg !75
  %cusan_alignMask145 = sub i64 %cusan_alignMask144, 1, !dbg !75
  %cusan_alignMask146 = xor i64 %cusan_alignMask145, -1, !dbg !75
  %cusan_alignedPtrInt147 = and i64 %cusan_rawPtrInt131, %cusan_alignMask146, !dbg !75
  %cusan_alignedPtr148 = inttoptr i64 %cusan_alignedPtrInt147 to ptr, !dbg !75
  %cusan_exactSize149 = load i64, ptr %cusan_alignedPtr148, align 8, !dbg !75
  %cusan_bound150 = add i64 %cusan_rawPtrInt131, 4, !dbg !75
  %cusan_sizeBound151 = add i64 %cusan_alignedPtrInt147, %cusan_exactSize149, !dbg !75
  %cusan_isInvalid152 = icmp ugt i64 %cusan_bound150, %cusan_sizeBound151, !dbg !75
  %cusan_accessOff153 = sub i64 %cusan_rawPtrInt131, %cusan_alignedPtrInt147, !dbg !75
  %cusan_isInvalidLeft154 = icmp slt i64 %cusan_accessOff153, 8, !dbg !75
  %cusan_isInvalid155 = or i1 %cusan_isInvalid152, %cusan_isInvalidLeft154, !dbg !75
  %cusan_isInvalidFinal156 = or i1 %cusan_isInvalid155, %cusan_isInvalidPtr130, !dbg !75
  %cusan_isInvalidOrEpoch157 = or i1 %cusan_isInvalidFinal156, %cusan_isEpochInvalidOrPtr141, !dbg !75
  br i1 %cusan_isInvalidOrEpoch157, label %cusan_warn158, label %mem.cont159, !dbg !75, !prof !19

mem.cont159:                                      ; preds = %cusan_warn158, %116
  %124 = load float, ptr %cusan_rawPtr132, align 4, !dbg !75, !tbaa !62, !cusan_instrumented !14
  %125 = add i32 %104, %117, !dbg !76
  %126 = sext i32 %125 to i64, !dbg !77
  %127 = getelementptr inbounds float, ptr %2, i64 %126, !dbg !77
  %cusan_origPtrInt34 = ptrtoint ptr %2 to i64, !dbg !77
  %cusan_gepPtrInt35 = ptrtoint ptr %127 to i64, !dbg !77
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !77
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !77
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !77
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !77
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !77
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !77
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !77
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !77
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !77
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !77
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !77
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !77
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !77
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !77
  %cusan_ptrInt160 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !77
  %cusan_isInvalidPtr161 = icmp uge i64 %cusan_ptrInt160, -9223372036854775808, !dbg !77
  %cusan_rawPtrInt162 = and i64 %cusan_ptrInt160, -1152640029630136321, !dbg !77
  %cusan_rawPtr163 = inttoptr i64 %cusan_rawPtrInt162 to ptr, !dbg !77
  %cusan_isLocalShifted164 = lshr i64 %cusan_ptrInt160, 48, !dbg !77
  %cusan_isLocal165 = and i64 %cusan_isLocalShifted164, 1, !dbg !77
  %cusan_dynOff166 = mul i64 %cusan_isLocal165, 8, !dbg !77
  %cusan_dynOff167 = add i64 %cusan_dynOff166, 41, !dbg !77
  %cusan_ptrEpoch168 = lshr i64 %cusan_ptrInt160, 54, !dbg !77
  %cusan_ptrEpochCast169 = trunc i64 %cusan_ptrEpoch168 to i8, !dbg !77
  %cusan_isEpochInvalid170 = icmp ugt i8 %cusan_ptrEpochCast169, %cusan_epochRem, !dbg !77
  %cusan_isLocali1171 = trunc i64 %cusan_isLocal165 to i1, !dbg !77
  %cusan_isEpochInvalidOrPtr172 = and i1 %cusan_isEpochInvalid170, %cusan_isLocali1171, !dbg !77
  %cusan_tagPart173 = lshr i64 %cusan_ptrInt160, %cusan_dynOff167, !dbg !77
  %cusan_tag174 = and i64 %cusan_tagPart173, 63, !dbg !77
  %cusan_alignMask175 = shl i64 8, %cusan_tag174, !dbg !77
  %cusan_alignMask176 = sub i64 %cusan_alignMask175, 1, !dbg !77
  %cusan_alignMask177 = xor i64 %cusan_alignMask176, -1, !dbg !77
  %cusan_alignedPtrInt178 = and i64 %cusan_rawPtrInt162, %cusan_alignMask177, !dbg !77
  %cusan_alignedPtr179 = inttoptr i64 %cusan_alignedPtrInt178 to ptr, !dbg !77
  %cusan_exactSize180 = load i64, ptr %cusan_alignedPtr179, align 8, !dbg !77
  %cusan_bound181 = add i64 %cusan_rawPtrInt162, 4, !dbg !77
  %cusan_sizeBound182 = add i64 %cusan_alignedPtrInt178, %cusan_exactSize180, !dbg !77
  %cusan_isInvalid183 = icmp ugt i64 %cusan_bound181, %cusan_sizeBound182, !dbg !77
  %cusan_accessOff184 = sub i64 %cusan_rawPtrInt162, %cusan_alignedPtrInt178, !dbg !77
  %cusan_isInvalidLeft185 = icmp slt i64 %cusan_accessOff184, 8, !dbg !77
  %cusan_isInvalid186 = or i1 %cusan_isInvalid183, %cusan_isInvalidLeft185, !dbg !77
  %cusan_isInvalidFinal187 = or i1 %cusan_isInvalid186, %cusan_isInvalidPtr161, !dbg !77
  %cusan_isInvalidOrEpoch188 = or i1 %cusan_isInvalidFinal187, %cusan_isEpochInvalidOrPtr172, !dbg !77
  br i1 %cusan_isInvalidOrEpoch188, label %cusan_warn189, label %mem.cont190, !dbg !77, !prof !19

mem.cont190:                                      ; preds = %cusan_warn189, %mem.cont159
  %128 = load float, ptr %cusan_rawPtr163, align 4, !dbg !77, !tbaa !62, !cusan_instrumented !14
  %129 = fmul contract float %124, %128, !dbg !78
  %130 = add i32 %94, %120, !dbg !79
  %131 = sext i32 %130 to i64, !dbg !80
  %132 = getelementptr inbounds float, ptr %1, i64 %131, !dbg !80
  %cusan_origPtrInt50 = ptrtoint ptr %1 to i64, !dbg !80
  %cusan_gepPtrInt51 = ptrtoint ptr %132 to i64, !dbg !80
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !80
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !80
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !80
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !80
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !80
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !80
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !80
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !80
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !80
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !80
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !80
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !80
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !80
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !80
  %cusan_ptrInt191 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !80
  %cusan_isInvalidPtr192 = icmp uge i64 %cusan_ptrInt191, -9223372036854775808, !dbg !80
  %cusan_rawPtrInt193 = and i64 %cusan_ptrInt191, -1152640029630136321, !dbg !80
  %cusan_rawPtr194 = inttoptr i64 %cusan_rawPtrInt193 to ptr, !dbg !80
  %cusan_isLocalShifted195 = lshr i64 %cusan_ptrInt191, 48, !dbg !80
  %cusan_isLocal196 = and i64 %cusan_isLocalShifted195, 1, !dbg !80
  %cusan_dynOff197 = mul i64 %cusan_isLocal196, 8, !dbg !80
  %cusan_dynOff198 = add i64 %cusan_dynOff197, 41, !dbg !80
  %cusan_ptrEpoch199 = lshr i64 %cusan_ptrInt191, 54, !dbg !80
  %cusan_ptrEpochCast200 = trunc i64 %cusan_ptrEpoch199 to i8, !dbg !80
  %cusan_isEpochInvalid201 = icmp ugt i8 %cusan_ptrEpochCast200, %cusan_epochRem, !dbg !80
  %cusan_isLocali1202 = trunc i64 %cusan_isLocal196 to i1, !dbg !80
  %cusan_isEpochInvalidOrPtr203 = and i1 %cusan_isEpochInvalid201, %cusan_isLocali1202, !dbg !80
  %cusan_tagPart204 = lshr i64 %cusan_ptrInt191, %cusan_dynOff198, !dbg !80
  %cusan_tag205 = and i64 %cusan_tagPart204, 63, !dbg !80
  %cusan_alignMask206 = shl i64 8, %cusan_tag205, !dbg !80
  %cusan_alignMask207 = sub i64 %cusan_alignMask206, 1, !dbg !80
  %cusan_alignMask208 = xor i64 %cusan_alignMask207, -1, !dbg !80
  %cusan_alignedPtrInt209 = and i64 %cusan_rawPtrInt193, %cusan_alignMask208, !dbg !80
  %cusan_alignedPtr210 = inttoptr i64 %cusan_alignedPtrInt209 to ptr, !dbg !80
  %cusan_exactSize211 = load i64, ptr %cusan_alignedPtr210, align 8, !dbg !80
  %cusan_bound212 = add i64 %cusan_rawPtrInt193, 4, !dbg !80
  %cusan_sizeBound213 = add i64 %cusan_alignedPtrInt209, %cusan_exactSize211, !dbg !80
  %cusan_isInvalid214 = icmp ugt i64 %cusan_bound212, %cusan_sizeBound213, !dbg !80
  %cusan_accessOff215 = sub i64 %cusan_rawPtrInt193, %cusan_alignedPtrInt209, !dbg !80
  %cusan_isInvalidLeft216 = icmp slt i64 %cusan_accessOff215, 8, !dbg !80
  %cusan_isInvalid217 = or i1 %cusan_isInvalid214, %cusan_isInvalidLeft216, !dbg !80
  %cusan_isInvalidFinal218 = or i1 %cusan_isInvalid217, %cusan_isInvalidPtr192, !dbg !80
  %cusan_isInvalidOrEpoch219 = or i1 %cusan_isInvalidFinal218, %cusan_isEpochInvalidOrPtr203, !dbg !80
  br i1 %cusan_isInvalidOrEpoch219, label %cusan_warn220, label %mem.cont221, !dbg !80, !prof !19

mem.cont221:                                      ; preds = %cusan_warn220, %mem.cont190
  %133 = load float, ptr %cusan_rawPtr194, align 4, !dbg !80, !tbaa !62, !cusan_instrumented !14
  %134 = add i32 %105, %117, !dbg !81
  %135 = sext i32 %134 to i64, !dbg !82
  %136 = getelementptr inbounds float, ptr %2, i64 %135, !dbg !82
  %cusan_origPtrInt66 = ptrtoint ptr %2 to i64, !dbg !82
  %cusan_gepPtrInt67 = ptrtoint ptr %136 to i64, !dbg !82
  %cusan_isLocalShifted68 = lshr i64 %cusan_origPtrInt66, 48, !dbg !82
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !82
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !82
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !82
  %cusan_tagPart72 = lshr i64 %cusan_origPtrInt66, %cusan_dynOff71, !dbg !82
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !82
  %cusan_shiftBaseSize74 = add i64 %cusan_tag73, 3, !dbg !82
  %cusan_leastBits75 = xor i64 %cusan_origPtrInt66, %cusan_gepPtrInt67, !dbg !82
  %cusan_isInvalid76 = lshr i64 %cusan_leastBits75, %cusan_shiftBaseSize74, !dbg !82
  %cusan_isInvalidCmp77 = icmp ugt i64 %cusan_isInvalid76, 0, !dbg !82
  %cusan_isInvalidZExt78 = zext i1 %cusan_isInvalidCmp77 to i64, !dbg !82
  %cusan_isInvalidShifted79 = shl i64 %cusan_isInvalidZExt78, 63, !dbg !82
  %cusan_newGEPInt80 = or i64 %cusan_gepPtrInt67, %cusan_isInvalidShifted79, !dbg !82
  %cusan_newGEP81 = inttoptr i64 %cusan_newGEPInt80 to ptr, !dbg !82
  %cusan_ptrInt222 = ptrtoint ptr %cusan_newGEP81 to i64, !dbg !82
  %cusan_isInvalidPtr223 = icmp uge i64 %cusan_ptrInt222, -9223372036854775808, !dbg !82
  %cusan_rawPtrInt224 = and i64 %cusan_ptrInt222, -1152640029630136321, !dbg !82
  %cusan_rawPtr225 = inttoptr i64 %cusan_rawPtrInt224 to ptr, !dbg !82
  %cusan_isLocalShifted226 = lshr i64 %cusan_ptrInt222, 48, !dbg !82
  %cusan_isLocal227 = and i64 %cusan_isLocalShifted226, 1, !dbg !82
  %cusan_dynOff228 = mul i64 %cusan_isLocal227, 8, !dbg !82
  %cusan_dynOff229 = add i64 %cusan_dynOff228, 41, !dbg !82
  %cusan_ptrEpoch230 = lshr i64 %cusan_ptrInt222, 54, !dbg !82
  %cusan_ptrEpochCast231 = trunc i64 %cusan_ptrEpoch230 to i8, !dbg !82
  %cusan_isEpochInvalid232 = icmp ugt i8 %cusan_ptrEpochCast231, %cusan_epochRem, !dbg !82
  %cusan_isLocali1233 = trunc i64 %cusan_isLocal227 to i1, !dbg !82
  %cusan_isEpochInvalidOrPtr234 = and i1 %cusan_isEpochInvalid232, %cusan_isLocali1233, !dbg !82
  %cusan_tagPart235 = lshr i64 %cusan_ptrInt222, %cusan_dynOff229, !dbg !82
  %cusan_tag236 = and i64 %cusan_tagPart235, 63, !dbg !82
  %cusan_alignMask237 = shl i64 8, %cusan_tag236, !dbg !82
  %cusan_alignMask238 = sub i64 %cusan_alignMask237, 1, !dbg !82
  %cusan_alignMask239 = xor i64 %cusan_alignMask238, -1, !dbg !82
  %cusan_alignedPtrInt240 = and i64 %cusan_rawPtrInt224, %cusan_alignMask239, !dbg !82
  %cusan_alignedPtr241 = inttoptr i64 %cusan_alignedPtrInt240 to ptr, !dbg !82
  %cusan_exactSize242 = load i64, ptr %cusan_alignedPtr241, align 8, !dbg !82
  %cusan_bound243 = add i64 %cusan_rawPtrInt224, 4, !dbg !82
  %cusan_sizeBound244 = add i64 %cusan_alignedPtrInt240, %cusan_exactSize242, !dbg !82
  %cusan_isInvalid245 = icmp ugt i64 %cusan_bound243, %cusan_sizeBound244, !dbg !82
  %cusan_accessOff246 = sub i64 %cusan_rawPtrInt224, %cusan_alignedPtrInt240, !dbg !82
  %cusan_isInvalidLeft247 = icmp slt i64 %cusan_accessOff246, 8, !dbg !82
  %cusan_isInvalid248 = or i1 %cusan_isInvalid245, %cusan_isInvalidLeft247, !dbg !82
  %cusan_isInvalidFinal249 = or i1 %cusan_isInvalid248, %cusan_isInvalidPtr223, !dbg !82
  %cusan_isInvalidOrEpoch250 = or i1 %cusan_isInvalidFinal249, %cusan_isEpochInvalidOrPtr234, !dbg !82
  br i1 %cusan_isInvalidOrEpoch250, label %cusan_warn251, label %mem.cont252, !dbg !82, !prof !19

mem.cont252:                                      ; preds = %cusan_warn251, %mem.cont221
  %137 = load float, ptr %cusan_rawPtr225, align 4, !dbg !82, !tbaa !62, !cusan_instrumented !14
  %138 = fmul contract float %133, %137, !dbg !83
  %139 = fadd contract float %129, %138, !dbg !84
  %140 = add i32 %96, %120, !dbg !85
  %141 = sext i32 %140 to i64, !dbg !86
  %142 = getelementptr inbounds float, ptr %1, i64 %141, !dbg !86
  %cusan_origPtrInt82 = ptrtoint ptr %1 to i64, !dbg !86
  %cusan_gepPtrInt83 = ptrtoint ptr %142 to i64, !dbg !86
  %cusan_isLocalShifted84 = lshr i64 %cusan_origPtrInt82, 48, !dbg !86
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !86
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !86
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !86
  %cusan_tagPart88 = lshr i64 %cusan_origPtrInt82, %cusan_dynOff87, !dbg !86
  %cusan_tag89 = and i64 %cusan_tagPart88, 63, !dbg !86
  %cusan_shiftBaseSize90 = add i64 %cusan_tag89, 3, !dbg !86
  %cusan_leastBits91 = xor i64 %cusan_origPtrInt82, %cusan_gepPtrInt83, !dbg !86
  %cusan_isInvalid92 = lshr i64 %cusan_leastBits91, %cusan_shiftBaseSize90, !dbg !86
  %cusan_isInvalidCmp93 = icmp ugt i64 %cusan_isInvalid92, 0, !dbg !86
  %cusan_isInvalidZExt94 = zext i1 %cusan_isInvalidCmp93 to i64, !dbg !86
  %cusan_isInvalidShifted95 = shl i64 %cusan_isInvalidZExt94, 63, !dbg !86
  %cusan_newGEPInt96 = or i64 %cusan_gepPtrInt83, %cusan_isInvalidShifted95, !dbg !86
  %cusan_newGEP97 = inttoptr i64 %cusan_newGEPInt96 to ptr, !dbg !86
  %cusan_ptrInt253 = ptrtoint ptr %cusan_newGEP97 to i64, !dbg !86
  %cusan_isInvalidPtr254 = icmp uge i64 %cusan_ptrInt253, -9223372036854775808, !dbg !86
  %cusan_rawPtrInt255 = and i64 %cusan_ptrInt253, -1152640029630136321, !dbg !86
  %cusan_rawPtr256 = inttoptr i64 %cusan_rawPtrInt255 to ptr, !dbg !86
  %cusan_isLocalShifted257 = lshr i64 %cusan_ptrInt253, 48, !dbg !86
  %cusan_isLocal258 = and i64 %cusan_isLocalShifted257, 1, !dbg !86
  %cusan_dynOff259 = mul i64 %cusan_isLocal258, 8, !dbg !86
  %cusan_dynOff260 = add i64 %cusan_dynOff259, 41, !dbg !86
  %cusan_ptrEpoch261 = lshr i64 %cusan_ptrInt253, 54, !dbg !86
  %cusan_ptrEpochCast262 = trunc i64 %cusan_ptrEpoch261 to i8, !dbg !86
  %cusan_isEpochInvalid263 = icmp ugt i8 %cusan_ptrEpochCast262, %cusan_epochRem, !dbg !86
  %cusan_isLocali1264 = trunc i64 %cusan_isLocal258 to i1, !dbg !86
  %cusan_isEpochInvalidOrPtr265 = and i1 %cusan_isEpochInvalid263, %cusan_isLocali1264, !dbg !86
  %cusan_tagPart266 = lshr i64 %cusan_ptrInt253, %cusan_dynOff260, !dbg !86
  %cusan_tag267 = and i64 %cusan_tagPart266, 63, !dbg !86
  %cusan_alignMask268 = shl i64 8, %cusan_tag267, !dbg !86
  %cusan_alignMask269 = sub i64 %cusan_alignMask268, 1, !dbg !86
  %cusan_alignMask270 = xor i64 %cusan_alignMask269, -1, !dbg !86
  %cusan_alignedPtrInt271 = and i64 %cusan_rawPtrInt255, %cusan_alignMask270, !dbg !86
  %cusan_alignedPtr272 = inttoptr i64 %cusan_alignedPtrInt271 to ptr, !dbg !86
  %cusan_exactSize273 = load i64, ptr %cusan_alignedPtr272, align 8, !dbg !86
  %cusan_bound274 = add i64 %cusan_rawPtrInt255, 4, !dbg !86
  %cusan_sizeBound275 = add i64 %cusan_alignedPtrInt271, %cusan_exactSize273, !dbg !86
  %cusan_isInvalid276 = icmp ugt i64 %cusan_bound274, %cusan_sizeBound275, !dbg !86
  %cusan_accessOff277 = sub i64 %cusan_rawPtrInt255, %cusan_alignedPtrInt271, !dbg !86
  %cusan_isInvalidLeft278 = icmp slt i64 %cusan_accessOff277, 8, !dbg !86
  %cusan_isInvalid279 = or i1 %cusan_isInvalid276, %cusan_isInvalidLeft278, !dbg !86
  %cusan_isInvalidFinal280 = or i1 %cusan_isInvalid279, %cusan_isInvalidPtr254, !dbg !86
  %cusan_isInvalidOrEpoch281 = or i1 %cusan_isInvalidFinal280, %cusan_isEpochInvalidOrPtr265, !dbg !86
  br i1 %cusan_isInvalidOrEpoch281, label %cusan_warn282, label %mem.cont283, !dbg !86, !prof !19

mem.cont283:                                      ; preds = %cusan_warn282, %mem.cont252
  %143 = load float, ptr %cusan_rawPtr256, align 4, !dbg !86, !tbaa !62, !cusan_instrumented !14
  %144 = add i32 %106, %117, !dbg !87
  %145 = sext i32 %144 to i64, !dbg !88
  %146 = getelementptr inbounds float, ptr %2, i64 %145, !dbg !88
  %cusan_origPtrInt98 = ptrtoint ptr %2 to i64, !dbg !88
  %cusan_gepPtrInt99 = ptrtoint ptr %146 to i64, !dbg !88
  %cusan_isLocalShifted100 = lshr i64 %cusan_origPtrInt98, 48, !dbg !88
  %cusan_isLocal101 = and i64 %cusan_isLocalShifted100, 1, !dbg !88
  %cusan_dynOff102 = mul i64 %cusan_isLocal101, 8, !dbg !88
  %cusan_dynOff103 = add i64 %cusan_dynOff102, 41, !dbg !88
  %cusan_tagPart104 = lshr i64 %cusan_origPtrInt98, %cusan_dynOff103, !dbg !88
  %cusan_tag105 = and i64 %cusan_tagPart104, 63, !dbg !88
  %cusan_shiftBaseSize106 = add i64 %cusan_tag105, 3, !dbg !88
  %cusan_leastBits107 = xor i64 %cusan_origPtrInt98, %cusan_gepPtrInt99, !dbg !88
  %cusan_isInvalid108 = lshr i64 %cusan_leastBits107, %cusan_shiftBaseSize106, !dbg !88
  %cusan_isInvalidCmp109 = icmp ugt i64 %cusan_isInvalid108, 0, !dbg !88
  %cusan_isInvalidZExt110 = zext i1 %cusan_isInvalidCmp109 to i64, !dbg !88
  %cusan_isInvalidShifted111 = shl i64 %cusan_isInvalidZExt110, 63, !dbg !88
  %cusan_newGEPInt112 = or i64 %cusan_gepPtrInt99, %cusan_isInvalidShifted111, !dbg !88
  %cusan_newGEP113 = inttoptr i64 %cusan_newGEPInt112 to ptr, !dbg !88
  %cusan_ptrInt284 = ptrtoint ptr %cusan_newGEP113 to i64, !dbg !88
  %cusan_isInvalidPtr285 = icmp uge i64 %cusan_ptrInt284, -9223372036854775808, !dbg !88
  %cusan_rawPtrInt286 = and i64 %cusan_ptrInt284, -1152640029630136321, !dbg !88
  %cusan_rawPtr287 = inttoptr i64 %cusan_rawPtrInt286 to ptr, !dbg !88
  %cusan_isLocalShifted288 = lshr i64 %cusan_ptrInt284, 48, !dbg !88
  %cusan_isLocal289 = and i64 %cusan_isLocalShifted288, 1, !dbg !88
  %cusan_dynOff290 = mul i64 %cusan_isLocal289, 8, !dbg !88
  %cusan_dynOff291 = add i64 %cusan_dynOff290, 41, !dbg !88
  %cusan_ptrEpoch292 = lshr i64 %cusan_ptrInt284, 54, !dbg !88
  %cusan_ptrEpochCast293 = trunc i64 %cusan_ptrEpoch292 to i8, !dbg !88
  %cusan_isEpochInvalid294 = icmp ugt i8 %cusan_ptrEpochCast293, %cusan_epochRem, !dbg !88
  %cusan_isLocali1295 = trunc i64 %cusan_isLocal289 to i1, !dbg !88
  %cusan_isEpochInvalidOrPtr296 = and i1 %cusan_isEpochInvalid294, %cusan_isLocali1295, !dbg !88
  %cusan_tagPart297 = lshr i64 %cusan_ptrInt284, %cusan_dynOff291, !dbg !88
  %cusan_tag298 = and i64 %cusan_tagPart297, 63, !dbg !88
  %cusan_alignMask299 = shl i64 8, %cusan_tag298, !dbg !88
  %cusan_alignMask300 = sub i64 %cusan_alignMask299, 1, !dbg !88
  %cusan_alignMask301 = xor i64 %cusan_alignMask300, -1, !dbg !88
  %cusan_alignedPtrInt302 = and i64 %cusan_rawPtrInt286, %cusan_alignMask301, !dbg !88
  %cusan_alignedPtr303 = inttoptr i64 %cusan_alignedPtrInt302 to ptr, !dbg !88
  %cusan_exactSize304 = load i64, ptr %cusan_alignedPtr303, align 8, !dbg !88
  %cusan_bound305 = add i64 %cusan_rawPtrInt286, 4, !dbg !88
  %cusan_sizeBound306 = add i64 %cusan_alignedPtrInt302, %cusan_exactSize304, !dbg !88
  %cusan_isInvalid307 = icmp ugt i64 %cusan_bound305, %cusan_sizeBound306, !dbg !88
  %cusan_accessOff308 = sub i64 %cusan_rawPtrInt286, %cusan_alignedPtrInt302, !dbg !88
  %cusan_isInvalidLeft309 = icmp slt i64 %cusan_accessOff308, 8, !dbg !88
  %cusan_isInvalid310 = or i1 %cusan_isInvalid307, %cusan_isInvalidLeft309, !dbg !88
  %cusan_isInvalidFinal311 = or i1 %cusan_isInvalid310, %cusan_isInvalidPtr285, !dbg !88
  %cusan_isInvalidOrEpoch312 = or i1 %cusan_isInvalidFinal311, %cusan_isEpochInvalidOrPtr296, !dbg !88
  br i1 %cusan_isInvalidOrEpoch312, label %cusan_warn313, label %mem.cont314, !dbg !88, !prof !19

mem.cont314:                                      ; preds = %cusan_warn313, %mem.cont283
  %147 = load float, ptr %cusan_rawPtr287, align 4, !dbg !88, !tbaa !62, !cusan_instrumented !14
  %148 = fmul contract float %143, %147, !dbg !89
  %149 = fadd contract float %139, %148, !dbg !90
  %150 = fadd contract float %118, %149, !dbg !91
  %151 = add nuw nsw i32 %117, 1, !dbg !92
  %152 = icmp eq i32 %151, %83, !dbg !93
  br i1 %152, label %.loopexit.loopexit, label %116, !dbg !57, !llvm.loop !94

.loopexit11.loopexit:                             ; preds = %64
  br label %.loopexit11, !dbg !96

.loopexit11:                                      ; preds = %.loopexit11.loopexit, %32, %mem.cont
  ret void, !dbg !96

cusan_warn:                                       ; preds = %11
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn127:                                    ; preds = %.loopexit10
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !61, !cusan_instrumented !14
  br label %mem.cont128, !dbg !61

cusan_warn158:                                    ; preds = %116
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !75, !cusan_instrumented !14
  br label %mem.cont159, !dbg !75

cusan_warn189:                                    ; preds = %mem.cont159
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !77, !cusan_instrumented !14
  br label %mem.cont190, !dbg !77

cusan_warn220:                                    ; preds = %mem.cont190
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !80, !cusan_instrumented !14
  br label %mem.cont221, !dbg !80

cusan_warn251:                                    ; preds = %mem.cont221
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !82, !cusan_instrumented !14
  br label %mem.cont252, !dbg !82

cusan_warn282:                                    ; preds = %mem.cont252
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !86, !cusan_instrumented !14
  br label %mem.cont283, !dbg !86

cusan_warn313:                                    ; preds = %mem.cont283
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont314, !dbg !88
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18poolingAverageCUDAPfS_iiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9) local_unnamed_addr #0 !dbg !97 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !98
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !98
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !98
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !98
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !98
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !98
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !98
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !98
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !98
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !98
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !98
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !98
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !98
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !98
  %11 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !98
  %12 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !98
  %13 = add i32 %12, %11, !dbg !98
  %14 = add i32 %cusan_tid_x, %13, !dbg !98
  %15 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !98
  %16 = mul i32 %cusan_blk_z, %15, !dbg !98
  %17 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !98
  %18 = add i32 %17, %16, !dbg !98
  %19 = add i32 %cusan_blk_x, %18, !dbg !98
  %20 = mul i32 %19, %blockSize, !dbg !98
  %21 = add i32 %14, %20, !dbg !98
  %cusan_epochIdx = urem i32 %21, 524288, !dbg !98
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !98
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !98
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !98
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !98
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !98
  %22 = add i64 %cusan_lowerV, 1, !dbg !98
  %cusan_isInvalidRight = icmp ugt i64 %22, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !98
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !98
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !98
  %cusan_isInvalid98 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !98
  br i1 %cusan_isInvalid98, label %cusan_warn, label %mem.cont, !dbg !98, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %10
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !98
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !98
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !98
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !98
  %24 = icmp sgt i32 %5, 0, !dbg !100
  br i1 %24, label %25, label %.loopexit4, !dbg !101

25:                                               ; preds = %mem.cont
  %26 = sub nsw i32 0, %9, !dbg !102
  %27 = tail call i32 @llvm.smax.i32(i32 %26, i32 0), !dbg !103
  %28 = mul nsw i32 %7, %26, !dbg !104
  %29 = tail call i32 @llvm.smax.i32(i32 %28, i32 0), !dbg !105
  %30 = mul nsw i32 %7, %23
  %31 = add nuw i32 %29, %27
  %32 = and i32 %5, 3
  %33 = icmp ult i32 %5, 4
  %34 = and i32 %5, 2147483644
  %35 = icmp eq i32 %32, 0
  %36 = and i32 %5, 2147483644, !dbg !101
  br label %37, !dbg !101

37:                                               ; preds = %.loopexit, %25
  %38 = phi i32 [ 0, %25 ], [ %67, %.loopexit ]
  %39 = phi float [ 0.000000e+00, %25 ], [ %66, %.loopexit ]
  %40 = add i32 %38, %30
  %41 = mul i32 %40, %8
  %42 = add i32 %31, %41
  br i1 %33, label %.loopexit3, label %.preheader2, !dbg !106

.preheader2:                                      ; preds = %37
  %43 = add i32 %42, 1
  %44 = add i32 %42, 2
  %45 = add i32 %42, 3
  br label %69, !dbg !106

.loopexit4.loopexit:                              ; preds = %.loopexit
  br label %.loopexit4, !dbg !107

.loopexit4:                                       ; preds = %.loopexit4.loopexit, %mem.cont
  %46 = phi float [ 0.000000e+00, %mem.cont ], [ %66, %.loopexit4.loopexit ], !dbg !108
  %47 = mul nsw i32 %5, %5, !dbg !107
  %48 = uitofp nneg i32 %47 to float, !dbg !109
  %49 = fdiv contract float %46, %48, !dbg !110
  %50 = zext nneg i32 %23 to i64, !dbg !111
  %51 = getelementptr inbounds nuw float, ptr %1, i64 %50, !dbg !111
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !112
  %cusan_gepPtrInt = ptrtoint ptr %51 to i64, !dbg !112
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !112
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !112
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !112
  %cusan_dynOff17 = add i64 %cusan_dynOff, 41, !dbg !112
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff17, !dbg !112
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !112
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !112
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !112
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !112
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !112
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !112
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !112
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !112
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !112
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !112
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !112
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !112
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !112
  %cusan_isLocalShifted99 = lshr i64 %cusan_ptrInt, 48, !dbg !112
  %cusan_isLocal100 = and i64 %cusan_isLocalShifted99, 1, !dbg !112
  %cusan_dynOff101 = mul i64 %cusan_isLocal100, 8, !dbg !112
  %cusan_dynOff102 = add i64 %cusan_dynOff101, 41, !dbg !112
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !112
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !112
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !112
  %cusan_isLocali1 = trunc i64 %cusan_isLocal100 to i1, !dbg !112
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !112
  %cusan_tagPart103 = lshr i64 %cusan_ptrInt, %cusan_dynOff102, !dbg !112
  %cusan_tag104 = and i64 %cusan_tagPart103, 63, !dbg !112
  %cusan_alignMask = shl i64 8, %cusan_tag104, !dbg !112
  %cusan_alignMask105 = sub i64 %cusan_alignMask, 1, !dbg !112
  %cusan_alignMask106 = xor i64 %cusan_alignMask105, -1, !dbg !112
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask106, !dbg !112
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !112
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !112
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !112
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !112
  %cusan_isInvalid107 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !112
  %cusan_accessOff108 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !112
  %cusan_isInvalidLeft109 = icmp slt i64 %cusan_accessOff108, 8, !dbg !112
  %cusan_isInvalid110 = or i1 %cusan_isInvalid107, %cusan_isInvalidLeft109, !dbg !112
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid110, %cusan_isInvalidPtr, !dbg !112
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !112
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn111, label %mem.cont112, !dbg !112, !prof !19

mem.cont112:                                      ; preds = %cusan_warn111, %.loopexit4
  store float %49, ptr %cusan_rawPtr, align 4, !dbg !112, !tbaa !62, !cusan_instrumented !14
  ret void, !dbg !113

.loopexit3.loopexit:                              ; preds = %mem.cont267
  br label %.loopexit3, !dbg !106

.loopexit3:                                       ; preds = %.loopexit3.loopexit, %37
  %52 = phi float [ poison, %37 ], [ %91, %.loopexit3.loopexit ]
  %53 = phi i32 [ 0, %37 ], [ %36, %.loopexit3.loopexit ]
  %54 = phi float [ %39, %37 ], [ %91, %.loopexit3.loopexit ]
  br i1 %35, label %.loopexit, label %.preheader.preheader, !dbg !106

.preheader.preheader:                             ; preds = %.loopexit3
  br label %.preheader, !dbg !106

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont143
  %55 = phi i32 [ %63, %mem.cont143 ], [ %53, %.preheader.preheader ]
  %56 = phi float [ %62, %mem.cont143 ], [ %54, %.preheader.preheader ]
  %57 = phi i32 [ %64, %mem.cont143 ], [ 0, %.preheader.preheader ]
  %58 = add i32 %55, %42, !dbg !114
  %59 = sext i32 %58 to i64, !dbg !115
  %60 = getelementptr inbounds float, ptr %0, i64 %59, !dbg !115
  %cusan_origPtrInt18 = ptrtoint ptr %0 to i64, !dbg !115
  %cusan_gepPtrInt19 = ptrtoint ptr %60 to i64, !dbg !115
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !115
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !115
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !115
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !115
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !115
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !115
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !115
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !115
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !115
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !115
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !115
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !115
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !115
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !115
  %cusan_ptrInt113 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !115
  %cusan_isInvalidPtr114 = icmp uge i64 %cusan_ptrInt113, -9223372036854775808, !dbg !115
  %cusan_rawPtrInt115 = and i64 %cusan_ptrInt113, -1152640029630136321, !dbg !115
  %cusan_rawPtr116 = inttoptr i64 %cusan_rawPtrInt115 to ptr, !dbg !115
  %cusan_isLocalShifted117 = lshr i64 %cusan_ptrInt113, 48, !dbg !115
  %cusan_isLocal118 = and i64 %cusan_isLocalShifted117, 1, !dbg !115
  %cusan_dynOff119 = mul i64 %cusan_isLocal118, 8, !dbg !115
  %cusan_dynOff120 = add i64 %cusan_dynOff119, 41, !dbg !115
  %cusan_ptrEpoch121 = lshr i64 %cusan_ptrInt113, 54, !dbg !115
  %cusan_ptrEpochCast122 = trunc i64 %cusan_ptrEpoch121 to i8, !dbg !115
  %cusan_isEpochInvalid123 = icmp ugt i8 %cusan_ptrEpochCast122, %cusan_epochRem, !dbg !115
  %cusan_isLocali1124 = trunc i64 %cusan_isLocal118 to i1, !dbg !115
  %cusan_isEpochInvalidOrPtr125 = and i1 %cusan_isEpochInvalid123, %cusan_isLocali1124, !dbg !115
  %cusan_tagPart126 = lshr i64 %cusan_ptrInt113, %cusan_dynOff120, !dbg !115
  %cusan_tag127 = and i64 %cusan_tagPart126, 63, !dbg !115
  %cusan_alignMask128 = shl i64 8, %cusan_tag127, !dbg !115
  %cusan_alignMask129 = sub i64 %cusan_alignMask128, 1, !dbg !115
  %cusan_alignMask130 = xor i64 %cusan_alignMask129, -1, !dbg !115
  %cusan_alignedPtrInt131 = and i64 %cusan_rawPtrInt115, %cusan_alignMask130, !dbg !115
  %cusan_alignedPtr132 = inttoptr i64 %cusan_alignedPtrInt131 to ptr, !dbg !115
  %cusan_exactSize133 = load i64, ptr %cusan_alignedPtr132, align 8, !dbg !115
  %cusan_bound134 = add i64 %cusan_rawPtrInt115, 4, !dbg !115
  %cusan_sizeBound135 = add i64 %cusan_alignedPtrInt131, %cusan_exactSize133, !dbg !115
  %cusan_isInvalid136 = icmp ugt i64 %cusan_bound134, %cusan_sizeBound135, !dbg !115
  %cusan_accessOff137 = sub i64 %cusan_rawPtrInt115, %cusan_alignedPtrInt131, !dbg !115
  %cusan_isInvalidLeft138 = icmp slt i64 %cusan_accessOff137, 8, !dbg !115
  %cusan_isInvalid139 = or i1 %cusan_isInvalid136, %cusan_isInvalidLeft138, !dbg !115
  %cusan_isInvalidFinal140 = or i1 %cusan_isInvalid139, %cusan_isInvalidPtr114, !dbg !115
  %cusan_isInvalidOrEpoch141 = or i1 %cusan_isInvalidFinal140, %cusan_isEpochInvalidOrPtr125, !dbg !115
  br i1 %cusan_isInvalidOrEpoch141, label %cusan_warn142, label %mem.cont143, !dbg !115, !prof !19

mem.cont143:                                      ; preds = %cusan_warn142, %.preheader
  %61 = load float, ptr %cusan_rawPtr116, align 4, !dbg !115, !tbaa !62, !cusan_instrumented !14
  %62 = fadd contract float %56, %61, !dbg !116
  %63 = add nuw nsw i32 %55, 1, !dbg !117
  %64 = add nuw nsw i32 %57, 1, !dbg !106
  %65 = icmp eq i32 %64, %32, !dbg !106
  br i1 %65, label %.loopexit.loopexit, label %.preheader, !dbg !106, !llvm.loop !118

.loopexit.loopexit:                               ; preds = %mem.cont143
  br label %.loopexit, !dbg !120

.loopexit:                                        ; preds = %.loopexit.loopexit, %.loopexit3
  %66 = phi float [ %52, %.loopexit3 ], [ %62, %.loopexit.loopexit ], !dbg !116
  %67 = add nuw nsw i32 %38, 1, !dbg !120
  %68 = icmp eq i32 %67, %5, !dbg !100
  br i1 %68, label %.loopexit4.loopexit, label %37, !dbg !101, !llvm.loop !121

69:                                               ; preds = %.preheader2, %mem.cont267
  %70 = phi i32 [ %92, %mem.cont267 ], [ 0, %.preheader2 ]
  %71 = phi float [ %91, %mem.cont267 ], [ %39, %.preheader2 ]
  %72 = add i32 %70, %42, !dbg !114
  %73 = sext i32 %72 to i64, !dbg !115
  %74 = getelementptr inbounds float, ptr %0, i64 %73, !dbg !115
  %cusan_origPtrInt34 = ptrtoint ptr %0 to i64, !dbg !115
  %cusan_gepPtrInt35 = ptrtoint ptr %74 to i64, !dbg !115
  %cusan_isLocalShifted36 = lshr i64 %cusan_origPtrInt34, 48, !dbg !115
  %cusan_isLocal37 = and i64 %cusan_isLocalShifted36, 1, !dbg !115
  %cusan_dynOff38 = mul i64 %cusan_isLocal37, 8, !dbg !115
  %cusan_dynOff39 = add i64 %cusan_dynOff38, 41, !dbg !115
  %cusan_tagPart40 = lshr i64 %cusan_origPtrInt34, %cusan_dynOff39, !dbg !115
  %cusan_tag41 = and i64 %cusan_tagPart40, 63, !dbg !115
  %cusan_shiftBaseSize42 = add i64 %cusan_tag41, 3, !dbg !115
  %cusan_leastBits43 = xor i64 %cusan_origPtrInt34, %cusan_gepPtrInt35, !dbg !115
  %cusan_isInvalid44 = lshr i64 %cusan_leastBits43, %cusan_shiftBaseSize42, !dbg !115
  %cusan_isInvalidCmp45 = icmp ugt i64 %cusan_isInvalid44, 0, !dbg !115
  %cusan_isInvalidZExt46 = zext i1 %cusan_isInvalidCmp45 to i64, !dbg !115
  %cusan_isInvalidShifted47 = shl i64 %cusan_isInvalidZExt46, 63, !dbg !115
  %cusan_newGEPInt48 = or i64 %cusan_gepPtrInt35, %cusan_isInvalidShifted47, !dbg !115
  %cusan_newGEP49 = inttoptr i64 %cusan_newGEPInt48 to ptr, !dbg !115
  %cusan_ptrInt144 = ptrtoint ptr %cusan_newGEP49 to i64, !dbg !115
  %cusan_isInvalidPtr145 = icmp uge i64 %cusan_ptrInt144, -9223372036854775808, !dbg !115
  %cusan_rawPtrInt146 = and i64 %cusan_ptrInt144, -1152640029630136321, !dbg !115
  %cusan_rawPtr147 = inttoptr i64 %cusan_rawPtrInt146 to ptr, !dbg !115
  %cusan_isLocalShifted148 = lshr i64 %cusan_ptrInt144, 48, !dbg !115
  %cusan_isLocal149 = and i64 %cusan_isLocalShifted148, 1, !dbg !115
  %cusan_dynOff150 = mul i64 %cusan_isLocal149, 8, !dbg !115
  %cusan_dynOff151 = add i64 %cusan_dynOff150, 41, !dbg !115
  %cusan_ptrEpoch152 = lshr i64 %cusan_ptrInt144, 54, !dbg !115
  %cusan_ptrEpochCast153 = trunc i64 %cusan_ptrEpoch152 to i8, !dbg !115
  %cusan_isEpochInvalid154 = icmp ugt i8 %cusan_ptrEpochCast153, %cusan_epochRem, !dbg !115
  %cusan_isLocali1155 = trunc i64 %cusan_isLocal149 to i1, !dbg !115
  %cusan_isEpochInvalidOrPtr156 = and i1 %cusan_isEpochInvalid154, %cusan_isLocali1155, !dbg !115
  %cusan_tagPart157 = lshr i64 %cusan_ptrInt144, %cusan_dynOff151, !dbg !115
  %cusan_tag158 = and i64 %cusan_tagPart157, 63, !dbg !115
  %cusan_alignMask159 = shl i64 8, %cusan_tag158, !dbg !115
  %cusan_alignMask160 = sub i64 %cusan_alignMask159, 1, !dbg !115
  %cusan_alignMask161 = xor i64 %cusan_alignMask160, -1, !dbg !115
  %cusan_alignedPtrInt162 = and i64 %cusan_rawPtrInt146, %cusan_alignMask161, !dbg !115
  %cusan_alignedPtr163 = inttoptr i64 %cusan_alignedPtrInt162 to ptr, !dbg !115
  %cusan_exactSize164 = load i64, ptr %cusan_alignedPtr163, align 8, !dbg !115
  %cusan_bound165 = add i64 %cusan_rawPtrInt146, 4, !dbg !115
  %cusan_sizeBound166 = add i64 %cusan_alignedPtrInt162, %cusan_exactSize164, !dbg !115
  %cusan_isInvalid167 = icmp ugt i64 %cusan_bound165, %cusan_sizeBound166, !dbg !115
  %cusan_accessOff168 = sub i64 %cusan_rawPtrInt146, %cusan_alignedPtrInt162, !dbg !115
  %cusan_isInvalidLeft169 = icmp slt i64 %cusan_accessOff168, 8, !dbg !115
  %cusan_isInvalid170 = or i1 %cusan_isInvalid167, %cusan_isInvalidLeft169, !dbg !115
  %cusan_isInvalidFinal171 = or i1 %cusan_isInvalid170, %cusan_isInvalidPtr145, !dbg !115
  %cusan_isInvalidOrEpoch172 = or i1 %cusan_isInvalidFinal171, %cusan_isEpochInvalidOrPtr156, !dbg !115
  br i1 %cusan_isInvalidOrEpoch172, label %cusan_warn173, label %mem.cont174, !dbg !115, !prof !19

mem.cont174:                                      ; preds = %cusan_warn173, %69
  %75 = load float, ptr %cusan_rawPtr147, align 4, !dbg !115, !tbaa !62, !cusan_instrumented !14
  %76 = fadd contract float %71, %75, !dbg !116
  %77 = add i32 %43, %70, !dbg !114
  %78 = sext i32 %77 to i64, !dbg !115
  %79 = getelementptr inbounds float, ptr %0, i64 %78, !dbg !115
  %cusan_origPtrInt50 = ptrtoint ptr %0 to i64, !dbg !115
  %cusan_gepPtrInt51 = ptrtoint ptr %79 to i64, !dbg !115
  %cusan_isLocalShifted52 = lshr i64 %cusan_origPtrInt50, 48, !dbg !115
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !115
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !115
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !115
  %cusan_tagPart56 = lshr i64 %cusan_origPtrInt50, %cusan_dynOff55, !dbg !115
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !115
  %cusan_shiftBaseSize58 = add i64 %cusan_tag57, 3, !dbg !115
  %cusan_leastBits59 = xor i64 %cusan_origPtrInt50, %cusan_gepPtrInt51, !dbg !115
  %cusan_isInvalid60 = lshr i64 %cusan_leastBits59, %cusan_shiftBaseSize58, !dbg !115
  %cusan_isInvalidCmp61 = icmp ugt i64 %cusan_isInvalid60, 0, !dbg !115
  %cusan_isInvalidZExt62 = zext i1 %cusan_isInvalidCmp61 to i64, !dbg !115
  %cusan_isInvalidShifted63 = shl i64 %cusan_isInvalidZExt62, 63, !dbg !115
  %cusan_newGEPInt64 = or i64 %cusan_gepPtrInt51, %cusan_isInvalidShifted63, !dbg !115
  %cusan_newGEP65 = inttoptr i64 %cusan_newGEPInt64 to ptr, !dbg !115
  %cusan_ptrInt175 = ptrtoint ptr %cusan_newGEP65 to i64, !dbg !115
  %cusan_isInvalidPtr176 = icmp uge i64 %cusan_ptrInt175, -9223372036854775808, !dbg !115
  %cusan_rawPtrInt177 = and i64 %cusan_ptrInt175, -1152640029630136321, !dbg !115
  %cusan_rawPtr178 = inttoptr i64 %cusan_rawPtrInt177 to ptr, !dbg !115
  %cusan_isLocalShifted179 = lshr i64 %cusan_ptrInt175, 48, !dbg !115
  %cusan_isLocal180 = and i64 %cusan_isLocalShifted179, 1, !dbg !115
  %cusan_dynOff181 = mul i64 %cusan_isLocal180, 8, !dbg !115
  %cusan_dynOff182 = add i64 %cusan_dynOff181, 41, !dbg !115
  %cusan_ptrEpoch183 = lshr i64 %cusan_ptrInt175, 54, !dbg !115
  %cusan_ptrEpochCast184 = trunc i64 %cusan_ptrEpoch183 to i8, !dbg !115
  %cusan_isEpochInvalid185 = icmp ugt i8 %cusan_ptrEpochCast184, %cusan_epochRem, !dbg !115
  %cusan_isLocali1186 = trunc i64 %cusan_isLocal180 to i1, !dbg !115
  %cusan_isEpochInvalidOrPtr187 = and i1 %cusan_isEpochInvalid185, %cusan_isLocali1186, !dbg !115
  %cusan_tagPart188 = lshr i64 %cusan_ptrInt175, %cusan_dynOff182, !dbg !115
  %cusan_tag189 = and i64 %cusan_tagPart188, 63, !dbg !115
  %cusan_alignMask190 = shl i64 8, %cusan_tag189, !dbg !115
  %cusan_alignMask191 = sub i64 %cusan_alignMask190, 1, !dbg !115
  %cusan_alignMask192 = xor i64 %cusan_alignMask191, -1, !dbg !115
  %cusan_alignedPtrInt193 = and i64 %cusan_rawPtrInt177, %cusan_alignMask192, !dbg !115
  %cusan_alignedPtr194 = inttoptr i64 %cusan_alignedPtrInt193 to ptr, !dbg !115
  %cusan_exactSize195 = load i64, ptr %cusan_alignedPtr194, align 8, !dbg !115
  %cusan_bound196 = add i64 %cusan_rawPtrInt177, 4, !dbg !115
  %cusan_sizeBound197 = add i64 %cusan_alignedPtrInt193, %cusan_exactSize195, !dbg !115
  %cusan_isInvalid198 = icmp ugt i64 %cusan_bound196, %cusan_sizeBound197, !dbg !115
  %cusan_accessOff199 = sub i64 %cusan_rawPtrInt177, %cusan_alignedPtrInt193, !dbg !115
  %cusan_isInvalidLeft200 = icmp slt i64 %cusan_accessOff199, 8, !dbg !115
  %cusan_isInvalid201 = or i1 %cusan_isInvalid198, %cusan_isInvalidLeft200, !dbg !115
  %cusan_isInvalidFinal202 = or i1 %cusan_isInvalid201, %cusan_isInvalidPtr176, !dbg !115
  %cusan_isInvalidOrEpoch203 = or i1 %cusan_isInvalidFinal202, %cusan_isEpochInvalidOrPtr187, !dbg !115
  br i1 %cusan_isInvalidOrEpoch203, label %cusan_warn204, label %mem.cont205, !dbg !115, !prof !19

mem.cont205:                                      ; preds = %cusan_warn204, %mem.cont174
  %80 = load float, ptr %cusan_rawPtr178, align 4, !dbg !115, !tbaa !62, !cusan_instrumented !14
  %81 = fadd contract float %76, %80, !dbg !116
  %82 = add i32 %44, %70, !dbg !114
  %83 = sext i32 %82 to i64, !dbg !115
  %84 = getelementptr inbounds float, ptr %0, i64 %83, !dbg !115
  %cusan_origPtrInt66 = ptrtoint ptr %0 to i64, !dbg !115
  %cusan_gepPtrInt67 = ptrtoint ptr %84 to i64, !dbg !115
  %cusan_isLocalShifted68 = lshr i64 %cusan_origPtrInt66, 48, !dbg !115
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !115
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !115
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !115
  %cusan_tagPart72 = lshr i64 %cusan_origPtrInt66, %cusan_dynOff71, !dbg !115
  %cusan_tag73 = and i64 %cusan_tagPart72, 63, !dbg !115
  %cusan_shiftBaseSize74 = add i64 %cusan_tag73, 3, !dbg !115
  %cusan_leastBits75 = xor i64 %cusan_origPtrInt66, %cusan_gepPtrInt67, !dbg !115
  %cusan_isInvalid76 = lshr i64 %cusan_leastBits75, %cusan_shiftBaseSize74, !dbg !115
  %cusan_isInvalidCmp77 = icmp ugt i64 %cusan_isInvalid76, 0, !dbg !115
  %cusan_isInvalidZExt78 = zext i1 %cusan_isInvalidCmp77 to i64, !dbg !115
  %cusan_isInvalidShifted79 = shl i64 %cusan_isInvalidZExt78, 63, !dbg !115
  %cusan_newGEPInt80 = or i64 %cusan_gepPtrInt67, %cusan_isInvalidShifted79, !dbg !115
  %cusan_newGEP81 = inttoptr i64 %cusan_newGEPInt80 to ptr, !dbg !115
  %cusan_ptrInt206 = ptrtoint ptr %cusan_newGEP81 to i64, !dbg !115
  %cusan_isInvalidPtr207 = icmp uge i64 %cusan_ptrInt206, -9223372036854775808, !dbg !115
  %cusan_rawPtrInt208 = and i64 %cusan_ptrInt206, -1152640029630136321, !dbg !115
  %cusan_rawPtr209 = inttoptr i64 %cusan_rawPtrInt208 to ptr, !dbg !115
  %cusan_isLocalShifted210 = lshr i64 %cusan_ptrInt206, 48, !dbg !115
  %cusan_isLocal211 = and i64 %cusan_isLocalShifted210, 1, !dbg !115
  %cusan_dynOff212 = mul i64 %cusan_isLocal211, 8, !dbg !115
  %cusan_dynOff213 = add i64 %cusan_dynOff212, 41, !dbg !115
  %cusan_ptrEpoch214 = lshr i64 %cusan_ptrInt206, 54, !dbg !115
  %cusan_ptrEpochCast215 = trunc i64 %cusan_ptrEpoch214 to i8, !dbg !115
  %cusan_isEpochInvalid216 = icmp ugt i8 %cusan_ptrEpochCast215, %cusan_epochRem, !dbg !115
  %cusan_isLocali1217 = trunc i64 %cusan_isLocal211 to i1, !dbg !115
  %cusan_isEpochInvalidOrPtr218 = and i1 %cusan_isEpochInvalid216, %cusan_isLocali1217, !dbg !115
  %cusan_tagPart219 = lshr i64 %cusan_ptrInt206, %cusan_dynOff213, !dbg !115
  %cusan_tag220 = and i64 %cusan_tagPart219, 63, !dbg !115
  %cusan_alignMask221 = shl i64 8, %cusan_tag220, !dbg !115
  %cusan_alignMask222 = sub i64 %cusan_alignMask221, 1, !dbg !115
  %cusan_alignMask223 = xor i64 %cusan_alignMask222, -1, !dbg !115
  %cusan_alignedPtrInt224 = and i64 %cusan_rawPtrInt208, %cusan_alignMask223, !dbg !115
  %cusan_alignedPtr225 = inttoptr i64 %cusan_alignedPtrInt224 to ptr, !dbg !115
  %cusan_exactSize226 = load i64, ptr %cusan_alignedPtr225, align 8, !dbg !115
  %cusan_bound227 = add i64 %cusan_rawPtrInt208, 4, !dbg !115
  %cusan_sizeBound228 = add i64 %cusan_alignedPtrInt224, %cusan_exactSize226, !dbg !115
  %cusan_isInvalid229 = icmp ugt i64 %cusan_bound227, %cusan_sizeBound228, !dbg !115
  %cusan_accessOff230 = sub i64 %cusan_rawPtrInt208, %cusan_alignedPtrInt224, !dbg !115
  %cusan_isInvalidLeft231 = icmp slt i64 %cusan_accessOff230, 8, !dbg !115
  %cusan_isInvalid232 = or i1 %cusan_isInvalid229, %cusan_isInvalidLeft231, !dbg !115
  %cusan_isInvalidFinal233 = or i1 %cusan_isInvalid232, %cusan_isInvalidPtr207, !dbg !115
  %cusan_isInvalidOrEpoch234 = or i1 %cusan_isInvalidFinal233, %cusan_isEpochInvalidOrPtr218, !dbg !115
  br i1 %cusan_isInvalidOrEpoch234, label %cusan_warn235, label %mem.cont236, !dbg !115, !prof !19

mem.cont236:                                      ; preds = %cusan_warn235, %mem.cont205
  %85 = load float, ptr %cusan_rawPtr209, align 4, !dbg !115, !tbaa !62, !cusan_instrumented !14
  %86 = fadd contract float %81, %85, !dbg !116
  %87 = add i32 %45, %70, !dbg !114
  %88 = sext i32 %87 to i64, !dbg !115
  %89 = getelementptr inbounds float, ptr %0, i64 %88, !dbg !115
  %cusan_origPtrInt82 = ptrtoint ptr %0 to i64, !dbg !115
  %cusan_gepPtrInt83 = ptrtoint ptr %89 to i64, !dbg !115
  %cusan_isLocalShifted84 = lshr i64 %cusan_origPtrInt82, 48, !dbg !115
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !115
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !115
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !115
  %cusan_tagPart88 = lshr i64 %cusan_origPtrInt82, %cusan_dynOff87, !dbg !115
  %cusan_tag89 = and i64 %cusan_tagPart88, 63, !dbg !115
  %cusan_shiftBaseSize90 = add i64 %cusan_tag89, 3, !dbg !115
  %cusan_leastBits91 = xor i64 %cusan_origPtrInt82, %cusan_gepPtrInt83, !dbg !115
  %cusan_isInvalid92 = lshr i64 %cusan_leastBits91, %cusan_shiftBaseSize90, !dbg !115
  %cusan_isInvalidCmp93 = icmp ugt i64 %cusan_isInvalid92, 0, !dbg !115
  %cusan_isInvalidZExt94 = zext i1 %cusan_isInvalidCmp93 to i64, !dbg !115
  %cusan_isInvalidShifted95 = shl i64 %cusan_isInvalidZExt94, 63, !dbg !115
  %cusan_newGEPInt96 = or i64 %cusan_gepPtrInt83, %cusan_isInvalidShifted95, !dbg !115
  %cusan_newGEP97 = inttoptr i64 %cusan_newGEPInt96 to ptr, !dbg !115
  %cusan_ptrInt237 = ptrtoint ptr %cusan_newGEP97 to i64, !dbg !115
  %cusan_isInvalidPtr238 = icmp uge i64 %cusan_ptrInt237, -9223372036854775808, !dbg !115
  %cusan_rawPtrInt239 = and i64 %cusan_ptrInt237, -1152640029630136321, !dbg !115
  %cusan_rawPtr240 = inttoptr i64 %cusan_rawPtrInt239 to ptr, !dbg !115
  %cusan_isLocalShifted241 = lshr i64 %cusan_ptrInt237, 48, !dbg !115
  %cusan_isLocal242 = and i64 %cusan_isLocalShifted241, 1, !dbg !115
  %cusan_dynOff243 = mul i64 %cusan_isLocal242, 8, !dbg !115
  %cusan_dynOff244 = add i64 %cusan_dynOff243, 41, !dbg !115
  %cusan_ptrEpoch245 = lshr i64 %cusan_ptrInt237, 54, !dbg !115
  %cusan_ptrEpochCast246 = trunc i64 %cusan_ptrEpoch245 to i8, !dbg !115
  %cusan_isEpochInvalid247 = icmp ugt i8 %cusan_ptrEpochCast246, %cusan_epochRem, !dbg !115
  %cusan_isLocali1248 = trunc i64 %cusan_isLocal242 to i1, !dbg !115
  %cusan_isEpochInvalidOrPtr249 = and i1 %cusan_isEpochInvalid247, %cusan_isLocali1248, !dbg !115
  %cusan_tagPart250 = lshr i64 %cusan_ptrInt237, %cusan_dynOff244, !dbg !115
  %cusan_tag251 = and i64 %cusan_tagPart250, 63, !dbg !115
  %cusan_alignMask252 = shl i64 8, %cusan_tag251, !dbg !115
  %cusan_alignMask253 = sub i64 %cusan_alignMask252, 1, !dbg !115
  %cusan_alignMask254 = xor i64 %cusan_alignMask253, -1, !dbg !115
  %cusan_alignedPtrInt255 = and i64 %cusan_rawPtrInt239, %cusan_alignMask254, !dbg !115
  %cusan_alignedPtr256 = inttoptr i64 %cusan_alignedPtrInt255 to ptr, !dbg !115
  %cusan_exactSize257 = load i64, ptr %cusan_alignedPtr256, align 8, !dbg !115
  %cusan_bound258 = add i64 %cusan_rawPtrInt239, 4, !dbg !115
  %cusan_sizeBound259 = add i64 %cusan_alignedPtrInt255, %cusan_exactSize257, !dbg !115
  %cusan_isInvalid260 = icmp ugt i64 %cusan_bound258, %cusan_sizeBound259, !dbg !115
  %cusan_accessOff261 = sub i64 %cusan_rawPtrInt239, %cusan_alignedPtrInt255, !dbg !115
  %cusan_isInvalidLeft262 = icmp slt i64 %cusan_accessOff261, 8, !dbg !115
  %cusan_isInvalid263 = or i1 %cusan_isInvalid260, %cusan_isInvalidLeft262, !dbg !115
  %cusan_isInvalidFinal264 = or i1 %cusan_isInvalid263, %cusan_isInvalidPtr238, !dbg !115
  %cusan_isInvalidOrEpoch265 = or i1 %cusan_isInvalidFinal264, %cusan_isEpochInvalidOrPtr249, !dbg !115
  br i1 %cusan_isInvalidOrEpoch265, label %cusan_warn266, label %mem.cont267, !dbg !115, !prof !19

mem.cont267:                                      ; preds = %cusan_warn266, %mem.cont236
  %90 = load float, ptr %cusan_rawPtr240, align 4, !dbg !115, !tbaa !62, !cusan_instrumented !14
  %91 = fadd contract float %86, %90, !dbg !116
  %92 = add nuw nsw i32 %70, 4, !dbg !117
  %93 = icmp eq i32 %92, %34, !dbg !106
  br i1 %93, label %.loopexit3.loopexit, label %69, !dbg !106, !llvm.loop !123

cusan_warn:                                       ; preds = %10
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !14
  br label %mem.cont, !dbg !98

cusan_warn111:                                    ; preds = %.loopexit4
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !112, !cusan_instrumented !14
  br label %mem.cont112, !dbg !112

cusan_warn142:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont143, !dbg !115

cusan_warn173:                                    ; preds = %69
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont174, !dbg !115

cusan_warn204:                                    ; preds = %mem.cont174
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont205, !dbg !115

cusan_warn235:                                    ; preds = %mem.cont205
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont236, !dbg !115

cusan_warn266:                                    ; preds = %mem.cont236
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont267, !dbg !115
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executepoolingCudaPfS_iiiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #0 !dbg !125 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !126
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !126
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !126
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !126
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !126
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !126
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !126
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !126
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !126
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !126
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !126
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !126
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !126
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !126
  %12 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !126
  %13 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !126
  %14 = add i32 %13, %12, !dbg !126
  %15 = add i32 %cusan_tid_x, %14, !dbg !126
  %16 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !126
  %17 = mul i32 %cusan_blk_z, %16, !dbg !126
  %18 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !126
  %19 = add i32 %18, %17, !dbg !126
  %20 = add i32 %cusan_blk_x, %19, !dbg !126
  %21 = mul i32 %20, %blockSize, !dbg !126
  %22 = add i32 %15, %21, !dbg !126
  %cusan_epochIdx = urem i32 %22, 524288, !dbg !126
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !126
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !126
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !126
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !126
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !126
  %23 = add i64 %cusan_lowerV, 1, !dbg !126
  %cusan_isInvalidRight = icmp ugt i64 %23, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !126
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !126
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !126
  %cusan_isInvalid106 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !126
  br i1 %cusan_isInvalid106, label %cusan_warn, label %mem.cont, !dbg !126, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %11
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !126
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !126
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !126
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !126
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !128
  %26 = mul i32 %10, %25, !dbg !130
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !131
  %28 = mul i32 %10, %27, !dbg !133
  %29 = icmp slt i32 %26, %3, !dbg !134
  %30 = icmp slt i32 %28, %4
  %31 = and i1 %29, %30, !dbg !135
  br i1 %31, label %32, label %.loopexit12, !dbg !135

32:                                               ; preds = %mem.cont
  %33 = add nsw i32 %26, %10
  %34 = icmp sgt i32 %10, 0, !dbg !136
  br i1 %34, label %35, label %.loopexit12, !dbg !137

35:                                               ; preds = %32
  %36 = add nsw i32 %28, %10
  %37 = sub nsw i32 %5, %9
  %38 = sub nsw i32 %4, %9
  %39 = sub nsw i32 %3, %9
  %40 = mul nsw i32 %7, %24
  %41 = mul nsw i32 %3, %24
  br label %42, !dbg !137

42:                                               ; preds = %53, %35
  %43 = phi i32 [ %26, %35 ], [ %54, %53 ]
  %44 = mul nsw i32 %43, %6, !dbg !138
  %45 = sub nsw i32 %44, %9, !dbg !139
  %46 = mul nsw i32 %45, %7, !dbg !140
  %47 = tail call i32 @llvm.smax.i32(i32 %46, i32 0), !dbg !141
  %48 = icmp slt i32 %43, %9
  %49 = select i1 %48, i32 %37, i32 %5
  %50 = icmp sgt i32 %43, %39
  %51 = add i32 %43, %41
  %52 = mul i32 %51, %4
  br label %56, !dbg !142

53:                                               ; preds = %mem.cont120
  %54 = add nsw i32 %43, 1, !dbg !143
  %55 = icmp slt i32 %54, %33, !dbg !136
  br i1 %55, label %42, label %.loopexit12.loopexit, !dbg !137, !llvm.loop !144

56:                                               ; preds = %mem.cont120, %42
  %57 = phi i32 [ %28, %42 ], [ %93, %mem.cont120 ]
  %58 = mul nsw i32 %57, %6, !dbg !146
  %59 = sub nsw i32 %58, %9, !dbg !147
  %60 = tail call i32 @llvm.smax.i32(i32 %59, i32 0), !dbg !148
  %61 = icmp slt i32 %57, %9, !dbg !149
  %62 = select i1 %61, i32 %37, i32 %5, !dbg !149
  %63 = icmp sgt i32 %57, %38, !dbg !150
  %64 = sub nsw i32 %8, %60, !dbg !150
  %65 = select i1 %63, i32 %64, i32 %62, !dbg !150
  br i1 %50, label %66, label %69, !dbg !151

66:                                               ; preds = %56
  %67 = sdiv i32 %47, %7, !dbg !152
  %68 = sub nsw i32 %7, %67, !dbg !153
  br label %69, !dbg !154

69:                                               ; preds = %66, %56
  %70 = phi i32 [ %68, %66 ], [ %49, %56 ], !dbg !155
  %71 = icmp sgt i32 %70, 0, !dbg !156
  br i1 %71, label %72, label %.loopexit11, !dbg !157

72:                                               ; preds = %69
  %73 = icmp sgt i32 %65, 0
  %74 = add nuw i32 %60, %47
  %75 = and i32 %65, 3
  %76 = icmp ult i32 %65, 4
  %77 = and i32 %65, 2147483644
  %78 = icmp eq i32 %75, 0
  br label %79, !dbg !157

79:                                               ; preds = %.loopexit, %72
  %80 = phi i32 [ 0, %72 ], [ %111, %.loopexit ]
  %81 = phi float [ 0.000000e+00, %72 ], [ %110, %.loopexit ]
  br i1 %73, label %82, label %.loopexit, !dbg !158

82:                                               ; preds = %79
  %83 = add i32 %80, %40
  %84 = mul i32 %83, %8
  %85 = add i32 %74, %84
  br i1 %76, label %.loopexit10, label %.preheader9, !dbg !158

.preheader9:                                      ; preds = %82
  %86 = add i32 %85, 1
  %87 = add i32 %85, 2
  %88 = add i32 %85, 3
  br label %113, !dbg !158

.loopexit11.loopexit:                             ; preds = %.loopexit
  br label %.loopexit11, !dbg !159

.loopexit11:                                      ; preds = %.loopexit11.loopexit, %69
  %89 = phi float [ 0.000000e+00, %69 ], [ %110, %.loopexit11.loopexit ], !dbg !160
  %90 = add nsw i32 %57, %52, !dbg !159
  %91 = sext i32 %90 to i64, !dbg !161
  %92 = getelementptr inbounds float, ptr %1, i64 %91, !dbg !161
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !162
  %cusan_gepPtrInt = ptrtoint ptr %92 to i64, !dbg !162
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !162
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !162
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !162
  %cusan_dynOff25 = add i64 %cusan_dynOff, 41, !dbg !162
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff25, !dbg !162
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !162
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !162
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !162
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !162
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !162
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !162
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !162
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !162
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !162
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !162
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !162
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !162
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !162
  %cusan_isLocalShifted107 = lshr i64 %cusan_ptrInt, 48, !dbg !162
  %cusan_isLocal108 = and i64 %cusan_isLocalShifted107, 1, !dbg !162
  %cusan_dynOff109 = mul i64 %cusan_isLocal108, 8, !dbg !162
  %cusan_dynOff110 = add i64 %cusan_dynOff109, 41, !dbg !162
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !162
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !162
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !162
  %cusan_isLocali1 = trunc i64 %cusan_isLocal108 to i1, !dbg !162
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !162
  %cusan_tagPart111 = lshr i64 %cusan_ptrInt, %cusan_dynOff110, !dbg !162
  %cusan_tag112 = and i64 %cusan_tagPart111, 63, !dbg !162
  %cusan_alignMask = shl i64 8, %cusan_tag112, !dbg !162
  %cusan_alignMask113 = sub i64 %cusan_alignMask, 1, !dbg !162
  %cusan_alignMask114 = xor i64 %cusan_alignMask113, -1, !dbg !162
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask114, !dbg !162
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !162
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !162
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !162
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !162
  %cusan_isInvalid115 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !162
  %cusan_accessOff116 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !162
  %cusan_isInvalidLeft117 = icmp slt i64 %cusan_accessOff116, 8, !dbg !162
  %cusan_isInvalid118 = or i1 %cusan_isInvalid115, %cusan_isInvalidLeft117, !dbg !162
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid118, %cusan_isInvalidPtr, !dbg !162
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !162
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn119, label %mem.cont120, !dbg !162, !prof !19

mem.cont120:                                      ; preds = %cusan_warn119, %.loopexit11
  store float %89, ptr %cusan_rawPtr, align 4, !dbg !162, !tbaa !62, !cusan_instrumented !14
  %93 = add nsw i32 %57, 1, !dbg !163
  %94 = icmp slt i32 %93, %36, !dbg !164
  br i1 %94, label %56, label %53, !dbg !142, !llvm.loop !165

.loopexit10.loopexit:                             ; preds = %mem.cont275
  br label %.loopexit10, !dbg !158

.loopexit10:                                      ; preds = %.loopexit10.loopexit, %82
  %95 = phi float [ poison, %82 ], [ %139, %.loopexit10.loopexit ]
  %96 = phi i32 [ 0, %82 ], [ %77, %.loopexit10.loopexit ]
  %97 = phi float [ %81, %82 ], [ %139, %.loopexit10.loopexit ]
  br i1 %78, label %.loopexit, label %.preheader.preheader, !dbg !158

.preheader.preheader:                             ; preds = %.loopexit10
  br label %.preheader, !dbg !158

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont151
  %98 = phi i32 [ %107, %mem.cont151 ], [ %96, %.preheader.preheader ]
  %99 = phi float [ %106, %mem.cont151 ], [ %97, %.preheader.preheader ]
  %100 = phi i32 [ %108, %mem.cont151 ], [ 0, %.preheader.preheader ]
  %101 = add i32 %98, %85, !dbg !167
  %102 = sext i32 %101 to i64, !dbg !168
  %103 = getelementptr inbounds float, ptr %0, i64 %102, !dbg !168
  %cusan_origPtrInt26 = ptrtoint ptr %0 to i64, !dbg !168
  %cusan_gepPtrInt27 = ptrtoint ptr %103 to i64, !dbg !168
  %cusan_isLocalShifted28 = lshr i64 %cusan_origPtrInt26, 48, !dbg !168
  %cusan_isLocal29 = and i64 %cusan_isLocalShifted28, 1, !dbg !168
  %cusan_dynOff30 = mul i64 %cusan_isLocal29, 8, !dbg !168
  %cusan_dynOff31 = add i64 %cusan_dynOff30, 41, !dbg !168
  %cusan_tagPart32 = lshr i64 %cusan_origPtrInt26, %cusan_dynOff31, !dbg !168
  %cusan_tag33 = and i64 %cusan_tagPart32, 63, !dbg !168
  %cusan_shiftBaseSize34 = add i64 %cusan_tag33, 3, !dbg !168
  %cusan_leastBits35 = xor i64 %cusan_origPtrInt26, %cusan_gepPtrInt27, !dbg !168
  %cusan_isInvalid36 = lshr i64 %cusan_leastBits35, %cusan_shiftBaseSize34, !dbg !168
  %cusan_isInvalidCmp37 = icmp ugt i64 %cusan_isInvalid36, 0, !dbg !168
  %cusan_isInvalidZExt38 = zext i1 %cusan_isInvalidCmp37 to i64, !dbg !168
  %cusan_isInvalidShifted39 = shl i64 %cusan_isInvalidZExt38, 63, !dbg !168
  %cusan_newGEPInt40 = or i64 %cusan_gepPtrInt27, %cusan_isInvalidShifted39, !dbg !168
  %cusan_newGEP41 = inttoptr i64 %cusan_newGEPInt40 to ptr, !dbg !168
  %cusan_ptrInt121 = ptrtoint ptr %cusan_newGEP41 to i64, !dbg !168
  %cusan_isInvalidPtr122 = icmp uge i64 %cusan_ptrInt121, -9223372036854775808, !dbg !168
  %cusan_rawPtrInt123 = and i64 %cusan_ptrInt121, -1152640029630136321, !dbg !168
  %cusan_rawPtr124 = inttoptr i64 %cusan_rawPtrInt123 to ptr, !dbg !168
  %cusan_isLocalShifted125 = lshr i64 %cusan_ptrInt121, 48, !dbg !168
  %cusan_isLocal126 = and i64 %cusan_isLocalShifted125, 1, !dbg !168
  %cusan_dynOff127 = mul i64 %cusan_isLocal126, 8, !dbg !168
  %cusan_dynOff128 = add i64 %cusan_dynOff127, 41, !dbg !168
  %cusan_ptrEpoch129 = lshr i64 %cusan_ptrInt121, 54, !dbg !168
  %cusan_ptrEpochCast130 = trunc i64 %cusan_ptrEpoch129 to i8, !dbg !168
  %cusan_isEpochInvalid131 = icmp ugt i8 %cusan_ptrEpochCast130, %cusan_epochRem, !dbg !168
  %cusan_isLocali1132 = trunc i64 %cusan_isLocal126 to i1, !dbg !168
  %cusan_isEpochInvalidOrPtr133 = and i1 %cusan_isEpochInvalid131, %cusan_isLocali1132, !dbg !168
  %cusan_tagPart134 = lshr i64 %cusan_ptrInt121, %cusan_dynOff128, !dbg !168
  %cusan_tag135 = and i64 %cusan_tagPart134, 63, !dbg !168
  %cusan_alignMask136 = shl i64 8, %cusan_tag135, !dbg !168
  %cusan_alignMask137 = sub i64 %cusan_alignMask136, 1, !dbg !168
  %cusan_alignMask138 = xor i64 %cusan_alignMask137, -1, !dbg !168
  %cusan_alignedPtrInt139 = and i64 %cusan_rawPtrInt123, %cusan_alignMask138, !dbg !168
  %cusan_alignedPtr140 = inttoptr i64 %cusan_alignedPtrInt139 to ptr, !dbg !168
  %cusan_exactSize141 = load i64, ptr %cusan_alignedPtr140, align 8, !dbg !168
  %cusan_bound142 = add i64 %cusan_rawPtrInt123, 4, !dbg !168
  %cusan_sizeBound143 = add i64 %cusan_alignedPtrInt139, %cusan_exactSize141, !dbg !168
  %cusan_isInvalid144 = icmp ugt i64 %cusan_bound142, %cusan_sizeBound143, !dbg !168
  %cusan_accessOff145 = sub i64 %cusan_rawPtrInt123, %cusan_alignedPtrInt139, !dbg !168
  %cusan_isInvalidLeft146 = icmp slt i64 %cusan_accessOff145, 8, !dbg !168
  %cusan_isInvalid147 = or i1 %cusan_isInvalid144, %cusan_isInvalidLeft146, !dbg !168
  %cusan_isInvalidFinal148 = or i1 %cusan_isInvalid147, %cusan_isInvalidPtr122, !dbg !168
  %cusan_isInvalidOrEpoch149 = or i1 %cusan_isInvalidFinal148, %cusan_isEpochInvalidOrPtr133, !dbg !168
  br i1 %cusan_isInvalidOrEpoch149, label %cusan_warn150, label %mem.cont151, !dbg !168, !prof !19

mem.cont151:                                      ; preds = %cusan_warn150, %.preheader
  %104 = load float, ptr %cusan_rawPtr124, align 4, !dbg !168, !tbaa !62, !cusan_instrumented !14
  %105 = fcmp contract olt float %99, %104, !dbg !169
  %106 = select i1 %105, float %104, float %99, !dbg !169
  %107 = add nuw nsw i32 %98, 1, !dbg !170
  %108 = add nuw nsw i32 %100, 1, !dbg !158
  %109 = icmp eq i32 %108, %75, !dbg !158
  br i1 %109, label %.loopexit.loopexit, label %.preheader, !dbg !158, !llvm.loop !171

.loopexit.loopexit:                               ; preds = %mem.cont151
  br label %.loopexit, !dbg !172

.loopexit:                                        ; preds = %.loopexit.loopexit, %.loopexit10, %79
  %110 = phi float [ %81, %79 ], [ %95, %.loopexit10 ], [ %106, %.loopexit.loopexit ], !dbg !155
  %111 = add nuw nsw i32 %80, 1, !dbg !172
  %112 = icmp eq i32 %111, %70, !dbg !156
  br i1 %112, label %.loopexit11.loopexit, label %79, !dbg !157, !llvm.loop !173

113:                                              ; preds = %.preheader9, %mem.cont275
  %114 = phi i32 [ %140, %mem.cont275 ], [ 0, %.preheader9 ]
  %115 = phi float [ %139, %mem.cont275 ], [ %81, %.preheader9 ]
  %116 = add i32 %114, %85, !dbg !167
  %117 = sext i32 %116 to i64, !dbg !168
  %118 = getelementptr inbounds float, ptr %0, i64 %117, !dbg !168
  %cusan_origPtrInt42 = ptrtoint ptr %0 to i64, !dbg !168
  %cusan_gepPtrInt43 = ptrtoint ptr %118 to i64, !dbg !168
  %cusan_isLocalShifted44 = lshr i64 %cusan_origPtrInt42, 48, !dbg !168
  %cusan_isLocal45 = and i64 %cusan_isLocalShifted44, 1, !dbg !168
  %cusan_dynOff46 = mul i64 %cusan_isLocal45, 8, !dbg !168
  %cusan_dynOff47 = add i64 %cusan_dynOff46, 41, !dbg !168
  %cusan_tagPart48 = lshr i64 %cusan_origPtrInt42, %cusan_dynOff47, !dbg !168
  %cusan_tag49 = and i64 %cusan_tagPart48, 63, !dbg !168
  %cusan_shiftBaseSize50 = add i64 %cusan_tag49, 3, !dbg !168
  %cusan_leastBits51 = xor i64 %cusan_origPtrInt42, %cusan_gepPtrInt43, !dbg !168
  %cusan_isInvalid52 = lshr i64 %cusan_leastBits51, %cusan_shiftBaseSize50, !dbg !168
  %cusan_isInvalidCmp53 = icmp ugt i64 %cusan_isInvalid52, 0, !dbg !168
  %cusan_isInvalidZExt54 = zext i1 %cusan_isInvalidCmp53 to i64, !dbg !168
  %cusan_isInvalidShifted55 = shl i64 %cusan_isInvalidZExt54, 63, !dbg !168
  %cusan_newGEPInt56 = or i64 %cusan_gepPtrInt43, %cusan_isInvalidShifted55, !dbg !168
  %cusan_newGEP57 = inttoptr i64 %cusan_newGEPInt56 to ptr, !dbg !168
  %cusan_ptrInt152 = ptrtoint ptr %cusan_newGEP57 to i64, !dbg !168
  %cusan_isInvalidPtr153 = icmp uge i64 %cusan_ptrInt152, -9223372036854775808, !dbg !168
  %cusan_rawPtrInt154 = and i64 %cusan_ptrInt152, -1152640029630136321, !dbg !168
  %cusan_rawPtr155 = inttoptr i64 %cusan_rawPtrInt154 to ptr, !dbg !168
  %cusan_isLocalShifted156 = lshr i64 %cusan_ptrInt152, 48, !dbg !168
  %cusan_isLocal157 = and i64 %cusan_isLocalShifted156, 1, !dbg !168
  %cusan_dynOff158 = mul i64 %cusan_isLocal157, 8, !dbg !168
  %cusan_dynOff159 = add i64 %cusan_dynOff158, 41, !dbg !168
  %cusan_ptrEpoch160 = lshr i64 %cusan_ptrInt152, 54, !dbg !168
  %cusan_ptrEpochCast161 = trunc i64 %cusan_ptrEpoch160 to i8, !dbg !168
  %cusan_isEpochInvalid162 = icmp ugt i8 %cusan_ptrEpochCast161, %cusan_epochRem, !dbg !168
  %cusan_isLocali1163 = trunc i64 %cusan_isLocal157 to i1, !dbg !168
  %cusan_isEpochInvalidOrPtr164 = and i1 %cusan_isEpochInvalid162, %cusan_isLocali1163, !dbg !168
  %cusan_tagPart165 = lshr i64 %cusan_ptrInt152, %cusan_dynOff159, !dbg !168
  %cusan_tag166 = and i64 %cusan_tagPart165, 63, !dbg !168
  %cusan_alignMask167 = shl i64 8, %cusan_tag166, !dbg !168
  %cusan_alignMask168 = sub i64 %cusan_alignMask167, 1, !dbg !168
  %cusan_alignMask169 = xor i64 %cusan_alignMask168, -1, !dbg !168
  %cusan_alignedPtrInt170 = and i64 %cusan_rawPtrInt154, %cusan_alignMask169, !dbg !168
  %cusan_alignedPtr171 = inttoptr i64 %cusan_alignedPtrInt170 to ptr, !dbg !168
  %cusan_exactSize172 = load i64, ptr %cusan_alignedPtr171, align 8, !dbg !168
  %cusan_bound173 = add i64 %cusan_rawPtrInt154, 4, !dbg !168
  %cusan_sizeBound174 = add i64 %cusan_alignedPtrInt170, %cusan_exactSize172, !dbg !168
  %cusan_isInvalid175 = icmp ugt i64 %cusan_bound173, %cusan_sizeBound174, !dbg !168
  %cusan_accessOff176 = sub i64 %cusan_rawPtrInt154, %cusan_alignedPtrInt170, !dbg !168
  %cusan_isInvalidLeft177 = icmp slt i64 %cusan_accessOff176, 8, !dbg !168
  %cusan_isInvalid178 = or i1 %cusan_isInvalid175, %cusan_isInvalidLeft177, !dbg !168
  %cusan_isInvalidFinal179 = or i1 %cusan_isInvalid178, %cusan_isInvalidPtr153, !dbg !168
  %cusan_isInvalidOrEpoch180 = or i1 %cusan_isInvalidFinal179, %cusan_isEpochInvalidOrPtr164, !dbg !168
  br i1 %cusan_isInvalidOrEpoch180, label %cusan_warn181, label %mem.cont182, !dbg !168, !prof !19

mem.cont182:                                      ; preds = %cusan_warn181, %113
  %119 = load float, ptr %cusan_rawPtr155, align 4, !dbg !168, !tbaa !62, !cusan_instrumented !14
  %120 = fcmp contract olt float %115, %119, !dbg !169
  %121 = select i1 %120, float %119, float %115, !dbg !169
  %122 = add i32 %86, %114, !dbg !167
  %123 = sext i32 %122 to i64, !dbg !168
  %124 = getelementptr inbounds float, ptr %0, i64 %123, !dbg !168
  %cusan_origPtrInt58 = ptrtoint ptr %0 to i64, !dbg !168
  %cusan_gepPtrInt59 = ptrtoint ptr %124 to i64, !dbg !168
  %cusan_isLocalShifted60 = lshr i64 %cusan_origPtrInt58, 48, !dbg !168
  %cusan_isLocal61 = and i64 %cusan_isLocalShifted60, 1, !dbg !168
  %cusan_dynOff62 = mul i64 %cusan_isLocal61, 8, !dbg !168
  %cusan_dynOff63 = add i64 %cusan_dynOff62, 41, !dbg !168
  %cusan_tagPart64 = lshr i64 %cusan_origPtrInt58, %cusan_dynOff63, !dbg !168
  %cusan_tag65 = and i64 %cusan_tagPart64, 63, !dbg !168
  %cusan_shiftBaseSize66 = add i64 %cusan_tag65, 3, !dbg !168
  %cusan_leastBits67 = xor i64 %cusan_origPtrInt58, %cusan_gepPtrInt59, !dbg !168
  %cusan_isInvalid68 = lshr i64 %cusan_leastBits67, %cusan_shiftBaseSize66, !dbg !168
  %cusan_isInvalidCmp69 = icmp ugt i64 %cusan_isInvalid68, 0, !dbg !168
  %cusan_isInvalidZExt70 = zext i1 %cusan_isInvalidCmp69 to i64, !dbg !168
  %cusan_isInvalidShifted71 = shl i64 %cusan_isInvalidZExt70, 63, !dbg !168
  %cusan_newGEPInt72 = or i64 %cusan_gepPtrInt59, %cusan_isInvalidShifted71, !dbg !168
  %cusan_newGEP73 = inttoptr i64 %cusan_newGEPInt72 to ptr, !dbg !168
  %cusan_ptrInt183 = ptrtoint ptr %cusan_newGEP73 to i64, !dbg !168
  %cusan_isInvalidPtr184 = icmp uge i64 %cusan_ptrInt183, -9223372036854775808, !dbg !168
  %cusan_rawPtrInt185 = and i64 %cusan_ptrInt183, -1152640029630136321, !dbg !168
  %cusan_rawPtr186 = inttoptr i64 %cusan_rawPtrInt185 to ptr, !dbg !168
  %cusan_isLocalShifted187 = lshr i64 %cusan_ptrInt183, 48, !dbg !168
  %cusan_isLocal188 = and i64 %cusan_isLocalShifted187, 1, !dbg !168
  %cusan_dynOff189 = mul i64 %cusan_isLocal188, 8, !dbg !168
  %cusan_dynOff190 = add i64 %cusan_dynOff189, 41, !dbg !168
  %cusan_ptrEpoch191 = lshr i64 %cusan_ptrInt183, 54, !dbg !168
  %cusan_ptrEpochCast192 = trunc i64 %cusan_ptrEpoch191 to i8, !dbg !168
  %cusan_isEpochInvalid193 = icmp ugt i8 %cusan_ptrEpochCast192, %cusan_epochRem, !dbg !168
  %cusan_isLocali1194 = trunc i64 %cusan_isLocal188 to i1, !dbg !168
  %cusan_isEpochInvalidOrPtr195 = and i1 %cusan_isEpochInvalid193, %cusan_isLocali1194, !dbg !168
  %cusan_tagPart196 = lshr i64 %cusan_ptrInt183, %cusan_dynOff190, !dbg !168
  %cusan_tag197 = and i64 %cusan_tagPart196, 63, !dbg !168
  %cusan_alignMask198 = shl i64 8, %cusan_tag197, !dbg !168
  %cusan_alignMask199 = sub i64 %cusan_alignMask198, 1, !dbg !168
  %cusan_alignMask200 = xor i64 %cusan_alignMask199, -1, !dbg !168
  %cusan_alignedPtrInt201 = and i64 %cusan_rawPtrInt185, %cusan_alignMask200, !dbg !168
  %cusan_alignedPtr202 = inttoptr i64 %cusan_alignedPtrInt201 to ptr, !dbg !168
  %cusan_exactSize203 = load i64, ptr %cusan_alignedPtr202, align 8, !dbg !168
  %cusan_bound204 = add i64 %cusan_rawPtrInt185, 4, !dbg !168
  %cusan_sizeBound205 = add i64 %cusan_alignedPtrInt201, %cusan_exactSize203, !dbg !168
  %cusan_isInvalid206 = icmp ugt i64 %cusan_bound204, %cusan_sizeBound205, !dbg !168
  %cusan_accessOff207 = sub i64 %cusan_rawPtrInt185, %cusan_alignedPtrInt201, !dbg !168
  %cusan_isInvalidLeft208 = icmp slt i64 %cusan_accessOff207, 8, !dbg !168
  %cusan_isInvalid209 = or i1 %cusan_isInvalid206, %cusan_isInvalidLeft208, !dbg !168
  %cusan_isInvalidFinal210 = or i1 %cusan_isInvalid209, %cusan_isInvalidPtr184, !dbg !168
  %cusan_isInvalidOrEpoch211 = or i1 %cusan_isInvalidFinal210, %cusan_isEpochInvalidOrPtr195, !dbg !168
  br i1 %cusan_isInvalidOrEpoch211, label %cusan_warn212, label %mem.cont213, !dbg !168, !prof !19

mem.cont213:                                      ; preds = %cusan_warn212, %mem.cont182
  %125 = load float, ptr %cusan_rawPtr186, align 4, !dbg !168, !tbaa !62, !cusan_instrumented !14
  %126 = fcmp contract olt float %121, %125, !dbg !169
  %127 = select i1 %126, float %125, float %121, !dbg !169
  %128 = add i32 %87, %114, !dbg !167
  %129 = sext i32 %128 to i64, !dbg !168
  %130 = getelementptr inbounds float, ptr %0, i64 %129, !dbg !168
  %cusan_origPtrInt74 = ptrtoint ptr %0 to i64, !dbg !168
  %cusan_gepPtrInt75 = ptrtoint ptr %130 to i64, !dbg !168
  %cusan_isLocalShifted76 = lshr i64 %cusan_origPtrInt74, 48, !dbg !168
  %cusan_isLocal77 = and i64 %cusan_isLocalShifted76, 1, !dbg !168
  %cusan_dynOff78 = mul i64 %cusan_isLocal77, 8, !dbg !168
  %cusan_dynOff79 = add i64 %cusan_dynOff78, 41, !dbg !168
  %cusan_tagPart80 = lshr i64 %cusan_origPtrInt74, %cusan_dynOff79, !dbg !168
  %cusan_tag81 = and i64 %cusan_tagPart80, 63, !dbg !168
  %cusan_shiftBaseSize82 = add i64 %cusan_tag81, 3, !dbg !168
  %cusan_leastBits83 = xor i64 %cusan_origPtrInt74, %cusan_gepPtrInt75, !dbg !168
  %cusan_isInvalid84 = lshr i64 %cusan_leastBits83, %cusan_shiftBaseSize82, !dbg !168
  %cusan_isInvalidCmp85 = icmp ugt i64 %cusan_isInvalid84, 0, !dbg !168
  %cusan_isInvalidZExt86 = zext i1 %cusan_isInvalidCmp85 to i64, !dbg !168
  %cusan_isInvalidShifted87 = shl i64 %cusan_isInvalidZExt86, 63, !dbg !168
  %cusan_newGEPInt88 = or i64 %cusan_gepPtrInt75, %cusan_isInvalidShifted87, !dbg !168
  %cusan_newGEP89 = inttoptr i64 %cusan_newGEPInt88 to ptr, !dbg !168
  %cusan_ptrInt214 = ptrtoint ptr %cusan_newGEP89 to i64, !dbg !168
  %cusan_isInvalidPtr215 = icmp uge i64 %cusan_ptrInt214, -9223372036854775808, !dbg !168
  %cusan_rawPtrInt216 = and i64 %cusan_ptrInt214, -1152640029630136321, !dbg !168
  %cusan_rawPtr217 = inttoptr i64 %cusan_rawPtrInt216 to ptr, !dbg !168
  %cusan_isLocalShifted218 = lshr i64 %cusan_ptrInt214, 48, !dbg !168
  %cusan_isLocal219 = and i64 %cusan_isLocalShifted218, 1, !dbg !168
  %cusan_dynOff220 = mul i64 %cusan_isLocal219, 8, !dbg !168
  %cusan_dynOff221 = add i64 %cusan_dynOff220, 41, !dbg !168
  %cusan_ptrEpoch222 = lshr i64 %cusan_ptrInt214, 54, !dbg !168
  %cusan_ptrEpochCast223 = trunc i64 %cusan_ptrEpoch222 to i8, !dbg !168
  %cusan_isEpochInvalid224 = icmp ugt i8 %cusan_ptrEpochCast223, %cusan_epochRem, !dbg !168
  %cusan_isLocali1225 = trunc i64 %cusan_isLocal219 to i1, !dbg !168
  %cusan_isEpochInvalidOrPtr226 = and i1 %cusan_isEpochInvalid224, %cusan_isLocali1225, !dbg !168
  %cusan_tagPart227 = lshr i64 %cusan_ptrInt214, %cusan_dynOff221, !dbg !168
  %cusan_tag228 = and i64 %cusan_tagPart227, 63, !dbg !168
  %cusan_alignMask229 = shl i64 8, %cusan_tag228, !dbg !168
  %cusan_alignMask230 = sub i64 %cusan_alignMask229, 1, !dbg !168
  %cusan_alignMask231 = xor i64 %cusan_alignMask230, -1, !dbg !168
  %cusan_alignedPtrInt232 = and i64 %cusan_rawPtrInt216, %cusan_alignMask231, !dbg !168
  %cusan_alignedPtr233 = inttoptr i64 %cusan_alignedPtrInt232 to ptr, !dbg !168
  %cusan_exactSize234 = load i64, ptr %cusan_alignedPtr233, align 8, !dbg !168
  %cusan_bound235 = add i64 %cusan_rawPtrInt216, 4, !dbg !168
  %cusan_sizeBound236 = add i64 %cusan_alignedPtrInt232, %cusan_exactSize234, !dbg !168
  %cusan_isInvalid237 = icmp ugt i64 %cusan_bound235, %cusan_sizeBound236, !dbg !168
  %cusan_accessOff238 = sub i64 %cusan_rawPtrInt216, %cusan_alignedPtrInt232, !dbg !168
  %cusan_isInvalidLeft239 = icmp slt i64 %cusan_accessOff238, 8, !dbg !168
  %cusan_isInvalid240 = or i1 %cusan_isInvalid237, %cusan_isInvalidLeft239, !dbg !168
  %cusan_isInvalidFinal241 = or i1 %cusan_isInvalid240, %cusan_isInvalidPtr215, !dbg !168
  %cusan_isInvalidOrEpoch242 = or i1 %cusan_isInvalidFinal241, %cusan_isEpochInvalidOrPtr226, !dbg !168
  br i1 %cusan_isInvalidOrEpoch242, label %cusan_warn243, label %mem.cont244, !dbg !168, !prof !19

mem.cont244:                                      ; preds = %cusan_warn243, %mem.cont213
  %131 = load float, ptr %cusan_rawPtr217, align 4, !dbg !168, !tbaa !62, !cusan_instrumented !14
  %132 = fcmp contract olt float %127, %131, !dbg !169
  %133 = select i1 %132, float %131, float %127, !dbg !169
  %134 = add i32 %88, %114, !dbg !167
  %135 = sext i32 %134 to i64, !dbg !168
  %136 = getelementptr inbounds float, ptr %0, i64 %135, !dbg !168
  %cusan_origPtrInt90 = ptrtoint ptr %0 to i64, !dbg !168
  %cusan_gepPtrInt91 = ptrtoint ptr %136 to i64, !dbg !168
  %cusan_isLocalShifted92 = lshr i64 %cusan_origPtrInt90, 48, !dbg !168
  %cusan_isLocal93 = and i64 %cusan_isLocalShifted92, 1, !dbg !168
  %cusan_dynOff94 = mul i64 %cusan_isLocal93, 8, !dbg !168
  %cusan_dynOff95 = add i64 %cusan_dynOff94, 41, !dbg !168
  %cusan_tagPart96 = lshr i64 %cusan_origPtrInt90, %cusan_dynOff95, !dbg !168
  %cusan_tag97 = and i64 %cusan_tagPart96, 63, !dbg !168
  %cusan_shiftBaseSize98 = add i64 %cusan_tag97, 3, !dbg !168
  %cusan_leastBits99 = xor i64 %cusan_origPtrInt90, %cusan_gepPtrInt91, !dbg !168
  %cusan_isInvalid100 = lshr i64 %cusan_leastBits99, %cusan_shiftBaseSize98, !dbg !168
  %cusan_isInvalidCmp101 = icmp ugt i64 %cusan_isInvalid100, 0, !dbg !168
  %cusan_isInvalidZExt102 = zext i1 %cusan_isInvalidCmp101 to i64, !dbg !168
  %cusan_isInvalidShifted103 = shl i64 %cusan_isInvalidZExt102, 63, !dbg !168
  %cusan_newGEPInt104 = or i64 %cusan_gepPtrInt91, %cusan_isInvalidShifted103, !dbg !168
  %cusan_newGEP105 = inttoptr i64 %cusan_newGEPInt104 to ptr, !dbg !168
  %cusan_ptrInt245 = ptrtoint ptr %cusan_newGEP105 to i64, !dbg !168
  %cusan_isInvalidPtr246 = icmp uge i64 %cusan_ptrInt245, -9223372036854775808, !dbg !168
  %cusan_rawPtrInt247 = and i64 %cusan_ptrInt245, -1152640029630136321, !dbg !168
  %cusan_rawPtr248 = inttoptr i64 %cusan_rawPtrInt247 to ptr, !dbg !168
  %cusan_isLocalShifted249 = lshr i64 %cusan_ptrInt245, 48, !dbg !168
  %cusan_isLocal250 = and i64 %cusan_isLocalShifted249, 1, !dbg !168
  %cusan_dynOff251 = mul i64 %cusan_isLocal250, 8, !dbg !168
  %cusan_dynOff252 = add i64 %cusan_dynOff251, 41, !dbg !168
  %cusan_ptrEpoch253 = lshr i64 %cusan_ptrInt245, 54, !dbg !168
  %cusan_ptrEpochCast254 = trunc i64 %cusan_ptrEpoch253 to i8, !dbg !168
  %cusan_isEpochInvalid255 = icmp ugt i8 %cusan_ptrEpochCast254, %cusan_epochRem, !dbg !168
  %cusan_isLocali1256 = trunc i64 %cusan_isLocal250 to i1, !dbg !168
  %cusan_isEpochInvalidOrPtr257 = and i1 %cusan_isEpochInvalid255, %cusan_isLocali1256, !dbg !168
  %cusan_tagPart258 = lshr i64 %cusan_ptrInt245, %cusan_dynOff252, !dbg !168
  %cusan_tag259 = and i64 %cusan_tagPart258, 63, !dbg !168
  %cusan_alignMask260 = shl i64 8, %cusan_tag259, !dbg !168
  %cusan_alignMask261 = sub i64 %cusan_alignMask260, 1, !dbg !168
  %cusan_alignMask262 = xor i64 %cusan_alignMask261, -1, !dbg !168
  %cusan_alignedPtrInt263 = and i64 %cusan_rawPtrInt247, %cusan_alignMask262, !dbg !168
  %cusan_alignedPtr264 = inttoptr i64 %cusan_alignedPtrInt263 to ptr, !dbg !168
  %cusan_exactSize265 = load i64, ptr %cusan_alignedPtr264, align 8, !dbg !168
  %cusan_bound266 = add i64 %cusan_rawPtrInt247, 4, !dbg !168
  %cusan_sizeBound267 = add i64 %cusan_alignedPtrInt263, %cusan_exactSize265, !dbg !168
  %cusan_isInvalid268 = icmp ugt i64 %cusan_bound266, %cusan_sizeBound267, !dbg !168
  %cusan_accessOff269 = sub i64 %cusan_rawPtrInt247, %cusan_alignedPtrInt263, !dbg !168
  %cusan_isInvalidLeft270 = icmp slt i64 %cusan_accessOff269, 8, !dbg !168
  %cusan_isInvalid271 = or i1 %cusan_isInvalid268, %cusan_isInvalidLeft270, !dbg !168
  %cusan_isInvalidFinal272 = or i1 %cusan_isInvalid271, %cusan_isInvalidPtr246, !dbg !168
  %cusan_isInvalidOrEpoch273 = or i1 %cusan_isInvalidFinal272, %cusan_isEpochInvalidOrPtr257, !dbg !168
  br i1 %cusan_isInvalidOrEpoch273, label %cusan_warn274, label %mem.cont275, !dbg !168, !prof !19

mem.cont275:                                      ; preds = %cusan_warn274, %mem.cont244
  %137 = load float, ptr %cusan_rawPtr248, align 4, !dbg !168, !tbaa !62, !cusan_instrumented !14
  %138 = fcmp contract olt float %133, %137, !dbg !169
  %139 = select i1 %138, float %137, float %133, !dbg !169
  %140 = add nuw nsw i32 %114, 4, !dbg !170
  %141 = icmp eq i32 %140, %77, !dbg !158
  br i1 %141, label %.loopexit10.loopexit, label %113, !dbg !158, !llvm.loop !175

.loopexit12.loopexit:                             ; preds = %53
  br label %.loopexit12, !dbg !177

.loopexit12:                                      ; preds = %.loopexit12.loopexit, %32, %mem.cont
  ret void, !dbg !177

cusan_warn:                                       ; preds = %11
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !126, !cusan_instrumented !14
  br label %mem.cont, !dbg !126

cusan_warn119:                                    ; preds = %.loopexit11
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !162, !cusan_instrumented !14
  br label %mem.cont120, !dbg !162

cusan_warn150:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !168, !cusan_instrumented !14
  br label %mem.cont151, !dbg !168

cusan_warn181:                                    ; preds = %113
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !168, !cusan_instrumented !14
  br label %mem.cont182, !dbg !168

cusan_warn212:                                    ; preds = %mem.cont182
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !168, !cusan_instrumented !14
  br label %mem.cont213, !dbg !168

cusan_warn243:                                    ; preds = %mem.cont213
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !168, !cusan_instrumented !14
  br label %mem.cont244, !dbg !168

cusan_warn274:                                    ; preds = %mem.cont244
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !168, !cusan_instrumented !14
  br label %mem.cont275, !dbg !168
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z30execute3DconvolutionCuda_splitPfS_S_S_iiiiiiiii(ptr noundef readnone captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11, i32 noundef %12) local_unnamed_addr #0 !dbg !178 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !179
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !179
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !179
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !179
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !179
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !179
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !179
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !179
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !179
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !179
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !179
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !179
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !179
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !179
  %14 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !179
  %15 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !179
  %16 = add i32 %15, %14, !dbg !179
  %17 = add i32 %cusan_tid_x, %16, !dbg !179
  %18 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !179
  %19 = mul i32 %cusan_blk_z, %18, !dbg !179
  %20 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !179
  %21 = add i32 %20, %19, !dbg !179
  %22 = add i32 %cusan_blk_x, %21, !dbg !179
  %23 = mul i32 %22, %blockSize, !dbg !179
  %24 = add i32 %17, %23, !dbg !179
  %cusan_epochIdx = urem i32 %24, 524288, !dbg !179
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !179
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !179
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !179
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !179
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !179
  %25 = add i64 %cusan_lowerV, 1, !dbg !179
  %cusan_isInvalidRight = icmp ugt i64 %25, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !179
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !179
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !179
  %cusan_isInvalid123 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !179
  br i1 %cusan_isInvalid123, label %cusan_warn, label %mem.cont, !dbg !179, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %13
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !179
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !179
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !179
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !179
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !181
  %28 = mul i32 %12, %27, !dbg !183
  %29 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !184
  %30 = mul i32 %12, %29, !dbg !186
  %31 = icmp slt i32 %28, %5, !dbg !187
  %32 = icmp slt i32 %30, %6
  %33 = and i1 %31, %32, !dbg !188
  br i1 %33, label %34, label %.loopexit13, !dbg !188

34:                                               ; preds = %mem.cont
  %35 = add nsw i32 %28, %12
  %36 = icmp sgt i32 %12, 0, !dbg !189
  br i1 %36, label %37, label %.loopexit13, !dbg !190

37:                                               ; preds = %34
  %38 = add nsw i32 %30, %12
  %39 = sub nsw i32 %11, %9
  %40 = icmp sgt i32 %10, 0
  %41 = mul i32 %10, %26
  %42 = mul nsw i32 %5, %26
  br label %43, !dbg !190

43:                                               ; preds = %56, %37
  %44 = phi i32 [ %28, %37 ], [ %57, %56 ]
  %45 = mul nsw i32 %44, %7, !dbg !191
  %46 = sub nsw i32 %45, %9, !dbg !192
  %47 = mul nsw i32 %46, %11, !dbg !193
  %48 = tail call i32 @llvm.smax.i32(i32 %47, i32 0), !dbg !194
  %49 = icmp slt i32 %45, %9
  %50 = sub nsw i32 %9, %45
  %51 = select i1 %49, i32 %50, i32 0
  %52 = sub nsw i32 %8, %51
  %53 = icmp slt i32 %45, %39
  %54 = add i32 %44, %42
  %55 = mul i32 %54, %6
  br label %59, !dbg !195

56:                                               ; preds = %156
  %57 = add nsw i32 %44, 1, !dbg !196
  %58 = icmp slt i32 %57, %35, !dbg !189
  br i1 %58, label %43, label %.loopexit13.loopexit, !dbg !190, !llvm.loop !197

59:                                               ; preds = %156, %43
  %60 = phi i32 [ %30, %43 ], [ %157, %156 ]
  %61 = mul nsw i32 %60, %7, !dbg !199
  %62 = sub nsw i32 %61, %9, !dbg !200
  %63 = tail call i32 @llvm.smax.i32(i32 %62, i32 0), !dbg !201
  %64 = icmp slt i32 %61, %9, !dbg !202
  %65 = sub nsw i32 %9, %61, !dbg !202
  %66 = select i1 %64, i32 %65, i32 0, !dbg !202
  %67 = sub nsw i32 %8, %66, !dbg !202
  %68 = icmp slt i32 %61, %39, !dbg !203
  %69 = sub nsw i32 %11, %63, !dbg !203
  %70 = select i1 %68, i32 %67, i32 %69, !dbg !203
  br i1 %53, label %74, label %71, !dbg !204

71:                                               ; preds = %59
  %72 = sdiv i32 %48, %11, !dbg !205
  %73 = sub nsw i32 %11, %72, !dbg !206
  br label %74, !dbg !207

74:                                               ; preds = %71, %59
  %75 = phi i32 [ %73, %71 ], [ %52, %59 ], !dbg !208
  br i1 %40, label %76, label %.loopexit12, !dbg !209

76:                                               ; preds = %74
  %77 = icmp sgt i32 %75, 0
  %78 = icmp sgt i32 %70, 0
  %79 = add nuw i32 %63, %48
  %80 = and i32 %70, 1
  %81 = icmp eq i32 %70, 1
  %82 = and i32 %70, 2147483646
  %83 = icmp eq i32 %80, 0
  br label %84, !dbg !209

84:                                               ; preds = %.loopexit11, %76
  %85 = phi i32 [ 0, %76 ], [ %107, %.loopexit11 ]
  %86 = phi float [ 0.000000e+00, %76 ], [ %106, %.loopexit11 ]
  br i1 %77, label %87, label %.loopexit11, !dbg !210

87:                                               ; preds = %84
  %88 = mul nsw i32 %85, %11
  %89 = add i32 %85, %41
  %90 = mul i32 %89, %8
  %91 = add i32 %90, %51, !dbg !210
  br label %96, !dbg !210

.loopexit12.loopexit:                             ; preds = %.loopexit11
  br label %.loopexit12, !dbg !211

.loopexit12:                                      ; preds = %.loopexit12.loopexit, %74
  %92 = phi float [ 0.000000e+00, %74 ], [ %106, %.loopexit12.loopexit ], !dbg !212
  %93 = icmp sgt i32 %70, 0, !dbg !211
  %94 = icmp sgt i32 %75, 0
  %95 = select i1 %93, i1 %94, i1 false, !dbg !213
  br i1 %95, label %152, label %156, !dbg !213

96:                                               ; preds = %123, %87
  %97 = phi i32 [ 0, %87 ], [ %125, %123 ]
  %98 = phi float [ %86, %87 ], [ %124, %123 ]
  br i1 %78, label %99, label %123, !dbg !214

99:                                               ; preds = %96
  %100 = add i32 %97, %88
  %101 = mul i32 %100, %11
  %102 = add i32 %79, %101
  %103 = add i32 %91, %97
  %104 = mul i32 %103, %8
  %105 = add i32 %104, %66
  br i1 %81, label %.loopexit, label %.preheader.preheader, !dbg !214

.preheader.preheader:                             ; preds = %99
  br label %.preheader, !dbg !214

.loopexit11.loopexit:                             ; preds = %123
  br label %.loopexit11, !dbg !215

.loopexit11:                                      ; preds = %.loopexit11.loopexit, %84
  %106 = phi float [ %86, %84 ], [ %124, %.loopexit11.loopexit ], !dbg !212
  %107 = add nuw nsw i32 %85, 1, !dbg !215
  %108 = icmp eq i32 %107, %10, !dbg !216
  br i1 %108, label %.loopexit12.loopexit, label %84, !dbg !209, !llvm.loop !217

.loopexit.loopexit:                               ; preds = %mem.cont292
  br label %.loopexit, !dbg !214

.loopexit:                                        ; preds = %.loopexit.loopexit, %99
  %109 = phi float [ poison, %99 ], [ %149, %.loopexit.loopexit ]
  %110 = phi i32 [ 0, %99 ], [ %82, %.loopexit.loopexit ]
  %111 = phi float [ %98, %99 ], [ %149, %.loopexit.loopexit ]
  br i1 %83, label %123, label %112, !dbg !214

112:                                              ; preds = %.loopexit
  %113 = add i32 %110, %102, !dbg !219
  %114 = sext i32 %113 to i64, !dbg !220
  %115 = getelementptr inbounds float, ptr %1, i64 %114, !dbg !220
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !220
  %cusan_gepPtrInt = ptrtoint ptr %115 to i64, !dbg !220
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !220
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !220
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !220
  %cusan_dynOff26 = add i64 %cusan_dynOff, 41, !dbg !220
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff26, !dbg !220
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
  %cusan_isLocalShifted124 = lshr i64 %cusan_ptrInt, 48, !dbg !220
  %cusan_isLocal125 = and i64 %cusan_isLocalShifted124, 1, !dbg !220
  %cusan_dynOff126 = mul i64 %cusan_isLocal125, 8, !dbg !220
  %cusan_dynOff127 = add i64 %cusan_dynOff126, 41, !dbg !220
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !220
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !220
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !220
  %cusan_isLocali1 = trunc i64 %cusan_isLocal125 to i1, !dbg !220
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !220
  %cusan_tagPart128 = lshr i64 %cusan_ptrInt, %cusan_dynOff127, !dbg !220
  %cusan_tag129 = and i64 %cusan_tagPart128, 63, !dbg !220
  %cusan_alignMask = shl i64 8, %cusan_tag129, !dbg !220
  %cusan_alignMask130 = sub i64 %cusan_alignMask, 1, !dbg !220
  %cusan_alignMask131 = xor i64 %cusan_alignMask130, -1, !dbg !220
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask131, !dbg !220
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !220
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !220
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !220
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !220
  %cusan_isInvalid132 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !220
  %cusan_accessOff133 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !220
  %cusan_isInvalidLeft134 = icmp slt i64 %cusan_accessOff133, 8, !dbg !220
  %cusan_isInvalid135 = or i1 %cusan_isInvalid132, %cusan_isInvalidLeft134, !dbg !220
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid135, %cusan_isInvalidPtr, !dbg !220
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !220
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn136, label %mem.cont137, !dbg !220, !prof !19

mem.cont137:                                      ; preds = %cusan_warn136, %112
  %116 = load float, ptr %cusan_rawPtr, align 4, !dbg !220, !tbaa !62, !cusan_instrumented !14
  %117 = add i32 %110, %105, !dbg !221
  %118 = sext i32 %117 to i64, !dbg !222
  %119 = getelementptr inbounds float, ptr %2, i64 %118, !dbg !222
  %cusan_origPtrInt27 = ptrtoint ptr %2 to i64, !dbg !222
  %cusan_gepPtrInt28 = ptrtoint ptr %119 to i64, !dbg !222
  %cusan_isLocalShifted29 = lshr i64 %cusan_origPtrInt27, 48, !dbg !222
  %cusan_isLocal30 = and i64 %cusan_isLocalShifted29, 1, !dbg !222
  %cusan_dynOff31 = mul i64 %cusan_isLocal30, 8, !dbg !222
  %cusan_dynOff32 = add i64 %cusan_dynOff31, 41, !dbg !222
  %cusan_tagPart33 = lshr i64 %cusan_origPtrInt27, %cusan_dynOff32, !dbg !222
  %cusan_tag34 = and i64 %cusan_tagPart33, 63, !dbg !222
  %cusan_shiftBaseSize35 = add i64 %cusan_tag34, 3, !dbg !222
  %cusan_leastBits36 = xor i64 %cusan_origPtrInt27, %cusan_gepPtrInt28, !dbg !222
  %cusan_isInvalid37 = lshr i64 %cusan_leastBits36, %cusan_shiftBaseSize35, !dbg !222
  %cusan_isInvalidCmp38 = icmp ugt i64 %cusan_isInvalid37, 0, !dbg !222
  %cusan_isInvalidZExt39 = zext i1 %cusan_isInvalidCmp38 to i64, !dbg !222
  %cusan_isInvalidShifted40 = shl i64 %cusan_isInvalidZExt39, 63, !dbg !222
  %cusan_newGEPInt41 = or i64 %cusan_gepPtrInt28, %cusan_isInvalidShifted40, !dbg !222
  %cusan_newGEP42 = inttoptr i64 %cusan_newGEPInt41 to ptr, !dbg !222
  %cusan_ptrInt138 = ptrtoint ptr %cusan_newGEP42 to i64, !dbg !222
  %cusan_isInvalidPtr139 = icmp uge i64 %cusan_ptrInt138, -9223372036854775808, !dbg !222
  %cusan_rawPtrInt140 = and i64 %cusan_ptrInt138, -1152640029630136321, !dbg !222
  %cusan_rawPtr141 = inttoptr i64 %cusan_rawPtrInt140 to ptr, !dbg !222
  %cusan_isLocalShifted142 = lshr i64 %cusan_ptrInt138, 48, !dbg !222
  %cusan_isLocal143 = and i64 %cusan_isLocalShifted142, 1, !dbg !222
  %cusan_dynOff144 = mul i64 %cusan_isLocal143, 8, !dbg !222
  %cusan_dynOff145 = add i64 %cusan_dynOff144, 41, !dbg !222
  %cusan_ptrEpoch146 = lshr i64 %cusan_ptrInt138, 54, !dbg !222
  %cusan_ptrEpochCast147 = trunc i64 %cusan_ptrEpoch146 to i8, !dbg !222
  %cusan_isEpochInvalid148 = icmp ugt i8 %cusan_ptrEpochCast147, %cusan_epochRem, !dbg !222
  %cusan_isLocali1149 = trunc i64 %cusan_isLocal143 to i1, !dbg !222
  %cusan_isEpochInvalidOrPtr150 = and i1 %cusan_isEpochInvalid148, %cusan_isLocali1149, !dbg !222
  %cusan_tagPart151 = lshr i64 %cusan_ptrInt138, %cusan_dynOff145, !dbg !222
  %cusan_tag152 = and i64 %cusan_tagPart151, 63, !dbg !222
  %cusan_alignMask153 = shl i64 8, %cusan_tag152, !dbg !222
  %cusan_alignMask154 = sub i64 %cusan_alignMask153, 1, !dbg !222
  %cusan_alignMask155 = xor i64 %cusan_alignMask154, -1, !dbg !222
  %cusan_alignedPtrInt156 = and i64 %cusan_rawPtrInt140, %cusan_alignMask155, !dbg !222
  %cusan_alignedPtr157 = inttoptr i64 %cusan_alignedPtrInt156 to ptr, !dbg !222
  %cusan_exactSize158 = load i64, ptr %cusan_alignedPtr157, align 8, !dbg !222
  %cusan_bound159 = add i64 %cusan_rawPtrInt140, 4, !dbg !222
  %cusan_sizeBound160 = add i64 %cusan_alignedPtrInt156, %cusan_exactSize158, !dbg !222
  %cusan_isInvalid161 = icmp ugt i64 %cusan_bound159, %cusan_sizeBound160, !dbg !222
  %cusan_accessOff162 = sub i64 %cusan_rawPtrInt140, %cusan_alignedPtrInt156, !dbg !222
  %cusan_isInvalidLeft163 = icmp slt i64 %cusan_accessOff162, 8, !dbg !222
  %cusan_isInvalid164 = or i1 %cusan_isInvalid161, %cusan_isInvalidLeft163, !dbg !222
  %cusan_isInvalidFinal165 = or i1 %cusan_isInvalid164, %cusan_isInvalidPtr139, !dbg !222
  %cusan_isInvalidOrEpoch166 = or i1 %cusan_isInvalidFinal165, %cusan_isEpochInvalidOrPtr150, !dbg !222
  br i1 %cusan_isInvalidOrEpoch166, label %cusan_warn167, label %mem.cont168, !dbg !222, !prof !19

mem.cont168:                                      ; preds = %cusan_warn167, %mem.cont137
  %120 = load float, ptr %cusan_rawPtr141, align 4, !dbg !222, !tbaa !62, !cusan_instrumented !14
  %121 = fmul contract float %116, %120, !dbg !223
  %122 = fadd contract float %111, %121, !dbg !224
  br label %123, !dbg !225

123:                                              ; preds = %mem.cont168, %.loopexit, %96
  %124 = phi float [ %98, %96 ], [ %109, %.loopexit ], [ %122, %mem.cont168 ], !dbg !208
  %125 = add nuw nsw i32 %97, 1, !dbg !225
  %126 = icmp eq i32 %125, %75, !dbg !226
  br i1 %126, label %.loopexit11.loopexit, label %96, !dbg !210, !llvm.loop !227

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont292
  %127 = phi i32 [ %150, %mem.cont292 ], [ 0, %.preheader.preheader ]
  %128 = phi float [ %149, %mem.cont292 ], [ %98, %.preheader.preheader ]
  %129 = add i32 %127, %102, !dbg !219
  %130 = sext i32 %129 to i64, !dbg !220
  %131 = getelementptr inbounds float, ptr %1, i64 %130, !dbg !220
  %cusan_origPtrInt43 = ptrtoint ptr %1 to i64, !dbg !220
  %cusan_gepPtrInt44 = ptrtoint ptr %131 to i64, !dbg !220
  %cusan_isLocalShifted45 = lshr i64 %cusan_origPtrInt43, 48, !dbg !220
  %cusan_isLocal46 = and i64 %cusan_isLocalShifted45, 1, !dbg !220
  %cusan_dynOff47 = mul i64 %cusan_isLocal46, 8, !dbg !220
  %cusan_dynOff48 = add i64 %cusan_dynOff47, 41, !dbg !220
  %cusan_tagPart49 = lshr i64 %cusan_origPtrInt43, %cusan_dynOff48, !dbg !220
  %cusan_tag50 = and i64 %cusan_tagPart49, 63, !dbg !220
  %cusan_shiftBaseSize51 = add i64 %cusan_tag50, 3, !dbg !220
  %cusan_leastBits52 = xor i64 %cusan_origPtrInt43, %cusan_gepPtrInt44, !dbg !220
  %cusan_isInvalid53 = lshr i64 %cusan_leastBits52, %cusan_shiftBaseSize51, !dbg !220
  %cusan_isInvalidCmp54 = icmp ugt i64 %cusan_isInvalid53, 0, !dbg !220
  %cusan_isInvalidZExt55 = zext i1 %cusan_isInvalidCmp54 to i64, !dbg !220
  %cusan_isInvalidShifted56 = shl i64 %cusan_isInvalidZExt55, 63, !dbg !220
  %cusan_newGEPInt57 = or i64 %cusan_gepPtrInt44, %cusan_isInvalidShifted56, !dbg !220
  %cusan_newGEP58 = inttoptr i64 %cusan_newGEPInt57 to ptr, !dbg !220
  %cusan_ptrInt169 = ptrtoint ptr %cusan_newGEP58 to i64, !dbg !220
  %cusan_isInvalidPtr170 = icmp uge i64 %cusan_ptrInt169, -9223372036854775808, !dbg !220
  %cusan_rawPtrInt171 = and i64 %cusan_ptrInt169, -1152640029630136321, !dbg !220
  %cusan_rawPtr172 = inttoptr i64 %cusan_rawPtrInt171 to ptr, !dbg !220
  %cusan_isLocalShifted173 = lshr i64 %cusan_ptrInt169, 48, !dbg !220
  %cusan_isLocal174 = and i64 %cusan_isLocalShifted173, 1, !dbg !220
  %cusan_dynOff175 = mul i64 %cusan_isLocal174, 8, !dbg !220
  %cusan_dynOff176 = add i64 %cusan_dynOff175, 41, !dbg !220
  %cusan_ptrEpoch177 = lshr i64 %cusan_ptrInt169, 54, !dbg !220
  %cusan_ptrEpochCast178 = trunc i64 %cusan_ptrEpoch177 to i8, !dbg !220
  %cusan_isEpochInvalid179 = icmp ugt i8 %cusan_ptrEpochCast178, %cusan_epochRem, !dbg !220
  %cusan_isLocali1180 = trunc i64 %cusan_isLocal174 to i1, !dbg !220
  %cusan_isEpochInvalidOrPtr181 = and i1 %cusan_isEpochInvalid179, %cusan_isLocali1180, !dbg !220
  %cusan_tagPart182 = lshr i64 %cusan_ptrInt169, %cusan_dynOff176, !dbg !220
  %cusan_tag183 = and i64 %cusan_tagPart182, 63, !dbg !220
  %cusan_alignMask184 = shl i64 8, %cusan_tag183, !dbg !220
  %cusan_alignMask185 = sub i64 %cusan_alignMask184, 1, !dbg !220
  %cusan_alignMask186 = xor i64 %cusan_alignMask185, -1, !dbg !220
  %cusan_alignedPtrInt187 = and i64 %cusan_rawPtrInt171, %cusan_alignMask186, !dbg !220
  %cusan_alignedPtr188 = inttoptr i64 %cusan_alignedPtrInt187 to ptr, !dbg !220
  %cusan_exactSize189 = load i64, ptr %cusan_alignedPtr188, align 8, !dbg !220
  %cusan_bound190 = add i64 %cusan_rawPtrInt171, 4, !dbg !220
  %cusan_sizeBound191 = add i64 %cusan_alignedPtrInt187, %cusan_exactSize189, !dbg !220
  %cusan_isInvalid192 = icmp ugt i64 %cusan_bound190, %cusan_sizeBound191, !dbg !220
  %cusan_accessOff193 = sub i64 %cusan_rawPtrInt171, %cusan_alignedPtrInt187, !dbg !220
  %cusan_isInvalidLeft194 = icmp slt i64 %cusan_accessOff193, 8, !dbg !220
  %cusan_isInvalid195 = or i1 %cusan_isInvalid192, %cusan_isInvalidLeft194, !dbg !220
  %cusan_isInvalidFinal196 = or i1 %cusan_isInvalid195, %cusan_isInvalidPtr170, !dbg !220
  %cusan_isInvalidOrEpoch197 = or i1 %cusan_isInvalidFinal196, %cusan_isEpochInvalidOrPtr181, !dbg !220
  br i1 %cusan_isInvalidOrEpoch197, label %cusan_warn198, label %mem.cont199, !dbg !220, !prof !19

mem.cont199:                                      ; preds = %cusan_warn198, %.preheader
  %132 = load float, ptr %cusan_rawPtr172, align 4, !dbg !220, !tbaa !62, !cusan_instrumented !14
  %133 = add i32 %127, %105, !dbg !221
  %134 = sext i32 %133 to i64, !dbg !222
  %135 = getelementptr inbounds float, ptr %2, i64 %134, !dbg !222
  %cusan_origPtrInt59 = ptrtoint ptr %2 to i64, !dbg !222
  %cusan_gepPtrInt60 = ptrtoint ptr %135 to i64, !dbg !222
  %cusan_isLocalShifted61 = lshr i64 %cusan_origPtrInt59, 48, !dbg !222
  %cusan_isLocal62 = and i64 %cusan_isLocalShifted61, 1, !dbg !222
  %cusan_dynOff63 = mul i64 %cusan_isLocal62, 8, !dbg !222
  %cusan_dynOff64 = add i64 %cusan_dynOff63, 41, !dbg !222
  %cusan_tagPart65 = lshr i64 %cusan_origPtrInt59, %cusan_dynOff64, !dbg !222
  %cusan_tag66 = and i64 %cusan_tagPart65, 63, !dbg !222
  %cusan_shiftBaseSize67 = add i64 %cusan_tag66, 3, !dbg !222
  %cusan_leastBits68 = xor i64 %cusan_origPtrInt59, %cusan_gepPtrInt60, !dbg !222
  %cusan_isInvalid69 = lshr i64 %cusan_leastBits68, %cusan_shiftBaseSize67, !dbg !222
  %cusan_isInvalidCmp70 = icmp ugt i64 %cusan_isInvalid69, 0, !dbg !222
  %cusan_isInvalidZExt71 = zext i1 %cusan_isInvalidCmp70 to i64, !dbg !222
  %cusan_isInvalidShifted72 = shl i64 %cusan_isInvalidZExt71, 63, !dbg !222
  %cusan_newGEPInt73 = or i64 %cusan_gepPtrInt60, %cusan_isInvalidShifted72, !dbg !222
  %cusan_newGEP74 = inttoptr i64 %cusan_newGEPInt73 to ptr, !dbg !222
  %cusan_ptrInt200 = ptrtoint ptr %cusan_newGEP74 to i64, !dbg !222
  %cusan_isInvalidPtr201 = icmp uge i64 %cusan_ptrInt200, -9223372036854775808, !dbg !222
  %cusan_rawPtrInt202 = and i64 %cusan_ptrInt200, -1152640029630136321, !dbg !222
  %cusan_rawPtr203 = inttoptr i64 %cusan_rawPtrInt202 to ptr, !dbg !222
  %cusan_isLocalShifted204 = lshr i64 %cusan_ptrInt200, 48, !dbg !222
  %cusan_isLocal205 = and i64 %cusan_isLocalShifted204, 1, !dbg !222
  %cusan_dynOff206 = mul i64 %cusan_isLocal205, 8, !dbg !222
  %cusan_dynOff207 = add i64 %cusan_dynOff206, 41, !dbg !222
  %cusan_ptrEpoch208 = lshr i64 %cusan_ptrInt200, 54, !dbg !222
  %cusan_ptrEpochCast209 = trunc i64 %cusan_ptrEpoch208 to i8, !dbg !222
  %cusan_isEpochInvalid210 = icmp ugt i8 %cusan_ptrEpochCast209, %cusan_epochRem, !dbg !222
  %cusan_isLocali1211 = trunc i64 %cusan_isLocal205 to i1, !dbg !222
  %cusan_isEpochInvalidOrPtr212 = and i1 %cusan_isEpochInvalid210, %cusan_isLocali1211, !dbg !222
  %cusan_tagPart213 = lshr i64 %cusan_ptrInt200, %cusan_dynOff207, !dbg !222
  %cusan_tag214 = and i64 %cusan_tagPart213, 63, !dbg !222
  %cusan_alignMask215 = shl i64 8, %cusan_tag214, !dbg !222
  %cusan_alignMask216 = sub i64 %cusan_alignMask215, 1, !dbg !222
  %cusan_alignMask217 = xor i64 %cusan_alignMask216, -1, !dbg !222
  %cusan_alignedPtrInt218 = and i64 %cusan_rawPtrInt202, %cusan_alignMask217, !dbg !222
  %cusan_alignedPtr219 = inttoptr i64 %cusan_alignedPtrInt218 to ptr, !dbg !222
  %cusan_exactSize220 = load i64, ptr %cusan_alignedPtr219, align 8, !dbg !222
  %cusan_bound221 = add i64 %cusan_rawPtrInt202, 4, !dbg !222
  %cusan_sizeBound222 = add i64 %cusan_alignedPtrInt218, %cusan_exactSize220, !dbg !222
  %cusan_isInvalid223 = icmp ugt i64 %cusan_bound221, %cusan_sizeBound222, !dbg !222
  %cusan_accessOff224 = sub i64 %cusan_rawPtrInt202, %cusan_alignedPtrInt218, !dbg !222
  %cusan_isInvalidLeft225 = icmp slt i64 %cusan_accessOff224, 8, !dbg !222
  %cusan_isInvalid226 = or i1 %cusan_isInvalid223, %cusan_isInvalidLeft225, !dbg !222
  %cusan_isInvalidFinal227 = or i1 %cusan_isInvalid226, %cusan_isInvalidPtr201, !dbg !222
  %cusan_isInvalidOrEpoch228 = or i1 %cusan_isInvalidFinal227, %cusan_isEpochInvalidOrPtr212, !dbg !222
  br i1 %cusan_isInvalidOrEpoch228, label %cusan_warn229, label %mem.cont230, !dbg !222, !prof !19

mem.cont230:                                      ; preds = %cusan_warn229, %mem.cont199
  %136 = load float, ptr %cusan_rawPtr203, align 4, !dbg !222, !tbaa !62, !cusan_instrumented !14
  %137 = fmul contract float %132, %136, !dbg !223
  %138 = fadd contract float %128, %137, !dbg !224
  %139 = or disjoint i32 %127, 1, !dbg !229
  %140 = add i32 %139, %102, !dbg !219
  %141 = sext i32 %140 to i64, !dbg !220
  %142 = getelementptr inbounds float, ptr %1, i64 %141, !dbg !220
  %cusan_origPtrInt75 = ptrtoint ptr %1 to i64, !dbg !220
  %cusan_gepPtrInt76 = ptrtoint ptr %142 to i64, !dbg !220
  %cusan_isLocalShifted77 = lshr i64 %cusan_origPtrInt75, 48, !dbg !220
  %cusan_isLocal78 = and i64 %cusan_isLocalShifted77, 1, !dbg !220
  %cusan_dynOff79 = mul i64 %cusan_isLocal78, 8, !dbg !220
  %cusan_dynOff80 = add i64 %cusan_dynOff79, 41, !dbg !220
  %cusan_tagPart81 = lshr i64 %cusan_origPtrInt75, %cusan_dynOff80, !dbg !220
  %cusan_tag82 = and i64 %cusan_tagPart81, 63, !dbg !220
  %cusan_shiftBaseSize83 = add i64 %cusan_tag82, 3, !dbg !220
  %cusan_leastBits84 = xor i64 %cusan_origPtrInt75, %cusan_gepPtrInt76, !dbg !220
  %cusan_isInvalid85 = lshr i64 %cusan_leastBits84, %cusan_shiftBaseSize83, !dbg !220
  %cusan_isInvalidCmp86 = icmp ugt i64 %cusan_isInvalid85, 0, !dbg !220
  %cusan_isInvalidZExt87 = zext i1 %cusan_isInvalidCmp86 to i64, !dbg !220
  %cusan_isInvalidShifted88 = shl i64 %cusan_isInvalidZExt87, 63, !dbg !220
  %cusan_newGEPInt89 = or i64 %cusan_gepPtrInt76, %cusan_isInvalidShifted88, !dbg !220
  %cusan_newGEP90 = inttoptr i64 %cusan_newGEPInt89 to ptr, !dbg !220
  %cusan_ptrInt231 = ptrtoint ptr %cusan_newGEP90 to i64, !dbg !220
  %cusan_isInvalidPtr232 = icmp uge i64 %cusan_ptrInt231, -9223372036854775808, !dbg !220
  %cusan_rawPtrInt233 = and i64 %cusan_ptrInt231, -1152640029630136321, !dbg !220
  %cusan_rawPtr234 = inttoptr i64 %cusan_rawPtrInt233 to ptr, !dbg !220
  %cusan_isLocalShifted235 = lshr i64 %cusan_ptrInt231, 48, !dbg !220
  %cusan_isLocal236 = and i64 %cusan_isLocalShifted235, 1, !dbg !220
  %cusan_dynOff237 = mul i64 %cusan_isLocal236, 8, !dbg !220
  %cusan_dynOff238 = add i64 %cusan_dynOff237, 41, !dbg !220
  %cusan_ptrEpoch239 = lshr i64 %cusan_ptrInt231, 54, !dbg !220
  %cusan_ptrEpochCast240 = trunc i64 %cusan_ptrEpoch239 to i8, !dbg !220
  %cusan_isEpochInvalid241 = icmp ugt i8 %cusan_ptrEpochCast240, %cusan_epochRem, !dbg !220
  %cusan_isLocali1242 = trunc i64 %cusan_isLocal236 to i1, !dbg !220
  %cusan_isEpochInvalidOrPtr243 = and i1 %cusan_isEpochInvalid241, %cusan_isLocali1242, !dbg !220
  %cusan_tagPart244 = lshr i64 %cusan_ptrInt231, %cusan_dynOff238, !dbg !220
  %cusan_tag245 = and i64 %cusan_tagPart244, 63, !dbg !220
  %cusan_alignMask246 = shl i64 8, %cusan_tag245, !dbg !220
  %cusan_alignMask247 = sub i64 %cusan_alignMask246, 1, !dbg !220
  %cusan_alignMask248 = xor i64 %cusan_alignMask247, -1, !dbg !220
  %cusan_alignedPtrInt249 = and i64 %cusan_rawPtrInt233, %cusan_alignMask248, !dbg !220
  %cusan_alignedPtr250 = inttoptr i64 %cusan_alignedPtrInt249 to ptr, !dbg !220
  %cusan_exactSize251 = load i64, ptr %cusan_alignedPtr250, align 8, !dbg !220
  %cusan_bound252 = add i64 %cusan_rawPtrInt233, 4, !dbg !220
  %cusan_sizeBound253 = add i64 %cusan_alignedPtrInt249, %cusan_exactSize251, !dbg !220
  %cusan_isInvalid254 = icmp ugt i64 %cusan_bound252, %cusan_sizeBound253, !dbg !220
  %cusan_accessOff255 = sub i64 %cusan_rawPtrInt233, %cusan_alignedPtrInt249, !dbg !220
  %cusan_isInvalidLeft256 = icmp slt i64 %cusan_accessOff255, 8, !dbg !220
  %cusan_isInvalid257 = or i1 %cusan_isInvalid254, %cusan_isInvalidLeft256, !dbg !220
  %cusan_isInvalidFinal258 = or i1 %cusan_isInvalid257, %cusan_isInvalidPtr232, !dbg !220
  %cusan_isInvalidOrEpoch259 = or i1 %cusan_isInvalidFinal258, %cusan_isEpochInvalidOrPtr243, !dbg !220
  br i1 %cusan_isInvalidOrEpoch259, label %cusan_warn260, label %mem.cont261, !dbg !220, !prof !19

mem.cont261:                                      ; preds = %cusan_warn260, %mem.cont230
  %143 = load float, ptr %cusan_rawPtr234, align 4, !dbg !220, !tbaa !62, !cusan_instrumented !14
  %144 = add i32 %139, %105, !dbg !221
  %145 = sext i32 %144 to i64, !dbg !222
  %146 = getelementptr inbounds float, ptr %2, i64 %145, !dbg !222
  %cusan_origPtrInt91 = ptrtoint ptr %2 to i64, !dbg !222
  %cusan_gepPtrInt92 = ptrtoint ptr %146 to i64, !dbg !222
  %cusan_isLocalShifted93 = lshr i64 %cusan_origPtrInt91, 48, !dbg !222
  %cusan_isLocal94 = and i64 %cusan_isLocalShifted93, 1, !dbg !222
  %cusan_dynOff95 = mul i64 %cusan_isLocal94, 8, !dbg !222
  %cusan_dynOff96 = add i64 %cusan_dynOff95, 41, !dbg !222
  %cusan_tagPart97 = lshr i64 %cusan_origPtrInt91, %cusan_dynOff96, !dbg !222
  %cusan_tag98 = and i64 %cusan_tagPart97, 63, !dbg !222
  %cusan_shiftBaseSize99 = add i64 %cusan_tag98, 3, !dbg !222
  %cusan_leastBits100 = xor i64 %cusan_origPtrInt91, %cusan_gepPtrInt92, !dbg !222
  %cusan_isInvalid101 = lshr i64 %cusan_leastBits100, %cusan_shiftBaseSize99, !dbg !222
  %cusan_isInvalidCmp102 = icmp ugt i64 %cusan_isInvalid101, 0, !dbg !222
  %cusan_isInvalidZExt103 = zext i1 %cusan_isInvalidCmp102 to i64, !dbg !222
  %cusan_isInvalidShifted104 = shl i64 %cusan_isInvalidZExt103, 63, !dbg !222
  %cusan_newGEPInt105 = or i64 %cusan_gepPtrInt92, %cusan_isInvalidShifted104, !dbg !222
  %cusan_newGEP106 = inttoptr i64 %cusan_newGEPInt105 to ptr, !dbg !222
  %cusan_ptrInt262 = ptrtoint ptr %cusan_newGEP106 to i64, !dbg !222
  %cusan_isInvalidPtr263 = icmp uge i64 %cusan_ptrInt262, -9223372036854775808, !dbg !222
  %cusan_rawPtrInt264 = and i64 %cusan_ptrInt262, -1152640029630136321, !dbg !222
  %cusan_rawPtr265 = inttoptr i64 %cusan_rawPtrInt264 to ptr, !dbg !222
  %cusan_isLocalShifted266 = lshr i64 %cusan_ptrInt262, 48, !dbg !222
  %cusan_isLocal267 = and i64 %cusan_isLocalShifted266, 1, !dbg !222
  %cusan_dynOff268 = mul i64 %cusan_isLocal267, 8, !dbg !222
  %cusan_dynOff269 = add i64 %cusan_dynOff268, 41, !dbg !222
  %cusan_ptrEpoch270 = lshr i64 %cusan_ptrInt262, 54, !dbg !222
  %cusan_ptrEpochCast271 = trunc i64 %cusan_ptrEpoch270 to i8, !dbg !222
  %cusan_isEpochInvalid272 = icmp ugt i8 %cusan_ptrEpochCast271, %cusan_epochRem, !dbg !222
  %cusan_isLocali1273 = trunc i64 %cusan_isLocal267 to i1, !dbg !222
  %cusan_isEpochInvalidOrPtr274 = and i1 %cusan_isEpochInvalid272, %cusan_isLocali1273, !dbg !222
  %cusan_tagPart275 = lshr i64 %cusan_ptrInt262, %cusan_dynOff269, !dbg !222
  %cusan_tag276 = and i64 %cusan_tagPart275, 63, !dbg !222
  %cusan_alignMask277 = shl i64 8, %cusan_tag276, !dbg !222
  %cusan_alignMask278 = sub i64 %cusan_alignMask277, 1, !dbg !222
  %cusan_alignMask279 = xor i64 %cusan_alignMask278, -1, !dbg !222
  %cusan_alignedPtrInt280 = and i64 %cusan_rawPtrInt264, %cusan_alignMask279, !dbg !222
  %cusan_alignedPtr281 = inttoptr i64 %cusan_alignedPtrInt280 to ptr, !dbg !222
  %cusan_exactSize282 = load i64, ptr %cusan_alignedPtr281, align 8, !dbg !222
  %cusan_bound283 = add i64 %cusan_rawPtrInt264, 4, !dbg !222
  %cusan_sizeBound284 = add i64 %cusan_alignedPtrInt280, %cusan_exactSize282, !dbg !222
  %cusan_isInvalid285 = icmp ugt i64 %cusan_bound283, %cusan_sizeBound284, !dbg !222
  %cusan_accessOff286 = sub i64 %cusan_rawPtrInt264, %cusan_alignedPtrInt280, !dbg !222
  %cusan_isInvalidLeft287 = icmp slt i64 %cusan_accessOff286, 8, !dbg !222
  %cusan_isInvalid288 = or i1 %cusan_isInvalid285, %cusan_isInvalidLeft287, !dbg !222
  %cusan_isInvalidFinal289 = or i1 %cusan_isInvalid288, %cusan_isInvalidPtr263, !dbg !222
  %cusan_isInvalidOrEpoch290 = or i1 %cusan_isInvalidFinal289, %cusan_isEpochInvalidOrPtr274, !dbg !222
  br i1 %cusan_isInvalidOrEpoch290, label %cusan_warn291, label %mem.cont292, !dbg !222, !prof !19

mem.cont292:                                      ; preds = %cusan_warn291, %mem.cont261
  %147 = load float, ptr %cusan_rawPtr265, align 4, !dbg !222, !tbaa !62, !cusan_instrumented !14
  %148 = fmul contract float %143, %147, !dbg !223
  %149 = fadd contract float %138, %148, !dbg !224
  %150 = add nuw i32 %127, 2, !dbg !229
  %151 = icmp eq i32 %150, %82, !dbg !214
  br i1 %151, label %.loopexit.loopexit, label %.preheader, !dbg !214, !llvm.loop !230

152:                                              ; preds = %.loopexit12
  %153 = add nsw i32 %60, %55
  %154 = sext i32 %153 to i64
  %155 = getelementptr inbounds float, ptr %3, i64 %154
  %cusan_origPtrInt107 = ptrtoint ptr %3 to i64, !dbg !232
  %cusan_gepPtrInt108 = ptrtoint ptr %155 to i64, !dbg !232
  %cusan_isLocalShifted109 = lshr i64 %cusan_origPtrInt107, 48, !dbg !232
  %cusan_isLocal110 = and i64 %cusan_isLocalShifted109, 1, !dbg !232
  %cusan_dynOff111 = mul i64 %cusan_isLocal110, 8, !dbg !232
  %cusan_dynOff112 = add i64 %cusan_dynOff111, 41, !dbg !232
  %cusan_tagPart113 = lshr i64 %cusan_origPtrInt107, %cusan_dynOff112, !dbg !232
  %cusan_tag114 = and i64 %cusan_tagPart113, 63, !dbg !232
  %cusan_shiftBaseSize115 = add i64 %cusan_tag114, 3, !dbg !232
  %cusan_leastBits116 = xor i64 %cusan_origPtrInt107, %cusan_gepPtrInt108, !dbg !232
  %cusan_isInvalid117 = lshr i64 %cusan_leastBits116, %cusan_shiftBaseSize115, !dbg !232
  %cusan_isInvalidCmp118 = icmp ugt i64 %cusan_isInvalid117, 0, !dbg !232
  %cusan_isInvalidZExt119 = zext i1 %cusan_isInvalidCmp118 to i64, !dbg !232
  %cusan_isInvalidShifted120 = shl i64 %cusan_isInvalidZExt119, 63, !dbg !232
  %cusan_newGEPInt121 = or i64 %cusan_gepPtrInt108, %cusan_isInvalidShifted120, !dbg !232
  %cusan_newGEP122 = inttoptr i64 %cusan_newGEPInt121 to ptr, !dbg !232
  %cusan_ptrInt293 = ptrtoint ptr %cusan_newGEP122 to i64, !dbg !232
  %cusan_isInvalidPtr294 = icmp uge i64 %cusan_ptrInt293, -9223372036854775808, !dbg !232
  %cusan_rawPtrInt295 = and i64 %cusan_ptrInt293, -1152640029630136321, !dbg !232
  %cusan_rawPtr296 = inttoptr i64 %cusan_rawPtrInt295 to ptr, !dbg !232
  %cusan_isLocalShifted297 = lshr i64 %cusan_ptrInt293, 48, !dbg !232
  %cusan_isLocal298 = and i64 %cusan_isLocalShifted297, 1, !dbg !232
  %cusan_dynOff299 = mul i64 %cusan_isLocal298, 8, !dbg !232
  %cusan_dynOff300 = add i64 %cusan_dynOff299, 41, !dbg !232
  %cusan_ptrEpoch301 = lshr i64 %cusan_ptrInt293, 54, !dbg !232
  %cusan_ptrEpochCast302 = trunc i64 %cusan_ptrEpoch301 to i8, !dbg !232
  %cusan_isEpochInvalid303 = icmp ugt i8 %cusan_ptrEpochCast302, %cusan_epochRem, !dbg !232
  %cusan_isLocali1304 = trunc i64 %cusan_isLocal298 to i1, !dbg !232
  %cusan_isEpochInvalidOrPtr305 = and i1 %cusan_isEpochInvalid303, %cusan_isLocali1304, !dbg !232
  %cusan_tagPart306 = lshr i64 %cusan_ptrInt293, %cusan_dynOff300, !dbg !232
  %cusan_tag307 = and i64 %cusan_tagPart306, 63, !dbg !232
  %cusan_alignMask308 = shl i64 8, %cusan_tag307, !dbg !232
  %cusan_alignMask309 = sub i64 %cusan_alignMask308, 1, !dbg !232
  %cusan_alignMask310 = xor i64 %cusan_alignMask309, -1, !dbg !232
  %cusan_alignedPtrInt311 = and i64 %cusan_rawPtrInt295, %cusan_alignMask310, !dbg !232
  %cusan_alignedPtr312 = inttoptr i64 %cusan_alignedPtrInt311 to ptr, !dbg !232
  %cusan_exactSize313 = load i64, ptr %cusan_alignedPtr312, align 8, !dbg !232
  %cusan_bound314 = add i64 %cusan_rawPtrInt295, 4, !dbg !232
  %cusan_sizeBound315 = add i64 %cusan_alignedPtrInt311, %cusan_exactSize313, !dbg !232
  %cusan_isInvalid316 = icmp ugt i64 %cusan_bound314, %cusan_sizeBound315, !dbg !232
  %cusan_accessOff317 = sub i64 %cusan_rawPtrInt295, %cusan_alignedPtrInt311, !dbg !232
  %cusan_isInvalidLeft318 = icmp slt i64 %cusan_accessOff317, 8, !dbg !232
  %cusan_isInvalid319 = or i1 %cusan_isInvalid316, %cusan_isInvalidLeft318, !dbg !232
  %cusan_isInvalidFinal320 = or i1 %cusan_isInvalid319, %cusan_isInvalidPtr294, !dbg !232
  %cusan_isInvalidOrEpoch321 = or i1 %cusan_isInvalidFinal320, %cusan_isEpochInvalidOrPtr305, !dbg !232
  br i1 %cusan_isInvalidOrEpoch321, label %cusan_warn322, label %mem.cont323, !dbg !232, !prof !19

mem.cont323:                                      ; preds = %cusan_warn322, %152
  store float %92, ptr %cusan_rawPtr296, align 4, !dbg !232, !tbaa !62, !cusan_instrumented !14
  br label %156, !dbg !233

156:                                              ; preds = %mem.cont323, %.loopexit12
  %157 = add nsw i32 %60, 1, !dbg !234
  %158 = icmp slt i32 %157, %38, !dbg !235
  br i1 %158, label %59, label %56, !dbg !195, !llvm.loop !236

.loopexit13.loopexit:                             ; preds = %56
  br label %.loopexit13, !dbg !238

.loopexit13:                                      ; preds = %.loopexit13.loopexit, %34, %mem.cont
  ret void, !dbg !238

cusan_warn:                                       ; preds = %13
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !179, !cusan_instrumented !14
  br label %mem.cont, !dbg !179

cusan_warn136:                                    ; preds = %112
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !220, !cusan_instrumented !14
  br label %mem.cont137, !dbg !220

cusan_warn167:                                    ; preds = %mem.cont137
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !222, !cusan_instrumented !14
  br label %mem.cont168, !dbg !222

cusan_warn198:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !220, !cusan_instrumented !14
  br label %mem.cont199, !dbg !220

cusan_warn229:                                    ; preds = %mem.cont199
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !222, !cusan_instrumented !14
  br label %mem.cont230, !dbg !222

cusan_warn260:                                    ; preds = %mem.cont230
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !220, !cusan_instrumented !14
  br label %mem.cont261, !dbg !220

cusan_warn291:                                    ; preds = %mem.cont261
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !222, !cusan_instrumented !14
  br label %mem.cont292, !dbg !222

cusan_warn322:                                    ; preds = %152
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !232, !cusan_instrumented !14
  br label %mem.cont323, !dbg !232
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z24execute3DconvolutionCudaPfS_S_S_iiiiiiii(ptr noundef readnone captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #0 !dbg !239 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !240
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !240
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !240
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !240
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !240
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !240
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !240
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !240
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !240
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !240
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !240
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !240
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !240
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !240
  %13 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !240
  %14 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !240
  %15 = add i32 %14, %13, !dbg !240
  %16 = add i32 %cusan_tid_x, %15, !dbg !240
  %17 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !240
  %18 = mul i32 %cusan_blk_z, %17, !dbg !240
  %19 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !240
  %20 = add i32 %19, %18, !dbg !240
  %21 = add i32 %cusan_blk_x, %20, !dbg !240
  %22 = mul i32 %21, %blockSize, !dbg !240
  %23 = add i32 %16, %22, !dbg !240
  %cusan_epochIdx = urem i32 %23, 524288, !dbg !240
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !240
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !240
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !240
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !240
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !240
  %24 = add i64 %cusan_lowerV, 1, !dbg !240
  %cusan_isInvalidRight = icmp ugt i64 %24, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !240
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !240
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !240
  %cusan_isInvalid115 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !240
  br i1 %cusan_isInvalid115, label %cusan_warn, label %mem.cont, !dbg !240, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %12
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !240
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !240
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !240
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !240
  %26 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !242
  %27 = mul nsw i32 %7, %26, !dbg !244
  %28 = sub nsw i32 %27, %9, !dbg !245
  %29 = mul nsw i32 %11, %28, !dbg !246
  %30 = tail call i32 @llvm.smax.i32(i32 %29, i32 0), !dbg !247
  %31 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !248
  %32 = mul nsw i32 %7, %31, !dbg !250
  %33 = sub nsw i32 %32, %9, !dbg !251
  %34 = tail call i32 @llvm.smax.i32(i32 %33, i32 0), !dbg !252
  %35 = icmp slt i32 %27, %9, !dbg !253
  %36 = sub nsw i32 %9, %27, !dbg !253
  %37 = select i1 %35, i32 %36, i32 0, !dbg !253
  %38 = sub nsw i32 %8, %37, !dbg !253
  %39 = icmp slt i32 %32, %9, !dbg !254
  %40 = sub nsw i32 %9, %32, !dbg !254
  %41 = select i1 %39, i32 %40, i32 0, !dbg !254
  %42 = sub nsw i32 %8, %41, !dbg !254
  %43 = sub nsw i32 %11, %9, !dbg !255
  %44 = icmp slt i32 %32, %43, !dbg !256
  %45 = sub nsw i32 %11, %34, !dbg !256
  %46 = select i1 %44, i32 %42, i32 %45, !dbg !256
  %47 = icmp slt i32 %27, %43, !dbg !257
  br i1 %47, label %51, label %48, !dbg !257

48:                                               ; preds = %mem.cont
  %49 = sdiv i32 %30, %11, !dbg !258
  %50 = sub nsw i32 %11, %49, !dbg !259
  br label %51, !dbg !260

51:                                               ; preds = %48, %mem.cont
  %52 = phi i32 [ %50, %48 ], [ %38, %mem.cont ], !dbg !261
  %53 = icmp sgt i32 %10, 0, !dbg !262
  br i1 %53, label %54, label %.loopexit5, !dbg !263

54:                                               ; preds = %51
  %55 = icmp sgt i32 %52, 0
  %56 = icmp sgt i32 %46, 0
  %57 = add nuw i32 %30, %34
  %58 = mul i32 %10, %25
  %59 = and i32 %46, 1
  %60 = icmp eq i32 %46, 1
  %61 = and i32 %46, 2147483646
  %62 = icmp eq i32 %59, 0
  br label %63, !dbg !263

63:                                               ; preds = %.loopexit4, %54
  %64 = phi i32 [ 0, %54 ], [ %86, %.loopexit4 ]
  %65 = phi float [ 0.000000e+00, %54 ], [ %85, %.loopexit4 ]
  br i1 %55, label %66, label %.loopexit4, !dbg !264

66:                                               ; preds = %63
  %67 = mul nsw i32 %64, %11
  %68 = add i32 %64, %58
  %69 = mul i32 %68, %8
  %70 = add i32 %69, %37, !dbg !264
  br label %75, !dbg !264

.loopexit5.loopexit:                              ; preds = %.loopexit4
  br label %.loopexit5, !dbg !265

.loopexit5:                                       ; preds = %.loopexit5.loopexit, %51
  %71 = phi float [ 0.000000e+00, %51 ], [ %85, %.loopexit5.loopexit ], !dbg !266
  %72 = icmp sgt i32 %46, 0, !dbg !265
  %73 = icmp sgt i32 %52, 0
  %74 = select i1 %72, i1 %73, i1 false, !dbg !267
  br i1 %74, label %131, label %138, !dbg !267

75:                                               ; preds = %102, %66
  %76 = phi i32 [ 0, %66 ], [ %104, %102 ]
  %77 = phi float [ %65, %66 ], [ %103, %102 ]
  br i1 %56, label %78, label %102, !dbg !268

78:                                               ; preds = %75
  %79 = add i32 %76, %67
  %80 = mul i32 %79, %11
  %81 = add i32 %57, %80
  %82 = add i32 %70, %76
  %83 = mul i32 %82, %8
  %84 = add i32 %83, %41
  br i1 %60, label %.loopexit, label %.preheader.preheader, !dbg !268

.preheader.preheader:                             ; preds = %78
  br label %.preheader, !dbg !268

.loopexit4.loopexit:                              ; preds = %102
  br label %.loopexit4, !dbg !269

.loopexit4:                                       ; preds = %.loopexit4.loopexit, %63
  %85 = phi float [ %65, %63 ], [ %103, %.loopexit4.loopexit ], !dbg !266
  %86 = add nuw nsw i32 %64, 1, !dbg !269
  %87 = icmp eq i32 %86, %10, !dbg !262
  br i1 %87, label %.loopexit5.loopexit, label %63, !dbg !263, !llvm.loop !270

.loopexit.loopexit:                               ; preds = %mem.cont284
  br label %.loopexit, !dbg !268

.loopexit:                                        ; preds = %.loopexit.loopexit, %78
  %88 = phi float [ poison, %78 ], [ %128, %.loopexit.loopexit ]
  %89 = phi i32 [ 0, %78 ], [ %61, %.loopexit.loopexit ]
  %90 = phi float [ %77, %78 ], [ %128, %.loopexit.loopexit ]
  br i1 %62, label %102, label %91, !dbg !268

91:                                               ; preds = %.loopexit
  %92 = add i32 %89, %81, !dbg !272
  %93 = sext i32 %92 to i64, !dbg !273
  %94 = getelementptr inbounds float, ptr %1, i64 %93, !dbg !273
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !273
  %cusan_gepPtrInt = ptrtoint ptr %94 to i64, !dbg !273
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !273
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !273
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !273
  %cusan_dynOff18 = add i64 %cusan_dynOff, 41, !dbg !273
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff18, !dbg !273
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !273
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !273
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !273
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !273
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !273
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !273
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !273
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !273
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !273
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !273
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !273
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !273
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !273
  %cusan_isLocalShifted116 = lshr i64 %cusan_ptrInt, 48, !dbg !273
  %cusan_isLocal117 = and i64 %cusan_isLocalShifted116, 1, !dbg !273
  %cusan_dynOff118 = mul i64 %cusan_isLocal117, 8, !dbg !273
  %cusan_dynOff119 = add i64 %cusan_dynOff118, 41, !dbg !273
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !273
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !273
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !273
  %cusan_isLocali1 = trunc i64 %cusan_isLocal117 to i1, !dbg !273
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !273
  %cusan_tagPart120 = lshr i64 %cusan_ptrInt, %cusan_dynOff119, !dbg !273
  %cusan_tag121 = and i64 %cusan_tagPart120, 63, !dbg !273
  %cusan_alignMask = shl i64 8, %cusan_tag121, !dbg !273
  %cusan_alignMask122 = sub i64 %cusan_alignMask, 1, !dbg !273
  %cusan_alignMask123 = xor i64 %cusan_alignMask122, -1, !dbg !273
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask123, !dbg !273
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !273
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !273
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !273
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !273
  %cusan_isInvalid124 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !273
  %cusan_accessOff125 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !273
  %cusan_isInvalidLeft126 = icmp slt i64 %cusan_accessOff125, 8, !dbg !273
  %cusan_isInvalid127 = or i1 %cusan_isInvalid124, %cusan_isInvalidLeft126, !dbg !273
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid127, %cusan_isInvalidPtr, !dbg !273
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !273
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn128, label %mem.cont129, !dbg !273, !prof !19

mem.cont129:                                      ; preds = %cusan_warn128, %91
  %95 = load float, ptr %cusan_rawPtr, align 4, !dbg !273, !tbaa !62, !cusan_instrumented !14
  %96 = add i32 %89, %84, !dbg !274
  %97 = sext i32 %96 to i64, !dbg !275
  %98 = getelementptr inbounds float, ptr %2, i64 %97, !dbg !275
  %cusan_origPtrInt19 = ptrtoint ptr %2 to i64, !dbg !275
  %cusan_gepPtrInt20 = ptrtoint ptr %98 to i64, !dbg !275
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !275
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !275
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !275
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !275
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !275
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !275
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !275
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !275
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !275
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !275
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !275
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !275
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !275
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !275
  %cusan_ptrInt130 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !275
  %cusan_isInvalidPtr131 = icmp uge i64 %cusan_ptrInt130, -9223372036854775808, !dbg !275
  %cusan_rawPtrInt132 = and i64 %cusan_ptrInt130, -1152640029630136321, !dbg !275
  %cusan_rawPtr133 = inttoptr i64 %cusan_rawPtrInt132 to ptr, !dbg !275
  %cusan_isLocalShifted134 = lshr i64 %cusan_ptrInt130, 48, !dbg !275
  %cusan_isLocal135 = and i64 %cusan_isLocalShifted134, 1, !dbg !275
  %cusan_dynOff136 = mul i64 %cusan_isLocal135, 8, !dbg !275
  %cusan_dynOff137 = add i64 %cusan_dynOff136, 41, !dbg !275
  %cusan_ptrEpoch138 = lshr i64 %cusan_ptrInt130, 54, !dbg !275
  %cusan_ptrEpochCast139 = trunc i64 %cusan_ptrEpoch138 to i8, !dbg !275
  %cusan_isEpochInvalid140 = icmp ugt i8 %cusan_ptrEpochCast139, %cusan_epochRem, !dbg !275
  %cusan_isLocali1141 = trunc i64 %cusan_isLocal135 to i1, !dbg !275
  %cusan_isEpochInvalidOrPtr142 = and i1 %cusan_isEpochInvalid140, %cusan_isLocali1141, !dbg !275
  %cusan_tagPart143 = lshr i64 %cusan_ptrInt130, %cusan_dynOff137, !dbg !275
  %cusan_tag144 = and i64 %cusan_tagPart143, 63, !dbg !275
  %cusan_alignMask145 = shl i64 8, %cusan_tag144, !dbg !275
  %cusan_alignMask146 = sub i64 %cusan_alignMask145, 1, !dbg !275
  %cusan_alignMask147 = xor i64 %cusan_alignMask146, -1, !dbg !275
  %cusan_alignedPtrInt148 = and i64 %cusan_rawPtrInt132, %cusan_alignMask147, !dbg !275
  %cusan_alignedPtr149 = inttoptr i64 %cusan_alignedPtrInt148 to ptr, !dbg !275
  %cusan_exactSize150 = load i64, ptr %cusan_alignedPtr149, align 8, !dbg !275
  %cusan_bound151 = add i64 %cusan_rawPtrInt132, 4, !dbg !275
  %cusan_sizeBound152 = add i64 %cusan_alignedPtrInt148, %cusan_exactSize150, !dbg !275
  %cusan_isInvalid153 = icmp ugt i64 %cusan_bound151, %cusan_sizeBound152, !dbg !275
  %cusan_accessOff154 = sub i64 %cusan_rawPtrInt132, %cusan_alignedPtrInt148, !dbg !275
  %cusan_isInvalidLeft155 = icmp slt i64 %cusan_accessOff154, 8, !dbg !275
  %cusan_isInvalid156 = or i1 %cusan_isInvalid153, %cusan_isInvalidLeft155, !dbg !275
  %cusan_isInvalidFinal157 = or i1 %cusan_isInvalid156, %cusan_isInvalidPtr131, !dbg !275
  %cusan_isInvalidOrEpoch158 = or i1 %cusan_isInvalidFinal157, %cusan_isEpochInvalidOrPtr142, !dbg !275
  br i1 %cusan_isInvalidOrEpoch158, label %cusan_warn159, label %mem.cont160, !dbg !275, !prof !19

mem.cont160:                                      ; preds = %cusan_warn159, %mem.cont129
  %99 = load float, ptr %cusan_rawPtr133, align 4, !dbg !275, !tbaa !62, !cusan_instrumented !14
  %100 = fmul contract float %95, %99, !dbg !276
  %101 = fadd contract float %90, %100, !dbg !277
  br label %102, !dbg !278

102:                                              ; preds = %mem.cont160, %.loopexit, %75
  %103 = phi float [ %77, %75 ], [ %88, %.loopexit ], [ %101, %mem.cont160 ], !dbg !261
  %104 = add nuw nsw i32 %76, 1, !dbg !278
  %105 = icmp eq i32 %104, %52, !dbg !279
  br i1 %105, label %.loopexit4.loopexit, label %75, !dbg !264, !llvm.loop !280

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont284
  %106 = phi i32 [ %129, %mem.cont284 ], [ 0, %.preheader.preheader ]
  %107 = phi float [ %128, %mem.cont284 ], [ %77, %.preheader.preheader ]
  %108 = add i32 %106, %81, !dbg !272
  %109 = sext i32 %108 to i64, !dbg !273
  %110 = getelementptr inbounds float, ptr %1, i64 %109, !dbg !273
  %cusan_origPtrInt35 = ptrtoint ptr %1 to i64, !dbg !273
  %cusan_gepPtrInt36 = ptrtoint ptr %110 to i64, !dbg !273
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !273
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !273
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !273
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !273
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !273
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !273
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !273
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !273
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !273
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !273
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !273
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !273
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !273
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !273
  %cusan_ptrInt161 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !273
  %cusan_isInvalidPtr162 = icmp uge i64 %cusan_ptrInt161, -9223372036854775808, !dbg !273
  %cusan_rawPtrInt163 = and i64 %cusan_ptrInt161, -1152640029630136321, !dbg !273
  %cusan_rawPtr164 = inttoptr i64 %cusan_rawPtrInt163 to ptr, !dbg !273
  %cusan_isLocalShifted165 = lshr i64 %cusan_ptrInt161, 48, !dbg !273
  %cusan_isLocal166 = and i64 %cusan_isLocalShifted165, 1, !dbg !273
  %cusan_dynOff167 = mul i64 %cusan_isLocal166, 8, !dbg !273
  %cusan_dynOff168 = add i64 %cusan_dynOff167, 41, !dbg !273
  %cusan_ptrEpoch169 = lshr i64 %cusan_ptrInt161, 54, !dbg !273
  %cusan_ptrEpochCast170 = trunc i64 %cusan_ptrEpoch169 to i8, !dbg !273
  %cusan_isEpochInvalid171 = icmp ugt i8 %cusan_ptrEpochCast170, %cusan_epochRem, !dbg !273
  %cusan_isLocali1172 = trunc i64 %cusan_isLocal166 to i1, !dbg !273
  %cusan_isEpochInvalidOrPtr173 = and i1 %cusan_isEpochInvalid171, %cusan_isLocali1172, !dbg !273
  %cusan_tagPart174 = lshr i64 %cusan_ptrInt161, %cusan_dynOff168, !dbg !273
  %cusan_tag175 = and i64 %cusan_tagPart174, 63, !dbg !273
  %cusan_alignMask176 = shl i64 8, %cusan_tag175, !dbg !273
  %cusan_alignMask177 = sub i64 %cusan_alignMask176, 1, !dbg !273
  %cusan_alignMask178 = xor i64 %cusan_alignMask177, -1, !dbg !273
  %cusan_alignedPtrInt179 = and i64 %cusan_rawPtrInt163, %cusan_alignMask178, !dbg !273
  %cusan_alignedPtr180 = inttoptr i64 %cusan_alignedPtrInt179 to ptr, !dbg !273
  %cusan_exactSize181 = load i64, ptr %cusan_alignedPtr180, align 8, !dbg !273
  %cusan_bound182 = add i64 %cusan_rawPtrInt163, 4, !dbg !273
  %cusan_sizeBound183 = add i64 %cusan_alignedPtrInt179, %cusan_exactSize181, !dbg !273
  %cusan_isInvalid184 = icmp ugt i64 %cusan_bound182, %cusan_sizeBound183, !dbg !273
  %cusan_accessOff185 = sub i64 %cusan_rawPtrInt163, %cusan_alignedPtrInt179, !dbg !273
  %cusan_isInvalidLeft186 = icmp slt i64 %cusan_accessOff185, 8, !dbg !273
  %cusan_isInvalid187 = or i1 %cusan_isInvalid184, %cusan_isInvalidLeft186, !dbg !273
  %cusan_isInvalidFinal188 = or i1 %cusan_isInvalid187, %cusan_isInvalidPtr162, !dbg !273
  %cusan_isInvalidOrEpoch189 = or i1 %cusan_isInvalidFinal188, %cusan_isEpochInvalidOrPtr173, !dbg !273
  br i1 %cusan_isInvalidOrEpoch189, label %cusan_warn190, label %mem.cont191, !dbg !273, !prof !19

mem.cont191:                                      ; preds = %cusan_warn190, %.preheader
  %111 = load float, ptr %cusan_rawPtr164, align 4, !dbg !273, !tbaa !62, !cusan_instrumented !14
  %112 = add i32 %106, %84, !dbg !274
  %113 = sext i32 %112 to i64, !dbg !275
  %114 = getelementptr inbounds float, ptr %2, i64 %113, !dbg !275
  %cusan_origPtrInt51 = ptrtoint ptr %2 to i64, !dbg !275
  %cusan_gepPtrInt52 = ptrtoint ptr %114 to i64, !dbg !275
  %cusan_isLocalShifted53 = lshr i64 %cusan_origPtrInt51, 48, !dbg !275
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !275
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !275
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !275
  %cusan_tagPart57 = lshr i64 %cusan_origPtrInt51, %cusan_dynOff56, !dbg !275
  %cusan_tag58 = and i64 %cusan_tagPart57, 63, !dbg !275
  %cusan_shiftBaseSize59 = add i64 %cusan_tag58, 3, !dbg !275
  %cusan_leastBits60 = xor i64 %cusan_origPtrInt51, %cusan_gepPtrInt52, !dbg !275
  %cusan_isInvalid61 = lshr i64 %cusan_leastBits60, %cusan_shiftBaseSize59, !dbg !275
  %cusan_isInvalidCmp62 = icmp ugt i64 %cusan_isInvalid61, 0, !dbg !275
  %cusan_isInvalidZExt63 = zext i1 %cusan_isInvalidCmp62 to i64, !dbg !275
  %cusan_isInvalidShifted64 = shl i64 %cusan_isInvalidZExt63, 63, !dbg !275
  %cusan_newGEPInt65 = or i64 %cusan_gepPtrInt52, %cusan_isInvalidShifted64, !dbg !275
  %cusan_newGEP66 = inttoptr i64 %cusan_newGEPInt65 to ptr, !dbg !275
  %cusan_ptrInt192 = ptrtoint ptr %cusan_newGEP66 to i64, !dbg !275
  %cusan_isInvalidPtr193 = icmp uge i64 %cusan_ptrInt192, -9223372036854775808, !dbg !275
  %cusan_rawPtrInt194 = and i64 %cusan_ptrInt192, -1152640029630136321, !dbg !275
  %cusan_rawPtr195 = inttoptr i64 %cusan_rawPtrInt194 to ptr, !dbg !275
  %cusan_isLocalShifted196 = lshr i64 %cusan_ptrInt192, 48, !dbg !275
  %cusan_isLocal197 = and i64 %cusan_isLocalShifted196, 1, !dbg !275
  %cusan_dynOff198 = mul i64 %cusan_isLocal197, 8, !dbg !275
  %cusan_dynOff199 = add i64 %cusan_dynOff198, 41, !dbg !275
  %cusan_ptrEpoch200 = lshr i64 %cusan_ptrInt192, 54, !dbg !275
  %cusan_ptrEpochCast201 = trunc i64 %cusan_ptrEpoch200 to i8, !dbg !275
  %cusan_isEpochInvalid202 = icmp ugt i8 %cusan_ptrEpochCast201, %cusan_epochRem, !dbg !275
  %cusan_isLocali1203 = trunc i64 %cusan_isLocal197 to i1, !dbg !275
  %cusan_isEpochInvalidOrPtr204 = and i1 %cusan_isEpochInvalid202, %cusan_isLocali1203, !dbg !275
  %cusan_tagPart205 = lshr i64 %cusan_ptrInt192, %cusan_dynOff199, !dbg !275
  %cusan_tag206 = and i64 %cusan_tagPart205, 63, !dbg !275
  %cusan_alignMask207 = shl i64 8, %cusan_tag206, !dbg !275
  %cusan_alignMask208 = sub i64 %cusan_alignMask207, 1, !dbg !275
  %cusan_alignMask209 = xor i64 %cusan_alignMask208, -1, !dbg !275
  %cusan_alignedPtrInt210 = and i64 %cusan_rawPtrInt194, %cusan_alignMask209, !dbg !275
  %cusan_alignedPtr211 = inttoptr i64 %cusan_alignedPtrInt210 to ptr, !dbg !275
  %cusan_exactSize212 = load i64, ptr %cusan_alignedPtr211, align 8, !dbg !275
  %cusan_bound213 = add i64 %cusan_rawPtrInt194, 4, !dbg !275
  %cusan_sizeBound214 = add i64 %cusan_alignedPtrInt210, %cusan_exactSize212, !dbg !275
  %cusan_isInvalid215 = icmp ugt i64 %cusan_bound213, %cusan_sizeBound214, !dbg !275
  %cusan_accessOff216 = sub i64 %cusan_rawPtrInt194, %cusan_alignedPtrInt210, !dbg !275
  %cusan_isInvalidLeft217 = icmp slt i64 %cusan_accessOff216, 8, !dbg !275
  %cusan_isInvalid218 = or i1 %cusan_isInvalid215, %cusan_isInvalidLeft217, !dbg !275
  %cusan_isInvalidFinal219 = or i1 %cusan_isInvalid218, %cusan_isInvalidPtr193, !dbg !275
  %cusan_isInvalidOrEpoch220 = or i1 %cusan_isInvalidFinal219, %cusan_isEpochInvalidOrPtr204, !dbg !275
  br i1 %cusan_isInvalidOrEpoch220, label %cusan_warn221, label %mem.cont222, !dbg !275, !prof !19

mem.cont222:                                      ; preds = %cusan_warn221, %mem.cont191
  %115 = load float, ptr %cusan_rawPtr195, align 4, !dbg !275, !tbaa !62, !cusan_instrumented !14
  %116 = fmul contract float %111, %115, !dbg !276
  %117 = fadd contract float %107, %116, !dbg !277
  %118 = or disjoint i32 %106, 1, !dbg !282
  %119 = add i32 %118, %81, !dbg !272
  %120 = sext i32 %119 to i64, !dbg !273
  %121 = getelementptr inbounds float, ptr %1, i64 %120, !dbg !273
  %cusan_origPtrInt67 = ptrtoint ptr %1 to i64, !dbg !273
  %cusan_gepPtrInt68 = ptrtoint ptr %121 to i64, !dbg !273
  %cusan_isLocalShifted69 = lshr i64 %cusan_origPtrInt67, 48, !dbg !273
  %cusan_isLocal70 = and i64 %cusan_isLocalShifted69, 1, !dbg !273
  %cusan_dynOff71 = mul i64 %cusan_isLocal70, 8, !dbg !273
  %cusan_dynOff72 = add i64 %cusan_dynOff71, 41, !dbg !273
  %cusan_tagPart73 = lshr i64 %cusan_origPtrInt67, %cusan_dynOff72, !dbg !273
  %cusan_tag74 = and i64 %cusan_tagPart73, 63, !dbg !273
  %cusan_shiftBaseSize75 = add i64 %cusan_tag74, 3, !dbg !273
  %cusan_leastBits76 = xor i64 %cusan_origPtrInt67, %cusan_gepPtrInt68, !dbg !273
  %cusan_isInvalid77 = lshr i64 %cusan_leastBits76, %cusan_shiftBaseSize75, !dbg !273
  %cusan_isInvalidCmp78 = icmp ugt i64 %cusan_isInvalid77, 0, !dbg !273
  %cusan_isInvalidZExt79 = zext i1 %cusan_isInvalidCmp78 to i64, !dbg !273
  %cusan_isInvalidShifted80 = shl i64 %cusan_isInvalidZExt79, 63, !dbg !273
  %cusan_newGEPInt81 = or i64 %cusan_gepPtrInt68, %cusan_isInvalidShifted80, !dbg !273
  %cusan_newGEP82 = inttoptr i64 %cusan_newGEPInt81 to ptr, !dbg !273
  %cusan_ptrInt223 = ptrtoint ptr %cusan_newGEP82 to i64, !dbg !273
  %cusan_isInvalidPtr224 = icmp uge i64 %cusan_ptrInt223, -9223372036854775808, !dbg !273
  %cusan_rawPtrInt225 = and i64 %cusan_ptrInt223, -1152640029630136321, !dbg !273
  %cusan_rawPtr226 = inttoptr i64 %cusan_rawPtrInt225 to ptr, !dbg !273
  %cusan_isLocalShifted227 = lshr i64 %cusan_ptrInt223, 48, !dbg !273
  %cusan_isLocal228 = and i64 %cusan_isLocalShifted227, 1, !dbg !273
  %cusan_dynOff229 = mul i64 %cusan_isLocal228, 8, !dbg !273
  %cusan_dynOff230 = add i64 %cusan_dynOff229, 41, !dbg !273
  %cusan_ptrEpoch231 = lshr i64 %cusan_ptrInt223, 54, !dbg !273
  %cusan_ptrEpochCast232 = trunc i64 %cusan_ptrEpoch231 to i8, !dbg !273
  %cusan_isEpochInvalid233 = icmp ugt i8 %cusan_ptrEpochCast232, %cusan_epochRem, !dbg !273
  %cusan_isLocali1234 = trunc i64 %cusan_isLocal228 to i1, !dbg !273
  %cusan_isEpochInvalidOrPtr235 = and i1 %cusan_isEpochInvalid233, %cusan_isLocali1234, !dbg !273
  %cusan_tagPart236 = lshr i64 %cusan_ptrInt223, %cusan_dynOff230, !dbg !273
  %cusan_tag237 = and i64 %cusan_tagPart236, 63, !dbg !273
  %cusan_alignMask238 = shl i64 8, %cusan_tag237, !dbg !273
  %cusan_alignMask239 = sub i64 %cusan_alignMask238, 1, !dbg !273
  %cusan_alignMask240 = xor i64 %cusan_alignMask239, -1, !dbg !273
  %cusan_alignedPtrInt241 = and i64 %cusan_rawPtrInt225, %cusan_alignMask240, !dbg !273
  %cusan_alignedPtr242 = inttoptr i64 %cusan_alignedPtrInt241 to ptr, !dbg !273
  %cusan_exactSize243 = load i64, ptr %cusan_alignedPtr242, align 8, !dbg !273
  %cusan_bound244 = add i64 %cusan_rawPtrInt225, 4, !dbg !273
  %cusan_sizeBound245 = add i64 %cusan_alignedPtrInt241, %cusan_exactSize243, !dbg !273
  %cusan_isInvalid246 = icmp ugt i64 %cusan_bound244, %cusan_sizeBound245, !dbg !273
  %cusan_accessOff247 = sub i64 %cusan_rawPtrInt225, %cusan_alignedPtrInt241, !dbg !273
  %cusan_isInvalidLeft248 = icmp slt i64 %cusan_accessOff247, 8, !dbg !273
  %cusan_isInvalid249 = or i1 %cusan_isInvalid246, %cusan_isInvalidLeft248, !dbg !273
  %cusan_isInvalidFinal250 = or i1 %cusan_isInvalid249, %cusan_isInvalidPtr224, !dbg !273
  %cusan_isInvalidOrEpoch251 = or i1 %cusan_isInvalidFinal250, %cusan_isEpochInvalidOrPtr235, !dbg !273
  br i1 %cusan_isInvalidOrEpoch251, label %cusan_warn252, label %mem.cont253, !dbg !273, !prof !19

mem.cont253:                                      ; preds = %cusan_warn252, %mem.cont222
  %122 = load float, ptr %cusan_rawPtr226, align 4, !dbg !273, !tbaa !62, !cusan_instrumented !14
  %123 = add i32 %118, %84, !dbg !274
  %124 = sext i32 %123 to i64, !dbg !275
  %125 = getelementptr inbounds float, ptr %2, i64 %124, !dbg !275
  %cusan_origPtrInt83 = ptrtoint ptr %2 to i64, !dbg !275
  %cusan_gepPtrInt84 = ptrtoint ptr %125 to i64, !dbg !275
  %cusan_isLocalShifted85 = lshr i64 %cusan_origPtrInt83, 48, !dbg !275
  %cusan_isLocal86 = and i64 %cusan_isLocalShifted85, 1, !dbg !275
  %cusan_dynOff87 = mul i64 %cusan_isLocal86, 8, !dbg !275
  %cusan_dynOff88 = add i64 %cusan_dynOff87, 41, !dbg !275
  %cusan_tagPart89 = lshr i64 %cusan_origPtrInt83, %cusan_dynOff88, !dbg !275
  %cusan_tag90 = and i64 %cusan_tagPart89, 63, !dbg !275
  %cusan_shiftBaseSize91 = add i64 %cusan_tag90, 3, !dbg !275
  %cusan_leastBits92 = xor i64 %cusan_origPtrInt83, %cusan_gepPtrInt84, !dbg !275
  %cusan_isInvalid93 = lshr i64 %cusan_leastBits92, %cusan_shiftBaseSize91, !dbg !275
  %cusan_isInvalidCmp94 = icmp ugt i64 %cusan_isInvalid93, 0, !dbg !275
  %cusan_isInvalidZExt95 = zext i1 %cusan_isInvalidCmp94 to i64, !dbg !275
  %cusan_isInvalidShifted96 = shl i64 %cusan_isInvalidZExt95, 63, !dbg !275
  %cusan_newGEPInt97 = or i64 %cusan_gepPtrInt84, %cusan_isInvalidShifted96, !dbg !275
  %cusan_newGEP98 = inttoptr i64 %cusan_newGEPInt97 to ptr, !dbg !275
  %cusan_ptrInt254 = ptrtoint ptr %cusan_newGEP98 to i64, !dbg !275
  %cusan_isInvalidPtr255 = icmp uge i64 %cusan_ptrInt254, -9223372036854775808, !dbg !275
  %cusan_rawPtrInt256 = and i64 %cusan_ptrInt254, -1152640029630136321, !dbg !275
  %cusan_rawPtr257 = inttoptr i64 %cusan_rawPtrInt256 to ptr, !dbg !275
  %cusan_isLocalShifted258 = lshr i64 %cusan_ptrInt254, 48, !dbg !275
  %cusan_isLocal259 = and i64 %cusan_isLocalShifted258, 1, !dbg !275
  %cusan_dynOff260 = mul i64 %cusan_isLocal259, 8, !dbg !275
  %cusan_dynOff261 = add i64 %cusan_dynOff260, 41, !dbg !275
  %cusan_ptrEpoch262 = lshr i64 %cusan_ptrInt254, 54, !dbg !275
  %cusan_ptrEpochCast263 = trunc i64 %cusan_ptrEpoch262 to i8, !dbg !275
  %cusan_isEpochInvalid264 = icmp ugt i8 %cusan_ptrEpochCast263, %cusan_epochRem, !dbg !275
  %cusan_isLocali1265 = trunc i64 %cusan_isLocal259 to i1, !dbg !275
  %cusan_isEpochInvalidOrPtr266 = and i1 %cusan_isEpochInvalid264, %cusan_isLocali1265, !dbg !275
  %cusan_tagPart267 = lshr i64 %cusan_ptrInt254, %cusan_dynOff261, !dbg !275
  %cusan_tag268 = and i64 %cusan_tagPart267, 63, !dbg !275
  %cusan_alignMask269 = shl i64 8, %cusan_tag268, !dbg !275
  %cusan_alignMask270 = sub i64 %cusan_alignMask269, 1, !dbg !275
  %cusan_alignMask271 = xor i64 %cusan_alignMask270, -1, !dbg !275
  %cusan_alignedPtrInt272 = and i64 %cusan_rawPtrInt256, %cusan_alignMask271, !dbg !275
  %cusan_alignedPtr273 = inttoptr i64 %cusan_alignedPtrInt272 to ptr, !dbg !275
  %cusan_exactSize274 = load i64, ptr %cusan_alignedPtr273, align 8, !dbg !275
  %cusan_bound275 = add i64 %cusan_rawPtrInt256, 4, !dbg !275
  %cusan_sizeBound276 = add i64 %cusan_alignedPtrInt272, %cusan_exactSize274, !dbg !275
  %cusan_isInvalid277 = icmp ugt i64 %cusan_bound275, %cusan_sizeBound276, !dbg !275
  %cusan_accessOff278 = sub i64 %cusan_rawPtrInt256, %cusan_alignedPtrInt272, !dbg !275
  %cusan_isInvalidLeft279 = icmp slt i64 %cusan_accessOff278, 8, !dbg !275
  %cusan_isInvalid280 = or i1 %cusan_isInvalid277, %cusan_isInvalidLeft279, !dbg !275
  %cusan_isInvalidFinal281 = or i1 %cusan_isInvalid280, %cusan_isInvalidPtr255, !dbg !275
  %cusan_isInvalidOrEpoch282 = or i1 %cusan_isInvalidFinal281, %cusan_isEpochInvalidOrPtr266, !dbg !275
  br i1 %cusan_isInvalidOrEpoch282, label %cusan_warn283, label %mem.cont284, !dbg !275, !prof !19

mem.cont284:                                      ; preds = %cusan_warn283, %mem.cont253
  %126 = load float, ptr %cusan_rawPtr257, align 4, !dbg !275, !tbaa !62, !cusan_instrumented !14
  %127 = fmul contract float %122, %126, !dbg !276
  %128 = fadd contract float %117, %127, !dbg !277
  %129 = add nuw i32 %106, 2, !dbg !282
  %130 = icmp eq i32 %129, %61, !dbg !268
  br i1 %130, label %.loopexit.loopexit, label %.preheader, !dbg !268, !llvm.loop !283

131:                                              ; preds = %.loopexit5
  %132 = mul nsw i32 %5, %25
  %133 = add i32 %132, %26
  %134 = mul i32 %133, %6
  %135 = add nsw i32 %134, %31
  %136 = sext i32 %135 to i64
  %137 = getelementptr inbounds float, ptr %3, i64 %136
  %cusan_origPtrInt99 = ptrtoint ptr %3 to i64, !dbg !285
  %cusan_gepPtrInt100 = ptrtoint ptr %137 to i64, !dbg !285
  %cusan_isLocalShifted101 = lshr i64 %cusan_origPtrInt99, 48, !dbg !285
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !285
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !285
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !285
  %cusan_tagPart105 = lshr i64 %cusan_origPtrInt99, %cusan_dynOff104, !dbg !285
  %cusan_tag106 = and i64 %cusan_tagPart105, 63, !dbg !285
  %cusan_shiftBaseSize107 = add i64 %cusan_tag106, 3, !dbg !285
  %cusan_leastBits108 = xor i64 %cusan_origPtrInt99, %cusan_gepPtrInt100, !dbg !285
  %cusan_isInvalid109 = lshr i64 %cusan_leastBits108, %cusan_shiftBaseSize107, !dbg !285
  %cusan_isInvalidCmp110 = icmp ugt i64 %cusan_isInvalid109, 0, !dbg !285
  %cusan_isInvalidZExt111 = zext i1 %cusan_isInvalidCmp110 to i64, !dbg !285
  %cusan_isInvalidShifted112 = shl i64 %cusan_isInvalidZExt111, 63, !dbg !285
  %cusan_newGEPInt113 = or i64 %cusan_gepPtrInt100, %cusan_isInvalidShifted112, !dbg !285
  %cusan_newGEP114 = inttoptr i64 %cusan_newGEPInt113 to ptr, !dbg !285
  %cusan_ptrInt285 = ptrtoint ptr %cusan_newGEP114 to i64, !dbg !285
  %cusan_isInvalidPtr286 = icmp uge i64 %cusan_ptrInt285, -9223372036854775808, !dbg !285
  %cusan_rawPtrInt287 = and i64 %cusan_ptrInt285, -1152640029630136321, !dbg !285
  %cusan_rawPtr288 = inttoptr i64 %cusan_rawPtrInt287 to ptr, !dbg !285
  %cusan_isLocalShifted289 = lshr i64 %cusan_ptrInt285, 48, !dbg !285
  %cusan_isLocal290 = and i64 %cusan_isLocalShifted289, 1, !dbg !285
  %cusan_dynOff291 = mul i64 %cusan_isLocal290, 8, !dbg !285
  %cusan_dynOff292 = add i64 %cusan_dynOff291, 41, !dbg !285
  %cusan_ptrEpoch293 = lshr i64 %cusan_ptrInt285, 54, !dbg !285
  %cusan_ptrEpochCast294 = trunc i64 %cusan_ptrEpoch293 to i8, !dbg !285
  %cusan_isEpochInvalid295 = icmp ugt i8 %cusan_ptrEpochCast294, %cusan_epochRem, !dbg !285
  %cusan_isLocali1296 = trunc i64 %cusan_isLocal290 to i1, !dbg !285
  %cusan_isEpochInvalidOrPtr297 = and i1 %cusan_isEpochInvalid295, %cusan_isLocali1296, !dbg !285
  %cusan_tagPart298 = lshr i64 %cusan_ptrInt285, %cusan_dynOff292, !dbg !285
  %cusan_tag299 = and i64 %cusan_tagPart298, 63, !dbg !285
  %cusan_alignMask300 = shl i64 8, %cusan_tag299, !dbg !285
  %cusan_alignMask301 = sub i64 %cusan_alignMask300, 1, !dbg !285
  %cusan_alignMask302 = xor i64 %cusan_alignMask301, -1, !dbg !285
  %cusan_alignedPtrInt303 = and i64 %cusan_rawPtrInt287, %cusan_alignMask302, !dbg !285
  %cusan_alignedPtr304 = inttoptr i64 %cusan_alignedPtrInt303 to ptr, !dbg !285
  %cusan_exactSize305 = load i64, ptr %cusan_alignedPtr304, align 8, !dbg !285
  %cusan_bound306 = add i64 %cusan_rawPtrInt287, 4, !dbg !285
  %cusan_sizeBound307 = add i64 %cusan_alignedPtrInt303, %cusan_exactSize305, !dbg !285
  %cusan_isInvalid308 = icmp ugt i64 %cusan_bound306, %cusan_sizeBound307, !dbg !285
  %cusan_accessOff309 = sub i64 %cusan_rawPtrInt287, %cusan_alignedPtrInt303, !dbg !285
  %cusan_isInvalidLeft310 = icmp slt i64 %cusan_accessOff309, 8, !dbg !285
  %cusan_isInvalid311 = or i1 %cusan_isInvalid308, %cusan_isInvalidLeft310, !dbg !285
  %cusan_isInvalidFinal312 = or i1 %cusan_isInvalid311, %cusan_isInvalidPtr286, !dbg !285
  %cusan_isInvalidOrEpoch313 = or i1 %cusan_isInvalidFinal312, %cusan_isEpochInvalidOrPtr297, !dbg !285
  br i1 %cusan_isInvalidOrEpoch313, label %cusan_warn314, label %mem.cont315, !dbg !285, !prof !19

mem.cont315:                                      ; preds = %cusan_warn314, %131
  store float %71, ptr %cusan_rawPtr288, align 4, !dbg !285, !tbaa !62, !cusan_instrumented !14
  br label %138, !dbg !286

138:                                              ; preds = %mem.cont315, %.loopexit5
  ret void, !dbg !287

cusan_warn:                                       ; preds = %12
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !240, !cusan_instrumented !14
  br label %mem.cont, !dbg !240

cusan_warn128:                                    ; preds = %91
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !273, !cusan_instrumented !14
  br label %mem.cont129, !dbg !273

cusan_warn159:                                    ; preds = %mem.cont129
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !275, !cusan_instrumented !14
  br label %mem.cont160, !dbg !275

cusan_warn190:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !273, !cusan_instrumented !14
  br label %mem.cont191, !dbg !273

cusan_warn221:                                    ; preds = %mem.cont191
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !275, !cusan_instrumented !14
  br label %mem.cont222, !dbg !275

cusan_warn252:                                    ; preds = %mem.cont222
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !273, !cusan_instrumented !14
  br label %mem.cont253, !dbg !273

cusan_warn283:                                    ; preds = %mem.cont253
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !275, !cusan_instrumented !14
  br label %mem.cont284, !dbg !275

cusan_warn314:                                    ; preds = %131
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !285, !cusan_instrumented !14
  br label %mem.cont315, !dbg !285
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z30execute3Dconvolutiongroup2CudaPfS_S_S_iiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #0 !dbg !288 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !289
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !289
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !289
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !289
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !289
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !289
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !289
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !289
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !289
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !289
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !289
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !289
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !289
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !289
  %13 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !289
  %14 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !289
  %15 = add i32 %14, %13, !dbg !289
  %16 = add i32 %cusan_tid_x, %15, !dbg !289
  %17 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !289
  %18 = mul i32 %cusan_blk_z, %17, !dbg !289
  %19 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !289
  %20 = add i32 %19, %18, !dbg !289
  %21 = add i32 %cusan_blk_x, %20, !dbg !289
  %22 = mul i32 %21, %blockSize, !dbg !289
  %23 = add i32 %16, %22, !dbg !289
  %cusan_epochIdx = urem i32 %23, 524288, !dbg !289
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !289
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !289
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !289
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !289
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !289
  %24 = add i64 %cusan_lowerV, 1, !dbg !289
  %cusan_isInvalidRight = icmp ugt i64 %24, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !289
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !289
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !289
  %cusan_isInvalid133 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !289
  br i1 %cusan_isInvalid133, label %cusan_warn, label %mem.cont, !dbg !289, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %12
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !289
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !289
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !289
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !289
  %26 = add i32 %4, %25, !dbg !291
  %27 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !292
  %28 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !294
  %29 = icmp slt i32 %28, %9, !dbg !296
  %30 = icmp slt i32 %27, %9, !dbg !297
  %31 = sub nsw i32 %9, %27, !dbg !297
  %32 = select i1 %30, i32 %31, i32 0, !dbg !297
  %33 = sub nsw i32 %8, %32, !dbg !297
  %34 = sub nsw i32 %9, %28, !dbg !298
  %35 = select i1 %29, i32 %34, i32 0, !dbg !298
  %36 = sub nsw i32 %5, %9, !dbg !299
  %37 = icmp slt i32 %27, %36, !dbg !300
  %38 = sub i32 %5, %27, !dbg !300
  %39 = add i32 %38, %9, !dbg !300
  %40 = select i1 %37, i32 %33, i32 %39, !dbg !300
  %41 = shl i32 %10, 1
  %42 = icmp slt i32 %10, %41, !dbg !301
  br i1 %42, label %43, label %.loopexit7, !dbg !302

43:                                               ; preds = %mem.cont
  %44 = sub nsw i32 %6, %9, !dbg !303
  %45 = icmp slt i32 %28, %44, !dbg !304
  %46 = sub nsw i32 %8, %35, !dbg !298
  %47 = sub i32 %6, %28, !dbg !304
  %48 = add i32 %47, %9, !dbg !304
  %49 = select i1 %45, i32 %46, i32 %48, !dbg !304
  %50 = mul nsw i32 %7, %28, !dbg !296
  %51 = select i1 %29, i32 0, i32 %50, !dbg !296
  %52 = icmp sgt i32 %27, %9, !dbg !305
  %53 = sub nsw i32 %27, %9, !dbg !305
  %54 = mul nsw i32 %53, %5, !dbg !305
  %55 = select i1 %52, i32 %54, i32 0, !dbg !305
  %56 = icmp sgt i32 %40, 0
  %57 = icmp sgt i32 %49, 0
  %58 = add i32 %55, %51
  %59 = add i32 %26, -1
  %60 = mul i32 %10, %59
  %61 = and i32 %49, 1
  %62 = icmp eq i32 %49, 1
  %63 = and i32 %49, 2147483646
  %64 = icmp eq i32 %61, 0
  br label %65, !dbg !302

65:                                               ; preds = %.loopexit6, %43
  %66 = phi i32 [ %10, %43 ], [ %97, %.loopexit6 ]
  %67 = phi float [ 0.000000e+00, %43 ], [ %96, %.loopexit6 ]
  br i1 %56, label %68, label %.loopexit6, !dbg !306

68:                                               ; preds = %65
  %69 = mul nsw i32 %66, %5
  %70 = add i32 %66, %60
  %71 = mul i32 %70, %8
  %72 = add i32 %71, %32, !dbg !306
  br label %86, !dbg !306

.loopexit7.loopexit:                              ; preds = %.loopexit6
  br label %.loopexit7, !dbg !307

.loopexit7:                                       ; preds = %.loopexit7.loopexit, %mem.cont
  %73 = phi float [ 0.000000e+00, %mem.cont ], [ %96, %.loopexit7.loopexit ], !dbg !308
  %74 = sext i32 %26 to i64, !dbg !307
  %75 = getelementptr inbounds float, ptr %0, i64 %74, !dbg !307
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !307
  %cusan_gepPtrInt = ptrtoint ptr %75 to i64, !dbg !307
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !307
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !307
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !307
  %cusan_dynOff20 = add i64 %cusan_dynOff, 41, !dbg !307
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff20, !dbg !307
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !307
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !307
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !307
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !307
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !307
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !307
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !307
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !307
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !307
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !307
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !307
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !307
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !307
  %cusan_isLocalShifted134 = lshr i64 %cusan_ptrInt, 48, !dbg !307
  %cusan_isLocal135 = and i64 %cusan_isLocalShifted134, 1, !dbg !307
  %cusan_dynOff136 = mul i64 %cusan_isLocal135, 8, !dbg !307
  %cusan_dynOff137 = add i64 %cusan_dynOff136, 41, !dbg !307
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !307
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !307
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !307
  %cusan_isLocali1 = trunc i64 %cusan_isLocal135 to i1, !dbg !307
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !307
  %cusan_tagPart138 = lshr i64 %cusan_ptrInt, %cusan_dynOff137, !dbg !307
  %cusan_tag139 = and i64 %cusan_tagPart138, 63, !dbg !307
  %cusan_alignMask = shl i64 8, %cusan_tag139, !dbg !307
  %cusan_alignMask140 = sub i64 %cusan_alignMask, 1, !dbg !307
  %cusan_alignMask141 = xor i64 %cusan_alignMask140, -1, !dbg !307
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask141, !dbg !307
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !307
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !307
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !307
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !307
  %cusan_isInvalid142 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !307
  %cusan_accessOff143 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !307
  %cusan_isInvalidLeft144 = icmp slt i64 %cusan_accessOff143, 8, !dbg !307
  %cusan_isInvalid145 = or i1 %cusan_isInvalid142, %cusan_isInvalidLeft144, !dbg !307
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid145, %cusan_isInvalidPtr, !dbg !307
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !307
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn146, label %mem.cont147, !dbg !307, !prof !19

mem.cont147:                                      ; preds = %cusan_warn146, %.loopexit7
  %76 = load float, ptr %cusan_rawPtr, align 4, !dbg !307, !tbaa !62, !cusan_instrumented !14
  %77 = fadd contract float %73, %76, !dbg !309
  %78 = fcmp contract olt float %77, 0.000000e+00, !dbg !310
  %79 = select i1 %78, float 0.000000e+00, float %77, !dbg !310
  %80 = mul nsw i32 %26, %5, !dbg !311
  %81 = add i32 %80, %27, !dbg !312
  %82 = mul i32 %81, %6, !dbg !312
  %83 = add nsw i32 %82, %28, !dbg !313
  %84 = sext i32 %83 to i64, !dbg !314
  %85 = getelementptr inbounds float, ptr %3, i64 %84, !dbg !314
  %cusan_origPtrInt21 = ptrtoint ptr %3 to i64, !dbg !315
  %cusan_gepPtrInt22 = ptrtoint ptr %85 to i64, !dbg !315
  %cusan_isLocalShifted23 = lshr i64 %cusan_origPtrInt21, 48, !dbg !315
  %cusan_isLocal24 = and i64 %cusan_isLocalShifted23, 1, !dbg !315
  %cusan_dynOff25 = mul i64 %cusan_isLocal24, 8, !dbg !315
  %cusan_dynOff26 = add i64 %cusan_dynOff25, 41, !dbg !315
  %cusan_tagPart27 = lshr i64 %cusan_origPtrInt21, %cusan_dynOff26, !dbg !315
  %cusan_tag28 = and i64 %cusan_tagPart27, 63, !dbg !315
  %cusan_shiftBaseSize29 = add i64 %cusan_tag28, 3, !dbg !315
  %cusan_leastBits30 = xor i64 %cusan_origPtrInt21, %cusan_gepPtrInt22, !dbg !315
  %cusan_isInvalid31 = lshr i64 %cusan_leastBits30, %cusan_shiftBaseSize29, !dbg !315
  %cusan_isInvalidCmp32 = icmp ugt i64 %cusan_isInvalid31, 0, !dbg !315
  %cusan_isInvalidZExt33 = zext i1 %cusan_isInvalidCmp32 to i64, !dbg !315
  %cusan_isInvalidShifted34 = shl i64 %cusan_isInvalidZExt33, 63, !dbg !315
  %cusan_newGEPInt35 = or i64 %cusan_gepPtrInt22, %cusan_isInvalidShifted34, !dbg !315
  %cusan_newGEP36 = inttoptr i64 %cusan_newGEPInt35 to ptr, !dbg !315
  %cusan_ptrInt148 = ptrtoint ptr %cusan_newGEP36 to i64, !dbg !315
  %cusan_isInvalidPtr149 = icmp uge i64 %cusan_ptrInt148, -9223372036854775808, !dbg !315
  %cusan_rawPtrInt150 = and i64 %cusan_ptrInt148, -1152640029630136321, !dbg !315
  %cusan_rawPtr151 = inttoptr i64 %cusan_rawPtrInt150 to ptr, !dbg !315
  %cusan_isLocalShifted152 = lshr i64 %cusan_ptrInt148, 48, !dbg !315
  %cusan_isLocal153 = and i64 %cusan_isLocalShifted152, 1, !dbg !315
  %cusan_dynOff154 = mul i64 %cusan_isLocal153, 8, !dbg !315
  %cusan_dynOff155 = add i64 %cusan_dynOff154, 41, !dbg !315
  %cusan_ptrEpoch156 = lshr i64 %cusan_ptrInt148, 54, !dbg !315
  %cusan_ptrEpochCast157 = trunc i64 %cusan_ptrEpoch156 to i8, !dbg !315
  %cusan_isEpochInvalid158 = icmp ugt i8 %cusan_ptrEpochCast157, %cusan_epochRem, !dbg !315
  %cusan_isLocali1159 = trunc i64 %cusan_isLocal153 to i1, !dbg !315
  %cusan_isEpochInvalidOrPtr160 = and i1 %cusan_isEpochInvalid158, %cusan_isLocali1159, !dbg !315
  %cusan_tagPart161 = lshr i64 %cusan_ptrInt148, %cusan_dynOff155, !dbg !315
  %cusan_tag162 = and i64 %cusan_tagPart161, 63, !dbg !315
  %cusan_alignMask163 = shl i64 8, %cusan_tag162, !dbg !315
  %cusan_alignMask164 = sub i64 %cusan_alignMask163, 1, !dbg !315
  %cusan_alignMask165 = xor i64 %cusan_alignMask164, -1, !dbg !315
  %cusan_alignedPtrInt166 = and i64 %cusan_rawPtrInt150, %cusan_alignMask165, !dbg !315
  %cusan_alignedPtr167 = inttoptr i64 %cusan_alignedPtrInt166 to ptr, !dbg !315
  %cusan_exactSize168 = load i64, ptr %cusan_alignedPtr167, align 8, !dbg !315
  %cusan_bound169 = add i64 %cusan_rawPtrInt150, 4, !dbg !315
  %cusan_sizeBound170 = add i64 %cusan_alignedPtrInt166, %cusan_exactSize168, !dbg !315
  %cusan_isInvalid171 = icmp ugt i64 %cusan_bound169, %cusan_sizeBound170, !dbg !315
  %cusan_accessOff172 = sub i64 %cusan_rawPtrInt150, %cusan_alignedPtrInt166, !dbg !315
  %cusan_isInvalidLeft173 = icmp slt i64 %cusan_accessOff172, 8, !dbg !315
  %cusan_isInvalid174 = or i1 %cusan_isInvalid171, %cusan_isInvalidLeft173, !dbg !315
  %cusan_isInvalidFinal175 = or i1 %cusan_isInvalid174, %cusan_isInvalidPtr149, !dbg !315
  %cusan_isInvalidOrEpoch176 = or i1 %cusan_isInvalidFinal175, %cusan_isEpochInvalidOrPtr160, !dbg !315
  br i1 %cusan_isInvalidOrEpoch176, label %cusan_warn177, label %mem.cont178, !dbg !315, !prof !19

mem.cont178:                                      ; preds = %cusan_warn177, %mem.cont147
  store float %79, ptr %cusan_rawPtr151, align 4, !dbg !315, !tbaa !62, !cusan_instrumented !14
  ret void, !dbg !316

86:                                               ; preds = %113, %68
  %87 = phi i32 [ 0, %68 ], [ %115, %113 ]
  %88 = phi float [ %67, %68 ], [ %114, %113 ]
  br i1 %57, label %89, label %113, !dbg !317

89:                                               ; preds = %86
  %90 = add i32 %87, %69
  %91 = mul i32 %90, %6
  %92 = add i32 %58, %91
  %93 = add i32 %72, %87
  %94 = mul i32 %93, %8
  %95 = add i32 %94, %35
  br i1 %62, label %.loopexit, label %.preheader.preheader, !dbg !317

.preheader.preheader:                             ; preds = %89
  br label %.preheader, !dbg !317

.loopexit6.loopexit:                              ; preds = %113
  br label %.loopexit6, !dbg !318

.loopexit6:                                       ; preds = %.loopexit6.loopexit, %65
  %96 = phi float [ %67, %65 ], [ %114, %.loopexit6.loopexit ], !dbg !308
  %97 = add nsw i32 %66, 1, !dbg !318
  %98 = icmp eq i32 %97, %41, !dbg !301
  br i1 %98, label %.loopexit7.loopexit, label %65, !dbg !302, !llvm.loop !319

.loopexit.loopexit:                               ; preds = %mem.cont364
  br label %.loopexit, !dbg !317

.loopexit:                                        ; preds = %.loopexit.loopexit, %89
  %99 = phi float [ poison, %89 ], [ %139, %.loopexit.loopexit ]
  %100 = phi i32 [ 0, %89 ], [ %63, %.loopexit.loopexit ]
  %101 = phi float [ %88, %89 ], [ %139, %.loopexit.loopexit ]
  br i1 %64, label %113, label %102, !dbg !317

102:                                              ; preds = %.loopexit
  %103 = add i32 %100, %92, !dbg !321
  %104 = sext i32 %103 to i64, !dbg !322
  %105 = getelementptr inbounds float, ptr %1, i64 %104, !dbg !322
  %cusan_origPtrInt37 = ptrtoint ptr %1 to i64, !dbg !322
  %cusan_gepPtrInt38 = ptrtoint ptr %105 to i64, !dbg !322
  %cusan_isLocalShifted39 = lshr i64 %cusan_origPtrInt37, 48, !dbg !322
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !322
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !322
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !322
  %cusan_tagPart43 = lshr i64 %cusan_origPtrInt37, %cusan_dynOff42, !dbg !322
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !322
  %cusan_shiftBaseSize45 = add i64 %cusan_tag44, 3, !dbg !322
  %cusan_leastBits46 = xor i64 %cusan_origPtrInt37, %cusan_gepPtrInt38, !dbg !322
  %cusan_isInvalid47 = lshr i64 %cusan_leastBits46, %cusan_shiftBaseSize45, !dbg !322
  %cusan_isInvalidCmp48 = icmp ugt i64 %cusan_isInvalid47, 0, !dbg !322
  %cusan_isInvalidZExt49 = zext i1 %cusan_isInvalidCmp48 to i64, !dbg !322
  %cusan_isInvalidShifted50 = shl i64 %cusan_isInvalidZExt49, 63, !dbg !322
  %cusan_newGEPInt51 = or i64 %cusan_gepPtrInt38, %cusan_isInvalidShifted50, !dbg !322
  %cusan_newGEP52 = inttoptr i64 %cusan_newGEPInt51 to ptr, !dbg !322
  %cusan_ptrInt179 = ptrtoint ptr %cusan_newGEP52 to i64, !dbg !322
  %cusan_isInvalidPtr180 = icmp uge i64 %cusan_ptrInt179, -9223372036854775808, !dbg !322
  %cusan_rawPtrInt181 = and i64 %cusan_ptrInt179, -1152640029630136321, !dbg !322
  %cusan_rawPtr182 = inttoptr i64 %cusan_rawPtrInt181 to ptr, !dbg !322
  %cusan_isLocalShifted183 = lshr i64 %cusan_ptrInt179, 48, !dbg !322
  %cusan_isLocal184 = and i64 %cusan_isLocalShifted183, 1, !dbg !322
  %cusan_dynOff185 = mul i64 %cusan_isLocal184, 8, !dbg !322
  %cusan_dynOff186 = add i64 %cusan_dynOff185, 41, !dbg !322
  %cusan_ptrEpoch187 = lshr i64 %cusan_ptrInt179, 54, !dbg !322
  %cusan_ptrEpochCast188 = trunc i64 %cusan_ptrEpoch187 to i8, !dbg !322
  %cusan_isEpochInvalid189 = icmp ugt i8 %cusan_ptrEpochCast188, %cusan_epochRem, !dbg !322
  %cusan_isLocali1190 = trunc i64 %cusan_isLocal184 to i1, !dbg !322
  %cusan_isEpochInvalidOrPtr191 = and i1 %cusan_isEpochInvalid189, %cusan_isLocali1190, !dbg !322
  %cusan_tagPart192 = lshr i64 %cusan_ptrInt179, %cusan_dynOff186, !dbg !322
  %cusan_tag193 = and i64 %cusan_tagPart192, 63, !dbg !322
  %cusan_alignMask194 = shl i64 8, %cusan_tag193, !dbg !322
  %cusan_alignMask195 = sub i64 %cusan_alignMask194, 1, !dbg !322
  %cusan_alignMask196 = xor i64 %cusan_alignMask195, -1, !dbg !322
  %cusan_alignedPtrInt197 = and i64 %cusan_rawPtrInt181, %cusan_alignMask196, !dbg !322
  %cusan_alignedPtr198 = inttoptr i64 %cusan_alignedPtrInt197 to ptr, !dbg !322
  %cusan_exactSize199 = load i64, ptr %cusan_alignedPtr198, align 8, !dbg !322
  %cusan_bound200 = add i64 %cusan_rawPtrInt181, 4, !dbg !322
  %cusan_sizeBound201 = add i64 %cusan_alignedPtrInt197, %cusan_exactSize199, !dbg !322
  %cusan_isInvalid202 = icmp ugt i64 %cusan_bound200, %cusan_sizeBound201, !dbg !322
  %cusan_accessOff203 = sub i64 %cusan_rawPtrInt181, %cusan_alignedPtrInt197, !dbg !322
  %cusan_isInvalidLeft204 = icmp slt i64 %cusan_accessOff203, 8, !dbg !322
  %cusan_isInvalid205 = or i1 %cusan_isInvalid202, %cusan_isInvalidLeft204, !dbg !322
  %cusan_isInvalidFinal206 = or i1 %cusan_isInvalid205, %cusan_isInvalidPtr180, !dbg !322
  %cusan_isInvalidOrEpoch207 = or i1 %cusan_isInvalidFinal206, %cusan_isEpochInvalidOrPtr191, !dbg !322
  br i1 %cusan_isInvalidOrEpoch207, label %cusan_warn208, label %mem.cont209, !dbg !322, !prof !19

mem.cont209:                                      ; preds = %cusan_warn208, %102
  %106 = load float, ptr %cusan_rawPtr182, align 4, !dbg !322, !tbaa !62, !cusan_instrumented !14
  %107 = add i32 %100, %95, !dbg !323
  %108 = sext i32 %107 to i64, !dbg !324
  %109 = getelementptr inbounds float, ptr %2, i64 %108, !dbg !324
  %cusan_origPtrInt53 = ptrtoint ptr %2 to i64, !dbg !324
  %cusan_gepPtrInt54 = ptrtoint ptr %109 to i64, !dbg !324
  %cusan_isLocalShifted55 = lshr i64 %cusan_origPtrInt53, 48, !dbg !324
  %cusan_isLocal56 = and i64 %cusan_isLocalShifted55, 1, !dbg !324
  %cusan_dynOff57 = mul i64 %cusan_isLocal56, 8, !dbg !324
  %cusan_dynOff58 = add i64 %cusan_dynOff57, 41, !dbg !324
  %cusan_tagPart59 = lshr i64 %cusan_origPtrInt53, %cusan_dynOff58, !dbg !324
  %cusan_tag60 = and i64 %cusan_tagPart59, 63, !dbg !324
  %cusan_shiftBaseSize61 = add i64 %cusan_tag60, 3, !dbg !324
  %cusan_leastBits62 = xor i64 %cusan_origPtrInt53, %cusan_gepPtrInt54, !dbg !324
  %cusan_isInvalid63 = lshr i64 %cusan_leastBits62, %cusan_shiftBaseSize61, !dbg !324
  %cusan_isInvalidCmp64 = icmp ugt i64 %cusan_isInvalid63, 0, !dbg !324
  %cusan_isInvalidZExt65 = zext i1 %cusan_isInvalidCmp64 to i64, !dbg !324
  %cusan_isInvalidShifted66 = shl i64 %cusan_isInvalidZExt65, 63, !dbg !324
  %cusan_newGEPInt67 = or i64 %cusan_gepPtrInt54, %cusan_isInvalidShifted66, !dbg !324
  %cusan_newGEP68 = inttoptr i64 %cusan_newGEPInt67 to ptr, !dbg !324
  %cusan_ptrInt210 = ptrtoint ptr %cusan_newGEP68 to i64, !dbg !324
  %cusan_isInvalidPtr211 = icmp uge i64 %cusan_ptrInt210, -9223372036854775808, !dbg !324
  %cusan_rawPtrInt212 = and i64 %cusan_ptrInt210, -1152640029630136321, !dbg !324
  %cusan_rawPtr213 = inttoptr i64 %cusan_rawPtrInt212 to ptr, !dbg !324
  %cusan_isLocalShifted214 = lshr i64 %cusan_ptrInt210, 48, !dbg !324
  %cusan_isLocal215 = and i64 %cusan_isLocalShifted214, 1, !dbg !324
  %cusan_dynOff216 = mul i64 %cusan_isLocal215, 8, !dbg !324
  %cusan_dynOff217 = add i64 %cusan_dynOff216, 41, !dbg !324
  %cusan_ptrEpoch218 = lshr i64 %cusan_ptrInt210, 54, !dbg !324
  %cusan_ptrEpochCast219 = trunc i64 %cusan_ptrEpoch218 to i8, !dbg !324
  %cusan_isEpochInvalid220 = icmp ugt i8 %cusan_ptrEpochCast219, %cusan_epochRem, !dbg !324
  %cusan_isLocali1221 = trunc i64 %cusan_isLocal215 to i1, !dbg !324
  %cusan_isEpochInvalidOrPtr222 = and i1 %cusan_isEpochInvalid220, %cusan_isLocali1221, !dbg !324
  %cusan_tagPart223 = lshr i64 %cusan_ptrInt210, %cusan_dynOff217, !dbg !324
  %cusan_tag224 = and i64 %cusan_tagPart223, 63, !dbg !324
  %cusan_alignMask225 = shl i64 8, %cusan_tag224, !dbg !324
  %cusan_alignMask226 = sub i64 %cusan_alignMask225, 1, !dbg !324
  %cusan_alignMask227 = xor i64 %cusan_alignMask226, -1, !dbg !324
  %cusan_alignedPtrInt228 = and i64 %cusan_rawPtrInt212, %cusan_alignMask227, !dbg !324
  %cusan_alignedPtr229 = inttoptr i64 %cusan_alignedPtrInt228 to ptr, !dbg !324
  %cusan_exactSize230 = load i64, ptr %cusan_alignedPtr229, align 8, !dbg !324
  %cusan_bound231 = add i64 %cusan_rawPtrInt212, 4, !dbg !324
  %cusan_sizeBound232 = add i64 %cusan_alignedPtrInt228, %cusan_exactSize230, !dbg !324
  %cusan_isInvalid233 = icmp ugt i64 %cusan_bound231, %cusan_sizeBound232, !dbg !324
  %cusan_accessOff234 = sub i64 %cusan_rawPtrInt212, %cusan_alignedPtrInt228, !dbg !324
  %cusan_isInvalidLeft235 = icmp slt i64 %cusan_accessOff234, 8, !dbg !324
  %cusan_isInvalid236 = or i1 %cusan_isInvalid233, %cusan_isInvalidLeft235, !dbg !324
  %cusan_isInvalidFinal237 = or i1 %cusan_isInvalid236, %cusan_isInvalidPtr211, !dbg !324
  %cusan_isInvalidOrEpoch238 = or i1 %cusan_isInvalidFinal237, %cusan_isEpochInvalidOrPtr222, !dbg !324
  br i1 %cusan_isInvalidOrEpoch238, label %cusan_warn239, label %mem.cont240, !dbg !324, !prof !19

mem.cont240:                                      ; preds = %cusan_warn239, %mem.cont209
  %110 = load float, ptr %cusan_rawPtr213, align 4, !dbg !324, !tbaa !62, !cusan_instrumented !14
  %111 = fmul contract float %106, %110, !dbg !325
  %112 = fadd contract float %101, %111, !dbg !326
  br label %113, !dbg !327

113:                                              ; preds = %mem.cont240, %.loopexit, %86
  %114 = phi float [ %88, %86 ], [ %99, %.loopexit ], [ %112, %mem.cont240 ], !dbg !328
  %115 = add nuw nsw i32 %87, 1, !dbg !327
  %116 = icmp eq i32 %115, %40, !dbg !329
  br i1 %116, label %.loopexit6.loopexit, label %86, !dbg !306, !llvm.loop !330

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont364
  %117 = phi i32 [ %140, %mem.cont364 ], [ 0, %.preheader.preheader ]
  %118 = phi float [ %139, %mem.cont364 ], [ %88, %.preheader.preheader ]
  %119 = add i32 %117, %92, !dbg !321
  %120 = sext i32 %119 to i64, !dbg !322
  %121 = getelementptr inbounds float, ptr %1, i64 %120, !dbg !322
  %cusan_origPtrInt69 = ptrtoint ptr %1 to i64, !dbg !322
  %cusan_gepPtrInt70 = ptrtoint ptr %121 to i64, !dbg !322
  %cusan_isLocalShifted71 = lshr i64 %cusan_origPtrInt69, 48, !dbg !322
  %cusan_isLocal72 = and i64 %cusan_isLocalShifted71, 1, !dbg !322
  %cusan_dynOff73 = mul i64 %cusan_isLocal72, 8, !dbg !322
  %cusan_dynOff74 = add i64 %cusan_dynOff73, 41, !dbg !322
  %cusan_tagPart75 = lshr i64 %cusan_origPtrInt69, %cusan_dynOff74, !dbg !322
  %cusan_tag76 = and i64 %cusan_tagPart75, 63, !dbg !322
  %cusan_shiftBaseSize77 = add i64 %cusan_tag76, 3, !dbg !322
  %cusan_leastBits78 = xor i64 %cusan_origPtrInt69, %cusan_gepPtrInt70, !dbg !322
  %cusan_isInvalid79 = lshr i64 %cusan_leastBits78, %cusan_shiftBaseSize77, !dbg !322
  %cusan_isInvalidCmp80 = icmp ugt i64 %cusan_isInvalid79, 0, !dbg !322
  %cusan_isInvalidZExt81 = zext i1 %cusan_isInvalidCmp80 to i64, !dbg !322
  %cusan_isInvalidShifted82 = shl i64 %cusan_isInvalidZExt81, 63, !dbg !322
  %cusan_newGEPInt83 = or i64 %cusan_gepPtrInt70, %cusan_isInvalidShifted82, !dbg !322
  %cusan_newGEP84 = inttoptr i64 %cusan_newGEPInt83 to ptr, !dbg !322
  %cusan_ptrInt241 = ptrtoint ptr %cusan_newGEP84 to i64, !dbg !322
  %cusan_isInvalidPtr242 = icmp uge i64 %cusan_ptrInt241, -9223372036854775808, !dbg !322
  %cusan_rawPtrInt243 = and i64 %cusan_ptrInt241, -1152640029630136321, !dbg !322
  %cusan_rawPtr244 = inttoptr i64 %cusan_rawPtrInt243 to ptr, !dbg !322
  %cusan_isLocalShifted245 = lshr i64 %cusan_ptrInt241, 48, !dbg !322
  %cusan_isLocal246 = and i64 %cusan_isLocalShifted245, 1, !dbg !322
  %cusan_dynOff247 = mul i64 %cusan_isLocal246, 8, !dbg !322
  %cusan_dynOff248 = add i64 %cusan_dynOff247, 41, !dbg !322
  %cusan_ptrEpoch249 = lshr i64 %cusan_ptrInt241, 54, !dbg !322
  %cusan_ptrEpochCast250 = trunc i64 %cusan_ptrEpoch249 to i8, !dbg !322
  %cusan_isEpochInvalid251 = icmp ugt i8 %cusan_ptrEpochCast250, %cusan_epochRem, !dbg !322
  %cusan_isLocali1252 = trunc i64 %cusan_isLocal246 to i1, !dbg !322
  %cusan_isEpochInvalidOrPtr253 = and i1 %cusan_isEpochInvalid251, %cusan_isLocali1252, !dbg !322
  %cusan_tagPart254 = lshr i64 %cusan_ptrInt241, %cusan_dynOff248, !dbg !322
  %cusan_tag255 = and i64 %cusan_tagPart254, 63, !dbg !322
  %cusan_alignMask256 = shl i64 8, %cusan_tag255, !dbg !322
  %cusan_alignMask257 = sub i64 %cusan_alignMask256, 1, !dbg !322
  %cusan_alignMask258 = xor i64 %cusan_alignMask257, -1, !dbg !322
  %cusan_alignedPtrInt259 = and i64 %cusan_rawPtrInt243, %cusan_alignMask258, !dbg !322
  %cusan_alignedPtr260 = inttoptr i64 %cusan_alignedPtrInt259 to ptr, !dbg !322
  %cusan_exactSize261 = load i64, ptr %cusan_alignedPtr260, align 8, !dbg !322
  %cusan_bound262 = add i64 %cusan_rawPtrInt243, 4, !dbg !322
  %cusan_sizeBound263 = add i64 %cusan_alignedPtrInt259, %cusan_exactSize261, !dbg !322
  %cusan_isInvalid264 = icmp ugt i64 %cusan_bound262, %cusan_sizeBound263, !dbg !322
  %cusan_accessOff265 = sub i64 %cusan_rawPtrInt243, %cusan_alignedPtrInt259, !dbg !322
  %cusan_isInvalidLeft266 = icmp slt i64 %cusan_accessOff265, 8, !dbg !322
  %cusan_isInvalid267 = or i1 %cusan_isInvalid264, %cusan_isInvalidLeft266, !dbg !322
  %cusan_isInvalidFinal268 = or i1 %cusan_isInvalid267, %cusan_isInvalidPtr242, !dbg !322
  %cusan_isInvalidOrEpoch269 = or i1 %cusan_isInvalidFinal268, %cusan_isEpochInvalidOrPtr253, !dbg !322
  br i1 %cusan_isInvalidOrEpoch269, label %cusan_warn270, label %mem.cont271, !dbg !322, !prof !19

mem.cont271:                                      ; preds = %cusan_warn270, %.preheader
  %122 = load float, ptr %cusan_rawPtr244, align 4, !dbg !322, !tbaa !62, !cusan_instrumented !14
  %123 = add i32 %117, %95, !dbg !323
  %124 = sext i32 %123 to i64, !dbg !324
  %125 = getelementptr inbounds float, ptr %2, i64 %124, !dbg !324
  %cusan_origPtrInt85 = ptrtoint ptr %2 to i64, !dbg !324
  %cusan_gepPtrInt86 = ptrtoint ptr %125 to i64, !dbg !324
  %cusan_isLocalShifted87 = lshr i64 %cusan_origPtrInt85, 48, !dbg !324
  %cusan_isLocal88 = and i64 %cusan_isLocalShifted87, 1, !dbg !324
  %cusan_dynOff89 = mul i64 %cusan_isLocal88, 8, !dbg !324
  %cusan_dynOff90 = add i64 %cusan_dynOff89, 41, !dbg !324
  %cusan_tagPart91 = lshr i64 %cusan_origPtrInt85, %cusan_dynOff90, !dbg !324
  %cusan_tag92 = and i64 %cusan_tagPart91, 63, !dbg !324
  %cusan_shiftBaseSize93 = add i64 %cusan_tag92, 3, !dbg !324
  %cusan_leastBits94 = xor i64 %cusan_origPtrInt85, %cusan_gepPtrInt86, !dbg !324
  %cusan_isInvalid95 = lshr i64 %cusan_leastBits94, %cusan_shiftBaseSize93, !dbg !324
  %cusan_isInvalidCmp96 = icmp ugt i64 %cusan_isInvalid95, 0, !dbg !324
  %cusan_isInvalidZExt97 = zext i1 %cusan_isInvalidCmp96 to i64, !dbg !324
  %cusan_isInvalidShifted98 = shl i64 %cusan_isInvalidZExt97, 63, !dbg !324
  %cusan_newGEPInt99 = or i64 %cusan_gepPtrInt86, %cusan_isInvalidShifted98, !dbg !324
  %cusan_newGEP100 = inttoptr i64 %cusan_newGEPInt99 to ptr, !dbg !324
  %cusan_ptrInt272 = ptrtoint ptr %cusan_newGEP100 to i64, !dbg !324
  %cusan_isInvalidPtr273 = icmp uge i64 %cusan_ptrInt272, -9223372036854775808, !dbg !324
  %cusan_rawPtrInt274 = and i64 %cusan_ptrInt272, -1152640029630136321, !dbg !324
  %cusan_rawPtr275 = inttoptr i64 %cusan_rawPtrInt274 to ptr, !dbg !324
  %cusan_isLocalShifted276 = lshr i64 %cusan_ptrInt272, 48, !dbg !324
  %cusan_isLocal277 = and i64 %cusan_isLocalShifted276, 1, !dbg !324
  %cusan_dynOff278 = mul i64 %cusan_isLocal277, 8, !dbg !324
  %cusan_dynOff279 = add i64 %cusan_dynOff278, 41, !dbg !324
  %cusan_ptrEpoch280 = lshr i64 %cusan_ptrInt272, 54, !dbg !324
  %cusan_ptrEpochCast281 = trunc i64 %cusan_ptrEpoch280 to i8, !dbg !324
  %cusan_isEpochInvalid282 = icmp ugt i8 %cusan_ptrEpochCast281, %cusan_epochRem, !dbg !324
  %cusan_isLocali1283 = trunc i64 %cusan_isLocal277 to i1, !dbg !324
  %cusan_isEpochInvalidOrPtr284 = and i1 %cusan_isEpochInvalid282, %cusan_isLocali1283, !dbg !324
  %cusan_tagPart285 = lshr i64 %cusan_ptrInt272, %cusan_dynOff279, !dbg !324
  %cusan_tag286 = and i64 %cusan_tagPart285, 63, !dbg !324
  %cusan_alignMask287 = shl i64 8, %cusan_tag286, !dbg !324
  %cusan_alignMask288 = sub i64 %cusan_alignMask287, 1, !dbg !324
  %cusan_alignMask289 = xor i64 %cusan_alignMask288, -1, !dbg !324
  %cusan_alignedPtrInt290 = and i64 %cusan_rawPtrInt274, %cusan_alignMask289, !dbg !324
  %cusan_alignedPtr291 = inttoptr i64 %cusan_alignedPtrInt290 to ptr, !dbg !324
  %cusan_exactSize292 = load i64, ptr %cusan_alignedPtr291, align 8, !dbg !324
  %cusan_bound293 = add i64 %cusan_rawPtrInt274, 4, !dbg !324
  %cusan_sizeBound294 = add i64 %cusan_alignedPtrInt290, %cusan_exactSize292, !dbg !324
  %cusan_isInvalid295 = icmp ugt i64 %cusan_bound293, %cusan_sizeBound294, !dbg !324
  %cusan_accessOff296 = sub i64 %cusan_rawPtrInt274, %cusan_alignedPtrInt290, !dbg !324
  %cusan_isInvalidLeft297 = icmp slt i64 %cusan_accessOff296, 8, !dbg !324
  %cusan_isInvalid298 = or i1 %cusan_isInvalid295, %cusan_isInvalidLeft297, !dbg !324
  %cusan_isInvalidFinal299 = or i1 %cusan_isInvalid298, %cusan_isInvalidPtr273, !dbg !324
  %cusan_isInvalidOrEpoch300 = or i1 %cusan_isInvalidFinal299, %cusan_isEpochInvalidOrPtr284, !dbg !324
  br i1 %cusan_isInvalidOrEpoch300, label %cusan_warn301, label %mem.cont302, !dbg !324, !prof !19

mem.cont302:                                      ; preds = %cusan_warn301, %mem.cont271
  %126 = load float, ptr %cusan_rawPtr275, align 4, !dbg !324, !tbaa !62, !cusan_instrumented !14
  %127 = fmul contract float %122, %126, !dbg !325
  %128 = fadd contract float %118, %127, !dbg !326
  %129 = or disjoint i32 %117, 1, !dbg !332
  %130 = add i32 %129, %92, !dbg !321
  %131 = sext i32 %130 to i64, !dbg !322
  %132 = getelementptr inbounds float, ptr %1, i64 %131, !dbg !322
  %cusan_origPtrInt101 = ptrtoint ptr %1 to i64, !dbg !322
  %cusan_gepPtrInt102 = ptrtoint ptr %132 to i64, !dbg !322
  %cusan_isLocalShifted103 = lshr i64 %cusan_origPtrInt101, 48, !dbg !322
  %cusan_isLocal104 = and i64 %cusan_isLocalShifted103, 1, !dbg !322
  %cusan_dynOff105 = mul i64 %cusan_isLocal104, 8, !dbg !322
  %cusan_dynOff106 = add i64 %cusan_dynOff105, 41, !dbg !322
  %cusan_tagPart107 = lshr i64 %cusan_origPtrInt101, %cusan_dynOff106, !dbg !322
  %cusan_tag108 = and i64 %cusan_tagPart107, 63, !dbg !322
  %cusan_shiftBaseSize109 = add i64 %cusan_tag108, 3, !dbg !322
  %cusan_leastBits110 = xor i64 %cusan_origPtrInt101, %cusan_gepPtrInt102, !dbg !322
  %cusan_isInvalid111 = lshr i64 %cusan_leastBits110, %cusan_shiftBaseSize109, !dbg !322
  %cusan_isInvalidCmp112 = icmp ugt i64 %cusan_isInvalid111, 0, !dbg !322
  %cusan_isInvalidZExt113 = zext i1 %cusan_isInvalidCmp112 to i64, !dbg !322
  %cusan_isInvalidShifted114 = shl i64 %cusan_isInvalidZExt113, 63, !dbg !322
  %cusan_newGEPInt115 = or i64 %cusan_gepPtrInt102, %cusan_isInvalidShifted114, !dbg !322
  %cusan_newGEP116 = inttoptr i64 %cusan_newGEPInt115 to ptr, !dbg !322
  %cusan_ptrInt303 = ptrtoint ptr %cusan_newGEP116 to i64, !dbg !322
  %cusan_isInvalidPtr304 = icmp uge i64 %cusan_ptrInt303, -9223372036854775808, !dbg !322
  %cusan_rawPtrInt305 = and i64 %cusan_ptrInt303, -1152640029630136321, !dbg !322
  %cusan_rawPtr306 = inttoptr i64 %cusan_rawPtrInt305 to ptr, !dbg !322
  %cusan_isLocalShifted307 = lshr i64 %cusan_ptrInt303, 48, !dbg !322
  %cusan_isLocal308 = and i64 %cusan_isLocalShifted307, 1, !dbg !322
  %cusan_dynOff309 = mul i64 %cusan_isLocal308, 8, !dbg !322
  %cusan_dynOff310 = add i64 %cusan_dynOff309, 41, !dbg !322
  %cusan_ptrEpoch311 = lshr i64 %cusan_ptrInt303, 54, !dbg !322
  %cusan_ptrEpochCast312 = trunc i64 %cusan_ptrEpoch311 to i8, !dbg !322
  %cusan_isEpochInvalid313 = icmp ugt i8 %cusan_ptrEpochCast312, %cusan_epochRem, !dbg !322
  %cusan_isLocali1314 = trunc i64 %cusan_isLocal308 to i1, !dbg !322
  %cusan_isEpochInvalidOrPtr315 = and i1 %cusan_isEpochInvalid313, %cusan_isLocali1314, !dbg !322
  %cusan_tagPart316 = lshr i64 %cusan_ptrInt303, %cusan_dynOff310, !dbg !322
  %cusan_tag317 = and i64 %cusan_tagPart316, 63, !dbg !322
  %cusan_alignMask318 = shl i64 8, %cusan_tag317, !dbg !322
  %cusan_alignMask319 = sub i64 %cusan_alignMask318, 1, !dbg !322
  %cusan_alignMask320 = xor i64 %cusan_alignMask319, -1, !dbg !322
  %cusan_alignedPtrInt321 = and i64 %cusan_rawPtrInt305, %cusan_alignMask320, !dbg !322
  %cusan_alignedPtr322 = inttoptr i64 %cusan_alignedPtrInt321 to ptr, !dbg !322
  %cusan_exactSize323 = load i64, ptr %cusan_alignedPtr322, align 8, !dbg !322
  %cusan_bound324 = add i64 %cusan_rawPtrInt305, 4, !dbg !322
  %cusan_sizeBound325 = add i64 %cusan_alignedPtrInt321, %cusan_exactSize323, !dbg !322
  %cusan_isInvalid326 = icmp ugt i64 %cusan_bound324, %cusan_sizeBound325, !dbg !322
  %cusan_accessOff327 = sub i64 %cusan_rawPtrInt305, %cusan_alignedPtrInt321, !dbg !322
  %cusan_isInvalidLeft328 = icmp slt i64 %cusan_accessOff327, 8, !dbg !322
  %cusan_isInvalid329 = or i1 %cusan_isInvalid326, %cusan_isInvalidLeft328, !dbg !322
  %cusan_isInvalidFinal330 = or i1 %cusan_isInvalid329, %cusan_isInvalidPtr304, !dbg !322
  %cusan_isInvalidOrEpoch331 = or i1 %cusan_isInvalidFinal330, %cusan_isEpochInvalidOrPtr315, !dbg !322
  br i1 %cusan_isInvalidOrEpoch331, label %cusan_warn332, label %mem.cont333, !dbg !322, !prof !19

mem.cont333:                                      ; preds = %cusan_warn332, %mem.cont302
  %133 = load float, ptr %cusan_rawPtr306, align 4, !dbg !322, !tbaa !62, !cusan_instrumented !14
  %134 = add i32 %129, %95, !dbg !323
  %135 = sext i32 %134 to i64, !dbg !324
  %136 = getelementptr inbounds float, ptr %2, i64 %135, !dbg !324
  %cusan_origPtrInt117 = ptrtoint ptr %2 to i64, !dbg !324
  %cusan_gepPtrInt118 = ptrtoint ptr %136 to i64, !dbg !324
  %cusan_isLocalShifted119 = lshr i64 %cusan_origPtrInt117, 48, !dbg !324
  %cusan_isLocal120 = and i64 %cusan_isLocalShifted119, 1, !dbg !324
  %cusan_dynOff121 = mul i64 %cusan_isLocal120, 8, !dbg !324
  %cusan_dynOff122 = add i64 %cusan_dynOff121, 41, !dbg !324
  %cusan_tagPart123 = lshr i64 %cusan_origPtrInt117, %cusan_dynOff122, !dbg !324
  %cusan_tag124 = and i64 %cusan_tagPart123, 63, !dbg !324
  %cusan_shiftBaseSize125 = add i64 %cusan_tag124, 3, !dbg !324
  %cusan_leastBits126 = xor i64 %cusan_origPtrInt117, %cusan_gepPtrInt118, !dbg !324
  %cusan_isInvalid127 = lshr i64 %cusan_leastBits126, %cusan_shiftBaseSize125, !dbg !324
  %cusan_isInvalidCmp128 = icmp ugt i64 %cusan_isInvalid127, 0, !dbg !324
  %cusan_isInvalidZExt129 = zext i1 %cusan_isInvalidCmp128 to i64, !dbg !324
  %cusan_isInvalidShifted130 = shl i64 %cusan_isInvalidZExt129, 63, !dbg !324
  %cusan_newGEPInt131 = or i64 %cusan_gepPtrInt118, %cusan_isInvalidShifted130, !dbg !324
  %cusan_newGEP132 = inttoptr i64 %cusan_newGEPInt131 to ptr, !dbg !324
  %cusan_ptrInt334 = ptrtoint ptr %cusan_newGEP132 to i64, !dbg !324
  %cusan_isInvalidPtr335 = icmp uge i64 %cusan_ptrInt334, -9223372036854775808, !dbg !324
  %cusan_rawPtrInt336 = and i64 %cusan_ptrInt334, -1152640029630136321, !dbg !324
  %cusan_rawPtr337 = inttoptr i64 %cusan_rawPtrInt336 to ptr, !dbg !324
  %cusan_isLocalShifted338 = lshr i64 %cusan_ptrInt334, 48, !dbg !324
  %cusan_isLocal339 = and i64 %cusan_isLocalShifted338, 1, !dbg !324
  %cusan_dynOff340 = mul i64 %cusan_isLocal339, 8, !dbg !324
  %cusan_dynOff341 = add i64 %cusan_dynOff340, 41, !dbg !324
  %cusan_ptrEpoch342 = lshr i64 %cusan_ptrInt334, 54, !dbg !324
  %cusan_ptrEpochCast343 = trunc i64 %cusan_ptrEpoch342 to i8, !dbg !324
  %cusan_isEpochInvalid344 = icmp ugt i8 %cusan_ptrEpochCast343, %cusan_epochRem, !dbg !324
  %cusan_isLocali1345 = trunc i64 %cusan_isLocal339 to i1, !dbg !324
  %cusan_isEpochInvalidOrPtr346 = and i1 %cusan_isEpochInvalid344, %cusan_isLocali1345, !dbg !324
  %cusan_tagPart347 = lshr i64 %cusan_ptrInt334, %cusan_dynOff341, !dbg !324
  %cusan_tag348 = and i64 %cusan_tagPart347, 63, !dbg !324
  %cusan_alignMask349 = shl i64 8, %cusan_tag348, !dbg !324
  %cusan_alignMask350 = sub i64 %cusan_alignMask349, 1, !dbg !324
  %cusan_alignMask351 = xor i64 %cusan_alignMask350, -1, !dbg !324
  %cusan_alignedPtrInt352 = and i64 %cusan_rawPtrInt336, %cusan_alignMask351, !dbg !324
  %cusan_alignedPtr353 = inttoptr i64 %cusan_alignedPtrInt352 to ptr, !dbg !324
  %cusan_exactSize354 = load i64, ptr %cusan_alignedPtr353, align 8, !dbg !324
  %cusan_bound355 = add i64 %cusan_rawPtrInt336, 4, !dbg !324
  %cusan_sizeBound356 = add i64 %cusan_alignedPtrInt352, %cusan_exactSize354, !dbg !324
  %cusan_isInvalid357 = icmp ugt i64 %cusan_bound355, %cusan_sizeBound356, !dbg !324
  %cusan_accessOff358 = sub i64 %cusan_rawPtrInt336, %cusan_alignedPtrInt352, !dbg !324
  %cusan_isInvalidLeft359 = icmp slt i64 %cusan_accessOff358, 8, !dbg !324
  %cusan_isInvalid360 = or i1 %cusan_isInvalid357, %cusan_isInvalidLeft359, !dbg !324
  %cusan_isInvalidFinal361 = or i1 %cusan_isInvalid360, %cusan_isInvalidPtr335, !dbg !324
  %cusan_isInvalidOrEpoch362 = or i1 %cusan_isInvalidFinal361, %cusan_isEpochInvalidOrPtr346, !dbg !324
  br i1 %cusan_isInvalidOrEpoch362, label %cusan_warn363, label %mem.cont364, !dbg !324, !prof !19

mem.cont364:                                      ; preds = %cusan_warn363, %mem.cont333
  %137 = load float, ptr %cusan_rawPtr337, align 4, !dbg !324, !tbaa !62, !cusan_instrumented !14
  %138 = fmul contract float %133, %137, !dbg !325
  %139 = fadd contract float %128, %138, !dbg !326
  %140 = add nuw i32 %117, 2, !dbg !332
  %141 = icmp eq i32 %140, %63, !dbg !317
  br i1 %141, label %.loopexit.loopexit, label %.preheader, !dbg !317, !llvm.loop !333

cusan_warn:                                       ; preds = %12
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !289, !cusan_instrumented !14
  br label %mem.cont, !dbg !289

cusan_warn146:                                    ; preds = %.loopexit7
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !307, !cusan_instrumented !14
  br label %mem.cont147, !dbg !307

cusan_warn177:                                    ; preds = %mem.cont147
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !315, !cusan_instrumented !14
  br label %mem.cont178, !dbg !315

cusan_warn208:                                    ; preds = %102
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !322, !cusan_instrumented !14
  br label %mem.cont209, !dbg !322

cusan_warn239:                                    ; preds = %mem.cont209
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !324, !cusan_instrumented !14
  br label %mem.cont240, !dbg !324

cusan_warn270:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !322, !cusan_instrumented !14
  br label %mem.cont271, !dbg !322

cusan_warn301:                                    ; preds = %mem.cont271
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !324, !cusan_instrumented !14
  br label %mem.cont302, !dbg !324

cusan_warn332:                                    ; preds = %mem.cont302
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !322, !cusan_instrumented !14
  br label %mem.cont333, !dbg !322

cusan_warn363:                                    ; preds = %mem.cont333
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !324, !cusan_instrumented !14
  br label %mem.cont364, !dbg !324
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z22executeBnNormLayerCUDAPfS_S_ii(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !335 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !336
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !336
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !336
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !336
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !336
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !336
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !336
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !336
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !336
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !336
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !336
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !336
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !336
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !336
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !336
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !336
  %8 = add i32 %7, %6, !dbg !336
  %9 = add i32 %cusan_tid_x, %8, !dbg !336
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !336
  %11 = mul i32 %cusan_blk_z, %10, !dbg !336
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !336
  %13 = add i32 %12, %11, !dbg !336
  %14 = add i32 %cusan_blk_x, %13, !dbg !336
  %15 = mul i32 %14, %blockSize, !dbg !336
  %16 = add i32 %9, %15, !dbg !336
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !336
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !336
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !336
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !336
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !336
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !336
  %17 = add i64 %cusan_lowerV, 1, !dbg !336
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !336
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !336
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !336
  %cusan_isInvalid34 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !336
  br i1 %cusan_isInvalid34, label %cusan_warn, label %mem.cont, !dbg !336, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !336
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !336
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !336
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !336
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !338
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !340
  %21 = mul nuw nsw i32 %19, %20, !dbg !343
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !344
  %23 = add nuw nsw i32 %21, %22, !dbg !346
  %24 = mul nsw i32 %4, %18, !dbg !347
  %25 = add nsw i32 %23, %24, !dbg !348
  %26 = sext i32 %25 to i64, !dbg !349
  %27 = getelementptr inbounds float, ptr %0, i64 %26, !dbg !349
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !349
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !349
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !349
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !349
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !349
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !349
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !349
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !349
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !349
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !349
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !349
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !349
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !349
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !349
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !349
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !349
  %cusan_ptrInt = ptrtoint ptr %27 to i64, !dbg !349
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !349
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !349
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !349
  %cusan_isLocalShifted35 = lshr i64 %cusan_ptrInt, 48, !dbg !349
  %cusan_isLocal36 = and i64 %cusan_isLocalShifted35, 1, !dbg !349
  %cusan_dynOff37 = mul i64 %cusan_isLocal36, 8, !dbg !349
  %cusan_dynOff38 = add i64 %cusan_dynOff37, 41, !dbg !349
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !349
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !349
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !349
  %cusan_isLocali1 = trunc i64 %cusan_isLocal36 to i1, !dbg !349
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !349
  %cusan_tagPart39 = lshr i64 %cusan_ptrInt, %cusan_dynOff38, !dbg !349
  %cusan_tag40 = and i64 %cusan_tagPart39, 63, !dbg !349
  %cusan_alignMask = shl i64 8, %cusan_tag40, !dbg !349
  %cusan_alignMask41 = sub i64 %cusan_alignMask, 1, !dbg !349
  %cusan_alignMask42 = xor i64 %cusan_alignMask41, -1, !dbg !349
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask42, !dbg !349
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !349
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !349
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !349
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !349
  %cusan_isInvalid43 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !349
  %cusan_accessOff44 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !349
  %cusan_isInvalidLeft45 = icmp slt i64 %cusan_accessOff44, 8, !dbg !349
  %cusan_isInvalid46 = or i1 %cusan_isInvalid43, %cusan_isInvalidLeft45, !dbg !349
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid46, %cusan_isInvalidPtr, !dbg !349
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !349
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn47, label %mem.cont48, !dbg !349, !prof !19

mem.cont48:                                       ; preds = %cusan_warn47, %mem.cont
  %28 = load float, ptr %cusan_rawPtr, align 4, !dbg !349, !tbaa !62, !cusan_instrumented !14
  %29 = zext nneg i32 %18 to i64, !dbg !350
  %30 = getelementptr inbounds nuw float, ptr %1, i64 %29, !dbg !350
  %cusan_origPtrInt2 = ptrtoint ptr %1 to i64, !dbg !350
  %cusan_gepPtrInt3 = ptrtoint ptr %30 to i64, !dbg !350
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !350
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !350
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !350
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !350
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !350
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !350
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !350
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !350
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !350
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !350
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !350
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !350
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !350
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !350
  %cusan_ptrInt49 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !350
  %cusan_isInvalidPtr50 = icmp uge i64 %cusan_ptrInt49, -9223372036854775808, !dbg !350
  %cusan_rawPtrInt51 = and i64 %cusan_ptrInt49, -1152640029630136321, !dbg !350
  %cusan_rawPtr52 = inttoptr i64 %cusan_rawPtrInt51 to ptr, !dbg !350
  %cusan_isLocalShifted53 = lshr i64 %cusan_ptrInt49, 48, !dbg !350
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !350
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !350
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !350
  %cusan_ptrEpoch57 = lshr i64 %cusan_ptrInt49, 54, !dbg !350
  %cusan_ptrEpochCast58 = trunc i64 %cusan_ptrEpoch57 to i8, !dbg !350
  %cusan_isEpochInvalid59 = icmp ugt i8 %cusan_ptrEpochCast58, %cusan_epochRem, !dbg !350
  %cusan_isLocali160 = trunc i64 %cusan_isLocal54 to i1, !dbg !350
  %cusan_isEpochInvalidOrPtr61 = and i1 %cusan_isEpochInvalid59, %cusan_isLocali160, !dbg !350
  %cusan_tagPart62 = lshr i64 %cusan_ptrInt49, %cusan_dynOff56, !dbg !350
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !350
  %cusan_alignMask64 = shl i64 8, %cusan_tag63, !dbg !350
  %cusan_alignMask65 = sub i64 %cusan_alignMask64, 1, !dbg !350
  %cusan_alignMask66 = xor i64 %cusan_alignMask65, -1, !dbg !350
  %cusan_alignedPtrInt67 = and i64 %cusan_rawPtrInt51, %cusan_alignMask66, !dbg !350
  %cusan_alignedPtr68 = inttoptr i64 %cusan_alignedPtrInt67 to ptr, !dbg !350
  %cusan_exactSize69 = load i64, ptr %cusan_alignedPtr68, align 8, !dbg !350
  %cusan_bound70 = add i64 %cusan_rawPtrInt51, 4, !dbg !350
  %cusan_sizeBound71 = add i64 %cusan_alignedPtrInt67, %cusan_exactSize69, !dbg !350
  %cusan_isInvalid72 = icmp ugt i64 %cusan_bound70, %cusan_sizeBound71, !dbg !350
  %cusan_accessOff73 = sub i64 %cusan_rawPtrInt51, %cusan_alignedPtrInt67, !dbg !350
  %cusan_isInvalidLeft74 = icmp slt i64 %cusan_accessOff73, 8, !dbg !350
  %cusan_isInvalid75 = or i1 %cusan_isInvalid72, %cusan_isInvalidLeft74, !dbg !350
  %cusan_isInvalidFinal76 = or i1 %cusan_isInvalid75, %cusan_isInvalidPtr50, !dbg !350
  %cusan_isInvalidOrEpoch77 = or i1 %cusan_isInvalidFinal76, %cusan_isEpochInvalidOrPtr61, !dbg !350
  br i1 %cusan_isInvalidOrEpoch77, label %cusan_warn78, label %mem.cont79, !dbg !350, !prof !19

mem.cont79:                                       ; preds = %cusan_warn78, %mem.cont48
  %31 = load float, ptr %cusan_rawPtr52, align 4, !dbg !350, !tbaa !62, !cusan_instrumented !14
  %32 = fsub contract float %28, %31, !dbg !351
  %33 = fpext contract float %32 to double, !dbg !352
  %34 = getelementptr inbounds nuw float, ptr %2, i64 %29, !dbg !353
  %cusan_origPtrInt18 = ptrtoint ptr %2 to i64, !dbg !353
  %cusan_gepPtrInt19 = ptrtoint ptr %34 to i64, !dbg !353
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !353
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !353
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !353
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !353
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !353
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !353
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !353
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !353
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !353
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !353
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !353
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !353
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !353
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !353
  %cusan_ptrInt80 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !353
  %cusan_isInvalidPtr81 = icmp uge i64 %cusan_ptrInt80, -9223372036854775808, !dbg !353
  %cusan_rawPtrInt82 = and i64 %cusan_ptrInt80, -1152640029630136321, !dbg !353
  %cusan_rawPtr83 = inttoptr i64 %cusan_rawPtrInt82 to ptr, !dbg !353
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt80, 48, !dbg !353
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !353
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !353
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !353
  %cusan_ptrEpoch88 = lshr i64 %cusan_ptrInt80, 54, !dbg !353
  %cusan_ptrEpochCast89 = trunc i64 %cusan_ptrEpoch88 to i8, !dbg !353
  %cusan_isEpochInvalid90 = icmp ugt i8 %cusan_ptrEpochCast89, %cusan_epochRem, !dbg !353
  %cusan_isLocali191 = trunc i64 %cusan_isLocal85 to i1, !dbg !353
  %cusan_isEpochInvalidOrPtr92 = and i1 %cusan_isEpochInvalid90, %cusan_isLocali191, !dbg !353
  %cusan_tagPart93 = lshr i64 %cusan_ptrInt80, %cusan_dynOff87, !dbg !353
  %cusan_tag94 = and i64 %cusan_tagPart93, 63, !dbg !353
  %cusan_alignMask95 = shl i64 8, %cusan_tag94, !dbg !353
  %cusan_alignMask96 = sub i64 %cusan_alignMask95, 1, !dbg !353
  %cusan_alignMask97 = xor i64 %cusan_alignMask96, -1, !dbg !353
  %cusan_alignedPtrInt98 = and i64 %cusan_rawPtrInt82, %cusan_alignMask97, !dbg !353
  %cusan_alignedPtr99 = inttoptr i64 %cusan_alignedPtrInt98 to ptr, !dbg !353
  %cusan_exactSize100 = load i64, ptr %cusan_alignedPtr99, align 8, !dbg !353
  %cusan_bound101 = add i64 %cusan_rawPtrInt82, 4, !dbg !353
  %cusan_sizeBound102 = add i64 %cusan_alignedPtrInt98, %cusan_exactSize100, !dbg !353
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound101, %cusan_sizeBound102, !dbg !353
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt82, %cusan_alignedPtrInt98, !dbg !353
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !353
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !353
  %cusan_isInvalidFinal107 = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr81, !dbg !353
  %cusan_isInvalidOrEpoch108 = or i1 %cusan_isInvalidFinal107, %cusan_isEpochInvalidOrPtr92, !dbg !353
  br i1 %cusan_isInvalidOrEpoch108, label %cusan_warn109, label %mem.cont110, !dbg !353, !prof !19

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont79
  %35 = load float, ptr %cusan_rawPtr83, align 4, !dbg !353, !tbaa !62, !cusan_instrumented !14
  %36 = fpext contract float %35 to double, !dbg !353
  %37 = fadd contract double %36, 1.000000e-05, !dbg !354
  %38 = tail call noundef double @llvm.sqrt.f64(double %37), !dbg !355
  %39 = fdiv contract double %33, %38, !dbg !359
  %40 = fptrunc contract double %39 to float, !dbg !352
  %cusan_ptrInt111 = ptrtoint ptr %cusan_newGEP to i64, !dbg !360
  %cusan_isInvalidPtr112 = icmp uge i64 %cusan_ptrInt111, -9223372036854775808, !dbg !360
  %cusan_rawPtrInt113 = and i64 %cusan_ptrInt111, -1152640029630136321, !dbg !360
  %cusan_rawPtr114 = inttoptr i64 %cusan_rawPtrInt113 to ptr, !dbg !360
  %cusan_isLocalShifted115 = lshr i64 %cusan_ptrInt111, 48, !dbg !360
  %cusan_isLocal116 = and i64 %cusan_isLocalShifted115, 1, !dbg !360
  %cusan_dynOff117 = mul i64 %cusan_isLocal116, 8, !dbg !360
  %cusan_dynOff118 = add i64 %cusan_dynOff117, 41, !dbg !360
  %cusan_ptrEpoch119 = lshr i64 %cusan_ptrInt111, 54, !dbg !360
  %cusan_ptrEpochCast120 = trunc i64 %cusan_ptrEpoch119 to i8, !dbg !360
  %cusan_isEpochInvalid121 = icmp ugt i8 %cusan_ptrEpochCast120, %cusan_epochRem, !dbg !360
  %cusan_isLocali1122 = trunc i64 %cusan_isLocal116 to i1, !dbg !360
  %cusan_isEpochInvalidOrPtr123 = and i1 %cusan_isEpochInvalid121, %cusan_isLocali1122, !dbg !360
  %cusan_tagPart124 = lshr i64 %cusan_ptrInt111, %cusan_dynOff118, !dbg !360
  %cusan_tag125 = and i64 %cusan_tagPart124, 63, !dbg !360
  %cusan_alignMask126 = shl i64 8, %cusan_tag125, !dbg !360
  %cusan_alignMask127 = sub i64 %cusan_alignMask126, 1, !dbg !360
  %cusan_alignMask128 = xor i64 %cusan_alignMask127, -1, !dbg !360
  %cusan_alignedPtrInt129 = and i64 %cusan_rawPtrInt113, %cusan_alignMask128, !dbg !360
  %cusan_alignedPtr130 = inttoptr i64 %cusan_alignedPtrInt129 to ptr, !dbg !360
  %cusan_exactSize131 = load i64, ptr %cusan_alignedPtr130, align 8, !dbg !360
  %cusan_bound132 = add i64 %cusan_rawPtrInt113, 4, !dbg !360
  %cusan_sizeBound133 = add i64 %cusan_alignedPtrInt129, %cusan_exactSize131, !dbg !360
  %cusan_isInvalid134 = icmp ugt i64 %cusan_bound132, %cusan_sizeBound133, !dbg !360
  %cusan_accessOff135 = sub i64 %cusan_rawPtrInt113, %cusan_alignedPtrInt129, !dbg !360
  %cusan_isInvalidLeft136 = icmp slt i64 %cusan_accessOff135, 8, !dbg !360
  %cusan_isInvalid137 = or i1 %cusan_isInvalid134, %cusan_isInvalidLeft136, !dbg !360
  %cusan_isInvalidFinal138 = or i1 %cusan_isInvalid137, %cusan_isInvalidPtr112, !dbg !360
  %cusan_isInvalidOrEpoch139 = or i1 %cusan_isInvalidFinal138, %cusan_isEpochInvalidOrPtr123, !dbg !360
  br i1 %cusan_isInvalidOrEpoch139, label %cusan_warn140, label %mem.cont141, !dbg !360, !prof !19

mem.cont141:                                      ; preds = %cusan_warn140, %mem.cont110
  store float %40, ptr %cusan_rawPtr114, align 4, !dbg !360, !tbaa !62, !cusan_instrumented !14
  ret void, !dbg !361

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !336, !cusan_instrumented !14
  br label %mem.cont, !dbg !336

cusan_warn47:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !349, !cusan_instrumented !14
  br label %mem.cont48, !dbg !349

cusan_warn78:                                     ; preds = %mem.cont48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !350, !cusan_instrumented !14
  br label %mem.cont79, !dbg !350

cusan_warn109:                                    ; preds = %mem.cont79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !353, !cusan_instrumented !14
  br label %mem.cont110, !dbg !353

cusan_warn140:                                    ; preds = %mem.cont110
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !360, !cusan_instrumented !14
  br label %mem.cont141, !dbg !360
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z28executeBnNormLayerCUDA_splitPfS_S_iii(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #2 !dbg !362 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !363
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !363
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !363
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !363
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !363
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !363
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !363
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !363
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !363
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !363
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !363
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !363
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !363
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !363
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !363
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !363
  %9 = add i32 %8, %7, !dbg !363
  %10 = add i32 %cusan_tid_x, %9, !dbg !363
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !363
  %12 = mul i32 %cusan_blk_z, %11, !dbg !363
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !363
  %14 = add i32 %13, %12, !dbg !363
  %15 = add i32 %cusan_blk_x, %14, !dbg !363
  %16 = mul i32 %15, %blockSize, !dbg !363
  %17 = add i32 %10, %16, !dbg !363
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !363
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !363
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !363
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !363
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !363
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !363
  %18 = add i64 %cusan_lowerV, 1, !dbg !363
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !363
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !363
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !363
  %cusan_isInvalid38 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !363
  br i1 %cusan_isInvalid38, label %cusan_warn, label %mem.cont, !dbg !363, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !363
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !363
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !363
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !363
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !365
  %21 = mul i32 %5, %20, !dbg !367
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !368
  %23 = mul i32 %5, %22, !dbg !370
  %24 = icmp slt i32 %21, %4, !dbg !371
  %25 = icmp slt i32 %23, %4
  %26 = and i1 %24, %25, !dbg !372
  br i1 %26, label %27, label %.loopexit, !dbg !372

27:                                               ; preds = %mem.cont
  %28 = add nsw i32 %21, %5
  %29 = icmp sgt i32 %5, 0, !dbg !373
  br i1 %29, label %30, label %.loopexit, !dbg !374

30:                                               ; preds = %27
  %31 = add nsw i32 %23, %5
  %32 = mul nsw i32 %4, %19
  %33 = zext nneg i32 %19 to i64
  %34 = getelementptr inbounds nuw float, ptr %1, i64 %33
  %cusan_origPtrInt = ptrtoint ptr %1 to i64
  %cusan_gepPtrInt = ptrtoint ptr %34 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff5 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff5
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %35 = getelementptr inbounds nuw float, ptr %2, i64 %33
  %cusan_origPtrInt6 = ptrtoint ptr %2 to i64, !dbg !374
  %cusan_gepPtrInt7 = ptrtoint ptr %35 to i64, !dbg !374
  %cusan_isLocalShifted8 = lshr i64 %cusan_origPtrInt6, 48, !dbg !374
  %cusan_isLocal9 = and i64 %cusan_isLocalShifted8, 1, !dbg !374
  %cusan_dynOff10 = mul i64 %cusan_isLocal9, 8, !dbg !374
  %cusan_dynOff11 = add i64 %cusan_dynOff10, 41, !dbg !374
  %cusan_tagPart12 = lshr i64 %cusan_origPtrInt6, %cusan_dynOff11, !dbg !374
  %cusan_tag13 = and i64 %cusan_tagPart12, 63, !dbg !374
  %cusan_shiftBaseSize14 = add i64 %cusan_tag13, 3, !dbg !374
  %cusan_leastBits15 = xor i64 %cusan_origPtrInt6, %cusan_gepPtrInt7, !dbg !374
  %cusan_isInvalid16 = lshr i64 %cusan_leastBits15, %cusan_shiftBaseSize14, !dbg !374
  %cusan_isInvalidCmp17 = icmp ugt i64 %cusan_isInvalid16, 0, !dbg !374
  %cusan_isInvalidZExt18 = zext i1 %cusan_isInvalidCmp17 to i64, !dbg !374
  %cusan_isInvalidShifted19 = shl i64 %cusan_isInvalidZExt18, 63, !dbg !374
  %cusan_newGEPInt20 = or i64 %cusan_gepPtrInt7, %cusan_isInvalidShifted19, !dbg !374
  %cusan_newGEP21 = inttoptr i64 %cusan_newGEPInt20 to ptr, !dbg !374
  br label %36, !dbg !374

36:                                               ; preds = %40, %30
  %37 = phi i32 [ %21, %30 ], [ %41, %40 ]
  %38 = add i32 %37, %32
  %39 = mul i32 %38, %4
  br label %43, !dbg !375

40:                                               ; preds = %mem.cont145
  %41 = add nsw i32 %37, 1, !dbg !376
  %42 = icmp slt i32 %41, %28, !dbg !373
  br i1 %42, label %36, label %.loopexit.loopexit, !dbg !374, !llvm.loop !377

43:                                               ; preds = %mem.cont145, %36
  %44 = phi i32 [ %23, %36 ], [ %58, %mem.cont145 ]
  %45 = add nsw i32 %44, %39, !dbg !379
  %46 = sext i32 %45 to i64, !dbg !380
  %47 = getelementptr inbounds float, ptr %0, i64 %46, !dbg !380
  %cusan_origPtrInt22 = ptrtoint ptr %0 to i64, !dbg !380
  %cusan_gepPtrInt23 = ptrtoint ptr %47 to i64, !dbg !380
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !380
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !380
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !380
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !380
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !380
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !380
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !380
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !380
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !380
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !380
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !380
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !380
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !380
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !380
  %cusan_ptrInt = ptrtoint ptr %47 to i64, !dbg !380
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !380
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !380
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !380
  %cusan_isLocalShifted39 = lshr i64 %cusan_ptrInt, 48, !dbg !380
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !380
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !380
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !380
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !380
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !380
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !380
  %cusan_isLocali1 = trunc i64 %cusan_isLocal40 to i1, !dbg !380
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !380
  %cusan_tagPart43 = lshr i64 %cusan_ptrInt, %cusan_dynOff42, !dbg !380
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !380
  %cusan_alignMask = shl i64 8, %cusan_tag44, !dbg !380
  %cusan_alignMask45 = sub i64 %cusan_alignMask, 1, !dbg !380
  %cusan_alignMask46 = xor i64 %cusan_alignMask45, -1, !dbg !380
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask46, !dbg !380
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !380
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !380
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !380
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !380
  %cusan_isInvalid47 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !380
  %cusan_accessOff48 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !380
  %cusan_isInvalidLeft49 = icmp slt i64 %cusan_accessOff48, 8, !dbg !380
  %cusan_isInvalid50 = or i1 %cusan_isInvalid47, %cusan_isInvalidLeft49, !dbg !380
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid50, %cusan_isInvalidPtr, !dbg !380
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !380
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn51, label %mem.cont52, !dbg !380, !prof !19

mem.cont52:                                       ; preds = %cusan_warn51, %43
  %48 = load float, ptr %cusan_rawPtr, align 4, !dbg !380, !tbaa !62, !cusan_instrumented !14
  %cusan_ptrInt53 = ptrtoint ptr %cusan_newGEP to i64, !dbg !381
  %cusan_isInvalidPtr54 = icmp uge i64 %cusan_ptrInt53, -9223372036854775808, !dbg !381
  %cusan_rawPtrInt55 = and i64 %cusan_ptrInt53, -1152640029630136321, !dbg !381
  %cusan_rawPtr56 = inttoptr i64 %cusan_rawPtrInt55 to ptr, !dbg !381
  %cusan_isLocalShifted57 = lshr i64 %cusan_ptrInt53, 48, !dbg !381
  %cusan_isLocal58 = and i64 %cusan_isLocalShifted57, 1, !dbg !381
  %cusan_dynOff59 = mul i64 %cusan_isLocal58, 8, !dbg !381
  %cusan_dynOff60 = add i64 %cusan_dynOff59, 41, !dbg !381
  %cusan_ptrEpoch61 = lshr i64 %cusan_ptrInt53, 54, !dbg !381
  %cusan_ptrEpochCast62 = trunc i64 %cusan_ptrEpoch61 to i8, !dbg !381
  %cusan_isEpochInvalid63 = icmp ugt i8 %cusan_ptrEpochCast62, %cusan_epochRem, !dbg !381
  %cusan_isLocali164 = trunc i64 %cusan_isLocal58 to i1, !dbg !381
  %cusan_isEpochInvalidOrPtr65 = and i1 %cusan_isEpochInvalid63, %cusan_isLocali164, !dbg !381
  %cusan_tagPart66 = lshr i64 %cusan_ptrInt53, %cusan_dynOff60, !dbg !381
  %cusan_tag67 = and i64 %cusan_tagPart66, 63, !dbg !381
  %cusan_alignMask68 = shl i64 8, %cusan_tag67, !dbg !381
  %cusan_alignMask69 = sub i64 %cusan_alignMask68, 1, !dbg !381
  %cusan_alignMask70 = xor i64 %cusan_alignMask69, -1, !dbg !381
  %cusan_alignedPtrInt71 = and i64 %cusan_rawPtrInt55, %cusan_alignMask70, !dbg !381
  %cusan_alignedPtr72 = inttoptr i64 %cusan_alignedPtrInt71 to ptr, !dbg !381
  %cusan_exactSize73 = load i64, ptr %cusan_alignedPtr72, align 8, !dbg !381
  %cusan_bound74 = add i64 %cusan_rawPtrInt55, 4, !dbg !381
  %cusan_sizeBound75 = add i64 %cusan_alignedPtrInt71, %cusan_exactSize73, !dbg !381
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound74, %cusan_sizeBound75, !dbg !381
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt55, %cusan_alignedPtrInt71, !dbg !381
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !381
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !381
  %cusan_isInvalidFinal80 = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr54, !dbg !381
  %cusan_isInvalidOrEpoch81 = or i1 %cusan_isInvalidFinal80, %cusan_isEpochInvalidOrPtr65, !dbg !381
  br i1 %cusan_isInvalidOrEpoch81, label %cusan_warn82, label %mem.cont83, !dbg !381, !prof !19

mem.cont83:                                       ; preds = %cusan_warn82, %mem.cont52
  %49 = load float, ptr %cusan_rawPtr56, align 4, !dbg !381, !tbaa !62, !cusan_instrumented !14
  %50 = fsub contract float %48, %49, !dbg !382
  %51 = fpext contract float %50 to double, !dbg !383
  %cusan_ptrInt84 = ptrtoint ptr %cusan_newGEP21 to i64, !dbg !384
  %cusan_isInvalidPtr85 = icmp uge i64 %cusan_ptrInt84, -9223372036854775808, !dbg !384
  %cusan_rawPtrInt86 = and i64 %cusan_ptrInt84, -1152640029630136321, !dbg !384
  %cusan_rawPtr87 = inttoptr i64 %cusan_rawPtrInt86 to ptr, !dbg !384
  %cusan_isLocalShifted88 = lshr i64 %cusan_ptrInt84, 48, !dbg !384
  %cusan_isLocal89 = and i64 %cusan_isLocalShifted88, 1, !dbg !384
  %cusan_dynOff90 = mul i64 %cusan_isLocal89, 8, !dbg !384
  %cusan_dynOff91 = add i64 %cusan_dynOff90, 41, !dbg !384
  %cusan_ptrEpoch92 = lshr i64 %cusan_ptrInt84, 54, !dbg !384
  %cusan_ptrEpochCast93 = trunc i64 %cusan_ptrEpoch92 to i8, !dbg !384
  %cusan_isEpochInvalid94 = icmp ugt i8 %cusan_ptrEpochCast93, %cusan_epochRem, !dbg !384
  %cusan_isLocali195 = trunc i64 %cusan_isLocal89 to i1, !dbg !384
  %cusan_isEpochInvalidOrPtr96 = and i1 %cusan_isEpochInvalid94, %cusan_isLocali195, !dbg !384
  %cusan_tagPart97 = lshr i64 %cusan_ptrInt84, %cusan_dynOff91, !dbg !384
  %cusan_tag98 = and i64 %cusan_tagPart97, 63, !dbg !384
  %cusan_alignMask99 = shl i64 8, %cusan_tag98, !dbg !384
  %cusan_alignMask100 = sub i64 %cusan_alignMask99, 1, !dbg !384
  %cusan_alignMask101 = xor i64 %cusan_alignMask100, -1, !dbg !384
  %cusan_alignedPtrInt102 = and i64 %cusan_rawPtrInt86, %cusan_alignMask101, !dbg !384
  %cusan_alignedPtr103 = inttoptr i64 %cusan_alignedPtrInt102 to ptr, !dbg !384
  %cusan_exactSize104 = load i64, ptr %cusan_alignedPtr103, align 8, !dbg !384
  %cusan_bound105 = add i64 %cusan_rawPtrInt86, 4, !dbg !384
  %cusan_sizeBound106 = add i64 %cusan_alignedPtrInt102, %cusan_exactSize104, !dbg !384
  %cusan_isInvalid107 = icmp ugt i64 %cusan_bound105, %cusan_sizeBound106, !dbg !384
  %cusan_accessOff108 = sub i64 %cusan_rawPtrInt86, %cusan_alignedPtrInt102, !dbg !384
  %cusan_isInvalidLeft109 = icmp slt i64 %cusan_accessOff108, 8, !dbg !384
  %cusan_isInvalid110 = or i1 %cusan_isInvalid107, %cusan_isInvalidLeft109, !dbg !384
  %cusan_isInvalidFinal111 = or i1 %cusan_isInvalid110, %cusan_isInvalidPtr85, !dbg !384
  %cusan_isInvalidOrEpoch112 = or i1 %cusan_isInvalidFinal111, %cusan_isEpochInvalidOrPtr96, !dbg !384
  br i1 %cusan_isInvalidOrEpoch112, label %cusan_warn113, label %mem.cont114, !dbg !384, !prof !19

mem.cont114:                                      ; preds = %cusan_warn113, %mem.cont83
  %52 = load float, ptr %cusan_rawPtr87, align 4, !dbg !384, !tbaa !62, !cusan_instrumented !14
  %53 = fpext contract float %52 to double, !dbg !384
  %54 = fadd contract double %53, 1.000000e-05, !dbg !385
  %55 = tail call noundef double @llvm.sqrt.f64(double %54), !dbg !386
  %56 = fdiv contract double %51, %55, !dbg !388
  %57 = fptrunc contract double %56 to float, !dbg !383
  %cusan_ptrInt115 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !389
  %cusan_isInvalidPtr116 = icmp uge i64 %cusan_ptrInt115, -9223372036854775808, !dbg !389
  %cusan_rawPtrInt117 = and i64 %cusan_ptrInt115, -1152640029630136321, !dbg !389
  %cusan_rawPtr118 = inttoptr i64 %cusan_rawPtrInt117 to ptr, !dbg !389
  %cusan_isLocalShifted119 = lshr i64 %cusan_ptrInt115, 48, !dbg !389
  %cusan_isLocal120 = and i64 %cusan_isLocalShifted119, 1, !dbg !389
  %cusan_dynOff121 = mul i64 %cusan_isLocal120, 8, !dbg !389
  %cusan_dynOff122 = add i64 %cusan_dynOff121, 41, !dbg !389
  %cusan_ptrEpoch123 = lshr i64 %cusan_ptrInt115, 54, !dbg !389
  %cusan_ptrEpochCast124 = trunc i64 %cusan_ptrEpoch123 to i8, !dbg !389
  %cusan_isEpochInvalid125 = icmp ugt i8 %cusan_ptrEpochCast124, %cusan_epochRem, !dbg !389
  %cusan_isLocali1126 = trunc i64 %cusan_isLocal120 to i1, !dbg !389
  %cusan_isEpochInvalidOrPtr127 = and i1 %cusan_isEpochInvalid125, %cusan_isLocali1126, !dbg !389
  %cusan_tagPart128 = lshr i64 %cusan_ptrInt115, %cusan_dynOff122, !dbg !389
  %cusan_tag129 = and i64 %cusan_tagPart128, 63, !dbg !389
  %cusan_alignMask130 = shl i64 8, %cusan_tag129, !dbg !389
  %cusan_alignMask131 = sub i64 %cusan_alignMask130, 1, !dbg !389
  %cusan_alignMask132 = xor i64 %cusan_alignMask131, -1, !dbg !389
  %cusan_alignedPtrInt133 = and i64 %cusan_rawPtrInt117, %cusan_alignMask132, !dbg !389
  %cusan_alignedPtr134 = inttoptr i64 %cusan_alignedPtrInt133 to ptr, !dbg !389
  %cusan_exactSize135 = load i64, ptr %cusan_alignedPtr134, align 8, !dbg !389
  %cusan_bound136 = add i64 %cusan_rawPtrInt117, 4, !dbg !389
  %cusan_sizeBound137 = add i64 %cusan_alignedPtrInt133, %cusan_exactSize135, !dbg !389
  %cusan_isInvalid138 = icmp ugt i64 %cusan_bound136, %cusan_sizeBound137, !dbg !389
  %cusan_accessOff139 = sub i64 %cusan_rawPtrInt117, %cusan_alignedPtrInt133, !dbg !389
  %cusan_isInvalidLeft140 = icmp slt i64 %cusan_accessOff139, 8, !dbg !389
  %cusan_isInvalid141 = or i1 %cusan_isInvalid138, %cusan_isInvalidLeft140, !dbg !389
  %cusan_isInvalidFinal142 = or i1 %cusan_isInvalid141, %cusan_isInvalidPtr116, !dbg !389
  %cusan_isInvalidOrEpoch143 = or i1 %cusan_isInvalidFinal142, %cusan_isEpochInvalidOrPtr127, !dbg !389
  br i1 %cusan_isInvalidOrEpoch143, label %cusan_warn144, label %mem.cont145, !dbg !389, !prof !19

mem.cont145:                                      ; preds = %cusan_warn144, %mem.cont114
  store float %57, ptr %cusan_rawPtr118, align 4, !dbg !389, !tbaa !62, !cusan_instrumented !14
  %58 = add nsw i32 %44, 1, !dbg !390
  %59 = icmp slt i32 %58, %31, !dbg !391
  br i1 %59, label %43, label %40, !dbg !375, !llvm.loop !392

.loopexit.loopexit:                               ; preds = %40
  br label %.loopexit, !dbg !394

.loopexit:                                        ; preds = %.loopexit.loopexit, %27, %mem.cont
  ret void, !dbg !394

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !363, !cusan_instrumented !14
  br label %mem.cont, !dbg !363

cusan_warn51:                                     ; preds = %43
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !380, !cusan_instrumented !14
  br label %mem.cont52, !dbg !380

cusan_warn82:                                     ; preds = %mem.cont52
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !381, !cusan_instrumented !14
  br label %mem.cont83, !dbg !381

cusan_warn113:                                    ; preds = %mem.cont83
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !384, !cusan_instrumented !14
  br label %mem.cont114, !dbg !384

cusan_warn144:                                    ; preds = %mem.cont114
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !389, !cusan_instrumented !14
  br label %mem.cont145, !dbg !389
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21executeScaleLayerCUDAPfS_S_ii(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !395 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !396
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !396
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !396
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !396
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !396
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !396
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !396
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !396
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !396
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !396
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !396
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !396
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !396
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !396
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !396
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !396
  %8 = add i32 %7, %6, !dbg !396
  %9 = add i32 %cusan_tid_x, %8, !dbg !396
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !396
  %11 = mul i32 %cusan_blk_z, %10, !dbg !396
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !396
  %13 = add i32 %12, %11, !dbg !396
  %14 = add i32 %cusan_blk_x, %13, !dbg !396
  %15 = mul i32 %14, %blockSize, !dbg !396
  %16 = add i32 %9, %15, !dbg !396
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !396
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !396
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !396
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !396
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !396
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !396
  %17 = add i64 %cusan_lowerV, 1, !dbg !396
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !396
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !396
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !396
  %cusan_isInvalid34 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !396
  br i1 %cusan_isInvalid34, label %cusan_warn, label %mem.cont, !dbg !396, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !396
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !396
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !396
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !396
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !398
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !400
  %21 = mul nuw nsw i32 %19, %20, !dbg !402
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !403
  %23 = add nuw nsw i32 %21, %22, !dbg !405
  %24 = mul nsw i32 %4, %18, !dbg !406
  %25 = add nsw i32 %23, %24, !dbg !407
  %26 = sext i32 %25 to i64, !dbg !408
  %27 = getelementptr inbounds float, ptr %0, i64 %26, !dbg !408
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !408
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !408
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !408
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !408
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !408
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !408
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !408
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !408
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !408
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !408
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !408
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !408
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !408
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !408
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !408
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !408
  %cusan_ptrInt = ptrtoint ptr %27 to i64, !dbg !408
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !408
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !408
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !408
  %cusan_isLocalShifted35 = lshr i64 %cusan_ptrInt, 48, !dbg !408
  %cusan_isLocal36 = and i64 %cusan_isLocalShifted35, 1, !dbg !408
  %cusan_dynOff37 = mul i64 %cusan_isLocal36, 8, !dbg !408
  %cusan_dynOff38 = add i64 %cusan_dynOff37, 41, !dbg !408
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !408
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !408
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !408
  %cusan_isLocali1 = trunc i64 %cusan_isLocal36 to i1, !dbg !408
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !408
  %cusan_tagPart39 = lshr i64 %cusan_ptrInt, %cusan_dynOff38, !dbg !408
  %cusan_tag40 = and i64 %cusan_tagPart39, 63, !dbg !408
  %cusan_alignMask = shl i64 8, %cusan_tag40, !dbg !408
  %cusan_alignMask41 = sub i64 %cusan_alignMask, 1, !dbg !408
  %cusan_alignMask42 = xor i64 %cusan_alignMask41, -1, !dbg !408
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask42, !dbg !408
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !408
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !408
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !408
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !408
  %cusan_isInvalid43 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !408
  %cusan_accessOff44 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !408
  %cusan_isInvalidLeft45 = icmp slt i64 %cusan_accessOff44, 8, !dbg !408
  %cusan_isInvalid46 = or i1 %cusan_isInvalid43, %cusan_isInvalidLeft45, !dbg !408
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid46, %cusan_isInvalidPtr, !dbg !408
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !408
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn47, label %mem.cont48, !dbg !408, !prof !19

mem.cont48:                                       ; preds = %cusan_warn47, %mem.cont
  %28 = load float, ptr %cusan_rawPtr, align 4, !dbg !408, !tbaa !62, !cusan_instrumented !14
  %29 = zext nneg i32 %18 to i64, !dbg !409
  %30 = getelementptr inbounds nuw float, ptr %1, i64 %29, !dbg !409
  %cusan_origPtrInt2 = ptrtoint ptr %1 to i64, !dbg !409
  %cusan_gepPtrInt3 = ptrtoint ptr %30 to i64, !dbg !409
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !409
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !409
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !409
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !409
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !409
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !409
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !409
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !409
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !409
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !409
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !409
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !409
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !409
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !409
  %cusan_ptrInt49 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !409
  %cusan_isInvalidPtr50 = icmp uge i64 %cusan_ptrInt49, -9223372036854775808, !dbg !409
  %cusan_rawPtrInt51 = and i64 %cusan_ptrInt49, -1152640029630136321, !dbg !409
  %cusan_rawPtr52 = inttoptr i64 %cusan_rawPtrInt51 to ptr, !dbg !409
  %cusan_isLocalShifted53 = lshr i64 %cusan_ptrInt49, 48, !dbg !409
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !409
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !409
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !409
  %cusan_ptrEpoch57 = lshr i64 %cusan_ptrInt49, 54, !dbg !409
  %cusan_ptrEpochCast58 = trunc i64 %cusan_ptrEpoch57 to i8, !dbg !409
  %cusan_isEpochInvalid59 = icmp ugt i8 %cusan_ptrEpochCast58, %cusan_epochRem, !dbg !409
  %cusan_isLocali160 = trunc i64 %cusan_isLocal54 to i1, !dbg !409
  %cusan_isEpochInvalidOrPtr61 = and i1 %cusan_isEpochInvalid59, %cusan_isLocali160, !dbg !409
  %cusan_tagPart62 = lshr i64 %cusan_ptrInt49, %cusan_dynOff56, !dbg !409
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !409
  %cusan_alignMask64 = shl i64 8, %cusan_tag63, !dbg !409
  %cusan_alignMask65 = sub i64 %cusan_alignMask64, 1, !dbg !409
  %cusan_alignMask66 = xor i64 %cusan_alignMask65, -1, !dbg !409
  %cusan_alignedPtrInt67 = and i64 %cusan_rawPtrInt51, %cusan_alignMask66, !dbg !409
  %cusan_alignedPtr68 = inttoptr i64 %cusan_alignedPtrInt67 to ptr, !dbg !409
  %cusan_exactSize69 = load i64, ptr %cusan_alignedPtr68, align 8, !dbg !409
  %cusan_bound70 = add i64 %cusan_rawPtrInt51, 4, !dbg !409
  %cusan_sizeBound71 = add i64 %cusan_alignedPtrInt67, %cusan_exactSize69, !dbg !409
  %cusan_isInvalid72 = icmp ugt i64 %cusan_bound70, %cusan_sizeBound71, !dbg !409
  %cusan_accessOff73 = sub i64 %cusan_rawPtrInt51, %cusan_alignedPtrInt67, !dbg !409
  %cusan_isInvalidLeft74 = icmp slt i64 %cusan_accessOff73, 8, !dbg !409
  %cusan_isInvalid75 = or i1 %cusan_isInvalid72, %cusan_isInvalidLeft74, !dbg !409
  %cusan_isInvalidFinal76 = or i1 %cusan_isInvalid75, %cusan_isInvalidPtr50, !dbg !409
  %cusan_isInvalidOrEpoch77 = or i1 %cusan_isInvalidFinal76, %cusan_isEpochInvalidOrPtr61, !dbg !409
  br i1 %cusan_isInvalidOrEpoch77, label %cusan_warn78, label %mem.cont79, !dbg !409, !prof !19

mem.cont79:                                       ; preds = %cusan_warn78, %mem.cont48
  %31 = load float, ptr %cusan_rawPtr52, align 4, !dbg !409, !tbaa !62, !cusan_instrumented !14
  %32 = fmul contract float %28, %31, !dbg !410
  %33 = getelementptr inbounds nuw float, ptr %2, i64 %29, !dbg !411
  %cusan_origPtrInt18 = ptrtoint ptr %2 to i64, !dbg !411
  %cusan_gepPtrInt19 = ptrtoint ptr %33 to i64, !dbg !411
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !411
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !411
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !411
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !411
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !411
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !411
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !411
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !411
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !411
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !411
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !411
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !411
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !411
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !411
  %cusan_ptrInt80 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !411
  %cusan_isInvalidPtr81 = icmp uge i64 %cusan_ptrInt80, -9223372036854775808, !dbg !411
  %cusan_rawPtrInt82 = and i64 %cusan_ptrInt80, -1152640029630136321, !dbg !411
  %cusan_rawPtr83 = inttoptr i64 %cusan_rawPtrInt82 to ptr, !dbg !411
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt80, 48, !dbg !411
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !411
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !411
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !411
  %cusan_ptrEpoch88 = lshr i64 %cusan_ptrInt80, 54, !dbg !411
  %cusan_ptrEpochCast89 = trunc i64 %cusan_ptrEpoch88 to i8, !dbg !411
  %cusan_isEpochInvalid90 = icmp ugt i8 %cusan_ptrEpochCast89, %cusan_epochRem, !dbg !411
  %cusan_isLocali191 = trunc i64 %cusan_isLocal85 to i1, !dbg !411
  %cusan_isEpochInvalidOrPtr92 = and i1 %cusan_isEpochInvalid90, %cusan_isLocali191, !dbg !411
  %cusan_tagPart93 = lshr i64 %cusan_ptrInt80, %cusan_dynOff87, !dbg !411
  %cusan_tag94 = and i64 %cusan_tagPart93, 63, !dbg !411
  %cusan_alignMask95 = shl i64 8, %cusan_tag94, !dbg !411
  %cusan_alignMask96 = sub i64 %cusan_alignMask95, 1, !dbg !411
  %cusan_alignMask97 = xor i64 %cusan_alignMask96, -1, !dbg !411
  %cusan_alignedPtrInt98 = and i64 %cusan_rawPtrInt82, %cusan_alignMask97, !dbg !411
  %cusan_alignedPtr99 = inttoptr i64 %cusan_alignedPtrInt98 to ptr, !dbg !411
  %cusan_exactSize100 = load i64, ptr %cusan_alignedPtr99, align 8, !dbg !411
  %cusan_bound101 = add i64 %cusan_rawPtrInt82, 4, !dbg !411
  %cusan_sizeBound102 = add i64 %cusan_alignedPtrInt98, %cusan_exactSize100, !dbg !411
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound101, %cusan_sizeBound102, !dbg !411
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt82, %cusan_alignedPtrInt98, !dbg !411
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !411
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !411
  %cusan_isInvalidFinal107 = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr81, !dbg !411
  %cusan_isInvalidOrEpoch108 = or i1 %cusan_isInvalidFinal107, %cusan_isEpochInvalidOrPtr92, !dbg !411
  br i1 %cusan_isInvalidOrEpoch108, label %cusan_warn109, label %mem.cont110, !dbg !411, !prof !19

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont79
  %34 = load float, ptr %cusan_rawPtr83, align 4, !dbg !411, !tbaa !62, !cusan_instrumented !14
  %35 = fadd contract float %32, %34, !dbg !412
  %cusan_ptrInt111 = ptrtoint ptr %cusan_newGEP to i64, !dbg !413
  %cusan_isInvalidPtr112 = icmp uge i64 %cusan_ptrInt111, -9223372036854775808, !dbg !413
  %cusan_rawPtrInt113 = and i64 %cusan_ptrInt111, -1152640029630136321, !dbg !413
  %cusan_rawPtr114 = inttoptr i64 %cusan_rawPtrInt113 to ptr, !dbg !413
  %cusan_isLocalShifted115 = lshr i64 %cusan_ptrInt111, 48, !dbg !413
  %cusan_isLocal116 = and i64 %cusan_isLocalShifted115, 1, !dbg !413
  %cusan_dynOff117 = mul i64 %cusan_isLocal116, 8, !dbg !413
  %cusan_dynOff118 = add i64 %cusan_dynOff117, 41, !dbg !413
  %cusan_ptrEpoch119 = lshr i64 %cusan_ptrInt111, 54, !dbg !413
  %cusan_ptrEpochCast120 = trunc i64 %cusan_ptrEpoch119 to i8, !dbg !413
  %cusan_isEpochInvalid121 = icmp ugt i8 %cusan_ptrEpochCast120, %cusan_epochRem, !dbg !413
  %cusan_isLocali1122 = trunc i64 %cusan_isLocal116 to i1, !dbg !413
  %cusan_isEpochInvalidOrPtr123 = and i1 %cusan_isEpochInvalid121, %cusan_isLocali1122, !dbg !413
  %cusan_tagPart124 = lshr i64 %cusan_ptrInt111, %cusan_dynOff118, !dbg !413
  %cusan_tag125 = and i64 %cusan_tagPart124, 63, !dbg !413
  %cusan_alignMask126 = shl i64 8, %cusan_tag125, !dbg !413
  %cusan_alignMask127 = sub i64 %cusan_alignMask126, 1, !dbg !413
  %cusan_alignMask128 = xor i64 %cusan_alignMask127, -1, !dbg !413
  %cusan_alignedPtrInt129 = and i64 %cusan_rawPtrInt113, %cusan_alignMask128, !dbg !413
  %cusan_alignedPtr130 = inttoptr i64 %cusan_alignedPtrInt129 to ptr, !dbg !413
  %cusan_exactSize131 = load i64, ptr %cusan_alignedPtr130, align 8, !dbg !413
  %cusan_bound132 = add i64 %cusan_rawPtrInt113, 4, !dbg !413
  %cusan_sizeBound133 = add i64 %cusan_alignedPtrInt129, %cusan_exactSize131, !dbg !413
  %cusan_isInvalid134 = icmp ugt i64 %cusan_bound132, %cusan_sizeBound133, !dbg !413
  %cusan_accessOff135 = sub i64 %cusan_rawPtrInt113, %cusan_alignedPtrInt129, !dbg !413
  %cusan_isInvalidLeft136 = icmp slt i64 %cusan_accessOff135, 8, !dbg !413
  %cusan_isInvalid137 = or i1 %cusan_isInvalid134, %cusan_isInvalidLeft136, !dbg !413
  %cusan_isInvalidFinal138 = or i1 %cusan_isInvalid137, %cusan_isInvalidPtr112, !dbg !413
  %cusan_isInvalidOrEpoch139 = or i1 %cusan_isInvalidFinal138, %cusan_isEpochInvalidOrPtr123, !dbg !413
  br i1 %cusan_isInvalidOrEpoch139, label %cusan_warn140, label %mem.cont141, !dbg !413, !prof !19

mem.cont141:                                      ; preds = %cusan_warn140, %mem.cont110
  store float %35, ptr %cusan_rawPtr114, align 4, !dbg !413, !tbaa !62, !cusan_instrumented !14
  ret void, !dbg !414

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !396, !cusan_instrumented !14
  br label %mem.cont, !dbg !396

cusan_warn47:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !408, !cusan_instrumented !14
  br label %mem.cont48, !dbg !408

cusan_warn78:                                     ; preds = %mem.cont48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !409, !cusan_instrumented !14
  br label %mem.cont79, !dbg !409

cusan_warn109:                                    ; preds = %mem.cont79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !411, !cusan_instrumented !14
  br label %mem.cont110, !dbg !411

cusan_warn140:                                    ; preds = %mem.cont110
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !413, !cusan_instrumented !14
  br label %mem.cont141, !dbg !413
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z27executeScaleLayerCUDA_splitPfS_S_iii(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !415 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !416
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !416
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !416
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !416
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !416
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !416
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !416
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !416
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !416
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !416
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !416
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !416
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !416
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !416
  %7 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !416
  %8 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !416
  %9 = add i32 %8, %7, !dbg !416
  %10 = add i32 %cusan_tid_x, %9, !dbg !416
  %11 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !416
  %12 = mul i32 %cusan_blk_z, %11, !dbg !416
  %13 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !416
  %14 = add i32 %13, %12, !dbg !416
  %15 = add i32 %cusan_blk_x, %14, !dbg !416
  %16 = mul i32 %15, %blockSize, !dbg !416
  %17 = add i32 %10, %16, !dbg !416
  %cusan_epochIdx = urem i32 %17, 524288, !dbg !416
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !416
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !416
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !416
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !416
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !416
  %18 = add i64 %cusan_lowerV, 1, !dbg !416
  %cusan_isInvalidRight = icmp ugt i64 %18, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !416
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !416
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !416
  %cusan_isInvalid38 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !416
  br i1 %cusan_isInvalid38, label %cusan_warn, label %mem.cont, !dbg !416, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %6
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !416
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !416
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !416
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !416
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !418
  %21 = mul i32 %5, %20, !dbg !420
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !421
  %23 = mul i32 %5, %22, !dbg !423
  %24 = icmp slt i32 %21, %4, !dbg !424
  %25 = icmp slt i32 %23, %4
  %26 = and i1 %24, %25, !dbg !425
  br i1 %26, label %27, label %.loopexit, !dbg !425

27:                                               ; preds = %mem.cont
  %28 = add nsw i32 %21, %5
  %29 = icmp sgt i32 %5, 0, !dbg !426
  br i1 %29, label %30, label %.loopexit, !dbg !427

30:                                               ; preds = %27
  %31 = add nsw i32 %23, %5
  %32 = mul nsw i32 %4, %19
  %33 = zext nneg i32 %19 to i64
  %34 = getelementptr inbounds nuw float, ptr %1, i64 %33
  %cusan_origPtrInt = ptrtoint ptr %1 to i64
  %cusan_gepPtrInt = ptrtoint ptr %34 to i64
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff5 = add i64 %cusan_dynOff, 41
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff5
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr
  %35 = getelementptr inbounds nuw float, ptr %2, i64 %33
  %cusan_origPtrInt6 = ptrtoint ptr %2 to i64, !dbg !427
  %cusan_gepPtrInt7 = ptrtoint ptr %35 to i64, !dbg !427
  %cusan_isLocalShifted8 = lshr i64 %cusan_origPtrInt6, 48, !dbg !427
  %cusan_isLocal9 = and i64 %cusan_isLocalShifted8, 1, !dbg !427
  %cusan_dynOff10 = mul i64 %cusan_isLocal9, 8, !dbg !427
  %cusan_dynOff11 = add i64 %cusan_dynOff10, 41, !dbg !427
  %cusan_tagPart12 = lshr i64 %cusan_origPtrInt6, %cusan_dynOff11, !dbg !427
  %cusan_tag13 = and i64 %cusan_tagPart12, 63, !dbg !427
  %cusan_shiftBaseSize14 = add i64 %cusan_tag13, 3, !dbg !427
  %cusan_leastBits15 = xor i64 %cusan_origPtrInt6, %cusan_gepPtrInt7, !dbg !427
  %cusan_isInvalid16 = lshr i64 %cusan_leastBits15, %cusan_shiftBaseSize14, !dbg !427
  %cusan_isInvalidCmp17 = icmp ugt i64 %cusan_isInvalid16, 0, !dbg !427
  %cusan_isInvalidZExt18 = zext i1 %cusan_isInvalidCmp17 to i64, !dbg !427
  %cusan_isInvalidShifted19 = shl i64 %cusan_isInvalidZExt18, 63, !dbg !427
  %cusan_newGEPInt20 = or i64 %cusan_gepPtrInt7, %cusan_isInvalidShifted19, !dbg !427
  %cusan_newGEP21 = inttoptr i64 %cusan_newGEPInt20 to ptr, !dbg !427
  br label %36, !dbg !427

36:                                               ; preds = %40, %30
  %37 = phi i32 [ %21, %30 ], [ %41, %40 ]
  %38 = add i32 %37, %32
  %39 = mul i32 %38, %4
  br label %43, !dbg !428

40:                                               ; preds = %mem.cont145
  %41 = add nsw i32 %37, 1, !dbg !429
  %42 = icmp slt i32 %41, %28, !dbg !426
  br i1 %42, label %36, label %.loopexit.loopexit, !dbg !427, !llvm.loop !430

43:                                               ; preds = %mem.cont145, %36
  %44 = phi i32 [ %23, %36 ], [ %53, %mem.cont145 ]
  %45 = add nsw i32 %44, %39, !dbg !432
  %46 = sext i32 %45 to i64, !dbg !433
  %47 = getelementptr inbounds float, ptr %0, i64 %46, !dbg !433
  %cusan_origPtrInt22 = ptrtoint ptr %0 to i64, !dbg !433
  %cusan_gepPtrInt23 = ptrtoint ptr %47 to i64, !dbg !433
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !433
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !433
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !433
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !433
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !433
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !433
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !433
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !433
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !433
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !433
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !433
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !433
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !433
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !433
  %cusan_ptrInt = ptrtoint ptr %47 to i64, !dbg !433
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !433
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !433
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !433
  %cusan_isLocalShifted39 = lshr i64 %cusan_ptrInt, 48, !dbg !433
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !433
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !433
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !433
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !433
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !433
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !433
  %cusan_isLocali1 = trunc i64 %cusan_isLocal40 to i1, !dbg !433
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !433
  %cusan_tagPart43 = lshr i64 %cusan_ptrInt, %cusan_dynOff42, !dbg !433
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !433
  %cusan_alignMask = shl i64 8, %cusan_tag44, !dbg !433
  %cusan_alignMask45 = sub i64 %cusan_alignMask, 1, !dbg !433
  %cusan_alignMask46 = xor i64 %cusan_alignMask45, -1, !dbg !433
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask46, !dbg !433
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !433
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !433
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !433
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !433
  %cusan_isInvalid47 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !433
  %cusan_accessOff48 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !433
  %cusan_isInvalidLeft49 = icmp slt i64 %cusan_accessOff48, 8, !dbg !433
  %cusan_isInvalid50 = or i1 %cusan_isInvalid47, %cusan_isInvalidLeft49, !dbg !433
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid50, %cusan_isInvalidPtr, !dbg !433
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !433
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn51, label %mem.cont52, !dbg !433, !prof !19

mem.cont52:                                       ; preds = %cusan_warn51, %43
  %48 = load float, ptr %cusan_rawPtr, align 4, !dbg !433, !tbaa !62, !cusan_instrumented !14
  %cusan_ptrInt53 = ptrtoint ptr %cusan_newGEP to i64, !dbg !434
  %cusan_isInvalidPtr54 = icmp uge i64 %cusan_ptrInt53, -9223372036854775808, !dbg !434
  %cusan_rawPtrInt55 = and i64 %cusan_ptrInt53, -1152640029630136321, !dbg !434
  %cusan_rawPtr56 = inttoptr i64 %cusan_rawPtrInt55 to ptr, !dbg !434
  %cusan_isLocalShifted57 = lshr i64 %cusan_ptrInt53, 48, !dbg !434
  %cusan_isLocal58 = and i64 %cusan_isLocalShifted57, 1, !dbg !434
  %cusan_dynOff59 = mul i64 %cusan_isLocal58, 8, !dbg !434
  %cusan_dynOff60 = add i64 %cusan_dynOff59, 41, !dbg !434
  %cusan_ptrEpoch61 = lshr i64 %cusan_ptrInt53, 54, !dbg !434
  %cusan_ptrEpochCast62 = trunc i64 %cusan_ptrEpoch61 to i8, !dbg !434
  %cusan_isEpochInvalid63 = icmp ugt i8 %cusan_ptrEpochCast62, %cusan_epochRem, !dbg !434
  %cusan_isLocali164 = trunc i64 %cusan_isLocal58 to i1, !dbg !434
  %cusan_isEpochInvalidOrPtr65 = and i1 %cusan_isEpochInvalid63, %cusan_isLocali164, !dbg !434
  %cusan_tagPart66 = lshr i64 %cusan_ptrInt53, %cusan_dynOff60, !dbg !434
  %cusan_tag67 = and i64 %cusan_tagPart66, 63, !dbg !434
  %cusan_alignMask68 = shl i64 8, %cusan_tag67, !dbg !434
  %cusan_alignMask69 = sub i64 %cusan_alignMask68, 1, !dbg !434
  %cusan_alignMask70 = xor i64 %cusan_alignMask69, -1, !dbg !434
  %cusan_alignedPtrInt71 = and i64 %cusan_rawPtrInt55, %cusan_alignMask70, !dbg !434
  %cusan_alignedPtr72 = inttoptr i64 %cusan_alignedPtrInt71 to ptr, !dbg !434
  %cusan_exactSize73 = load i64, ptr %cusan_alignedPtr72, align 8, !dbg !434
  %cusan_bound74 = add i64 %cusan_rawPtrInt55, 4, !dbg !434
  %cusan_sizeBound75 = add i64 %cusan_alignedPtrInt71, %cusan_exactSize73, !dbg !434
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound74, %cusan_sizeBound75, !dbg !434
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt55, %cusan_alignedPtrInt71, !dbg !434
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !434
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !434
  %cusan_isInvalidFinal80 = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr54, !dbg !434
  %cusan_isInvalidOrEpoch81 = or i1 %cusan_isInvalidFinal80, %cusan_isEpochInvalidOrPtr65, !dbg !434
  br i1 %cusan_isInvalidOrEpoch81, label %cusan_warn82, label %mem.cont83, !dbg !434, !prof !19

mem.cont83:                                       ; preds = %cusan_warn82, %mem.cont52
  %49 = load float, ptr %cusan_rawPtr56, align 4, !dbg !434, !tbaa !62, !cusan_instrumented !14
  %50 = fmul contract float %48, %49, !dbg !435
  %cusan_ptrInt84 = ptrtoint ptr %cusan_newGEP21 to i64, !dbg !436
  %cusan_isInvalidPtr85 = icmp uge i64 %cusan_ptrInt84, -9223372036854775808, !dbg !436
  %cusan_rawPtrInt86 = and i64 %cusan_ptrInt84, -1152640029630136321, !dbg !436
  %cusan_rawPtr87 = inttoptr i64 %cusan_rawPtrInt86 to ptr, !dbg !436
  %cusan_isLocalShifted88 = lshr i64 %cusan_ptrInt84, 48, !dbg !436
  %cusan_isLocal89 = and i64 %cusan_isLocalShifted88, 1, !dbg !436
  %cusan_dynOff90 = mul i64 %cusan_isLocal89, 8, !dbg !436
  %cusan_dynOff91 = add i64 %cusan_dynOff90, 41, !dbg !436
  %cusan_ptrEpoch92 = lshr i64 %cusan_ptrInt84, 54, !dbg !436
  %cusan_ptrEpochCast93 = trunc i64 %cusan_ptrEpoch92 to i8, !dbg !436
  %cusan_isEpochInvalid94 = icmp ugt i8 %cusan_ptrEpochCast93, %cusan_epochRem, !dbg !436
  %cusan_isLocali195 = trunc i64 %cusan_isLocal89 to i1, !dbg !436
  %cusan_isEpochInvalidOrPtr96 = and i1 %cusan_isEpochInvalid94, %cusan_isLocali195, !dbg !436
  %cusan_tagPart97 = lshr i64 %cusan_ptrInt84, %cusan_dynOff91, !dbg !436
  %cusan_tag98 = and i64 %cusan_tagPart97, 63, !dbg !436
  %cusan_alignMask99 = shl i64 8, %cusan_tag98, !dbg !436
  %cusan_alignMask100 = sub i64 %cusan_alignMask99, 1, !dbg !436
  %cusan_alignMask101 = xor i64 %cusan_alignMask100, -1, !dbg !436
  %cusan_alignedPtrInt102 = and i64 %cusan_rawPtrInt86, %cusan_alignMask101, !dbg !436
  %cusan_alignedPtr103 = inttoptr i64 %cusan_alignedPtrInt102 to ptr, !dbg !436
  %cusan_exactSize104 = load i64, ptr %cusan_alignedPtr103, align 8, !dbg !436
  %cusan_bound105 = add i64 %cusan_rawPtrInt86, 4, !dbg !436
  %cusan_sizeBound106 = add i64 %cusan_alignedPtrInt102, %cusan_exactSize104, !dbg !436
  %cusan_isInvalid107 = icmp ugt i64 %cusan_bound105, %cusan_sizeBound106, !dbg !436
  %cusan_accessOff108 = sub i64 %cusan_rawPtrInt86, %cusan_alignedPtrInt102, !dbg !436
  %cusan_isInvalidLeft109 = icmp slt i64 %cusan_accessOff108, 8, !dbg !436
  %cusan_isInvalid110 = or i1 %cusan_isInvalid107, %cusan_isInvalidLeft109, !dbg !436
  %cusan_isInvalidFinal111 = or i1 %cusan_isInvalid110, %cusan_isInvalidPtr85, !dbg !436
  %cusan_isInvalidOrEpoch112 = or i1 %cusan_isInvalidFinal111, %cusan_isEpochInvalidOrPtr96, !dbg !436
  br i1 %cusan_isInvalidOrEpoch112, label %cusan_warn113, label %mem.cont114, !dbg !436, !prof !19

mem.cont114:                                      ; preds = %cusan_warn113, %mem.cont83
  %51 = load float, ptr %cusan_rawPtr87, align 4, !dbg !436, !tbaa !62, !cusan_instrumented !14
  %52 = fadd contract float %50, %51, !dbg !437
  %cusan_ptrInt115 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !438
  %cusan_isInvalidPtr116 = icmp uge i64 %cusan_ptrInt115, -9223372036854775808, !dbg !438
  %cusan_rawPtrInt117 = and i64 %cusan_ptrInt115, -1152640029630136321, !dbg !438
  %cusan_rawPtr118 = inttoptr i64 %cusan_rawPtrInt117 to ptr, !dbg !438
  %cusan_isLocalShifted119 = lshr i64 %cusan_ptrInt115, 48, !dbg !438
  %cusan_isLocal120 = and i64 %cusan_isLocalShifted119, 1, !dbg !438
  %cusan_dynOff121 = mul i64 %cusan_isLocal120, 8, !dbg !438
  %cusan_dynOff122 = add i64 %cusan_dynOff121, 41, !dbg !438
  %cusan_ptrEpoch123 = lshr i64 %cusan_ptrInt115, 54, !dbg !438
  %cusan_ptrEpochCast124 = trunc i64 %cusan_ptrEpoch123 to i8, !dbg !438
  %cusan_isEpochInvalid125 = icmp ugt i8 %cusan_ptrEpochCast124, %cusan_epochRem, !dbg !438
  %cusan_isLocali1126 = trunc i64 %cusan_isLocal120 to i1, !dbg !438
  %cusan_isEpochInvalidOrPtr127 = and i1 %cusan_isEpochInvalid125, %cusan_isLocali1126, !dbg !438
  %cusan_tagPart128 = lshr i64 %cusan_ptrInt115, %cusan_dynOff122, !dbg !438
  %cusan_tag129 = and i64 %cusan_tagPart128, 63, !dbg !438
  %cusan_alignMask130 = shl i64 8, %cusan_tag129, !dbg !438
  %cusan_alignMask131 = sub i64 %cusan_alignMask130, 1, !dbg !438
  %cusan_alignMask132 = xor i64 %cusan_alignMask131, -1, !dbg !438
  %cusan_alignedPtrInt133 = and i64 %cusan_rawPtrInt117, %cusan_alignMask132, !dbg !438
  %cusan_alignedPtr134 = inttoptr i64 %cusan_alignedPtrInt133 to ptr, !dbg !438
  %cusan_exactSize135 = load i64, ptr %cusan_alignedPtr134, align 8, !dbg !438
  %cusan_bound136 = add i64 %cusan_rawPtrInt117, 4, !dbg !438
  %cusan_sizeBound137 = add i64 %cusan_alignedPtrInt133, %cusan_exactSize135, !dbg !438
  %cusan_isInvalid138 = icmp ugt i64 %cusan_bound136, %cusan_sizeBound137, !dbg !438
  %cusan_accessOff139 = sub i64 %cusan_rawPtrInt117, %cusan_alignedPtrInt133, !dbg !438
  %cusan_isInvalidLeft140 = icmp slt i64 %cusan_accessOff139, 8, !dbg !438
  %cusan_isInvalid141 = or i1 %cusan_isInvalid138, %cusan_isInvalidLeft140, !dbg !438
  %cusan_isInvalidFinal142 = or i1 %cusan_isInvalid141, %cusan_isInvalidPtr116, !dbg !438
  %cusan_isInvalidOrEpoch143 = or i1 %cusan_isInvalidFinal142, %cusan_isEpochInvalidOrPtr127, !dbg !438
  br i1 %cusan_isInvalidOrEpoch143, label %cusan_warn144, label %mem.cont145, !dbg !438, !prof !19

mem.cont145:                                      ; preds = %cusan_warn144, %mem.cont114
  store float %52, ptr %cusan_rawPtr118, align 4, !dbg !438, !tbaa !62, !cusan_instrumented !14
  %53 = add nsw i32 %44, 1, !dbg !439
  %54 = icmp slt i32 %53, %31, !dbg !440
  br i1 %54, label %43, label %40, !dbg !428, !llvm.loop !441

.loopexit.loopexit:                               ; preds = %40
  br label %.loopexit, !dbg !443

.loopexit:                                        ; preds = %.loopexit.loopexit, %27, %mem.cont
  ret void, !dbg !443

cusan_warn:                                       ; preds = %6
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !416, !cusan_instrumented !14
  br label %mem.cont, !dbg !416

cusan_warn51:                                     ; preds = %43
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !433, !cusan_instrumented !14
  br label %mem.cont52, !dbg !433

cusan_warn82:                                     ; preds = %mem.cont52
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !434, !cusan_instrumented !14
  br label %mem.cont83, !dbg !434

cusan_warn113:                                    ; preds = %mem.cont83
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !436, !cusan_instrumented !14
  br label %mem.cont114, !dbg !436

cusan_warn144:                                    ; preds = %mem.cont114
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !438, !cusan_instrumented !14
  br label %mem.cont145, !dbg !438
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z23executeEltWiseLayerCUDAPfS_S_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3) local_unnamed_addr #1 !dbg !444 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !445
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !445
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !445
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !445
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !445
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !445
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !445
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !445
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !445
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !445
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !445
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !445
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !445
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !445
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !445
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !445
  %7 = add i32 %6, %5, !dbg !445
  %8 = add i32 %cusan_tid_x, %7, !dbg !445
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !445
  %10 = mul i32 %cusan_blk_z, %9, !dbg !445
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !445
  %12 = add i32 %11, %10, !dbg !445
  %13 = add i32 %cusan_blk_x, %12, !dbg !445
  %14 = mul i32 %13, %blockSize, !dbg !445
  %15 = add i32 %8, %14, !dbg !445
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !445
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !445
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !445
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !445
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !445
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !445
  %16 = add i64 %cusan_lowerV, 1, !dbg !445
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !445
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !445
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !445
  %cusan_isInvalid34 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !445
  br i1 %cusan_isInvalid34, label %cusan_warn, label %mem.cont, !dbg !445, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !445
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !445
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !445
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !445
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !447
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !449
  %20 = mul i32 %19, %17, !dbg !452
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !453
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !455
  %23 = add i32 %20, %21, !dbg !457
  %24 = mul i32 %23, %18, !dbg !457
  %25 = add i32 %24, %22, !dbg !457
  %26 = sext i32 %25 to i64, !dbg !458
  %27 = getelementptr inbounds float, ptr %0, i64 %26, !dbg !458
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !458
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !458
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !458
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !458
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !458
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !458
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !458
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !458
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !458
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !458
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !458
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !458
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !458
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !458
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !458
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !458
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !458
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !458
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !458
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !458
  %cusan_isLocalShifted35 = lshr i64 %cusan_ptrInt, 48, !dbg !458
  %cusan_isLocal36 = and i64 %cusan_isLocalShifted35, 1, !dbg !458
  %cusan_dynOff37 = mul i64 %cusan_isLocal36, 8, !dbg !458
  %cusan_dynOff38 = add i64 %cusan_dynOff37, 41, !dbg !458
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !458
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !458
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !458
  %cusan_isLocali1 = trunc i64 %cusan_isLocal36 to i1, !dbg !458
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !458
  %cusan_tagPart39 = lshr i64 %cusan_ptrInt, %cusan_dynOff38, !dbg !458
  %cusan_tag40 = and i64 %cusan_tagPart39, 63, !dbg !458
  %cusan_alignMask = shl i64 8, %cusan_tag40, !dbg !458
  %cusan_alignMask41 = sub i64 %cusan_alignMask, 1, !dbg !458
  %cusan_alignMask42 = xor i64 %cusan_alignMask41, -1, !dbg !458
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask42, !dbg !458
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !458
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !458
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !458
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !458
  %cusan_isInvalid43 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !458
  %cusan_accessOff44 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !458
  %cusan_isInvalidLeft45 = icmp slt i64 %cusan_accessOff44, 8, !dbg !458
  %cusan_isInvalid46 = or i1 %cusan_isInvalid43, %cusan_isInvalidLeft45, !dbg !458
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid46, %cusan_isInvalidPtr, !dbg !458
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !458
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn47, label %mem.cont48, !dbg !458, !prof !19

mem.cont48:                                       ; preds = %cusan_warn47, %mem.cont
  %28 = load float, ptr %cusan_rawPtr, align 4, !dbg !458, !tbaa !62, !cusan_instrumented !14
  %29 = getelementptr inbounds float, ptr %1, i64 %26, !dbg !459
  %cusan_origPtrInt2 = ptrtoint ptr %1 to i64, !dbg !459
  %cusan_gepPtrInt3 = ptrtoint ptr %29 to i64, !dbg !459
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !459
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !459
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !459
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !459
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !459
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !459
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !459
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !459
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !459
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !459
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !459
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !459
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !459
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !459
  %cusan_ptrInt49 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !459
  %cusan_isInvalidPtr50 = icmp uge i64 %cusan_ptrInt49, -9223372036854775808, !dbg !459
  %cusan_rawPtrInt51 = and i64 %cusan_ptrInt49, -1152640029630136321, !dbg !459
  %cusan_rawPtr52 = inttoptr i64 %cusan_rawPtrInt51 to ptr, !dbg !459
  %cusan_isLocalShifted53 = lshr i64 %cusan_ptrInt49, 48, !dbg !459
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !459
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !459
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !459
  %cusan_ptrEpoch57 = lshr i64 %cusan_ptrInt49, 54, !dbg !459
  %cusan_ptrEpochCast58 = trunc i64 %cusan_ptrEpoch57 to i8, !dbg !459
  %cusan_isEpochInvalid59 = icmp ugt i8 %cusan_ptrEpochCast58, %cusan_epochRem, !dbg !459
  %cusan_isLocali160 = trunc i64 %cusan_isLocal54 to i1, !dbg !459
  %cusan_isEpochInvalidOrPtr61 = and i1 %cusan_isEpochInvalid59, %cusan_isLocali160, !dbg !459
  %cusan_tagPart62 = lshr i64 %cusan_ptrInt49, %cusan_dynOff56, !dbg !459
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !459
  %cusan_alignMask64 = shl i64 8, %cusan_tag63, !dbg !459
  %cusan_alignMask65 = sub i64 %cusan_alignMask64, 1, !dbg !459
  %cusan_alignMask66 = xor i64 %cusan_alignMask65, -1, !dbg !459
  %cusan_alignedPtrInt67 = and i64 %cusan_rawPtrInt51, %cusan_alignMask66, !dbg !459
  %cusan_alignedPtr68 = inttoptr i64 %cusan_alignedPtrInt67 to ptr, !dbg !459
  %cusan_exactSize69 = load i64, ptr %cusan_alignedPtr68, align 8, !dbg !459
  %cusan_bound70 = add i64 %cusan_rawPtrInt51, 4, !dbg !459
  %cusan_sizeBound71 = add i64 %cusan_alignedPtrInt67, %cusan_exactSize69, !dbg !459
  %cusan_isInvalid72 = icmp ugt i64 %cusan_bound70, %cusan_sizeBound71, !dbg !459
  %cusan_accessOff73 = sub i64 %cusan_rawPtrInt51, %cusan_alignedPtrInt67, !dbg !459
  %cusan_isInvalidLeft74 = icmp slt i64 %cusan_accessOff73, 8, !dbg !459
  %cusan_isInvalid75 = or i1 %cusan_isInvalid72, %cusan_isInvalidLeft74, !dbg !459
  %cusan_isInvalidFinal76 = or i1 %cusan_isInvalid75, %cusan_isInvalidPtr50, !dbg !459
  %cusan_isInvalidOrEpoch77 = or i1 %cusan_isInvalidFinal76, %cusan_isEpochInvalidOrPtr61, !dbg !459
  br i1 %cusan_isInvalidOrEpoch77, label %cusan_warn78, label %mem.cont79, !dbg !459, !prof !19

mem.cont79:                                       ; preds = %cusan_warn78, %mem.cont48
  %30 = load float, ptr %cusan_rawPtr52, align 4, !dbg !459, !tbaa !62, !cusan_instrumented !14
  %31 = fadd contract float %28, %30, !dbg !460
  %32 = getelementptr inbounds float, ptr %2, i64 %26, !dbg !461
  %cusan_origPtrInt18 = ptrtoint ptr %2 to i64, !dbg !462
  %cusan_gepPtrInt19 = ptrtoint ptr %32 to i64, !dbg !462
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !462
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !462
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !462
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !462
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !462
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !462
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !462
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !462
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !462
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !462
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !462
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !462
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !462
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !462
  %cusan_ptrInt80 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !462
  %cusan_isInvalidPtr81 = icmp uge i64 %cusan_ptrInt80, -9223372036854775808, !dbg !462
  %cusan_rawPtrInt82 = and i64 %cusan_ptrInt80, -1152640029630136321, !dbg !462
  %cusan_rawPtr83 = inttoptr i64 %cusan_rawPtrInt82 to ptr, !dbg !462
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt80, 48, !dbg !462
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !462
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !462
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !462
  %cusan_ptrEpoch88 = lshr i64 %cusan_ptrInt80, 54, !dbg !462
  %cusan_ptrEpochCast89 = trunc i64 %cusan_ptrEpoch88 to i8, !dbg !462
  %cusan_isEpochInvalid90 = icmp ugt i8 %cusan_ptrEpochCast89, %cusan_epochRem, !dbg !462
  %cusan_isLocali191 = trunc i64 %cusan_isLocal85 to i1, !dbg !462
  %cusan_isEpochInvalidOrPtr92 = and i1 %cusan_isEpochInvalid90, %cusan_isLocali191, !dbg !462
  %cusan_tagPart93 = lshr i64 %cusan_ptrInt80, %cusan_dynOff87, !dbg !462
  %cusan_tag94 = and i64 %cusan_tagPart93, 63, !dbg !462
  %cusan_alignMask95 = shl i64 8, %cusan_tag94, !dbg !462
  %cusan_alignMask96 = sub i64 %cusan_alignMask95, 1, !dbg !462
  %cusan_alignMask97 = xor i64 %cusan_alignMask96, -1, !dbg !462
  %cusan_alignedPtrInt98 = and i64 %cusan_rawPtrInt82, %cusan_alignMask97, !dbg !462
  %cusan_alignedPtr99 = inttoptr i64 %cusan_alignedPtrInt98 to ptr, !dbg !462
  %cusan_exactSize100 = load i64, ptr %cusan_alignedPtr99, align 8, !dbg !462
  %cusan_bound101 = add i64 %cusan_rawPtrInt82, 4, !dbg !462
  %cusan_sizeBound102 = add i64 %cusan_alignedPtrInt98, %cusan_exactSize100, !dbg !462
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound101, %cusan_sizeBound102, !dbg !462
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt82, %cusan_alignedPtrInt98, !dbg !462
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !462
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !462
  %cusan_isInvalidFinal107 = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr81, !dbg !462
  %cusan_isInvalidOrEpoch108 = or i1 %cusan_isInvalidFinal107, %cusan_isEpochInvalidOrPtr92, !dbg !462
  br i1 %cusan_isInvalidOrEpoch108, label %cusan_warn109, label %mem.cont110, !dbg !462, !prof !19

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont79
  store float %31, ptr %cusan_rawPtr83, align 4, !dbg !462, !tbaa !62, !cusan_instrumented !14
  ret void, !dbg !463

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !445, !cusan_instrumented !14
  br label %mem.cont, !dbg !445

cusan_warn47:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !458, !cusan_instrumented !14
  br label %mem.cont48, !dbg !458

cusan_warn78:                                     ; preds = %mem.cont48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !459, !cusan_instrumented !14
  br label %mem.cont79, !dbg !459

cusan_warn109:                                    ; preds = %mem.cont79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !462, !cusan_instrumented !14
  br label %mem.cont110, !dbg !462
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z29executeEltWiseLayerCUDA_splitPfS_S_ii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !464 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !465
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !465
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !465
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !465
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !465
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !465
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !465
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !465
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !465
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !465
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !465
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !465
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !465
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !465
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !465
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !465
  %8 = add i32 %7, %6, !dbg !465
  %9 = add i32 %cusan_tid_x, %8, !dbg !465
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !465
  %11 = mul i32 %cusan_blk_z, %10, !dbg !465
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !465
  %13 = add i32 %12, %11, !dbg !465
  %14 = add i32 %cusan_blk_x, %13, !dbg !465
  %15 = mul i32 %14, %blockSize, !dbg !465
  %16 = add i32 %9, %15, !dbg !465
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !465
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !465
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !465
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !465
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !465
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !465
  %17 = add i64 %cusan_lowerV, 1, !dbg !465
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !465
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !465
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !465
  %cusan_isInvalid38 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !465
  br i1 %cusan_isInvalid38, label %cusan_warn, label %mem.cont, !dbg !465, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !465
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !465
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !465
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !465
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !467
  %20 = mul i32 %4, %19, !dbg !469
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !470
  %22 = mul i32 %4, %21, !dbg !472
  %23 = icmp slt i32 %20, %3, !dbg !473
  %24 = icmp slt i32 %22, %3
  %25 = and i1 %23, %24, !dbg !474
  br i1 %25, label %26, label %.loopexit, !dbg !474

26:                                               ; preds = %mem.cont
  %27 = add nsw i32 %20, %4
  %28 = icmp sgt i32 %4, 0, !dbg !475
  br i1 %28, label %29, label %.loopexit, !dbg !476

29:                                               ; preds = %26
  %30 = add nsw i32 %22, %4
  %31 = mul nsw i32 %3, %18
  br label %32, !dbg !476

32:                                               ; preds = %36, %29
  %33 = phi i32 [ %20, %29 ], [ %37, %36 ]
  %34 = add i32 %33, %31
  %35 = mul i32 %34, %3
  br label %39, !dbg !477

36:                                               ; preds = %mem.cont114
  %37 = add nsw i32 %33, 1, !dbg !478
  %38 = icmp slt i32 %37, %27, !dbg !475
  br i1 %38, label %32, label %.loopexit.loopexit, !dbg !476, !llvm.loop !479

39:                                               ; preds = %mem.cont114, %32
  %40 = phi i32 [ %22, %32 ], [ %49, %mem.cont114 ]
  %41 = add nsw i32 %40, %35, !dbg !481
  %42 = sext i32 %41 to i64, !dbg !482
  %43 = getelementptr inbounds float, ptr %0, i64 %42, !dbg !482
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !482
  %cusan_gepPtrInt = ptrtoint ptr %43 to i64, !dbg !482
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !482
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !482
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !482
  %cusan_dynOff5 = add i64 %cusan_dynOff, 41, !dbg !482
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff5, !dbg !482
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !482
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !482
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !482
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !482
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !482
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !482
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !482
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !482
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !482
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !482
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !482
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !482
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !482
  %cusan_isLocalShifted39 = lshr i64 %cusan_ptrInt, 48, !dbg !482
  %cusan_isLocal40 = and i64 %cusan_isLocalShifted39, 1, !dbg !482
  %cusan_dynOff41 = mul i64 %cusan_isLocal40, 8, !dbg !482
  %cusan_dynOff42 = add i64 %cusan_dynOff41, 41, !dbg !482
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !482
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !482
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !482
  %cusan_isLocali1 = trunc i64 %cusan_isLocal40 to i1, !dbg !482
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !482
  %cusan_tagPart43 = lshr i64 %cusan_ptrInt, %cusan_dynOff42, !dbg !482
  %cusan_tag44 = and i64 %cusan_tagPart43, 63, !dbg !482
  %cusan_alignMask = shl i64 8, %cusan_tag44, !dbg !482
  %cusan_alignMask45 = sub i64 %cusan_alignMask, 1, !dbg !482
  %cusan_alignMask46 = xor i64 %cusan_alignMask45, -1, !dbg !482
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask46, !dbg !482
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !482
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !482
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !482
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !482
  %cusan_isInvalid47 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !482
  %cusan_accessOff48 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !482
  %cusan_isInvalidLeft49 = icmp slt i64 %cusan_accessOff48, 8, !dbg !482
  %cusan_isInvalid50 = or i1 %cusan_isInvalid47, %cusan_isInvalidLeft49, !dbg !482
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid50, %cusan_isInvalidPtr, !dbg !482
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !482
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn51, label %mem.cont52, !dbg !482, !prof !19

mem.cont52:                                       ; preds = %cusan_warn51, %39
  %44 = load float, ptr %cusan_rawPtr, align 4, !dbg !482, !tbaa !62, !cusan_instrumented !14
  %45 = getelementptr inbounds float, ptr %1, i64 %42, !dbg !483
  %cusan_origPtrInt6 = ptrtoint ptr %1 to i64, !dbg !483
  %cusan_gepPtrInt7 = ptrtoint ptr %45 to i64, !dbg !483
  %cusan_isLocalShifted8 = lshr i64 %cusan_origPtrInt6, 48, !dbg !483
  %cusan_isLocal9 = and i64 %cusan_isLocalShifted8, 1, !dbg !483
  %cusan_dynOff10 = mul i64 %cusan_isLocal9, 8, !dbg !483
  %cusan_dynOff11 = add i64 %cusan_dynOff10, 41, !dbg !483
  %cusan_tagPart12 = lshr i64 %cusan_origPtrInt6, %cusan_dynOff11, !dbg !483
  %cusan_tag13 = and i64 %cusan_tagPart12, 63, !dbg !483
  %cusan_shiftBaseSize14 = add i64 %cusan_tag13, 3, !dbg !483
  %cusan_leastBits15 = xor i64 %cusan_origPtrInt6, %cusan_gepPtrInt7, !dbg !483
  %cusan_isInvalid16 = lshr i64 %cusan_leastBits15, %cusan_shiftBaseSize14, !dbg !483
  %cusan_isInvalidCmp17 = icmp ugt i64 %cusan_isInvalid16, 0, !dbg !483
  %cusan_isInvalidZExt18 = zext i1 %cusan_isInvalidCmp17 to i64, !dbg !483
  %cusan_isInvalidShifted19 = shl i64 %cusan_isInvalidZExt18, 63, !dbg !483
  %cusan_newGEPInt20 = or i64 %cusan_gepPtrInt7, %cusan_isInvalidShifted19, !dbg !483
  %cusan_newGEP21 = inttoptr i64 %cusan_newGEPInt20 to ptr, !dbg !483
  %cusan_ptrInt53 = ptrtoint ptr %cusan_newGEP21 to i64, !dbg !483
  %cusan_isInvalidPtr54 = icmp uge i64 %cusan_ptrInt53, -9223372036854775808, !dbg !483
  %cusan_rawPtrInt55 = and i64 %cusan_ptrInt53, -1152640029630136321, !dbg !483
  %cusan_rawPtr56 = inttoptr i64 %cusan_rawPtrInt55 to ptr, !dbg !483
  %cusan_isLocalShifted57 = lshr i64 %cusan_ptrInt53, 48, !dbg !483
  %cusan_isLocal58 = and i64 %cusan_isLocalShifted57, 1, !dbg !483
  %cusan_dynOff59 = mul i64 %cusan_isLocal58, 8, !dbg !483
  %cusan_dynOff60 = add i64 %cusan_dynOff59, 41, !dbg !483
  %cusan_ptrEpoch61 = lshr i64 %cusan_ptrInt53, 54, !dbg !483
  %cusan_ptrEpochCast62 = trunc i64 %cusan_ptrEpoch61 to i8, !dbg !483
  %cusan_isEpochInvalid63 = icmp ugt i8 %cusan_ptrEpochCast62, %cusan_epochRem, !dbg !483
  %cusan_isLocali164 = trunc i64 %cusan_isLocal58 to i1, !dbg !483
  %cusan_isEpochInvalidOrPtr65 = and i1 %cusan_isEpochInvalid63, %cusan_isLocali164, !dbg !483
  %cusan_tagPart66 = lshr i64 %cusan_ptrInt53, %cusan_dynOff60, !dbg !483
  %cusan_tag67 = and i64 %cusan_tagPart66, 63, !dbg !483
  %cusan_alignMask68 = shl i64 8, %cusan_tag67, !dbg !483
  %cusan_alignMask69 = sub i64 %cusan_alignMask68, 1, !dbg !483
  %cusan_alignMask70 = xor i64 %cusan_alignMask69, -1, !dbg !483
  %cusan_alignedPtrInt71 = and i64 %cusan_rawPtrInt55, %cusan_alignMask70, !dbg !483
  %cusan_alignedPtr72 = inttoptr i64 %cusan_alignedPtrInt71 to ptr, !dbg !483
  %cusan_exactSize73 = load i64, ptr %cusan_alignedPtr72, align 8, !dbg !483
  %cusan_bound74 = add i64 %cusan_rawPtrInt55, 4, !dbg !483
  %cusan_sizeBound75 = add i64 %cusan_alignedPtrInt71, %cusan_exactSize73, !dbg !483
  %cusan_isInvalid76 = icmp ugt i64 %cusan_bound74, %cusan_sizeBound75, !dbg !483
  %cusan_accessOff77 = sub i64 %cusan_rawPtrInt55, %cusan_alignedPtrInt71, !dbg !483
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 8, !dbg !483
  %cusan_isInvalid79 = or i1 %cusan_isInvalid76, %cusan_isInvalidLeft78, !dbg !483
  %cusan_isInvalidFinal80 = or i1 %cusan_isInvalid79, %cusan_isInvalidPtr54, !dbg !483
  %cusan_isInvalidOrEpoch81 = or i1 %cusan_isInvalidFinal80, %cusan_isEpochInvalidOrPtr65, !dbg !483
  br i1 %cusan_isInvalidOrEpoch81, label %cusan_warn82, label %mem.cont83, !dbg !483, !prof !19

mem.cont83:                                       ; preds = %cusan_warn82, %mem.cont52
  %46 = load float, ptr %cusan_rawPtr56, align 4, !dbg !483, !tbaa !62, !cusan_instrumented !14
  %47 = fadd contract float %44, %46, !dbg !484
  %48 = getelementptr inbounds float, ptr %2, i64 %42, !dbg !485
  %cusan_origPtrInt22 = ptrtoint ptr %2 to i64, !dbg !486
  %cusan_gepPtrInt23 = ptrtoint ptr %48 to i64, !dbg !486
  %cusan_isLocalShifted24 = lshr i64 %cusan_origPtrInt22, 48, !dbg !486
  %cusan_isLocal25 = and i64 %cusan_isLocalShifted24, 1, !dbg !486
  %cusan_dynOff26 = mul i64 %cusan_isLocal25, 8, !dbg !486
  %cusan_dynOff27 = add i64 %cusan_dynOff26, 41, !dbg !486
  %cusan_tagPart28 = lshr i64 %cusan_origPtrInt22, %cusan_dynOff27, !dbg !486
  %cusan_tag29 = and i64 %cusan_tagPart28, 63, !dbg !486
  %cusan_shiftBaseSize30 = add i64 %cusan_tag29, 3, !dbg !486
  %cusan_leastBits31 = xor i64 %cusan_origPtrInt22, %cusan_gepPtrInt23, !dbg !486
  %cusan_isInvalid32 = lshr i64 %cusan_leastBits31, %cusan_shiftBaseSize30, !dbg !486
  %cusan_isInvalidCmp33 = icmp ugt i64 %cusan_isInvalid32, 0, !dbg !486
  %cusan_isInvalidZExt34 = zext i1 %cusan_isInvalidCmp33 to i64, !dbg !486
  %cusan_isInvalidShifted35 = shl i64 %cusan_isInvalidZExt34, 63, !dbg !486
  %cusan_newGEPInt36 = or i64 %cusan_gepPtrInt23, %cusan_isInvalidShifted35, !dbg !486
  %cusan_newGEP37 = inttoptr i64 %cusan_newGEPInt36 to ptr, !dbg !486
  %cusan_ptrInt84 = ptrtoint ptr %cusan_newGEP37 to i64, !dbg !486
  %cusan_isInvalidPtr85 = icmp uge i64 %cusan_ptrInt84, -9223372036854775808, !dbg !486
  %cusan_rawPtrInt86 = and i64 %cusan_ptrInt84, -1152640029630136321, !dbg !486
  %cusan_rawPtr87 = inttoptr i64 %cusan_rawPtrInt86 to ptr, !dbg !486
  %cusan_isLocalShifted88 = lshr i64 %cusan_ptrInt84, 48, !dbg !486
  %cusan_isLocal89 = and i64 %cusan_isLocalShifted88, 1, !dbg !486
  %cusan_dynOff90 = mul i64 %cusan_isLocal89, 8, !dbg !486
  %cusan_dynOff91 = add i64 %cusan_dynOff90, 41, !dbg !486
  %cusan_ptrEpoch92 = lshr i64 %cusan_ptrInt84, 54, !dbg !486
  %cusan_ptrEpochCast93 = trunc i64 %cusan_ptrEpoch92 to i8, !dbg !486
  %cusan_isEpochInvalid94 = icmp ugt i8 %cusan_ptrEpochCast93, %cusan_epochRem, !dbg !486
  %cusan_isLocali195 = trunc i64 %cusan_isLocal89 to i1, !dbg !486
  %cusan_isEpochInvalidOrPtr96 = and i1 %cusan_isEpochInvalid94, %cusan_isLocali195, !dbg !486
  %cusan_tagPart97 = lshr i64 %cusan_ptrInt84, %cusan_dynOff91, !dbg !486
  %cusan_tag98 = and i64 %cusan_tagPart97, 63, !dbg !486
  %cusan_alignMask99 = shl i64 8, %cusan_tag98, !dbg !486
  %cusan_alignMask100 = sub i64 %cusan_alignMask99, 1, !dbg !486
  %cusan_alignMask101 = xor i64 %cusan_alignMask100, -1, !dbg !486
  %cusan_alignedPtrInt102 = and i64 %cusan_rawPtrInt86, %cusan_alignMask101, !dbg !486
  %cusan_alignedPtr103 = inttoptr i64 %cusan_alignedPtrInt102 to ptr, !dbg !486
  %cusan_exactSize104 = load i64, ptr %cusan_alignedPtr103, align 8, !dbg !486
  %cusan_bound105 = add i64 %cusan_rawPtrInt86, 4, !dbg !486
  %cusan_sizeBound106 = add i64 %cusan_alignedPtrInt102, %cusan_exactSize104, !dbg !486
  %cusan_isInvalid107 = icmp ugt i64 %cusan_bound105, %cusan_sizeBound106, !dbg !486
  %cusan_accessOff108 = sub i64 %cusan_rawPtrInt86, %cusan_alignedPtrInt102, !dbg !486
  %cusan_isInvalidLeft109 = icmp slt i64 %cusan_accessOff108, 8, !dbg !486
  %cusan_isInvalid110 = or i1 %cusan_isInvalid107, %cusan_isInvalidLeft109, !dbg !486
  %cusan_isInvalidFinal111 = or i1 %cusan_isInvalid110, %cusan_isInvalidPtr85, !dbg !486
  %cusan_isInvalidOrEpoch112 = or i1 %cusan_isInvalidFinal111, %cusan_isEpochInvalidOrPtr96, !dbg !486
  br i1 %cusan_isInvalidOrEpoch112, label %cusan_warn113, label %mem.cont114, !dbg !486, !prof !19

mem.cont114:                                      ; preds = %cusan_warn113, %mem.cont83
  store float %47, ptr %cusan_rawPtr87, align 4, !dbg !486, !tbaa !62, !cusan_instrumented !14
  %49 = add nsw i32 %40, 1, !dbg !487
  %50 = icmp slt i32 %49, %30, !dbg !488
  br i1 %50, label %39, label %36, !dbg !477, !llvm.loop !489

.loopexit.loopexit:                               ; preds = %36
  br label %.loopexit, !dbg !491

.loopexit:                                        ; preds = %.loopexit.loopexit, %26, %mem.cont
  ret void, !dbg !491

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !465, !cusan_instrumented !14
  br label %mem.cont, !dbg !465

cusan_warn51:                                     ; preds = %39
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !482, !cusan_instrumented !14
  br label %mem.cont52, !dbg !482

cusan_warn82:                                     ; preds = %mem.cont52
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !483, !cusan_instrumented !14
  br label %mem.cont83, !dbg !483

cusan_warn113:                                    ; preds = %mem.cont83
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !486, !cusan_instrumented !14
  br label %mem.cont114, !dbg !486
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z20executeReLULayerCUDAPfi(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !492 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !493
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !493
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !493
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !493
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !493
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !493
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !493
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !493
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !493
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !493
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !493
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !493
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !493
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !493
  %3 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !493
  %4 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !493
  %5 = add i32 %4, %3, !dbg !493
  %6 = add i32 %cusan_tid_x, %5, !dbg !493
  %7 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !493
  %8 = mul i32 %cusan_blk_z, %7, !dbg !493
  %9 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !493
  %10 = add i32 %9, %8, !dbg !493
  %11 = add i32 %cusan_blk_x, %10, !dbg !493
  %12 = mul i32 %11, %blockSize, !dbg !493
  %13 = add i32 %6, %12, !dbg !493
  %cusan_epochIdx = urem i32 %13, 524288, !dbg !493
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !493
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !493
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !493
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !493
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !493
  %14 = add i64 %cusan_lowerV, 1, !dbg !493
  %cusan_isInvalidRight = icmp ugt i64 %14, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !493
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !493
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !493
  %cusan_isInvalid2 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !493
  br i1 %cusan_isInvalid2, label %cusan_warn, label %mem.cont, !dbg !493, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %2
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !493
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !493
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !493
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !493
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !495
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !497
  %18 = mul i32 %17, %15, !dbg !499
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !500
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !502
  %21 = add i32 %18, %19, !dbg !504
  %22 = mul i32 %21, %16, !dbg !504
  %23 = add i32 %22, %20, !dbg !504
  %24 = sext i32 %23 to i64, !dbg !505
  %25 = getelementptr inbounds float, ptr %0, i64 %24, !dbg !505
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !505
  %cusan_gepPtrInt = ptrtoint ptr %25 to i64, !dbg !505
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !505
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !505
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !505
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !505
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !505
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !505
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !505
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !505
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !505
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !505
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !505
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !505
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !505
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !505
  %cusan_ptrInt = ptrtoint ptr %25 to i64, !dbg !505
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !505
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !505
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !505
  %cusan_isLocalShifted3 = lshr i64 %cusan_ptrInt, 48, !dbg !505
  %cusan_isLocal4 = and i64 %cusan_isLocalShifted3, 1, !dbg !505
  %cusan_dynOff5 = mul i64 %cusan_isLocal4, 8, !dbg !505
  %cusan_dynOff6 = add i64 %cusan_dynOff5, 41, !dbg !505
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !505
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !505
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !505
  %cusan_isLocali1 = trunc i64 %cusan_isLocal4 to i1, !dbg !505
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !505
  %cusan_tagPart7 = lshr i64 %cusan_ptrInt, %cusan_dynOff6, !dbg !505
  %cusan_tag8 = and i64 %cusan_tagPart7, 63, !dbg !505
  %cusan_alignMask = shl i64 8, %cusan_tag8, !dbg !505
  %cusan_alignMask9 = sub i64 %cusan_alignMask, 1, !dbg !505
  %cusan_alignMask10 = xor i64 %cusan_alignMask9, -1, !dbg !505
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask10, !dbg !505
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !505
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !505
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !505
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !505
  %cusan_isInvalid11 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !505
  %cusan_accessOff12 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !505
  %cusan_isInvalidLeft13 = icmp slt i64 %cusan_accessOff12, 8, !dbg !505
  %cusan_isInvalid14 = or i1 %cusan_isInvalid11, %cusan_isInvalidLeft13, !dbg !505
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid14, %cusan_isInvalidPtr, !dbg !505
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !505
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn15, label %mem.cont16, !dbg !505, !prof !19

mem.cont16:                                       ; preds = %cusan_warn15, %mem.cont
  %26 = load float, ptr %cusan_rawPtr, align 4, !dbg !505, !tbaa !62, !cusan_instrumented !14
  %27 = fcmp contract olt float %26, 0.000000e+00, !dbg !506
  br i1 %27, label %28, label %29, !dbg !506

28:                                               ; preds = %mem.cont16
  %cusan_ptrInt17 = ptrtoint ptr %cusan_newGEP to i64, !dbg !507
  %cusan_isInvalidPtr18 = icmp uge i64 %cusan_ptrInt17, -9223372036854775808, !dbg !507
  %cusan_rawPtrInt19 = and i64 %cusan_ptrInt17, -1152640029630136321, !dbg !507
  %cusan_rawPtr20 = inttoptr i64 %cusan_rawPtrInt19 to ptr, !dbg !507
  %cusan_isLocalShifted21 = lshr i64 %cusan_ptrInt17, 48, !dbg !507
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !507
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !507
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !507
  %cusan_ptrEpoch25 = lshr i64 %cusan_ptrInt17, 54, !dbg !507
  %cusan_ptrEpochCast26 = trunc i64 %cusan_ptrEpoch25 to i8, !dbg !507
  %cusan_isEpochInvalid27 = icmp ugt i8 %cusan_ptrEpochCast26, %cusan_epochRem, !dbg !507
  %cusan_isLocali128 = trunc i64 %cusan_isLocal22 to i1, !dbg !507
  %cusan_isEpochInvalidOrPtr29 = and i1 %cusan_isEpochInvalid27, %cusan_isLocali128, !dbg !507
  %cusan_tagPart30 = lshr i64 %cusan_ptrInt17, %cusan_dynOff24, !dbg !507
  %cusan_tag31 = and i64 %cusan_tagPart30, 63, !dbg !507
  %cusan_alignMask32 = shl i64 8, %cusan_tag31, !dbg !507
  %cusan_alignMask33 = sub i64 %cusan_alignMask32, 1, !dbg !507
  %cusan_alignMask34 = xor i64 %cusan_alignMask33, -1, !dbg !507
  %cusan_alignedPtrInt35 = and i64 %cusan_rawPtrInt19, %cusan_alignMask34, !dbg !507
  %cusan_alignedPtr36 = inttoptr i64 %cusan_alignedPtrInt35 to ptr, !dbg !507
  %cusan_exactSize37 = load i64, ptr %cusan_alignedPtr36, align 8, !dbg !507
  %cusan_bound38 = add i64 %cusan_rawPtrInt19, 4, !dbg !507
  %cusan_sizeBound39 = add i64 %cusan_alignedPtrInt35, %cusan_exactSize37, !dbg !507
  %cusan_isInvalid40 = icmp ugt i64 %cusan_bound38, %cusan_sizeBound39, !dbg !507
  %cusan_accessOff41 = sub i64 %cusan_rawPtrInt19, %cusan_alignedPtrInt35, !dbg !507
  %cusan_isInvalidLeft42 = icmp slt i64 %cusan_accessOff41, 8, !dbg !507
  %cusan_isInvalid43 = or i1 %cusan_isInvalid40, %cusan_isInvalidLeft42, !dbg !507
  %cusan_isInvalidFinal44 = or i1 %cusan_isInvalid43, %cusan_isInvalidPtr18, !dbg !507
  %cusan_isInvalidOrEpoch45 = or i1 %cusan_isInvalidFinal44, %cusan_isEpochInvalidOrPtr29, !dbg !507
  br i1 %cusan_isInvalidOrEpoch45, label %cusan_warn46, label %mem.cont47, !dbg !507, !prof !19

mem.cont47:                                       ; preds = %cusan_warn46, %28
  store float 0.000000e+00, ptr %cusan_rawPtr20, align 4, !dbg !507, !tbaa !62, !cusan_instrumented !14
  br label %29, !dbg !508

29:                                               ; preds = %mem.cont47, %mem.cont16
  ret void, !dbg !509

cusan_warn:                                       ; preds = %2
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !493, !cusan_instrumented !14
  br label %mem.cont, !dbg !493

cusan_warn15:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !505, !cusan_instrumented !14
  br label %mem.cont16, !dbg !505

cusan_warn46:                                     ; preds = %28
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !507, !cusan_instrumented !14
  br label %mem.cont47, !dbg !507
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z26executeReLULayerCUDA_splitPfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !510 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !511
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !511
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !511
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !511
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !511
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !511
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !511
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !511
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !511
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !511
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !511
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !511
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !511
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !511
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !511
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !511
  %6 = add i32 %5, %4, !dbg !511
  %7 = add i32 %cusan_tid_x, %6, !dbg !511
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !511
  %9 = mul i32 %cusan_blk_z, %8, !dbg !511
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !511
  %11 = add i32 %10, %9, !dbg !511
  %12 = add i32 %cusan_blk_x, %11, !dbg !511
  %13 = mul i32 %12, %blockSize, !dbg !511
  %14 = add i32 %7, %13, !dbg !511
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !511
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !511
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !511
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !511
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !511
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !511
  %15 = add i64 %cusan_lowerV, 1, !dbg !511
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !511
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !511
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !511
  %cusan_isInvalid7 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !511
  br i1 %cusan_isInvalid7, label %cusan_warn, label %mem.cont, !dbg !511, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !511
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !511
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !511
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !511
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !513
  %18 = mul i32 %2, %17, !dbg !515
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !516
  %20 = mul i32 %2, %19, !dbg !518
  %21 = icmp slt i32 %18, %1, !dbg !519
  %22 = icmp slt i32 %20, %1
  %23 = and i1 %21, %22, !dbg !520
  br i1 %23, label %24, label %.loopexit, !dbg !520

24:                                               ; preds = %mem.cont
  %25 = add nsw i32 %18, %2
  %26 = icmp sgt i32 %2, 0, !dbg !521
  br i1 %26, label %27, label %.loopexit, !dbg !522

27:                                               ; preds = %24
  %28 = add nsw i32 %20, %2
  %29 = mul nsw i32 %1, %16
  br label %30, !dbg !522

30:                                               ; preds = %34, %27
  %31 = phi i32 [ %18, %27 ], [ %35, %34 ]
  %32 = add i32 %31, %29
  %33 = mul i32 %32, %1
  br label %37, !dbg !523

34:                                               ; preds = %45
  %35 = add nsw i32 %31, 1, !dbg !524
  %36 = icmp slt i32 %35, %25, !dbg !521
  br i1 %36, label %30, label %.loopexit.loopexit, !dbg !522, !llvm.loop !525

37:                                               ; preds = %45, %30
  %38 = phi i32 [ %20, %30 ], [ %46, %45 ]
  %39 = add nsw i32 %38, %33, !dbg !527
  %40 = sext i32 %39 to i64, !dbg !528
  %41 = getelementptr inbounds float, ptr %0, i64 %40, !dbg !528
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !528
  %cusan_gepPtrInt = ptrtoint ptr %41 to i64, !dbg !528
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !528
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !528
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !528
  %cusan_dynOff6 = add i64 %cusan_dynOff, 41, !dbg !528
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff6, !dbg !528
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !528
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !528
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !528
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !528
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !528
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !528
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !528
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !528
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !528
  %cusan_ptrInt = ptrtoint ptr %41 to i64, !dbg !528
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !528
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !528
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !528
  %cusan_isLocalShifted8 = lshr i64 %cusan_ptrInt, 48, !dbg !528
  %cusan_isLocal9 = and i64 %cusan_isLocalShifted8, 1, !dbg !528
  %cusan_dynOff10 = mul i64 %cusan_isLocal9, 8, !dbg !528
  %cusan_dynOff11 = add i64 %cusan_dynOff10, 41, !dbg !528
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !528
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !528
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !528
  %cusan_isLocali1 = trunc i64 %cusan_isLocal9 to i1, !dbg !528
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !528
  %cusan_tagPart12 = lshr i64 %cusan_ptrInt, %cusan_dynOff11, !dbg !528
  %cusan_tag13 = and i64 %cusan_tagPart12, 63, !dbg !528
  %cusan_alignMask = shl i64 8, %cusan_tag13, !dbg !528
  %cusan_alignMask14 = sub i64 %cusan_alignMask, 1, !dbg !528
  %cusan_alignMask15 = xor i64 %cusan_alignMask14, -1, !dbg !528
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask15, !dbg !528
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !528
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !528
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !528
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !528
  %cusan_isInvalid16 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !528
  %cusan_accessOff17 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !528
  %cusan_isInvalidLeft18 = icmp slt i64 %cusan_accessOff17, 8, !dbg !528
  %cusan_isInvalid19 = or i1 %cusan_isInvalid16, %cusan_isInvalidLeft18, !dbg !528
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid19, %cusan_isInvalidPtr, !dbg !528
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !528
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn20, label %mem.cont21, !dbg !528, !prof !19

mem.cont21:                                       ; preds = %cusan_warn20, %37
  %42 = load float, ptr %cusan_rawPtr, align 4, !dbg !528, !tbaa !62, !cusan_instrumented !14
  %43 = fcmp contract olt float %42, 0.000000e+00, !dbg !529
  br i1 %43, label %44, label %45, !dbg !529

44:                                               ; preds = %mem.cont21
  %cusan_ptrInt22 = ptrtoint ptr %cusan_newGEP to i64, !dbg !530
  %cusan_isInvalidPtr23 = icmp uge i64 %cusan_ptrInt22, -9223372036854775808, !dbg !530
  %cusan_rawPtrInt24 = and i64 %cusan_ptrInt22, -1152640029630136321, !dbg !530
  %cusan_rawPtr25 = inttoptr i64 %cusan_rawPtrInt24 to ptr, !dbg !530
  %cusan_isLocalShifted26 = lshr i64 %cusan_ptrInt22, 48, !dbg !530
  %cusan_isLocal27 = and i64 %cusan_isLocalShifted26, 1, !dbg !530
  %cusan_dynOff28 = mul i64 %cusan_isLocal27, 8, !dbg !530
  %cusan_dynOff29 = add i64 %cusan_dynOff28, 41, !dbg !530
  %cusan_ptrEpoch30 = lshr i64 %cusan_ptrInt22, 54, !dbg !530
  %cusan_ptrEpochCast31 = trunc i64 %cusan_ptrEpoch30 to i8, !dbg !530
  %cusan_isEpochInvalid32 = icmp ugt i8 %cusan_ptrEpochCast31, %cusan_epochRem, !dbg !530
  %cusan_isLocali133 = trunc i64 %cusan_isLocal27 to i1, !dbg !530
  %cusan_isEpochInvalidOrPtr34 = and i1 %cusan_isEpochInvalid32, %cusan_isLocali133, !dbg !530
  %cusan_tagPart35 = lshr i64 %cusan_ptrInt22, %cusan_dynOff29, !dbg !530
  %cusan_tag36 = and i64 %cusan_tagPart35, 63, !dbg !530
  %cusan_alignMask37 = shl i64 8, %cusan_tag36, !dbg !530
  %cusan_alignMask38 = sub i64 %cusan_alignMask37, 1, !dbg !530
  %cusan_alignMask39 = xor i64 %cusan_alignMask38, -1, !dbg !530
  %cusan_alignedPtrInt40 = and i64 %cusan_rawPtrInt24, %cusan_alignMask39, !dbg !530
  %cusan_alignedPtr41 = inttoptr i64 %cusan_alignedPtrInt40 to ptr, !dbg !530
  %cusan_exactSize42 = load i64, ptr %cusan_alignedPtr41, align 8, !dbg !530
  %cusan_bound43 = add i64 %cusan_rawPtrInt24, 4, !dbg !530
  %cusan_sizeBound44 = add i64 %cusan_alignedPtrInt40, %cusan_exactSize42, !dbg !530
  %cusan_isInvalid45 = icmp ugt i64 %cusan_bound43, %cusan_sizeBound44, !dbg !530
  %cusan_accessOff46 = sub i64 %cusan_rawPtrInt24, %cusan_alignedPtrInt40, !dbg !530
  %cusan_isInvalidLeft47 = icmp slt i64 %cusan_accessOff46, 8, !dbg !530
  %cusan_isInvalid48 = or i1 %cusan_isInvalid45, %cusan_isInvalidLeft47, !dbg !530
  %cusan_isInvalidFinal49 = or i1 %cusan_isInvalid48, %cusan_isInvalidPtr23, !dbg !530
  %cusan_isInvalidOrEpoch50 = or i1 %cusan_isInvalidFinal49, %cusan_isEpochInvalidOrPtr34, !dbg !530
  br i1 %cusan_isInvalidOrEpoch50, label %cusan_warn51, label %mem.cont52, !dbg !530, !prof !19

mem.cont52:                                       ; preds = %cusan_warn51, %44
  store float 0.000000e+00, ptr %cusan_rawPtr25, align 4, !dbg !530, !tbaa !62, !cusan_instrumented !14
  br label %45, !dbg !531

45:                                               ; preds = %mem.cont52, %mem.cont21
  %46 = add nsw i32 %38, 1, !dbg !532
  %47 = icmp slt i32 %46, %28, !dbg !533
  br i1 %47, label %37, label %34, !dbg !523, !llvm.loop !534

.loopexit.loopexit:                               ; preds = %34
  br label %.loopexit, !dbg !536

.loopexit:                                        ; preds = %.loopexit.loopexit, %24, %mem.cont
  ret void, !dbg !536

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !511, !cusan_instrumented !14
  br label %mem.cont, !dbg !511

cusan_warn20:                                     ; preds = %37
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !528, !cusan_instrumented !14
  br label %mem.cont21, !dbg !528

cusan_warn51:                                     ; preds = %44
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !530, !cusan_instrumented !14
  br label %mem.cont52, !dbg !530
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executeFCLayerCUDAPfS_S_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3) local_unnamed_addr #0 !dbg !537 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !538
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !538
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !538
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !538
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !538
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !538
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !538
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !538
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !538
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !538
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !538
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !538
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !538
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !538
  %5 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !538
  %6 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !538
  %7 = add i32 %6, %5, !dbg !538
  %8 = add i32 %cusan_tid_x, %7, !dbg !538
  %9 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !538
  %10 = mul i32 %cusan_blk_z, %9, !dbg !538
  %11 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !538
  %12 = add i32 %11, %10, !dbg !538
  %13 = add i32 %cusan_blk_x, %12, !dbg !538
  %14 = mul i32 %13, %blockSize, !dbg !538
  %15 = add i32 %8, %14, !dbg !538
  %cusan_epochIdx = urem i32 %15, 524288, !dbg !538
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !538
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !538
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !538
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !538
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !538
  %16 = add i64 %cusan_lowerV, 1, !dbg !538
  %cusan_isInvalidRight = icmp ugt i64 %16, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !538
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !538
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !538
  %cusan_isInvalid100 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !538
  br i1 %cusan_isInvalid100, label %cusan_warn, label %mem.cont, !dbg !538, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %4
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !538
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !538
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !538
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !538
  %18 = mul nsw i32 %3, %17, !dbg !540
  %19 = icmp sgt i32 %3, 0, !dbg !541
  br i1 %19, label %20, label %40, !dbg !542

20:                                               ; preds = %mem.cont
  %21 = and i32 %3, 1, !dbg !542
  %22 = icmp eq i32 %3, 1, !dbg !542
  br i1 %22, label %.loopexit, label %23, !dbg !542

23:                                               ; preds = %20
  %24 = and i32 %3, 2147483646, !dbg !542
  br label %44, !dbg !542

.loopexit.loopexit:                               ; preds = %mem.cont300
  %.lcssa = phi float [ %65, %mem.cont300 ], !dbg !543
  %25 = and i32 %3, 2147483646, !dbg !542
  br label %.loopexit, !dbg !542

.loopexit:                                        ; preds = %.loopexit.loopexit, %20
  %26 = phi float [ poison, %20 ], [ %.lcssa, %.loopexit.loopexit ]
  %27 = phi i32 [ 0, %20 ], [ %25, %.loopexit.loopexit ]
  %28 = phi float [ 0.000000e+00, %20 ], [ %.lcssa, %.loopexit.loopexit ]
  %29 = icmp eq i32 %21, 0, !dbg !542
  br i1 %29, label %40, label %30, !dbg !542

30:                                               ; preds = %.loopexit
  %31 = zext nneg i32 %27 to i64, !dbg !544
  %32 = getelementptr inbounds nuw float, ptr %0, i64 %31, !dbg !544
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !544
  %cusan_gepPtrInt = ptrtoint ptr %32 to i64, !dbg !544
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !544
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !544
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !544
  %cusan_dynOff3 = add i64 %cusan_dynOff, 41, !dbg !544
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff3, !dbg !544
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !544
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !544
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !544
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !544
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !544
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !544
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !544
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !544
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !544
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !544
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !544
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !544
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !544
  %cusan_isLocalShifted101 = lshr i64 %cusan_ptrInt, 48, !dbg !544
  %cusan_isLocal102 = and i64 %cusan_isLocalShifted101, 1, !dbg !544
  %cusan_dynOff103 = mul i64 %cusan_isLocal102, 8, !dbg !544
  %cusan_dynOff104 = add i64 %cusan_dynOff103, 41, !dbg !544
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !544
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !544
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !544
  %cusan_isLocali1 = trunc i64 %cusan_isLocal102 to i1, !dbg !544
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !544
  %cusan_tagPart105 = lshr i64 %cusan_ptrInt, %cusan_dynOff104, !dbg !544
  %cusan_tag106 = and i64 %cusan_tagPart105, 63, !dbg !544
  %cusan_alignMask = shl i64 8, %cusan_tag106, !dbg !544
  %cusan_alignMask107 = sub i64 %cusan_alignMask, 1, !dbg !544
  %cusan_alignMask108 = xor i64 %cusan_alignMask107, -1, !dbg !544
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask108, !dbg !544
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !544
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !544
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !544
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !544
  %cusan_isInvalid109 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !544
  %cusan_accessOff110 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !544
  %cusan_isInvalidLeft111 = icmp slt i64 %cusan_accessOff110, 8, !dbg !544
  %cusan_isInvalid112 = or i1 %cusan_isInvalid109, %cusan_isInvalidLeft111, !dbg !544
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid112, %cusan_isInvalidPtr, !dbg !544
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !544
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn113, label %mem.cont114, !dbg !544, !prof !19

mem.cont114:                                      ; preds = %cusan_warn113, %30
  %33 = load float, ptr %cusan_rawPtr, align 4, !dbg !544, !tbaa !62, !cusan_instrumented !14
  %34 = add nuw nsw i32 %27, %18, !dbg !545
  %35 = zext nneg i32 %34 to i64, !dbg !546
  %36 = getelementptr inbounds nuw float, ptr %1, i64 %35, !dbg !546
  %cusan_origPtrInt4 = ptrtoint ptr %1 to i64, !dbg !546
  %cusan_gepPtrInt5 = ptrtoint ptr %36 to i64, !dbg !546
  %cusan_isLocalShifted6 = lshr i64 %cusan_origPtrInt4, 48, !dbg !546
  %cusan_isLocal7 = and i64 %cusan_isLocalShifted6, 1, !dbg !546
  %cusan_dynOff8 = mul i64 %cusan_isLocal7, 8, !dbg !546
  %cusan_dynOff9 = add i64 %cusan_dynOff8, 41, !dbg !546
  %cusan_tagPart10 = lshr i64 %cusan_origPtrInt4, %cusan_dynOff9, !dbg !546
  %cusan_tag11 = and i64 %cusan_tagPart10, 63, !dbg !546
  %cusan_shiftBaseSize12 = add i64 %cusan_tag11, 3, !dbg !546
  %cusan_leastBits13 = xor i64 %cusan_origPtrInt4, %cusan_gepPtrInt5, !dbg !546
  %cusan_isInvalid14 = lshr i64 %cusan_leastBits13, %cusan_shiftBaseSize12, !dbg !546
  %cusan_isInvalidCmp15 = icmp ugt i64 %cusan_isInvalid14, 0, !dbg !546
  %cusan_isInvalidZExt16 = zext i1 %cusan_isInvalidCmp15 to i64, !dbg !546
  %cusan_isInvalidShifted17 = shl i64 %cusan_isInvalidZExt16, 63, !dbg !546
  %cusan_newGEPInt18 = or i64 %cusan_gepPtrInt5, %cusan_isInvalidShifted17, !dbg !546
  %cusan_newGEP19 = inttoptr i64 %cusan_newGEPInt18 to ptr, !dbg !546
  %cusan_ptrInt115 = ptrtoint ptr %cusan_newGEP19 to i64, !dbg !546
  %cusan_isInvalidPtr116 = icmp uge i64 %cusan_ptrInt115, -9223372036854775808, !dbg !546
  %cusan_rawPtrInt117 = and i64 %cusan_ptrInt115, -1152640029630136321, !dbg !546
  %cusan_rawPtr118 = inttoptr i64 %cusan_rawPtrInt117 to ptr, !dbg !546
  %cusan_isLocalShifted119 = lshr i64 %cusan_ptrInt115, 48, !dbg !546
  %cusan_isLocal120 = and i64 %cusan_isLocalShifted119, 1, !dbg !546
  %cusan_dynOff121 = mul i64 %cusan_isLocal120, 8, !dbg !546
  %cusan_dynOff122 = add i64 %cusan_dynOff121, 41, !dbg !546
  %cusan_ptrEpoch123 = lshr i64 %cusan_ptrInt115, 54, !dbg !546
  %cusan_ptrEpochCast124 = trunc i64 %cusan_ptrEpoch123 to i8, !dbg !546
  %cusan_isEpochInvalid125 = icmp ugt i8 %cusan_ptrEpochCast124, %cusan_epochRem, !dbg !546
  %cusan_isLocali1126 = trunc i64 %cusan_isLocal120 to i1, !dbg !546
  %cusan_isEpochInvalidOrPtr127 = and i1 %cusan_isEpochInvalid125, %cusan_isLocali1126, !dbg !546
  %cusan_tagPart128 = lshr i64 %cusan_ptrInt115, %cusan_dynOff122, !dbg !546
  %cusan_tag129 = and i64 %cusan_tagPart128, 63, !dbg !546
  %cusan_alignMask130 = shl i64 8, %cusan_tag129, !dbg !546
  %cusan_alignMask131 = sub i64 %cusan_alignMask130, 1, !dbg !546
  %cusan_alignMask132 = xor i64 %cusan_alignMask131, -1, !dbg !546
  %cusan_alignedPtrInt133 = and i64 %cusan_rawPtrInt117, %cusan_alignMask132, !dbg !546
  %cusan_alignedPtr134 = inttoptr i64 %cusan_alignedPtrInt133 to ptr, !dbg !546
  %cusan_exactSize135 = load i64, ptr %cusan_alignedPtr134, align 8, !dbg !546
  %cusan_bound136 = add i64 %cusan_rawPtrInt117, 4, !dbg !546
  %cusan_sizeBound137 = add i64 %cusan_alignedPtrInt133, %cusan_exactSize135, !dbg !546
  %cusan_isInvalid138 = icmp ugt i64 %cusan_bound136, %cusan_sizeBound137, !dbg !546
  %cusan_accessOff139 = sub i64 %cusan_rawPtrInt117, %cusan_alignedPtrInt133, !dbg !546
  %cusan_isInvalidLeft140 = icmp slt i64 %cusan_accessOff139, 8, !dbg !546
  %cusan_isInvalid141 = or i1 %cusan_isInvalid138, %cusan_isInvalidLeft140, !dbg !546
  %cusan_isInvalidFinal142 = or i1 %cusan_isInvalid141, %cusan_isInvalidPtr116, !dbg !546
  %cusan_isInvalidOrEpoch143 = or i1 %cusan_isInvalidFinal142, %cusan_isEpochInvalidOrPtr127, !dbg !546
  br i1 %cusan_isInvalidOrEpoch143, label %cusan_warn144, label %mem.cont145, !dbg !546, !prof !19

mem.cont145:                                      ; preds = %cusan_warn144, %mem.cont114
  %37 = load float, ptr %cusan_rawPtr118, align 4, !dbg !546, !tbaa !62, !cusan_instrumented !14
  %38 = fmul contract float %33, %37, !dbg !547
  %39 = fadd contract float %28, %38, !dbg !543
  br label %40, !dbg !548

40:                                               ; preds = %mem.cont145, %.loopexit, %mem.cont
  %41 = phi float [ 0.000000e+00, %mem.cont ], [ %26, %.loopexit ], [ %39, %mem.cont145 ], !dbg !549
  %42 = zext nneg i32 %17 to i64, !dbg !548
  %43 = getelementptr inbounds nuw float, ptr %2, i64 %42, !dbg !548
  %cusan_origPtrInt20 = ptrtoint ptr %2 to i64, !dbg !550
  %cusan_gepPtrInt21 = ptrtoint ptr %43 to i64, !dbg !550
  %cusan_isLocalShifted22 = lshr i64 %cusan_origPtrInt20, 48, !dbg !550
  %cusan_isLocal23 = and i64 %cusan_isLocalShifted22, 1, !dbg !550
  %cusan_dynOff24 = mul i64 %cusan_isLocal23, 8, !dbg !550
  %cusan_dynOff25 = add i64 %cusan_dynOff24, 41, !dbg !550
  %cusan_tagPart26 = lshr i64 %cusan_origPtrInt20, %cusan_dynOff25, !dbg !550
  %cusan_tag27 = and i64 %cusan_tagPart26, 63, !dbg !550
  %cusan_shiftBaseSize28 = add i64 %cusan_tag27, 3, !dbg !550
  %cusan_leastBits29 = xor i64 %cusan_origPtrInt20, %cusan_gepPtrInt21, !dbg !550
  %cusan_isInvalid30 = lshr i64 %cusan_leastBits29, %cusan_shiftBaseSize28, !dbg !550
  %cusan_isInvalidCmp31 = icmp ugt i64 %cusan_isInvalid30, 0, !dbg !550
  %cusan_isInvalidZExt32 = zext i1 %cusan_isInvalidCmp31 to i64, !dbg !550
  %cusan_isInvalidShifted33 = shl i64 %cusan_isInvalidZExt32, 63, !dbg !550
  %cusan_newGEPInt34 = or i64 %cusan_gepPtrInt21, %cusan_isInvalidShifted33, !dbg !550
  %cusan_newGEP35 = inttoptr i64 %cusan_newGEPInt34 to ptr, !dbg !550
  %cusan_ptrInt146 = ptrtoint ptr %cusan_newGEP35 to i64, !dbg !550
  %cusan_isInvalidPtr147 = icmp uge i64 %cusan_ptrInt146, -9223372036854775808, !dbg !550
  %cusan_rawPtrInt148 = and i64 %cusan_ptrInt146, -1152640029630136321, !dbg !550
  %cusan_rawPtr149 = inttoptr i64 %cusan_rawPtrInt148 to ptr, !dbg !550
  %cusan_isLocalShifted150 = lshr i64 %cusan_ptrInt146, 48, !dbg !550
  %cusan_isLocal151 = and i64 %cusan_isLocalShifted150, 1, !dbg !550
  %cusan_dynOff152 = mul i64 %cusan_isLocal151, 8, !dbg !550
  %cusan_dynOff153 = add i64 %cusan_dynOff152, 41, !dbg !550
  %cusan_ptrEpoch154 = lshr i64 %cusan_ptrInt146, 54, !dbg !550
  %cusan_ptrEpochCast155 = trunc i64 %cusan_ptrEpoch154 to i8, !dbg !550
  %cusan_isEpochInvalid156 = icmp ugt i8 %cusan_ptrEpochCast155, %cusan_epochRem, !dbg !550
  %cusan_isLocali1157 = trunc i64 %cusan_isLocal151 to i1, !dbg !550
  %cusan_isEpochInvalidOrPtr158 = and i1 %cusan_isEpochInvalid156, %cusan_isLocali1157, !dbg !550
  %cusan_tagPart159 = lshr i64 %cusan_ptrInt146, %cusan_dynOff153, !dbg !550
  %cusan_tag160 = and i64 %cusan_tagPart159, 63, !dbg !550
  %cusan_alignMask161 = shl i64 8, %cusan_tag160, !dbg !550
  %cusan_alignMask162 = sub i64 %cusan_alignMask161, 1, !dbg !550
  %cusan_alignMask163 = xor i64 %cusan_alignMask162, -1, !dbg !550
  %cusan_alignedPtrInt164 = and i64 %cusan_rawPtrInt148, %cusan_alignMask163, !dbg !550
  %cusan_alignedPtr165 = inttoptr i64 %cusan_alignedPtrInt164 to ptr, !dbg !550
  %cusan_exactSize166 = load i64, ptr %cusan_alignedPtr165, align 8, !dbg !550
  %cusan_bound167 = add i64 %cusan_rawPtrInt148, 4, !dbg !550
  %cusan_sizeBound168 = add i64 %cusan_alignedPtrInt164, %cusan_exactSize166, !dbg !550
  %cusan_isInvalid169 = icmp ugt i64 %cusan_bound167, %cusan_sizeBound168, !dbg !550
  %cusan_accessOff170 = sub i64 %cusan_rawPtrInt148, %cusan_alignedPtrInt164, !dbg !550
  %cusan_isInvalidLeft171 = icmp slt i64 %cusan_accessOff170, 8, !dbg !550
  %cusan_isInvalid172 = or i1 %cusan_isInvalid169, %cusan_isInvalidLeft171, !dbg !550
  %cusan_isInvalidFinal173 = or i1 %cusan_isInvalid172, %cusan_isInvalidPtr147, !dbg !550
  %cusan_isInvalidOrEpoch174 = or i1 %cusan_isInvalidFinal173, %cusan_isEpochInvalidOrPtr158, !dbg !550
  br i1 %cusan_isInvalidOrEpoch174, label %cusan_warn175, label %mem.cont176, !dbg !550, !prof !19

mem.cont176:                                      ; preds = %cusan_warn175, %40
  store float %41, ptr %cusan_rawPtr149, align 4, !dbg !550, !tbaa !62, !cusan_instrumented !14
  ret void, !dbg !551

44:                                               ; preds = %mem.cont300, %23
  %45 = phi i32 [ 0, %23 ], [ %66, %mem.cont300 ]
  %46 = phi float [ 0.000000e+00, %23 ], [ %65, %mem.cont300 ]
  %47 = zext nneg i32 %45 to i64, !dbg !544
  %48 = getelementptr inbounds nuw float, ptr %0, i64 %47, !dbg !544
  %cusan_origPtrInt36 = ptrtoint ptr %0 to i64, !dbg !544
  %cusan_gepPtrInt37 = ptrtoint ptr %48 to i64, !dbg !544
  %cusan_isLocalShifted38 = lshr i64 %cusan_origPtrInt36, 48, !dbg !544
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !544
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !544
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !544
  %cusan_tagPart42 = lshr i64 %cusan_origPtrInt36, %cusan_dynOff41, !dbg !544
  %cusan_tag43 = and i64 %cusan_tagPart42, 63, !dbg !544
  %cusan_shiftBaseSize44 = add i64 %cusan_tag43, 3, !dbg !544
  %cusan_leastBits45 = xor i64 %cusan_origPtrInt36, %cusan_gepPtrInt37, !dbg !544
  %cusan_isInvalid46 = lshr i64 %cusan_leastBits45, %cusan_shiftBaseSize44, !dbg !544
  %cusan_isInvalidCmp47 = icmp ugt i64 %cusan_isInvalid46, 0, !dbg !544
  %cusan_isInvalidZExt48 = zext i1 %cusan_isInvalidCmp47 to i64, !dbg !544
  %cusan_isInvalidShifted49 = shl i64 %cusan_isInvalidZExt48, 63, !dbg !544
  %cusan_newGEPInt50 = or i64 %cusan_gepPtrInt37, %cusan_isInvalidShifted49, !dbg !544
  %cusan_newGEP51 = inttoptr i64 %cusan_newGEPInt50 to ptr, !dbg !544
  %cusan_ptrInt177 = ptrtoint ptr %cusan_newGEP51 to i64, !dbg !544
  %cusan_isInvalidPtr178 = icmp uge i64 %cusan_ptrInt177, -9223372036854775808, !dbg !544
  %cusan_rawPtrInt179 = and i64 %cusan_ptrInt177, -1152640029630136321, !dbg !544
  %cusan_rawPtr180 = inttoptr i64 %cusan_rawPtrInt179 to ptr, !dbg !544
  %cusan_isLocalShifted181 = lshr i64 %cusan_ptrInt177, 48, !dbg !544
  %cusan_isLocal182 = and i64 %cusan_isLocalShifted181, 1, !dbg !544
  %cusan_dynOff183 = mul i64 %cusan_isLocal182, 8, !dbg !544
  %cusan_dynOff184 = add i64 %cusan_dynOff183, 41, !dbg !544
  %cusan_ptrEpoch185 = lshr i64 %cusan_ptrInt177, 54, !dbg !544
  %cusan_ptrEpochCast186 = trunc i64 %cusan_ptrEpoch185 to i8, !dbg !544
  %cusan_isEpochInvalid187 = icmp ugt i8 %cusan_ptrEpochCast186, %cusan_epochRem, !dbg !544
  %cusan_isLocali1188 = trunc i64 %cusan_isLocal182 to i1, !dbg !544
  %cusan_isEpochInvalidOrPtr189 = and i1 %cusan_isEpochInvalid187, %cusan_isLocali1188, !dbg !544
  %cusan_tagPart190 = lshr i64 %cusan_ptrInt177, %cusan_dynOff184, !dbg !544
  %cusan_tag191 = and i64 %cusan_tagPart190, 63, !dbg !544
  %cusan_alignMask192 = shl i64 8, %cusan_tag191, !dbg !544
  %cusan_alignMask193 = sub i64 %cusan_alignMask192, 1, !dbg !544
  %cusan_alignMask194 = xor i64 %cusan_alignMask193, -1, !dbg !544
  %cusan_alignedPtrInt195 = and i64 %cusan_rawPtrInt179, %cusan_alignMask194, !dbg !544
  %cusan_alignedPtr196 = inttoptr i64 %cusan_alignedPtrInt195 to ptr, !dbg !544
  %cusan_exactSize197 = load i64, ptr %cusan_alignedPtr196, align 8, !dbg !544
  %cusan_bound198 = add i64 %cusan_rawPtrInt179, 4, !dbg !544
  %cusan_sizeBound199 = add i64 %cusan_alignedPtrInt195, %cusan_exactSize197, !dbg !544
  %cusan_isInvalid200 = icmp ugt i64 %cusan_bound198, %cusan_sizeBound199, !dbg !544
  %cusan_accessOff201 = sub i64 %cusan_rawPtrInt179, %cusan_alignedPtrInt195, !dbg !544
  %cusan_isInvalidLeft202 = icmp slt i64 %cusan_accessOff201, 8, !dbg !544
  %cusan_isInvalid203 = or i1 %cusan_isInvalid200, %cusan_isInvalidLeft202, !dbg !544
  %cusan_isInvalidFinal204 = or i1 %cusan_isInvalid203, %cusan_isInvalidPtr178, !dbg !544
  %cusan_isInvalidOrEpoch205 = or i1 %cusan_isInvalidFinal204, %cusan_isEpochInvalidOrPtr189, !dbg !544
  br i1 %cusan_isInvalidOrEpoch205, label %cusan_warn206, label %mem.cont207, !dbg !544, !prof !19

mem.cont207:                                      ; preds = %cusan_warn206, %44
  %49 = load float, ptr %cusan_rawPtr180, align 4, !dbg !544, !tbaa !62, !cusan_instrumented !14
  %50 = add nuw nsw i32 %45, %18, !dbg !545
  %51 = zext nneg i32 %50 to i64, !dbg !546
  %52 = getelementptr inbounds nuw float, ptr %1, i64 %51, !dbg !546
  %cusan_origPtrInt52 = ptrtoint ptr %1 to i64, !dbg !546
  %cusan_gepPtrInt53 = ptrtoint ptr %52 to i64, !dbg !546
  %cusan_isLocalShifted54 = lshr i64 %cusan_origPtrInt52, 48, !dbg !546
  %cusan_isLocal55 = and i64 %cusan_isLocalShifted54, 1, !dbg !546
  %cusan_dynOff56 = mul i64 %cusan_isLocal55, 8, !dbg !546
  %cusan_dynOff57 = add i64 %cusan_dynOff56, 41, !dbg !546
  %cusan_tagPart58 = lshr i64 %cusan_origPtrInt52, %cusan_dynOff57, !dbg !546
  %cusan_tag59 = and i64 %cusan_tagPart58, 63, !dbg !546
  %cusan_shiftBaseSize60 = add i64 %cusan_tag59, 3, !dbg !546
  %cusan_leastBits61 = xor i64 %cusan_origPtrInt52, %cusan_gepPtrInt53, !dbg !546
  %cusan_isInvalid62 = lshr i64 %cusan_leastBits61, %cusan_shiftBaseSize60, !dbg !546
  %cusan_isInvalidCmp63 = icmp ugt i64 %cusan_isInvalid62, 0, !dbg !546
  %cusan_isInvalidZExt64 = zext i1 %cusan_isInvalidCmp63 to i64, !dbg !546
  %cusan_isInvalidShifted65 = shl i64 %cusan_isInvalidZExt64, 63, !dbg !546
  %cusan_newGEPInt66 = or i64 %cusan_gepPtrInt53, %cusan_isInvalidShifted65, !dbg !546
  %cusan_newGEP67 = inttoptr i64 %cusan_newGEPInt66 to ptr, !dbg !546
  %cusan_ptrInt208 = ptrtoint ptr %cusan_newGEP67 to i64, !dbg !546
  %cusan_isInvalidPtr209 = icmp uge i64 %cusan_ptrInt208, -9223372036854775808, !dbg !546
  %cusan_rawPtrInt210 = and i64 %cusan_ptrInt208, -1152640029630136321, !dbg !546
  %cusan_rawPtr211 = inttoptr i64 %cusan_rawPtrInt210 to ptr, !dbg !546
  %cusan_isLocalShifted212 = lshr i64 %cusan_ptrInt208, 48, !dbg !546
  %cusan_isLocal213 = and i64 %cusan_isLocalShifted212, 1, !dbg !546
  %cusan_dynOff214 = mul i64 %cusan_isLocal213, 8, !dbg !546
  %cusan_dynOff215 = add i64 %cusan_dynOff214, 41, !dbg !546
  %cusan_ptrEpoch216 = lshr i64 %cusan_ptrInt208, 54, !dbg !546
  %cusan_ptrEpochCast217 = trunc i64 %cusan_ptrEpoch216 to i8, !dbg !546
  %cusan_isEpochInvalid218 = icmp ugt i8 %cusan_ptrEpochCast217, %cusan_epochRem, !dbg !546
  %cusan_isLocali1219 = trunc i64 %cusan_isLocal213 to i1, !dbg !546
  %cusan_isEpochInvalidOrPtr220 = and i1 %cusan_isEpochInvalid218, %cusan_isLocali1219, !dbg !546
  %cusan_tagPart221 = lshr i64 %cusan_ptrInt208, %cusan_dynOff215, !dbg !546
  %cusan_tag222 = and i64 %cusan_tagPart221, 63, !dbg !546
  %cusan_alignMask223 = shl i64 8, %cusan_tag222, !dbg !546
  %cusan_alignMask224 = sub i64 %cusan_alignMask223, 1, !dbg !546
  %cusan_alignMask225 = xor i64 %cusan_alignMask224, -1, !dbg !546
  %cusan_alignedPtrInt226 = and i64 %cusan_rawPtrInt210, %cusan_alignMask225, !dbg !546
  %cusan_alignedPtr227 = inttoptr i64 %cusan_alignedPtrInt226 to ptr, !dbg !546
  %cusan_exactSize228 = load i64, ptr %cusan_alignedPtr227, align 8, !dbg !546
  %cusan_bound229 = add i64 %cusan_rawPtrInt210, 4, !dbg !546
  %cusan_sizeBound230 = add i64 %cusan_alignedPtrInt226, %cusan_exactSize228, !dbg !546
  %cusan_isInvalid231 = icmp ugt i64 %cusan_bound229, %cusan_sizeBound230, !dbg !546
  %cusan_accessOff232 = sub i64 %cusan_rawPtrInt210, %cusan_alignedPtrInt226, !dbg !546
  %cusan_isInvalidLeft233 = icmp slt i64 %cusan_accessOff232, 8, !dbg !546
  %cusan_isInvalid234 = or i1 %cusan_isInvalid231, %cusan_isInvalidLeft233, !dbg !546
  %cusan_isInvalidFinal235 = or i1 %cusan_isInvalid234, %cusan_isInvalidPtr209, !dbg !546
  %cusan_isInvalidOrEpoch236 = or i1 %cusan_isInvalidFinal235, %cusan_isEpochInvalidOrPtr220, !dbg !546
  br i1 %cusan_isInvalidOrEpoch236, label %cusan_warn237, label %mem.cont238, !dbg !546, !prof !19

mem.cont238:                                      ; preds = %cusan_warn237, %mem.cont207
  %53 = load float, ptr %cusan_rawPtr211, align 4, !dbg !546, !tbaa !62, !cusan_instrumented !14
  %54 = fmul contract float %49, %53, !dbg !547
  %55 = fadd contract float %46, %54, !dbg !543
  %56 = or disjoint i32 %45, 1, !dbg !552
  %57 = zext nneg i32 %56 to i64, !dbg !544
  %58 = getelementptr inbounds nuw float, ptr %0, i64 %57, !dbg !544
  %cusan_origPtrInt68 = ptrtoint ptr %0 to i64, !dbg !544
  %cusan_gepPtrInt69 = ptrtoint ptr %58 to i64, !dbg !544
  %cusan_isLocalShifted70 = lshr i64 %cusan_origPtrInt68, 48, !dbg !544
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !544
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !544
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !544
  %cusan_tagPart74 = lshr i64 %cusan_origPtrInt68, %cusan_dynOff73, !dbg !544
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !544
  %cusan_shiftBaseSize76 = add i64 %cusan_tag75, 3, !dbg !544
  %cusan_leastBits77 = xor i64 %cusan_origPtrInt68, %cusan_gepPtrInt69, !dbg !544
  %cusan_isInvalid78 = lshr i64 %cusan_leastBits77, %cusan_shiftBaseSize76, !dbg !544
  %cusan_isInvalidCmp79 = icmp ugt i64 %cusan_isInvalid78, 0, !dbg !544
  %cusan_isInvalidZExt80 = zext i1 %cusan_isInvalidCmp79 to i64, !dbg !544
  %cusan_isInvalidShifted81 = shl i64 %cusan_isInvalidZExt80, 63, !dbg !544
  %cusan_newGEPInt82 = or i64 %cusan_gepPtrInt69, %cusan_isInvalidShifted81, !dbg !544
  %cusan_newGEP83 = inttoptr i64 %cusan_newGEPInt82 to ptr, !dbg !544
  %cusan_ptrInt239 = ptrtoint ptr %cusan_newGEP83 to i64, !dbg !544
  %cusan_isInvalidPtr240 = icmp uge i64 %cusan_ptrInt239, -9223372036854775808, !dbg !544
  %cusan_rawPtrInt241 = and i64 %cusan_ptrInt239, -1152640029630136321, !dbg !544
  %cusan_rawPtr242 = inttoptr i64 %cusan_rawPtrInt241 to ptr, !dbg !544
  %cusan_isLocalShifted243 = lshr i64 %cusan_ptrInt239, 48, !dbg !544
  %cusan_isLocal244 = and i64 %cusan_isLocalShifted243, 1, !dbg !544
  %cusan_dynOff245 = mul i64 %cusan_isLocal244, 8, !dbg !544
  %cusan_dynOff246 = add i64 %cusan_dynOff245, 41, !dbg !544
  %cusan_ptrEpoch247 = lshr i64 %cusan_ptrInt239, 54, !dbg !544
  %cusan_ptrEpochCast248 = trunc i64 %cusan_ptrEpoch247 to i8, !dbg !544
  %cusan_isEpochInvalid249 = icmp ugt i8 %cusan_ptrEpochCast248, %cusan_epochRem, !dbg !544
  %cusan_isLocali1250 = trunc i64 %cusan_isLocal244 to i1, !dbg !544
  %cusan_isEpochInvalidOrPtr251 = and i1 %cusan_isEpochInvalid249, %cusan_isLocali1250, !dbg !544
  %cusan_tagPart252 = lshr i64 %cusan_ptrInt239, %cusan_dynOff246, !dbg !544
  %cusan_tag253 = and i64 %cusan_tagPart252, 63, !dbg !544
  %cusan_alignMask254 = shl i64 8, %cusan_tag253, !dbg !544
  %cusan_alignMask255 = sub i64 %cusan_alignMask254, 1, !dbg !544
  %cusan_alignMask256 = xor i64 %cusan_alignMask255, -1, !dbg !544
  %cusan_alignedPtrInt257 = and i64 %cusan_rawPtrInt241, %cusan_alignMask256, !dbg !544
  %cusan_alignedPtr258 = inttoptr i64 %cusan_alignedPtrInt257 to ptr, !dbg !544
  %cusan_exactSize259 = load i64, ptr %cusan_alignedPtr258, align 8, !dbg !544
  %cusan_bound260 = add i64 %cusan_rawPtrInt241, 4, !dbg !544
  %cusan_sizeBound261 = add i64 %cusan_alignedPtrInt257, %cusan_exactSize259, !dbg !544
  %cusan_isInvalid262 = icmp ugt i64 %cusan_bound260, %cusan_sizeBound261, !dbg !544
  %cusan_accessOff263 = sub i64 %cusan_rawPtrInt241, %cusan_alignedPtrInt257, !dbg !544
  %cusan_isInvalidLeft264 = icmp slt i64 %cusan_accessOff263, 8, !dbg !544
  %cusan_isInvalid265 = or i1 %cusan_isInvalid262, %cusan_isInvalidLeft264, !dbg !544
  %cusan_isInvalidFinal266 = or i1 %cusan_isInvalid265, %cusan_isInvalidPtr240, !dbg !544
  %cusan_isInvalidOrEpoch267 = or i1 %cusan_isInvalidFinal266, %cusan_isEpochInvalidOrPtr251, !dbg !544
  br i1 %cusan_isInvalidOrEpoch267, label %cusan_warn268, label %mem.cont269, !dbg !544, !prof !19

mem.cont269:                                      ; preds = %cusan_warn268, %mem.cont238
  %59 = load float, ptr %cusan_rawPtr242, align 4, !dbg !544, !tbaa !62, !cusan_instrumented !14
  %60 = add nuw nsw i32 %56, %18, !dbg !545
  %61 = zext nneg i32 %60 to i64, !dbg !546
  %62 = getelementptr inbounds nuw float, ptr %1, i64 %61, !dbg !546
  %cusan_origPtrInt84 = ptrtoint ptr %1 to i64, !dbg !546
  %cusan_gepPtrInt85 = ptrtoint ptr %62 to i64, !dbg !546
  %cusan_isLocalShifted86 = lshr i64 %cusan_origPtrInt84, 48, !dbg !546
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !546
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !546
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !546
  %cusan_tagPart90 = lshr i64 %cusan_origPtrInt84, %cusan_dynOff89, !dbg !546
  %cusan_tag91 = and i64 %cusan_tagPart90, 63, !dbg !546
  %cusan_shiftBaseSize92 = add i64 %cusan_tag91, 3, !dbg !546
  %cusan_leastBits93 = xor i64 %cusan_origPtrInt84, %cusan_gepPtrInt85, !dbg !546
  %cusan_isInvalid94 = lshr i64 %cusan_leastBits93, %cusan_shiftBaseSize92, !dbg !546
  %cusan_isInvalidCmp95 = icmp ugt i64 %cusan_isInvalid94, 0, !dbg !546
  %cusan_isInvalidZExt96 = zext i1 %cusan_isInvalidCmp95 to i64, !dbg !546
  %cusan_isInvalidShifted97 = shl i64 %cusan_isInvalidZExt96, 63, !dbg !546
  %cusan_newGEPInt98 = or i64 %cusan_gepPtrInt85, %cusan_isInvalidShifted97, !dbg !546
  %cusan_newGEP99 = inttoptr i64 %cusan_newGEPInt98 to ptr, !dbg !546
  %cusan_ptrInt270 = ptrtoint ptr %cusan_newGEP99 to i64, !dbg !546
  %cusan_isInvalidPtr271 = icmp uge i64 %cusan_ptrInt270, -9223372036854775808, !dbg !546
  %cusan_rawPtrInt272 = and i64 %cusan_ptrInt270, -1152640029630136321, !dbg !546
  %cusan_rawPtr273 = inttoptr i64 %cusan_rawPtrInt272 to ptr, !dbg !546
  %cusan_isLocalShifted274 = lshr i64 %cusan_ptrInt270, 48, !dbg !546
  %cusan_isLocal275 = and i64 %cusan_isLocalShifted274, 1, !dbg !546
  %cusan_dynOff276 = mul i64 %cusan_isLocal275, 8, !dbg !546
  %cusan_dynOff277 = add i64 %cusan_dynOff276, 41, !dbg !546
  %cusan_ptrEpoch278 = lshr i64 %cusan_ptrInt270, 54, !dbg !546
  %cusan_ptrEpochCast279 = trunc i64 %cusan_ptrEpoch278 to i8, !dbg !546
  %cusan_isEpochInvalid280 = icmp ugt i8 %cusan_ptrEpochCast279, %cusan_epochRem, !dbg !546
  %cusan_isLocali1281 = trunc i64 %cusan_isLocal275 to i1, !dbg !546
  %cusan_isEpochInvalidOrPtr282 = and i1 %cusan_isEpochInvalid280, %cusan_isLocali1281, !dbg !546
  %cusan_tagPart283 = lshr i64 %cusan_ptrInt270, %cusan_dynOff277, !dbg !546
  %cusan_tag284 = and i64 %cusan_tagPart283, 63, !dbg !546
  %cusan_alignMask285 = shl i64 8, %cusan_tag284, !dbg !546
  %cusan_alignMask286 = sub i64 %cusan_alignMask285, 1, !dbg !546
  %cusan_alignMask287 = xor i64 %cusan_alignMask286, -1, !dbg !546
  %cusan_alignedPtrInt288 = and i64 %cusan_rawPtrInt272, %cusan_alignMask287, !dbg !546
  %cusan_alignedPtr289 = inttoptr i64 %cusan_alignedPtrInt288 to ptr, !dbg !546
  %cusan_exactSize290 = load i64, ptr %cusan_alignedPtr289, align 8, !dbg !546
  %cusan_bound291 = add i64 %cusan_rawPtrInt272, 4, !dbg !546
  %cusan_sizeBound292 = add i64 %cusan_alignedPtrInt288, %cusan_exactSize290, !dbg !546
  %cusan_isInvalid293 = icmp ugt i64 %cusan_bound291, %cusan_sizeBound292, !dbg !546
  %cusan_accessOff294 = sub i64 %cusan_rawPtrInt272, %cusan_alignedPtrInt288, !dbg !546
  %cusan_isInvalidLeft295 = icmp slt i64 %cusan_accessOff294, 8, !dbg !546
  %cusan_isInvalid296 = or i1 %cusan_isInvalid293, %cusan_isInvalidLeft295, !dbg !546
  %cusan_isInvalidFinal297 = or i1 %cusan_isInvalid296, %cusan_isInvalidPtr271, !dbg !546
  %cusan_isInvalidOrEpoch298 = or i1 %cusan_isInvalidFinal297, %cusan_isEpochInvalidOrPtr282, !dbg !546
  br i1 %cusan_isInvalidOrEpoch298, label %cusan_warn299, label %mem.cont300, !dbg !546, !prof !19

mem.cont300:                                      ; preds = %cusan_warn299, %mem.cont269
  %63 = load float, ptr %cusan_rawPtr273, align 4, !dbg !546, !tbaa !62, !cusan_instrumented !14
  %64 = fmul contract float %59, %63, !dbg !547
  %65 = fadd contract float %55, %64, !dbg !543
  %66 = add nuw i32 %45, 2, !dbg !552
  %67 = icmp eq i32 %66, %24, !dbg !542
  br i1 %67, label %.loopexit.loopexit, label %44, !dbg !542, !llvm.loop !553

cusan_warn:                                       ; preds = %4
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !538, !cusan_instrumented !14
  br label %mem.cont, !dbg !538

cusan_warn113:                                    ; preds = %30
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !544, !cusan_instrumented !14
  br label %mem.cont114, !dbg !544

cusan_warn144:                                    ; preds = %mem.cont114
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !546, !cusan_instrumented !14
  br label %mem.cont145, !dbg !546

cusan_warn175:                                    ; preds = %40
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !550, !cusan_instrumented !14
  br label %mem.cont176, !dbg !550

cusan_warn206:                                    ; preds = %44
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !544, !cusan_instrumented !14
  br label %mem.cont207, !dbg !544

cusan_warn237:                                    ; preds = %mem.cont207
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !546, !cusan_instrumented !14
  br label %mem.cont238, !dbg !546

cusan_warn268:                                    ; preds = %mem.cont238
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !544, !cusan_instrumented !14
  br label %mem.cont269, !dbg !544

cusan_warn299:                                    ; preds = %mem.cont269
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !546, !cusan_instrumented !14
  br label %mem.cont300, !dbg !546
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #3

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
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #5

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
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #5

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { alwaysinline }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "resnet_host.cu", directory: "/home/john/nvidia/Tango/GPU/ResNet")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "executeFirstLayerCUDA", scope: !12, file: !12, line: 427, type: !13, scopeLine: 428, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "./rn_kernel.cu", directory: "/home/john/nvidia/Tango/GPU/ResNet")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 430, column: 15, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 431, column: 17, scope: !11)
!23 = !DILocation(line: 431, column: 29, scope: !11)
!24 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 432, column: 17, scope: !11)
!27 = !DILocation(line: 432, column: 29, scope: !11)
!28 = !DILocation(line: 439, column: 29, scope: !11)
!29 = !DILocation(line: 439, column: 41, scope: !11)
!30 = !DILocation(line: 442, column: 31, scope: !11)
!31 = !DILocation(line: 442, column: 4, scope: !11)
!32 = !DILocation(line: 445, column: 24, scope: !11)
!33 = !DILocation(line: 445, column: 38, scope: !11)
!34 = !DILocation(line: 445, column: 44, scope: !11)
!35 = !DILocation(line: 446, column: 17, scope: !11)
!36 = !DILocation(line: 447, column: 5, scope: !11)
!37 = !DILocation(line: 442, column: 54, scope: !11)
!38 = distinct !{!38, !31, !39, !40}
!39 = !DILocation(line: 496, column: 4, scope: !11)
!40 = !{!"llvm.loop.mustprogress"}
!41 = !DILocation(line: 449, column: 23, scope: !11)
!42 = !DILocation(line: 449, column: 37, scope: !11)
!43 = !DILocation(line: 449, column: 17, scope: !11)
!44 = !DILocation(line: 450, column: 15, scope: !11)
!45 = !DILocation(line: 463, column: 30, scope: !11)
!46 = !DILocation(line: 470, column: 15, scope: !11)
!47 = !DILocation(line: 472, column: 34, scope: !11)
!48 = !DILocation(line: 472, column: 25, scope: !11)
!49 = !DILocation(line: 473, column: 6, scope: !11)
!50 = !DILocation(line: 0, scope: !11)
!51 = !DILocation(line: 475, column: 13, scope: !11)
!52 = !DILocation(line: 477, column: 37, scope: !11)
!53 = !DILocation(line: 477, column: 26, scope: !11)
!54 = !DILocation(line: 478, column: 6, scope: !11)
!55 = !DILocation(line: 480, column: 23, scope: !11)
!56 = !DILocation(line: 480, column: 6, scope: !11)
!57 = !DILocation(line: 482, column: 7, scope: !11)
!58 = !DILocation(line: 489, column: 68, scope: !11)
!59 = !DILocation(line: 452, column: 14, scope: !11)
!60 = !DILocation(line: 489, column: 6, scope: !11)
!61 = !DILocation(line: 489, column: 75, scope: !11)
!62 = !{!63, !63, i64 0}
!63 = !{!"float", !64, i64 0}
!64 = !{!"omnipotent char", !65, i64 0}
!65 = !{!"Simple C++ TBAA"}
!66 = !DILocation(line: 447, column: 55, scope: !11)
!67 = !DILocation(line: 447, column: 32, scope: !11)
!68 = distinct !{!68, !36, !69, !40}
!69 = !DILocation(line: 495, column: 5, scope: !11)
!70 = !DILocation(line: 480, column: 33, scope: !11)
!71 = distinct !{!71, !56, !72, !40}
!72 = !DILocation(line: 488, column: 6, scope: !11)
!73 = !DILocation(line: 484, column: 61, scope: !11)
!74 = !DILocation(line: 484, column: 76, scope: !11)
!75 = !DILocation(line: 484, column: 28, scope: !11)
!76 = !DILocation(line: 484, column: 155, scope: !11)
!77 = !DILocation(line: 484, column: 94, scope: !11)
!78 = !DILocation(line: 484, column: 92, scope: !11)
!79 = !DILocation(line: 485, column: 65, scope: !11)
!80 = !DILocation(line: 485, column: 13, scope: !11)
!81 = !DILocation(line: 485, column: 145, scope: !11)
!82 = !DILocation(line: 485, column: 80, scope: !11)
!83 = !DILocation(line: 485, column: 78, scope: !11)
!84 = !DILocation(line: 485, column: 10, scope: !11)
!85 = !DILocation(line: 486, column: 65, scope: !11)
!86 = !DILocation(line: 486, column: 13, scope: !11)
!87 = !DILocation(line: 486, column: 146, scope: !11)
!88 = !DILocation(line: 486, column: 80, scope: !11)
!89 = !DILocation(line: 486, column: 78, scope: !11)
!90 = !DILocation(line: 486, column: 10, scope: !11)
!91 = !DILocation(line: 484, column: 16, scope: !11)
!92 = !DILocation(line: 482, column: 34, scope: !11)
!93 = !DILocation(line: 482, column: 24, scope: !11)
!94 = distinct !{!94, !57, !95, !40}
!95 = !DILocation(line: 487, column: 7, scope: !11)
!96 = !DILocation(line: 499, column: 1, scope: !11)
!97 = distinct !DISubprogram(name: "poolingAverageCUDA", scope: !12, file: !12, line: 500, type: !13, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!98 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !99)
!99 = distinct !DILocation(line: 506, column: 16, scope: !97)
!100 = !DILocation(line: 519, column: 23, scope: !97)
!101 = !DILocation(line: 519, column: 6, scope: !97)
!102 = !DILocation(line: 510, column: 63, scope: !97)
!103 = !DILocation(line: 517, column: 50, scope: !97)
!104 = !DILocation(line: 510, column: 68, scope: !97)
!105 = !DILocation(line: 511, column: 17, scope: !97)
!106 = !DILocation(line: 521, column: 7, scope: !97)
!107 = !DILocation(line: 527, column: 43, scope: !97)
!108 = !DILocation(line: 502, column: 8, scope: !97)
!109 = !DILocation(line: 527, column: 37, scope: !97)
!110 = !DILocation(line: 527, column: 36, scope: !97)
!111 = !DILocation(line: 527, column: 6, scope: !97)
!112 = !DILocation(line: 527, column: 30, scope: !97)
!113 = !DILocation(line: 536, column: 1, scope: !97)
!114 = !DILocation(line: 523, column: 78, scope: !97)
!115 = !DILocation(line: 523, column: 15, scope: !97)
!116 = !DILocation(line: 523, column: 12, scope: !97)
!117 = !DILocation(line: 521, column: 34, scope: !97)
!118 = distinct !{!118, !119}
!119 = !{!"llvm.loop.unroll.disable"}
!120 = !DILocation(line: 519, column: 33, scope: !97)
!121 = distinct !{!121, !101, !122, !40}
!122 = !DILocation(line: 526, column: 6, scope: !97)
!123 = distinct !{!123, !106, !124, !40}
!124 = !DILocation(line: 525, column: 7, scope: !97)
!125 = distinct !DISubprogram(name: "executepoolingCuda", scope: !12, file: !12, line: 538, type: !13, scopeLine: 539, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!126 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !127)
!127 = distinct !DILocation(line: 542, column: 22, scope: !125)
!128 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !129)
!129 = distinct !DILocation(line: 543, column: 17, scope: !125)
!130 = !DILocation(line: 543, column: 29, scope: !125)
!131 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !132)
!132 = distinct !DILocation(line: 544, column: 17, scope: !125)
!133 = !DILocation(line: 544, column: 29, scope: !125)
!134 = !DILocation(line: 548, column: 15, scope: !125)
!135 = !DILocation(line: 548, column: 24, scope: !125)
!136 = !DILocation(line: 550, column: 32, scope: !125)
!137 = !DILocation(line: 550, column: 4, scope: !125)
!138 = !DILocation(line: 552, column: 49, scope: !125)
!139 = !DILocation(line: 552, column: 63, scope: !125)
!140 = !DILocation(line: 552, column: 68, scope: !125)
!141 = !DILocation(line: 553, column: 17, scope: !125)
!142 = !DILocation(line: 555, column: 5, scope: !125)
!143 = !DILocation(line: 550, column: 54, scope: !125)
!144 = distinct !{!144, !137, !145, !40}
!145 = !DILocation(line: 596, column: 4, scope: !125)
!146 = !DILocation(line: 558, column: 18, scope: !125)
!147 = !DILocation(line: 558, column: 32, scope: !125)
!148 = !DILocation(line: 559, column: 50, scope: !125)
!149 = !DILocation(line: 561, column: 13, scope: !125)
!150 = !DILocation(line: 571, column: 48, scope: !125)
!151 = !DILocation(line: 577, column: 48, scope: !125)
!152 = !DILocation(line: 579, column: 32, scope: !125)
!153 = !DILocation(line: 579, column: 21, scope: !125)
!154 = !DILocation(line: 582, column: 6, scope: !125)
!155 = !DILocation(line: 0, scope: !125)
!156 = !DILocation(line: 583, column: 23, scope: !125)
!157 = !DILocation(line: 583, column: 6, scope: !125)
!158 = !DILocation(line: 585, column: 7, scope: !125)
!159 = !DILocation(line: 593, column: 56, scope: !125)
!160 = !DILocation(line: 540, column: 8, scope: !125)
!161 = !DILocation(line: 593, column: 6, scope: !125)
!162 = !DILocation(line: 593, column: 63, scope: !125)
!163 = !DILocation(line: 555, column: 57, scope: !125)
!164 = !DILocation(line: 555, column: 33, scope: !125)
!165 = distinct !{!165, !142, !166, !40}
!166 = !DILocation(line: 595, column: 5, scope: !125)
!167 = !DILocation(line: 587, column: 82, scope: !125)
!168 = !DILocation(line: 587, column: 19, scope: !125)
!169 = !DILocation(line: 587, column: 15, scope: !125)
!170 = !DILocation(line: 585, column: 34, scope: !125)
!171 = distinct !{!171, !119}
!172 = !DILocation(line: 583, column: 33, scope: !125)
!173 = distinct !{!173, !157, !174, !40}
!174 = !DILocation(line: 592, column: 6, scope: !125)
!175 = distinct !{!175, !158, !176, !40}
!176 = !DILocation(line: 591, column: 7, scope: !125)
!177 = !DILocation(line: 599, column: 1, scope: !125)
!178 = distinct !DISubprogram(name: "execute3DconvolutionCuda_split", scope: !12, file: !12, line: 601, type: !13, scopeLine: 602, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!179 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !180)
!180 = distinct !DILocation(line: 607, column: 32, scope: !178)
!181 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !182)
!182 = distinct !DILocation(line: 608, column: 18, scope: !178)
!183 = !DILocation(line: 608, column: 29, scope: !178)
!184 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !185)
!185 = distinct !DILocation(line: 609, column: 18, scope: !178)
!186 = !DILocation(line: 609, column: 29, scope: !178)
!187 = !DILocation(line: 610, column: 15, scope: !178)
!188 = !DILocation(line: 610, column: 20, scope: !178)
!189 = !DILocation(line: 613, column: 31, scope: !178)
!190 = !DILocation(line: 613, column: 4, scope: !178)
!191 = !DILocation(line: 616, column: 21, scope: !178)
!192 = !DILocation(line: 616, column: 35, scope: !178)
!193 = !DILocation(line: 616, column: 41, scope: !178)
!194 = !DILocation(line: 617, column: 17, scope: !178)
!195 = !DILocation(line: 619, column: 5, scope: !178)
!196 = !DILocation(line: 613, column: 57, scope: !178)
!197 = distinct !{!197, !190, !198, !40}
!198 = !DILocation(line: 666, column: 4, scope: !178)
!199 = !DILocation(line: 621, column: 19, scope: !178)
!200 = !DILocation(line: 621, column: 33, scope: !178)
!201 = !DILocation(line: 622, column: 15, scope: !178)
!202 = !DILocation(line: 634, column: 30, scope: !178)
!203 = !DILocation(line: 641, column: 28, scope: !178)
!204 = !DILocation(line: 646, column: 28, scope: !178)
!205 = !DILocation(line: 648, column: 33, scope: !178)
!206 = !DILocation(line: 648, column: 22, scope: !178)
!207 = !DILocation(line: 649, column: 6, scope: !178)
!208 = !DILocation(line: 0, scope: !178)
!209 = !DILocation(line: 651, column: 6, scope: !178)
!210 = !DILocation(line: 653, column: 7, scope: !178)
!211 = !DILocation(line: 661, column: 15, scope: !178)
!212 = !DILocation(line: 603, column: 8, scope: !178)
!213 = !DILocation(line: 661, column: 19, scope: !178)
!214 = !DILocation(line: 655, column: 8, scope: !178)
!215 = !DILocation(line: 651, column: 55, scope: !178)
!216 = !DILocation(line: 651, column: 34, scope: !178)
!217 = distinct !{!217, !209, !218, !40}
!218 = !DILocation(line: 660, column: 6, scope: !178)
!219 = !DILocation(line: 657, column: 84, scope: !178)
!220 = !DILocation(line: 657, column: 22, scope: !178)
!221 = !DILocation(line: 657, column: 203, scope: !178)
!222 = !DILocation(line: 657, column: 99, scope: !178)
!223 = !DILocation(line: 657, column: 97, scope: !178)
!224 = !DILocation(line: 657, column: 17, scope: !178)
!225 = !DILocation(line: 653, column: 34, scope: !178)
!226 = !DILocation(line: 653, column: 23, scope: !178)
!227 = distinct !{!227, !210, !228, !40}
!228 = !DILocation(line: 659, column: 7, scope: !178)
!229 = !DILocation(line: 655, column: 35, scope: !178)
!230 = distinct !{!230, !214, !231, !40}
!231 = !DILocation(line: 658, column: 8, scope: !178)
!232 = !DILocation(line: 662, column: 55, scope: !178)
!233 = !DILocation(line: 662, column: 7, scope: !178)
!234 = !DILocation(line: 619, column: 56, scope: !178)
!235 = !DILocation(line: 619, column: 32, scope: !178)
!236 = distinct !{!236, !195, !237, !40}
!237 = !DILocation(line: 665, column: 5, scope: !178)
!238 = !DILocation(line: 670, column: 1, scope: !178)
!239 = distinct !DISubprogram(name: "execute3DconvolutionCuda", scope: !12, file: !12, line: 671, type: !13, scopeLine: 672, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!240 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !241)
!241 = distinct !DILocation(line: 677, column: 30, scope: !239)
!242 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !243)
!243 = distinct !DILocation(line: 681, column: 35, scope: !239)
!244 = !DILocation(line: 685, column: 21, scope: !239)
!245 = !DILocation(line: 685, column: 35, scope: !239)
!246 = !DILocation(line: 685, column: 41, scope: !239)
!247 = !DILocation(line: 686, column: 17, scope: !239)
!248 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !249)
!249 = distinct !DILocation(line: 688, column: 15, scope: !239)
!250 = !DILocation(line: 691, column: 19, scope: !239)
!251 = !DILocation(line: 691, column: 33, scope: !239)
!252 = !DILocation(line: 692, column: 15, scope: !239)
!253 = !DILocation(line: 698, column: 26, scope: !239)
!254 = !DILocation(line: 704, column: 30, scope: !239)
!255 = !DILocation(line: 711, column: 38, scope: !239)
!256 = !DILocation(line: 711, column: 28, scope: !239)
!257 = !DILocation(line: 716, column: 28, scope: !239)
!258 = !DILocation(line: 718, column: 33, scope: !239)
!259 = !DILocation(line: 718, column: 22, scope: !239)
!260 = !DILocation(line: 719, column: 6, scope: !239)
!261 = !DILocation(line: 0, scope: !239)
!262 = !DILocation(line: 721, column: 34, scope: !239)
!263 = !DILocation(line: 721, column: 6, scope: !239)
!264 = !DILocation(line: 723, column: 7, scope: !239)
!265 = !DILocation(line: 731, column: 15, scope: !239)
!266 = !DILocation(line: 673, column: 8, scope: !239)
!267 = !DILocation(line: 731, column: 19, scope: !239)
!268 = !DILocation(line: 725, column: 8, scope: !239)
!269 = !DILocation(line: 721, column: 55, scope: !239)
!270 = distinct !{!270, !263, !271, !40}
!271 = !DILocation(line: 730, column: 6, scope: !239)
!272 = !DILocation(line: 727, column: 84, scope: !239)
!273 = !DILocation(line: 727, column: 22, scope: !239)
!274 = !DILocation(line: 727, column: 203, scope: !239)
!275 = !DILocation(line: 727, column: 99, scope: !239)
!276 = !DILocation(line: 727, column: 97, scope: !239)
!277 = !DILocation(line: 727, column: 17, scope: !239)
!278 = !DILocation(line: 723, column: 34, scope: !239)
!279 = !DILocation(line: 723, column: 23, scope: !239)
!280 = distinct !{!280, !264, !281, !40}
!281 = !DILocation(line: 729, column: 7, scope: !239)
!282 = !DILocation(line: 725, column: 35, scope: !239)
!283 = distinct !{!283, !268, !284, !40}
!284 = !DILocation(line: 728, column: 8, scope: !239)
!285 = !DILocation(line: 732, column: 55, scope: !239)
!286 = !DILocation(line: 732, column: 7, scope: !239)
!287 = !DILocation(line: 738, column: 1, scope: !239)
!288 = distinct !DISubprogram(name: "execute3Dconvolutiongroup2Cuda", scope: !12, file: !12, line: 739, type: !13, scopeLine: 740, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!289 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !290)
!290 = distinct !DILocation(line: 746, column: 17, scope: !288)
!291 = !DILocation(line: 746, column: 28, scope: !288)
!292 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !293)
!293 = distinct !DILocation(line: 750, column: 43, scope: !288)
!294 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !295)
!295 = distinct !DILocation(line: 756, column: 16, scope: !288)
!296 = !DILocation(line: 759, column: 14, scope: !288)
!297 = !DILocation(line: 765, column: 15, scope: !288)
!298 = !DILocation(line: 771, column: 15, scope: !288)
!299 = !DILocation(line: 780, column: 20, scope: !288)
!300 = !DILocation(line: 780, column: 14, scope: !288)
!301 = !DILocation(line: 782, column: 45, scope: !288)
!302 = !DILocation(line: 782, column: 7, scope: !288)
!303 = !DILocation(line: 777, column: 20, scope: !288)
!304 = !DILocation(line: 777, column: 14, scope: !288)
!305 = !DILocation(line: 754, column: 13, scope: !288)
!306 = !DILocation(line: 784, column: 8, scope: !288)
!307 = !DILocation(line: 792, column: 18, scope: !288)
!308 = !DILocation(line: 741, column: 8, scope: !288)
!309 = !DILocation(line: 792, column: 15, scope: !288)
!310 = !DILocation(line: 793, column: 18, scope: !288)
!311 = !DILocation(line: 795, column: 32, scope: !288)
!312 = !DILocation(line: 795, column: 39, scope: !288)
!313 = !DILocation(line: 795, column: 48, scope: !288)
!314 = !DILocation(line: 795, column: 7, scope: !288)
!315 = !DILocation(line: 795, column: 55, scope: !288)
!316 = !DILocation(line: 802, column: 1, scope: !288)
!317 = !DILocation(line: 786, column: 9, scope: !288)
!318 = !DILocation(line: 782, column: 73, scope: !288)
!319 = distinct !{!319, !302, !320, !40}
!320 = !DILocation(line: 791, column: 7, scope: !288)
!321 = !DILocation(line: 788, column: 77, scope: !288)
!322 = !DILocation(line: 788, column: 24, scope: !288)
!323 = !DILocation(line: 788, column: 208, scope: !288)
!324 = !DILocation(line: 788, column: 92, scope: !288)
!325 = !DILocation(line: 788, column: 90, scope: !288)
!326 = !DILocation(line: 788, column: 18, scope: !288)
!327 = !DILocation(line: 784, column: 35, scope: !288)
!328 = !DILocation(line: 0, scope: !288)
!329 = !DILocation(line: 784, column: 24, scope: !288)
!330 = distinct !{!330, !306, !331, !40}
!331 = !DILocation(line: 790, column: 8, scope: !288)
!332 = !DILocation(line: 786, column: 36, scope: !288)
!333 = distinct !{!333, !317, !334, !40}
!334 = !DILocation(line: 789, column: 9, scope: !288)
!335 = distinct !DISubprogram(name: "executeBnNormLayerCUDA", scope: !12, file: !12, line: 803, type: !13, scopeLine: 804, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!336 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !337)
!337 = distinct !DILocation(line: 805, column: 25, scope: !335)
!338 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !339)
!339 = distinct !DILocation(line: 808, column: 28, scope: !335)
!340 = !DILocation(line: 79, column: 3, scope: !341, inlinedAt: !342)
!341 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!342 = distinct !DILocation(line: 808, column: 42, scope: !335)
!343 = !DILocation(line: 808, column: 40, scope: !335)
!344 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !345)
!345 = distinct !DILocation(line: 808, column: 55, scope: !335)
!346 = !DILocation(line: 808, column: 53, scope: !335)
!347 = !DILocation(line: 811, column: 63, scope: !335)
!348 = !DILocation(line: 811, column: 71, scope: !335)
!349 = !DILocation(line: 811, column: 43, scope: !335)
!350 = !DILocation(line: 811, column: 78, scope: !335)
!351 = !DILocation(line: 811, column: 76, scope: !335)
!352 = !DILocation(line: 811, column: 42, scope: !335)
!353 = !DILocation(line: 811, column: 98, scope: !335)
!354 = !DILocation(line: 811, column: 110, scope: !335)
!355 = !DILocation(line: 317, column: 45, scope: !356, inlinedAt: !358)
!356 = distinct !DISubprogram(name: "sqrt", scope: !357, file: !357, line: 317, type: !13, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!357 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!358 = distinct !DILocation(line: 811, column: 93, scope: !335)
!359 = !DILocation(line: 811, column: 91, scope: !335)
!360 = !DILocation(line: 811, column: 40, scope: !335)
!361 = !DILocation(line: 814, column: 1, scope: !335)
!362 = distinct !DISubprogram(name: "executeBnNormLayerCUDA_split", scope: !12, file: !12, line: 815, type: !13, scopeLine: 816, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!363 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !364)
!364 = distinct !DILocation(line: 817, column: 25, scope: !362)
!365 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !366)
!366 = distinct !DILocation(line: 818, column: 20, scope: !362)
!367 = !DILocation(line: 818, column: 32, scope: !362)
!368 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !369)
!369 = distinct !DILocation(line: 819, column: 20, scope: !362)
!370 = !DILocation(line: 819, column: 32, scope: !362)
!371 = !DILocation(line: 820, column: 17, scope: !362)
!372 = !DILocation(line: 820, column: 26, scope: !362)
!373 = !DILocation(line: 822, column: 33, scope: !362)
!374 = !DILocation(line: 822, column: 6, scope: !362)
!375 = !DILocation(line: 824, column: 7, scope: !362)
!376 = !DILocation(line: 822, column: 59, scope: !362)
!377 = distinct !{!377, !374, !378, !40}
!378 = !DILocation(line: 831, column: 6, scope: !362)
!379 = !DILocation(line: 827, column: 115, scope: !362)
!380 = !DILocation(line: 827, column: 67, scope: !362)
!381 = !DILocation(line: 827, column: 124, scope: !362)
!382 = !DILocation(line: 827, column: 122, scope: !362)
!383 = !DILocation(line: 827, column: 66, scope: !362)
!384 = !DILocation(line: 827, column: 144, scope: !362)
!385 = !DILocation(line: 827, column: 156, scope: !362)
!386 = !DILocation(line: 317, column: 45, scope: !356, inlinedAt: !387)
!387 = distinct !DILocation(line: 827, column: 139, scope: !362)
!388 = !DILocation(line: 827, column: 137, scope: !362)
!389 = !DILocation(line: 827, column: 64, scope: !362)
!390 = !DILocation(line: 824, column: 58, scope: !362)
!391 = !DILocation(line: 824, column: 34, scope: !362)
!392 = distinct !{!392, !375, !393, !40}
!393 = !DILocation(line: 830, column: 7, scope: !362)
!394 = !DILocation(line: 833, column: 1, scope: !362)
!395 = distinct !DISubprogram(name: "executeScaleLayerCUDA", scope: !12, file: !12, line: 836, type: !13, scopeLine: 837, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!396 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !397)
!397 = distinct !DILocation(line: 839, column: 15, scope: !395)
!398 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !399)
!399 = distinct !DILocation(line: 842, column: 11, scope: !395)
!400 = !DILocation(line: 79, column: 3, scope: !341, inlinedAt: !401)
!401 = distinct !DILocation(line: 842, column: 25, scope: !395)
!402 = !DILocation(line: 842, column: 23, scope: !395)
!403 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !404)
!404 = distinct !DILocation(line: 842, column: 38, scope: !395)
!405 = !DILocation(line: 842, column: 36, scope: !395)
!406 = !DILocation(line: 846, column: 61, scope: !395)
!407 = !DILocation(line: 846, column: 69, scope: !395)
!408 = !DILocation(line: 846, column: 41, scope: !395)
!409 = !DILocation(line: 846, column: 76, scope: !395)
!410 = !DILocation(line: 846, column: 74, scope: !395)
!411 = !DILocation(line: 846, column: 93, scope: !395)
!412 = !DILocation(line: 846, column: 91, scope: !395)
!413 = !DILocation(line: 846, column: 38, scope: !395)
!414 = !DILocation(line: 850, column: 1, scope: !395)
!415 = distinct !DISubprogram(name: "executeScaleLayerCUDA_split", scope: !12, file: !12, line: 851, type: !13, scopeLine: 852, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!416 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !417)
!417 = distinct !DILocation(line: 854, column: 15, scope: !415)
!418 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !419)
!419 = distinct !DILocation(line: 855, column: 17, scope: !415)
!420 = !DILocation(line: 855, column: 29, scope: !415)
!421 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !422)
!422 = distinct !DILocation(line: 856, column: 17, scope: !415)
!423 = !DILocation(line: 856, column: 29, scope: !415)
!424 = !DILocation(line: 857, column: 14, scope: !415)
!425 = !DILocation(line: 857, column: 23, scope: !415)
!426 = !DILocation(line: 859, column: 30, scope: !415)
!427 = !DILocation(line: 859, column: 3, scope: !415)
!428 = !DILocation(line: 861, column: 4, scope: !415)
!429 = !DILocation(line: 859, column: 56, scope: !415)
!430 = distinct !{!430, !427, !431, !40}
!431 = !DILocation(line: 868, column: 3, scope: !415)
!432 = !DILocation(line: 865, column: 113, scope: !415)
!433 = !DILocation(line: 865, column: 65, scope: !415)
!434 = !DILocation(line: 865, column: 123, scope: !415)
!435 = !DILocation(line: 865, column: 121, scope: !415)
!436 = !DILocation(line: 865, column: 140, scope: !415)
!437 = !DILocation(line: 865, column: 138, scope: !415)
!438 = !DILocation(line: 865, column: 62, scope: !415)
!439 = !DILocation(line: 861, column: 54, scope: !415)
!440 = !DILocation(line: 861, column: 31, scope: !415)
!441 = distinct !{!441, !428, !442, !40}
!442 = !DILocation(line: 867, column: 4, scope: !415)
!443 = !DILocation(line: 871, column: 1, scope: !415)
!444 = distinct !DISubprogram(name: "executeEltWiseLayerCUDA", scope: !12, file: !12, line: 873, type: !13, scopeLine: 874, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!445 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !446)
!446 = distinct !DILocation(line: 876, column: 10, scope: !444)
!447 = !DILocation(line: 79, column: 3, scope: !341, inlinedAt: !448)
!448 = distinct !DILocation(line: 876, column: 23, scope: !444)
!449 = !DILocation(line: 80, column: 3, scope: !450, inlinedAt: !451)
!450 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 80, type: !13, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!451 = distinct !DILocation(line: 876, column: 36, scope: !444)
!452 = !DILocation(line: 876, column: 34, scope: !444)
!453 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !454)
!454 = distinct !DILocation(line: 876, column: 49, scope: !444)
!455 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !456)
!456 = distinct !DILocation(line: 876, column: 76, scope: !444)
!457 = !DILocation(line: 876, column: 74, scope: !444)
!458 = !DILocation(line: 879, column: 26, scope: !444)
!459 = !DILocation(line: 879, column: 46, scope: !444)
!460 = !DILocation(line: 879, column: 44, scope: !444)
!461 = !DILocation(line: 879, column: 3, scope: !444)
!462 = !DILocation(line: 879, column: 24, scope: !444)
!463 = !DILocation(line: 881, column: 1, scope: !444)
!464 = distinct !DISubprogram(name: "executeEltWiseLayerCUDA_split", scope: !12, file: !12, line: 882, type: !13, scopeLine: 883, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!465 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !466)
!466 = distinct !DILocation(line: 884, column: 15, scope: !464)
!467 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !468)
!468 = distinct !DILocation(line: 885, column: 17, scope: !464)
!469 = !DILocation(line: 885, column: 29, scope: !464)
!470 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !471)
!471 = distinct !DILocation(line: 886, column: 17, scope: !464)
!472 = !DILocation(line: 886, column: 29, scope: !464)
!473 = !DILocation(line: 887, column: 14, scope: !464)
!474 = !DILocation(line: 887, column: 23, scope: !464)
!475 = !DILocation(line: 889, column: 30, scope: !464)
!476 = !DILocation(line: 889, column: 3, scope: !464)
!477 = !DILocation(line: 891, column: 4, scope: !464)
!478 = !DILocation(line: 889, column: 56, scope: !464)
!479 = distinct !{!479, !476, !480, !40}
!480 = !DILocation(line: 897, column: 3, scope: !464)
!481 = !DILocation(line: 894, column: 116, scope: !464)
!482 = !DILocation(line: 894, column: 67, scope: !464)
!483 = !DILocation(line: 894, column: 125, scope: !464)
!484 = !DILocation(line: 894, column: 123, scope: !464)
!485 = !DILocation(line: 894, column: 6, scope: !464)
!486 = !DILocation(line: 894, column: 65, scope: !464)
!487 = !DILocation(line: 891, column: 55, scope: !464)
!488 = !DILocation(line: 891, column: 31, scope: !464)
!489 = distinct !{!489, !477, !490, !40}
!490 = !DILocation(line: 896, column: 4, scope: !464)
!491 = !DILocation(line: 899, column: 1, scope: !464)
!492 = distinct !DISubprogram(name: "executeReLULayerCUDA", scope: !12, file: !12, line: 900, type: !13, scopeLine: 901, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!493 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !494)
!494 = distinct !DILocation(line: 903, column: 10, scope: !492)
!495 = !DILocation(line: 79, column: 3, scope: !341, inlinedAt: !496)
!496 = distinct !DILocation(line: 903, column: 23, scope: !492)
!497 = !DILocation(line: 80, column: 3, scope: !450, inlinedAt: !498)
!498 = distinct !DILocation(line: 903, column: 36, scope: !492)
!499 = !DILocation(line: 903, column: 34, scope: !492)
!500 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !501)
!501 = distinct !DILocation(line: 903, column: 49, scope: !492)
!502 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !503)
!503 = distinct !DILocation(line: 903, column: 76, scope: !492)
!504 = !DILocation(line: 903, column: 74, scope: !492)
!505 = !DILocation(line: 905, column: 6, scope: !492)
!506 = !DILocation(line: 905, column: 23, scope: !492)
!507 = !DILocation(line: 906, column: 21, scope: !492)
!508 = !DILocation(line: 906, column: 4, scope: !492)
!509 = !DILocation(line: 909, column: 1, scope: !492)
!510 = distinct !DISubprogram(name: "executeReLULayerCUDA_split", scope: !12, file: !12, line: 911, type: !13, scopeLine: 912, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!511 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !512)
!512 = distinct !DILocation(line: 913, column: 22, scope: !510)
!513 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !514)
!514 = distinct !DILocation(line: 914, column: 17, scope: !510)
!515 = !DILocation(line: 914, column: 29, scope: !510)
!516 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !517)
!517 = distinct !DILocation(line: 915, column: 17, scope: !510)
!518 = !DILocation(line: 915, column: 29, scope: !510)
!519 = !DILocation(line: 916, column: 14, scope: !510)
!520 = !DILocation(line: 916, column: 23, scope: !510)
!521 = !DILocation(line: 918, column: 30, scope: !510)
!522 = !DILocation(line: 918, column: 3, scope: !510)
!523 = !DILocation(line: 920, column: 4, scope: !510)
!524 = !DILocation(line: 918, column: 56, scope: !510)
!525 = distinct !{!525, !522, !526, !40}
!526 = !DILocation(line: 927, column: 3, scope: !510)
!527 = !DILocation(line: 923, column: 57, scope: !510)
!528 = !DILocation(line: 923, column: 9, scope: !510)
!529 = !DILocation(line: 923, column: 64, scope: !510)
!530 = !DILocation(line: 924, column: 62, scope: !510)
!531 = !DILocation(line: 924, column: 7, scope: !510)
!532 = !DILocation(line: 920, column: 55, scope: !510)
!533 = !DILocation(line: 920, column: 31, scope: !510)
!534 = distinct !{!534, !523, !535, !40}
!535 = !DILocation(line: 926, column: 4, scope: !510)
!536 = !DILocation(line: 929, column: 1, scope: !510)
!537 = distinct !DISubprogram(name: "executeFCLayerCUDA", scope: !12, file: !12, line: 932, type: !13, scopeLine: 933, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!538 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !539)
!539 = distinct !DILocation(line: 935, column: 19, scope: !537)
!540 = !DILocation(line: 936, column: 20, scope: !537)
!541 = !DILocation(line: 939, column: 22, scope: !537)
!542 = !DILocation(line: 939, column: 3, scope: !537)
!543 = !DILocation(line: 941, column: 30, scope: !537)
!544 = !DILocation(line: 941, column: 33, scope: !537)
!545 = !DILocation(line: 941, column: 83, scope: !537)
!546 = !DILocation(line: 941, column: 59, scope: !537)
!547 = !DILocation(line: 941, column: 57, scope: !537)
!548 = !DILocation(line: 943, column: 3, scope: !537)
!549 = !DILocation(line: 0, scope: !537)
!550 = !DILocation(line: 943, column: 29, scope: !537)
!551 = !DILocation(line: 948, column: 1, scope: !537)
!552 = !DILocation(line: 939, column: 33, scope: !537)
!553 = distinct !{!553, !542, !554, !40}
!554 = !DILocation(line: 942, column: 3, scope: !537)
