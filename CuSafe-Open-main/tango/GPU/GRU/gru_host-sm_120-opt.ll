; ModuleID = './gru_host-sm_120.ll'
source_filename = "gru_host.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate = internal unnamed_addr addrspace(3) global [100 x float] undef, align 4, !dbg !0
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent mustprogress noinline nounwind optnone
define dso_local noundef float @_Z12hard_sigmoidf(float noundef %0) local_unnamed_addr #0 !dbg !1091 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y()
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z()
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x()
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y()
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z()
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x()
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y()
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z()
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x()
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y()
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z()
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z
  %2 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %3 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %4 = add i32 %3, %2
  %5 = add i32 %cusan_tid_x, %4
  %6 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %7 = mul i32 %cusan_blk_z, %6
  %8 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %9 = add i32 %8, %7
  %10 = add i32 %cusan_blk_x, %9
  %11 = mul i32 %10, %blockSize
  %12 = add i32 %5, %11
  %cusan_epochIdx = urem i32 %12, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64
  %13 = add i64 %cusan_lowerV, 1
  %cusan_isInvalidRight = icmp ugt i64 %13, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288)
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64)
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0
  %cusan_isInvalid = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft
  br i1 %cusan_isInvalid, label %cusan_warn, label %mem.cont, !prof !1092

mem.cont:                                         ; preds = %cusan_warn, %1
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %14 = alloca [12 x i8], align 16
  store i64 12, ptr %14, align 8, !cusan_inserted !317
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt = ptrtoint ptr %14 to i64
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr
  %15 = alloca [12 x i8], align 16
  store i64 12, ptr %15, align 8, !cusan_inserted !317
  %cusan_allocaTagInt1 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt2 = ptrtoint ptr %15 to i64
  %cusan_allocaShiftedPtrInt3 = add i64 %cusan_allocaPtrInt2, 8
  %cusan_allocaShiftedPtr4 = inttoptr i64 %cusan_allocaShiftedPtrInt3 to ptr
  %cusan_allocaTaggedShiftedInt5 = or i64 %cusan_allocaShiftedPtrInt3, %cusan_allocaTagInt1
  %cusan_allocaTaggedShiftedPtr6 = inttoptr i64 %cusan_allocaTaggedShiftedInt5 to ptr
  %cusan_ptrInt = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr
  %cusan_isLocalShifted = lshr i64 %cusan_ptrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff7 = add i64 %cusan_dynOff, 41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem
  %cusan_isLocali1 = trunc i64 %cusan_isLocal to i1
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1
  %cusan_tagPart = lshr i64 %cusan_ptrInt, %cusan_dynOff7
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_alignMask = shl i64 8, %cusan_tag
  %cusan_alignMask8 = sub i64 %cusan_alignMask, 1
  %cusan_alignMask9 = xor i64 %cusan_alignMask8, -1
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask9
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8
  %cusan_bound = add i64 %cusan_rawPtrInt, 4
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid10 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff11 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft12 = icmp slt i64 %cusan_accessOff11, 8
  %cusan_isInvalid13 = or i1 %cusan_isInvalid10, %cusan_isInvalidLeft12
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid13, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn14, label %mem.cont15, !prof !1092

mem.cont15:                                       ; preds = %cusan_warn14, %mem.cont
  store float %0, ptr %cusan_rawPtr, align 4, !origUse1 !1093, !cusan_instrumented !317
    #dbg_declare(ptr %15, !1094, !DIExpression(), !1095)
  %cusan_ptrInt16 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64, !dbg !1096
  %cusan_isInvalidPtr17 = icmp uge i64 %cusan_ptrInt16, -9223372036854775808, !dbg !1096
  %cusan_rawPtrInt18 = and i64 %cusan_ptrInt16, -1152640029630136321, !dbg !1096
  %cusan_rawPtr19 = inttoptr i64 %cusan_rawPtrInt18 to ptr, !dbg !1096
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt16, 48, !dbg !1096
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !1096
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !1096
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !1096
  %cusan_ptrEpoch24 = lshr i64 %cusan_ptrInt16, 54, !dbg !1096
  %cusan_ptrEpochCast25 = trunc i64 %cusan_ptrEpoch24 to i8, !dbg !1096
  %cusan_isEpochInvalid26 = icmp ugt i8 %cusan_ptrEpochCast25, %cusan_epochRem, !dbg !1096
  %cusan_isLocali127 = trunc i64 %cusan_isLocal21 to i1, !dbg !1096
  %cusan_isEpochInvalidOrPtr28 = and i1 %cusan_isEpochInvalid26, %cusan_isLocali127, !dbg !1096
  %cusan_tagPart29 = lshr i64 %cusan_ptrInt16, %cusan_dynOff23, !dbg !1096
  %cusan_tag30 = and i64 %cusan_tagPart29, 63, !dbg !1096
  %cusan_alignMask31 = shl i64 8, %cusan_tag30, !dbg !1096
  %cusan_alignMask32 = sub i64 %cusan_alignMask31, 1, !dbg !1096
  %cusan_alignMask33 = xor i64 %cusan_alignMask32, -1, !dbg !1096
  %cusan_alignedPtrInt34 = and i64 %cusan_rawPtrInt18, %cusan_alignMask33, !dbg !1096
  %cusan_alignedPtr35 = inttoptr i64 %cusan_alignedPtrInt34 to ptr, !dbg !1096
  %cusan_exactSize36 = load i64, ptr %cusan_alignedPtr35, align 8, !dbg !1096
  %cusan_bound37 = add i64 %cusan_rawPtrInt18, 4, !dbg !1096
  %cusan_sizeBound38 = add i64 %cusan_alignedPtrInt34, %cusan_exactSize36, !dbg !1096
  %cusan_isInvalid39 = icmp ugt i64 %cusan_bound37, %cusan_sizeBound38, !dbg !1096
  %cusan_accessOff40 = sub i64 %cusan_rawPtrInt18, %cusan_alignedPtrInt34, !dbg !1096
  %cusan_isInvalidLeft41 = icmp slt i64 %cusan_accessOff40, 8, !dbg !1096
  %cusan_isInvalid42 = or i1 %cusan_isInvalid39, %cusan_isInvalidLeft41, !dbg !1096
  %cusan_isInvalidFinal43 = or i1 %cusan_isInvalid42, %cusan_isInvalidPtr17, !dbg !1096
  %cusan_isInvalidOrEpoch44 = or i1 %cusan_isInvalidFinal43, %cusan_isEpochInvalidOrPtr28, !dbg !1096
  br i1 %cusan_isInvalidOrEpoch44, label %cusan_warn45, label %mem.cont46, !dbg !1096, !prof !1092

mem.cont46:                                       ; preds = %cusan_warn45, %mem.cont15
  %16 = load float, ptr %cusan_rawPtr19, align 4, !dbg !1096, !origUse0 !1093, !cusan_instrumented !317
  %17 = fpext contract float %16 to double, !dbg !1096
  %18 = fcmp contract olt double %17, -2.500000e+00, !dbg !1098
  br i1 %18, label %19, label %20, !dbg !1098

19:                                               ; preds = %mem.cont46
  %cusan_ptrInt47 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1099
  %cusan_isInvalidPtr48 = icmp uge i64 %cusan_ptrInt47, -9223372036854775808, !dbg !1099
  %cusan_rawPtrInt49 = and i64 %cusan_ptrInt47, -1152640029630136321, !dbg !1099
  %cusan_rawPtr50 = inttoptr i64 %cusan_rawPtrInt49 to ptr, !dbg !1099
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt47, 48, !dbg !1099
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1, !dbg !1099
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 8, !dbg !1099
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41, !dbg !1099
  %cusan_ptrEpoch55 = lshr i64 %cusan_ptrInt47, 54, !dbg !1099
  %cusan_ptrEpochCast56 = trunc i64 %cusan_ptrEpoch55 to i8, !dbg !1099
  %cusan_isEpochInvalid57 = icmp ugt i8 %cusan_ptrEpochCast56, %cusan_epochRem, !dbg !1099
  %cusan_isLocali158 = trunc i64 %cusan_isLocal52 to i1, !dbg !1099
  %cusan_isEpochInvalidOrPtr59 = and i1 %cusan_isEpochInvalid57, %cusan_isLocali158, !dbg !1099
  %cusan_tagPart60 = lshr i64 %cusan_ptrInt47, %cusan_dynOff54, !dbg !1099
  %cusan_tag61 = and i64 %cusan_tagPart60, 63, !dbg !1099
  %cusan_alignMask62 = shl i64 8, %cusan_tag61, !dbg !1099
  %cusan_alignMask63 = sub i64 %cusan_alignMask62, 1, !dbg !1099
  %cusan_alignMask64 = xor i64 %cusan_alignMask63, -1, !dbg !1099
  %cusan_alignedPtrInt65 = and i64 %cusan_rawPtrInt49, %cusan_alignMask64, !dbg !1099
  %cusan_alignedPtr66 = inttoptr i64 %cusan_alignedPtrInt65 to ptr, !dbg !1099
  %cusan_exactSize67 = load i64, ptr %cusan_alignedPtr66, align 8, !dbg !1099
  %cusan_bound68 = add i64 %cusan_rawPtrInt49, 4, !dbg !1099
  %cusan_sizeBound69 = add i64 %cusan_alignedPtrInt65, %cusan_exactSize67, !dbg !1099
  %cusan_isInvalid70 = icmp ugt i64 %cusan_bound68, %cusan_sizeBound69, !dbg !1099
  %cusan_accessOff71 = sub i64 %cusan_rawPtrInt49, %cusan_alignedPtrInt65, !dbg !1099
  %cusan_isInvalidLeft72 = icmp slt i64 %cusan_accessOff71, 8, !dbg !1099
  %cusan_isInvalid73 = or i1 %cusan_isInvalid70, %cusan_isInvalidLeft72, !dbg !1099
  %cusan_isInvalidFinal74 = or i1 %cusan_isInvalid73, %cusan_isInvalidPtr48, !dbg !1099
  %cusan_isInvalidOrEpoch75 = or i1 %cusan_isInvalidFinal74, %cusan_isEpochInvalidOrPtr59, !dbg !1099
  br i1 %cusan_isInvalidOrEpoch75, label %cusan_warn76, label %mem.cont77, !dbg !1099, !prof !1092

mem.cont77:                                       ; preds = %cusan_warn76, %19
  store float 0.000000e+00, ptr %cusan_rawPtr50, align 4, !dbg !1099, !origUse1 !1100, !cusan_instrumented !317
  br label %31, !dbg !1099

20:                                               ; preds = %mem.cont46
  %cusan_ptrInt78 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64, !dbg !1101
  %cusan_isInvalidPtr79 = icmp uge i64 %cusan_ptrInt78, -9223372036854775808, !dbg !1101
  %cusan_rawPtrInt80 = and i64 %cusan_ptrInt78, -1152640029630136321, !dbg !1101
  %cusan_rawPtr81 = inttoptr i64 %cusan_rawPtrInt80 to ptr, !dbg !1101
  %cusan_isLocalShifted82 = lshr i64 %cusan_ptrInt78, 48, !dbg !1101
  %cusan_isLocal83 = and i64 %cusan_isLocalShifted82, 1, !dbg !1101
  %cusan_dynOff84 = mul i64 %cusan_isLocal83, 8, !dbg !1101
  %cusan_dynOff85 = add i64 %cusan_dynOff84, 41, !dbg !1101
  %cusan_ptrEpoch86 = lshr i64 %cusan_ptrInt78, 54, !dbg !1101
  %cusan_ptrEpochCast87 = trunc i64 %cusan_ptrEpoch86 to i8, !dbg !1101
  %cusan_isEpochInvalid88 = icmp ugt i8 %cusan_ptrEpochCast87, %cusan_epochRem, !dbg !1101
  %cusan_isLocali189 = trunc i64 %cusan_isLocal83 to i1, !dbg !1101
  %cusan_isEpochInvalidOrPtr90 = and i1 %cusan_isEpochInvalid88, %cusan_isLocali189, !dbg !1101
  %cusan_tagPart91 = lshr i64 %cusan_ptrInt78, %cusan_dynOff85, !dbg !1101
  %cusan_tag92 = and i64 %cusan_tagPart91, 63, !dbg !1101
  %cusan_alignMask93 = shl i64 8, %cusan_tag92, !dbg !1101
  %cusan_alignMask94 = sub i64 %cusan_alignMask93, 1, !dbg !1101
  %cusan_alignMask95 = xor i64 %cusan_alignMask94, -1, !dbg !1101
  %cusan_alignedPtrInt96 = and i64 %cusan_rawPtrInt80, %cusan_alignMask95, !dbg !1101
  %cusan_alignedPtr97 = inttoptr i64 %cusan_alignedPtrInt96 to ptr, !dbg !1101
  %cusan_exactSize98 = load i64, ptr %cusan_alignedPtr97, align 8, !dbg !1101
  %cusan_bound99 = add i64 %cusan_rawPtrInt80, 4, !dbg !1101
  %cusan_sizeBound100 = add i64 %cusan_alignedPtrInt96, %cusan_exactSize98, !dbg !1101
  %cusan_isInvalid101 = icmp ugt i64 %cusan_bound99, %cusan_sizeBound100, !dbg !1101
  %cusan_accessOff102 = sub i64 %cusan_rawPtrInt80, %cusan_alignedPtrInt96, !dbg !1101
  %cusan_isInvalidLeft103 = icmp slt i64 %cusan_accessOff102, 8, !dbg !1101
  %cusan_isInvalid104 = or i1 %cusan_isInvalid101, %cusan_isInvalidLeft103, !dbg !1101
  %cusan_isInvalidFinal105 = or i1 %cusan_isInvalid104, %cusan_isInvalidPtr79, !dbg !1101
  %cusan_isInvalidOrEpoch106 = or i1 %cusan_isInvalidFinal105, %cusan_isEpochInvalidOrPtr90, !dbg !1101
  br i1 %cusan_isInvalidOrEpoch106, label %cusan_warn107, label %mem.cont108, !dbg !1101, !prof !1092

mem.cont108:                                      ; preds = %cusan_warn107, %20
  %21 = load float, ptr %cusan_rawPtr81, align 4, !dbg !1101, !origUse0 !1093, !cusan_instrumented !317
  %22 = fpext contract float %21 to double, !dbg !1101
  %23 = fcmp contract ogt double %22, 2.500000e+00, !dbg !1103
  br i1 %23, label %24, label %25, !dbg !1103

24:                                               ; preds = %mem.cont108
  %cusan_ptrInt109 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1104
  %cusan_isInvalidPtr110 = icmp uge i64 %cusan_ptrInt109, -9223372036854775808, !dbg !1104
  %cusan_rawPtrInt111 = and i64 %cusan_ptrInt109, -1152640029630136321, !dbg !1104
  %cusan_rawPtr112 = inttoptr i64 %cusan_rawPtrInt111 to ptr, !dbg !1104
  %cusan_isLocalShifted113 = lshr i64 %cusan_ptrInt109, 48, !dbg !1104
  %cusan_isLocal114 = and i64 %cusan_isLocalShifted113, 1, !dbg !1104
  %cusan_dynOff115 = mul i64 %cusan_isLocal114, 8, !dbg !1104
  %cusan_dynOff116 = add i64 %cusan_dynOff115, 41, !dbg !1104
  %cusan_ptrEpoch117 = lshr i64 %cusan_ptrInt109, 54, !dbg !1104
  %cusan_ptrEpochCast118 = trunc i64 %cusan_ptrEpoch117 to i8, !dbg !1104
  %cusan_isEpochInvalid119 = icmp ugt i8 %cusan_ptrEpochCast118, %cusan_epochRem, !dbg !1104
  %cusan_isLocali1120 = trunc i64 %cusan_isLocal114 to i1, !dbg !1104
  %cusan_isEpochInvalidOrPtr121 = and i1 %cusan_isEpochInvalid119, %cusan_isLocali1120, !dbg !1104
  %cusan_tagPart122 = lshr i64 %cusan_ptrInt109, %cusan_dynOff116, !dbg !1104
  %cusan_tag123 = and i64 %cusan_tagPart122, 63, !dbg !1104
  %cusan_alignMask124 = shl i64 8, %cusan_tag123, !dbg !1104
  %cusan_alignMask125 = sub i64 %cusan_alignMask124, 1, !dbg !1104
  %cusan_alignMask126 = xor i64 %cusan_alignMask125, -1, !dbg !1104
  %cusan_alignedPtrInt127 = and i64 %cusan_rawPtrInt111, %cusan_alignMask126, !dbg !1104
  %cusan_alignedPtr128 = inttoptr i64 %cusan_alignedPtrInt127 to ptr, !dbg !1104
  %cusan_exactSize129 = load i64, ptr %cusan_alignedPtr128, align 8, !dbg !1104
  %cusan_bound130 = add i64 %cusan_rawPtrInt111, 4, !dbg !1104
  %cusan_sizeBound131 = add i64 %cusan_alignedPtrInt127, %cusan_exactSize129, !dbg !1104
  %cusan_isInvalid132 = icmp ugt i64 %cusan_bound130, %cusan_sizeBound131, !dbg !1104
  %cusan_accessOff133 = sub i64 %cusan_rawPtrInt111, %cusan_alignedPtrInt127, !dbg !1104
  %cusan_isInvalidLeft134 = icmp slt i64 %cusan_accessOff133, 8, !dbg !1104
  %cusan_isInvalid135 = or i1 %cusan_isInvalid132, %cusan_isInvalidLeft134, !dbg !1104
  %cusan_isInvalidFinal136 = or i1 %cusan_isInvalid135, %cusan_isInvalidPtr110, !dbg !1104
  %cusan_isInvalidOrEpoch137 = or i1 %cusan_isInvalidFinal136, %cusan_isEpochInvalidOrPtr121, !dbg !1104
  br i1 %cusan_isInvalidOrEpoch137, label %cusan_warn138, label %mem.cont139, !dbg !1104, !prof !1092

mem.cont139:                                      ; preds = %cusan_warn138, %24
  store float 1.000000e+00, ptr %cusan_rawPtr112, align 4, !dbg !1104, !origUse1 !1100, !cusan_instrumented !317
  br label %31, !dbg !1104

25:                                               ; preds = %mem.cont108
  %cusan_ptrInt140 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64, !dbg !1105
  %cusan_isInvalidPtr141 = icmp uge i64 %cusan_ptrInt140, -9223372036854775808, !dbg !1105
  %cusan_rawPtrInt142 = and i64 %cusan_ptrInt140, -1152640029630136321, !dbg !1105
  %cusan_rawPtr143 = inttoptr i64 %cusan_rawPtrInt142 to ptr, !dbg !1105
  %cusan_isLocalShifted144 = lshr i64 %cusan_ptrInt140, 48, !dbg !1105
  %cusan_isLocal145 = and i64 %cusan_isLocalShifted144, 1, !dbg !1105
  %cusan_dynOff146 = mul i64 %cusan_isLocal145, 8, !dbg !1105
  %cusan_dynOff147 = add i64 %cusan_dynOff146, 41, !dbg !1105
  %cusan_ptrEpoch148 = lshr i64 %cusan_ptrInt140, 54, !dbg !1105
  %cusan_ptrEpochCast149 = trunc i64 %cusan_ptrEpoch148 to i8, !dbg !1105
  %cusan_isEpochInvalid150 = icmp ugt i8 %cusan_ptrEpochCast149, %cusan_epochRem, !dbg !1105
  %cusan_isLocali1151 = trunc i64 %cusan_isLocal145 to i1, !dbg !1105
  %cusan_isEpochInvalidOrPtr152 = and i1 %cusan_isEpochInvalid150, %cusan_isLocali1151, !dbg !1105
  %cusan_tagPart153 = lshr i64 %cusan_ptrInt140, %cusan_dynOff147, !dbg !1105
  %cusan_tag154 = and i64 %cusan_tagPart153, 63, !dbg !1105
  %cusan_alignMask155 = shl i64 8, %cusan_tag154, !dbg !1105
  %cusan_alignMask156 = sub i64 %cusan_alignMask155, 1, !dbg !1105
  %cusan_alignMask157 = xor i64 %cusan_alignMask156, -1, !dbg !1105
  %cusan_alignedPtrInt158 = and i64 %cusan_rawPtrInt142, %cusan_alignMask157, !dbg !1105
  %cusan_alignedPtr159 = inttoptr i64 %cusan_alignedPtrInt158 to ptr, !dbg !1105
  %cusan_exactSize160 = load i64, ptr %cusan_alignedPtr159, align 8, !dbg !1105
  %cusan_bound161 = add i64 %cusan_rawPtrInt142, 4, !dbg !1105
  %cusan_sizeBound162 = add i64 %cusan_alignedPtrInt158, %cusan_exactSize160, !dbg !1105
  %cusan_isInvalid163 = icmp ugt i64 %cusan_bound161, %cusan_sizeBound162, !dbg !1105
  %cusan_accessOff164 = sub i64 %cusan_rawPtrInt142, %cusan_alignedPtrInt158, !dbg !1105
  %cusan_isInvalidLeft165 = icmp slt i64 %cusan_accessOff164, 8, !dbg !1105
  %cusan_isInvalid166 = or i1 %cusan_isInvalid163, %cusan_isInvalidLeft165, !dbg !1105
  %cusan_isInvalidFinal167 = or i1 %cusan_isInvalid166, %cusan_isInvalidPtr141, !dbg !1105
  %cusan_isInvalidOrEpoch168 = or i1 %cusan_isInvalidFinal167, %cusan_isEpochInvalidOrPtr152, !dbg !1105
  br i1 %cusan_isInvalidOrEpoch168, label %cusan_warn169, label %mem.cont170, !dbg !1105, !prof !1092

mem.cont170:                                      ; preds = %cusan_warn169, %25
  %26 = load float, ptr %cusan_rawPtr143, align 4, !dbg !1105, !origUse0 !1093, !cusan_instrumented !317
  %27 = fpext contract float %26 to double, !dbg !1105
  %28 = fmul contract double 2.000000e-01, %27, !dbg !1106
  %29 = fadd contract double %28, 5.000000e-01, !dbg !1107
  %30 = fptrunc contract double %29 to float, !dbg !1108
  %cusan_ptrInt171 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1109
  %cusan_isInvalidPtr172 = icmp uge i64 %cusan_ptrInt171, -9223372036854775808, !dbg !1109
  %cusan_rawPtrInt173 = and i64 %cusan_ptrInt171, -1152640029630136321, !dbg !1109
  %cusan_rawPtr174 = inttoptr i64 %cusan_rawPtrInt173 to ptr, !dbg !1109
  %cusan_isLocalShifted175 = lshr i64 %cusan_ptrInt171, 48, !dbg !1109
  %cusan_isLocal176 = and i64 %cusan_isLocalShifted175, 1, !dbg !1109
  %cusan_dynOff177 = mul i64 %cusan_isLocal176, 8, !dbg !1109
  %cusan_dynOff178 = add i64 %cusan_dynOff177, 41, !dbg !1109
  %cusan_ptrEpoch179 = lshr i64 %cusan_ptrInt171, 54, !dbg !1109
  %cusan_ptrEpochCast180 = trunc i64 %cusan_ptrEpoch179 to i8, !dbg !1109
  %cusan_isEpochInvalid181 = icmp ugt i8 %cusan_ptrEpochCast180, %cusan_epochRem, !dbg !1109
  %cusan_isLocali1182 = trunc i64 %cusan_isLocal176 to i1, !dbg !1109
  %cusan_isEpochInvalidOrPtr183 = and i1 %cusan_isEpochInvalid181, %cusan_isLocali1182, !dbg !1109
  %cusan_tagPart184 = lshr i64 %cusan_ptrInt171, %cusan_dynOff178, !dbg !1109
  %cusan_tag185 = and i64 %cusan_tagPart184, 63, !dbg !1109
  %cusan_alignMask186 = shl i64 8, %cusan_tag185, !dbg !1109
  %cusan_alignMask187 = sub i64 %cusan_alignMask186, 1, !dbg !1109
  %cusan_alignMask188 = xor i64 %cusan_alignMask187, -1, !dbg !1109
  %cusan_alignedPtrInt189 = and i64 %cusan_rawPtrInt173, %cusan_alignMask188, !dbg !1109
  %cusan_alignedPtr190 = inttoptr i64 %cusan_alignedPtrInt189 to ptr, !dbg !1109
  %cusan_exactSize191 = load i64, ptr %cusan_alignedPtr190, align 8, !dbg !1109
  %cusan_bound192 = add i64 %cusan_rawPtrInt173, 4, !dbg !1109
  %cusan_sizeBound193 = add i64 %cusan_alignedPtrInt189, %cusan_exactSize191, !dbg !1109
  %cusan_isInvalid194 = icmp ugt i64 %cusan_bound192, %cusan_sizeBound193, !dbg !1109
  %cusan_accessOff195 = sub i64 %cusan_rawPtrInt173, %cusan_alignedPtrInt189, !dbg !1109
  %cusan_isInvalidLeft196 = icmp slt i64 %cusan_accessOff195, 8, !dbg !1109
  %cusan_isInvalid197 = or i1 %cusan_isInvalid194, %cusan_isInvalidLeft196, !dbg !1109
  %cusan_isInvalidFinal198 = or i1 %cusan_isInvalid197, %cusan_isInvalidPtr172, !dbg !1109
  %cusan_isInvalidOrEpoch199 = or i1 %cusan_isInvalidFinal198, %cusan_isEpochInvalidOrPtr183, !dbg !1109
  br i1 %cusan_isInvalidOrEpoch199, label %cusan_warn200, label %mem.cont201, !dbg !1109, !prof !1092

mem.cont201:                                      ; preds = %cusan_warn200, %mem.cont170
  store float %30, ptr %cusan_rawPtr174, align 4, !dbg !1109, !origUse1 !1100, !cusan_instrumented !317
  br label %31, !dbg !1109

31:                                               ; preds = %mem.cont201, %mem.cont139, %mem.cont77
  %cusan_ptrInt202 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1110
  %cusan_isInvalidPtr203 = icmp uge i64 %cusan_ptrInt202, -9223372036854775808, !dbg !1110
  %cusan_rawPtrInt204 = and i64 %cusan_ptrInt202, -1152640029630136321, !dbg !1110
  %cusan_rawPtr205 = inttoptr i64 %cusan_rawPtrInt204 to ptr, !dbg !1110
  %cusan_isLocalShifted206 = lshr i64 %cusan_ptrInt202, 48, !dbg !1110
  %cusan_isLocal207 = and i64 %cusan_isLocalShifted206, 1, !dbg !1110
  %cusan_dynOff208 = mul i64 %cusan_isLocal207, 8, !dbg !1110
  %cusan_dynOff209 = add i64 %cusan_dynOff208, 41, !dbg !1110
  %cusan_ptrEpoch210 = lshr i64 %cusan_ptrInt202, 54, !dbg !1110
  %cusan_ptrEpochCast211 = trunc i64 %cusan_ptrEpoch210 to i8, !dbg !1110
  %cusan_isEpochInvalid212 = icmp ugt i8 %cusan_ptrEpochCast211, %cusan_epochRem, !dbg !1110
  %cusan_isLocali1213 = trunc i64 %cusan_isLocal207 to i1, !dbg !1110
  %cusan_isEpochInvalidOrPtr214 = and i1 %cusan_isEpochInvalid212, %cusan_isLocali1213, !dbg !1110
  %cusan_tagPart215 = lshr i64 %cusan_ptrInt202, %cusan_dynOff209, !dbg !1110
  %cusan_tag216 = and i64 %cusan_tagPart215, 63, !dbg !1110
  %cusan_alignMask217 = shl i64 8, %cusan_tag216, !dbg !1110
  %cusan_alignMask218 = sub i64 %cusan_alignMask217, 1, !dbg !1110
  %cusan_alignMask219 = xor i64 %cusan_alignMask218, -1, !dbg !1110
  %cusan_alignedPtrInt220 = and i64 %cusan_rawPtrInt204, %cusan_alignMask219, !dbg !1110
  %cusan_alignedPtr221 = inttoptr i64 %cusan_alignedPtrInt220 to ptr, !dbg !1110
  %cusan_exactSize222 = load i64, ptr %cusan_alignedPtr221, align 8, !dbg !1110
  %cusan_bound223 = add i64 %cusan_rawPtrInt204, 4, !dbg !1110
  %cusan_sizeBound224 = add i64 %cusan_alignedPtrInt220, %cusan_exactSize222, !dbg !1110
  %cusan_isInvalid225 = icmp ugt i64 %cusan_bound223, %cusan_sizeBound224, !dbg !1110
  %cusan_accessOff226 = sub i64 %cusan_rawPtrInt204, %cusan_alignedPtrInt220, !dbg !1110
  %cusan_isInvalidLeft227 = icmp slt i64 %cusan_accessOff226, 8, !dbg !1110
  %cusan_isInvalid228 = or i1 %cusan_isInvalid225, %cusan_isInvalidLeft227, !dbg !1110
  %cusan_isInvalidFinal229 = or i1 %cusan_isInvalid228, %cusan_isInvalidPtr203, !dbg !1110
  %cusan_isInvalidOrEpoch230 = or i1 %cusan_isInvalidFinal229, %cusan_isEpochInvalidOrPtr214, !dbg !1110
  br i1 %cusan_isInvalidOrEpoch230, label %cusan_warn231, label %mem.cont232, !dbg !1110, !prof !1092

mem.cont232:                                      ; preds = %cusan_warn231, %31
  %32 = load float, ptr %cusan_rawPtr205, align 4, !dbg !1110, !origUse0 !1100, !cusan_instrumented !317
  ret float %32, !dbg !1110

cusan_warn:                                       ; preds = %1
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont

cusan_warn14:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont15

cusan_warn45:                                     ; preds = %mem.cont15
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1096, !cusan_instrumented !317
  br label %mem.cont46, !dbg !1096

cusan_warn76:                                     ; preds = %19
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1099, !cusan_instrumented !317
  br label %mem.cont77, !dbg !1099

cusan_warn107:                                    ; preds = %20
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1101, !cusan_instrumented !317
  br label %mem.cont108, !dbg !1101

cusan_warn138:                                    ; preds = %24
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1104, !cusan_instrumented !317
  br label %mem.cont139, !dbg !1104

cusan_warn169:                                    ; preds = %25
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1105, !cusan_instrumented !317
  br label %mem.cont170, !dbg !1105

cusan_warn200:                                    ; preds = %mem.cont170
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1109, !cusan_instrumented !317
  br label %mem.cont201, !dbg !1109

cusan_warn231:                                    ; preds = %31
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1110, !cusan_instrumented !317
  br label %mem.cont232, !dbg !1110
}

; Function Attrs: convergent noinline nounwind optnone
define dso_local noundef float @_Z11gpu_sigmoidf(float noundef %0) local_unnamed_addr #1 !dbg !1111 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y()
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z()
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x()
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y()
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z()
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x()
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y()
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z()
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x()
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y()
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z()
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z
  %2 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %3 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %4 = add i32 %3, %2
  %5 = add i32 %cusan_tid_x, %4
  %6 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %7 = mul i32 %cusan_blk_z, %6
  %8 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %9 = add i32 %8, %7
  %10 = add i32 %cusan_blk_x, %9
  %11 = mul i32 %10, %blockSize
  %12 = add i32 %5, %11
  %cusan_epochIdx = urem i32 %12, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64
  %13 = add i64 %cusan_lowerV, 1
  %cusan_isInvalidRight = icmp ugt i64 %13, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288)
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64)
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0
  %cusan_isInvalid = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft
  br i1 %cusan_isInvalid, label %cusan_warn, label %mem.cont, !prof !1092

mem.cont:                                         ; preds = %cusan_warn, %1
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %14 = alloca [16 x i8], align 16
  store i64 16, ptr %14, align 8, !cusan_inserted !317
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt = ptrtoint ptr %14 to i64
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr
  %15 = alloca [12 x i8], align 16
  store i64 12, ptr %15, align 8, !cusan_inserted !317
  %cusan_allocaTagInt1 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt2 = ptrtoint ptr %15 to i64
  %cusan_allocaShiftedPtrInt3 = add i64 %cusan_allocaPtrInt2, 8
  %cusan_allocaShiftedPtr4 = inttoptr i64 %cusan_allocaShiftedPtrInt3 to ptr
  %cusan_allocaTaggedShiftedInt5 = or i64 %cusan_allocaShiftedPtrInt3, %cusan_allocaTagInt1
  %cusan_allocaTaggedShiftedPtr6 = inttoptr i64 %cusan_allocaTaggedShiftedInt5 to ptr
  %cusan_ptrInt = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr
  %cusan_isLocalShifted = lshr i64 %cusan_ptrInt, 48
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1
  %cusan_dynOff = mul i64 %cusan_isLocal, 8
  %cusan_dynOff7 = add i64 %cusan_dynOff, 41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem
  %cusan_isLocali1 = trunc i64 %cusan_isLocal to i1
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1
  %cusan_tagPart = lshr i64 %cusan_ptrInt, %cusan_dynOff7
  %cusan_tag = and i64 %cusan_tagPart, 63
  %cusan_alignMask = shl i64 8, %cusan_tag
  %cusan_alignMask8 = sub i64 %cusan_alignMask, 1
  %cusan_alignMask9 = xor i64 %cusan_alignMask8, -1
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask9
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8
  %cusan_bound = add i64 %cusan_rawPtrInt, 4
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid10 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff11 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft12 = icmp slt i64 %cusan_accessOff11, 8
  %cusan_isInvalid13 = or i1 %cusan_isInvalid10, %cusan_isInvalidLeft12
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid13, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn14, label %mem.cont15, !prof !1092

mem.cont15:                                       ; preds = %cusan_warn14, %mem.cont
  store float %0, ptr %cusan_rawPtr, align 4, !origUse1 !1112, !cusan_instrumented !317
    #dbg_declare(ptr %15, !1113, !DIExpression(), !1114)
  %cusan_ptrInt16 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64, !dbg !1115
  %cusan_isInvalidPtr17 = icmp uge i64 %cusan_ptrInt16, -9223372036854775808, !dbg !1115
  %cusan_rawPtrInt18 = and i64 %cusan_ptrInt16, -1152640029630136321, !dbg !1115
  %cusan_rawPtr19 = inttoptr i64 %cusan_rawPtrInt18 to ptr, !dbg !1115
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt16, 48, !dbg !1115
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !1115
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !1115
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !1115
  %cusan_ptrEpoch24 = lshr i64 %cusan_ptrInt16, 54, !dbg !1115
  %cusan_ptrEpochCast25 = trunc i64 %cusan_ptrEpoch24 to i8, !dbg !1115
  %cusan_isEpochInvalid26 = icmp ugt i8 %cusan_ptrEpochCast25, %cusan_epochRem, !dbg !1115
  %cusan_isLocali127 = trunc i64 %cusan_isLocal21 to i1, !dbg !1115
  %cusan_isEpochInvalidOrPtr28 = and i1 %cusan_isEpochInvalid26, %cusan_isLocali127, !dbg !1115
  %cusan_tagPart29 = lshr i64 %cusan_ptrInt16, %cusan_dynOff23, !dbg !1115
  %cusan_tag30 = and i64 %cusan_tagPart29, 63, !dbg !1115
  %cusan_alignMask31 = shl i64 8, %cusan_tag30, !dbg !1115
  %cusan_alignMask32 = sub i64 %cusan_alignMask31, 1, !dbg !1115
  %cusan_alignMask33 = xor i64 %cusan_alignMask32, -1, !dbg !1115
  %cusan_alignedPtrInt34 = and i64 %cusan_rawPtrInt18, %cusan_alignMask33, !dbg !1115
  %cusan_alignedPtr35 = inttoptr i64 %cusan_alignedPtrInt34 to ptr, !dbg !1115
  %cusan_exactSize36 = load i64, ptr %cusan_alignedPtr35, align 8, !dbg !1115
  %cusan_bound37 = add i64 %cusan_rawPtrInt18, 4, !dbg !1115
  %cusan_sizeBound38 = add i64 %cusan_alignedPtrInt34, %cusan_exactSize36, !dbg !1115
  %cusan_isInvalid39 = icmp ugt i64 %cusan_bound37, %cusan_sizeBound38, !dbg !1115
  %cusan_accessOff40 = sub i64 %cusan_rawPtrInt18, %cusan_alignedPtrInt34, !dbg !1115
  %cusan_isInvalidLeft41 = icmp slt i64 %cusan_accessOff40, 8, !dbg !1115
  %cusan_isInvalid42 = or i1 %cusan_isInvalid39, %cusan_isInvalidLeft41, !dbg !1115
  %cusan_isInvalidFinal43 = or i1 %cusan_isInvalid42, %cusan_isInvalidPtr17, !dbg !1115
  %cusan_isInvalidOrEpoch44 = or i1 %cusan_isInvalidFinal43, %cusan_isEpochInvalidOrPtr28, !dbg !1115
  br i1 %cusan_isInvalidOrEpoch44, label %cusan_warn45, label %mem.cont46, !dbg !1115, !prof !1092

mem.cont46:                                       ; preds = %cusan_warn45, %mem.cont15
  %16 = load float, ptr %cusan_rawPtr19, align 4, !dbg !1115, !origUse0 !1112, !cusan_instrumented !317
  %17 = fpext contract float %16 to double, !dbg !1115
  %18 = fmul contract double 5.000000e-01, %17, !dbg !1116
  %cusan_ptrInt47 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64
  %cusan_isInvalidPtr48 = icmp uge i64 %cusan_ptrInt47, -9223372036854775808
  %cusan_rawPtrInt49 = and i64 %cusan_ptrInt47, -1152640029630136321
  %cusan_rawPtr50 = inttoptr i64 %cusan_rawPtrInt49 to ptr
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt47, 48
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 8
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41
  %cusan_ptrEpoch55 = lshr i64 %cusan_ptrInt47, 54
  %cusan_ptrEpochCast56 = trunc i64 %cusan_ptrEpoch55 to i8
  %cusan_isEpochInvalid57 = icmp ugt i8 %cusan_ptrEpochCast56, %cusan_epochRem
  %cusan_isLocali158 = trunc i64 %cusan_isLocal52 to i1
  %cusan_isEpochInvalidOrPtr59 = and i1 %cusan_isEpochInvalid57, %cusan_isLocali158
  %cusan_tagPart60 = lshr i64 %cusan_ptrInt47, %cusan_dynOff54
  %cusan_tag61 = and i64 %cusan_tagPart60, 63
  %cusan_alignMask62 = shl i64 8, %cusan_tag61
  %cusan_alignMask63 = sub i64 %cusan_alignMask62, 1
  %cusan_alignMask64 = xor i64 %cusan_alignMask63, -1
  %cusan_alignedPtrInt65 = and i64 %cusan_rawPtrInt49, %cusan_alignMask64
  %cusan_alignedPtr66 = inttoptr i64 %cusan_alignedPtrInt65 to ptr
  %cusan_exactSize67 = load i64, ptr %cusan_alignedPtr66, align 8
  %cusan_bound68 = add i64 %cusan_rawPtrInt49, 8
  %cusan_sizeBound69 = add i64 %cusan_alignedPtrInt65, %cusan_exactSize67
  %cusan_isInvalid70 = icmp ugt i64 %cusan_bound68, %cusan_sizeBound69
  %cusan_accessOff71 = sub i64 %cusan_rawPtrInt49, %cusan_alignedPtrInt65
  %cusan_isInvalidLeft72 = icmp slt i64 %cusan_accessOff71, 8
  %cusan_isInvalid73 = or i1 %cusan_isInvalid70, %cusan_isInvalidLeft72
  %cusan_isInvalidFinal74 = or i1 %cusan_isInvalid73, %cusan_isInvalidPtr48
  %cusan_isInvalidOrEpoch75 = or i1 %cusan_isInvalidFinal74, %cusan_isEpochInvalidOrPtr59
  br i1 %cusan_isInvalidOrEpoch75, label %cusan_warn76, label %mem.cont77, !prof !1092

mem.cont77:                                       ; preds = %cusan_warn76, %mem.cont46
  store double %18, ptr %cusan_rawPtr50, align 8, !origUse1 !1117, !cusan_instrumented !317
    #dbg_declare(ptr %14, !1118, !DIExpression(), !1120)
  %cusan_ptrInt78 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1122
  %cusan_isInvalidPtr79 = icmp uge i64 %cusan_ptrInt78, -9223372036854775808, !dbg !1122
  %cusan_rawPtrInt80 = and i64 %cusan_ptrInt78, -1152640029630136321, !dbg !1122
  %cusan_rawPtr81 = inttoptr i64 %cusan_rawPtrInt80 to ptr, !dbg !1122
  %cusan_isLocalShifted82 = lshr i64 %cusan_ptrInt78, 48, !dbg !1122
  %cusan_isLocal83 = and i64 %cusan_isLocalShifted82, 1, !dbg !1122
  %cusan_dynOff84 = mul i64 %cusan_isLocal83, 8, !dbg !1122
  %cusan_dynOff85 = add i64 %cusan_dynOff84, 41, !dbg !1122
  %cusan_ptrEpoch86 = lshr i64 %cusan_ptrInt78, 54, !dbg !1122
  %cusan_ptrEpochCast87 = trunc i64 %cusan_ptrEpoch86 to i8, !dbg !1122
  %cusan_isEpochInvalid88 = icmp ugt i8 %cusan_ptrEpochCast87, %cusan_epochRem, !dbg !1122
  %cusan_isLocali189 = trunc i64 %cusan_isLocal83 to i1, !dbg !1122
  %cusan_isEpochInvalidOrPtr90 = and i1 %cusan_isEpochInvalid88, %cusan_isLocali189, !dbg !1122
  %cusan_tagPart91 = lshr i64 %cusan_ptrInt78, %cusan_dynOff85, !dbg !1122
  %cusan_tag92 = and i64 %cusan_tagPart91, 63, !dbg !1122
  %cusan_alignMask93 = shl i64 8, %cusan_tag92, !dbg !1122
  %cusan_alignMask94 = sub i64 %cusan_alignMask93, 1, !dbg !1122
  %cusan_alignMask95 = xor i64 %cusan_alignMask94, -1, !dbg !1122
  %cusan_alignedPtrInt96 = and i64 %cusan_rawPtrInt80, %cusan_alignMask95, !dbg !1122
  %cusan_alignedPtr97 = inttoptr i64 %cusan_alignedPtrInt96 to ptr, !dbg !1122
  %cusan_exactSize98 = load i64, ptr %cusan_alignedPtr97, align 8, !dbg !1122
  %cusan_bound99 = add i64 %cusan_rawPtrInt80, 8, !dbg !1122
  %cusan_sizeBound100 = add i64 %cusan_alignedPtrInt96, %cusan_exactSize98, !dbg !1122
  %cusan_isInvalid101 = icmp ugt i64 %cusan_bound99, %cusan_sizeBound100, !dbg !1122
  %cusan_accessOff102 = sub i64 %cusan_rawPtrInt80, %cusan_alignedPtrInt96, !dbg !1122
  %cusan_isInvalidLeft103 = icmp slt i64 %cusan_accessOff102, 8, !dbg !1122
  %cusan_isInvalid104 = or i1 %cusan_isInvalid101, %cusan_isInvalidLeft103, !dbg !1122
  %cusan_isInvalidFinal105 = or i1 %cusan_isInvalid104, %cusan_isInvalidPtr79, !dbg !1122
  %cusan_isInvalidOrEpoch106 = or i1 %cusan_isInvalidFinal105, %cusan_isEpochInvalidOrPtr90, !dbg !1122
  br i1 %cusan_isInvalidOrEpoch106, label %cusan_warn107, label %mem.cont108, !dbg !1122, !prof !1092

mem.cont108:                                      ; preds = %cusan_warn107, %mem.cont77
  %19 = load double, ptr %cusan_rawPtr81, align 8, !dbg !1122, !origUse0 !1117, !cusan_instrumented !317
  %20 = call i32 @llvm.nvvm.d2i.hi(double %19) #8, !dbg !1123
  %21 = and i32 %20, 2147483647, !dbg !1123
  %22 = call i32 @llvm.nvvm.d2i.lo(double %19) #8, !dbg !1123
  %23 = call double @llvm.nvvm.lohi.i2d(i32 %22, i32 %21) #8, !dbg !1123
  %24 = fcmp oge double %23, 0x3FE4F92224DD2F1A, !dbg !1123
  br i1 %24, label %25, label %67, !dbg !1123

25:                                               ; preds = %mem.cont108
  %26 = fmul double 2.000000e+00, %23, !dbg !1123
  %27 = fptrunc double %26 to float, !dbg !1123
  %28 = fmul float %27, 0x3FF7154760000000, !dbg !1123
  %29 = call float @llvm.nvvm.round.f(float %28) #8, !dbg !1123
  %30 = fpext float %29 to double, !dbg !1123
  %31 = fsub double -0.000000e+00, %30, !dbg !1123
  %32 = call double @llvm.nvvm.fma.rn.d(double %31, double 0x3FE62E42FEFA39EF, double %26) #8, !dbg !1123
  %33 = call double @llvm.nvvm.fma.rn.d(double 0x3E5AE904A4741B81, double %32, double 0x3E928A27F89B6999) #8, !dbg !1123
  %34 = call double @llvm.nvvm.fma.rn.d(double %33, double %32, double 0x3EC71DE715FF7E07) #8, !dbg !1123
  %35 = call double @llvm.nvvm.fma.rn.d(double %34, double %32, double 0x3EFA019A6B0AC45A) #8, !dbg !1123
  %36 = call double @llvm.nvvm.fma.rn.d(double %35, double %32, double 0x3F2A01A017EED94F) #8, !dbg !1123
  %37 = call double @llvm.nvvm.fma.rn.d(double %36, double %32, double 0x3F56C16C17F2A71B) #8, !dbg !1123
  %38 = call double @llvm.nvvm.fma.rn.d(double %37, double %32, double 0x3F811111111173C4) #8, !dbg !1123
  %39 = call double @llvm.nvvm.fma.rn.d(double %38, double %32, double 0x3FA555555555211A) #8, !dbg !1123
  %40 = call double @llvm.nvvm.fma.rn.d(double %39, double %32, double 0x3FC5555555555540) #8, !dbg !1123
  %41 = call double @llvm.nvvm.fma.rn.d(double %40, double %32, double 0x3FE0000000000005) #8, !dbg !1123
  %42 = fmul double %41, %32, !dbg !1123
  %43 = call double @llvm.nvvm.fma.rn.d(double %42, double %32, double %32) #8, !dbg !1123
  %44 = call float @llvm.nvvm.ex2.approx.ftz.f(float %29) #8, !dbg !1123
  %45 = fpext float %44 to double, !dbg !1123
  %46 = fsub double 1.000000e+00, %45, !dbg !1123
  %47 = fsub double -0.000000e+00, %43, !dbg !1123
  %48 = call double @llvm.nvvm.fma.rn.d(double %47, double %45, double %46) #8, !dbg !1123
  %49 = fsub double 2.000000e+00, %48, !dbg !1123
  %50 = call double @llvm.nvvm.rcp.approx.ftz.d(double %49) #8, !dbg !1123
  %51 = fsub double -0.000000e+00, %49, !dbg !1123
  %52 = call double @llvm.nvvm.fma.rn.d(double %51, double %50, double 1.000000e+00) #8, !dbg !1123
  %53 = call double @llvm.nvvm.fma.rn.d(double %52, double %52, double %52) #8, !dbg !1123
  %54 = call double @llvm.nvvm.fma.rn.d(double %53, double %50, double %50) #8, !dbg !1123
  %55 = fsub double -0.000000e+00, %54, !dbg !1123
  %56 = call double @llvm.nvvm.fma.rn.d(double 2.000000e+00, double %55, double 1.000000e+00) #8, !dbg !1123
  %57 = icmp sge i32 %21, 1077088194, !dbg !1123
  br i1 %57, label %58, label %59, !dbg !1123

58:                                               ; preds = %25
  br label %59, !dbg !1123

59:                                               ; preds = %58, %25
  %60 = phi double [ 1.000000e+00, %58 ], [ %56, %25 ], !dbg !1123
  %61 = call i32 @llvm.nvvm.d2i.hi(double %19) #8, !dbg !1123
  %62 = call i32 @llvm.nvvm.d2i.lo(double %60) #8, !dbg !1123
  %63 = call i32 @llvm.nvvm.d2i.hi(double %60) #8, !dbg !1123
  %64 = and i32 %61, -2147483648, !dbg !1123
  %65 = or i32 %64, %63, !dbg !1123
  %66 = call double @llvm.nvvm.lohi.i2d(i32 %62, i32 %65) #8, !dbg !1123
  br label %81, !dbg !1123

67:                                               ; preds = %mem.cont108
  %68 = fmul double %19, %19, !dbg !1123
  %69 = call double @llvm.nvvm.fma.rn.d(double 0xBEF0BC46E2F5E964, double %68, double 0x3F14359F420AFC3D) #8, !dbg !1123
  %70 = call double @llvm.nvvm.fma.rn.d(double %69, double %68, double 0xBF2DF9F0728C5D84) #8, !dbg !1123
  %71 = call double @llvm.nvvm.fma.rn.d(double %70, double %68, double 0x3F4337D1CEC4F033) #8, !dbg !1123
  %72 = call double @llvm.nvvm.fma.rn.d(double %71, double %68, double 0xBF57D6E9674335B3) #8, !dbg !1123
  %73 = call double @llvm.nvvm.fma.rn.d(double %72, double %68, double 0x3F6D6D000D7AAD3D) #8, !dbg !1123
  %74 = call double @llvm.nvvm.fma.rn.d(double %73, double %68, double 0xBF8226E1F3CF1EF5) #8, !dbg !1123
  %75 = call double @llvm.nvvm.fma.rn.d(double %74, double %68, double 0x3F9664F47EC0C8CF) #8, !dbg !1123
  %76 = call double @llvm.nvvm.fma.rn.d(double %75, double %68, double 0xBFABA1BA1B80AB40) #8, !dbg !1123
  %77 = call double @llvm.nvvm.fma.rn.d(double %76, double %68, double 0x3FC111111110FA4A) #8, !dbg !1123
  %78 = call double @llvm.nvvm.fma.rn.d(double %77, double %68, double 0xBFD5555555555550) #8, !dbg !1123
  %79 = call double @llvm.nvvm.fma.rn.d(double %78, double %68, double 0.000000e+00) #8, !dbg !1123
  %80 = call double @llvm.nvvm.fma.rn.d(double %79, double %19, double %19) #8, !dbg !1123
  br label %81, !dbg !1123

81:                                               ; preds = %67, %59
  %82 = phi double [ %66, %59 ], [ %80, %67 ], !dbg !1123
  %83 = fmul contract double 5.000000e-01, %82, !dbg !1124
  %84 = fadd contract double %83, 5.000000e-01, !dbg !1125
  %85 = fptrunc contract double %84 to float, !dbg !1126
  ret float %85, !dbg !1127

cusan_warn:                                       ; preds = %1
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont

cusan_warn14:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont15

cusan_warn45:                                     ; preds = %mem.cont15
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1115, !cusan_instrumented !317
  br label %mem.cont46, !dbg !1115

cusan_warn76:                                     ; preds = %mem.cont46
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont77

cusan_warn107:                                    ; preds = %mem.cont77
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1122, !cusan_instrumented !317
  br label %mem.cont108, !dbg !1122
}

; Function Attrs: convergent noinline norecurse nounwind optnone
define dso_local ptx_kernel void @_Z20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9, ptr noundef %10) local_unnamed_addr #2 !dbg !2 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y()
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z()
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x()
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y()
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z()
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x()
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y()
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z()
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x()
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y()
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z()
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z
  %12 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %13 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %14 = add i32 %13, %12
  %15 = add i32 %cusan_tid_x, %14
  %16 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %17 = mul i32 %cusan_blk_z, %16
  %18 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %19 = add i32 %18, %17
  %20 = add i32 %cusan_blk_x, %19
  %21 = mul i32 %20, %blockSize
  %22 = add i32 %15, %21
  %cusan_epochIdx = urem i32 %22, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64
  %23 = add i64 %cusan_lowerV, 1
  %cusan_isInvalidRight = icmp ugt i64 %23, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288)
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64)
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0
  %cusan_isInvalid384 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft
  br i1 %cusan_isInvalid384, label %cusan_warn, label %mem.cont, !prof !1092

mem.cont:                                         ; preds = %cusan_warn, %11
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %24 = alloca [12 x i8], align 16
  store i64 12, ptr %24, align 8, !cusan_inserted !317
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt = ptrtoint ptr %24 to i64
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr
  %25 = alloca [12 x i8], align 16
  store i64 12, ptr %25, align 8, !cusan_inserted !317
  %cusan_allocaTagInt1 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt2 = ptrtoint ptr %25 to i64
  %cusan_allocaShiftedPtrInt3 = add i64 %cusan_allocaPtrInt2, 8
  %cusan_allocaShiftedPtr4 = inttoptr i64 %cusan_allocaShiftedPtrInt3 to ptr
  %cusan_allocaTaggedShiftedInt5 = or i64 %cusan_allocaShiftedPtrInt3, %cusan_allocaTagInt1
  %cusan_allocaTaggedShiftedPtr6 = inttoptr i64 %cusan_allocaTaggedShiftedInt5 to ptr
  %26 = alloca [16 x i8], align 16
  store i64 16, ptr %26, align 8, !cusan_inserted !317
  %cusan_allocaTagInt7 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt8 = ptrtoint ptr %26 to i64
  %cusan_allocaShiftedPtrInt9 = add i64 %cusan_allocaPtrInt8, 8
  %cusan_allocaShiftedPtr10 = inttoptr i64 %cusan_allocaShiftedPtrInt9 to ptr
  %cusan_allocaTaggedShiftedInt11 = or i64 %cusan_allocaShiftedPtrInt9, %cusan_allocaTagInt7
  %cusan_allocaTaggedShiftedPtr12 = inttoptr i64 %cusan_allocaTaggedShiftedInt11 to ptr
  %27 = alloca [16 x i8], align 16
  store i64 16, ptr %27, align 8, !cusan_inserted !317
  %cusan_allocaTagInt13 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt14 = ptrtoint ptr %27 to i64
  %cusan_allocaShiftedPtrInt15 = add i64 %cusan_allocaPtrInt14, 8
  %cusan_allocaShiftedPtr16 = inttoptr i64 %cusan_allocaShiftedPtrInt15 to ptr
  %cusan_allocaTaggedShiftedInt17 = or i64 %cusan_allocaShiftedPtrInt15, %cusan_allocaTagInt13
  %cusan_allocaTaggedShiftedPtr18 = inttoptr i64 %cusan_allocaTaggedShiftedInt17 to ptr
  %28 = alloca [16 x i8], align 16
  store i64 16, ptr %28, align 8, !cusan_inserted !317
  %cusan_allocaTagInt19 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt20 = ptrtoint ptr %28 to i64
  %cusan_allocaShiftedPtrInt21 = add i64 %cusan_allocaPtrInt20, 8
  %cusan_allocaShiftedPtr22 = inttoptr i64 %cusan_allocaShiftedPtrInt21 to ptr
  %cusan_allocaTaggedShiftedInt23 = or i64 %cusan_allocaShiftedPtrInt21, %cusan_allocaTagInt19
  %cusan_allocaTaggedShiftedPtr24 = inttoptr i64 %cusan_allocaTaggedShiftedInt23 to ptr
  %29 = alloca [16 x i8], align 16
  store i64 16, ptr %29, align 8, !cusan_inserted !317
  %cusan_allocaTagInt25 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt26 = ptrtoint ptr %29 to i64
  %cusan_allocaShiftedPtrInt27 = add i64 %cusan_allocaPtrInt26, 8
  %cusan_allocaShiftedPtr28 = inttoptr i64 %cusan_allocaShiftedPtrInt27 to ptr
  %cusan_allocaTaggedShiftedInt29 = or i64 %cusan_allocaShiftedPtrInt27, %cusan_allocaTagInt25
  %cusan_allocaTaggedShiftedPtr30 = inttoptr i64 %cusan_allocaTaggedShiftedInt29 to ptr
  %30 = alloca [16 x i8], align 16
  store i64 16, ptr %30, align 8, !cusan_inserted !317
  %cusan_allocaTagInt31 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt32 = ptrtoint ptr %30 to i64
  %cusan_allocaShiftedPtrInt33 = add i64 %cusan_allocaPtrInt32, 8
  %cusan_allocaShiftedPtr34 = inttoptr i64 %cusan_allocaShiftedPtrInt33 to ptr
  %cusan_allocaTaggedShiftedInt35 = or i64 %cusan_allocaShiftedPtrInt33, %cusan_allocaTagInt31
  %cusan_allocaTaggedShiftedPtr36 = inttoptr i64 %cusan_allocaTaggedShiftedInt35 to ptr
  %31 = alloca [16 x i8], align 16
  store i64 16, ptr %31, align 8, !cusan_inserted !317
  %cusan_allocaTagInt37 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt38 = ptrtoint ptr %31 to i64
  %cusan_allocaShiftedPtrInt39 = add i64 %cusan_allocaPtrInt38, 8
  %cusan_allocaShiftedPtr40 = inttoptr i64 %cusan_allocaShiftedPtrInt39 to ptr
  %cusan_allocaTaggedShiftedInt41 = or i64 %cusan_allocaShiftedPtrInt39, %cusan_allocaTagInt37
  %cusan_allocaTaggedShiftedPtr42 = inttoptr i64 %cusan_allocaTaggedShiftedInt41 to ptr
  %32 = alloca [16 x i8], align 16
  store i64 16, ptr %32, align 8, !cusan_inserted !317
  %cusan_allocaTagInt43 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt44 = ptrtoint ptr %32 to i64
  %cusan_allocaShiftedPtrInt45 = add i64 %cusan_allocaPtrInt44, 8
  %cusan_allocaShiftedPtr46 = inttoptr i64 %cusan_allocaShiftedPtrInt45 to ptr
  %cusan_allocaTaggedShiftedInt47 = or i64 %cusan_allocaShiftedPtrInt45, %cusan_allocaTagInt43
  %cusan_allocaTaggedShiftedPtr48 = inttoptr i64 %cusan_allocaTaggedShiftedInt47 to ptr
  %33 = alloca [16 x i8], align 16
  store i64 16, ptr %33, align 8, !cusan_inserted !317
  %cusan_allocaTagInt49 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt50 = ptrtoint ptr %33 to i64
  %cusan_allocaShiftedPtrInt51 = add i64 %cusan_allocaPtrInt50, 8
  %cusan_allocaShiftedPtr52 = inttoptr i64 %cusan_allocaShiftedPtrInt51 to ptr
  %cusan_allocaTaggedShiftedInt53 = or i64 %cusan_allocaShiftedPtrInt51, %cusan_allocaTagInt49
  %cusan_allocaTaggedShiftedPtr54 = inttoptr i64 %cusan_allocaTaggedShiftedInt53 to ptr
  %34 = alloca [16 x i8], align 16
  store i64 16, ptr %34, align 8, !cusan_inserted !317
  %cusan_allocaTagInt55 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt56 = ptrtoint ptr %34 to i64
  %cusan_allocaShiftedPtrInt57 = add i64 %cusan_allocaPtrInt56, 8
  %cusan_allocaShiftedPtr58 = inttoptr i64 %cusan_allocaShiftedPtrInt57 to ptr
  %cusan_allocaTaggedShiftedInt59 = or i64 %cusan_allocaShiftedPtrInt57, %cusan_allocaTagInt55
  %cusan_allocaTaggedShiftedPtr60 = inttoptr i64 %cusan_allocaTaggedShiftedInt59 to ptr
  %35 = alloca [16 x i8], align 16
  store i64 16, ptr %35, align 8, !cusan_inserted !317
  %cusan_allocaTagInt61 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt62 = ptrtoint ptr %35 to i64
  %cusan_allocaShiftedPtrInt63 = add i64 %cusan_allocaPtrInt62, 8
  %cusan_allocaShiftedPtr64 = inttoptr i64 %cusan_allocaShiftedPtrInt63 to ptr
  %cusan_allocaTaggedShiftedInt65 = or i64 %cusan_allocaShiftedPtrInt63, %cusan_allocaTagInt61
  %cusan_allocaTaggedShiftedPtr66 = inttoptr i64 %cusan_allocaTaggedShiftedInt65 to ptr
  %36 = alloca [16 x i8], align 16
  store i64 16, ptr %36, align 8, !cusan_inserted !317
  %cusan_allocaTagInt67 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt68 = ptrtoint ptr %36 to i64
  %cusan_allocaShiftedPtrInt69 = add i64 %cusan_allocaPtrInt68, 8
  %cusan_allocaShiftedPtr70 = inttoptr i64 %cusan_allocaShiftedPtrInt69 to ptr
  %cusan_allocaTaggedShiftedInt71 = or i64 %cusan_allocaShiftedPtrInt69, %cusan_allocaTagInt67
  %cusan_allocaTaggedShiftedPtr72 = inttoptr i64 %cusan_allocaTaggedShiftedInt71 to ptr
  %37 = alloca [12 x i8], align 16
  store i64 12, ptr %37, align 8, !cusan_inserted !317
  %cusan_allocaTagInt73 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt74 = ptrtoint ptr %37 to i64
  %cusan_allocaShiftedPtrInt75 = add i64 %cusan_allocaPtrInt74, 8
  %cusan_allocaShiftedPtr76 = inttoptr i64 %cusan_allocaShiftedPtrInt75 to ptr
  %cusan_allocaTaggedShiftedInt77 = or i64 %cusan_allocaShiftedPtrInt75, %cusan_allocaTagInt73
  %cusan_allocaTaggedShiftedPtr78 = inttoptr i64 %cusan_allocaTaggedShiftedInt77 to ptr
  %38 = alloca [12 x i8], align 16
  store i64 12, ptr %38, align 8, !cusan_inserted !317
  %cusan_allocaTagInt79 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt80 = ptrtoint ptr %38 to i64
  %cusan_allocaShiftedPtrInt81 = add i64 %cusan_allocaPtrInt80, 8
  %cusan_allocaShiftedPtr82 = inttoptr i64 %cusan_allocaShiftedPtrInt81 to ptr
  %cusan_allocaTaggedShiftedInt83 = or i64 %cusan_allocaShiftedPtrInt81, %cusan_allocaTagInt79
  %cusan_allocaTaggedShiftedPtr84 = inttoptr i64 %cusan_allocaTaggedShiftedInt83 to ptr
  %39 = alloca [12 x i8], align 16
  store i64 12, ptr %39, align 8, !cusan_inserted !317
  %cusan_allocaTagInt85 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt86 = ptrtoint ptr %39 to i64
  %cusan_allocaShiftedPtrInt87 = add i64 %cusan_allocaPtrInt86, 8
  %cusan_allocaShiftedPtr88 = inttoptr i64 %cusan_allocaShiftedPtrInt87 to ptr
  %cusan_allocaTaggedShiftedInt89 = or i64 %cusan_allocaShiftedPtrInt87, %cusan_allocaTagInt85
  %cusan_allocaTaggedShiftedPtr90 = inttoptr i64 %cusan_allocaTaggedShiftedInt89 to ptr
  %40 = alloca [12 x i8], align 16
  store i64 12, ptr %40, align 8, !cusan_inserted !317
  %cusan_allocaTagInt91 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt92 = ptrtoint ptr %40 to i64
  %cusan_allocaShiftedPtrInt93 = add i64 %cusan_allocaPtrInt92, 8
  %cusan_allocaShiftedPtr94 = inttoptr i64 %cusan_allocaShiftedPtrInt93 to ptr
  %cusan_allocaTaggedShiftedInt95 = or i64 %cusan_allocaShiftedPtrInt93, %cusan_allocaTagInt91
  %cusan_allocaTaggedShiftedPtr96 = inttoptr i64 %cusan_allocaTaggedShiftedInt95 to ptr
  %41 = alloca [12 x i8], align 16
  store i64 12, ptr %41, align 8, !cusan_inserted !317
  %cusan_allocaTagInt97 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt98 = ptrtoint ptr %41 to i64
  %cusan_allocaShiftedPtrInt99 = add i64 %cusan_allocaPtrInt98, 8
  %cusan_allocaShiftedPtr100 = inttoptr i64 %cusan_allocaShiftedPtrInt99 to ptr
  %cusan_allocaTaggedShiftedInt101 = or i64 %cusan_allocaShiftedPtrInt99, %cusan_allocaTagInt97
  %cusan_allocaTaggedShiftedPtr102 = inttoptr i64 %cusan_allocaTaggedShiftedInt101 to ptr
  %42 = alloca [12 x i8], align 16
  store i64 12, ptr %42, align 8, !cusan_inserted !317
  %cusan_allocaTagInt103 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt104 = ptrtoint ptr %42 to i64
  %cusan_allocaShiftedPtrInt105 = add i64 %cusan_allocaPtrInt104, 8
  %cusan_allocaShiftedPtr106 = inttoptr i64 %cusan_allocaShiftedPtrInt105 to ptr
  %cusan_allocaTaggedShiftedInt107 = or i64 %cusan_allocaShiftedPtrInt105, %cusan_allocaTagInt103
  %cusan_allocaTaggedShiftedPtr108 = inttoptr i64 %cusan_allocaTaggedShiftedInt107 to ptr
  %43 = alloca [12 x i8], align 16
  store i64 12, ptr %43, align 8, !cusan_inserted !317
  %cusan_allocaTagInt109 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt110 = ptrtoint ptr %43 to i64
  %cusan_allocaShiftedPtrInt111 = add i64 %cusan_allocaPtrInt110, 8
  %cusan_allocaShiftedPtr112 = inttoptr i64 %cusan_allocaShiftedPtrInt111 to ptr
  %cusan_allocaTaggedShiftedInt113 = or i64 %cusan_allocaShiftedPtrInt111, %cusan_allocaTagInt109
  %cusan_allocaTaggedShiftedPtr114 = inttoptr i64 %cusan_allocaTaggedShiftedInt113 to ptr
  %44 = alloca [12 x i8], align 16
  store i64 12, ptr %44, align 8, !cusan_inserted !317
  %cusan_allocaTagInt115 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt116 = ptrtoint ptr %44 to i64
  %cusan_allocaShiftedPtrInt117 = add i64 %cusan_allocaPtrInt116, 8
  %cusan_allocaShiftedPtr118 = inttoptr i64 %cusan_allocaShiftedPtrInt117 to ptr
  %cusan_allocaTaggedShiftedInt119 = or i64 %cusan_allocaShiftedPtrInt117, %cusan_allocaTagInt115
  %cusan_allocaTaggedShiftedPtr120 = inttoptr i64 %cusan_allocaTaggedShiftedInt119 to ptr
  %45 = alloca [12 x i8], align 16
  store i64 12, ptr %45, align 8, !cusan_inserted !317
  %cusan_allocaTagInt121 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt122 = ptrtoint ptr %45 to i64
  %cusan_allocaShiftedPtrInt123 = add i64 %cusan_allocaPtrInt122, 8
  %cusan_allocaShiftedPtr124 = inttoptr i64 %cusan_allocaShiftedPtrInt123 to ptr
  %cusan_allocaTaggedShiftedInt125 = or i64 %cusan_allocaShiftedPtrInt123, %cusan_allocaTagInt121
  %cusan_allocaTaggedShiftedPtr126 = inttoptr i64 %cusan_allocaTaggedShiftedInt125 to ptr
  %cusan_ptrInt = ptrtoint ptr %cusan_allocaTaggedShiftedPtr12 to i64
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr
  %cusan_isLocalShifted385 = lshr i64 %cusan_ptrInt, 48
  %cusan_isLocal386 = and i64 %cusan_isLocalShifted385, 1
  %cusan_dynOff387 = mul i64 %cusan_isLocal386, 8
  %cusan_dynOff388 = add i64 %cusan_dynOff387, 41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem
  %cusan_isLocali1 = trunc i64 %cusan_isLocal386 to i1
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1
  %cusan_tagPart389 = lshr i64 %cusan_ptrInt, %cusan_dynOff388
  %cusan_tag390 = and i64 %cusan_tagPart389, 63
  %cusan_alignMask = shl i64 8, %cusan_tag390
  %cusan_alignMask391 = sub i64 %cusan_alignMask, 1
  %cusan_alignMask392 = xor i64 %cusan_alignMask391, -1
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask392
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8
  %cusan_bound = add i64 %cusan_rawPtrInt, 8
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid393 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff394 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft395 = icmp slt i64 %cusan_accessOff394, 8
  %cusan_isInvalid396 = or i1 %cusan_isInvalid393, %cusan_isInvalidLeft395
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid396, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn397, label %mem.cont398, !prof !1092

mem.cont398:                                      ; preds = %cusan_warn397, %mem.cont
  store ptr %0, ptr %cusan_rawPtr, align 8, !origUse1 !1128, !cusan_instrumented !317
    #dbg_declare(ptr %26, !1129, !DIExpression(), !1130)
  %cusan_ptrInt399 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr18 to i64
  %cusan_isInvalidPtr400 = icmp uge i64 %cusan_ptrInt399, -9223372036854775808
  %cusan_rawPtrInt401 = and i64 %cusan_ptrInt399, -1152640029630136321
  %cusan_rawPtr402 = inttoptr i64 %cusan_rawPtrInt401 to ptr
  %cusan_isLocalShifted403 = lshr i64 %cusan_ptrInt399, 48
  %cusan_isLocal404 = and i64 %cusan_isLocalShifted403, 1
  %cusan_dynOff405 = mul i64 %cusan_isLocal404, 8
  %cusan_dynOff406 = add i64 %cusan_dynOff405, 41
  %cusan_ptrEpoch407 = lshr i64 %cusan_ptrInt399, 54
  %cusan_ptrEpochCast408 = trunc i64 %cusan_ptrEpoch407 to i8
  %cusan_isEpochInvalid409 = icmp ugt i8 %cusan_ptrEpochCast408, %cusan_epochRem
  %cusan_isLocali1410 = trunc i64 %cusan_isLocal404 to i1
  %cusan_isEpochInvalidOrPtr411 = and i1 %cusan_isEpochInvalid409, %cusan_isLocali1410
  %cusan_tagPart412 = lshr i64 %cusan_ptrInt399, %cusan_dynOff406
  %cusan_tag413 = and i64 %cusan_tagPart412, 63
  %cusan_alignMask414 = shl i64 8, %cusan_tag413
  %cusan_alignMask415 = sub i64 %cusan_alignMask414, 1
  %cusan_alignMask416 = xor i64 %cusan_alignMask415, -1
  %cusan_alignedPtrInt417 = and i64 %cusan_rawPtrInt401, %cusan_alignMask416
  %cusan_alignedPtr418 = inttoptr i64 %cusan_alignedPtrInt417 to ptr
  %cusan_exactSize419 = load i64, ptr %cusan_alignedPtr418, align 8
  %cusan_bound420 = add i64 %cusan_rawPtrInt401, 8
  %cusan_sizeBound421 = add i64 %cusan_alignedPtrInt417, %cusan_exactSize419
  %cusan_isInvalid422 = icmp ugt i64 %cusan_bound420, %cusan_sizeBound421
  %cusan_accessOff423 = sub i64 %cusan_rawPtrInt401, %cusan_alignedPtrInt417
  %cusan_isInvalidLeft424 = icmp slt i64 %cusan_accessOff423, 8
  %cusan_isInvalid425 = or i1 %cusan_isInvalid422, %cusan_isInvalidLeft424
  %cusan_isInvalidFinal426 = or i1 %cusan_isInvalid425, %cusan_isInvalidPtr400
  %cusan_isInvalidOrEpoch427 = or i1 %cusan_isInvalidFinal426, %cusan_isEpochInvalidOrPtr411
  br i1 %cusan_isInvalidOrEpoch427, label %cusan_warn428, label %mem.cont429, !prof !1092

mem.cont429:                                      ; preds = %cusan_warn428, %mem.cont398
  store ptr %1, ptr %cusan_rawPtr402, align 8, !origUse1 !1131, !cusan_instrumented !317
    #dbg_declare(ptr %27, !1132, !DIExpression(), !1133)
  %cusan_ptrInt430 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr24 to i64
  %cusan_isInvalidPtr431 = icmp uge i64 %cusan_ptrInt430, -9223372036854775808
  %cusan_rawPtrInt432 = and i64 %cusan_ptrInt430, -1152640029630136321
  %cusan_rawPtr433 = inttoptr i64 %cusan_rawPtrInt432 to ptr
  %cusan_isLocalShifted434 = lshr i64 %cusan_ptrInt430, 48
  %cusan_isLocal435 = and i64 %cusan_isLocalShifted434, 1
  %cusan_dynOff436 = mul i64 %cusan_isLocal435, 8
  %cusan_dynOff437 = add i64 %cusan_dynOff436, 41
  %cusan_ptrEpoch438 = lshr i64 %cusan_ptrInt430, 54
  %cusan_ptrEpochCast439 = trunc i64 %cusan_ptrEpoch438 to i8
  %cusan_isEpochInvalid440 = icmp ugt i8 %cusan_ptrEpochCast439, %cusan_epochRem
  %cusan_isLocali1441 = trunc i64 %cusan_isLocal435 to i1
  %cusan_isEpochInvalidOrPtr442 = and i1 %cusan_isEpochInvalid440, %cusan_isLocali1441
  %cusan_tagPart443 = lshr i64 %cusan_ptrInt430, %cusan_dynOff437
  %cusan_tag444 = and i64 %cusan_tagPart443, 63
  %cusan_alignMask445 = shl i64 8, %cusan_tag444
  %cusan_alignMask446 = sub i64 %cusan_alignMask445, 1
  %cusan_alignMask447 = xor i64 %cusan_alignMask446, -1
  %cusan_alignedPtrInt448 = and i64 %cusan_rawPtrInt432, %cusan_alignMask447
  %cusan_alignedPtr449 = inttoptr i64 %cusan_alignedPtrInt448 to ptr
  %cusan_exactSize450 = load i64, ptr %cusan_alignedPtr449, align 8
  %cusan_bound451 = add i64 %cusan_rawPtrInt432, 8
  %cusan_sizeBound452 = add i64 %cusan_alignedPtrInt448, %cusan_exactSize450
  %cusan_isInvalid453 = icmp ugt i64 %cusan_bound451, %cusan_sizeBound452
  %cusan_accessOff454 = sub i64 %cusan_rawPtrInt432, %cusan_alignedPtrInt448
  %cusan_isInvalidLeft455 = icmp slt i64 %cusan_accessOff454, 8
  %cusan_isInvalid456 = or i1 %cusan_isInvalid453, %cusan_isInvalidLeft455
  %cusan_isInvalidFinal457 = or i1 %cusan_isInvalid456, %cusan_isInvalidPtr431
  %cusan_isInvalidOrEpoch458 = or i1 %cusan_isInvalidFinal457, %cusan_isEpochInvalidOrPtr442
  br i1 %cusan_isInvalidOrEpoch458, label %cusan_warn459, label %mem.cont460, !prof !1092

mem.cont460:                                      ; preds = %cusan_warn459, %mem.cont429
  store ptr %2, ptr %cusan_rawPtr433, align 8, !origUse1 !1134, !cusan_instrumented !317
    #dbg_declare(ptr %28, !1135, !DIExpression(), !1136)
  %cusan_ptrInt461 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr30 to i64
  %cusan_isInvalidPtr462 = icmp uge i64 %cusan_ptrInt461, -9223372036854775808
  %cusan_rawPtrInt463 = and i64 %cusan_ptrInt461, -1152640029630136321
  %cusan_rawPtr464 = inttoptr i64 %cusan_rawPtrInt463 to ptr
  %cusan_isLocalShifted465 = lshr i64 %cusan_ptrInt461, 48
  %cusan_isLocal466 = and i64 %cusan_isLocalShifted465, 1
  %cusan_dynOff467 = mul i64 %cusan_isLocal466, 8
  %cusan_dynOff468 = add i64 %cusan_dynOff467, 41
  %cusan_ptrEpoch469 = lshr i64 %cusan_ptrInt461, 54
  %cusan_ptrEpochCast470 = trunc i64 %cusan_ptrEpoch469 to i8
  %cusan_isEpochInvalid471 = icmp ugt i8 %cusan_ptrEpochCast470, %cusan_epochRem
  %cusan_isLocali1472 = trunc i64 %cusan_isLocal466 to i1
  %cusan_isEpochInvalidOrPtr473 = and i1 %cusan_isEpochInvalid471, %cusan_isLocali1472
  %cusan_tagPart474 = lshr i64 %cusan_ptrInt461, %cusan_dynOff468
  %cusan_tag475 = and i64 %cusan_tagPart474, 63
  %cusan_alignMask476 = shl i64 8, %cusan_tag475
  %cusan_alignMask477 = sub i64 %cusan_alignMask476, 1
  %cusan_alignMask478 = xor i64 %cusan_alignMask477, -1
  %cusan_alignedPtrInt479 = and i64 %cusan_rawPtrInt463, %cusan_alignMask478
  %cusan_alignedPtr480 = inttoptr i64 %cusan_alignedPtrInt479 to ptr
  %cusan_exactSize481 = load i64, ptr %cusan_alignedPtr480, align 8
  %cusan_bound482 = add i64 %cusan_rawPtrInt463, 8
  %cusan_sizeBound483 = add i64 %cusan_alignedPtrInt479, %cusan_exactSize481
  %cusan_isInvalid484 = icmp ugt i64 %cusan_bound482, %cusan_sizeBound483
  %cusan_accessOff485 = sub i64 %cusan_rawPtrInt463, %cusan_alignedPtrInt479
  %cusan_isInvalidLeft486 = icmp slt i64 %cusan_accessOff485, 8
  %cusan_isInvalid487 = or i1 %cusan_isInvalid484, %cusan_isInvalidLeft486
  %cusan_isInvalidFinal488 = or i1 %cusan_isInvalid487, %cusan_isInvalidPtr462
  %cusan_isInvalidOrEpoch489 = or i1 %cusan_isInvalidFinal488, %cusan_isEpochInvalidOrPtr473
  br i1 %cusan_isInvalidOrEpoch489, label %cusan_warn490, label %mem.cont491, !prof !1092

mem.cont491:                                      ; preds = %cusan_warn490, %mem.cont460
  store ptr %3, ptr %cusan_rawPtr464, align 8, !origUse1 !1137, !cusan_instrumented !317
    #dbg_declare(ptr %29, !1138, !DIExpression(), !1139)
  %cusan_ptrInt492 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr36 to i64
  %cusan_isInvalidPtr493 = icmp uge i64 %cusan_ptrInt492, -9223372036854775808
  %cusan_rawPtrInt494 = and i64 %cusan_ptrInt492, -1152640029630136321
  %cusan_rawPtr495 = inttoptr i64 %cusan_rawPtrInt494 to ptr
  %cusan_isLocalShifted496 = lshr i64 %cusan_ptrInt492, 48
  %cusan_isLocal497 = and i64 %cusan_isLocalShifted496, 1
  %cusan_dynOff498 = mul i64 %cusan_isLocal497, 8
  %cusan_dynOff499 = add i64 %cusan_dynOff498, 41
  %cusan_ptrEpoch500 = lshr i64 %cusan_ptrInt492, 54
  %cusan_ptrEpochCast501 = trunc i64 %cusan_ptrEpoch500 to i8
  %cusan_isEpochInvalid502 = icmp ugt i8 %cusan_ptrEpochCast501, %cusan_epochRem
  %cusan_isLocali1503 = trunc i64 %cusan_isLocal497 to i1
  %cusan_isEpochInvalidOrPtr504 = and i1 %cusan_isEpochInvalid502, %cusan_isLocali1503
  %cusan_tagPart505 = lshr i64 %cusan_ptrInt492, %cusan_dynOff499
  %cusan_tag506 = and i64 %cusan_tagPart505, 63
  %cusan_alignMask507 = shl i64 8, %cusan_tag506
  %cusan_alignMask508 = sub i64 %cusan_alignMask507, 1
  %cusan_alignMask509 = xor i64 %cusan_alignMask508, -1
  %cusan_alignedPtrInt510 = and i64 %cusan_rawPtrInt494, %cusan_alignMask509
  %cusan_alignedPtr511 = inttoptr i64 %cusan_alignedPtrInt510 to ptr
  %cusan_exactSize512 = load i64, ptr %cusan_alignedPtr511, align 8
  %cusan_bound513 = add i64 %cusan_rawPtrInt494, 8
  %cusan_sizeBound514 = add i64 %cusan_alignedPtrInt510, %cusan_exactSize512
  %cusan_isInvalid515 = icmp ugt i64 %cusan_bound513, %cusan_sizeBound514
  %cusan_accessOff516 = sub i64 %cusan_rawPtrInt494, %cusan_alignedPtrInt510
  %cusan_isInvalidLeft517 = icmp slt i64 %cusan_accessOff516, 8
  %cusan_isInvalid518 = or i1 %cusan_isInvalid515, %cusan_isInvalidLeft517
  %cusan_isInvalidFinal519 = or i1 %cusan_isInvalid518, %cusan_isInvalidPtr493
  %cusan_isInvalidOrEpoch520 = or i1 %cusan_isInvalidFinal519, %cusan_isEpochInvalidOrPtr504
  br i1 %cusan_isInvalidOrEpoch520, label %cusan_warn521, label %mem.cont522, !prof !1092

mem.cont522:                                      ; preds = %cusan_warn521, %mem.cont491
  store ptr %4, ptr %cusan_rawPtr495, align 8, !origUse1 !1140, !cusan_instrumented !317
    #dbg_declare(ptr %30, !1141, !DIExpression(), !1142)
  %cusan_ptrInt523 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr42 to i64
  %cusan_isInvalidPtr524 = icmp uge i64 %cusan_ptrInt523, -9223372036854775808
  %cusan_rawPtrInt525 = and i64 %cusan_ptrInt523, -1152640029630136321
  %cusan_rawPtr526 = inttoptr i64 %cusan_rawPtrInt525 to ptr
  %cusan_isLocalShifted527 = lshr i64 %cusan_ptrInt523, 48
  %cusan_isLocal528 = and i64 %cusan_isLocalShifted527, 1
  %cusan_dynOff529 = mul i64 %cusan_isLocal528, 8
  %cusan_dynOff530 = add i64 %cusan_dynOff529, 41
  %cusan_ptrEpoch531 = lshr i64 %cusan_ptrInt523, 54
  %cusan_ptrEpochCast532 = trunc i64 %cusan_ptrEpoch531 to i8
  %cusan_isEpochInvalid533 = icmp ugt i8 %cusan_ptrEpochCast532, %cusan_epochRem
  %cusan_isLocali1534 = trunc i64 %cusan_isLocal528 to i1
  %cusan_isEpochInvalidOrPtr535 = and i1 %cusan_isEpochInvalid533, %cusan_isLocali1534
  %cusan_tagPart536 = lshr i64 %cusan_ptrInt523, %cusan_dynOff530
  %cusan_tag537 = and i64 %cusan_tagPart536, 63
  %cusan_alignMask538 = shl i64 8, %cusan_tag537
  %cusan_alignMask539 = sub i64 %cusan_alignMask538, 1
  %cusan_alignMask540 = xor i64 %cusan_alignMask539, -1
  %cusan_alignedPtrInt541 = and i64 %cusan_rawPtrInt525, %cusan_alignMask540
  %cusan_alignedPtr542 = inttoptr i64 %cusan_alignedPtrInt541 to ptr
  %cusan_exactSize543 = load i64, ptr %cusan_alignedPtr542, align 8
  %cusan_bound544 = add i64 %cusan_rawPtrInt525, 8
  %cusan_sizeBound545 = add i64 %cusan_alignedPtrInt541, %cusan_exactSize543
  %cusan_isInvalid546 = icmp ugt i64 %cusan_bound544, %cusan_sizeBound545
  %cusan_accessOff547 = sub i64 %cusan_rawPtrInt525, %cusan_alignedPtrInt541
  %cusan_isInvalidLeft548 = icmp slt i64 %cusan_accessOff547, 8
  %cusan_isInvalid549 = or i1 %cusan_isInvalid546, %cusan_isInvalidLeft548
  %cusan_isInvalidFinal550 = or i1 %cusan_isInvalid549, %cusan_isInvalidPtr524
  %cusan_isInvalidOrEpoch551 = or i1 %cusan_isInvalidFinal550, %cusan_isEpochInvalidOrPtr535
  br i1 %cusan_isInvalidOrEpoch551, label %cusan_warn552, label %mem.cont553, !prof !1092

mem.cont553:                                      ; preds = %cusan_warn552, %mem.cont522
  store ptr %5, ptr %cusan_rawPtr526, align 8, !origUse1 !1143, !cusan_instrumented !317
    #dbg_declare(ptr %31, !1144, !DIExpression(), !1145)
  %cusan_ptrInt554 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr48 to i64
  %cusan_isInvalidPtr555 = icmp uge i64 %cusan_ptrInt554, -9223372036854775808
  %cusan_rawPtrInt556 = and i64 %cusan_ptrInt554, -1152640029630136321
  %cusan_rawPtr557 = inttoptr i64 %cusan_rawPtrInt556 to ptr
  %cusan_isLocalShifted558 = lshr i64 %cusan_ptrInt554, 48
  %cusan_isLocal559 = and i64 %cusan_isLocalShifted558, 1
  %cusan_dynOff560 = mul i64 %cusan_isLocal559, 8
  %cusan_dynOff561 = add i64 %cusan_dynOff560, 41
  %cusan_ptrEpoch562 = lshr i64 %cusan_ptrInt554, 54
  %cusan_ptrEpochCast563 = trunc i64 %cusan_ptrEpoch562 to i8
  %cusan_isEpochInvalid564 = icmp ugt i8 %cusan_ptrEpochCast563, %cusan_epochRem
  %cusan_isLocali1565 = trunc i64 %cusan_isLocal559 to i1
  %cusan_isEpochInvalidOrPtr566 = and i1 %cusan_isEpochInvalid564, %cusan_isLocali1565
  %cusan_tagPart567 = lshr i64 %cusan_ptrInt554, %cusan_dynOff561
  %cusan_tag568 = and i64 %cusan_tagPart567, 63
  %cusan_alignMask569 = shl i64 8, %cusan_tag568
  %cusan_alignMask570 = sub i64 %cusan_alignMask569, 1
  %cusan_alignMask571 = xor i64 %cusan_alignMask570, -1
  %cusan_alignedPtrInt572 = and i64 %cusan_rawPtrInt556, %cusan_alignMask571
  %cusan_alignedPtr573 = inttoptr i64 %cusan_alignedPtrInt572 to ptr
  %cusan_exactSize574 = load i64, ptr %cusan_alignedPtr573, align 8
  %cusan_bound575 = add i64 %cusan_rawPtrInt556, 8
  %cusan_sizeBound576 = add i64 %cusan_alignedPtrInt572, %cusan_exactSize574
  %cusan_isInvalid577 = icmp ugt i64 %cusan_bound575, %cusan_sizeBound576
  %cusan_accessOff578 = sub i64 %cusan_rawPtrInt556, %cusan_alignedPtrInt572
  %cusan_isInvalidLeft579 = icmp slt i64 %cusan_accessOff578, 8
  %cusan_isInvalid580 = or i1 %cusan_isInvalid577, %cusan_isInvalidLeft579
  %cusan_isInvalidFinal581 = or i1 %cusan_isInvalid580, %cusan_isInvalidPtr555
  %cusan_isInvalidOrEpoch582 = or i1 %cusan_isInvalidFinal581, %cusan_isEpochInvalidOrPtr566
  br i1 %cusan_isInvalidOrEpoch582, label %cusan_warn583, label %mem.cont584, !prof !1092

mem.cont584:                                      ; preds = %cusan_warn583, %mem.cont553
  store ptr %6, ptr %cusan_rawPtr557, align 8, !origUse1 !1146, !cusan_instrumented !317
    #dbg_declare(ptr %32, !1147, !DIExpression(), !1148)
  %cusan_ptrInt585 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr54 to i64
  %cusan_isInvalidPtr586 = icmp uge i64 %cusan_ptrInt585, -9223372036854775808
  %cusan_rawPtrInt587 = and i64 %cusan_ptrInt585, -1152640029630136321
  %cusan_rawPtr588 = inttoptr i64 %cusan_rawPtrInt587 to ptr
  %cusan_isLocalShifted589 = lshr i64 %cusan_ptrInt585, 48
  %cusan_isLocal590 = and i64 %cusan_isLocalShifted589, 1
  %cusan_dynOff591 = mul i64 %cusan_isLocal590, 8
  %cusan_dynOff592 = add i64 %cusan_dynOff591, 41
  %cusan_ptrEpoch593 = lshr i64 %cusan_ptrInt585, 54
  %cusan_ptrEpochCast594 = trunc i64 %cusan_ptrEpoch593 to i8
  %cusan_isEpochInvalid595 = icmp ugt i8 %cusan_ptrEpochCast594, %cusan_epochRem
  %cusan_isLocali1596 = trunc i64 %cusan_isLocal590 to i1
  %cusan_isEpochInvalidOrPtr597 = and i1 %cusan_isEpochInvalid595, %cusan_isLocali1596
  %cusan_tagPart598 = lshr i64 %cusan_ptrInt585, %cusan_dynOff592
  %cusan_tag599 = and i64 %cusan_tagPart598, 63
  %cusan_alignMask600 = shl i64 8, %cusan_tag599
  %cusan_alignMask601 = sub i64 %cusan_alignMask600, 1
  %cusan_alignMask602 = xor i64 %cusan_alignMask601, -1
  %cusan_alignedPtrInt603 = and i64 %cusan_rawPtrInt587, %cusan_alignMask602
  %cusan_alignedPtr604 = inttoptr i64 %cusan_alignedPtrInt603 to ptr
  %cusan_exactSize605 = load i64, ptr %cusan_alignedPtr604, align 8
  %cusan_bound606 = add i64 %cusan_rawPtrInt587, 8
  %cusan_sizeBound607 = add i64 %cusan_alignedPtrInt603, %cusan_exactSize605
  %cusan_isInvalid608 = icmp ugt i64 %cusan_bound606, %cusan_sizeBound607
  %cusan_accessOff609 = sub i64 %cusan_rawPtrInt587, %cusan_alignedPtrInt603
  %cusan_isInvalidLeft610 = icmp slt i64 %cusan_accessOff609, 8
  %cusan_isInvalid611 = or i1 %cusan_isInvalid608, %cusan_isInvalidLeft610
  %cusan_isInvalidFinal612 = or i1 %cusan_isInvalid611, %cusan_isInvalidPtr586
  %cusan_isInvalidOrEpoch613 = or i1 %cusan_isInvalidFinal612, %cusan_isEpochInvalidOrPtr597
  br i1 %cusan_isInvalidOrEpoch613, label %cusan_warn614, label %mem.cont615, !prof !1092

mem.cont615:                                      ; preds = %cusan_warn614, %mem.cont584
  store ptr %7, ptr %cusan_rawPtr588, align 8, !origUse1 !1149, !cusan_instrumented !317
    #dbg_declare(ptr %33, !1150, !DIExpression(), !1151)
  %cusan_ptrInt616 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr60 to i64
  %cusan_isInvalidPtr617 = icmp uge i64 %cusan_ptrInt616, -9223372036854775808
  %cusan_rawPtrInt618 = and i64 %cusan_ptrInt616, -1152640029630136321
  %cusan_rawPtr619 = inttoptr i64 %cusan_rawPtrInt618 to ptr
  %cusan_isLocalShifted620 = lshr i64 %cusan_ptrInt616, 48
  %cusan_isLocal621 = and i64 %cusan_isLocalShifted620, 1
  %cusan_dynOff622 = mul i64 %cusan_isLocal621, 8
  %cusan_dynOff623 = add i64 %cusan_dynOff622, 41
  %cusan_ptrEpoch624 = lshr i64 %cusan_ptrInt616, 54
  %cusan_ptrEpochCast625 = trunc i64 %cusan_ptrEpoch624 to i8
  %cusan_isEpochInvalid626 = icmp ugt i8 %cusan_ptrEpochCast625, %cusan_epochRem
  %cusan_isLocali1627 = trunc i64 %cusan_isLocal621 to i1
  %cusan_isEpochInvalidOrPtr628 = and i1 %cusan_isEpochInvalid626, %cusan_isLocali1627
  %cusan_tagPart629 = lshr i64 %cusan_ptrInt616, %cusan_dynOff623
  %cusan_tag630 = and i64 %cusan_tagPart629, 63
  %cusan_alignMask631 = shl i64 8, %cusan_tag630
  %cusan_alignMask632 = sub i64 %cusan_alignMask631, 1
  %cusan_alignMask633 = xor i64 %cusan_alignMask632, -1
  %cusan_alignedPtrInt634 = and i64 %cusan_rawPtrInt618, %cusan_alignMask633
  %cusan_alignedPtr635 = inttoptr i64 %cusan_alignedPtrInt634 to ptr
  %cusan_exactSize636 = load i64, ptr %cusan_alignedPtr635, align 8
  %cusan_bound637 = add i64 %cusan_rawPtrInt618, 8
  %cusan_sizeBound638 = add i64 %cusan_alignedPtrInt634, %cusan_exactSize636
  %cusan_isInvalid639 = icmp ugt i64 %cusan_bound637, %cusan_sizeBound638
  %cusan_accessOff640 = sub i64 %cusan_rawPtrInt618, %cusan_alignedPtrInt634
  %cusan_isInvalidLeft641 = icmp slt i64 %cusan_accessOff640, 8
  %cusan_isInvalid642 = or i1 %cusan_isInvalid639, %cusan_isInvalidLeft641
  %cusan_isInvalidFinal643 = or i1 %cusan_isInvalid642, %cusan_isInvalidPtr617
  %cusan_isInvalidOrEpoch644 = or i1 %cusan_isInvalidFinal643, %cusan_isEpochInvalidOrPtr628
  br i1 %cusan_isInvalidOrEpoch644, label %cusan_warn645, label %mem.cont646, !prof !1092

mem.cont646:                                      ; preds = %cusan_warn645, %mem.cont615
  store ptr %8, ptr %cusan_rawPtr619, align 8, !origUse1 !1152, !cusan_instrumented !317
    #dbg_declare(ptr %34, !1153, !DIExpression(), !1154)
  %cusan_ptrInt647 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr66 to i64
  %cusan_isInvalidPtr648 = icmp uge i64 %cusan_ptrInt647, -9223372036854775808
  %cusan_rawPtrInt649 = and i64 %cusan_ptrInt647, -1152640029630136321
  %cusan_rawPtr650 = inttoptr i64 %cusan_rawPtrInt649 to ptr
  %cusan_isLocalShifted651 = lshr i64 %cusan_ptrInt647, 48
  %cusan_isLocal652 = and i64 %cusan_isLocalShifted651, 1
  %cusan_dynOff653 = mul i64 %cusan_isLocal652, 8
  %cusan_dynOff654 = add i64 %cusan_dynOff653, 41
  %cusan_ptrEpoch655 = lshr i64 %cusan_ptrInt647, 54
  %cusan_ptrEpochCast656 = trunc i64 %cusan_ptrEpoch655 to i8
  %cusan_isEpochInvalid657 = icmp ugt i8 %cusan_ptrEpochCast656, %cusan_epochRem
  %cusan_isLocali1658 = trunc i64 %cusan_isLocal652 to i1
  %cusan_isEpochInvalidOrPtr659 = and i1 %cusan_isEpochInvalid657, %cusan_isLocali1658
  %cusan_tagPart660 = lshr i64 %cusan_ptrInt647, %cusan_dynOff654
  %cusan_tag661 = and i64 %cusan_tagPart660, 63
  %cusan_alignMask662 = shl i64 8, %cusan_tag661
  %cusan_alignMask663 = sub i64 %cusan_alignMask662, 1
  %cusan_alignMask664 = xor i64 %cusan_alignMask663, -1
  %cusan_alignedPtrInt665 = and i64 %cusan_rawPtrInt649, %cusan_alignMask664
  %cusan_alignedPtr666 = inttoptr i64 %cusan_alignedPtrInt665 to ptr
  %cusan_exactSize667 = load i64, ptr %cusan_alignedPtr666, align 8
  %cusan_bound668 = add i64 %cusan_rawPtrInt649, 8
  %cusan_sizeBound669 = add i64 %cusan_alignedPtrInt665, %cusan_exactSize667
  %cusan_isInvalid670 = icmp ugt i64 %cusan_bound668, %cusan_sizeBound669
  %cusan_accessOff671 = sub i64 %cusan_rawPtrInt649, %cusan_alignedPtrInt665
  %cusan_isInvalidLeft672 = icmp slt i64 %cusan_accessOff671, 8
  %cusan_isInvalid673 = or i1 %cusan_isInvalid670, %cusan_isInvalidLeft672
  %cusan_isInvalidFinal674 = or i1 %cusan_isInvalid673, %cusan_isInvalidPtr648
  %cusan_isInvalidOrEpoch675 = or i1 %cusan_isInvalidFinal674, %cusan_isEpochInvalidOrPtr659
  br i1 %cusan_isInvalidOrEpoch675, label %cusan_warn676, label %mem.cont677, !prof !1092

mem.cont677:                                      ; preds = %cusan_warn676, %mem.cont646
  store ptr %9, ptr %cusan_rawPtr650, align 8, !origUse1 !1155, !cusan_instrumented !317
    #dbg_declare(ptr %35, !1156, !DIExpression(), !1157)
  %cusan_ptrInt678 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr72 to i64
  %cusan_isInvalidPtr679 = icmp uge i64 %cusan_ptrInt678, -9223372036854775808
  %cusan_rawPtrInt680 = and i64 %cusan_ptrInt678, -1152640029630136321
  %cusan_rawPtr681 = inttoptr i64 %cusan_rawPtrInt680 to ptr
  %cusan_isLocalShifted682 = lshr i64 %cusan_ptrInt678, 48
  %cusan_isLocal683 = and i64 %cusan_isLocalShifted682, 1
  %cusan_dynOff684 = mul i64 %cusan_isLocal683, 8
  %cusan_dynOff685 = add i64 %cusan_dynOff684, 41
  %cusan_ptrEpoch686 = lshr i64 %cusan_ptrInt678, 54
  %cusan_ptrEpochCast687 = trunc i64 %cusan_ptrEpoch686 to i8
  %cusan_isEpochInvalid688 = icmp ugt i8 %cusan_ptrEpochCast687, %cusan_epochRem
  %cusan_isLocali1689 = trunc i64 %cusan_isLocal683 to i1
  %cusan_isEpochInvalidOrPtr690 = and i1 %cusan_isEpochInvalid688, %cusan_isLocali1689
  %cusan_tagPart691 = lshr i64 %cusan_ptrInt678, %cusan_dynOff685
  %cusan_tag692 = and i64 %cusan_tagPart691, 63
  %cusan_alignMask693 = shl i64 8, %cusan_tag692
  %cusan_alignMask694 = sub i64 %cusan_alignMask693, 1
  %cusan_alignMask695 = xor i64 %cusan_alignMask694, -1
  %cusan_alignedPtrInt696 = and i64 %cusan_rawPtrInt680, %cusan_alignMask695
  %cusan_alignedPtr697 = inttoptr i64 %cusan_alignedPtrInt696 to ptr
  %cusan_exactSize698 = load i64, ptr %cusan_alignedPtr697, align 8
  %cusan_bound699 = add i64 %cusan_rawPtrInt680, 8
  %cusan_sizeBound700 = add i64 %cusan_alignedPtrInt696, %cusan_exactSize698
  %cusan_isInvalid701 = icmp ugt i64 %cusan_bound699, %cusan_sizeBound700
  %cusan_accessOff702 = sub i64 %cusan_rawPtrInt680, %cusan_alignedPtrInt696
  %cusan_isInvalidLeft703 = icmp slt i64 %cusan_accessOff702, 8
  %cusan_isInvalid704 = or i1 %cusan_isInvalid701, %cusan_isInvalidLeft703
  %cusan_isInvalidFinal705 = or i1 %cusan_isInvalid704, %cusan_isInvalidPtr679
  %cusan_isInvalidOrEpoch706 = or i1 %cusan_isInvalidFinal705, %cusan_isEpochInvalidOrPtr690
  br i1 %cusan_isInvalidOrEpoch706, label %cusan_warn707, label %mem.cont708, !prof !1092

mem.cont708:                                      ; preds = %cusan_warn707, %mem.cont677
  store ptr %10, ptr %cusan_rawPtr681, align 8, !origUse1 !1158, !cusan_instrumented !317
    #dbg_declare(ptr %36, !1159, !DIExpression(), !1160)
    #dbg_declare(ptr %37, !1161, !DIExpression(), !1162)
  %46 = call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1163
  %47 = call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !1166
  %48 = mul nuw nsw i32 %46, %47, !dbg !1169
  %49 = call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !1170
  %50 = add nuw nsw i32 %48, %49, !dbg !1173
  %cusan_ptrInt709 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1162
  %cusan_isInvalidPtr710 = icmp uge i64 %cusan_ptrInt709, -9223372036854775808, !dbg !1162
  %cusan_rawPtrInt711 = and i64 %cusan_ptrInt709, -1152640029630136321, !dbg !1162
  %cusan_rawPtr712 = inttoptr i64 %cusan_rawPtrInt711 to ptr, !dbg !1162
  %cusan_isLocalShifted713 = lshr i64 %cusan_ptrInt709, 48, !dbg !1162
  %cusan_isLocal714 = and i64 %cusan_isLocalShifted713, 1, !dbg !1162
  %cusan_dynOff715 = mul i64 %cusan_isLocal714, 8, !dbg !1162
  %cusan_dynOff716 = add i64 %cusan_dynOff715, 41, !dbg !1162
  %cusan_ptrEpoch717 = lshr i64 %cusan_ptrInt709, 54, !dbg !1162
  %cusan_ptrEpochCast718 = trunc i64 %cusan_ptrEpoch717 to i8, !dbg !1162
  %cusan_isEpochInvalid719 = icmp ugt i8 %cusan_ptrEpochCast718, %cusan_epochRem, !dbg !1162
  %cusan_isLocali1720 = trunc i64 %cusan_isLocal714 to i1, !dbg !1162
  %cusan_isEpochInvalidOrPtr721 = and i1 %cusan_isEpochInvalid719, %cusan_isLocali1720, !dbg !1162
  %cusan_tagPart722 = lshr i64 %cusan_ptrInt709, %cusan_dynOff716, !dbg !1162
  %cusan_tag723 = and i64 %cusan_tagPart722, 63, !dbg !1162
  %cusan_alignMask724 = shl i64 8, %cusan_tag723, !dbg !1162
  %cusan_alignMask725 = sub i64 %cusan_alignMask724, 1, !dbg !1162
  %cusan_alignMask726 = xor i64 %cusan_alignMask725, -1, !dbg !1162
  %cusan_alignedPtrInt727 = and i64 %cusan_rawPtrInt711, %cusan_alignMask726, !dbg !1162
  %cusan_alignedPtr728 = inttoptr i64 %cusan_alignedPtrInt727 to ptr, !dbg !1162
  %cusan_exactSize729 = load i64, ptr %cusan_alignedPtr728, align 8, !dbg !1162
  %cusan_bound730 = add i64 %cusan_rawPtrInt711, 4, !dbg !1162
  %cusan_sizeBound731 = add i64 %cusan_alignedPtrInt727, %cusan_exactSize729, !dbg !1162
  %cusan_isInvalid732 = icmp ugt i64 %cusan_bound730, %cusan_sizeBound731, !dbg !1162
  %cusan_accessOff733 = sub i64 %cusan_rawPtrInt711, %cusan_alignedPtrInt727, !dbg !1162
  %cusan_isInvalidLeft734 = icmp slt i64 %cusan_accessOff733, 8, !dbg !1162
  %cusan_isInvalid735 = or i1 %cusan_isInvalid732, %cusan_isInvalidLeft734, !dbg !1162
  %cusan_isInvalidFinal736 = or i1 %cusan_isInvalid735, %cusan_isInvalidPtr710, !dbg !1162
  %cusan_isInvalidOrEpoch737 = or i1 %cusan_isInvalidFinal736, %cusan_isEpochInvalidOrPtr721, !dbg !1162
  br i1 %cusan_isInvalidOrEpoch737, label %cusan_warn738, label %mem.cont739, !dbg !1162, !prof !1092

mem.cont739:                                      ; preds = %cusan_warn738, %mem.cont708
  store i32 %50, ptr %cusan_rawPtr712, align 4, !dbg !1162, !origUse1 !1174, !cusan_instrumented !317
    #dbg_declare(ptr %38, !1175, !DIExpression(), !1176)
    #dbg_declare(ptr %39, !1177, !DIExpression(), !1178)
    #dbg_declare(ptr %40, !1179, !DIExpression(), !1180)
  %cusan_ptrInt740 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr96 to i64, !dbg !1180
  %cusan_isInvalidPtr741 = icmp uge i64 %cusan_ptrInt740, -9223372036854775808, !dbg !1180
  %cusan_rawPtrInt742 = and i64 %cusan_ptrInt740, -1152640029630136321, !dbg !1180
  %cusan_rawPtr743 = inttoptr i64 %cusan_rawPtrInt742 to ptr, !dbg !1180
  %cusan_isLocalShifted744 = lshr i64 %cusan_ptrInt740, 48, !dbg !1180
  %cusan_isLocal745 = and i64 %cusan_isLocalShifted744, 1, !dbg !1180
  %cusan_dynOff746 = mul i64 %cusan_isLocal745, 8, !dbg !1180
  %cusan_dynOff747 = add i64 %cusan_dynOff746, 41, !dbg !1180
  %cusan_ptrEpoch748 = lshr i64 %cusan_ptrInt740, 54, !dbg !1180
  %cusan_ptrEpochCast749 = trunc i64 %cusan_ptrEpoch748 to i8, !dbg !1180
  %cusan_isEpochInvalid750 = icmp ugt i8 %cusan_ptrEpochCast749, %cusan_epochRem, !dbg !1180
  %cusan_isLocali1751 = trunc i64 %cusan_isLocal745 to i1, !dbg !1180
  %cusan_isEpochInvalidOrPtr752 = and i1 %cusan_isEpochInvalid750, %cusan_isLocali1751, !dbg !1180
  %cusan_tagPart753 = lshr i64 %cusan_ptrInt740, %cusan_dynOff747, !dbg !1180
  %cusan_tag754 = and i64 %cusan_tagPart753, 63, !dbg !1180
  %cusan_alignMask755 = shl i64 8, %cusan_tag754, !dbg !1180
  %cusan_alignMask756 = sub i64 %cusan_alignMask755, 1, !dbg !1180
  %cusan_alignMask757 = xor i64 %cusan_alignMask756, -1, !dbg !1180
  %cusan_alignedPtrInt758 = and i64 %cusan_rawPtrInt742, %cusan_alignMask757, !dbg !1180
  %cusan_alignedPtr759 = inttoptr i64 %cusan_alignedPtrInt758 to ptr, !dbg !1180
  %cusan_exactSize760 = load i64, ptr %cusan_alignedPtr759, align 8, !dbg !1180
  %cusan_bound761 = add i64 %cusan_rawPtrInt742, 4, !dbg !1180
  %cusan_sizeBound762 = add i64 %cusan_alignedPtrInt758, %cusan_exactSize760, !dbg !1180
  %cusan_isInvalid763 = icmp ugt i64 %cusan_bound761, %cusan_sizeBound762, !dbg !1180
  %cusan_accessOff764 = sub i64 %cusan_rawPtrInt742, %cusan_alignedPtrInt758, !dbg !1180
  %cusan_isInvalidLeft765 = icmp slt i64 %cusan_accessOff764, 8, !dbg !1180
  %cusan_isInvalid766 = or i1 %cusan_isInvalid763, %cusan_isInvalidLeft765, !dbg !1180
  %cusan_isInvalidFinal767 = or i1 %cusan_isInvalid766, %cusan_isInvalidPtr741, !dbg !1180
  %cusan_isInvalidOrEpoch768 = or i1 %cusan_isInvalidFinal767, %cusan_isEpochInvalidOrPtr752, !dbg !1180
  br i1 %cusan_isInvalidOrEpoch768, label %cusan_warn769, label %mem.cont770, !dbg !1180, !prof !1092

mem.cont770:                                      ; preds = %cusan_warn769, %mem.cont739
  store i32 100, ptr %cusan_rawPtr743, align 4, !dbg !1180, !origUse1 !1181, !cusan_instrumented !317
    #dbg_declare(ptr %41, !1182, !DIExpression(), !1183)
  %cusan_ptrInt771 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr102 to i64, !dbg !1183
  %cusan_isInvalidPtr772 = icmp uge i64 %cusan_ptrInt771, -9223372036854775808, !dbg !1183
  %cusan_rawPtrInt773 = and i64 %cusan_ptrInt771, -1152640029630136321, !dbg !1183
  %cusan_rawPtr774 = inttoptr i64 %cusan_rawPtrInt773 to ptr, !dbg !1183
  %cusan_isLocalShifted775 = lshr i64 %cusan_ptrInt771, 48, !dbg !1183
  %cusan_isLocal776 = and i64 %cusan_isLocalShifted775, 1, !dbg !1183
  %cusan_dynOff777 = mul i64 %cusan_isLocal776, 8, !dbg !1183
  %cusan_dynOff778 = add i64 %cusan_dynOff777, 41, !dbg !1183
  %cusan_ptrEpoch779 = lshr i64 %cusan_ptrInt771, 54, !dbg !1183
  %cusan_ptrEpochCast780 = trunc i64 %cusan_ptrEpoch779 to i8, !dbg !1183
  %cusan_isEpochInvalid781 = icmp ugt i8 %cusan_ptrEpochCast780, %cusan_epochRem, !dbg !1183
  %cusan_isLocali1782 = trunc i64 %cusan_isLocal776 to i1, !dbg !1183
  %cusan_isEpochInvalidOrPtr783 = and i1 %cusan_isEpochInvalid781, %cusan_isLocali1782, !dbg !1183
  %cusan_tagPart784 = lshr i64 %cusan_ptrInt771, %cusan_dynOff778, !dbg !1183
  %cusan_tag785 = and i64 %cusan_tagPart784, 63, !dbg !1183
  %cusan_alignMask786 = shl i64 8, %cusan_tag785, !dbg !1183
  %cusan_alignMask787 = sub i64 %cusan_alignMask786, 1, !dbg !1183
  %cusan_alignMask788 = xor i64 %cusan_alignMask787, -1, !dbg !1183
  %cusan_alignedPtrInt789 = and i64 %cusan_rawPtrInt773, %cusan_alignMask788, !dbg !1183
  %cusan_alignedPtr790 = inttoptr i64 %cusan_alignedPtrInt789 to ptr, !dbg !1183
  %cusan_exactSize791 = load i64, ptr %cusan_alignedPtr790, align 8, !dbg !1183
  %cusan_bound792 = add i64 %cusan_rawPtrInt773, 4, !dbg !1183
  %cusan_sizeBound793 = add i64 %cusan_alignedPtrInt789, %cusan_exactSize791, !dbg !1183
  %cusan_isInvalid794 = icmp ugt i64 %cusan_bound792, %cusan_sizeBound793, !dbg !1183
  %cusan_accessOff795 = sub i64 %cusan_rawPtrInt773, %cusan_alignedPtrInt789, !dbg !1183
  %cusan_isInvalidLeft796 = icmp slt i64 %cusan_accessOff795, 8, !dbg !1183
  %cusan_isInvalid797 = or i1 %cusan_isInvalid794, %cusan_isInvalidLeft796, !dbg !1183
  %cusan_isInvalidFinal798 = or i1 %cusan_isInvalid797, %cusan_isInvalidPtr772, !dbg !1183
  %cusan_isInvalidOrEpoch799 = or i1 %cusan_isInvalidFinal798, %cusan_isEpochInvalidOrPtr783, !dbg !1183
  br i1 %cusan_isInvalidOrEpoch799, label %cusan_warn800, label %mem.cont801, !dbg !1183, !prof !1092

mem.cont801:                                      ; preds = %cusan_warn800, %mem.cont770
  store float 0.000000e+00, ptr %cusan_rawPtr774, align 4, !dbg !1183, !origUse1 !1184, !cusan_instrumented !317
    #dbg_declare(ptr %42, !1185, !DIExpression(), !1186)
  %cusan_ptrInt802 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr108 to i64, !dbg !1186
  %cusan_isInvalidPtr803 = icmp uge i64 %cusan_ptrInt802, -9223372036854775808, !dbg !1186
  %cusan_rawPtrInt804 = and i64 %cusan_ptrInt802, -1152640029630136321, !dbg !1186
  %cusan_rawPtr805 = inttoptr i64 %cusan_rawPtrInt804 to ptr, !dbg !1186
  %cusan_isLocalShifted806 = lshr i64 %cusan_ptrInt802, 48, !dbg !1186
  %cusan_isLocal807 = and i64 %cusan_isLocalShifted806, 1, !dbg !1186
  %cusan_dynOff808 = mul i64 %cusan_isLocal807, 8, !dbg !1186
  %cusan_dynOff809 = add i64 %cusan_dynOff808, 41, !dbg !1186
  %cusan_ptrEpoch810 = lshr i64 %cusan_ptrInt802, 54, !dbg !1186
  %cusan_ptrEpochCast811 = trunc i64 %cusan_ptrEpoch810 to i8, !dbg !1186
  %cusan_isEpochInvalid812 = icmp ugt i8 %cusan_ptrEpochCast811, %cusan_epochRem, !dbg !1186
  %cusan_isLocali1813 = trunc i64 %cusan_isLocal807 to i1, !dbg !1186
  %cusan_isEpochInvalidOrPtr814 = and i1 %cusan_isEpochInvalid812, %cusan_isLocali1813, !dbg !1186
  %cusan_tagPart815 = lshr i64 %cusan_ptrInt802, %cusan_dynOff809, !dbg !1186
  %cusan_tag816 = and i64 %cusan_tagPart815, 63, !dbg !1186
  %cusan_alignMask817 = shl i64 8, %cusan_tag816, !dbg !1186
  %cusan_alignMask818 = sub i64 %cusan_alignMask817, 1, !dbg !1186
  %cusan_alignMask819 = xor i64 %cusan_alignMask818, -1, !dbg !1186
  %cusan_alignedPtrInt820 = and i64 %cusan_rawPtrInt804, %cusan_alignMask819, !dbg !1186
  %cusan_alignedPtr821 = inttoptr i64 %cusan_alignedPtrInt820 to ptr, !dbg !1186
  %cusan_exactSize822 = load i64, ptr %cusan_alignedPtr821, align 8, !dbg !1186
  %cusan_bound823 = add i64 %cusan_rawPtrInt804, 4, !dbg !1186
  %cusan_sizeBound824 = add i64 %cusan_alignedPtrInt820, %cusan_exactSize822, !dbg !1186
  %cusan_isInvalid825 = icmp ugt i64 %cusan_bound823, %cusan_sizeBound824, !dbg !1186
  %cusan_accessOff826 = sub i64 %cusan_rawPtrInt804, %cusan_alignedPtrInt820, !dbg !1186
  %cusan_isInvalidLeft827 = icmp slt i64 %cusan_accessOff826, 8, !dbg !1186
  %cusan_isInvalid828 = or i1 %cusan_isInvalid825, %cusan_isInvalidLeft827, !dbg !1186
  %cusan_isInvalidFinal829 = or i1 %cusan_isInvalid828, %cusan_isInvalidPtr803, !dbg !1186
  %cusan_isInvalidOrEpoch830 = or i1 %cusan_isInvalidFinal829, %cusan_isEpochInvalidOrPtr814, !dbg !1186
  br i1 %cusan_isInvalidOrEpoch830, label %cusan_warn831, label %mem.cont832, !dbg !1186, !prof !1092

mem.cont832:                                      ; preds = %cusan_warn831, %mem.cont801
  store float 0.000000e+00, ptr %cusan_rawPtr805, align 4, !dbg !1186, !origUse1 !1187, !cusan_instrumented !317
    #dbg_declare(ptr %43, !1188, !DIExpression(), !1189)
  %cusan_ptrInt833 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr114 to i64, !dbg !1189
  %cusan_isInvalidPtr834 = icmp uge i64 %cusan_ptrInt833, -9223372036854775808, !dbg !1189
  %cusan_rawPtrInt835 = and i64 %cusan_ptrInt833, -1152640029630136321, !dbg !1189
  %cusan_rawPtr836 = inttoptr i64 %cusan_rawPtrInt835 to ptr, !dbg !1189
  %cusan_isLocalShifted837 = lshr i64 %cusan_ptrInt833, 48, !dbg !1189
  %cusan_isLocal838 = and i64 %cusan_isLocalShifted837, 1, !dbg !1189
  %cusan_dynOff839 = mul i64 %cusan_isLocal838, 8, !dbg !1189
  %cusan_dynOff840 = add i64 %cusan_dynOff839, 41, !dbg !1189
  %cusan_ptrEpoch841 = lshr i64 %cusan_ptrInt833, 54, !dbg !1189
  %cusan_ptrEpochCast842 = trunc i64 %cusan_ptrEpoch841 to i8, !dbg !1189
  %cusan_isEpochInvalid843 = icmp ugt i8 %cusan_ptrEpochCast842, %cusan_epochRem, !dbg !1189
  %cusan_isLocali1844 = trunc i64 %cusan_isLocal838 to i1, !dbg !1189
  %cusan_isEpochInvalidOrPtr845 = and i1 %cusan_isEpochInvalid843, %cusan_isLocali1844, !dbg !1189
  %cusan_tagPart846 = lshr i64 %cusan_ptrInt833, %cusan_dynOff840, !dbg !1189
  %cusan_tag847 = and i64 %cusan_tagPart846, 63, !dbg !1189
  %cusan_alignMask848 = shl i64 8, %cusan_tag847, !dbg !1189
  %cusan_alignMask849 = sub i64 %cusan_alignMask848, 1, !dbg !1189
  %cusan_alignMask850 = xor i64 %cusan_alignMask849, -1, !dbg !1189
  %cusan_alignedPtrInt851 = and i64 %cusan_rawPtrInt835, %cusan_alignMask850, !dbg !1189
  %cusan_alignedPtr852 = inttoptr i64 %cusan_alignedPtrInt851 to ptr, !dbg !1189
  %cusan_exactSize853 = load i64, ptr %cusan_alignedPtr852, align 8, !dbg !1189
  %cusan_bound854 = add i64 %cusan_rawPtrInt835, 4, !dbg !1189
  %cusan_sizeBound855 = add i64 %cusan_alignedPtrInt851, %cusan_exactSize853, !dbg !1189
  %cusan_isInvalid856 = icmp ugt i64 %cusan_bound854, %cusan_sizeBound855, !dbg !1189
  %cusan_accessOff857 = sub i64 %cusan_rawPtrInt835, %cusan_alignedPtrInt851, !dbg !1189
  %cusan_isInvalidLeft858 = icmp slt i64 %cusan_accessOff857, 8, !dbg !1189
  %cusan_isInvalid859 = or i1 %cusan_isInvalid856, %cusan_isInvalidLeft858, !dbg !1189
  %cusan_isInvalidFinal860 = or i1 %cusan_isInvalid859, %cusan_isInvalidPtr834, !dbg !1189
  %cusan_isInvalidOrEpoch861 = or i1 %cusan_isInvalidFinal860, %cusan_isEpochInvalidOrPtr845, !dbg !1189
  br i1 %cusan_isInvalidOrEpoch861, label %cusan_warn862, label %mem.cont863, !dbg !1189, !prof !1092

mem.cont863:                                      ; preds = %cusan_warn862, %mem.cont832
  store float 0.000000e+00, ptr %cusan_rawPtr836, align 4, !dbg !1189, !origUse1 !1190, !cusan_instrumented !317
    #dbg_declare(ptr %44, !1191, !DIExpression(), !1193)
  %cusan_ptrInt864 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr120 to i64, !dbg !1193
  %cusan_isInvalidPtr865 = icmp uge i64 %cusan_ptrInt864, -9223372036854775808, !dbg !1193
  %cusan_rawPtrInt866 = and i64 %cusan_ptrInt864, -1152640029630136321, !dbg !1193
  %cusan_rawPtr867 = inttoptr i64 %cusan_rawPtrInt866 to ptr, !dbg !1193
  %cusan_isLocalShifted868 = lshr i64 %cusan_ptrInt864, 48, !dbg !1193
  %cusan_isLocal869 = and i64 %cusan_isLocalShifted868, 1, !dbg !1193
  %cusan_dynOff870 = mul i64 %cusan_isLocal869, 8, !dbg !1193
  %cusan_dynOff871 = add i64 %cusan_dynOff870, 41, !dbg !1193
  %cusan_ptrEpoch872 = lshr i64 %cusan_ptrInt864, 54, !dbg !1193
  %cusan_ptrEpochCast873 = trunc i64 %cusan_ptrEpoch872 to i8, !dbg !1193
  %cusan_isEpochInvalid874 = icmp ugt i8 %cusan_ptrEpochCast873, %cusan_epochRem, !dbg !1193
  %cusan_isLocali1875 = trunc i64 %cusan_isLocal869 to i1, !dbg !1193
  %cusan_isEpochInvalidOrPtr876 = and i1 %cusan_isEpochInvalid874, %cusan_isLocali1875, !dbg !1193
  %cusan_tagPart877 = lshr i64 %cusan_ptrInt864, %cusan_dynOff871, !dbg !1193
  %cusan_tag878 = and i64 %cusan_tagPart877, 63, !dbg !1193
  %cusan_alignMask879 = shl i64 8, %cusan_tag878, !dbg !1193
  %cusan_alignMask880 = sub i64 %cusan_alignMask879, 1, !dbg !1193
  %cusan_alignMask881 = xor i64 %cusan_alignMask880, -1, !dbg !1193
  %cusan_alignedPtrInt882 = and i64 %cusan_rawPtrInt866, %cusan_alignMask881, !dbg !1193
  %cusan_alignedPtr883 = inttoptr i64 %cusan_alignedPtrInt882 to ptr, !dbg !1193
  %cusan_exactSize884 = load i64, ptr %cusan_alignedPtr883, align 8, !dbg !1193
  %cusan_bound885 = add i64 %cusan_rawPtrInt866, 4, !dbg !1193
  %cusan_sizeBound886 = add i64 %cusan_alignedPtrInt882, %cusan_exactSize884, !dbg !1193
  %cusan_isInvalid887 = icmp ugt i64 %cusan_bound885, %cusan_sizeBound886, !dbg !1193
  %cusan_accessOff888 = sub i64 %cusan_rawPtrInt866, %cusan_alignedPtrInt882, !dbg !1193
  %cusan_isInvalidLeft889 = icmp slt i64 %cusan_accessOff888, 8, !dbg !1193
  %cusan_isInvalid890 = or i1 %cusan_isInvalid887, %cusan_isInvalidLeft889, !dbg !1193
  %cusan_isInvalidFinal891 = or i1 %cusan_isInvalid890, %cusan_isInvalidPtr865, !dbg !1193
  %cusan_isInvalidOrEpoch892 = or i1 %cusan_isInvalidFinal891, %cusan_isEpochInvalidOrPtr876, !dbg !1193
  br i1 %cusan_isInvalidOrEpoch892, label %cusan_warn893, label %mem.cont894, !dbg !1193, !prof !1092

mem.cont894:                                      ; preds = %cusan_warn893, %mem.cont863
  store i32 0, ptr %cusan_rawPtr867, align 4, !dbg !1193, !origUse1 !1194, !cusan_instrumented !317
  br label %51, !dbg !1195

51:                                               ; preds = %mem.cont1638, %mem.cont894
  %cusan_ptrInt895 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr120 to i64, !dbg !1196
  %cusan_isInvalidPtr896 = icmp uge i64 %cusan_ptrInt895, -9223372036854775808, !dbg !1196
  %cusan_rawPtrInt897 = and i64 %cusan_ptrInt895, -1152640029630136321, !dbg !1196
  %cusan_rawPtr898 = inttoptr i64 %cusan_rawPtrInt897 to ptr, !dbg !1196
  %cusan_isLocalShifted899 = lshr i64 %cusan_ptrInt895, 48, !dbg !1196
  %cusan_isLocal900 = and i64 %cusan_isLocalShifted899, 1, !dbg !1196
  %cusan_dynOff901 = mul i64 %cusan_isLocal900, 8, !dbg !1196
  %cusan_dynOff902 = add i64 %cusan_dynOff901, 41, !dbg !1196
  %cusan_ptrEpoch903 = lshr i64 %cusan_ptrInt895, 54, !dbg !1196
  %cusan_ptrEpochCast904 = trunc i64 %cusan_ptrEpoch903 to i8, !dbg !1196
  %cusan_isEpochInvalid905 = icmp ugt i8 %cusan_ptrEpochCast904, %cusan_epochRem, !dbg !1196
  %cusan_isLocali1906 = trunc i64 %cusan_isLocal900 to i1, !dbg !1196
  %cusan_isEpochInvalidOrPtr907 = and i1 %cusan_isEpochInvalid905, %cusan_isLocali1906, !dbg !1196
  %cusan_tagPart908 = lshr i64 %cusan_ptrInt895, %cusan_dynOff902, !dbg !1196
  %cusan_tag909 = and i64 %cusan_tagPart908, 63, !dbg !1196
  %cusan_alignMask910 = shl i64 8, %cusan_tag909, !dbg !1196
  %cusan_alignMask911 = sub i64 %cusan_alignMask910, 1, !dbg !1196
  %cusan_alignMask912 = xor i64 %cusan_alignMask911, -1, !dbg !1196
  %cusan_alignedPtrInt913 = and i64 %cusan_rawPtrInt897, %cusan_alignMask912, !dbg !1196
  %cusan_alignedPtr914 = inttoptr i64 %cusan_alignedPtrInt913 to ptr, !dbg !1196
  %cusan_exactSize915 = load i64, ptr %cusan_alignedPtr914, align 8, !dbg !1196
  %cusan_bound916 = add i64 %cusan_rawPtrInt897, 4, !dbg !1196
  %cusan_sizeBound917 = add i64 %cusan_alignedPtrInt913, %cusan_exactSize915, !dbg !1196
  %cusan_isInvalid918 = icmp ugt i64 %cusan_bound916, %cusan_sizeBound917, !dbg !1196
  %cusan_accessOff919 = sub i64 %cusan_rawPtrInt897, %cusan_alignedPtrInt913, !dbg !1196
  %cusan_isInvalidLeft920 = icmp slt i64 %cusan_accessOff919, 8, !dbg !1196
  %cusan_isInvalid921 = or i1 %cusan_isInvalid918, %cusan_isInvalidLeft920, !dbg !1196
  %cusan_isInvalidFinal922 = or i1 %cusan_isInvalid921, %cusan_isInvalidPtr896, !dbg !1196
  %cusan_isInvalidOrEpoch923 = or i1 %cusan_isInvalidFinal922, %cusan_isEpochInvalidOrPtr907, !dbg !1196
  br i1 %cusan_isInvalidOrEpoch923, label %cusan_warn924, label %mem.cont925, !dbg !1196, !prof !1092

mem.cont925:                                      ; preds = %cusan_warn924, %51
  %52 = load i32, ptr %cusan_rawPtr898, align 4, !dbg !1196, !origUse0 !1194, !cusan_instrumented !317
  %cusan_ptrInt926 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr96 to i64, !dbg !1198
  %cusan_isInvalidPtr927 = icmp uge i64 %cusan_ptrInt926, -9223372036854775808, !dbg !1198
  %cusan_rawPtrInt928 = and i64 %cusan_ptrInt926, -1152640029630136321, !dbg !1198
  %cusan_rawPtr929 = inttoptr i64 %cusan_rawPtrInt928 to ptr, !dbg !1198
  %cusan_isLocalShifted930 = lshr i64 %cusan_ptrInt926, 48, !dbg !1198
  %cusan_isLocal931 = and i64 %cusan_isLocalShifted930, 1, !dbg !1198
  %cusan_dynOff932 = mul i64 %cusan_isLocal931, 8, !dbg !1198
  %cusan_dynOff933 = add i64 %cusan_dynOff932, 41, !dbg !1198
  %cusan_ptrEpoch934 = lshr i64 %cusan_ptrInt926, 54, !dbg !1198
  %cusan_ptrEpochCast935 = trunc i64 %cusan_ptrEpoch934 to i8, !dbg !1198
  %cusan_isEpochInvalid936 = icmp ugt i8 %cusan_ptrEpochCast935, %cusan_epochRem, !dbg !1198
  %cusan_isLocali1937 = trunc i64 %cusan_isLocal931 to i1, !dbg !1198
  %cusan_isEpochInvalidOrPtr938 = and i1 %cusan_isEpochInvalid936, %cusan_isLocali1937, !dbg !1198
  %cusan_tagPart939 = lshr i64 %cusan_ptrInt926, %cusan_dynOff933, !dbg !1198
  %cusan_tag940 = and i64 %cusan_tagPart939, 63, !dbg !1198
  %cusan_alignMask941 = shl i64 8, %cusan_tag940, !dbg !1198
  %cusan_alignMask942 = sub i64 %cusan_alignMask941, 1, !dbg !1198
  %cusan_alignMask943 = xor i64 %cusan_alignMask942, -1, !dbg !1198
  %cusan_alignedPtrInt944 = and i64 %cusan_rawPtrInt928, %cusan_alignMask943, !dbg !1198
  %cusan_alignedPtr945 = inttoptr i64 %cusan_alignedPtrInt944 to ptr, !dbg !1198
  %cusan_exactSize946 = load i64, ptr %cusan_alignedPtr945, align 8, !dbg !1198
  %cusan_bound947 = add i64 %cusan_rawPtrInt928, 4, !dbg !1198
  %cusan_sizeBound948 = add i64 %cusan_alignedPtrInt944, %cusan_exactSize946, !dbg !1198
  %cusan_isInvalid949 = icmp ugt i64 %cusan_bound947, %cusan_sizeBound948, !dbg !1198
  %cusan_accessOff950 = sub i64 %cusan_rawPtrInt928, %cusan_alignedPtrInt944, !dbg !1198
  %cusan_isInvalidLeft951 = icmp slt i64 %cusan_accessOff950, 8, !dbg !1198
  %cusan_isInvalid952 = or i1 %cusan_isInvalid949, %cusan_isInvalidLeft951, !dbg !1198
  %cusan_isInvalidFinal953 = or i1 %cusan_isInvalid952, %cusan_isInvalidPtr927, !dbg !1198
  %cusan_isInvalidOrEpoch954 = or i1 %cusan_isInvalidFinal953, %cusan_isEpochInvalidOrPtr938, !dbg !1198
  br i1 %cusan_isInvalidOrEpoch954, label %cusan_warn955, label %mem.cont956, !dbg !1198, !prof !1092

mem.cont956:                                      ; preds = %cusan_warn955, %mem.cont925
  %53 = load i32, ptr %cusan_rawPtr929, align 4, !dbg !1198, !origUse0 !1181, !cusan_instrumented !317
  %54 = icmp slt i32 %52, %53, !dbg !1199
  br i1 %54, label %55, label %93, !dbg !1200

55:                                               ; preds = %mem.cont956
  %cusan_ptrInt957 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr18 to i64, !dbg !1201
  %cusan_isInvalidPtr958 = icmp uge i64 %cusan_ptrInt957, -9223372036854775808, !dbg !1201
  %cusan_rawPtrInt959 = and i64 %cusan_ptrInt957, -1152640029630136321, !dbg !1201
  %cusan_rawPtr960 = inttoptr i64 %cusan_rawPtrInt959 to ptr, !dbg !1201
  %cusan_isLocalShifted961 = lshr i64 %cusan_ptrInt957, 48, !dbg !1201
  %cusan_isLocal962 = and i64 %cusan_isLocalShifted961, 1, !dbg !1201
  %cusan_dynOff963 = mul i64 %cusan_isLocal962, 8, !dbg !1201
  %cusan_dynOff964 = add i64 %cusan_dynOff963, 41, !dbg !1201
  %cusan_ptrEpoch965 = lshr i64 %cusan_ptrInt957, 54, !dbg !1201
  %cusan_ptrEpochCast966 = trunc i64 %cusan_ptrEpoch965 to i8, !dbg !1201
  %cusan_isEpochInvalid967 = icmp ugt i8 %cusan_ptrEpochCast966, %cusan_epochRem, !dbg !1201
  %cusan_isLocali1968 = trunc i64 %cusan_isLocal962 to i1, !dbg !1201
  %cusan_isEpochInvalidOrPtr969 = and i1 %cusan_isEpochInvalid967, %cusan_isLocali1968, !dbg !1201
  %cusan_tagPart970 = lshr i64 %cusan_ptrInt957, %cusan_dynOff964, !dbg !1201
  %cusan_tag971 = and i64 %cusan_tagPart970, 63, !dbg !1201
  %cusan_alignMask972 = shl i64 8, %cusan_tag971, !dbg !1201
  %cusan_alignMask973 = sub i64 %cusan_alignMask972, 1, !dbg !1201
  %cusan_alignMask974 = xor i64 %cusan_alignMask973, -1, !dbg !1201
  %cusan_alignedPtrInt975 = and i64 %cusan_rawPtrInt959, %cusan_alignMask974, !dbg !1201
  %cusan_alignedPtr976 = inttoptr i64 %cusan_alignedPtrInt975 to ptr, !dbg !1201
  %cusan_exactSize977 = load i64, ptr %cusan_alignedPtr976, align 8, !dbg !1201
  %cusan_bound978 = add i64 %cusan_rawPtrInt959, 8, !dbg !1201
  %cusan_sizeBound979 = add i64 %cusan_alignedPtrInt975, %cusan_exactSize977, !dbg !1201
  %cusan_isInvalid980 = icmp ugt i64 %cusan_bound978, %cusan_sizeBound979, !dbg !1201
  %cusan_accessOff981 = sub i64 %cusan_rawPtrInt959, %cusan_alignedPtrInt975, !dbg !1201
  %cusan_isInvalidLeft982 = icmp slt i64 %cusan_accessOff981, 8, !dbg !1201
  %cusan_isInvalid983 = or i1 %cusan_isInvalid980, %cusan_isInvalidLeft982, !dbg !1201
  %cusan_isInvalidFinal984 = or i1 %cusan_isInvalid983, %cusan_isInvalidPtr958, !dbg !1201
  %cusan_isInvalidOrEpoch985 = or i1 %cusan_isInvalidFinal984, %cusan_isEpochInvalidOrPtr969, !dbg !1201
  br i1 %cusan_isInvalidOrEpoch985, label %cusan_warn986, label %mem.cont987, !dbg !1201, !prof !1092

mem.cont987:                                      ; preds = %cusan_warn986, %55
  %56 = load ptr, ptr %cusan_rawPtr960, align 8, !dbg !1201, !origUse0 !1131, !cusan_instrumented !317
  %cusan_ptrInt988 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr120 to i64, !dbg !1203
  %cusan_isInvalidPtr989 = icmp uge i64 %cusan_ptrInt988, -9223372036854775808, !dbg !1203
  %cusan_rawPtrInt990 = and i64 %cusan_ptrInt988, -1152640029630136321, !dbg !1203
  %cusan_rawPtr991 = inttoptr i64 %cusan_rawPtrInt990 to ptr, !dbg !1203
  %cusan_isLocalShifted992 = lshr i64 %cusan_ptrInt988, 48, !dbg !1203
  %cusan_isLocal993 = and i64 %cusan_isLocalShifted992, 1, !dbg !1203
  %cusan_dynOff994 = mul i64 %cusan_isLocal993, 8, !dbg !1203
  %cusan_dynOff995 = add i64 %cusan_dynOff994, 41, !dbg !1203
  %cusan_ptrEpoch996 = lshr i64 %cusan_ptrInt988, 54, !dbg !1203
  %cusan_ptrEpochCast997 = trunc i64 %cusan_ptrEpoch996 to i8, !dbg !1203
  %cusan_isEpochInvalid998 = icmp ugt i8 %cusan_ptrEpochCast997, %cusan_epochRem, !dbg !1203
  %cusan_isLocali1999 = trunc i64 %cusan_isLocal993 to i1, !dbg !1203
  %cusan_isEpochInvalidOrPtr1000 = and i1 %cusan_isEpochInvalid998, %cusan_isLocali1999, !dbg !1203
  %cusan_tagPart1001 = lshr i64 %cusan_ptrInt988, %cusan_dynOff995, !dbg !1203
  %cusan_tag1002 = and i64 %cusan_tagPart1001, 63, !dbg !1203
  %cusan_alignMask1003 = shl i64 8, %cusan_tag1002, !dbg !1203
  %cusan_alignMask1004 = sub i64 %cusan_alignMask1003, 1, !dbg !1203
  %cusan_alignMask1005 = xor i64 %cusan_alignMask1004, -1, !dbg !1203
  %cusan_alignedPtrInt1006 = and i64 %cusan_rawPtrInt990, %cusan_alignMask1005, !dbg !1203
  %cusan_alignedPtr1007 = inttoptr i64 %cusan_alignedPtrInt1006 to ptr, !dbg !1203
  %cusan_exactSize1008 = load i64, ptr %cusan_alignedPtr1007, align 8, !dbg !1203
  %cusan_bound1009 = add i64 %cusan_rawPtrInt990, 4, !dbg !1203
  %cusan_sizeBound1010 = add i64 %cusan_alignedPtrInt1006, %cusan_exactSize1008, !dbg !1203
  %cusan_isInvalid1011 = icmp ugt i64 %cusan_bound1009, %cusan_sizeBound1010, !dbg !1203
  %cusan_accessOff1012 = sub i64 %cusan_rawPtrInt990, %cusan_alignedPtrInt1006, !dbg !1203
  %cusan_isInvalidLeft1013 = icmp slt i64 %cusan_accessOff1012, 8, !dbg !1203
  %cusan_isInvalid1014 = or i1 %cusan_isInvalid1011, %cusan_isInvalidLeft1013, !dbg !1203
  %cusan_isInvalidFinal1015 = or i1 %cusan_isInvalid1014, %cusan_isInvalidPtr989, !dbg !1203
  %cusan_isInvalidOrEpoch1016 = or i1 %cusan_isInvalidFinal1015, %cusan_isEpochInvalidOrPtr1000, !dbg !1203
  br i1 %cusan_isInvalidOrEpoch1016, label %cusan_warn1017, label %mem.cont1018, !dbg !1203, !prof !1092

mem.cont1018:                                     ; preds = %cusan_warn1017, %mem.cont987
  %57 = load i32, ptr %cusan_rawPtr991, align 4, !dbg !1203, !origUse0 !1194, !cusan_instrumented !317
  %58 = sext i32 %57 to i64, !dbg !1201
  %59 = getelementptr inbounds float, ptr %56, i64 %58, !dbg !1201
  %cusan_origPtrInt = ptrtoint ptr %56 to i64, !dbg !1201
  %cusan_gepPtrInt = ptrtoint ptr %59 to i64, !dbg !1201
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !1201
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !1201
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !1201
  %cusan_dynOff127 = add i64 %cusan_dynOff, 41, !dbg !1201
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff127, !dbg !1201
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !1201
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !1201
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !1201
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !1201
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !1201
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !1201
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !1201
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !1201
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !1201
  %cusan_ptrInt1019 = ptrtoint ptr %cusan_newGEP to i64, !dbg !1201
  %cusan_isInvalidPtr1020 = icmp uge i64 %cusan_ptrInt1019, -9223372036854775808, !dbg !1201
  %cusan_rawPtrInt1021 = and i64 %cusan_ptrInt1019, -1152640029630136321, !dbg !1201
  %cusan_rawPtr1022 = inttoptr i64 %cusan_rawPtrInt1021 to ptr, !dbg !1201
  %cusan_isLocalShifted1023 = lshr i64 %cusan_ptrInt1019, 48, !dbg !1201
  %cusan_isLocal1024 = and i64 %cusan_isLocalShifted1023, 1, !dbg !1201
  %cusan_dynOff1025 = mul i64 %cusan_isLocal1024, 8, !dbg !1201
  %cusan_dynOff1026 = add i64 %cusan_dynOff1025, 41, !dbg !1201
  %cusan_ptrEpoch1027 = lshr i64 %cusan_ptrInt1019, 54, !dbg !1201
  %cusan_ptrEpochCast1028 = trunc i64 %cusan_ptrEpoch1027 to i8, !dbg !1201
  %cusan_isEpochInvalid1029 = icmp ugt i8 %cusan_ptrEpochCast1028, %cusan_epochRem, !dbg !1201
  %cusan_isLocali11030 = trunc i64 %cusan_isLocal1024 to i1, !dbg !1201
  %cusan_isEpochInvalidOrPtr1031 = and i1 %cusan_isEpochInvalid1029, %cusan_isLocali11030, !dbg !1201
  %cusan_tagPart1032 = lshr i64 %cusan_ptrInt1019, %cusan_dynOff1026, !dbg !1201
  %cusan_tag1033 = and i64 %cusan_tagPart1032, 63, !dbg !1201
  %cusan_alignMask1034 = shl i64 8, %cusan_tag1033, !dbg !1201
  %cusan_alignMask1035 = sub i64 %cusan_alignMask1034, 1, !dbg !1201
  %cusan_alignMask1036 = xor i64 %cusan_alignMask1035, -1, !dbg !1201
  %cusan_alignedPtrInt1037 = and i64 %cusan_rawPtrInt1021, %cusan_alignMask1036, !dbg !1201
  %cusan_alignedPtr1038 = inttoptr i64 %cusan_alignedPtrInt1037 to ptr, !dbg !1201
  %cusan_exactSize1039 = load i64, ptr %cusan_alignedPtr1038, align 8, !dbg !1201
  %cusan_bound1040 = add i64 %cusan_rawPtrInt1021, 4, !dbg !1201
  %cusan_sizeBound1041 = add i64 %cusan_alignedPtrInt1037, %cusan_exactSize1039, !dbg !1201
  %cusan_isInvalid1042 = icmp ugt i64 %cusan_bound1040, %cusan_sizeBound1041, !dbg !1201
  %cusan_accessOff1043 = sub i64 %cusan_rawPtrInt1021, %cusan_alignedPtrInt1037, !dbg !1201
  %cusan_isInvalidLeft1044 = icmp slt i64 %cusan_accessOff1043, 8, !dbg !1201
  %cusan_isInvalid1045 = or i1 %cusan_isInvalid1042, %cusan_isInvalidLeft1044, !dbg !1201
  %cusan_isInvalidFinal1046 = or i1 %cusan_isInvalid1045, %cusan_isInvalidPtr1020, !dbg !1201
  %cusan_isInvalidOrEpoch1047 = or i1 %cusan_isInvalidFinal1046, %cusan_isEpochInvalidOrPtr1031, !dbg !1201
  br i1 %cusan_isInvalidOrEpoch1047, label %cusan_warn1048, label %mem.cont1049, !dbg !1201, !prof !1092

mem.cont1049:                                     ; preds = %cusan_warn1048, %mem.cont1018
  %60 = load float, ptr %cusan_rawPtr1022, align 4, !dbg !1201, !cusan_instrumented !317
  %cusan_ptrInt1050 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr72 to i64, !dbg !1204
  %cusan_isInvalidPtr1051 = icmp uge i64 %cusan_ptrInt1050, -9223372036854775808, !dbg !1204
  %cusan_rawPtrInt1052 = and i64 %cusan_ptrInt1050, -1152640029630136321, !dbg !1204
  %cusan_rawPtr1053 = inttoptr i64 %cusan_rawPtrInt1052 to ptr, !dbg !1204
  %cusan_isLocalShifted1054 = lshr i64 %cusan_ptrInt1050, 48, !dbg !1204
  %cusan_isLocal1055 = and i64 %cusan_isLocalShifted1054, 1, !dbg !1204
  %cusan_dynOff1056 = mul i64 %cusan_isLocal1055, 8, !dbg !1204
  %cusan_dynOff1057 = add i64 %cusan_dynOff1056, 41, !dbg !1204
  %cusan_ptrEpoch1058 = lshr i64 %cusan_ptrInt1050, 54, !dbg !1204
  %cusan_ptrEpochCast1059 = trunc i64 %cusan_ptrEpoch1058 to i8, !dbg !1204
  %cusan_isEpochInvalid1060 = icmp ugt i8 %cusan_ptrEpochCast1059, %cusan_epochRem, !dbg !1204
  %cusan_isLocali11061 = trunc i64 %cusan_isLocal1055 to i1, !dbg !1204
  %cusan_isEpochInvalidOrPtr1062 = and i1 %cusan_isEpochInvalid1060, %cusan_isLocali11061, !dbg !1204
  %cusan_tagPart1063 = lshr i64 %cusan_ptrInt1050, %cusan_dynOff1057, !dbg !1204
  %cusan_tag1064 = and i64 %cusan_tagPart1063, 63, !dbg !1204
  %cusan_alignMask1065 = shl i64 8, %cusan_tag1064, !dbg !1204
  %cusan_alignMask1066 = sub i64 %cusan_alignMask1065, 1, !dbg !1204
  %cusan_alignMask1067 = xor i64 %cusan_alignMask1066, -1, !dbg !1204
  %cusan_alignedPtrInt1068 = and i64 %cusan_rawPtrInt1052, %cusan_alignMask1067, !dbg !1204
  %cusan_alignedPtr1069 = inttoptr i64 %cusan_alignedPtrInt1068 to ptr, !dbg !1204
  %cusan_exactSize1070 = load i64, ptr %cusan_alignedPtr1069, align 8, !dbg !1204
  %cusan_bound1071 = add i64 %cusan_rawPtrInt1052, 8, !dbg !1204
  %cusan_sizeBound1072 = add i64 %cusan_alignedPtrInt1068, %cusan_exactSize1070, !dbg !1204
  %cusan_isInvalid1073 = icmp ugt i64 %cusan_bound1071, %cusan_sizeBound1072, !dbg !1204
  %cusan_accessOff1074 = sub i64 %cusan_rawPtrInt1052, %cusan_alignedPtrInt1068, !dbg !1204
  %cusan_isInvalidLeft1075 = icmp slt i64 %cusan_accessOff1074, 8, !dbg !1204
  %cusan_isInvalid1076 = or i1 %cusan_isInvalid1073, %cusan_isInvalidLeft1075, !dbg !1204
  %cusan_isInvalidFinal1077 = or i1 %cusan_isInvalid1076, %cusan_isInvalidPtr1051, !dbg !1204
  %cusan_isInvalidOrEpoch1078 = or i1 %cusan_isInvalidFinal1077, %cusan_isEpochInvalidOrPtr1062, !dbg !1204
  br i1 %cusan_isInvalidOrEpoch1078, label %cusan_warn1079, label %mem.cont1080, !dbg !1204, !prof !1092

mem.cont1080:                                     ; preds = %cusan_warn1079, %mem.cont1049
  %61 = load ptr, ptr %cusan_rawPtr1053, align 8, !dbg !1204, !origUse0 !1158, !cusan_instrumented !317
  %cusan_ptrInt1081 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1205
  %cusan_isInvalidPtr1082 = icmp uge i64 %cusan_ptrInt1081, -9223372036854775808, !dbg !1205
  %cusan_rawPtrInt1083 = and i64 %cusan_ptrInt1081, -1152640029630136321, !dbg !1205
  %cusan_rawPtr1084 = inttoptr i64 %cusan_rawPtrInt1083 to ptr, !dbg !1205
  %cusan_isLocalShifted1085 = lshr i64 %cusan_ptrInt1081, 48, !dbg !1205
  %cusan_isLocal1086 = and i64 %cusan_isLocalShifted1085, 1, !dbg !1205
  %cusan_dynOff1087 = mul i64 %cusan_isLocal1086, 8, !dbg !1205
  %cusan_dynOff1088 = add i64 %cusan_dynOff1087, 41, !dbg !1205
  %cusan_ptrEpoch1089 = lshr i64 %cusan_ptrInt1081, 54, !dbg !1205
  %cusan_ptrEpochCast1090 = trunc i64 %cusan_ptrEpoch1089 to i8, !dbg !1205
  %cusan_isEpochInvalid1091 = icmp ugt i8 %cusan_ptrEpochCast1090, %cusan_epochRem, !dbg !1205
  %cusan_isLocali11092 = trunc i64 %cusan_isLocal1086 to i1, !dbg !1205
  %cusan_isEpochInvalidOrPtr1093 = and i1 %cusan_isEpochInvalid1091, %cusan_isLocali11092, !dbg !1205
  %cusan_tagPart1094 = lshr i64 %cusan_ptrInt1081, %cusan_dynOff1088, !dbg !1205
  %cusan_tag1095 = and i64 %cusan_tagPart1094, 63, !dbg !1205
  %cusan_alignMask1096 = shl i64 8, %cusan_tag1095, !dbg !1205
  %cusan_alignMask1097 = sub i64 %cusan_alignMask1096, 1, !dbg !1205
  %cusan_alignMask1098 = xor i64 %cusan_alignMask1097, -1, !dbg !1205
  %cusan_alignedPtrInt1099 = and i64 %cusan_rawPtrInt1083, %cusan_alignMask1098, !dbg !1205
  %cusan_alignedPtr1100 = inttoptr i64 %cusan_alignedPtrInt1099 to ptr, !dbg !1205
  %cusan_exactSize1101 = load i64, ptr %cusan_alignedPtr1100, align 8, !dbg !1205
  %cusan_bound1102 = add i64 %cusan_rawPtrInt1083, 4, !dbg !1205
  %cusan_sizeBound1103 = add i64 %cusan_alignedPtrInt1099, %cusan_exactSize1101, !dbg !1205
  %cusan_isInvalid1104 = icmp ugt i64 %cusan_bound1102, %cusan_sizeBound1103, !dbg !1205
  %cusan_accessOff1105 = sub i64 %cusan_rawPtrInt1083, %cusan_alignedPtrInt1099, !dbg !1205
  %cusan_isInvalidLeft1106 = icmp slt i64 %cusan_accessOff1105, 8, !dbg !1205
  %cusan_isInvalid1107 = or i1 %cusan_isInvalid1104, %cusan_isInvalidLeft1106, !dbg !1205
  %cusan_isInvalidFinal1108 = or i1 %cusan_isInvalid1107, %cusan_isInvalidPtr1082, !dbg !1205
  %cusan_isInvalidOrEpoch1109 = or i1 %cusan_isInvalidFinal1108, %cusan_isEpochInvalidOrPtr1093, !dbg !1205
  br i1 %cusan_isInvalidOrEpoch1109, label %cusan_warn1110, label %mem.cont1111, !dbg !1205, !prof !1092

mem.cont1111:                                     ; preds = %cusan_warn1110, %mem.cont1080
  %62 = load i32, ptr %cusan_rawPtr1084, align 4, !dbg !1205, !origUse0 !1174, !cusan_instrumented !317
  %cusan_ptrInt1112 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr96 to i64, !dbg !1206
  %cusan_isInvalidPtr1113 = icmp uge i64 %cusan_ptrInt1112, -9223372036854775808, !dbg !1206
  %cusan_rawPtrInt1114 = and i64 %cusan_ptrInt1112, -1152640029630136321, !dbg !1206
  %cusan_rawPtr1115 = inttoptr i64 %cusan_rawPtrInt1114 to ptr, !dbg !1206
  %cusan_isLocalShifted1116 = lshr i64 %cusan_ptrInt1112, 48, !dbg !1206
  %cusan_isLocal1117 = and i64 %cusan_isLocalShifted1116, 1, !dbg !1206
  %cusan_dynOff1118 = mul i64 %cusan_isLocal1117, 8, !dbg !1206
  %cusan_dynOff1119 = add i64 %cusan_dynOff1118, 41, !dbg !1206
  %cusan_ptrEpoch1120 = lshr i64 %cusan_ptrInt1112, 54, !dbg !1206
  %cusan_ptrEpochCast1121 = trunc i64 %cusan_ptrEpoch1120 to i8, !dbg !1206
  %cusan_isEpochInvalid1122 = icmp ugt i8 %cusan_ptrEpochCast1121, %cusan_epochRem, !dbg !1206
  %cusan_isLocali11123 = trunc i64 %cusan_isLocal1117 to i1, !dbg !1206
  %cusan_isEpochInvalidOrPtr1124 = and i1 %cusan_isEpochInvalid1122, %cusan_isLocali11123, !dbg !1206
  %cusan_tagPart1125 = lshr i64 %cusan_ptrInt1112, %cusan_dynOff1119, !dbg !1206
  %cusan_tag1126 = and i64 %cusan_tagPart1125, 63, !dbg !1206
  %cusan_alignMask1127 = shl i64 8, %cusan_tag1126, !dbg !1206
  %cusan_alignMask1128 = sub i64 %cusan_alignMask1127, 1, !dbg !1206
  %cusan_alignMask1129 = xor i64 %cusan_alignMask1128, -1, !dbg !1206
  %cusan_alignedPtrInt1130 = and i64 %cusan_rawPtrInt1114, %cusan_alignMask1129, !dbg !1206
  %cusan_alignedPtr1131 = inttoptr i64 %cusan_alignedPtrInt1130 to ptr, !dbg !1206
  %cusan_exactSize1132 = load i64, ptr %cusan_alignedPtr1131, align 8, !dbg !1206
  %cusan_bound1133 = add i64 %cusan_rawPtrInt1114, 4, !dbg !1206
  %cusan_sizeBound1134 = add i64 %cusan_alignedPtrInt1130, %cusan_exactSize1132, !dbg !1206
  %cusan_isInvalid1135 = icmp ugt i64 %cusan_bound1133, %cusan_sizeBound1134, !dbg !1206
  %cusan_accessOff1136 = sub i64 %cusan_rawPtrInt1114, %cusan_alignedPtrInt1130, !dbg !1206
  %cusan_isInvalidLeft1137 = icmp slt i64 %cusan_accessOff1136, 8, !dbg !1206
  %cusan_isInvalid1138 = or i1 %cusan_isInvalid1135, %cusan_isInvalidLeft1137, !dbg !1206
  %cusan_isInvalidFinal1139 = or i1 %cusan_isInvalid1138, %cusan_isInvalidPtr1113, !dbg !1206
  %cusan_isInvalidOrEpoch1140 = or i1 %cusan_isInvalidFinal1139, %cusan_isEpochInvalidOrPtr1124, !dbg !1206
  br i1 %cusan_isInvalidOrEpoch1140, label %cusan_warn1141, label %mem.cont1142, !dbg !1206, !prof !1092

mem.cont1142:                                     ; preds = %cusan_warn1141, %mem.cont1111
  %63 = load i32, ptr %cusan_rawPtr1115, align 4, !dbg !1206, !origUse0 !1181, !cusan_instrumented !317
  %cusan_ptrInt1143 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr120 to i64, !dbg !1207
  %cusan_isInvalidPtr1144 = icmp uge i64 %cusan_ptrInt1143, -9223372036854775808, !dbg !1207
  %cusan_rawPtrInt1145 = and i64 %cusan_ptrInt1143, -1152640029630136321, !dbg !1207
  %cusan_rawPtr1146 = inttoptr i64 %cusan_rawPtrInt1145 to ptr, !dbg !1207
  %cusan_isLocalShifted1147 = lshr i64 %cusan_ptrInt1143, 48, !dbg !1207
  %cusan_isLocal1148 = and i64 %cusan_isLocalShifted1147, 1, !dbg !1207
  %cusan_dynOff1149 = mul i64 %cusan_isLocal1148, 8, !dbg !1207
  %cusan_dynOff1150 = add i64 %cusan_dynOff1149, 41, !dbg !1207
  %cusan_ptrEpoch1151 = lshr i64 %cusan_ptrInt1143, 54, !dbg !1207
  %cusan_ptrEpochCast1152 = trunc i64 %cusan_ptrEpoch1151 to i8, !dbg !1207
  %cusan_isEpochInvalid1153 = icmp ugt i8 %cusan_ptrEpochCast1152, %cusan_epochRem, !dbg !1207
  %cusan_isLocali11154 = trunc i64 %cusan_isLocal1148 to i1, !dbg !1207
  %cusan_isEpochInvalidOrPtr1155 = and i1 %cusan_isEpochInvalid1153, %cusan_isLocali11154, !dbg !1207
  %cusan_tagPart1156 = lshr i64 %cusan_ptrInt1143, %cusan_dynOff1150, !dbg !1207
  %cusan_tag1157 = and i64 %cusan_tagPart1156, 63, !dbg !1207
  %cusan_alignMask1158 = shl i64 8, %cusan_tag1157, !dbg !1207
  %cusan_alignMask1159 = sub i64 %cusan_alignMask1158, 1, !dbg !1207
  %cusan_alignMask1160 = xor i64 %cusan_alignMask1159, -1, !dbg !1207
  %cusan_alignedPtrInt1161 = and i64 %cusan_rawPtrInt1145, %cusan_alignMask1160, !dbg !1207
  %cusan_alignedPtr1162 = inttoptr i64 %cusan_alignedPtrInt1161 to ptr, !dbg !1207
  %cusan_exactSize1163 = load i64, ptr %cusan_alignedPtr1162, align 8, !dbg !1207
  %cusan_bound1164 = add i64 %cusan_rawPtrInt1145, 4, !dbg !1207
  %cusan_sizeBound1165 = add i64 %cusan_alignedPtrInt1161, %cusan_exactSize1163, !dbg !1207
  %cusan_isInvalid1166 = icmp ugt i64 %cusan_bound1164, %cusan_sizeBound1165, !dbg !1207
  %cusan_accessOff1167 = sub i64 %cusan_rawPtrInt1145, %cusan_alignedPtrInt1161, !dbg !1207
  %cusan_isInvalidLeft1168 = icmp slt i64 %cusan_accessOff1167, 8, !dbg !1207
  %cusan_isInvalid1169 = or i1 %cusan_isInvalid1166, %cusan_isInvalidLeft1168, !dbg !1207
  %cusan_isInvalidFinal1170 = or i1 %cusan_isInvalid1169, %cusan_isInvalidPtr1144, !dbg !1207
  %cusan_isInvalidOrEpoch1171 = or i1 %cusan_isInvalidFinal1170, %cusan_isEpochInvalidOrPtr1155, !dbg !1207
  br i1 %cusan_isInvalidOrEpoch1171, label %cusan_warn1172, label %mem.cont1173, !dbg !1207, !prof !1092

mem.cont1173:                                     ; preds = %cusan_warn1172, %mem.cont1142
  %64 = load i32, ptr %cusan_rawPtr1146, align 4, !dbg !1207, !origUse0 !1194, !cusan_instrumented !317
  %65 = mul nsw i32 %63, %64, !dbg !1208
  %66 = add nsw i32 %62, %65, !dbg !1209
  %67 = sext i32 %66 to i64, !dbg !1204
  %68 = getelementptr inbounds float, ptr %61, i64 %67, !dbg !1204
  %cusan_origPtrInt128 = ptrtoint ptr %61 to i64, !dbg !1204
  %cusan_gepPtrInt129 = ptrtoint ptr %68 to i64, !dbg !1204
  %cusan_isLocalShifted130 = lshr i64 %cusan_origPtrInt128, 48, !dbg !1204
  %cusan_isLocal131 = and i64 %cusan_isLocalShifted130, 1, !dbg !1204
  %cusan_dynOff132 = mul i64 %cusan_isLocal131, 8, !dbg !1204
  %cusan_dynOff133 = add i64 %cusan_dynOff132, 41, !dbg !1204
  %cusan_tagPart134 = lshr i64 %cusan_origPtrInt128, %cusan_dynOff133, !dbg !1204
  %cusan_tag135 = and i64 %cusan_tagPart134, 63, !dbg !1204
  %cusan_shiftBaseSize136 = add i64 %cusan_tag135, 3, !dbg !1204
  %cusan_leastBits137 = xor i64 %cusan_origPtrInt128, %cusan_gepPtrInt129, !dbg !1204
  %cusan_isInvalid138 = lshr i64 %cusan_leastBits137, %cusan_shiftBaseSize136, !dbg !1204
  %cusan_isInvalidCmp139 = icmp ugt i64 %cusan_isInvalid138, 0, !dbg !1204
  %cusan_isInvalidZExt140 = zext i1 %cusan_isInvalidCmp139 to i64, !dbg !1204
  %cusan_isInvalidShifted141 = shl i64 %cusan_isInvalidZExt140, 63, !dbg !1204
  %cusan_newGEPInt142 = or i64 %cusan_gepPtrInt129, %cusan_isInvalidShifted141, !dbg !1204
  %cusan_newGEP143 = inttoptr i64 %cusan_newGEPInt142 to ptr, !dbg !1204
  %cusan_ptrInt1174 = ptrtoint ptr %cusan_newGEP143 to i64, !dbg !1204
  %cusan_isInvalidPtr1175 = icmp uge i64 %cusan_ptrInt1174, -9223372036854775808, !dbg !1204
  %cusan_rawPtrInt1176 = and i64 %cusan_ptrInt1174, -1152640029630136321, !dbg !1204
  %cusan_rawPtr1177 = inttoptr i64 %cusan_rawPtrInt1176 to ptr, !dbg !1204
  %cusan_isLocalShifted1178 = lshr i64 %cusan_ptrInt1174, 48, !dbg !1204
  %cusan_isLocal1179 = and i64 %cusan_isLocalShifted1178, 1, !dbg !1204
  %cusan_dynOff1180 = mul i64 %cusan_isLocal1179, 8, !dbg !1204
  %cusan_dynOff1181 = add i64 %cusan_dynOff1180, 41, !dbg !1204
  %cusan_ptrEpoch1182 = lshr i64 %cusan_ptrInt1174, 54, !dbg !1204
  %cusan_ptrEpochCast1183 = trunc i64 %cusan_ptrEpoch1182 to i8, !dbg !1204
  %cusan_isEpochInvalid1184 = icmp ugt i8 %cusan_ptrEpochCast1183, %cusan_epochRem, !dbg !1204
  %cusan_isLocali11185 = trunc i64 %cusan_isLocal1179 to i1, !dbg !1204
  %cusan_isEpochInvalidOrPtr1186 = and i1 %cusan_isEpochInvalid1184, %cusan_isLocali11185, !dbg !1204
  %cusan_tagPart1187 = lshr i64 %cusan_ptrInt1174, %cusan_dynOff1181, !dbg !1204
  %cusan_tag1188 = and i64 %cusan_tagPart1187, 63, !dbg !1204
  %cusan_alignMask1189 = shl i64 8, %cusan_tag1188, !dbg !1204
  %cusan_alignMask1190 = sub i64 %cusan_alignMask1189, 1, !dbg !1204
  %cusan_alignMask1191 = xor i64 %cusan_alignMask1190, -1, !dbg !1204
  %cusan_alignedPtrInt1192 = and i64 %cusan_rawPtrInt1176, %cusan_alignMask1191, !dbg !1204
  %cusan_alignedPtr1193 = inttoptr i64 %cusan_alignedPtrInt1192 to ptr, !dbg !1204
  %cusan_exactSize1194 = load i64, ptr %cusan_alignedPtr1193, align 8, !dbg !1204
  %cusan_bound1195 = add i64 %cusan_rawPtrInt1176, 4, !dbg !1204
  %cusan_sizeBound1196 = add i64 %cusan_alignedPtrInt1192, %cusan_exactSize1194, !dbg !1204
  %cusan_isInvalid1197 = icmp ugt i64 %cusan_bound1195, %cusan_sizeBound1196, !dbg !1204
  %cusan_accessOff1198 = sub i64 %cusan_rawPtrInt1176, %cusan_alignedPtrInt1192, !dbg !1204
  %cusan_isInvalidLeft1199 = icmp slt i64 %cusan_accessOff1198, 8, !dbg !1204
  %cusan_isInvalid1200 = or i1 %cusan_isInvalid1197, %cusan_isInvalidLeft1199, !dbg !1204
  %cusan_isInvalidFinal1201 = or i1 %cusan_isInvalid1200, %cusan_isInvalidPtr1175, !dbg !1204
  %cusan_isInvalidOrEpoch1202 = or i1 %cusan_isInvalidFinal1201, %cusan_isEpochInvalidOrPtr1186, !dbg !1204
  br i1 %cusan_isInvalidOrEpoch1202, label %cusan_warn1203, label %mem.cont1204, !dbg !1204, !prof !1092

mem.cont1204:                                     ; preds = %cusan_warn1203, %mem.cont1173
  %69 = load float, ptr %cusan_rawPtr1177, align 4, !dbg !1204, !cusan_instrumented !317
  %70 = fmul contract float %60, %69, !dbg !1210
  %cusan_ptrInt1205 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr102 to i64, !dbg !1211
  %cusan_isInvalidPtr1206 = icmp uge i64 %cusan_ptrInt1205, -9223372036854775808, !dbg !1211
  %cusan_rawPtrInt1207 = and i64 %cusan_ptrInt1205, -1152640029630136321, !dbg !1211
  %cusan_rawPtr1208 = inttoptr i64 %cusan_rawPtrInt1207 to ptr, !dbg !1211
  %cusan_isLocalShifted1209 = lshr i64 %cusan_ptrInt1205, 48, !dbg !1211
  %cusan_isLocal1210 = and i64 %cusan_isLocalShifted1209, 1, !dbg !1211
  %cusan_dynOff1211 = mul i64 %cusan_isLocal1210, 8, !dbg !1211
  %cusan_dynOff1212 = add i64 %cusan_dynOff1211, 41, !dbg !1211
  %cusan_ptrEpoch1213 = lshr i64 %cusan_ptrInt1205, 54, !dbg !1211
  %cusan_ptrEpochCast1214 = trunc i64 %cusan_ptrEpoch1213 to i8, !dbg !1211
  %cusan_isEpochInvalid1215 = icmp ugt i8 %cusan_ptrEpochCast1214, %cusan_epochRem, !dbg !1211
  %cusan_isLocali11216 = trunc i64 %cusan_isLocal1210 to i1, !dbg !1211
  %cusan_isEpochInvalidOrPtr1217 = and i1 %cusan_isEpochInvalid1215, %cusan_isLocali11216, !dbg !1211
  %cusan_tagPart1218 = lshr i64 %cusan_ptrInt1205, %cusan_dynOff1212, !dbg !1211
  %cusan_tag1219 = and i64 %cusan_tagPart1218, 63, !dbg !1211
  %cusan_alignMask1220 = shl i64 8, %cusan_tag1219, !dbg !1211
  %cusan_alignMask1221 = sub i64 %cusan_alignMask1220, 1, !dbg !1211
  %cusan_alignMask1222 = xor i64 %cusan_alignMask1221, -1, !dbg !1211
  %cusan_alignedPtrInt1223 = and i64 %cusan_rawPtrInt1207, %cusan_alignMask1222, !dbg !1211
  %cusan_alignedPtr1224 = inttoptr i64 %cusan_alignedPtrInt1223 to ptr, !dbg !1211
  %cusan_exactSize1225 = load i64, ptr %cusan_alignedPtr1224, align 8, !dbg !1211
  %cusan_bound1226 = add i64 %cusan_rawPtrInt1207, 4, !dbg !1211
  %cusan_sizeBound1227 = add i64 %cusan_alignedPtrInt1223, %cusan_exactSize1225, !dbg !1211
  %cusan_isInvalid1228 = icmp ugt i64 %cusan_bound1226, %cusan_sizeBound1227, !dbg !1211
  %cusan_accessOff1229 = sub i64 %cusan_rawPtrInt1207, %cusan_alignedPtrInt1223, !dbg !1211
  %cusan_isInvalidLeft1230 = icmp slt i64 %cusan_accessOff1229, 8, !dbg !1211
  %cusan_isInvalid1231 = or i1 %cusan_isInvalid1228, %cusan_isInvalidLeft1230, !dbg !1211
  %cusan_isInvalidFinal1232 = or i1 %cusan_isInvalid1231, %cusan_isInvalidPtr1206, !dbg !1211
  %cusan_isInvalidOrEpoch1233 = or i1 %cusan_isInvalidFinal1232, %cusan_isEpochInvalidOrPtr1217, !dbg !1211
  br i1 %cusan_isInvalidOrEpoch1233, label %cusan_warn1234, label %mem.cont1235, !dbg !1211, !prof !1092

mem.cont1235:                                     ; preds = %cusan_warn1234, %mem.cont1204
  %71 = load float, ptr %cusan_rawPtr1208, align 4, !dbg !1211, !origUse0 !1184, !cusan_instrumented !317
  %72 = fadd contract float %71, %70, !dbg !1211
  %cusan_ptrInt1236 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr102 to i64, !dbg !1211
  %cusan_isInvalidPtr1237 = icmp uge i64 %cusan_ptrInt1236, -9223372036854775808, !dbg !1211
  %cusan_rawPtrInt1238 = and i64 %cusan_ptrInt1236, -1152640029630136321, !dbg !1211
  %cusan_rawPtr1239 = inttoptr i64 %cusan_rawPtrInt1238 to ptr, !dbg !1211
  %cusan_isLocalShifted1240 = lshr i64 %cusan_ptrInt1236, 48, !dbg !1211
  %cusan_isLocal1241 = and i64 %cusan_isLocalShifted1240, 1, !dbg !1211
  %cusan_dynOff1242 = mul i64 %cusan_isLocal1241, 8, !dbg !1211
  %cusan_dynOff1243 = add i64 %cusan_dynOff1242, 41, !dbg !1211
  %cusan_ptrEpoch1244 = lshr i64 %cusan_ptrInt1236, 54, !dbg !1211
  %cusan_ptrEpochCast1245 = trunc i64 %cusan_ptrEpoch1244 to i8, !dbg !1211
  %cusan_isEpochInvalid1246 = icmp ugt i8 %cusan_ptrEpochCast1245, %cusan_epochRem, !dbg !1211
  %cusan_isLocali11247 = trunc i64 %cusan_isLocal1241 to i1, !dbg !1211
  %cusan_isEpochInvalidOrPtr1248 = and i1 %cusan_isEpochInvalid1246, %cusan_isLocali11247, !dbg !1211
  %cusan_tagPart1249 = lshr i64 %cusan_ptrInt1236, %cusan_dynOff1243, !dbg !1211
  %cusan_tag1250 = and i64 %cusan_tagPart1249, 63, !dbg !1211
  %cusan_alignMask1251 = shl i64 8, %cusan_tag1250, !dbg !1211
  %cusan_alignMask1252 = sub i64 %cusan_alignMask1251, 1, !dbg !1211
  %cusan_alignMask1253 = xor i64 %cusan_alignMask1252, -1, !dbg !1211
  %cusan_alignedPtrInt1254 = and i64 %cusan_rawPtrInt1238, %cusan_alignMask1253, !dbg !1211
  %cusan_alignedPtr1255 = inttoptr i64 %cusan_alignedPtrInt1254 to ptr, !dbg !1211
  %cusan_exactSize1256 = load i64, ptr %cusan_alignedPtr1255, align 8, !dbg !1211
  %cusan_bound1257 = add i64 %cusan_rawPtrInt1238, 4, !dbg !1211
  %cusan_sizeBound1258 = add i64 %cusan_alignedPtrInt1254, %cusan_exactSize1256, !dbg !1211
  %cusan_isInvalid1259 = icmp ugt i64 %cusan_bound1257, %cusan_sizeBound1258, !dbg !1211
  %cusan_accessOff1260 = sub i64 %cusan_rawPtrInt1238, %cusan_alignedPtrInt1254, !dbg !1211
  %cusan_isInvalidLeft1261 = icmp slt i64 %cusan_accessOff1260, 8, !dbg !1211
  %cusan_isInvalid1262 = or i1 %cusan_isInvalid1259, %cusan_isInvalidLeft1261, !dbg !1211
  %cusan_isInvalidFinal1263 = or i1 %cusan_isInvalid1262, %cusan_isInvalidPtr1237, !dbg !1211
  %cusan_isInvalidOrEpoch1264 = or i1 %cusan_isInvalidFinal1263, %cusan_isEpochInvalidOrPtr1248, !dbg !1211
  br i1 %cusan_isInvalidOrEpoch1264, label %cusan_warn1265, label %mem.cont1266, !dbg !1211, !prof !1092

mem.cont1266:                                     ; preds = %cusan_warn1265, %mem.cont1235
  store float %72, ptr %cusan_rawPtr1239, align 4, !dbg !1211, !origUse1 !1184, !cusan_instrumented !317
  %cusan_ptrInt1267 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr18 to i64, !dbg !1212
  %cusan_isInvalidPtr1268 = icmp uge i64 %cusan_ptrInt1267, -9223372036854775808, !dbg !1212
  %cusan_rawPtrInt1269 = and i64 %cusan_ptrInt1267, -1152640029630136321, !dbg !1212
  %cusan_rawPtr1270 = inttoptr i64 %cusan_rawPtrInt1269 to ptr, !dbg !1212
  %cusan_isLocalShifted1271 = lshr i64 %cusan_ptrInt1267, 48, !dbg !1212
  %cusan_isLocal1272 = and i64 %cusan_isLocalShifted1271, 1, !dbg !1212
  %cusan_dynOff1273 = mul i64 %cusan_isLocal1272, 8, !dbg !1212
  %cusan_dynOff1274 = add i64 %cusan_dynOff1273, 41, !dbg !1212
  %cusan_ptrEpoch1275 = lshr i64 %cusan_ptrInt1267, 54, !dbg !1212
  %cusan_ptrEpochCast1276 = trunc i64 %cusan_ptrEpoch1275 to i8, !dbg !1212
  %cusan_isEpochInvalid1277 = icmp ugt i8 %cusan_ptrEpochCast1276, %cusan_epochRem, !dbg !1212
  %cusan_isLocali11278 = trunc i64 %cusan_isLocal1272 to i1, !dbg !1212
  %cusan_isEpochInvalidOrPtr1279 = and i1 %cusan_isEpochInvalid1277, %cusan_isLocali11278, !dbg !1212
  %cusan_tagPart1280 = lshr i64 %cusan_ptrInt1267, %cusan_dynOff1274, !dbg !1212
  %cusan_tag1281 = and i64 %cusan_tagPart1280, 63, !dbg !1212
  %cusan_alignMask1282 = shl i64 8, %cusan_tag1281, !dbg !1212
  %cusan_alignMask1283 = sub i64 %cusan_alignMask1282, 1, !dbg !1212
  %cusan_alignMask1284 = xor i64 %cusan_alignMask1283, -1, !dbg !1212
  %cusan_alignedPtrInt1285 = and i64 %cusan_rawPtrInt1269, %cusan_alignMask1284, !dbg !1212
  %cusan_alignedPtr1286 = inttoptr i64 %cusan_alignedPtrInt1285 to ptr, !dbg !1212
  %cusan_exactSize1287 = load i64, ptr %cusan_alignedPtr1286, align 8, !dbg !1212
  %cusan_bound1288 = add i64 %cusan_rawPtrInt1269, 8, !dbg !1212
  %cusan_sizeBound1289 = add i64 %cusan_alignedPtrInt1285, %cusan_exactSize1287, !dbg !1212
  %cusan_isInvalid1290 = icmp ugt i64 %cusan_bound1288, %cusan_sizeBound1289, !dbg !1212
  %cusan_accessOff1291 = sub i64 %cusan_rawPtrInt1269, %cusan_alignedPtrInt1285, !dbg !1212
  %cusan_isInvalidLeft1292 = icmp slt i64 %cusan_accessOff1291, 8, !dbg !1212
  %cusan_isInvalid1293 = or i1 %cusan_isInvalid1290, %cusan_isInvalidLeft1292, !dbg !1212
  %cusan_isInvalidFinal1294 = or i1 %cusan_isInvalid1293, %cusan_isInvalidPtr1268, !dbg !1212
  %cusan_isInvalidOrEpoch1295 = or i1 %cusan_isInvalidFinal1294, %cusan_isEpochInvalidOrPtr1279, !dbg !1212
  br i1 %cusan_isInvalidOrEpoch1295, label %cusan_warn1296, label %mem.cont1297, !dbg !1212, !prof !1092

mem.cont1297:                                     ; preds = %cusan_warn1296, %mem.cont1266
  %73 = load ptr, ptr %cusan_rawPtr1270, align 8, !dbg !1212, !origUse0 !1131, !cusan_instrumented !317
  %cusan_ptrInt1298 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr120 to i64, !dbg !1213
  %cusan_isInvalidPtr1299 = icmp uge i64 %cusan_ptrInt1298, -9223372036854775808, !dbg !1213
  %cusan_rawPtrInt1300 = and i64 %cusan_ptrInt1298, -1152640029630136321, !dbg !1213
  %cusan_rawPtr1301 = inttoptr i64 %cusan_rawPtrInt1300 to ptr, !dbg !1213
  %cusan_isLocalShifted1302 = lshr i64 %cusan_ptrInt1298, 48, !dbg !1213
  %cusan_isLocal1303 = and i64 %cusan_isLocalShifted1302, 1, !dbg !1213
  %cusan_dynOff1304 = mul i64 %cusan_isLocal1303, 8, !dbg !1213
  %cusan_dynOff1305 = add i64 %cusan_dynOff1304, 41, !dbg !1213
  %cusan_ptrEpoch1306 = lshr i64 %cusan_ptrInt1298, 54, !dbg !1213
  %cusan_ptrEpochCast1307 = trunc i64 %cusan_ptrEpoch1306 to i8, !dbg !1213
  %cusan_isEpochInvalid1308 = icmp ugt i8 %cusan_ptrEpochCast1307, %cusan_epochRem, !dbg !1213
  %cusan_isLocali11309 = trunc i64 %cusan_isLocal1303 to i1, !dbg !1213
  %cusan_isEpochInvalidOrPtr1310 = and i1 %cusan_isEpochInvalid1308, %cusan_isLocali11309, !dbg !1213
  %cusan_tagPart1311 = lshr i64 %cusan_ptrInt1298, %cusan_dynOff1305, !dbg !1213
  %cusan_tag1312 = and i64 %cusan_tagPart1311, 63, !dbg !1213
  %cusan_alignMask1313 = shl i64 8, %cusan_tag1312, !dbg !1213
  %cusan_alignMask1314 = sub i64 %cusan_alignMask1313, 1, !dbg !1213
  %cusan_alignMask1315 = xor i64 %cusan_alignMask1314, -1, !dbg !1213
  %cusan_alignedPtrInt1316 = and i64 %cusan_rawPtrInt1300, %cusan_alignMask1315, !dbg !1213
  %cusan_alignedPtr1317 = inttoptr i64 %cusan_alignedPtrInt1316 to ptr, !dbg !1213
  %cusan_exactSize1318 = load i64, ptr %cusan_alignedPtr1317, align 8, !dbg !1213
  %cusan_bound1319 = add i64 %cusan_rawPtrInt1300, 4, !dbg !1213
  %cusan_sizeBound1320 = add i64 %cusan_alignedPtrInt1316, %cusan_exactSize1318, !dbg !1213
  %cusan_isInvalid1321 = icmp ugt i64 %cusan_bound1319, %cusan_sizeBound1320, !dbg !1213
  %cusan_accessOff1322 = sub i64 %cusan_rawPtrInt1300, %cusan_alignedPtrInt1316, !dbg !1213
  %cusan_isInvalidLeft1323 = icmp slt i64 %cusan_accessOff1322, 8, !dbg !1213
  %cusan_isInvalid1324 = or i1 %cusan_isInvalid1321, %cusan_isInvalidLeft1323, !dbg !1213
  %cusan_isInvalidFinal1325 = or i1 %cusan_isInvalid1324, %cusan_isInvalidPtr1299, !dbg !1213
  %cusan_isInvalidOrEpoch1326 = or i1 %cusan_isInvalidFinal1325, %cusan_isEpochInvalidOrPtr1310, !dbg !1213
  br i1 %cusan_isInvalidOrEpoch1326, label %cusan_warn1327, label %mem.cont1328, !dbg !1213, !prof !1092

mem.cont1328:                                     ; preds = %cusan_warn1327, %mem.cont1297
  %74 = load i32, ptr %cusan_rawPtr1301, align 4, !dbg !1213, !origUse0 !1194, !cusan_instrumented !317
  %75 = sext i32 %74 to i64, !dbg !1212
  %76 = getelementptr inbounds float, ptr %73, i64 %75, !dbg !1212
  %cusan_origPtrInt144 = ptrtoint ptr %73 to i64, !dbg !1212
  %cusan_gepPtrInt145 = ptrtoint ptr %76 to i64, !dbg !1212
  %cusan_isLocalShifted146 = lshr i64 %cusan_origPtrInt144, 48, !dbg !1212
  %cusan_isLocal147 = and i64 %cusan_isLocalShifted146, 1, !dbg !1212
  %cusan_dynOff148 = mul i64 %cusan_isLocal147, 8, !dbg !1212
  %cusan_dynOff149 = add i64 %cusan_dynOff148, 41, !dbg !1212
  %cusan_tagPart150 = lshr i64 %cusan_origPtrInt144, %cusan_dynOff149, !dbg !1212
  %cusan_tag151 = and i64 %cusan_tagPart150, 63, !dbg !1212
  %cusan_shiftBaseSize152 = add i64 %cusan_tag151, 3, !dbg !1212
  %cusan_leastBits153 = xor i64 %cusan_origPtrInt144, %cusan_gepPtrInt145, !dbg !1212
  %cusan_isInvalid154 = lshr i64 %cusan_leastBits153, %cusan_shiftBaseSize152, !dbg !1212
  %cusan_isInvalidCmp155 = icmp ugt i64 %cusan_isInvalid154, 0, !dbg !1212
  %cusan_isInvalidZExt156 = zext i1 %cusan_isInvalidCmp155 to i64, !dbg !1212
  %cusan_isInvalidShifted157 = shl i64 %cusan_isInvalidZExt156, 63, !dbg !1212
  %cusan_newGEPInt158 = or i64 %cusan_gepPtrInt145, %cusan_isInvalidShifted157, !dbg !1212
  %cusan_newGEP159 = inttoptr i64 %cusan_newGEPInt158 to ptr, !dbg !1212
  %cusan_ptrInt1329 = ptrtoint ptr %cusan_newGEP159 to i64, !dbg !1212
  %cusan_isInvalidPtr1330 = icmp uge i64 %cusan_ptrInt1329, -9223372036854775808, !dbg !1212
  %cusan_rawPtrInt1331 = and i64 %cusan_ptrInt1329, -1152640029630136321, !dbg !1212
  %cusan_rawPtr1332 = inttoptr i64 %cusan_rawPtrInt1331 to ptr, !dbg !1212
  %cusan_isLocalShifted1333 = lshr i64 %cusan_ptrInt1329, 48, !dbg !1212
  %cusan_isLocal1334 = and i64 %cusan_isLocalShifted1333, 1, !dbg !1212
  %cusan_dynOff1335 = mul i64 %cusan_isLocal1334, 8, !dbg !1212
  %cusan_dynOff1336 = add i64 %cusan_dynOff1335, 41, !dbg !1212
  %cusan_ptrEpoch1337 = lshr i64 %cusan_ptrInt1329, 54, !dbg !1212
  %cusan_ptrEpochCast1338 = trunc i64 %cusan_ptrEpoch1337 to i8, !dbg !1212
  %cusan_isEpochInvalid1339 = icmp ugt i8 %cusan_ptrEpochCast1338, %cusan_epochRem, !dbg !1212
  %cusan_isLocali11340 = trunc i64 %cusan_isLocal1334 to i1, !dbg !1212
  %cusan_isEpochInvalidOrPtr1341 = and i1 %cusan_isEpochInvalid1339, %cusan_isLocali11340, !dbg !1212
  %cusan_tagPart1342 = lshr i64 %cusan_ptrInt1329, %cusan_dynOff1336, !dbg !1212
  %cusan_tag1343 = and i64 %cusan_tagPart1342, 63, !dbg !1212
  %cusan_alignMask1344 = shl i64 8, %cusan_tag1343, !dbg !1212
  %cusan_alignMask1345 = sub i64 %cusan_alignMask1344, 1, !dbg !1212
  %cusan_alignMask1346 = xor i64 %cusan_alignMask1345, -1, !dbg !1212
  %cusan_alignedPtrInt1347 = and i64 %cusan_rawPtrInt1331, %cusan_alignMask1346, !dbg !1212
  %cusan_alignedPtr1348 = inttoptr i64 %cusan_alignedPtrInt1347 to ptr, !dbg !1212
  %cusan_exactSize1349 = load i64, ptr %cusan_alignedPtr1348, align 8, !dbg !1212
  %cusan_bound1350 = add i64 %cusan_rawPtrInt1331, 4, !dbg !1212
  %cusan_sizeBound1351 = add i64 %cusan_alignedPtrInt1347, %cusan_exactSize1349, !dbg !1212
  %cusan_isInvalid1352 = icmp ugt i64 %cusan_bound1350, %cusan_sizeBound1351, !dbg !1212
  %cusan_accessOff1353 = sub i64 %cusan_rawPtrInt1331, %cusan_alignedPtrInt1347, !dbg !1212
  %cusan_isInvalidLeft1354 = icmp slt i64 %cusan_accessOff1353, 8, !dbg !1212
  %cusan_isInvalid1355 = or i1 %cusan_isInvalid1352, %cusan_isInvalidLeft1354, !dbg !1212
  %cusan_isInvalidFinal1356 = or i1 %cusan_isInvalid1355, %cusan_isInvalidPtr1330, !dbg !1212
  %cusan_isInvalidOrEpoch1357 = or i1 %cusan_isInvalidFinal1356, %cusan_isEpochInvalidOrPtr1341, !dbg !1212
  br i1 %cusan_isInvalidOrEpoch1357, label %cusan_warn1358, label %mem.cont1359, !dbg !1212, !prof !1092

mem.cont1359:                                     ; preds = %cusan_warn1358, %mem.cont1328
  %77 = load float, ptr %cusan_rawPtr1332, align 4, !dbg !1212, !cusan_instrumented !317
  %cusan_ptrInt1360 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr66 to i64, !dbg !1214
  %cusan_isInvalidPtr1361 = icmp uge i64 %cusan_ptrInt1360, -9223372036854775808, !dbg !1214
  %cusan_rawPtrInt1362 = and i64 %cusan_ptrInt1360, -1152640029630136321, !dbg !1214
  %cusan_rawPtr1363 = inttoptr i64 %cusan_rawPtrInt1362 to ptr, !dbg !1214
  %cusan_isLocalShifted1364 = lshr i64 %cusan_ptrInt1360, 48, !dbg !1214
  %cusan_isLocal1365 = and i64 %cusan_isLocalShifted1364, 1, !dbg !1214
  %cusan_dynOff1366 = mul i64 %cusan_isLocal1365, 8, !dbg !1214
  %cusan_dynOff1367 = add i64 %cusan_dynOff1366, 41, !dbg !1214
  %cusan_ptrEpoch1368 = lshr i64 %cusan_ptrInt1360, 54, !dbg !1214
  %cusan_ptrEpochCast1369 = trunc i64 %cusan_ptrEpoch1368 to i8, !dbg !1214
  %cusan_isEpochInvalid1370 = icmp ugt i8 %cusan_ptrEpochCast1369, %cusan_epochRem, !dbg !1214
  %cusan_isLocali11371 = trunc i64 %cusan_isLocal1365 to i1, !dbg !1214
  %cusan_isEpochInvalidOrPtr1372 = and i1 %cusan_isEpochInvalid1370, %cusan_isLocali11371, !dbg !1214
  %cusan_tagPart1373 = lshr i64 %cusan_ptrInt1360, %cusan_dynOff1367, !dbg !1214
  %cusan_tag1374 = and i64 %cusan_tagPart1373, 63, !dbg !1214
  %cusan_alignMask1375 = shl i64 8, %cusan_tag1374, !dbg !1214
  %cusan_alignMask1376 = sub i64 %cusan_alignMask1375, 1, !dbg !1214
  %cusan_alignMask1377 = xor i64 %cusan_alignMask1376, -1, !dbg !1214
  %cusan_alignedPtrInt1378 = and i64 %cusan_rawPtrInt1362, %cusan_alignMask1377, !dbg !1214
  %cusan_alignedPtr1379 = inttoptr i64 %cusan_alignedPtrInt1378 to ptr, !dbg !1214
  %cusan_exactSize1380 = load i64, ptr %cusan_alignedPtr1379, align 8, !dbg !1214
  %cusan_bound1381 = add i64 %cusan_rawPtrInt1362, 8, !dbg !1214
  %cusan_sizeBound1382 = add i64 %cusan_alignedPtrInt1378, %cusan_exactSize1380, !dbg !1214
  %cusan_isInvalid1383 = icmp ugt i64 %cusan_bound1381, %cusan_sizeBound1382, !dbg !1214
  %cusan_accessOff1384 = sub i64 %cusan_rawPtrInt1362, %cusan_alignedPtrInt1378, !dbg !1214
  %cusan_isInvalidLeft1385 = icmp slt i64 %cusan_accessOff1384, 8, !dbg !1214
  %cusan_isInvalid1386 = or i1 %cusan_isInvalid1383, %cusan_isInvalidLeft1385, !dbg !1214
  %cusan_isInvalidFinal1387 = or i1 %cusan_isInvalid1386, %cusan_isInvalidPtr1361, !dbg !1214
  %cusan_isInvalidOrEpoch1388 = or i1 %cusan_isInvalidFinal1387, %cusan_isEpochInvalidOrPtr1372, !dbg !1214
  br i1 %cusan_isInvalidOrEpoch1388, label %cusan_warn1389, label %mem.cont1390, !dbg !1214, !prof !1092

mem.cont1390:                                     ; preds = %cusan_warn1389, %mem.cont1359
  %78 = load ptr, ptr %cusan_rawPtr1363, align 8, !dbg !1214, !origUse0 !1155, !cusan_instrumented !317
  %cusan_ptrInt1391 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1215
  %cusan_isInvalidPtr1392 = icmp uge i64 %cusan_ptrInt1391, -9223372036854775808, !dbg !1215
  %cusan_rawPtrInt1393 = and i64 %cusan_ptrInt1391, -1152640029630136321, !dbg !1215
  %cusan_rawPtr1394 = inttoptr i64 %cusan_rawPtrInt1393 to ptr, !dbg !1215
  %cusan_isLocalShifted1395 = lshr i64 %cusan_ptrInt1391, 48, !dbg !1215
  %cusan_isLocal1396 = and i64 %cusan_isLocalShifted1395, 1, !dbg !1215
  %cusan_dynOff1397 = mul i64 %cusan_isLocal1396, 8, !dbg !1215
  %cusan_dynOff1398 = add i64 %cusan_dynOff1397, 41, !dbg !1215
  %cusan_ptrEpoch1399 = lshr i64 %cusan_ptrInt1391, 54, !dbg !1215
  %cusan_ptrEpochCast1400 = trunc i64 %cusan_ptrEpoch1399 to i8, !dbg !1215
  %cusan_isEpochInvalid1401 = icmp ugt i8 %cusan_ptrEpochCast1400, %cusan_epochRem, !dbg !1215
  %cusan_isLocali11402 = trunc i64 %cusan_isLocal1396 to i1, !dbg !1215
  %cusan_isEpochInvalidOrPtr1403 = and i1 %cusan_isEpochInvalid1401, %cusan_isLocali11402, !dbg !1215
  %cusan_tagPart1404 = lshr i64 %cusan_ptrInt1391, %cusan_dynOff1398, !dbg !1215
  %cusan_tag1405 = and i64 %cusan_tagPart1404, 63, !dbg !1215
  %cusan_alignMask1406 = shl i64 8, %cusan_tag1405, !dbg !1215
  %cusan_alignMask1407 = sub i64 %cusan_alignMask1406, 1, !dbg !1215
  %cusan_alignMask1408 = xor i64 %cusan_alignMask1407, -1, !dbg !1215
  %cusan_alignedPtrInt1409 = and i64 %cusan_rawPtrInt1393, %cusan_alignMask1408, !dbg !1215
  %cusan_alignedPtr1410 = inttoptr i64 %cusan_alignedPtrInt1409 to ptr, !dbg !1215
  %cusan_exactSize1411 = load i64, ptr %cusan_alignedPtr1410, align 8, !dbg !1215
  %cusan_bound1412 = add i64 %cusan_rawPtrInt1393, 4, !dbg !1215
  %cusan_sizeBound1413 = add i64 %cusan_alignedPtrInt1409, %cusan_exactSize1411, !dbg !1215
  %cusan_isInvalid1414 = icmp ugt i64 %cusan_bound1412, %cusan_sizeBound1413, !dbg !1215
  %cusan_accessOff1415 = sub i64 %cusan_rawPtrInt1393, %cusan_alignedPtrInt1409, !dbg !1215
  %cusan_isInvalidLeft1416 = icmp slt i64 %cusan_accessOff1415, 8, !dbg !1215
  %cusan_isInvalid1417 = or i1 %cusan_isInvalid1414, %cusan_isInvalidLeft1416, !dbg !1215
  %cusan_isInvalidFinal1418 = or i1 %cusan_isInvalid1417, %cusan_isInvalidPtr1392, !dbg !1215
  %cusan_isInvalidOrEpoch1419 = or i1 %cusan_isInvalidFinal1418, %cusan_isEpochInvalidOrPtr1403, !dbg !1215
  br i1 %cusan_isInvalidOrEpoch1419, label %cusan_warn1420, label %mem.cont1421, !dbg !1215, !prof !1092

mem.cont1421:                                     ; preds = %cusan_warn1420, %mem.cont1390
  %79 = load i32, ptr %cusan_rawPtr1394, align 4, !dbg !1215, !origUse0 !1174, !cusan_instrumented !317
  %cusan_ptrInt1422 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr96 to i64, !dbg !1216
  %cusan_isInvalidPtr1423 = icmp uge i64 %cusan_ptrInt1422, -9223372036854775808, !dbg !1216
  %cusan_rawPtrInt1424 = and i64 %cusan_ptrInt1422, -1152640029630136321, !dbg !1216
  %cusan_rawPtr1425 = inttoptr i64 %cusan_rawPtrInt1424 to ptr, !dbg !1216
  %cusan_isLocalShifted1426 = lshr i64 %cusan_ptrInt1422, 48, !dbg !1216
  %cusan_isLocal1427 = and i64 %cusan_isLocalShifted1426, 1, !dbg !1216
  %cusan_dynOff1428 = mul i64 %cusan_isLocal1427, 8, !dbg !1216
  %cusan_dynOff1429 = add i64 %cusan_dynOff1428, 41, !dbg !1216
  %cusan_ptrEpoch1430 = lshr i64 %cusan_ptrInt1422, 54, !dbg !1216
  %cusan_ptrEpochCast1431 = trunc i64 %cusan_ptrEpoch1430 to i8, !dbg !1216
  %cusan_isEpochInvalid1432 = icmp ugt i8 %cusan_ptrEpochCast1431, %cusan_epochRem, !dbg !1216
  %cusan_isLocali11433 = trunc i64 %cusan_isLocal1427 to i1, !dbg !1216
  %cusan_isEpochInvalidOrPtr1434 = and i1 %cusan_isEpochInvalid1432, %cusan_isLocali11433, !dbg !1216
  %cusan_tagPart1435 = lshr i64 %cusan_ptrInt1422, %cusan_dynOff1429, !dbg !1216
  %cusan_tag1436 = and i64 %cusan_tagPart1435, 63, !dbg !1216
  %cusan_alignMask1437 = shl i64 8, %cusan_tag1436, !dbg !1216
  %cusan_alignMask1438 = sub i64 %cusan_alignMask1437, 1, !dbg !1216
  %cusan_alignMask1439 = xor i64 %cusan_alignMask1438, -1, !dbg !1216
  %cusan_alignedPtrInt1440 = and i64 %cusan_rawPtrInt1424, %cusan_alignMask1439, !dbg !1216
  %cusan_alignedPtr1441 = inttoptr i64 %cusan_alignedPtrInt1440 to ptr, !dbg !1216
  %cusan_exactSize1442 = load i64, ptr %cusan_alignedPtr1441, align 8, !dbg !1216
  %cusan_bound1443 = add i64 %cusan_rawPtrInt1424, 4, !dbg !1216
  %cusan_sizeBound1444 = add i64 %cusan_alignedPtrInt1440, %cusan_exactSize1442, !dbg !1216
  %cusan_isInvalid1445 = icmp ugt i64 %cusan_bound1443, %cusan_sizeBound1444, !dbg !1216
  %cusan_accessOff1446 = sub i64 %cusan_rawPtrInt1424, %cusan_alignedPtrInt1440, !dbg !1216
  %cusan_isInvalidLeft1447 = icmp slt i64 %cusan_accessOff1446, 8, !dbg !1216
  %cusan_isInvalid1448 = or i1 %cusan_isInvalid1445, %cusan_isInvalidLeft1447, !dbg !1216
  %cusan_isInvalidFinal1449 = or i1 %cusan_isInvalid1448, %cusan_isInvalidPtr1423, !dbg !1216
  %cusan_isInvalidOrEpoch1450 = or i1 %cusan_isInvalidFinal1449, %cusan_isEpochInvalidOrPtr1434, !dbg !1216
  br i1 %cusan_isInvalidOrEpoch1450, label %cusan_warn1451, label %mem.cont1452, !dbg !1216, !prof !1092

mem.cont1452:                                     ; preds = %cusan_warn1451, %mem.cont1421
  %80 = load i32, ptr %cusan_rawPtr1425, align 4, !dbg !1216, !origUse0 !1181, !cusan_instrumented !317
  %cusan_ptrInt1453 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr120 to i64, !dbg !1217
  %cusan_isInvalidPtr1454 = icmp uge i64 %cusan_ptrInt1453, -9223372036854775808, !dbg !1217
  %cusan_rawPtrInt1455 = and i64 %cusan_ptrInt1453, -1152640029630136321, !dbg !1217
  %cusan_rawPtr1456 = inttoptr i64 %cusan_rawPtrInt1455 to ptr, !dbg !1217
  %cusan_isLocalShifted1457 = lshr i64 %cusan_ptrInt1453, 48, !dbg !1217
  %cusan_isLocal1458 = and i64 %cusan_isLocalShifted1457, 1, !dbg !1217
  %cusan_dynOff1459 = mul i64 %cusan_isLocal1458, 8, !dbg !1217
  %cusan_dynOff1460 = add i64 %cusan_dynOff1459, 41, !dbg !1217
  %cusan_ptrEpoch1461 = lshr i64 %cusan_ptrInt1453, 54, !dbg !1217
  %cusan_ptrEpochCast1462 = trunc i64 %cusan_ptrEpoch1461 to i8, !dbg !1217
  %cusan_isEpochInvalid1463 = icmp ugt i8 %cusan_ptrEpochCast1462, %cusan_epochRem, !dbg !1217
  %cusan_isLocali11464 = trunc i64 %cusan_isLocal1458 to i1, !dbg !1217
  %cusan_isEpochInvalidOrPtr1465 = and i1 %cusan_isEpochInvalid1463, %cusan_isLocali11464, !dbg !1217
  %cusan_tagPart1466 = lshr i64 %cusan_ptrInt1453, %cusan_dynOff1460, !dbg !1217
  %cusan_tag1467 = and i64 %cusan_tagPart1466, 63, !dbg !1217
  %cusan_alignMask1468 = shl i64 8, %cusan_tag1467, !dbg !1217
  %cusan_alignMask1469 = sub i64 %cusan_alignMask1468, 1, !dbg !1217
  %cusan_alignMask1470 = xor i64 %cusan_alignMask1469, -1, !dbg !1217
  %cusan_alignedPtrInt1471 = and i64 %cusan_rawPtrInt1455, %cusan_alignMask1470, !dbg !1217
  %cusan_alignedPtr1472 = inttoptr i64 %cusan_alignedPtrInt1471 to ptr, !dbg !1217
  %cusan_exactSize1473 = load i64, ptr %cusan_alignedPtr1472, align 8, !dbg !1217
  %cusan_bound1474 = add i64 %cusan_rawPtrInt1455, 4, !dbg !1217
  %cusan_sizeBound1475 = add i64 %cusan_alignedPtrInt1471, %cusan_exactSize1473, !dbg !1217
  %cusan_isInvalid1476 = icmp ugt i64 %cusan_bound1474, %cusan_sizeBound1475, !dbg !1217
  %cusan_accessOff1477 = sub i64 %cusan_rawPtrInt1455, %cusan_alignedPtrInt1471, !dbg !1217
  %cusan_isInvalidLeft1478 = icmp slt i64 %cusan_accessOff1477, 8, !dbg !1217
  %cusan_isInvalid1479 = or i1 %cusan_isInvalid1476, %cusan_isInvalidLeft1478, !dbg !1217
  %cusan_isInvalidFinal1480 = or i1 %cusan_isInvalid1479, %cusan_isInvalidPtr1454, !dbg !1217
  %cusan_isInvalidOrEpoch1481 = or i1 %cusan_isInvalidFinal1480, %cusan_isEpochInvalidOrPtr1465, !dbg !1217
  br i1 %cusan_isInvalidOrEpoch1481, label %cusan_warn1482, label %mem.cont1483, !dbg !1217, !prof !1092

mem.cont1483:                                     ; preds = %cusan_warn1482, %mem.cont1452
  %81 = load i32, ptr %cusan_rawPtr1456, align 4, !dbg !1217, !origUse0 !1194, !cusan_instrumented !317
  %82 = mul nsw i32 %80, %81, !dbg !1218
  %83 = add nsw i32 %79, %82, !dbg !1219
  %84 = sext i32 %83 to i64, !dbg !1214
  %85 = getelementptr inbounds float, ptr %78, i64 %84, !dbg !1214
  %cusan_origPtrInt160 = ptrtoint ptr %78 to i64, !dbg !1214
  %cusan_gepPtrInt161 = ptrtoint ptr %85 to i64, !dbg !1214
  %cusan_isLocalShifted162 = lshr i64 %cusan_origPtrInt160, 48, !dbg !1214
  %cusan_isLocal163 = and i64 %cusan_isLocalShifted162, 1, !dbg !1214
  %cusan_dynOff164 = mul i64 %cusan_isLocal163, 8, !dbg !1214
  %cusan_dynOff165 = add i64 %cusan_dynOff164, 41, !dbg !1214
  %cusan_tagPart166 = lshr i64 %cusan_origPtrInt160, %cusan_dynOff165, !dbg !1214
  %cusan_tag167 = and i64 %cusan_tagPart166, 63, !dbg !1214
  %cusan_shiftBaseSize168 = add i64 %cusan_tag167, 3, !dbg !1214
  %cusan_leastBits169 = xor i64 %cusan_origPtrInt160, %cusan_gepPtrInt161, !dbg !1214
  %cusan_isInvalid170 = lshr i64 %cusan_leastBits169, %cusan_shiftBaseSize168, !dbg !1214
  %cusan_isInvalidCmp171 = icmp ugt i64 %cusan_isInvalid170, 0, !dbg !1214
  %cusan_isInvalidZExt172 = zext i1 %cusan_isInvalidCmp171 to i64, !dbg !1214
  %cusan_isInvalidShifted173 = shl i64 %cusan_isInvalidZExt172, 63, !dbg !1214
  %cusan_newGEPInt174 = or i64 %cusan_gepPtrInt161, %cusan_isInvalidShifted173, !dbg !1214
  %cusan_newGEP175 = inttoptr i64 %cusan_newGEPInt174 to ptr, !dbg !1214
  %cusan_ptrInt1484 = ptrtoint ptr %cusan_newGEP175 to i64, !dbg !1214
  %cusan_isInvalidPtr1485 = icmp uge i64 %cusan_ptrInt1484, -9223372036854775808, !dbg !1214
  %cusan_rawPtrInt1486 = and i64 %cusan_ptrInt1484, -1152640029630136321, !dbg !1214
  %cusan_rawPtr1487 = inttoptr i64 %cusan_rawPtrInt1486 to ptr, !dbg !1214
  %cusan_isLocalShifted1488 = lshr i64 %cusan_ptrInt1484, 48, !dbg !1214
  %cusan_isLocal1489 = and i64 %cusan_isLocalShifted1488, 1, !dbg !1214
  %cusan_dynOff1490 = mul i64 %cusan_isLocal1489, 8, !dbg !1214
  %cusan_dynOff1491 = add i64 %cusan_dynOff1490, 41, !dbg !1214
  %cusan_ptrEpoch1492 = lshr i64 %cusan_ptrInt1484, 54, !dbg !1214
  %cusan_ptrEpochCast1493 = trunc i64 %cusan_ptrEpoch1492 to i8, !dbg !1214
  %cusan_isEpochInvalid1494 = icmp ugt i8 %cusan_ptrEpochCast1493, %cusan_epochRem, !dbg !1214
  %cusan_isLocali11495 = trunc i64 %cusan_isLocal1489 to i1, !dbg !1214
  %cusan_isEpochInvalidOrPtr1496 = and i1 %cusan_isEpochInvalid1494, %cusan_isLocali11495, !dbg !1214
  %cusan_tagPart1497 = lshr i64 %cusan_ptrInt1484, %cusan_dynOff1491, !dbg !1214
  %cusan_tag1498 = and i64 %cusan_tagPart1497, 63, !dbg !1214
  %cusan_alignMask1499 = shl i64 8, %cusan_tag1498, !dbg !1214
  %cusan_alignMask1500 = sub i64 %cusan_alignMask1499, 1, !dbg !1214
  %cusan_alignMask1501 = xor i64 %cusan_alignMask1500, -1, !dbg !1214
  %cusan_alignedPtrInt1502 = and i64 %cusan_rawPtrInt1486, %cusan_alignMask1501, !dbg !1214
  %cusan_alignedPtr1503 = inttoptr i64 %cusan_alignedPtrInt1502 to ptr, !dbg !1214
  %cusan_exactSize1504 = load i64, ptr %cusan_alignedPtr1503, align 8, !dbg !1214
  %cusan_bound1505 = add i64 %cusan_rawPtrInt1486, 4, !dbg !1214
  %cusan_sizeBound1506 = add i64 %cusan_alignedPtrInt1502, %cusan_exactSize1504, !dbg !1214
  %cusan_isInvalid1507 = icmp ugt i64 %cusan_bound1505, %cusan_sizeBound1506, !dbg !1214
  %cusan_accessOff1508 = sub i64 %cusan_rawPtrInt1486, %cusan_alignedPtrInt1502, !dbg !1214
  %cusan_isInvalidLeft1509 = icmp slt i64 %cusan_accessOff1508, 8, !dbg !1214
  %cusan_isInvalid1510 = or i1 %cusan_isInvalid1507, %cusan_isInvalidLeft1509, !dbg !1214
  %cusan_isInvalidFinal1511 = or i1 %cusan_isInvalid1510, %cusan_isInvalidPtr1485, !dbg !1214
  %cusan_isInvalidOrEpoch1512 = or i1 %cusan_isInvalidFinal1511, %cusan_isEpochInvalidOrPtr1496, !dbg !1214
  br i1 %cusan_isInvalidOrEpoch1512, label %cusan_warn1513, label %mem.cont1514, !dbg !1214, !prof !1092

mem.cont1514:                                     ; preds = %cusan_warn1513, %mem.cont1483
  %86 = load float, ptr %cusan_rawPtr1487, align 4, !dbg !1214, !cusan_instrumented !317
  %87 = fmul contract float %77, %86, !dbg !1220
  %cusan_ptrInt1515 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr108 to i64, !dbg !1221
  %cusan_isInvalidPtr1516 = icmp uge i64 %cusan_ptrInt1515, -9223372036854775808, !dbg !1221
  %cusan_rawPtrInt1517 = and i64 %cusan_ptrInt1515, -1152640029630136321, !dbg !1221
  %cusan_rawPtr1518 = inttoptr i64 %cusan_rawPtrInt1517 to ptr, !dbg !1221
  %cusan_isLocalShifted1519 = lshr i64 %cusan_ptrInt1515, 48, !dbg !1221
  %cusan_isLocal1520 = and i64 %cusan_isLocalShifted1519, 1, !dbg !1221
  %cusan_dynOff1521 = mul i64 %cusan_isLocal1520, 8, !dbg !1221
  %cusan_dynOff1522 = add i64 %cusan_dynOff1521, 41, !dbg !1221
  %cusan_ptrEpoch1523 = lshr i64 %cusan_ptrInt1515, 54, !dbg !1221
  %cusan_ptrEpochCast1524 = trunc i64 %cusan_ptrEpoch1523 to i8, !dbg !1221
  %cusan_isEpochInvalid1525 = icmp ugt i8 %cusan_ptrEpochCast1524, %cusan_epochRem, !dbg !1221
  %cusan_isLocali11526 = trunc i64 %cusan_isLocal1520 to i1, !dbg !1221
  %cusan_isEpochInvalidOrPtr1527 = and i1 %cusan_isEpochInvalid1525, %cusan_isLocali11526, !dbg !1221
  %cusan_tagPart1528 = lshr i64 %cusan_ptrInt1515, %cusan_dynOff1522, !dbg !1221
  %cusan_tag1529 = and i64 %cusan_tagPart1528, 63, !dbg !1221
  %cusan_alignMask1530 = shl i64 8, %cusan_tag1529, !dbg !1221
  %cusan_alignMask1531 = sub i64 %cusan_alignMask1530, 1, !dbg !1221
  %cusan_alignMask1532 = xor i64 %cusan_alignMask1531, -1, !dbg !1221
  %cusan_alignedPtrInt1533 = and i64 %cusan_rawPtrInt1517, %cusan_alignMask1532, !dbg !1221
  %cusan_alignedPtr1534 = inttoptr i64 %cusan_alignedPtrInt1533 to ptr, !dbg !1221
  %cusan_exactSize1535 = load i64, ptr %cusan_alignedPtr1534, align 8, !dbg !1221
  %cusan_bound1536 = add i64 %cusan_rawPtrInt1517, 4, !dbg !1221
  %cusan_sizeBound1537 = add i64 %cusan_alignedPtrInt1533, %cusan_exactSize1535, !dbg !1221
  %cusan_isInvalid1538 = icmp ugt i64 %cusan_bound1536, %cusan_sizeBound1537, !dbg !1221
  %cusan_accessOff1539 = sub i64 %cusan_rawPtrInt1517, %cusan_alignedPtrInt1533, !dbg !1221
  %cusan_isInvalidLeft1540 = icmp slt i64 %cusan_accessOff1539, 8, !dbg !1221
  %cusan_isInvalid1541 = or i1 %cusan_isInvalid1538, %cusan_isInvalidLeft1540, !dbg !1221
  %cusan_isInvalidFinal1542 = or i1 %cusan_isInvalid1541, %cusan_isInvalidPtr1516, !dbg !1221
  %cusan_isInvalidOrEpoch1543 = or i1 %cusan_isInvalidFinal1542, %cusan_isEpochInvalidOrPtr1527, !dbg !1221
  br i1 %cusan_isInvalidOrEpoch1543, label %cusan_warn1544, label %mem.cont1545, !dbg !1221, !prof !1092

mem.cont1545:                                     ; preds = %cusan_warn1544, %mem.cont1514
  %88 = load float, ptr %cusan_rawPtr1518, align 4, !dbg !1221, !origUse0 !1187, !cusan_instrumented !317
  %89 = fadd contract float %88, %87, !dbg !1221
  %cusan_ptrInt1546 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr108 to i64, !dbg !1221
  %cusan_isInvalidPtr1547 = icmp uge i64 %cusan_ptrInt1546, -9223372036854775808, !dbg !1221
  %cusan_rawPtrInt1548 = and i64 %cusan_ptrInt1546, -1152640029630136321, !dbg !1221
  %cusan_rawPtr1549 = inttoptr i64 %cusan_rawPtrInt1548 to ptr, !dbg !1221
  %cusan_isLocalShifted1550 = lshr i64 %cusan_ptrInt1546, 48, !dbg !1221
  %cusan_isLocal1551 = and i64 %cusan_isLocalShifted1550, 1, !dbg !1221
  %cusan_dynOff1552 = mul i64 %cusan_isLocal1551, 8, !dbg !1221
  %cusan_dynOff1553 = add i64 %cusan_dynOff1552, 41, !dbg !1221
  %cusan_ptrEpoch1554 = lshr i64 %cusan_ptrInt1546, 54, !dbg !1221
  %cusan_ptrEpochCast1555 = trunc i64 %cusan_ptrEpoch1554 to i8, !dbg !1221
  %cusan_isEpochInvalid1556 = icmp ugt i8 %cusan_ptrEpochCast1555, %cusan_epochRem, !dbg !1221
  %cusan_isLocali11557 = trunc i64 %cusan_isLocal1551 to i1, !dbg !1221
  %cusan_isEpochInvalidOrPtr1558 = and i1 %cusan_isEpochInvalid1556, %cusan_isLocali11557, !dbg !1221
  %cusan_tagPart1559 = lshr i64 %cusan_ptrInt1546, %cusan_dynOff1553, !dbg !1221
  %cusan_tag1560 = and i64 %cusan_tagPart1559, 63, !dbg !1221
  %cusan_alignMask1561 = shl i64 8, %cusan_tag1560, !dbg !1221
  %cusan_alignMask1562 = sub i64 %cusan_alignMask1561, 1, !dbg !1221
  %cusan_alignMask1563 = xor i64 %cusan_alignMask1562, -1, !dbg !1221
  %cusan_alignedPtrInt1564 = and i64 %cusan_rawPtrInt1548, %cusan_alignMask1563, !dbg !1221
  %cusan_alignedPtr1565 = inttoptr i64 %cusan_alignedPtrInt1564 to ptr, !dbg !1221
  %cusan_exactSize1566 = load i64, ptr %cusan_alignedPtr1565, align 8, !dbg !1221
  %cusan_bound1567 = add i64 %cusan_rawPtrInt1548, 4, !dbg !1221
  %cusan_sizeBound1568 = add i64 %cusan_alignedPtrInt1564, %cusan_exactSize1566, !dbg !1221
  %cusan_isInvalid1569 = icmp ugt i64 %cusan_bound1567, %cusan_sizeBound1568, !dbg !1221
  %cusan_accessOff1570 = sub i64 %cusan_rawPtrInt1548, %cusan_alignedPtrInt1564, !dbg !1221
  %cusan_isInvalidLeft1571 = icmp slt i64 %cusan_accessOff1570, 8, !dbg !1221
  %cusan_isInvalid1572 = or i1 %cusan_isInvalid1569, %cusan_isInvalidLeft1571, !dbg !1221
  %cusan_isInvalidFinal1573 = or i1 %cusan_isInvalid1572, %cusan_isInvalidPtr1547, !dbg !1221
  %cusan_isInvalidOrEpoch1574 = or i1 %cusan_isInvalidFinal1573, %cusan_isEpochInvalidOrPtr1558, !dbg !1221
  br i1 %cusan_isInvalidOrEpoch1574, label %cusan_warn1575, label %mem.cont1576, !dbg !1221, !prof !1092

mem.cont1576:                                     ; preds = %cusan_warn1575, %mem.cont1545
  store float %89, ptr %cusan_rawPtr1549, align 4, !dbg !1221, !origUse1 !1187, !cusan_instrumented !317
  br label %90, !dbg !1222

90:                                               ; preds = %mem.cont1576
  %cusan_ptrInt1577 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr120 to i64, !dbg !1223
  %cusan_isInvalidPtr1578 = icmp uge i64 %cusan_ptrInt1577, -9223372036854775808, !dbg !1223
  %cusan_rawPtrInt1579 = and i64 %cusan_ptrInt1577, -1152640029630136321, !dbg !1223
  %cusan_rawPtr1580 = inttoptr i64 %cusan_rawPtrInt1579 to ptr, !dbg !1223
  %cusan_isLocalShifted1581 = lshr i64 %cusan_ptrInt1577, 48, !dbg !1223
  %cusan_isLocal1582 = and i64 %cusan_isLocalShifted1581, 1, !dbg !1223
  %cusan_dynOff1583 = mul i64 %cusan_isLocal1582, 8, !dbg !1223
  %cusan_dynOff1584 = add i64 %cusan_dynOff1583, 41, !dbg !1223
  %cusan_ptrEpoch1585 = lshr i64 %cusan_ptrInt1577, 54, !dbg !1223
  %cusan_ptrEpochCast1586 = trunc i64 %cusan_ptrEpoch1585 to i8, !dbg !1223
  %cusan_isEpochInvalid1587 = icmp ugt i8 %cusan_ptrEpochCast1586, %cusan_epochRem, !dbg !1223
  %cusan_isLocali11588 = trunc i64 %cusan_isLocal1582 to i1, !dbg !1223
  %cusan_isEpochInvalidOrPtr1589 = and i1 %cusan_isEpochInvalid1587, %cusan_isLocali11588, !dbg !1223
  %cusan_tagPart1590 = lshr i64 %cusan_ptrInt1577, %cusan_dynOff1584, !dbg !1223
  %cusan_tag1591 = and i64 %cusan_tagPart1590, 63, !dbg !1223
  %cusan_alignMask1592 = shl i64 8, %cusan_tag1591, !dbg !1223
  %cusan_alignMask1593 = sub i64 %cusan_alignMask1592, 1, !dbg !1223
  %cusan_alignMask1594 = xor i64 %cusan_alignMask1593, -1, !dbg !1223
  %cusan_alignedPtrInt1595 = and i64 %cusan_rawPtrInt1579, %cusan_alignMask1594, !dbg !1223
  %cusan_alignedPtr1596 = inttoptr i64 %cusan_alignedPtrInt1595 to ptr, !dbg !1223
  %cusan_exactSize1597 = load i64, ptr %cusan_alignedPtr1596, align 8, !dbg !1223
  %cusan_bound1598 = add i64 %cusan_rawPtrInt1579, 4, !dbg !1223
  %cusan_sizeBound1599 = add i64 %cusan_alignedPtrInt1595, %cusan_exactSize1597, !dbg !1223
  %cusan_isInvalid1600 = icmp ugt i64 %cusan_bound1598, %cusan_sizeBound1599, !dbg !1223
  %cusan_accessOff1601 = sub i64 %cusan_rawPtrInt1579, %cusan_alignedPtrInt1595, !dbg !1223
  %cusan_isInvalidLeft1602 = icmp slt i64 %cusan_accessOff1601, 8, !dbg !1223
  %cusan_isInvalid1603 = or i1 %cusan_isInvalid1600, %cusan_isInvalidLeft1602, !dbg !1223
  %cusan_isInvalidFinal1604 = or i1 %cusan_isInvalid1603, %cusan_isInvalidPtr1578, !dbg !1223
  %cusan_isInvalidOrEpoch1605 = or i1 %cusan_isInvalidFinal1604, %cusan_isEpochInvalidOrPtr1589, !dbg !1223
  br i1 %cusan_isInvalidOrEpoch1605, label %cusan_warn1606, label %mem.cont1607, !dbg !1223, !prof !1092

mem.cont1607:                                     ; preds = %cusan_warn1606, %90
  %91 = load i32, ptr %cusan_rawPtr1580, align 4, !dbg !1223, !origUse0 !1194, !cusan_instrumented !317
  %92 = add nsw i32 %91, 1, !dbg !1223
  %cusan_ptrInt1608 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr120 to i64, !dbg !1223
  %cusan_isInvalidPtr1609 = icmp uge i64 %cusan_ptrInt1608, -9223372036854775808, !dbg !1223
  %cusan_rawPtrInt1610 = and i64 %cusan_ptrInt1608, -1152640029630136321, !dbg !1223
  %cusan_rawPtr1611 = inttoptr i64 %cusan_rawPtrInt1610 to ptr, !dbg !1223
  %cusan_isLocalShifted1612 = lshr i64 %cusan_ptrInt1608, 48, !dbg !1223
  %cusan_isLocal1613 = and i64 %cusan_isLocalShifted1612, 1, !dbg !1223
  %cusan_dynOff1614 = mul i64 %cusan_isLocal1613, 8, !dbg !1223
  %cusan_dynOff1615 = add i64 %cusan_dynOff1614, 41, !dbg !1223
  %cusan_ptrEpoch1616 = lshr i64 %cusan_ptrInt1608, 54, !dbg !1223
  %cusan_ptrEpochCast1617 = trunc i64 %cusan_ptrEpoch1616 to i8, !dbg !1223
  %cusan_isEpochInvalid1618 = icmp ugt i8 %cusan_ptrEpochCast1617, %cusan_epochRem, !dbg !1223
  %cusan_isLocali11619 = trunc i64 %cusan_isLocal1613 to i1, !dbg !1223
  %cusan_isEpochInvalidOrPtr1620 = and i1 %cusan_isEpochInvalid1618, %cusan_isLocali11619, !dbg !1223
  %cusan_tagPart1621 = lshr i64 %cusan_ptrInt1608, %cusan_dynOff1615, !dbg !1223
  %cusan_tag1622 = and i64 %cusan_tagPart1621, 63, !dbg !1223
  %cusan_alignMask1623 = shl i64 8, %cusan_tag1622, !dbg !1223
  %cusan_alignMask1624 = sub i64 %cusan_alignMask1623, 1, !dbg !1223
  %cusan_alignMask1625 = xor i64 %cusan_alignMask1624, -1, !dbg !1223
  %cusan_alignedPtrInt1626 = and i64 %cusan_rawPtrInt1610, %cusan_alignMask1625, !dbg !1223
  %cusan_alignedPtr1627 = inttoptr i64 %cusan_alignedPtrInt1626 to ptr, !dbg !1223
  %cusan_exactSize1628 = load i64, ptr %cusan_alignedPtr1627, align 8, !dbg !1223
  %cusan_bound1629 = add i64 %cusan_rawPtrInt1610, 4, !dbg !1223
  %cusan_sizeBound1630 = add i64 %cusan_alignedPtrInt1626, %cusan_exactSize1628, !dbg !1223
  %cusan_isInvalid1631 = icmp ugt i64 %cusan_bound1629, %cusan_sizeBound1630, !dbg !1223
  %cusan_accessOff1632 = sub i64 %cusan_rawPtrInt1610, %cusan_alignedPtrInt1626, !dbg !1223
  %cusan_isInvalidLeft1633 = icmp slt i64 %cusan_accessOff1632, 8, !dbg !1223
  %cusan_isInvalid1634 = or i1 %cusan_isInvalid1631, %cusan_isInvalidLeft1633, !dbg !1223
  %cusan_isInvalidFinal1635 = or i1 %cusan_isInvalid1634, %cusan_isInvalidPtr1609, !dbg !1223
  %cusan_isInvalidOrEpoch1636 = or i1 %cusan_isInvalidFinal1635, %cusan_isEpochInvalidOrPtr1620, !dbg !1223
  br i1 %cusan_isInvalidOrEpoch1636, label %cusan_warn1637, label %mem.cont1638, !dbg !1223, !prof !1092

mem.cont1638:                                     ; preds = %cusan_warn1637, %mem.cont1607
  store i32 %92, ptr %cusan_rawPtr1611, align 4, !dbg !1223, !origUse1 !1194, !cusan_instrumented !317
  br label %51, !dbg !1224, !llvm.loop !1225

93:                                               ; preds = %mem.cont956
  %cusan_ptrInt1639 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr12 to i64, !dbg !1228
  %cusan_isInvalidPtr1640 = icmp uge i64 %cusan_ptrInt1639, -9223372036854775808, !dbg !1228
  %cusan_rawPtrInt1641 = and i64 %cusan_ptrInt1639, -1152640029630136321, !dbg !1228
  %cusan_rawPtr1642 = inttoptr i64 %cusan_rawPtrInt1641 to ptr, !dbg !1228
  %cusan_isLocalShifted1643 = lshr i64 %cusan_ptrInt1639, 48, !dbg !1228
  %cusan_isLocal1644 = and i64 %cusan_isLocalShifted1643, 1, !dbg !1228
  %cusan_dynOff1645 = mul i64 %cusan_isLocal1644, 8, !dbg !1228
  %cusan_dynOff1646 = add i64 %cusan_dynOff1645, 41, !dbg !1228
  %cusan_ptrEpoch1647 = lshr i64 %cusan_ptrInt1639, 54, !dbg !1228
  %cusan_ptrEpochCast1648 = trunc i64 %cusan_ptrEpoch1647 to i8, !dbg !1228
  %cusan_isEpochInvalid1649 = icmp ugt i8 %cusan_ptrEpochCast1648, %cusan_epochRem, !dbg !1228
  %cusan_isLocali11650 = trunc i64 %cusan_isLocal1644 to i1, !dbg !1228
  %cusan_isEpochInvalidOrPtr1651 = and i1 %cusan_isEpochInvalid1649, %cusan_isLocali11650, !dbg !1228
  %cusan_tagPart1652 = lshr i64 %cusan_ptrInt1639, %cusan_dynOff1646, !dbg !1228
  %cusan_tag1653 = and i64 %cusan_tagPart1652, 63, !dbg !1228
  %cusan_alignMask1654 = shl i64 8, %cusan_tag1653, !dbg !1228
  %cusan_alignMask1655 = sub i64 %cusan_alignMask1654, 1, !dbg !1228
  %cusan_alignMask1656 = xor i64 %cusan_alignMask1655, -1, !dbg !1228
  %cusan_alignedPtrInt1657 = and i64 %cusan_rawPtrInt1641, %cusan_alignMask1656, !dbg !1228
  %cusan_alignedPtr1658 = inttoptr i64 %cusan_alignedPtrInt1657 to ptr, !dbg !1228
  %cusan_exactSize1659 = load i64, ptr %cusan_alignedPtr1658, align 8, !dbg !1228
  %cusan_bound1660 = add i64 %cusan_rawPtrInt1641, 8, !dbg !1228
  %cusan_sizeBound1661 = add i64 %cusan_alignedPtrInt1657, %cusan_exactSize1659, !dbg !1228
  %cusan_isInvalid1662 = icmp ugt i64 %cusan_bound1660, %cusan_sizeBound1661, !dbg !1228
  %cusan_accessOff1663 = sub i64 %cusan_rawPtrInt1641, %cusan_alignedPtrInt1657, !dbg !1228
  %cusan_isInvalidLeft1664 = icmp slt i64 %cusan_accessOff1663, 8, !dbg !1228
  %cusan_isInvalid1665 = or i1 %cusan_isInvalid1662, %cusan_isInvalidLeft1664, !dbg !1228
  %cusan_isInvalidFinal1666 = or i1 %cusan_isInvalid1665, %cusan_isInvalidPtr1640, !dbg !1228
  %cusan_isInvalidOrEpoch1667 = or i1 %cusan_isInvalidFinal1666, %cusan_isEpochInvalidOrPtr1651, !dbg !1228
  br i1 %cusan_isInvalidOrEpoch1667, label %cusan_warn1668, label %mem.cont1669, !dbg !1228, !prof !1092

mem.cont1669:                                     ; preds = %cusan_warn1668, %93
  %94 = load ptr, ptr %cusan_rawPtr1642, align 8, !dbg !1228, !origUse0 !1128, !cusan_instrumented !317
  %95 = getelementptr inbounds nuw float, ptr %94, i64 0, !dbg !1228
  %cusan_origPtrInt176 = ptrtoint ptr %94 to i64, !dbg !1228
  %cusan_gepPtrInt177 = ptrtoint ptr %95 to i64, !dbg !1228
  %cusan_isLocalShifted178 = lshr i64 %cusan_origPtrInt176, 48, !dbg !1228
  %cusan_isLocal179 = and i64 %cusan_isLocalShifted178, 1, !dbg !1228
  %cusan_dynOff180 = mul i64 %cusan_isLocal179, 8, !dbg !1228
  %cusan_dynOff181 = add i64 %cusan_dynOff180, 41, !dbg !1228
  %cusan_tagPart182 = lshr i64 %cusan_origPtrInt176, %cusan_dynOff181, !dbg !1228
  %cusan_tag183 = and i64 %cusan_tagPart182, 63, !dbg !1228
  %cusan_shiftBaseSize184 = add i64 %cusan_tag183, 3, !dbg !1228
  %cusan_leastBits185 = xor i64 %cusan_origPtrInt176, %cusan_gepPtrInt177, !dbg !1228
  %cusan_isInvalid186 = lshr i64 %cusan_leastBits185, %cusan_shiftBaseSize184, !dbg !1228
  %cusan_isInvalidCmp187 = icmp ugt i64 %cusan_isInvalid186, 0, !dbg !1228
  %cusan_isInvalidZExt188 = zext i1 %cusan_isInvalidCmp187 to i64, !dbg !1228
  %cusan_isInvalidShifted189 = shl i64 %cusan_isInvalidZExt188, 63, !dbg !1228
  %cusan_newGEPInt190 = or i64 %cusan_gepPtrInt177, %cusan_isInvalidShifted189, !dbg !1228
  %cusan_newGEP191 = inttoptr i64 %cusan_newGEPInt190 to ptr, !dbg !1228
  %cusan_ptrInt1670 = ptrtoint ptr %cusan_newGEP191 to i64, !dbg !1228
  %cusan_isInvalidPtr1671 = icmp uge i64 %cusan_ptrInt1670, -9223372036854775808, !dbg !1228
  %cusan_rawPtrInt1672 = and i64 %cusan_ptrInt1670, -1152640029630136321, !dbg !1228
  %cusan_rawPtr1673 = inttoptr i64 %cusan_rawPtrInt1672 to ptr, !dbg !1228
  %cusan_isLocalShifted1674 = lshr i64 %cusan_ptrInt1670, 48, !dbg !1228
  %cusan_isLocal1675 = and i64 %cusan_isLocalShifted1674, 1, !dbg !1228
  %cusan_dynOff1676 = mul i64 %cusan_isLocal1675, 8, !dbg !1228
  %cusan_dynOff1677 = add i64 %cusan_dynOff1676, 41, !dbg !1228
  %cusan_ptrEpoch1678 = lshr i64 %cusan_ptrInt1670, 54, !dbg !1228
  %cusan_ptrEpochCast1679 = trunc i64 %cusan_ptrEpoch1678 to i8, !dbg !1228
  %cusan_isEpochInvalid1680 = icmp ugt i8 %cusan_ptrEpochCast1679, %cusan_epochRem, !dbg !1228
  %cusan_isLocali11681 = trunc i64 %cusan_isLocal1675 to i1, !dbg !1228
  %cusan_isEpochInvalidOrPtr1682 = and i1 %cusan_isEpochInvalid1680, %cusan_isLocali11681, !dbg !1228
  %cusan_tagPart1683 = lshr i64 %cusan_ptrInt1670, %cusan_dynOff1677, !dbg !1228
  %cusan_tag1684 = and i64 %cusan_tagPart1683, 63, !dbg !1228
  %cusan_alignMask1685 = shl i64 8, %cusan_tag1684, !dbg !1228
  %cusan_alignMask1686 = sub i64 %cusan_alignMask1685, 1, !dbg !1228
  %cusan_alignMask1687 = xor i64 %cusan_alignMask1686, -1, !dbg !1228
  %cusan_alignedPtrInt1688 = and i64 %cusan_rawPtrInt1672, %cusan_alignMask1687, !dbg !1228
  %cusan_alignedPtr1689 = inttoptr i64 %cusan_alignedPtrInt1688 to ptr, !dbg !1228
  %cusan_exactSize1690 = load i64, ptr %cusan_alignedPtr1689, align 8, !dbg !1228
  %cusan_bound1691 = add i64 %cusan_rawPtrInt1672, 4, !dbg !1228
  %cusan_sizeBound1692 = add i64 %cusan_alignedPtrInt1688, %cusan_exactSize1690, !dbg !1228
  %cusan_isInvalid1693 = icmp ugt i64 %cusan_bound1691, %cusan_sizeBound1692, !dbg !1228
  %cusan_accessOff1694 = sub i64 %cusan_rawPtrInt1672, %cusan_alignedPtrInt1688, !dbg !1228
  %cusan_isInvalidLeft1695 = icmp slt i64 %cusan_accessOff1694, 8, !dbg !1228
  %cusan_isInvalid1696 = or i1 %cusan_isInvalid1693, %cusan_isInvalidLeft1695, !dbg !1228
  %cusan_isInvalidFinal1697 = or i1 %cusan_isInvalid1696, %cusan_isInvalidPtr1671, !dbg !1228
  %cusan_isInvalidOrEpoch1698 = or i1 %cusan_isInvalidFinal1697, %cusan_isEpochInvalidOrPtr1682, !dbg !1228
  br i1 %cusan_isInvalidOrEpoch1698, label %cusan_warn1699, label %mem.cont1700, !dbg !1228, !prof !1092

mem.cont1700:                                     ; preds = %cusan_warn1699, %mem.cont1669
  %96 = load float, ptr %cusan_rawPtr1673, align 4, !dbg !1228, !cusan_instrumented !317
  %cusan_ptrInt1701 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr36 to i64, !dbg !1229
  %cusan_isInvalidPtr1702 = icmp uge i64 %cusan_ptrInt1701, -9223372036854775808, !dbg !1229
  %cusan_rawPtrInt1703 = and i64 %cusan_ptrInt1701, -1152640029630136321, !dbg !1229
  %cusan_rawPtr1704 = inttoptr i64 %cusan_rawPtrInt1703 to ptr, !dbg !1229
  %cusan_isLocalShifted1705 = lshr i64 %cusan_ptrInt1701, 48, !dbg !1229
  %cusan_isLocal1706 = and i64 %cusan_isLocalShifted1705, 1, !dbg !1229
  %cusan_dynOff1707 = mul i64 %cusan_isLocal1706, 8, !dbg !1229
  %cusan_dynOff1708 = add i64 %cusan_dynOff1707, 41, !dbg !1229
  %cusan_ptrEpoch1709 = lshr i64 %cusan_ptrInt1701, 54, !dbg !1229
  %cusan_ptrEpochCast1710 = trunc i64 %cusan_ptrEpoch1709 to i8, !dbg !1229
  %cusan_isEpochInvalid1711 = icmp ugt i8 %cusan_ptrEpochCast1710, %cusan_epochRem, !dbg !1229
  %cusan_isLocali11712 = trunc i64 %cusan_isLocal1706 to i1, !dbg !1229
  %cusan_isEpochInvalidOrPtr1713 = and i1 %cusan_isEpochInvalid1711, %cusan_isLocali11712, !dbg !1229
  %cusan_tagPart1714 = lshr i64 %cusan_ptrInt1701, %cusan_dynOff1708, !dbg !1229
  %cusan_tag1715 = and i64 %cusan_tagPart1714, 63, !dbg !1229
  %cusan_alignMask1716 = shl i64 8, %cusan_tag1715, !dbg !1229
  %cusan_alignMask1717 = sub i64 %cusan_alignMask1716, 1, !dbg !1229
  %cusan_alignMask1718 = xor i64 %cusan_alignMask1717, -1, !dbg !1229
  %cusan_alignedPtrInt1719 = and i64 %cusan_rawPtrInt1703, %cusan_alignMask1718, !dbg !1229
  %cusan_alignedPtr1720 = inttoptr i64 %cusan_alignedPtrInt1719 to ptr, !dbg !1229
  %cusan_exactSize1721 = load i64, ptr %cusan_alignedPtr1720, align 8, !dbg !1229
  %cusan_bound1722 = add i64 %cusan_rawPtrInt1703, 8, !dbg !1229
  %cusan_sizeBound1723 = add i64 %cusan_alignedPtrInt1719, %cusan_exactSize1721, !dbg !1229
  %cusan_isInvalid1724 = icmp ugt i64 %cusan_bound1722, %cusan_sizeBound1723, !dbg !1229
  %cusan_accessOff1725 = sub i64 %cusan_rawPtrInt1703, %cusan_alignedPtrInt1719, !dbg !1229
  %cusan_isInvalidLeft1726 = icmp slt i64 %cusan_accessOff1725, 8, !dbg !1229
  %cusan_isInvalid1727 = or i1 %cusan_isInvalid1724, %cusan_isInvalidLeft1726, !dbg !1229
  %cusan_isInvalidFinal1728 = or i1 %cusan_isInvalid1727, %cusan_isInvalidPtr1702, !dbg !1229
  %cusan_isInvalidOrEpoch1729 = or i1 %cusan_isInvalidFinal1728, %cusan_isEpochInvalidOrPtr1713, !dbg !1229
  br i1 %cusan_isInvalidOrEpoch1729, label %cusan_warn1730, label %mem.cont1731, !dbg !1229, !prof !1092

mem.cont1731:                                     ; preds = %cusan_warn1730, %mem.cont1700
  %97 = load ptr, ptr %cusan_rawPtr1704, align 8, !dbg !1229, !origUse0 !1140, !cusan_instrumented !317
  %cusan_ptrInt1732 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1230
  %cusan_isInvalidPtr1733 = icmp uge i64 %cusan_ptrInt1732, -9223372036854775808, !dbg !1230
  %cusan_rawPtrInt1734 = and i64 %cusan_ptrInt1732, -1152640029630136321, !dbg !1230
  %cusan_rawPtr1735 = inttoptr i64 %cusan_rawPtrInt1734 to ptr, !dbg !1230
  %cusan_isLocalShifted1736 = lshr i64 %cusan_ptrInt1732, 48, !dbg !1230
  %cusan_isLocal1737 = and i64 %cusan_isLocalShifted1736, 1, !dbg !1230
  %cusan_dynOff1738 = mul i64 %cusan_isLocal1737, 8, !dbg !1230
  %cusan_dynOff1739 = add i64 %cusan_dynOff1738, 41, !dbg !1230
  %cusan_ptrEpoch1740 = lshr i64 %cusan_ptrInt1732, 54, !dbg !1230
  %cusan_ptrEpochCast1741 = trunc i64 %cusan_ptrEpoch1740 to i8, !dbg !1230
  %cusan_isEpochInvalid1742 = icmp ugt i8 %cusan_ptrEpochCast1741, %cusan_epochRem, !dbg !1230
  %cusan_isLocali11743 = trunc i64 %cusan_isLocal1737 to i1, !dbg !1230
  %cusan_isEpochInvalidOrPtr1744 = and i1 %cusan_isEpochInvalid1742, %cusan_isLocali11743, !dbg !1230
  %cusan_tagPart1745 = lshr i64 %cusan_ptrInt1732, %cusan_dynOff1739, !dbg !1230
  %cusan_tag1746 = and i64 %cusan_tagPart1745, 63, !dbg !1230
  %cusan_alignMask1747 = shl i64 8, %cusan_tag1746, !dbg !1230
  %cusan_alignMask1748 = sub i64 %cusan_alignMask1747, 1, !dbg !1230
  %cusan_alignMask1749 = xor i64 %cusan_alignMask1748, -1, !dbg !1230
  %cusan_alignedPtrInt1750 = and i64 %cusan_rawPtrInt1734, %cusan_alignMask1749, !dbg !1230
  %cusan_alignedPtr1751 = inttoptr i64 %cusan_alignedPtrInt1750 to ptr, !dbg !1230
  %cusan_exactSize1752 = load i64, ptr %cusan_alignedPtr1751, align 8, !dbg !1230
  %cusan_bound1753 = add i64 %cusan_rawPtrInt1734, 4, !dbg !1230
  %cusan_sizeBound1754 = add i64 %cusan_alignedPtrInt1750, %cusan_exactSize1752, !dbg !1230
  %cusan_isInvalid1755 = icmp ugt i64 %cusan_bound1753, %cusan_sizeBound1754, !dbg !1230
  %cusan_accessOff1756 = sub i64 %cusan_rawPtrInt1734, %cusan_alignedPtrInt1750, !dbg !1230
  %cusan_isInvalidLeft1757 = icmp slt i64 %cusan_accessOff1756, 8, !dbg !1230
  %cusan_isInvalid1758 = or i1 %cusan_isInvalid1755, %cusan_isInvalidLeft1757, !dbg !1230
  %cusan_isInvalidFinal1759 = or i1 %cusan_isInvalid1758, %cusan_isInvalidPtr1733, !dbg !1230
  %cusan_isInvalidOrEpoch1760 = or i1 %cusan_isInvalidFinal1759, %cusan_isEpochInvalidOrPtr1744, !dbg !1230
  br i1 %cusan_isInvalidOrEpoch1760, label %cusan_warn1761, label %mem.cont1762, !dbg !1230, !prof !1092

mem.cont1762:                                     ; preds = %cusan_warn1761, %mem.cont1731
  %98 = load i32, ptr %cusan_rawPtr1735, align 4, !dbg !1230, !origUse0 !1174, !cusan_instrumented !317
  %99 = sext i32 %98 to i64, !dbg !1229
  %100 = getelementptr inbounds float, ptr %97, i64 %99, !dbg !1229
  %cusan_origPtrInt192 = ptrtoint ptr %97 to i64, !dbg !1229
  %cusan_gepPtrInt193 = ptrtoint ptr %100 to i64, !dbg !1229
  %cusan_isLocalShifted194 = lshr i64 %cusan_origPtrInt192, 48, !dbg !1229
  %cusan_isLocal195 = and i64 %cusan_isLocalShifted194, 1, !dbg !1229
  %cusan_dynOff196 = mul i64 %cusan_isLocal195, 8, !dbg !1229
  %cusan_dynOff197 = add i64 %cusan_dynOff196, 41, !dbg !1229
  %cusan_tagPart198 = lshr i64 %cusan_origPtrInt192, %cusan_dynOff197, !dbg !1229
  %cusan_tag199 = and i64 %cusan_tagPart198, 63, !dbg !1229
  %cusan_shiftBaseSize200 = add i64 %cusan_tag199, 3, !dbg !1229
  %cusan_leastBits201 = xor i64 %cusan_origPtrInt192, %cusan_gepPtrInt193, !dbg !1229
  %cusan_isInvalid202 = lshr i64 %cusan_leastBits201, %cusan_shiftBaseSize200, !dbg !1229
  %cusan_isInvalidCmp203 = icmp ugt i64 %cusan_isInvalid202, 0, !dbg !1229
  %cusan_isInvalidZExt204 = zext i1 %cusan_isInvalidCmp203 to i64, !dbg !1229
  %cusan_isInvalidShifted205 = shl i64 %cusan_isInvalidZExt204, 63, !dbg !1229
  %cusan_newGEPInt206 = or i64 %cusan_gepPtrInt193, %cusan_isInvalidShifted205, !dbg !1229
  %cusan_newGEP207 = inttoptr i64 %cusan_newGEPInt206 to ptr, !dbg !1229
  %cusan_ptrInt1763 = ptrtoint ptr %cusan_newGEP207 to i64, !dbg !1229
  %cusan_isInvalidPtr1764 = icmp uge i64 %cusan_ptrInt1763, -9223372036854775808, !dbg !1229
  %cusan_rawPtrInt1765 = and i64 %cusan_ptrInt1763, -1152640029630136321, !dbg !1229
  %cusan_rawPtr1766 = inttoptr i64 %cusan_rawPtrInt1765 to ptr, !dbg !1229
  %cusan_isLocalShifted1767 = lshr i64 %cusan_ptrInt1763, 48, !dbg !1229
  %cusan_isLocal1768 = and i64 %cusan_isLocalShifted1767, 1, !dbg !1229
  %cusan_dynOff1769 = mul i64 %cusan_isLocal1768, 8, !dbg !1229
  %cusan_dynOff1770 = add i64 %cusan_dynOff1769, 41, !dbg !1229
  %cusan_ptrEpoch1771 = lshr i64 %cusan_ptrInt1763, 54, !dbg !1229
  %cusan_ptrEpochCast1772 = trunc i64 %cusan_ptrEpoch1771 to i8, !dbg !1229
  %cusan_isEpochInvalid1773 = icmp ugt i8 %cusan_ptrEpochCast1772, %cusan_epochRem, !dbg !1229
  %cusan_isLocali11774 = trunc i64 %cusan_isLocal1768 to i1, !dbg !1229
  %cusan_isEpochInvalidOrPtr1775 = and i1 %cusan_isEpochInvalid1773, %cusan_isLocali11774, !dbg !1229
  %cusan_tagPart1776 = lshr i64 %cusan_ptrInt1763, %cusan_dynOff1770, !dbg !1229
  %cusan_tag1777 = and i64 %cusan_tagPart1776, 63, !dbg !1229
  %cusan_alignMask1778 = shl i64 8, %cusan_tag1777, !dbg !1229
  %cusan_alignMask1779 = sub i64 %cusan_alignMask1778, 1, !dbg !1229
  %cusan_alignMask1780 = xor i64 %cusan_alignMask1779, -1, !dbg !1229
  %cusan_alignedPtrInt1781 = and i64 %cusan_rawPtrInt1765, %cusan_alignMask1780, !dbg !1229
  %cusan_alignedPtr1782 = inttoptr i64 %cusan_alignedPtrInt1781 to ptr, !dbg !1229
  %cusan_exactSize1783 = load i64, ptr %cusan_alignedPtr1782, align 8, !dbg !1229
  %cusan_bound1784 = add i64 %cusan_rawPtrInt1765, 4, !dbg !1229
  %cusan_sizeBound1785 = add i64 %cusan_alignedPtrInt1781, %cusan_exactSize1783, !dbg !1229
  %cusan_isInvalid1786 = icmp ugt i64 %cusan_bound1784, %cusan_sizeBound1785, !dbg !1229
  %cusan_accessOff1787 = sub i64 %cusan_rawPtrInt1765, %cusan_alignedPtrInt1781, !dbg !1229
  %cusan_isInvalidLeft1788 = icmp slt i64 %cusan_accessOff1787, 8, !dbg !1229
  %cusan_isInvalid1789 = or i1 %cusan_isInvalid1786, %cusan_isInvalidLeft1788, !dbg !1229
  %cusan_isInvalidFinal1790 = or i1 %cusan_isInvalid1789, %cusan_isInvalidPtr1764, !dbg !1229
  %cusan_isInvalidOrEpoch1791 = or i1 %cusan_isInvalidFinal1790, %cusan_isEpochInvalidOrPtr1775, !dbg !1229
  br i1 %cusan_isInvalidOrEpoch1791, label %cusan_warn1792, label %mem.cont1793, !dbg !1229, !prof !1092

mem.cont1793:                                     ; preds = %cusan_warn1792, %mem.cont1762
  %101 = load float, ptr %cusan_rawPtr1766, align 4, !dbg !1229, !cusan_instrumented !317
  %102 = fmul contract float %96, %101, !dbg !1231
  %cusan_ptrInt1794 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr102 to i64, !dbg !1232
  %cusan_isInvalidPtr1795 = icmp uge i64 %cusan_ptrInt1794, -9223372036854775808, !dbg !1232
  %cusan_rawPtrInt1796 = and i64 %cusan_ptrInt1794, -1152640029630136321, !dbg !1232
  %cusan_rawPtr1797 = inttoptr i64 %cusan_rawPtrInt1796 to ptr, !dbg !1232
  %cusan_isLocalShifted1798 = lshr i64 %cusan_ptrInt1794, 48, !dbg !1232
  %cusan_isLocal1799 = and i64 %cusan_isLocalShifted1798, 1, !dbg !1232
  %cusan_dynOff1800 = mul i64 %cusan_isLocal1799, 8, !dbg !1232
  %cusan_dynOff1801 = add i64 %cusan_dynOff1800, 41, !dbg !1232
  %cusan_ptrEpoch1802 = lshr i64 %cusan_ptrInt1794, 54, !dbg !1232
  %cusan_ptrEpochCast1803 = trunc i64 %cusan_ptrEpoch1802 to i8, !dbg !1232
  %cusan_isEpochInvalid1804 = icmp ugt i8 %cusan_ptrEpochCast1803, %cusan_epochRem, !dbg !1232
  %cusan_isLocali11805 = trunc i64 %cusan_isLocal1799 to i1, !dbg !1232
  %cusan_isEpochInvalidOrPtr1806 = and i1 %cusan_isEpochInvalid1804, %cusan_isLocali11805, !dbg !1232
  %cusan_tagPart1807 = lshr i64 %cusan_ptrInt1794, %cusan_dynOff1801, !dbg !1232
  %cusan_tag1808 = and i64 %cusan_tagPart1807, 63, !dbg !1232
  %cusan_alignMask1809 = shl i64 8, %cusan_tag1808, !dbg !1232
  %cusan_alignMask1810 = sub i64 %cusan_alignMask1809, 1, !dbg !1232
  %cusan_alignMask1811 = xor i64 %cusan_alignMask1810, -1, !dbg !1232
  %cusan_alignedPtrInt1812 = and i64 %cusan_rawPtrInt1796, %cusan_alignMask1811, !dbg !1232
  %cusan_alignedPtr1813 = inttoptr i64 %cusan_alignedPtrInt1812 to ptr, !dbg !1232
  %cusan_exactSize1814 = load i64, ptr %cusan_alignedPtr1813, align 8, !dbg !1232
  %cusan_bound1815 = add i64 %cusan_rawPtrInt1796, 4, !dbg !1232
  %cusan_sizeBound1816 = add i64 %cusan_alignedPtrInt1812, %cusan_exactSize1814, !dbg !1232
  %cusan_isInvalid1817 = icmp ugt i64 %cusan_bound1815, %cusan_sizeBound1816, !dbg !1232
  %cusan_accessOff1818 = sub i64 %cusan_rawPtrInt1796, %cusan_alignedPtrInt1812, !dbg !1232
  %cusan_isInvalidLeft1819 = icmp slt i64 %cusan_accessOff1818, 8, !dbg !1232
  %cusan_isInvalid1820 = or i1 %cusan_isInvalid1817, %cusan_isInvalidLeft1819, !dbg !1232
  %cusan_isInvalidFinal1821 = or i1 %cusan_isInvalid1820, %cusan_isInvalidPtr1795, !dbg !1232
  %cusan_isInvalidOrEpoch1822 = or i1 %cusan_isInvalidFinal1821, %cusan_isEpochInvalidOrPtr1806, !dbg !1232
  br i1 %cusan_isInvalidOrEpoch1822, label %cusan_warn1823, label %mem.cont1824, !dbg !1232, !prof !1092

mem.cont1824:                                     ; preds = %cusan_warn1823, %mem.cont1793
  %103 = load float, ptr %cusan_rawPtr1797, align 4, !dbg !1232, !origUse0 !1184, !cusan_instrumented !317
  %104 = fadd contract float %102, %103, !dbg !1233
  %cusan_ptrInt1825 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr54 to i64, !dbg !1234
  %cusan_isInvalidPtr1826 = icmp uge i64 %cusan_ptrInt1825, -9223372036854775808, !dbg !1234
  %cusan_rawPtrInt1827 = and i64 %cusan_ptrInt1825, -1152640029630136321, !dbg !1234
  %cusan_rawPtr1828 = inttoptr i64 %cusan_rawPtrInt1827 to ptr, !dbg !1234
  %cusan_isLocalShifted1829 = lshr i64 %cusan_ptrInt1825, 48, !dbg !1234
  %cusan_isLocal1830 = and i64 %cusan_isLocalShifted1829, 1, !dbg !1234
  %cusan_dynOff1831 = mul i64 %cusan_isLocal1830, 8, !dbg !1234
  %cusan_dynOff1832 = add i64 %cusan_dynOff1831, 41, !dbg !1234
  %cusan_ptrEpoch1833 = lshr i64 %cusan_ptrInt1825, 54, !dbg !1234
  %cusan_ptrEpochCast1834 = trunc i64 %cusan_ptrEpoch1833 to i8, !dbg !1234
  %cusan_isEpochInvalid1835 = icmp ugt i8 %cusan_ptrEpochCast1834, %cusan_epochRem, !dbg !1234
  %cusan_isLocali11836 = trunc i64 %cusan_isLocal1830 to i1, !dbg !1234
  %cusan_isEpochInvalidOrPtr1837 = and i1 %cusan_isEpochInvalid1835, %cusan_isLocali11836, !dbg !1234
  %cusan_tagPart1838 = lshr i64 %cusan_ptrInt1825, %cusan_dynOff1832, !dbg !1234
  %cusan_tag1839 = and i64 %cusan_tagPart1838, 63, !dbg !1234
  %cusan_alignMask1840 = shl i64 8, %cusan_tag1839, !dbg !1234
  %cusan_alignMask1841 = sub i64 %cusan_alignMask1840, 1, !dbg !1234
  %cusan_alignMask1842 = xor i64 %cusan_alignMask1841, -1, !dbg !1234
  %cusan_alignedPtrInt1843 = and i64 %cusan_rawPtrInt1827, %cusan_alignMask1842, !dbg !1234
  %cusan_alignedPtr1844 = inttoptr i64 %cusan_alignedPtrInt1843 to ptr, !dbg !1234
  %cusan_exactSize1845 = load i64, ptr %cusan_alignedPtr1844, align 8, !dbg !1234
  %cusan_bound1846 = add i64 %cusan_rawPtrInt1827, 8, !dbg !1234
  %cusan_sizeBound1847 = add i64 %cusan_alignedPtrInt1843, %cusan_exactSize1845, !dbg !1234
  %cusan_isInvalid1848 = icmp ugt i64 %cusan_bound1846, %cusan_sizeBound1847, !dbg !1234
  %cusan_accessOff1849 = sub i64 %cusan_rawPtrInt1827, %cusan_alignedPtrInt1843, !dbg !1234
  %cusan_isInvalidLeft1850 = icmp slt i64 %cusan_accessOff1849, 8, !dbg !1234
  %cusan_isInvalid1851 = or i1 %cusan_isInvalid1848, %cusan_isInvalidLeft1850, !dbg !1234
  %cusan_isInvalidFinal1852 = or i1 %cusan_isInvalid1851, %cusan_isInvalidPtr1826, !dbg !1234
  %cusan_isInvalidOrEpoch1853 = or i1 %cusan_isInvalidFinal1852, %cusan_isEpochInvalidOrPtr1837, !dbg !1234
  br i1 %cusan_isInvalidOrEpoch1853, label %cusan_warn1854, label %mem.cont1855, !dbg !1234, !prof !1092

mem.cont1855:                                     ; preds = %cusan_warn1854, %mem.cont1824
  %105 = load ptr, ptr %cusan_rawPtr1828, align 8, !dbg !1234, !origUse0 !1149, !cusan_instrumented !317
  %cusan_ptrInt1856 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1235
  %cusan_isInvalidPtr1857 = icmp uge i64 %cusan_ptrInt1856, -9223372036854775808, !dbg !1235
  %cusan_rawPtrInt1858 = and i64 %cusan_ptrInt1856, -1152640029630136321, !dbg !1235
  %cusan_rawPtr1859 = inttoptr i64 %cusan_rawPtrInt1858 to ptr, !dbg !1235
  %cusan_isLocalShifted1860 = lshr i64 %cusan_ptrInt1856, 48, !dbg !1235
  %cusan_isLocal1861 = and i64 %cusan_isLocalShifted1860, 1, !dbg !1235
  %cusan_dynOff1862 = mul i64 %cusan_isLocal1861, 8, !dbg !1235
  %cusan_dynOff1863 = add i64 %cusan_dynOff1862, 41, !dbg !1235
  %cusan_ptrEpoch1864 = lshr i64 %cusan_ptrInt1856, 54, !dbg !1235
  %cusan_ptrEpochCast1865 = trunc i64 %cusan_ptrEpoch1864 to i8, !dbg !1235
  %cusan_isEpochInvalid1866 = icmp ugt i8 %cusan_ptrEpochCast1865, %cusan_epochRem, !dbg !1235
  %cusan_isLocali11867 = trunc i64 %cusan_isLocal1861 to i1, !dbg !1235
  %cusan_isEpochInvalidOrPtr1868 = and i1 %cusan_isEpochInvalid1866, %cusan_isLocali11867, !dbg !1235
  %cusan_tagPart1869 = lshr i64 %cusan_ptrInt1856, %cusan_dynOff1863, !dbg !1235
  %cusan_tag1870 = and i64 %cusan_tagPart1869, 63, !dbg !1235
  %cusan_alignMask1871 = shl i64 8, %cusan_tag1870, !dbg !1235
  %cusan_alignMask1872 = sub i64 %cusan_alignMask1871, 1, !dbg !1235
  %cusan_alignMask1873 = xor i64 %cusan_alignMask1872, -1, !dbg !1235
  %cusan_alignedPtrInt1874 = and i64 %cusan_rawPtrInt1858, %cusan_alignMask1873, !dbg !1235
  %cusan_alignedPtr1875 = inttoptr i64 %cusan_alignedPtrInt1874 to ptr, !dbg !1235
  %cusan_exactSize1876 = load i64, ptr %cusan_alignedPtr1875, align 8, !dbg !1235
  %cusan_bound1877 = add i64 %cusan_rawPtrInt1858, 4, !dbg !1235
  %cusan_sizeBound1878 = add i64 %cusan_alignedPtrInt1874, %cusan_exactSize1876, !dbg !1235
  %cusan_isInvalid1879 = icmp ugt i64 %cusan_bound1877, %cusan_sizeBound1878, !dbg !1235
  %cusan_accessOff1880 = sub i64 %cusan_rawPtrInt1858, %cusan_alignedPtrInt1874, !dbg !1235
  %cusan_isInvalidLeft1881 = icmp slt i64 %cusan_accessOff1880, 8, !dbg !1235
  %cusan_isInvalid1882 = or i1 %cusan_isInvalid1879, %cusan_isInvalidLeft1881, !dbg !1235
  %cusan_isInvalidFinal1883 = or i1 %cusan_isInvalid1882, %cusan_isInvalidPtr1857, !dbg !1235
  %cusan_isInvalidOrEpoch1884 = or i1 %cusan_isInvalidFinal1883, %cusan_isEpochInvalidOrPtr1868, !dbg !1235
  br i1 %cusan_isInvalidOrEpoch1884, label %cusan_warn1885, label %mem.cont1886, !dbg !1235, !prof !1092

mem.cont1886:                                     ; preds = %cusan_warn1885, %mem.cont1855
  %106 = load i32, ptr %cusan_rawPtr1859, align 4, !dbg !1235, !origUse0 !1174, !cusan_instrumented !317
  %107 = sext i32 %106 to i64, !dbg !1234
  %108 = getelementptr inbounds float, ptr %105, i64 %107, !dbg !1234
  %cusan_origPtrInt208 = ptrtoint ptr %105 to i64, !dbg !1234
  %cusan_gepPtrInt209 = ptrtoint ptr %108 to i64, !dbg !1234
  %cusan_isLocalShifted210 = lshr i64 %cusan_origPtrInt208, 48, !dbg !1234
  %cusan_isLocal211 = and i64 %cusan_isLocalShifted210, 1, !dbg !1234
  %cusan_dynOff212 = mul i64 %cusan_isLocal211, 8, !dbg !1234
  %cusan_dynOff213 = add i64 %cusan_dynOff212, 41, !dbg !1234
  %cusan_tagPart214 = lshr i64 %cusan_origPtrInt208, %cusan_dynOff213, !dbg !1234
  %cusan_tag215 = and i64 %cusan_tagPart214, 63, !dbg !1234
  %cusan_shiftBaseSize216 = add i64 %cusan_tag215, 3, !dbg !1234
  %cusan_leastBits217 = xor i64 %cusan_origPtrInt208, %cusan_gepPtrInt209, !dbg !1234
  %cusan_isInvalid218 = lshr i64 %cusan_leastBits217, %cusan_shiftBaseSize216, !dbg !1234
  %cusan_isInvalidCmp219 = icmp ugt i64 %cusan_isInvalid218, 0, !dbg !1234
  %cusan_isInvalidZExt220 = zext i1 %cusan_isInvalidCmp219 to i64, !dbg !1234
  %cusan_isInvalidShifted221 = shl i64 %cusan_isInvalidZExt220, 63, !dbg !1234
  %cusan_newGEPInt222 = or i64 %cusan_gepPtrInt209, %cusan_isInvalidShifted221, !dbg !1234
  %cusan_newGEP223 = inttoptr i64 %cusan_newGEPInt222 to ptr, !dbg !1234
  %cusan_ptrInt1887 = ptrtoint ptr %cusan_newGEP223 to i64, !dbg !1234
  %cusan_isInvalidPtr1888 = icmp uge i64 %cusan_ptrInt1887, -9223372036854775808, !dbg !1234
  %cusan_rawPtrInt1889 = and i64 %cusan_ptrInt1887, -1152640029630136321, !dbg !1234
  %cusan_rawPtr1890 = inttoptr i64 %cusan_rawPtrInt1889 to ptr, !dbg !1234
  %cusan_isLocalShifted1891 = lshr i64 %cusan_ptrInt1887, 48, !dbg !1234
  %cusan_isLocal1892 = and i64 %cusan_isLocalShifted1891, 1, !dbg !1234
  %cusan_dynOff1893 = mul i64 %cusan_isLocal1892, 8, !dbg !1234
  %cusan_dynOff1894 = add i64 %cusan_dynOff1893, 41, !dbg !1234
  %cusan_ptrEpoch1895 = lshr i64 %cusan_ptrInt1887, 54, !dbg !1234
  %cusan_ptrEpochCast1896 = trunc i64 %cusan_ptrEpoch1895 to i8, !dbg !1234
  %cusan_isEpochInvalid1897 = icmp ugt i8 %cusan_ptrEpochCast1896, %cusan_epochRem, !dbg !1234
  %cusan_isLocali11898 = trunc i64 %cusan_isLocal1892 to i1, !dbg !1234
  %cusan_isEpochInvalidOrPtr1899 = and i1 %cusan_isEpochInvalid1897, %cusan_isLocali11898, !dbg !1234
  %cusan_tagPart1900 = lshr i64 %cusan_ptrInt1887, %cusan_dynOff1894, !dbg !1234
  %cusan_tag1901 = and i64 %cusan_tagPart1900, 63, !dbg !1234
  %cusan_alignMask1902 = shl i64 8, %cusan_tag1901, !dbg !1234
  %cusan_alignMask1903 = sub i64 %cusan_alignMask1902, 1, !dbg !1234
  %cusan_alignMask1904 = xor i64 %cusan_alignMask1903, -1, !dbg !1234
  %cusan_alignedPtrInt1905 = and i64 %cusan_rawPtrInt1889, %cusan_alignMask1904, !dbg !1234
  %cusan_alignedPtr1906 = inttoptr i64 %cusan_alignedPtrInt1905 to ptr, !dbg !1234
  %cusan_exactSize1907 = load i64, ptr %cusan_alignedPtr1906, align 8, !dbg !1234
  %cusan_bound1908 = add i64 %cusan_rawPtrInt1889, 4, !dbg !1234
  %cusan_sizeBound1909 = add i64 %cusan_alignedPtrInt1905, %cusan_exactSize1907, !dbg !1234
  %cusan_isInvalid1910 = icmp ugt i64 %cusan_bound1908, %cusan_sizeBound1909, !dbg !1234
  %cusan_accessOff1911 = sub i64 %cusan_rawPtrInt1889, %cusan_alignedPtrInt1905, !dbg !1234
  %cusan_isInvalidLeft1912 = icmp slt i64 %cusan_accessOff1911, 8, !dbg !1234
  %cusan_isInvalid1913 = or i1 %cusan_isInvalid1910, %cusan_isInvalidLeft1912, !dbg !1234
  %cusan_isInvalidFinal1914 = or i1 %cusan_isInvalid1913, %cusan_isInvalidPtr1888, !dbg !1234
  %cusan_isInvalidOrEpoch1915 = or i1 %cusan_isInvalidFinal1914, %cusan_isEpochInvalidOrPtr1899, !dbg !1234
  br i1 %cusan_isInvalidOrEpoch1915, label %cusan_warn1916, label %mem.cont1917, !dbg !1234, !prof !1092

mem.cont1917:                                     ; preds = %cusan_warn1916, %mem.cont1886
  %109 = load float, ptr %cusan_rawPtr1890, align 4, !dbg !1234, !cusan_instrumented !317
  %110 = fadd contract float %104, %109, !dbg !1236
  %111 = call contract noundef float @_Z12hard_sigmoidf(float noundef %110) #9, !dbg !1237
  %cusan_ptrInt1918 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr84 to i64, !dbg !1238
  %cusan_isInvalidPtr1919 = icmp uge i64 %cusan_ptrInt1918, -9223372036854775808, !dbg !1238
  %cusan_rawPtrInt1920 = and i64 %cusan_ptrInt1918, -1152640029630136321, !dbg !1238
  %cusan_rawPtr1921 = inttoptr i64 %cusan_rawPtrInt1920 to ptr, !dbg !1238
  %cusan_isLocalShifted1922 = lshr i64 %cusan_ptrInt1918, 48, !dbg !1238
  %cusan_isLocal1923 = and i64 %cusan_isLocalShifted1922, 1, !dbg !1238
  %cusan_dynOff1924 = mul i64 %cusan_isLocal1923, 8, !dbg !1238
  %cusan_dynOff1925 = add i64 %cusan_dynOff1924, 41, !dbg !1238
  %cusan_ptrEpoch1926 = lshr i64 %cusan_ptrInt1918, 54, !dbg !1238
  %cusan_ptrEpochCast1927 = trunc i64 %cusan_ptrEpoch1926 to i8, !dbg !1238
  %cusan_isEpochInvalid1928 = icmp ugt i8 %cusan_ptrEpochCast1927, %cusan_epochRem, !dbg !1238
  %cusan_isLocali11929 = trunc i64 %cusan_isLocal1923 to i1, !dbg !1238
  %cusan_isEpochInvalidOrPtr1930 = and i1 %cusan_isEpochInvalid1928, %cusan_isLocali11929, !dbg !1238
  %cusan_tagPart1931 = lshr i64 %cusan_ptrInt1918, %cusan_dynOff1925, !dbg !1238
  %cusan_tag1932 = and i64 %cusan_tagPart1931, 63, !dbg !1238
  %cusan_alignMask1933 = shl i64 8, %cusan_tag1932, !dbg !1238
  %cusan_alignMask1934 = sub i64 %cusan_alignMask1933, 1, !dbg !1238
  %cusan_alignMask1935 = xor i64 %cusan_alignMask1934, -1, !dbg !1238
  %cusan_alignedPtrInt1936 = and i64 %cusan_rawPtrInt1920, %cusan_alignMask1935, !dbg !1238
  %cusan_alignedPtr1937 = inttoptr i64 %cusan_alignedPtrInt1936 to ptr, !dbg !1238
  %cusan_exactSize1938 = load i64, ptr %cusan_alignedPtr1937, align 8, !dbg !1238
  %cusan_bound1939 = add i64 %cusan_rawPtrInt1920, 4, !dbg !1238
  %cusan_sizeBound1940 = add i64 %cusan_alignedPtrInt1936, %cusan_exactSize1938, !dbg !1238
  %cusan_isInvalid1941 = icmp ugt i64 %cusan_bound1939, %cusan_sizeBound1940, !dbg !1238
  %cusan_accessOff1942 = sub i64 %cusan_rawPtrInt1920, %cusan_alignedPtrInt1936, !dbg !1238
  %cusan_isInvalidLeft1943 = icmp slt i64 %cusan_accessOff1942, 8, !dbg !1238
  %cusan_isInvalid1944 = or i1 %cusan_isInvalid1941, %cusan_isInvalidLeft1943, !dbg !1238
  %cusan_isInvalidFinal1945 = or i1 %cusan_isInvalid1944, %cusan_isInvalidPtr1919, !dbg !1238
  %cusan_isInvalidOrEpoch1946 = or i1 %cusan_isInvalidFinal1945, %cusan_isEpochInvalidOrPtr1930, !dbg !1238
  br i1 %cusan_isInvalidOrEpoch1946, label %cusan_warn1947, label %mem.cont1948, !dbg !1238, !prof !1092

mem.cont1948:                                     ; preds = %cusan_warn1947, %mem.cont1917
  store float %111, ptr %cusan_rawPtr1921, align 4, !dbg !1238, !origUse1 !1239, !cusan_instrumented !317
  %cusan_ptrInt1949 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr12 to i64, !dbg !1240
  %cusan_isInvalidPtr1950 = icmp uge i64 %cusan_ptrInt1949, -9223372036854775808, !dbg !1240
  %cusan_rawPtrInt1951 = and i64 %cusan_ptrInt1949, -1152640029630136321, !dbg !1240
  %cusan_rawPtr1952 = inttoptr i64 %cusan_rawPtrInt1951 to ptr, !dbg !1240
  %cusan_isLocalShifted1953 = lshr i64 %cusan_ptrInt1949, 48, !dbg !1240
  %cusan_isLocal1954 = and i64 %cusan_isLocalShifted1953, 1, !dbg !1240
  %cusan_dynOff1955 = mul i64 %cusan_isLocal1954, 8, !dbg !1240
  %cusan_dynOff1956 = add i64 %cusan_dynOff1955, 41, !dbg !1240
  %cusan_ptrEpoch1957 = lshr i64 %cusan_ptrInt1949, 54, !dbg !1240
  %cusan_ptrEpochCast1958 = trunc i64 %cusan_ptrEpoch1957 to i8, !dbg !1240
  %cusan_isEpochInvalid1959 = icmp ugt i8 %cusan_ptrEpochCast1958, %cusan_epochRem, !dbg !1240
  %cusan_isLocali11960 = trunc i64 %cusan_isLocal1954 to i1, !dbg !1240
  %cusan_isEpochInvalidOrPtr1961 = and i1 %cusan_isEpochInvalid1959, %cusan_isLocali11960, !dbg !1240
  %cusan_tagPart1962 = lshr i64 %cusan_ptrInt1949, %cusan_dynOff1956, !dbg !1240
  %cusan_tag1963 = and i64 %cusan_tagPart1962, 63, !dbg !1240
  %cusan_alignMask1964 = shl i64 8, %cusan_tag1963, !dbg !1240
  %cusan_alignMask1965 = sub i64 %cusan_alignMask1964, 1, !dbg !1240
  %cusan_alignMask1966 = xor i64 %cusan_alignMask1965, -1, !dbg !1240
  %cusan_alignedPtrInt1967 = and i64 %cusan_rawPtrInt1951, %cusan_alignMask1966, !dbg !1240
  %cusan_alignedPtr1968 = inttoptr i64 %cusan_alignedPtrInt1967 to ptr, !dbg !1240
  %cusan_exactSize1969 = load i64, ptr %cusan_alignedPtr1968, align 8, !dbg !1240
  %cusan_bound1970 = add i64 %cusan_rawPtrInt1951, 8, !dbg !1240
  %cusan_sizeBound1971 = add i64 %cusan_alignedPtrInt1967, %cusan_exactSize1969, !dbg !1240
  %cusan_isInvalid1972 = icmp ugt i64 %cusan_bound1970, %cusan_sizeBound1971, !dbg !1240
  %cusan_accessOff1973 = sub i64 %cusan_rawPtrInt1951, %cusan_alignedPtrInt1967, !dbg !1240
  %cusan_isInvalidLeft1974 = icmp slt i64 %cusan_accessOff1973, 8, !dbg !1240
  %cusan_isInvalid1975 = or i1 %cusan_isInvalid1972, %cusan_isInvalidLeft1974, !dbg !1240
  %cusan_isInvalidFinal1976 = or i1 %cusan_isInvalid1975, %cusan_isInvalidPtr1950, !dbg !1240
  %cusan_isInvalidOrEpoch1977 = or i1 %cusan_isInvalidFinal1976, %cusan_isEpochInvalidOrPtr1961, !dbg !1240
  br i1 %cusan_isInvalidOrEpoch1977, label %cusan_warn1978, label %mem.cont1979, !dbg !1240, !prof !1092

mem.cont1979:                                     ; preds = %cusan_warn1978, %mem.cont1948
  %112 = load ptr, ptr %cusan_rawPtr1952, align 8, !dbg !1240, !origUse0 !1128, !cusan_instrumented !317
  %113 = getelementptr inbounds nuw float, ptr %112, i64 0, !dbg !1240
  %cusan_origPtrInt224 = ptrtoint ptr %112 to i64, !dbg !1240
  %cusan_gepPtrInt225 = ptrtoint ptr %113 to i64, !dbg !1240
  %cusan_isLocalShifted226 = lshr i64 %cusan_origPtrInt224, 48, !dbg !1240
  %cusan_isLocal227 = and i64 %cusan_isLocalShifted226, 1, !dbg !1240
  %cusan_dynOff228 = mul i64 %cusan_isLocal227, 8, !dbg !1240
  %cusan_dynOff229 = add i64 %cusan_dynOff228, 41, !dbg !1240
  %cusan_tagPart230 = lshr i64 %cusan_origPtrInt224, %cusan_dynOff229, !dbg !1240
  %cusan_tag231 = and i64 %cusan_tagPart230, 63, !dbg !1240
  %cusan_shiftBaseSize232 = add i64 %cusan_tag231, 3, !dbg !1240
  %cusan_leastBits233 = xor i64 %cusan_origPtrInt224, %cusan_gepPtrInt225, !dbg !1240
  %cusan_isInvalid234 = lshr i64 %cusan_leastBits233, %cusan_shiftBaseSize232, !dbg !1240
  %cusan_isInvalidCmp235 = icmp ugt i64 %cusan_isInvalid234, 0, !dbg !1240
  %cusan_isInvalidZExt236 = zext i1 %cusan_isInvalidCmp235 to i64, !dbg !1240
  %cusan_isInvalidShifted237 = shl i64 %cusan_isInvalidZExt236, 63, !dbg !1240
  %cusan_newGEPInt238 = or i64 %cusan_gepPtrInt225, %cusan_isInvalidShifted237, !dbg !1240
  %cusan_newGEP239 = inttoptr i64 %cusan_newGEPInt238 to ptr, !dbg !1240
  %cusan_ptrInt1980 = ptrtoint ptr %cusan_newGEP239 to i64, !dbg !1240
  %cusan_isInvalidPtr1981 = icmp uge i64 %cusan_ptrInt1980, -9223372036854775808, !dbg !1240
  %cusan_rawPtrInt1982 = and i64 %cusan_ptrInt1980, -1152640029630136321, !dbg !1240
  %cusan_rawPtr1983 = inttoptr i64 %cusan_rawPtrInt1982 to ptr, !dbg !1240
  %cusan_isLocalShifted1984 = lshr i64 %cusan_ptrInt1980, 48, !dbg !1240
  %cusan_isLocal1985 = and i64 %cusan_isLocalShifted1984, 1, !dbg !1240
  %cusan_dynOff1986 = mul i64 %cusan_isLocal1985, 8, !dbg !1240
  %cusan_dynOff1987 = add i64 %cusan_dynOff1986, 41, !dbg !1240
  %cusan_ptrEpoch1988 = lshr i64 %cusan_ptrInt1980, 54, !dbg !1240
  %cusan_ptrEpochCast1989 = trunc i64 %cusan_ptrEpoch1988 to i8, !dbg !1240
  %cusan_isEpochInvalid1990 = icmp ugt i8 %cusan_ptrEpochCast1989, %cusan_epochRem, !dbg !1240
  %cusan_isLocali11991 = trunc i64 %cusan_isLocal1985 to i1, !dbg !1240
  %cusan_isEpochInvalidOrPtr1992 = and i1 %cusan_isEpochInvalid1990, %cusan_isLocali11991, !dbg !1240
  %cusan_tagPart1993 = lshr i64 %cusan_ptrInt1980, %cusan_dynOff1987, !dbg !1240
  %cusan_tag1994 = and i64 %cusan_tagPart1993, 63, !dbg !1240
  %cusan_alignMask1995 = shl i64 8, %cusan_tag1994, !dbg !1240
  %cusan_alignMask1996 = sub i64 %cusan_alignMask1995, 1, !dbg !1240
  %cusan_alignMask1997 = xor i64 %cusan_alignMask1996, -1, !dbg !1240
  %cusan_alignedPtrInt1998 = and i64 %cusan_rawPtrInt1982, %cusan_alignMask1997, !dbg !1240
  %cusan_alignedPtr1999 = inttoptr i64 %cusan_alignedPtrInt1998 to ptr, !dbg !1240
  %cusan_exactSize2000 = load i64, ptr %cusan_alignedPtr1999, align 8, !dbg !1240
  %cusan_bound2001 = add i64 %cusan_rawPtrInt1982, 4, !dbg !1240
  %cusan_sizeBound2002 = add i64 %cusan_alignedPtrInt1998, %cusan_exactSize2000, !dbg !1240
  %cusan_isInvalid2003 = icmp ugt i64 %cusan_bound2001, %cusan_sizeBound2002, !dbg !1240
  %cusan_accessOff2004 = sub i64 %cusan_rawPtrInt1982, %cusan_alignedPtrInt1998, !dbg !1240
  %cusan_isInvalidLeft2005 = icmp slt i64 %cusan_accessOff2004, 8, !dbg !1240
  %cusan_isInvalid2006 = or i1 %cusan_isInvalid2003, %cusan_isInvalidLeft2005, !dbg !1240
  %cusan_isInvalidFinal2007 = or i1 %cusan_isInvalid2006, %cusan_isInvalidPtr1981, !dbg !1240
  %cusan_isInvalidOrEpoch2008 = or i1 %cusan_isInvalidFinal2007, %cusan_isEpochInvalidOrPtr1992, !dbg !1240
  br i1 %cusan_isInvalidOrEpoch2008, label %cusan_warn2009, label %mem.cont2010, !dbg !1240, !prof !1092

mem.cont2010:                                     ; preds = %cusan_warn2009, %mem.cont1979
  %114 = load float, ptr %cusan_rawPtr1983, align 4, !dbg !1240, !cusan_instrumented !317
  %cusan_ptrInt2011 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr30 to i64, !dbg !1241
  %cusan_isInvalidPtr2012 = icmp uge i64 %cusan_ptrInt2011, -9223372036854775808, !dbg !1241
  %cusan_rawPtrInt2013 = and i64 %cusan_ptrInt2011, -1152640029630136321, !dbg !1241
  %cusan_rawPtr2014 = inttoptr i64 %cusan_rawPtrInt2013 to ptr, !dbg !1241
  %cusan_isLocalShifted2015 = lshr i64 %cusan_ptrInt2011, 48, !dbg !1241
  %cusan_isLocal2016 = and i64 %cusan_isLocalShifted2015, 1, !dbg !1241
  %cusan_dynOff2017 = mul i64 %cusan_isLocal2016, 8, !dbg !1241
  %cusan_dynOff2018 = add i64 %cusan_dynOff2017, 41, !dbg !1241
  %cusan_ptrEpoch2019 = lshr i64 %cusan_ptrInt2011, 54, !dbg !1241
  %cusan_ptrEpochCast2020 = trunc i64 %cusan_ptrEpoch2019 to i8, !dbg !1241
  %cusan_isEpochInvalid2021 = icmp ugt i8 %cusan_ptrEpochCast2020, %cusan_epochRem, !dbg !1241
  %cusan_isLocali12022 = trunc i64 %cusan_isLocal2016 to i1, !dbg !1241
  %cusan_isEpochInvalidOrPtr2023 = and i1 %cusan_isEpochInvalid2021, %cusan_isLocali12022, !dbg !1241
  %cusan_tagPart2024 = lshr i64 %cusan_ptrInt2011, %cusan_dynOff2018, !dbg !1241
  %cusan_tag2025 = and i64 %cusan_tagPart2024, 63, !dbg !1241
  %cusan_alignMask2026 = shl i64 8, %cusan_tag2025, !dbg !1241
  %cusan_alignMask2027 = sub i64 %cusan_alignMask2026, 1, !dbg !1241
  %cusan_alignMask2028 = xor i64 %cusan_alignMask2027, -1, !dbg !1241
  %cusan_alignedPtrInt2029 = and i64 %cusan_rawPtrInt2013, %cusan_alignMask2028, !dbg !1241
  %cusan_alignedPtr2030 = inttoptr i64 %cusan_alignedPtrInt2029 to ptr, !dbg !1241
  %cusan_exactSize2031 = load i64, ptr %cusan_alignedPtr2030, align 8, !dbg !1241
  %cusan_bound2032 = add i64 %cusan_rawPtrInt2013, 8, !dbg !1241
  %cusan_sizeBound2033 = add i64 %cusan_alignedPtrInt2029, %cusan_exactSize2031, !dbg !1241
  %cusan_isInvalid2034 = icmp ugt i64 %cusan_bound2032, %cusan_sizeBound2033, !dbg !1241
  %cusan_accessOff2035 = sub i64 %cusan_rawPtrInt2013, %cusan_alignedPtrInt2029, !dbg !1241
  %cusan_isInvalidLeft2036 = icmp slt i64 %cusan_accessOff2035, 8, !dbg !1241
  %cusan_isInvalid2037 = or i1 %cusan_isInvalid2034, %cusan_isInvalidLeft2036, !dbg !1241
  %cusan_isInvalidFinal2038 = or i1 %cusan_isInvalid2037, %cusan_isInvalidPtr2012, !dbg !1241
  %cusan_isInvalidOrEpoch2039 = or i1 %cusan_isInvalidFinal2038, %cusan_isEpochInvalidOrPtr2023, !dbg !1241
  br i1 %cusan_isInvalidOrEpoch2039, label %cusan_warn2040, label %mem.cont2041, !dbg !1241, !prof !1092

mem.cont2041:                                     ; preds = %cusan_warn2040, %mem.cont2010
  %115 = load ptr, ptr %cusan_rawPtr2014, align 8, !dbg !1241, !origUse0 !1137, !cusan_instrumented !317
  %cusan_ptrInt2042 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1242
  %cusan_isInvalidPtr2043 = icmp uge i64 %cusan_ptrInt2042, -9223372036854775808, !dbg !1242
  %cusan_rawPtrInt2044 = and i64 %cusan_ptrInt2042, -1152640029630136321, !dbg !1242
  %cusan_rawPtr2045 = inttoptr i64 %cusan_rawPtrInt2044 to ptr, !dbg !1242
  %cusan_isLocalShifted2046 = lshr i64 %cusan_ptrInt2042, 48, !dbg !1242
  %cusan_isLocal2047 = and i64 %cusan_isLocalShifted2046, 1, !dbg !1242
  %cusan_dynOff2048 = mul i64 %cusan_isLocal2047, 8, !dbg !1242
  %cusan_dynOff2049 = add i64 %cusan_dynOff2048, 41, !dbg !1242
  %cusan_ptrEpoch2050 = lshr i64 %cusan_ptrInt2042, 54, !dbg !1242
  %cusan_ptrEpochCast2051 = trunc i64 %cusan_ptrEpoch2050 to i8, !dbg !1242
  %cusan_isEpochInvalid2052 = icmp ugt i8 %cusan_ptrEpochCast2051, %cusan_epochRem, !dbg !1242
  %cusan_isLocali12053 = trunc i64 %cusan_isLocal2047 to i1, !dbg !1242
  %cusan_isEpochInvalidOrPtr2054 = and i1 %cusan_isEpochInvalid2052, %cusan_isLocali12053, !dbg !1242
  %cusan_tagPart2055 = lshr i64 %cusan_ptrInt2042, %cusan_dynOff2049, !dbg !1242
  %cusan_tag2056 = and i64 %cusan_tagPart2055, 63, !dbg !1242
  %cusan_alignMask2057 = shl i64 8, %cusan_tag2056, !dbg !1242
  %cusan_alignMask2058 = sub i64 %cusan_alignMask2057, 1, !dbg !1242
  %cusan_alignMask2059 = xor i64 %cusan_alignMask2058, -1, !dbg !1242
  %cusan_alignedPtrInt2060 = and i64 %cusan_rawPtrInt2044, %cusan_alignMask2059, !dbg !1242
  %cusan_alignedPtr2061 = inttoptr i64 %cusan_alignedPtrInt2060 to ptr, !dbg !1242
  %cusan_exactSize2062 = load i64, ptr %cusan_alignedPtr2061, align 8, !dbg !1242
  %cusan_bound2063 = add i64 %cusan_rawPtrInt2044, 4, !dbg !1242
  %cusan_sizeBound2064 = add i64 %cusan_alignedPtrInt2060, %cusan_exactSize2062, !dbg !1242
  %cusan_isInvalid2065 = icmp ugt i64 %cusan_bound2063, %cusan_sizeBound2064, !dbg !1242
  %cusan_accessOff2066 = sub i64 %cusan_rawPtrInt2044, %cusan_alignedPtrInt2060, !dbg !1242
  %cusan_isInvalidLeft2067 = icmp slt i64 %cusan_accessOff2066, 8, !dbg !1242
  %cusan_isInvalid2068 = or i1 %cusan_isInvalid2065, %cusan_isInvalidLeft2067, !dbg !1242
  %cusan_isInvalidFinal2069 = or i1 %cusan_isInvalid2068, %cusan_isInvalidPtr2043, !dbg !1242
  %cusan_isInvalidOrEpoch2070 = or i1 %cusan_isInvalidFinal2069, %cusan_isEpochInvalidOrPtr2054, !dbg !1242
  br i1 %cusan_isInvalidOrEpoch2070, label %cusan_warn2071, label %mem.cont2072, !dbg !1242, !prof !1092

mem.cont2072:                                     ; preds = %cusan_warn2071, %mem.cont2041
  %116 = load i32, ptr %cusan_rawPtr2045, align 4, !dbg !1242, !origUse0 !1174, !cusan_instrumented !317
  %117 = sext i32 %116 to i64, !dbg !1241
  %118 = getelementptr inbounds float, ptr %115, i64 %117, !dbg !1241
  %cusan_origPtrInt240 = ptrtoint ptr %115 to i64, !dbg !1241
  %cusan_gepPtrInt241 = ptrtoint ptr %118 to i64, !dbg !1241
  %cusan_isLocalShifted242 = lshr i64 %cusan_origPtrInt240, 48, !dbg !1241
  %cusan_isLocal243 = and i64 %cusan_isLocalShifted242, 1, !dbg !1241
  %cusan_dynOff244 = mul i64 %cusan_isLocal243, 8, !dbg !1241
  %cusan_dynOff245 = add i64 %cusan_dynOff244, 41, !dbg !1241
  %cusan_tagPart246 = lshr i64 %cusan_origPtrInt240, %cusan_dynOff245, !dbg !1241
  %cusan_tag247 = and i64 %cusan_tagPart246, 63, !dbg !1241
  %cusan_shiftBaseSize248 = add i64 %cusan_tag247, 3, !dbg !1241
  %cusan_leastBits249 = xor i64 %cusan_origPtrInt240, %cusan_gepPtrInt241, !dbg !1241
  %cusan_isInvalid250 = lshr i64 %cusan_leastBits249, %cusan_shiftBaseSize248, !dbg !1241
  %cusan_isInvalidCmp251 = icmp ugt i64 %cusan_isInvalid250, 0, !dbg !1241
  %cusan_isInvalidZExt252 = zext i1 %cusan_isInvalidCmp251 to i64, !dbg !1241
  %cusan_isInvalidShifted253 = shl i64 %cusan_isInvalidZExt252, 63, !dbg !1241
  %cusan_newGEPInt254 = or i64 %cusan_gepPtrInt241, %cusan_isInvalidShifted253, !dbg !1241
  %cusan_newGEP255 = inttoptr i64 %cusan_newGEPInt254 to ptr, !dbg !1241
  %cusan_ptrInt2073 = ptrtoint ptr %cusan_newGEP255 to i64, !dbg !1241
  %cusan_isInvalidPtr2074 = icmp uge i64 %cusan_ptrInt2073, -9223372036854775808, !dbg !1241
  %cusan_rawPtrInt2075 = and i64 %cusan_ptrInt2073, -1152640029630136321, !dbg !1241
  %cusan_rawPtr2076 = inttoptr i64 %cusan_rawPtrInt2075 to ptr, !dbg !1241
  %cusan_isLocalShifted2077 = lshr i64 %cusan_ptrInt2073, 48, !dbg !1241
  %cusan_isLocal2078 = and i64 %cusan_isLocalShifted2077, 1, !dbg !1241
  %cusan_dynOff2079 = mul i64 %cusan_isLocal2078, 8, !dbg !1241
  %cusan_dynOff2080 = add i64 %cusan_dynOff2079, 41, !dbg !1241
  %cusan_ptrEpoch2081 = lshr i64 %cusan_ptrInt2073, 54, !dbg !1241
  %cusan_ptrEpochCast2082 = trunc i64 %cusan_ptrEpoch2081 to i8, !dbg !1241
  %cusan_isEpochInvalid2083 = icmp ugt i8 %cusan_ptrEpochCast2082, %cusan_epochRem, !dbg !1241
  %cusan_isLocali12084 = trunc i64 %cusan_isLocal2078 to i1, !dbg !1241
  %cusan_isEpochInvalidOrPtr2085 = and i1 %cusan_isEpochInvalid2083, %cusan_isLocali12084, !dbg !1241
  %cusan_tagPart2086 = lshr i64 %cusan_ptrInt2073, %cusan_dynOff2080, !dbg !1241
  %cusan_tag2087 = and i64 %cusan_tagPart2086, 63, !dbg !1241
  %cusan_alignMask2088 = shl i64 8, %cusan_tag2087, !dbg !1241
  %cusan_alignMask2089 = sub i64 %cusan_alignMask2088, 1, !dbg !1241
  %cusan_alignMask2090 = xor i64 %cusan_alignMask2089, -1, !dbg !1241
  %cusan_alignedPtrInt2091 = and i64 %cusan_rawPtrInt2075, %cusan_alignMask2090, !dbg !1241
  %cusan_alignedPtr2092 = inttoptr i64 %cusan_alignedPtrInt2091 to ptr, !dbg !1241
  %cusan_exactSize2093 = load i64, ptr %cusan_alignedPtr2092, align 8, !dbg !1241
  %cusan_bound2094 = add i64 %cusan_rawPtrInt2075, 4, !dbg !1241
  %cusan_sizeBound2095 = add i64 %cusan_alignedPtrInt2091, %cusan_exactSize2093, !dbg !1241
  %cusan_isInvalid2096 = icmp ugt i64 %cusan_bound2094, %cusan_sizeBound2095, !dbg !1241
  %cusan_accessOff2097 = sub i64 %cusan_rawPtrInt2075, %cusan_alignedPtrInt2091, !dbg !1241
  %cusan_isInvalidLeft2098 = icmp slt i64 %cusan_accessOff2097, 8, !dbg !1241
  %cusan_isInvalid2099 = or i1 %cusan_isInvalid2096, %cusan_isInvalidLeft2098, !dbg !1241
  %cusan_isInvalidFinal2100 = or i1 %cusan_isInvalid2099, %cusan_isInvalidPtr2074, !dbg !1241
  %cusan_isInvalidOrEpoch2101 = or i1 %cusan_isInvalidFinal2100, %cusan_isEpochInvalidOrPtr2085, !dbg !1241
  br i1 %cusan_isInvalidOrEpoch2101, label %cusan_warn2102, label %mem.cont2103, !dbg !1241, !prof !1092

mem.cont2103:                                     ; preds = %cusan_warn2102, %mem.cont2072
  %119 = load float, ptr %cusan_rawPtr2076, align 4, !dbg !1241, !cusan_instrumented !317
  %120 = fmul contract float %114, %119, !dbg !1243
  %cusan_ptrInt2104 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr108 to i64, !dbg !1244
  %cusan_isInvalidPtr2105 = icmp uge i64 %cusan_ptrInt2104, -9223372036854775808, !dbg !1244
  %cusan_rawPtrInt2106 = and i64 %cusan_ptrInt2104, -1152640029630136321, !dbg !1244
  %cusan_rawPtr2107 = inttoptr i64 %cusan_rawPtrInt2106 to ptr, !dbg !1244
  %cusan_isLocalShifted2108 = lshr i64 %cusan_ptrInt2104, 48, !dbg !1244
  %cusan_isLocal2109 = and i64 %cusan_isLocalShifted2108, 1, !dbg !1244
  %cusan_dynOff2110 = mul i64 %cusan_isLocal2109, 8, !dbg !1244
  %cusan_dynOff2111 = add i64 %cusan_dynOff2110, 41, !dbg !1244
  %cusan_ptrEpoch2112 = lshr i64 %cusan_ptrInt2104, 54, !dbg !1244
  %cusan_ptrEpochCast2113 = trunc i64 %cusan_ptrEpoch2112 to i8, !dbg !1244
  %cusan_isEpochInvalid2114 = icmp ugt i8 %cusan_ptrEpochCast2113, %cusan_epochRem, !dbg !1244
  %cusan_isLocali12115 = trunc i64 %cusan_isLocal2109 to i1, !dbg !1244
  %cusan_isEpochInvalidOrPtr2116 = and i1 %cusan_isEpochInvalid2114, %cusan_isLocali12115, !dbg !1244
  %cusan_tagPart2117 = lshr i64 %cusan_ptrInt2104, %cusan_dynOff2111, !dbg !1244
  %cusan_tag2118 = and i64 %cusan_tagPart2117, 63, !dbg !1244
  %cusan_alignMask2119 = shl i64 8, %cusan_tag2118, !dbg !1244
  %cusan_alignMask2120 = sub i64 %cusan_alignMask2119, 1, !dbg !1244
  %cusan_alignMask2121 = xor i64 %cusan_alignMask2120, -1, !dbg !1244
  %cusan_alignedPtrInt2122 = and i64 %cusan_rawPtrInt2106, %cusan_alignMask2121, !dbg !1244
  %cusan_alignedPtr2123 = inttoptr i64 %cusan_alignedPtrInt2122 to ptr, !dbg !1244
  %cusan_exactSize2124 = load i64, ptr %cusan_alignedPtr2123, align 8, !dbg !1244
  %cusan_bound2125 = add i64 %cusan_rawPtrInt2106, 4, !dbg !1244
  %cusan_sizeBound2126 = add i64 %cusan_alignedPtrInt2122, %cusan_exactSize2124, !dbg !1244
  %cusan_isInvalid2127 = icmp ugt i64 %cusan_bound2125, %cusan_sizeBound2126, !dbg !1244
  %cusan_accessOff2128 = sub i64 %cusan_rawPtrInt2106, %cusan_alignedPtrInt2122, !dbg !1244
  %cusan_isInvalidLeft2129 = icmp slt i64 %cusan_accessOff2128, 8, !dbg !1244
  %cusan_isInvalid2130 = or i1 %cusan_isInvalid2127, %cusan_isInvalidLeft2129, !dbg !1244
  %cusan_isInvalidFinal2131 = or i1 %cusan_isInvalid2130, %cusan_isInvalidPtr2105, !dbg !1244
  %cusan_isInvalidOrEpoch2132 = or i1 %cusan_isInvalidFinal2131, %cusan_isEpochInvalidOrPtr2116, !dbg !1244
  br i1 %cusan_isInvalidOrEpoch2132, label %cusan_warn2133, label %mem.cont2134, !dbg !1244, !prof !1092

mem.cont2134:                                     ; preds = %cusan_warn2133, %mem.cont2103
  %121 = load float, ptr %cusan_rawPtr2107, align 4, !dbg !1244, !origUse0 !1187, !cusan_instrumented !317
  %122 = fadd contract float %120, %121, !dbg !1245
  %cusan_ptrInt2135 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr48 to i64, !dbg !1246
  %cusan_isInvalidPtr2136 = icmp uge i64 %cusan_ptrInt2135, -9223372036854775808, !dbg !1246
  %cusan_rawPtrInt2137 = and i64 %cusan_ptrInt2135, -1152640029630136321, !dbg !1246
  %cusan_rawPtr2138 = inttoptr i64 %cusan_rawPtrInt2137 to ptr, !dbg !1246
  %cusan_isLocalShifted2139 = lshr i64 %cusan_ptrInt2135, 48, !dbg !1246
  %cusan_isLocal2140 = and i64 %cusan_isLocalShifted2139, 1, !dbg !1246
  %cusan_dynOff2141 = mul i64 %cusan_isLocal2140, 8, !dbg !1246
  %cusan_dynOff2142 = add i64 %cusan_dynOff2141, 41, !dbg !1246
  %cusan_ptrEpoch2143 = lshr i64 %cusan_ptrInt2135, 54, !dbg !1246
  %cusan_ptrEpochCast2144 = trunc i64 %cusan_ptrEpoch2143 to i8, !dbg !1246
  %cusan_isEpochInvalid2145 = icmp ugt i8 %cusan_ptrEpochCast2144, %cusan_epochRem, !dbg !1246
  %cusan_isLocali12146 = trunc i64 %cusan_isLocal2140 to i1, !dbg !1246
  %cusan_isEpochInvalidOrPtr2147 = and i1 %cusan_isEpochInvalid2145, %cusan_isLocali12146, !dbg !1246
  %cusan_tagPart2148 = lshr i64 %cusan_ptrInt2135, %cusan_dynOff2142, !dbg !1246
  %cusan_tag2149 = and i64 %cusan_tagPart2148, 63, !dbg !1246
  %cusan_alignMask2150 = shl i64 8, %cusan_tag2149, !dbg !1246
  %cusan_alignMask2151 = sub i64 %cusan_alignMask2150, 1, !dbg !1246
  %cusan_alignMask2152 = xor i64 %cusan_alignMask2151, -1, !dbg !1246
  %cusan_alignedPtrInt2153 = and i64 %cusan_rawPtrInt2137, %cusan_alignMask2152, !dbg !1246
  %cusan_alignedPtr2154 = inttoptr i64 %cusan_alignedPtrInt2153 to ptr, !dbg !1246
  %cusan_exactSize2155 = load i64, ptr %cusan_alignedPtr2154, align 8, !dbg !1246
  %cusan_bound2156 = add i64 %cusan_rawPtrInt2137, 8, !dbg !1246
  %cusan_sizeBound2157 = add i64 %cusan_alignedPtrInt2153, %cusan_exactSize2155, !dbg !1246
  %cusan_isInvalid2158 = icmp ugt i64 %cusan_bound2156, %cusan_sizeBound2157, !dbg !1246
  %cusan_accessOff2159 = sub i64 %cusan_rawPtrInt2137, %cusan_alignedPtrInt2153, !dbg !1246
  %cusan_isInvalidLeft2160 = icmp slt i64 %cusan_accessOff2159, 8, !dbg !1246
  %cusan_isInvalid2161 = or i1 %cusan_isInvalid2158, %cusan_isInvalidLeft2160, !dbg !1246
  %cusan_isInvalidFinal2162 = or i1 %cusan_isInvalid2161, %cusan_isInvalidPtr2136, !dbg !1246
  %cusan_isInvalidOrEpoch2163 = or i1 %cusan_isInvalidFinal2162, %cusan_isEpochInvalidOrPtr2147, !dbg !1246
  br i1 %cusan_isInvalidOrEpoch2163, label %cusan_warn2164, label %mem.cont2165, !dbg !1246, !prof !1092

mem.cont2165:                                     ; preds = %cusan_warn2164, %mem.cont2134
  %123 = load ptr, ptr %cusan_rawPtr2138, align 8, !dbg !1246, !origUse0 !1146, !cusan_instrumented !317
  %cusan_ptrInt2166 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1247
  %cusan_isInvalidPtr2167 = icmp uge i64 %cusan_ptrInt2166, -9223372036854775808, !dbg !1247
  %cusan_rawPtrInt2168 = and i64 %cusan_ptrInt2166, -1152640029630136321, !dbg !1247
  %cusan_rawPtr2169 = inttoptr i64 %cusan_rawPtrInt2168 to ptr, !dbg !1247
  %cusan_isLocalShifted2170 = lshr i64 %cusan_ptrInt2166, 48, !dbg !1247
  %cusan_isLocal2171 = and i64 %cusan_isLocalShifted2170, 1, !dbg !1247
  %cusan_dynOff2172 = mul i64 %cusan_isLocal2171, 8, !dbg !1247
  %cusan_dynOff2173 = add i64 %cusan_dynOff2172, 41, !dbg !1247
  %cusan_ptrEpoch2174 = lshr i64 %cusan_ptrInt2166, 54, !dbg !1247
  %cusan_ptrEpochCast2175 = trunc i64 %cusan_ptrEpoch2174 to i8, !dbg !1247
  %cusan_isEpochInvalid2176 = icmp ugt i8 %cusan_ptrEpochCast2175, %cusan_epochRem, !dbg !1247
  %cusan_isLocali12177 = trunc i64 %cusan_isLocal2171 to i1, !dbg !1247
  %cusan_isEpochInvalidOrPtr2178 = and i1 %cusan_isEpochInvalid2176, %cusan_isLocali12177, !dbg !1247
  %cusan_tagPart2179 = lshr i64 %cusan_ptrInt2166, %cusan_dynOff2173, !dbg !1247
  %cusan_tag2180 = and i64 %cusan_tagPart2179, 63, !dbg !1247
  %cusan_alignMask2181 = shl i64 8, %cusan_tag2180, !dbg !1247
  %cusan_alignMask2182 = sub i64 %cusan_alignMask2181, 1, !dbg !1247
  %cusan_alignMask2183 = xor i64 %cusan_alignMask2182, -1, !dbg !1247
  %cusan_alignedPtrInt2184 = and i64 %cusan_rawPtrInt2168, %cusan_alignMask2183, !dbg !1247
  %cusan_alignedPtr2185 = inttoptr i64 %cusan_alignedPtrInt2184 to ptr, !dbg !1247
  %cusan_exactSize2186 = load i64, ptr %cusan_alignedPtr2185, align 8, !dbg !1247
  %cusan_bound2187 = add i64 %cusan_rawPtrInt2168, 4, !dbg !1247
  %cusan_sizeBound2188 = add i64 %cusan_alignedPtrInt2184, %cusan_exactSize2186, !dbg !1247
  %cusan_isInvalid2189 = icmp ugt i64 %cusan_bound2187, %cusan_sizeBound2188, !dbg !1247
  %cusan_accessOff2190 = sub i64 %cusan_rawPtrInt2168, %cusan_alignedPtrInt2184, !dbg !1247
  %cusan_isInvalidLeft2191 = icmp slt i64 %cusan_accessOff2190, 8, !dbg !1247
  %cusan_isInvalid2192 = or i1 %cusan_isInvalid2189, %cusan_isInvalidLeft2191, !dbg !1247
  %cusan_isInvalidFinal2193 = or i1 %cusan_isInvalid2192, %cusan_isInvalidPtr2167, !dbg !1247
  %cusan_isInvalidOrEpoch2194 = or i1 %cusan_isInvalidFinal2193, %cusan_isEpochInvalidOrPtr2178, !dbg !1247
  br i1 %cusan_isInvalidOrEpoch2194, label %cusan_warn2195, label %mem.cont2196, !dbg !1247, !prof !1092

mem.cont2196:                                     ; preds = %cusan_warn2195, %mem.cont2165
  %124 = load i32, ptr %cusan_rawPtr2169, align 4, !dbg !1247, !origUse0 !1174, !cusan_instrumented !317
  %125 = sext i32 %124 to i64, !dbg !1246
  %126 = getelementptr inbounds float, ptr %123, i64 %125, !dbg !1246
  %cusan_origPtrInt256 = ptrtoint ptr %123 to i64, !dbg !1246
  %cusan_gepPtrInt257 = ptrtoint ptr %126 to i64, !dbg !1246
  %cusan_isLocalShifted258 = lshr i64 %cusan_origPtrInt256, 48, !dbg !1246
  %cusan_isLocal259 = and i64 %cusan_isLocalShifted258, 1, !dbg !1246
  %cusan_dynOff260 = mul i64 %cusan_isLocal259, 8, !dbg !1246
  %cusan_dynOff261 = add i64 %cusan_dynOff260, 41, !dbg !1246
  %cusan_tagPart262 = lshr i64 %cusan_origPtrInt256, %cusan_dynOff261, !dbg !1246
  %cusan_tag263 = and i64 %cusan_tagPart262, 63, !dbg !1246
  %cusan_shiftBaseSize264 = add i64 %cusan_tag263, 3, !dbg !1246
  %cusan_leastBits265 = xor i64 %cusan_origPtrInt256, %cusan_gepPtrInt257, !dbg !1246
  %cusan_isInvalid266 = lshr i64 %cusan_leastBits265, %cusan_shiftBaseSize264, !dbg !1246
  %cusan_isInvalidCmp267 = icmp ugt i64 %cusan_isInvalid266, 0, !dbg !1246
  %cusan_isInvalidZExt268 = zext i1 %cusan_isInvalidCmp267 to i64, !dbg !1246
  %cusan_isInvalidShifted269 = shl i64 %cusan_isInvalidZExt268, 63, !dbg !1246
  %cusan_newGEPInt270 = or i64 %cusan_gepPtrInt257, %cusan_isInvalidShifted269, !dbg !1246
  %cusan_newGEP271 = inttoptr i64 %cusan_newGEPInt270 to ptr, !dbg !1246
  %cusan_ptrInt2197 = ptrtoint ptr %cusan_newGEP271 to i64, !dbg !1246
  %cusan_isInvalidPtr2198 = icmp uge i64 %cusan_ptrInt2197, -9223372036854775808, !dbg !1246
  %cusan_rawPtrInt2199 = and i64 %cusan_ptrInt2197, -1152640029630136321, !dbg !1246
  %cusan_rawPtr2200 = inttoptr i64 %cusan_rawPtrInt2199 to ptr, !dbg !1246
  %cusan_isLocalShifted2201 = lshr i64 %cusan_ptrInt2197, 48, !dbg !1246
  %cusan_isLocal2202 = and i64 %cusan_isLocalShifted2201, 1, !dbg !1246
  %cusan_dynOff2203 = mul i64 %cusan_isLocal2202, 8, !dbg !1246
  %cusan_dynOff2204 = add i64 %cusan_dynOff2203, 41, !dbg !1246
  %cusan_ptrEpoch2205 = lshr i64 %cusan_ptrInt2197, 54, !dbg !1246
  %cusan_ptrEpochCast2206 = trunc i64 %cusan_ptrEpoch2205 to i8, !dbg !1246
  %cusan_isEpochInvalid2207 = icmp ugt i8 %cusan_ptrEpochCast2206, %cusan_epochRem, !dbg !1246
  %cusan_isLocali12208 = trunc i64 %cusan_isLocal2202 to i1, !dbg !1246
  %cusan_isEpochInvalidOrPtr2209 = and i1 %cusan_isEpochInvalid2207, %cusan_isLocali12208, !dbg !1246
  %cusan_tagPart2210 = lshr i64 %cusan_ptrInt2197, %cusan_dynOff2204, !dbg !1246
  %cusan_tag2211 = and i64 %cusan_tagPart2210, 63, !dbg !1246
  %cusan_alignMask2212 = shl i64 8, %cusan_tag2211, !dbg !1246
  %cusan_alignMask2213 = sub i64 %cusan_alignMask2212, 1, !dbg !1246
  %cusan_alignMask2214 = xor i64 %cusan_alignMask2213, -1, !dbg !1246
  %cusan_alignedPtrInt2215 = and i64 %cusan_rawPtrInt2199, %cusan_alignMask2214, !dbg !1246
  %cusan_alignedPtr2216 = inttoptr i64 %cusan_alignedPtrInt2215 to ptr, !dbg !1246
  %cusan_exactSize2217 = load i64, ptr %cusan_alignedPtr2216, align 8, !dbg !1246
  %cusan_bound2218 = add i64 %cusan_rawPtrInt2199, 4, !dbg !1246
  %cusan_sizeBound2219 = add i64 %cusan_alignedPtrInt2215, %cusan_exactSize2217, !dbg !1246
  %cusan_isInvalid2220 = icmp ugt i64 %cusan_bound2218, %cusan_sizeBound2219, !dbg !1246
  %cusan_accessOff2221 = sub i64 %cusan_rawPtrInt2199, %cusan_alignedPtrInt2215, !dbg !1246
  %cusan_isInvalidLeft2222 = icmp slt i64 %cusan_accessOff2221, 8, !dbg !1246
  %cusan_isInvalid2223 = or i1 %cusan_isInvalid2220, %cusan_isInvalidLeft2222, !dbg !1246
  %cusan_isInvalidFinal2224 = or i1 %cusan_isInvalid2223, %cusan_isInvalidPtr2198, !dbg !1246
  %cusan_isInvalidOrEpoch2225 = or i1 %cusan_isInvalidFinal2224, %cusan_isEpochInvalidOrPtr2209, !dbg !1246
  br i1 %cusan_isInvalidOrEpoch2225, label %cusan_warn2226, label %mem.cont2227, !dbg !1246, !prof !1092

mem.cont2227:                                     ; preds = %cusan_warn2226, %mem.cont2196
  %127 = load float, ptr %cusan_rawPtr2200, align 4, !dbg !1246, !cusan_instrumented !317
  %128 = fadd contract float %122, %127, !dbg !1248
  %129 = call contract noundef float @_Z12hard_sigmoidf(float noundef %128) #9, !dbg !1249
  %cusan_ptrInt2228 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1250
  %cusan_isInvalidPtr2229 = icmp uge i64 %cusan_ptrInt2228, -9223372036854775808, !dbg !1250
  %cusan_rawPtrInt2230 = and i64 %cusan_ptrInt2228, -1152640029630136321, !dbg !1250
  %cusan_rawPtr2231 = inttoptr i64 %cusan_rawPtrInt2230 to ptr, !dbg !1250
  %cusan_isLocalShifted2232 = lshr i64 %cusan_ptrInt2228, 48, !dbg !1250
  %cusan_isLocal2233 = and i64 %cusan_isLocalShifted2232, 1, !dbg !1250
  %cusan_dynOff2234 = mul i64 %cusan_isLocal2233, 8, !dbg !1250
  %cusan_dynOff2235 = add i64 %cusan_dynOff2234, 41, !dbg !1250
  %cusan_ptrEpoch2236 = lshr i64 %cusan_ptrInt2228, 54, !dbg !1250
  %cusan_ptrEpochCast2237 = trunc i64 %cusan_ptrEpoch2236 to i8, !dbg !1250
  %cusan_isEpochInvalid2238 = icmp ugt i8 %cusan_ptrEpochCast2237, %cusan_epochRem, !dbg !1250
  %cusan_isLocali12239 = trunc i64 %cusan_isLocal2233 to i1, !dbg !1250
  %cusan_isEpochInvalidOrPtr2240 = and i1 %cusan_isEpochInvalid2238, %cusan_isLocali12239, !dbg !1250
  %cusan_tagPart2241 = lshr i64 %cusan_ptrInt2228, %cusan_dynOff2235, !dbg !1250
  %cusan_tag2242 = and i64 %cusan_tagPart2241, 63, !dbg !1250
  %cusan_alignMask2243 = shl i64 8, %cusan_tag2242, !dbg !1250
  %cusan_alignMask2244 = sub i64 %cusan_alignMask2243, 1, !dbg !1250
  %cusan_alignMask2245 = xor i64 %cusan_alignMask2244, -1, !dbg !1250
  %cusan_alignedPtrInt2246 = and i64 %cusan_rawPtrInt2230, %cusan_alignMask2245, !dbg !1250
  %cusan_alignedPtr2247 = inttoptr i64 %cusan_alignedPtrInt2246 to ptr, !dbg !1250
  %cusan_exactSize2248 = load i64, ptr %cusan_alignedPtr2247, align 8, !dbg !1250
  %cusan_bound2249 = add i64 %cusan_rawPtrInt2230, 4, !dbg !1250
  %cusan_sizeBound2250 = add i64 %cusan_alignedPtrInt2246, %cusan_exactSize2248, !dbg !1250
  %cusan_isInvalid2251 = icmp ugt i64 %cusan_bound2249, %cusan_sizeBound2250, !dbg !1250
  %cusan_accessOff2252 = sub i64 %cusan_rawPtrInt2230, %cusan_alignedPtrInt2246, !dbg !1250
  %cusan_isInvalidLeft2253 = icmp slt i64 %cusan_accessOff2252, 8, !dbg !1250
  %cusan_isInvalid2254 = or i1 %cusan_isInvalid2251, %cusan_isInvalidLeft2253, !dbg !1250
  %cusan_isInvalidFinal2255 = or i1 %cusan_isInvalid2254, %cusan_isInvalidPtr2229, !dbg !1250
  %cusan_isInvalidOrEpoch2256 = or i1 %cusan_isInvalidFinal2255, %cusan_isEpochInvalidOrPtr2240, !dbg !1250
  br i1 %cusan_isInvalidOrEpoch2256, label %cusan_warn2257, label %mem.cont2258, !dbg !1250, !prof !1092

mem.cont2258:                                     ; preds = %cusan_warn2257, %mem.cont2227
  %130 = load i32, ptr %cusan_rawPtr2231, align 4, !dbg !1250, !origUse0 !1174, !cusan_instrumented !317
  %131 = sext i32 %130 to i64, !dbg !1251
  %132 = getelementptr inbounds [100 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate to ptr), i64 0, i64 %131, !dbg !1251
  %cusan_lowerV2259 = ptrtoint ptr %132 to i64, !dbg !1252
  %133 = add i64 %cusan_lowerV2259, 4, !dbg !1252
  %cusan_isInvalidRight2260 = icmp ugt i64 %133, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate to ptr) to i64), i64 400), !dbg !1252
  %cusan_accessOff2261 = sub i64 %cusan_lowerV2259, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate to ptr) to i64), !dbg !1252
  %cusan_isInvalidLeft2262 = icmp slt i64 %cusan_accessOff2261, 0, !dbg !1252
  %cusan_isInvalid2263 = or i1 %cusan_isInvalidRight2260, %cusan_isInvalidLeft2262, !dbg !1252
  br i1 %cusan_isInvalid2263, label %cusan_warn2264, label %mem.cont2265, !dbg !1252, !prof !1092

mem.cont2265:                                     ; preds = %cusan_warn2264, %mem.cont2258
  store float %129, ptr %132, align 4, !dbg !1252
  call void @llvm.nvvm.barrier0(), !dbg !1253
    #dbg_declare(ptr %45, !1254, !DIExpression(), !1256)
  %cusan_ptrInt2266 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr126 to i64, !dbg !1256
  %cusan_isInvalidPtr2267 = icmp uge i64 %cusan_ptrInt2266, -9223372036854775808, !dbg !1256
  %cusan_rawPtrInt2268 = and i64 %cusan_ptrInt2266, -1152640029630136321, !dbg !1256
  %cusan_rawPtr2269 = inttoptr i64 %cusan_rawPtrInt2268 to ptr, !dbg !1256
  %cusan_isLocalShifted2270 = lshr i64 %cusan_ptrInt2266, 48, !dbg !1256
  %cusan_isLocal2271 = and i64 %cusan_isLocalShifted2270, 1, !dbg !1256
  %cusan_dynOff2272 = mul i64 %cusan_isLocal2271, 8, !dbg !1256
  %cusan_dynOff2273 = add i64 %cusan_dynOff2272, 41, !dbg !1256
  %cusan_ptrEpoch2274 = lshr i64 %cusan_ptrInt2266, 54, !dbg !1256
  %cusan_ptrEpochCast2275 = trunc i64 %cusan_ptrEpoch2274 to i8, !dbg !1256
  %cusan_isEpochInvalid2276 = icmp ugt i8 %cusan_ptrEpochCast2275, %cusan_epochRem, !dbg !1256
  %cusan_isLocali12277 = trunc i64 %cusan_isLocal2271 to i1, !dbg !1256
  %cusan_isEpochInvalidOrPtr2278 = and i1 %cusan_isEpochInvalid2276, %cusan_isLocali12277, !dbg !1256
  %cusan_tagPart2279 = lshr i64 %cusan_ptrInt2266, %cusan_dynOff2273, !dbg !1256
  %cusan_tag2280 = and i64 %cusan_tagPart2279, 63, !dbg !1256
  %cusan_alignMask2281 = shl i64 8, %cusan_tag2280, !dbg !1256
  %cusan_alignMask2282 = sub i64 %cusan_alignMask2281, 1, !dbg !1256
  %cusan_alignMask2283 = xor i64 %cusan_alignMask2282, -1, !dbg !1256
  %cusan_alignedPtrInt2284 = and i64 %cusan_rawPtrInt2268, %cusan_alignMask2283, !dbg !1256
  %cusan_alignedPtr2285 = inttoptr i64 %cusan_alignedPtrInt2284 to ptr, !dbg !1256
  %cusan_exactSize2286 = load i64, ptr %cusan_alignedPtr2285, align 8, !dbg !1256
  %cusan_bound2287 = add i64 %cusan_rawPtrInt2268, 4, !dbg !1256
  %cusan_sizeBound2288 = add i64 %cusan_alignedPtrInt2284, %cusan_exactSize2286, !dbg !1256
  %cusan_isInvalid2289 = icmp ugt i64 %cusan_bound2287, %cusan_sizeBound2288, !dbg !1256
  %cusan_accessOff2290 = sub i64 %cusan_rawPtrInt2268, %cusan_alignedPtrInt2284, !dbg !1256
  %cusan_isInvalidLeft2291 = icmp slt i64 %cusan_accessOff2290, 8, !dbg !1256
  %cusan_isInvalid2292 = or i1 %cusan_isInvalid2289, %cusan_isInvalidLeft2291, !dbg !1256
  %cusan_isInvalidFinal2293 = or i1 %cusan_isInvalid2292, %cusan_isInvalidPtr2267, !dbg !1256
  %cusan_isInvalidOrEpoch2294 = or i1 %cusan_isInvalidFinal2293, %cusan_isEpochInvalidOrPtr2278, !dbg !1256
  br i1 %cusan_isInvalidOrEpoch2294, label %cusan_warn2295, label %mem.cont2296, !dbg !1256, !prof !1092

mem.cont2296:                                     ; preds = %cusan_warn2295, %mem.cont2265
  store i32 0, ptr %cusan_rawPtr2269, align 4, !dbg !1256, !origUse1 !1257, !cusan_instrumented !317
  br label %134, !dbg !1258

134:                                              ; preds = %mem.cont2768, %mem.cont2296
  %cusan_ptrInt2297 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr126 to i64, !dbg !1259
  %cusan_isInvalidPtr2298 = icmp uge i64 %cusan_ptrInt2297, -9223372036854775808, !dbg !1259
  %cusan_rawPtrInt2299 = and i64 %cusan_ptrInt2297, -1152640029630136321, !dbg !1259
  %cusan_rawPtr2300 = inttoptr i64 %cusan_rawPtrInt2299 to ptr, !dbg !1259
  %cusan_isLocalShifted2301 = lshr i64 %cusan_ptrInt2297, 48, !dbg !1259
  %cusan_isLocal2302 = and i64 %cusan_isLocalShifted2301, 1, !dbg !1259
  %cusan_dynOff2303 = mul i64 %cusan_isLocal2302, 8, !dbg !1259
  %cusan_dynOff2304 = add i64 %cusan_dynOff2303, 41, !dbg !1259
  %cusan_ptrEpoch2305 = lshr i64 %cusan_ptrInt2297, 54, !dbg !1259
  %cusan_ptrEpochCast2306 = trunc i64 %cusan_ptrEpoch2305 to i8, !dbg !1259
  %cusan_isEpochInvalid2307 = icmp ugt i8 %cusan_ptrEpochCast2306, %cusan_epochRem, !dbg !1259
  %cusan_isLocali12308 = trunc i64 %cusan_isLocal2302 to i1, !dbg !1259
  %cusan_isEpochInvalidOrPtr2309 = and i1 %cusan_isEpochInvalid2307, %cusan_isLocali12308, !dbg !1259
  %cusan_tagPart2310 = lshr i64 %cusan_ptrInt2297, %cusan_dynOff2304, !dbg !1259
  %cusan_tag2311 = and i64 %cusan_tagPart2310, 63, !dbg !1259
  %cusan_alignMask2312 = shl i64 8, %cusan_tag2311, !dbg !1259
  %cusan_alignMask2313 = sub i64 %cusan_alignMask2312, 1, !dbg !1259
  %cusan_alignMask2314 = xor i64 %cusan_alignMask2313, -1, !dbg !1259
  %cusan_alignedPtrInt2315 = and i64 %cusan_rawPtrInt2299, %cusan_alignMask2314, !dbg !1259
  %cusan_alignedPtr2316 = inttoptr i64 %cusan_alignedPtrInt2315 to ptr, !dbg !1259
  %cusan_exactSize2317 = load i64, ptr %cusan_alignedPtr2316, align 8, !dbg !1259
  %cusan_bound2318 = add i64 %cusan_rawPtrInt2299, 4, !dbg !1259
  %cusan_sizeBound2319 = add i64 %cusan_alignedPtrInt2315, %cusan_exactSize2317, !dbg !1259
  %cusan_isInvalid2320 = icmp ugt i64 %cusan_bound2318, %cusan_sizeBound2319, !dbg !1259
  %cusan_accessOff2321 = sub i64 %cusan_rawPtrInt2299, %cusan_alignedPtrInt2315, !dbg !1259
  %cusan_isInvalidLeft2322 = icmp slt i64 %cusan_accessOff2321, 8, !dbg !1259
  %cusan_isInvalid2323 = or i1 %cusan_isInvalid2320, %cusan_isInvalidLeft2322, !dbg !1259
  %cusan_isInvalidFinal2324 = or i1 %cusan_isInvalid2323, %cusan_isInvalidPtr2298, !dbg !1259
  %cusan_isInvalidOrEpoch2325 = or i1 %cusan_isInvalidFinal2324, %cusan_isEpochInvalidOrPtr2309, !dbg !1259
  br i1 %cusan_isInvalidOrEpoch2325, label %cusan_warn2326, label %mem.cont2327, !dbg !1259, !prof !1092

mem.cont2327:                                     ; preds = %cusan_warn2326, %134
  %135 = load i32, ptr %cusan_rawPtr2300, align 4, !dbg !1259, !origUse0 !1257, !cusan_instrumented !317
  %cusan_ptrInt2328 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr96 to i64, !dbg !1261
  %cusan_isInvalidPtr2329 = icmp uge i64 %cusan_ptrInt2328, -9223372036854775808, !dbg !1261
  %cusan_rawPtrInt2330 = and i64 %cusan_ptrInt2328, -1152640029630136321, !dbg !1261
  %cusan_rawPtr2331 = inttoptr i64 %cusan_rawPtrInt2330 to ptr, !dbg !1261
  %cusan_isLocalShifted2332 = lshr i64 %cusan_ptrInt2328, 48, !dbg !1261
  %cusan_isLocal2333 = and i64 %cusan_isLocalShifted2332, 1, !dbg !1261
  %cusan_dynOff2334 = mul i64 %cusan_isLocal2333, 8, !dbg !1261
  %cusan_dynOff2335 = add i64 %cusan_dynOff2334, 41, !dbg !1261
  %cusan_ptrEpoch2336 = lshr i64 %cusan_ptrInt2328, 54, !dbg !1261
  %cusan_ptrEpochCast2337 = trunc i64 %cusan_ptrEpoch2336 to i8, !dbg !1261
  %cusan_isEpochInvalid2338 = icmp ugt i8 %cusan_ptrEpochCast2337, %cusan_epochRem, !dbg !1261
  %cusan_isLocali12339 = trunc i64 %cusan_isLocal2333 to i1, !dbg !1261
  %cusan_isEpochInvalidOrPtr2340 = and i1 %cusan_isEpochInvalid2338, %cusan_isLocali12339, !dbg !1261
  %cusan_tagPart2341 = lshr i64 %cusan_ptrInt2328, %cusan_dynOff2335, !dbg !1261
  %cusan_tag2342 = and i64 %cusan_tagPart2341, 63, !dbg !1261
  %cusan_alignMask2343 = shl i64 8, %cusan_tag2342, !dbg !1261
  %cusan_alignMask2344 = sub i64 %cusan_alignMask2343, 1, !dbg !1261
  %cusan_alignMask2345 = xor i64 %cusan_alignMask2344, -1, !dbg !1261
  %cusan_alignedPtrInt2346 = and i64 %cusan_rawPtrInt2330, %cusan_alignMask2345, !dbg !1261
  %cusan_alignedPtr2347 = inttoptr i64 %cusan_alignedPtrInt2346 to ptr, !dbg !1261
  %cusan_exactSize2348 = load i64, ptr %cusan_alignedPtr2347, align 8, !dbg !1261
  %cusan_bound2349 = add i64 %cusan_rawPtrInt2330, 4, !dbg !1261
  %cusan_sizeBound2350 = add i64 %cusan_alignedPtrInt2346, %cusan_exactSize2348, !dbg !1261
  %cusan_isInvalid2351 = icmp ugt i64 %cusan_bound2349, %cusan_sizeBound2350, !dbg !1261
  %cusan_accessOff2352 = sub i64 %cusan_rawPtrInt2330, %cusan_alignedPtrInt2346, !dbg !1261
  %cusan_isInvalidLeft2353 = icmp slt i64 %cusan_accessOff2352, 8, !dbg !1261
  %cusan_isInvalid2354 = or i1 %cusan_isInvalid2351, %cusan_isInvalidLeft2353, !dbg !1261
  %cusan_isInvalidFinal2355 = or i1 %cusan_isInvalid2354, %cusan_isInvalidPtr2329, !dbg !1261
  %cusan_isInvalidOrEpoch2356 = or i1 %cusan_isInvalidFinal2355, %cusan_isEpochInvalidOrPtr2340, !dbg !1261
  br i1 %cusan_isInvalidOrEpoch2356, label %cusan_warn2357, label %mem.cont2358, !dbg !1261, !prof !1092

mem.cont2358:                                     ; preds = %cusan_warn2357, %mem.cont2327
  %136 = load i32, ptr %cusan_rawPtr2331, align 4, !dbg !1261, !origUse0 !1181, !cusan_instrumented !317
  %137 = icmp slt i32 %135, %136, !dbg !1262
  br i1 %137, label %138, label %165, !dbg !1263

138:                                              ; preds = %mem.cont2358
  %cusan_ptrInt2359 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr126 to i64, !dbg !1264
  %cusan_isInvalidPtr2360 = icmp uge i64 %cusan_ptrInt2359, -9223372036854775808, !dbg !1264
  %cusan_rawPtrInt2361 = and i64 %cusan_ptrInt2359, -1152640029630136321, !dbg !1264
  %cusan_rawPtr2362 = inttoptr i64 %cusan_rawPtrInt2361 to ptr, !dbg !1264
  %cusan_isLocalShifted2363 = lshr i64 %cusan_ptrInt2359, 48, !dbg !1264
  %cusan_isLocal2364 = and i64 %cusan_isLocalShifted2363, 1, !dbg !1264
  %cusan_dynOff2365 = mul i64 %cusan_isLocal2364, 8, !dbg !1264
  %cusan_dynOff2366 = add i64 %cusan_dynOff2365, 41, !dbg !1264
  %cusan_ptrEpoch2367 = lshr i64 %cusan_ptrInt2359, 54, !dbg !1264
  %cusan_ptrEpochCast2368 = trunc i64 %cusan_ptrEpoch2367 to i8, !dbg !1264
  %cusan_isEpochInvalid2369 = icmp ugt i8 %cusan_ptrEpochCast2368, %cusan_epochRem, !dbg !1264
  %cusan_isLocali12370 = trunc i64 %cusan_isLocal2364 to i1, !dbg !1264
  %cusan_isEpochInvalidOrPtr2371 = and i1 %cusan_isEpochInvalid2369, %cusan_isLocali12370, !dbg !1264
  %cusan_tagPart2372 = lshr i64 %cusan_ptrInt2359, %cusan_dynOff2366, !dbg !1264
  %cusan_tag2373 = and i64 %cusan_tagPart2372, 63, !dbg !1264
  %cusan_alignMask2374 = shl i64 8, %cusan_tag2373, !dbg !1264
  %cusan_alignMask2375 = sub i64 %cusan_alignMask2374, 1, !dbg !1264
  %cusan_alignMask2376 = xor i64 %cusan_alignMask2375, -1, !dbg !1264
  %cusan_alignedPtrInt2377 = and i64 %cusan_rawPtrInt2361, %cusan_alignMask2376, !dbg !1264
  %cusan_alignedPtr2378 = inttoptr i64 %cusan_alignedPtrInt2377 to ptr, !dbg !1264
  %cusan_exactSize2379 = load i64, ptr %cusan_alignedPtr2378, align 8, !dbg !1264
  %cusan_bound2380 = add i64 %cusan_rawPtrInt2361, 4, !dbg !1264
  %cusan_sizeBound2381 = add i64 %cusan_alignedPtrInt2377, %cusan_exactSize2379, !dbg !1264
  %cusan_isInvalid2382 = icmp ugt i64 %cusan_bound2380, %cusan_sizeBound2381, !dbg !1264
  %cusan_accessOff2383 = sub i64 %cusan_rawPtrInt2361, %cusan_alignedPtrInt2377, !dbg !1264
  %cusan_isInvalidLeft2384 = icmp slt i64 %cusan_accessOff2383, 8, !dbg !1264
  %cusan_isInvalid2385 = or i1 %cusan_isInvalid2382, %cusan_isInvalidLeft2384, !dbg !1264
  %cusan_isInvalidFinal2386 = or i1 %cusan_isInvalid2385, %cusan_isInvalidPtr2360, !dbg !1264
  %cusan_isInvalidOrEpoch2387 = or i1 %cusan_isInvalidFinal2386, %cusan_isEpochInvalidOrPtr2371, !dbg !1264
  br i1 %cusan_isInvalidOrEpoch2387, label %cusan_warn2388, label %mem.cont2389, !dbg !1264, !prof !1092

mem.cont2389:                                     ; preds = %cusan_warn2388, %138
  %139 = load i32, ptr %cusan_rawPtr2362, align 4, !dbg !1264, !origUse0 !1257, !cusan_instrumented !317
  %140 = sext i32 %139 to i64, !dbg !1266
  %141 = getelementptr inbounds [100 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate to ptr), i64 0, i64 %140, !dbg !1266
  %cusan_lowerV2390 = ptrtoint ptr %141 to i64, !dbg !1266
  %142 = add i64 %cusan_lowerV2390, 4, !dbg !1266
  %cusan_isInvalidRight2391 = icmp ugt i64 %142, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate to ptr) to i64), i64 400), !dbg !1266
  %cusan_accessOff2392 = sub i64 %cusan_lowerV2390, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate to ptr) to i64), !dbg !1266
  %cusan_isInvalidLeft2393 = icmp slt i64 %cusan_accessOff2392, 0, !dbg !1266
  %cusan_isInvalid2394 = or i1 %cusan_isInvalidRight2391, %cusan_isInvalidLeft2393, !dbg !1266
  br i1 %cusan_isInvalid2394, label %cusan_warn2395, label %mem.cont2396, !dbg !1266, !prof !1092

mem.cont2396:                                     ; preds = %cusan_warn2395, %mem.cont2389
  %143 = load float, ptr %141, align 4, !dbg !1266
  %cusan_ptrInt2397 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr18 to i64, !dbg !1267
  %cusan_isInvalidPtr2398 = icmp uge i64 %cusan_ptrInt2397, -9223372036854775808, !dbg !1267
  %cusan_rawPtrInt2399 = and i64 %cusan_ptrInt2397, -1152640029630136321, !dbg !1267
  %cusan_rawPtr2400 = inttoptr i64 %cusan_rawPtrInt2399 to ptr, !dbg !1267
  %cusan_isLocalShifted2401 = lshr i64 %cusan_ptrInt2397, 48, !dbg !1267
  %cusan_isLocal2402 = and i64 %cusan_isLocalShifted2401, 1, !dbg !1267
  %cusan_dynOff2403 = mul i64 %cusan_isLocal2402, 8, !dbg !1267
  %cusan_dynOff2404 = add i64 %cusan_dynOff2403, 41, !dbg !1267
  %cusan_ptrEpoch2405 = lshr i64 %cusan_ptrInt2397, 54, !dbg !1267
  %cusan_ptrEpochCast2406 = trunc i64 %cusan_ptrEpoch2405 to i8, !dbg !1267
  %cusan_isEpochInvalid2407 = icmp ugt i8 %cusan_ptrEpochCast2406, %cusan_epochRem, !dbg !1267
  %cusan_isLocali12408 = trunc i64 %cusan_isLocal2402 to i1, !dbg !1267
  %cusan_isEpochInvalidOrPtr2409 = and i1 %cusan_isEpochInvalid2407, %cusan_isLocali12408, !dbg !1267
  %cusan_tagPart2410 = lshr i64 %cusan_ptrInt2397, %cusan_dynOff2404, !dbg !1267
  %cusan_tag2411 = and i64 %cusan_tagPart2410, 63, !dbg !1267
  %cusan_alignMask2412 = shl i64 8, %cusan_tag2411, !dbg !1267
  %cusan_alignMask2413 = sub i64 %cusan_alignMask2412, 1, !dbg !1267
  %cusan_alignMask2414 = xor i64 %cusan_alignMask2413, -1, !dbg !1267
  %cusan_alignedPtrInt2415 = and i64 %cusan_rawPtrInt2399, %cusan_alignMask2414, !dbg !1267
  %cusan_alignedPtr2416 = inttoptr i64 %cusan_alignedPtrInt2415 to ptr, !dbg !1267
  %cusan_exactSize2417 = load i64, ptr %cusan_alignedPtr2416, align 8, !dbg !1267
  %cusan_bound2418 = add i64 %cusan_rawPtrInt2399, 8, !dbg !1267
  %cusan_sizeBound2419 = add i64 %cusan_alignedPtrInt2415, %cusan_exactSize2417, !dbg !1267
  %cusan_isInvalid2420 = icmp ugt i64 %cusan_bound2418, %cusan_sizeBound2419, !dbg !1267
  %cusan_accessOff2421 = sub i64 %cusan_rawPtrInt2399, %cusan_alignedPtrInt2415, !dbg !1267
  %cusan_isInvalidLeft2422 = icmp slt i64 %cusan_accessOff2421, 8, !dbg !1267
  %cusan_isInvalid2423 = or i1 %cusan_isInvalid2420, %cusan_isInvalidLeft2422, !dbg !1267
  %cusan_isInvalidFinal2424 = or i1 %cusan_isInvalid2423, %cusan_isInvalidPtr2398, !dbg !1267
  %cusan_isInvalidOrEpoch2425 = or i1 %cusan_isInvalidFinal2424, %cusan_isEpochInvalidOrPtr2409, !dbg !1267
  br i1 %cusan_isInvalidOrEpoch2425, label %cusan_warn2426, label %mem.cont2427, !dbg !1267, !prof !1092

mem.cont2427:                                     ; preds = %cusan_warn2426, %mem.cont2396
  %144 = load ptr, ptr %cusan_rawPtr2400, align 8, !dbg !1267, !origUse0 !1131, !cusan_instrumented !317
  %cusan_ptrInt2428 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr126 to i64, !dbg !1268
  %cusan_isInvalidPtr2429 = icmp uge i64 %cusan_ptrInt2428, -9223372036854775808, !dbg !1268
  %cusan_rawPtrInt2430 = and i64 %cusan_ptrInt2428, -1152640029630136321, !dbg !1268
  %cusan_rawPtr2431 = inttoptr i64 %cusan_rawPtrInt2430 to ptr, !dbg !1268
  %cusan_isLocalShifted2432 = lshr i64 %cusan_ptrInt2428, 48, !dbg !1268
  %cusan_isLocal2433 = and i64 %cusan_isLocalShifted2432, 1, !dbg !1268
  %cusan_dynOff2434 = mul i64 %cusan_isLocal2433, 8, !dbg !1268
  %cusan_dynOff2435 = add i64 %cusan_dynOff2434, 41, !dbg !1268
  %cusan_ptrEpoch2436 = lshr i64 %cusan_ptrInt2428, 54, !dbg !1268
  %cusan_ptrEpochCast2437 = trunc i64 %cusan_ptrEpoch2436 to i8, !dbg !1268
  %cusan_isEpochInvalid2438 = icmp ugt i8 %cusan_ptrEpochCast2437, %cusan_epochRem, !dbg !1268
  %cusan_isLocali12439 = trunc i64 %cusan_isLocal2433 to i1, !dbg !1268
  %cusan_isEpochInvalidOrPtr2440 = and i1 %cusan_isEpochInvalid2438, %cusan_isLocali12439, !dbg !1268
  %cusan_tagPart2441 = lshr i64 %cusan_ptrInt2428, %cusan_dynOff2435, !dbg !1268
  %cusan_tag2442 = and i64 %cusan_tagPart2441, 63, !dbg !1268
  %cusan_alignMask2443 = shl i64 8, %cusan_tag2442, !dbg !1268
  %cusan_alignMask2444 = sub i64 %cusan_alignMask2443, 1, !dbg !1268
  %cusan_alignMask2445 = xor i64 %cusan_alignMask2444, -1, !dbg !1268
  %cusan_alignedPtrInt2446 = and i64 %cusan_rawPtrInt2430, %cusan_alignMask2445, !dbg !1268
  %cusan_alignedPtr2447 = inttoptr i64 %cusan_alignedPtrInt2446 to ptr, !dbg !1268
  %cusan_exactSize2448 = load i64, ptr %cusan_alignedPtr2447, align 8, !dbg !1268
  %cusan_bound2449 = add i64 %cusan_rawPtrInt2430, 4, !dbg !1268
  %cusan_sizeBound2450 = add i64 %cusan_alignedPtrInt2446, %cusan_exactSize2448, !dbg !1268
  %cusan_isInvalid2451 = icmp ugt i64 %cusan_bound2449, %cusan_sizeBound2450, !dbg !1268
  %cusan_accessOff2452 = sub i64 %cusan_rawPtrInt2430, %cusan_alignedPtrInt2446, !dbg !1268
  %cusan_isInvalidLeft2453 = icmp slt i64 %cusan_accessOff2452, 8, !dbg !1268
  %cusan_isInvalid2454 = or i1 %cusan_isInvalid2451, %cusan_isInvalidLeft2453, !dbg !1268
  %cusan_isInvalidFinal2455 = or i1 %cusan_isInvalid2454, %cusan_isInvalidPtr2429, !dbg !1268
  %cusan_isInvalidOrEpoch2456 = or i1 %cusan_isInvalidFinal2455, %cusan_isEpochInvalidOrPtr2440, !dbg !1268
  br i1 %cusan_isInvalidOrEpoch2456, label %cusan_warn2457, label %mem.cont2458, !dbg !1268, !prof !1092

mem.cont2458:                                     ; preds = %cusan_warn2457, %mem.cont2427
  %145 = load i32, ptr %cusan_rawPtr2431, align 4, !dbg !1268, !origUse0 !1257, !cusan_instrumented !317
  %146 = sext i32 %145 to i64, !dbg !1267
  %147 = getelementptr inbounds float, ptr %144, i64 %146, !dbg !1267
  %cusan_origPtrInt272 = ptrtoint ptr %144 to i64, !dbg !1267
  %cusan_gepPtrInt273 = ptrtoint ptr %147 to i64, !dbg !1267
  %cusan_isLocalShifted274 = lshr i64 %cusan_origPtrInt272, 48, !dbg !1267
  %cusan_isLocal275 = and i64 %cusan_isLocalShifted274, 1, !dbg !1267
  %cusan_dynOff276 = mul i64 %cusan_isLocal275, 8, !dbg !1267
  %cusan_dynOff277 = add i64 %cusan_dynOff276, 41, !dbg !1267
  %cusan_tagPart278 = lshr i64 %cusan_origPtrInt272, %cusan_dynOff277, !dbg !1267
  %cusan_tag279 = and i64 %cusan_tagPart278, 63, !dbg !1267
  %cusan_shiftBaseSize280 = add i64 %cusan_tag279, 3, !dbg !1267
  %cusan_leastBits281 = xor i64 %cusan_origPtrInt272, %cusan_gepPtrInt273, !dbg !1267
  %cusan_isInvalid282 = lshr i64 %cusan_leastBits281, %cusan_shiftBaseSize280, !dbg !1267
  %cusan_isInvalidCmp283 = icmp ugt i64 %cusan_isInvalid282, 0, !dbg !1267
  %cusan_isInvalidZExt284 = zext i1 %cusan_isInvalidCmp283 to i64, !dbg !1267
  %cusan_isInvalidShifted285 = shl i64 %cusan_isInvalidZExt284, 63, !dbg !1267
  %cusan_newGEPInt286 = or i64 %cusan_gepPtrInt273, %cusan_isInvalidShifted285, !dbg !1267
  %cusan_newGEP287 = inttoptr i64 %cusan_newGEPInt286 to ptr, !dbg !1267
  %cusan_ptrInt2459 = ptrtoint ptr %cusan_newGEP287 to i64, !dbg !1267
  %cusan_isInvalidPtr2460 = icmp uge i64 %cusan_ptrInt2459, -9223372036854775808, !dbg !1267
  %cusan_rawPtrInt2461 = and i64 %cusan_ptrInt2459, -1152640029630136321, !dbg !1267
  %cusan_rawPtr2462 = inttoptr i64 %cusan_rawPtrInt2461 to ptr, !dbg !1267
  %cusan_isLocalShifted2463 = lshr i64 %cusan_ptrInt2459, 48, !dbg !1267
  %cusan_isLocal2464 = and i64 %cusan_isLocalShifted2463, 1, !dbg !1267
  %cusan_dynOff2465 = mul i64 %cusan_isLocal2464, 8, !dbg !1267
  %cusan_dynOff2466 = add i64 %cusan_dynOff2465, 41, !dbg !1267
  %cusan_ptrEpoch2467 = lshr i64 %cusan_ptrInt2459, 54, !dbg !1267
  %cusan_ptrEpochCast2468 = trunc i64 %cusan_ptrEpoch2467 to i8, !dbg !1267
  %cusan_isEpochInvalid2469 = icmp ugt i8 %cusan_ptrEpochCast2468, %cusan_epochRem, !dbg !1267
  %cusan_isLocali12470 = trunc i64 %cusan_isLocal2464 to i1, !dbg !1267
  %cusan_isEpochInvalidOrPtr2471 = and i1 %cusan_isEpochInvalid2469, %cusan_isLocali12470, !dbg !1267
  %cusan_tagPart2472 = lshr i64 %cusan_ptrInt2459, %cusan_dynOff2466, !dbg !1267
  %cusan_tag2473 = and i64 %cusan_tagPart2472, 63, !dbg !1267
  %cusan_alignMask2474 = shl i64 8, %cusan_tag2473, !dbg !1267
  %cusan_alignMask2475 = sub i64 %cusan_alignMask2474, 1, !dbg !1267
  %cusan_alignMask2476 = xor i64 %cusan_alignMask2475, -1, !dbg !1267
  %cusan_alignedPtrInt2477 = and i64 %cusan_rawPtrInt2461, %cusan_alignMask2476, !dbg !1267
  %cusan_alignedPtr2478 = inttoptr i64 %cusan_alignedPtrInt2477 to ptr, !dbg !1267
  %cusan_exactSize2479 = load i64, ptr %cusan_alignedPtr2478, align 8, !dbg !1267
  %cusan_bound2480 = add i64 %cusan_rawPtrInt2461, 4, !dbg !1267
  %cusan_sizeBound2481 = add i64 %cusan_alignedPtrInt2477, %cusan_exactSize2479, !dbg !1267
  %cusan_isInvalid2482 = icmp ugt i64 %cusan_bound2480, %cusan_sizeBound2481, !dbg !1267
  %cusan_accessOff2483 = sub i64 %cusan_rawPtrInt2461, %cusan_alignedPtrInt2477, !dbg !1267
  %cusan_isInvalidLeft2484 = icmp slt i64 %cusan_accessOff2483, 8, !dbg !1267
  %cusan_isInvalid2485 = or i1 %cusan_isInvalid2482, %cusan_isInvalidLeft2484, !dbg !1267
  %cusan_isInvalidFinal2486 = or i1 %cusan_isInvalid2485, %cusan_isInvalidPtr2460, !dbg !1267
  %cusan_isInvalidOrEpoch2487 = or i1 %cusan_isInvalidFinal2486, %cusan_isEpochInvalidOrPtr2471, !dbg !1267
  br i1 %cusan_isInvalidOrEpoch2487, label %cusan_warn2488, label %mem.cont2489, !dbg !1267, !prof !1092

mem.cont2489:                                     ; preds = %cusan_warn2488, %mem.cont2458
  %148 = load float, ptr %cusan_rawPtr2462, align 4, !dbg !1267, !cusan_instrumented !317
  %149 = fmul contract float %143, %148, !dbg !1269
  %cusan_ptrInt2490 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr60 to i64, !dbg !1270
  %cusan_isInvalidPtr2491 = icmp uge i64 %cusan_ptrInt2490, -9223372036854775808, !dbg !1270
  %cusan_rawPtrInt2492 = and i64 %cusan_ptrInt2490, -1152640029630136321, !dbg !1270
  %cusan_rawPtr2493 = inttoptr i64 %cusan_rawPtrInt2492 to ptr, !dbg !1270
  %cusan_isLocalShifted2494 = lshr i64 %cusan_ptrInt2490, 48, !dbg !1270
  %cusan_isLocal2495 = and i64 %cusan_isLocalShifted2494, 1, !dbg !1270
  %cusan_dynOff2496 = mul i64 %cusan_isLocal2495, 8, !dbg !1270
  %cusan_dynOff2497 = add i64 %cusan_dynOff2496, 41, !dbg !1270
  %cusan_ptrEpoch2498 = lshr i64 %cusan_ptrInt2490, 54, !dbg !1270
  %cusan_ptrEpochCast2499 = trunc i64 %cusan_ptrEpoch2498 to i8, !dbg !1270
  %cusan_isEpochInvalid2500 = icmp ugt i8 %cusan_ptrEpochCast2499, %cusan_epochRem, !dbg !1270
  %cusan_isLocali12501 = trunc i64 %cusan_isLocal2495 to i1, !dbg !1270
  %cusan_isEpochInvalidOrPtr2502 = and i1 %cusan_isEpochInvalid2500, %cusan_isLocali12501, !dbg !1270
  %cusan_tagPart2503 = lshr i64 %cusan_ptrInt2490, %cusan_dynOff2497, !dbg !1270
  %cusan_tag2504 = and i64 %cusan_tagPart2503, 63, !dbg !1270
  %cusan_alignMask2505 = shl i64 8, %cusan_tag2504, !dbg !1270
  %cusan_alignMask2506 = sub i64 %cusan_alignMask2505, 1, !dbg !1270
  %cusan_alignMask2507 = xor i64 %cusan_alignMask2506, -1, !dbg !1270
  %cusan_alignedPtrInt2508 = and i64 %cusan_rawPtrInt2492, %cusan_alignMask2507, !dbg !1270
  %cusan_alignedPtr2509 = inttoptr i64 %cusan_alignedPtrInt2508 to ptr, !dbg !1270
  %cusan_exactSize2510 = load i64, ptr %cusan_alignedPtr2509, align 8, !dbg !1270
  %cusan_bound2511 = add i64 %cusan_rawPtrInt2492, 8, !dbg !1270
  %cusan_sizeBound2512 = add i64 %cusan_alignedPtrInt2508, %cusan_exactSize2510, !dbg !1270
  %cusan_isInvalid2513 = icmp ugt i64 %cusan_bound2511, %cusan_sizeBound2512, !dbg !1270
  %cusan_accessOff2514 = sub i64 %cusan_rawPtrInt2492, %cusan_alignedPtrInt2508, !dbg !1270
  %cusan_isInvalidLeft2515 = icmp slt i64 %cusan_accessOff2514, 8, !dbg !1270
  %cusan_isInvalid2516 = or i1 %cusan_isInvalid2513, %cusan_isInvalidLeft2515, !dbg !1270
  %cusan_isInvalidFinal2517 = or i1 %cusan_isInvalid2516, %cusan_isInvalidPtr2491, !dbg !1270
  %cusan_isInvalidOrEpoch2518 = or i1 %cusan_isInvalidFinal2517, %cusan_isEpochInvalidOrPtr2502, !dbg !1270
  br i1 %cusan_isInvalidOrEpoch2518, label %cusan_warn2519, label %mem.cont2520, !dbg !1270, !prof !1092

mem.cont2520:                                     ; preds = %cusan_warn2519, %mem.cont2489
  %150 = load ptr, ptr %cusan_rawPtr2493, align 8, !dbg !1270, !origUse0 !1152, !cusan_instrumented !317
  %cusan_ptrInt2521 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1271
  %cusan_isInvalidPtr2522 = icmp uge i64 %cusan_ptrInt2521, -9223372036854775808, !dbg !1271
  %cusan_rawPtrInt2523 = and i64 %cusan_ptrInt2521, -1152640029630136321, !dbg !1271
  %cusan_rawPtr2524 = inttoptr i64 %cusan_rawPtrInt2523 to ptr, !dbg !1271
  %cusan_isLocalShifted2525 = lshr i64 %cusan_ptrInt2521, 48, !dbg !1271
  %cusan_isLocal2526 = and i64 %cusan_isLocalShifted2525, 1, !dbg !1271
  %cusan_dynOff2527 = mul i64 %cusan_isLocal2526, 8, !dbg !1271
  %cusan_dynOff2528 = add i64 %cusan_dynOff2527, 41, !dbg !1271
  %cusan_ptrEpoch2529 = lshr i64 %cusan_ptrInt2521, 54, !dbg !1271
  %cusan_ptrEpochCast2530 = trunc i64 %cusan_ptrEpoch2529 to i8, !dbg !1271
  %cusan_isEpochInvalid2531 = icmp ugt i8 %cusan_ptrEpochCast2530, %cusan_epochRem, !dbg !1271
  %cusan_isLocali12532 = trunc i64 %cusan_isLocal2526 to i1, !dbg !1271
  %cusan_isEpochInvalidOrPtr2533 = and i1 %cusan_isEpochInvalid2531, %cusan_isLocali12532, !dbg !1271
  %cusan_tagPart2534 = lshr i64 %cusan_ptrInt2521, %cusan_dynOff2528, !dbg !1271
  %cusan_tag2535 = and i64 %cusan_tagPart2534, 63, !dbg !1271
  %cusan_alignMask2536 = shl i64 8, %cusan_tag2535, !dbg !1271
  %cusan_alignMask2537 = sub i64 %cusan_alignMask2536, 1, !dbg !1271
  %cusan_alignMask2538 = xor i64 %cusan_alignMask2537, -1, !dbg !1271
  %cusan_alignedPtrInt2539 = and i64 %cusan_rawPtrInt2523, %cusan_alignMask2538, !dbg !1271
  %cusan_alignedPtr2540 = inttoptr i64 %cusan_alignedPtrInt2539 to ptr, !dbg !1271
  %cusan_exactSize2541 = load i64, ptr %cusan_alignedPtr2540, align 8, !dbg !1271
  %cusan_bound2542 = add i64 %cusan_rawPtrInt2523, 4, !dbg !1271
  %cusan_sizeBound2543 = add i64 %cusan_alignedPtrInt2539, %cusan_exactSize2541, !dbg !1271
  %cusan_isInvalid2544 = icmp ugt i64 %cusan_bound2542, %cusan_sizeBound2543, !dbg !1271
  %cusan_accessOff2545 = sub i64 %cusan_rawPtrInt2523, %cusan_alignedPtrInt2539, !dbg !1271
  %cusan_isInvalidLeft2546 = icmp slt i64 %cusan_accessOff2545, 8, !dbg !1271
  %cusan_isInvalid2547 = or i1 %cusan_isInvalid2544, %cusan_isInvalidLeft2546, !dbg !1271
  %cusan_isInvalidFinal2548 = or i1 %cusan_isInvalid2547, %cusan_isInvalidPtr2522, !dbg !1271
  %cusan_isInvalidOrEpoch2549 = or i1 %cusan_isInvalidFinal2548, %cusan_isEpochInvalidOrPtr2533, !dbg !1271
  br i1 %cusan_isInvalidOrEpoch2549, label %cusan_warn2550, label %mem.cont2551, !dbg !1271, !prof !1092

mem.cont2551:                                     ; preds = %cusan_warn2550, %mem.cont2520
  %151 = load i32, ptr %cusan_rawPtr2524, align 4, !dbg !1271, !origUse0 !1174, !cusan_instrumented !317
  %cusan_ptrInt2552 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr96 to i64, !dbg !1272
  %cusan_isInvalidPtr2553 = icmp uge i64 %cusan_ptrInt2552, -9223372036854775808, !dbg !1272
  %cusan_rawPtrInt2554 = and i64 %cusan_ptrInt2552, -1152640029630136321, !dbg !1272
  %cusan_rawPtr2555 = inttoptr i64 %cusan_rawPtrInt2554 to ptr, !dbg !1272
  %cusan_isLocalShifted2556 = lshr i64 %cusan_ptrInt2552, 48, !dbg !1272
  %cusan_isLocal2557 = and i64 %cusan_isLocalShifted2556, 1, !dbg !1272
  %cusan_dynOff2558 = mul i64 %cusan_isLocal2557, 8, !dbg !1272
  %cusan_dynOff2559 = add i64 %cusan_dynOff2558, 41, !dbg !1272
  %cusan_ptrEpoch2560 = lshr i64 %cusan_ptrInt2552, 54, !dbg !1272
  %cusan_ptrEpochCast2561 = trunc i64 %cusan_ptrEpoch2560 to i8, !dbg !1272
  %cusan_isEpochInvalid2562 = icmp ugt i8 %cusan_ptrEpochCast2561, %cusan_epochRem, !dbg !1272
  %cusan_isLocali12563 = trunc i64 %cusan_isLocal2557 to i1, !dbg !1272
  %cusan_isEpochInvalidOrPtr2564 = and i1 %cusan_isEpochInvalid2562, %cusan_isLocali12563, !dbg !1272
  %cusan_tagPart2565 = lshr i64 %cusan_ptrInt2552, %cusan_dynOff2559, !dbg !1272
  %cusan_tag2566 = and i64 %cusan_tagPart2565, 63, !dbg !1272
  %cusan_alignMask2567 = shl i64 8, %cusan_tag2566, !dbg !1272
  %cusan_alignMask2568 = sub i64 %cusan_alignMask2567, 1, !dbg !1272
  %cusan_alignMask2569 = xor i64 %cusan_alignMask2568, -1, !dbg !1272
  %cusan_alignedPtrInt2570 = and i64 %cusan_rawPtrInt2554, %cusan_alignMask2569, !dbg !1272
  %cusan_alignedPtr2571 = inttoptr i64 %cusan_alignedPtrInt2570 to ptr, !dbg !1272
  %cusan_exactSize2572 = load i64, ptr %cusan_alignedPtr2571, align 8, !dbg !1272
  %cusan_bound2573 = add i64 %cusan_rawPtrInt2554, 4, !dbg !1272
  %cusan_sizeBound2574 = add i64 %cusan_alignedPtrInt2570, %cusan_exactSize2572, !dbg !1272
  %cusan_isInvalid2575 = icmp ugt i64 %cusan_bound2573, %cusan_sizeBound2574, !dbg !1272
  %cusan_accessOff2576 = sub i64 %cusan_rawPtrInt2554, %cusan_alignedPtrInt2570, !dbg !1272
  %cusan_isInvalidLeft2577 = icmp slt i64 %cusan_accessOff2576, 8, !dbg !1272
  %cusan_isInvalid2578 = or i1 %cusan_isInvalid2575, %cusan_isInvalidLeft2577, !dbg !1272
  %cusan_isInvalidFinal2579 = or i1 %cusan_isInvalid2578, %cusan_isInvalidPtr2553, !dbg !1272
  %cusan_isInvalidOrEpoch2580 = or i1 %cusan_isInvalidFinal2579, %cusan_isEpochInvalidOrPtr2564, !dbg !1272
  br i1 %cusan_isInvalidOrEpoch2580, label %cusan_warn2581, label %mem.cont2582, !dbg !1272, !prof !1092

mem.cont2582:                                     ; preds = %cusan_warn2581, %mem.cont2551
  %152 = load i32, ptr %cusan_rawPtr2555, align 4, !dbg !1272, !origUse0 !1181, !cusan_instrumented !317
  %cusan_ptrInt2583 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr126 to i64, !dbg !1273
  %cusan_isInvalidPtr2584 = icmp uge i64 %cusan_ptrInt2583, -9223372036854775808, !dbg !1273
  %cusan_rawPtrInt2585 = and i64 %cusan_ptrInt2583, -1152640029630136321, !dbg !1273
  %cusan_rawPtr2586 = inttoptr i64 %cusan_rawPtrInt2585 to ptr, !dbg !1273
  %cusan_isLocalShifted2587 = lshr i64 %cusan_ptrInt2583, 48, !dbg !1273
  %cusan_isLocal2588 = and i64 %cusan_isLocalShifted2587, 1, !dbg !1273
  %cusan_dynOff2589 = mul i64 %cusan_isLocal2588, 8, !dbg !1273
  %cusan_dynOff2590 = add i64 %cusan_dynOff2589, 41, !dbg !1273
  %cusan_ptrEpoch2591 = lshr i64 %cusan_ptrInt2583, 54, !dbg !1273
  %cusan_ptrEpochCast2592 = trunc i64 %cusan_ptrEpoch2591 to i8, !dbg !1273
  %cusan_isEpochInvalid2593 = icmp ugt i8 %cusan_ptrEpochCast2592, %cusan_epochRem, !dbg !1273
  %cusan_isLocali12594 = trunc i64 %cusan_isLocal2588 to i1, !dbg !1273
  %cusan_isEpochInvalidOrPtr2595 = and i1 %cusan_isEpochInvalid2593, %cusan_isLocali12594, !dbg !1273
  %cusan_tagPart2596 = lshr i64 %cusan_ptrInt2583, %cusan_dynOff2590, !dbg !1273
  %cusan_tag2597 = and i64 %cusan_tagPart2596, 63, !dbg !1273
  %cusan_alignMask2598 = shl i64 8, %cusan_tag2597, !dbg !1273
  %cusan_alignMask2599 = sub i64 %cusan_alignMask2598, 1, !dbg !1273
  %cusan_alignMask2600 = xor i64 %cusan_alignMask2599, -1, !dbg !1273
  %cusan_alignedPtrInt2601 = and i64 %cusan_rawPtrInt2585, %cusan_alignMask2600, !dbg !1273
  %cusan_alignedPtr2602 = inttoptr i64 %cusan_alignedPtrInt2601 to ptr, !dbg !1273
  %cusan_exactSize2603 = load i64, ptr %cusan_alignedPtr2602, align 8, !dbg !1273
  %cusan_bound2604 = add i64 %cusan_rawPtrInt2585, 4, !dbg !1273
  %cusan_sizeBound2605 = add i64 %cusan_alignedPtrInt2601, %cusan_exactSize2603, !dbg !1273
  %cusan_isInvalid2606 = icmp ugt i64 %cusan_bound2604, %cusan_sizeBound2605, !dbg !1273
  %cusan_accessOff2607 = sub i64 %cusan_rawPtrInt2585, %cusan_alignedPtrInt2601, !dbg !1273
  %cusan_isInvalidLeft2608 = icmp slt i64 %cusan_accessOff2607, 8, !dbg !1273
  %cusan_isInvalid2609 = or i1 %cusan_isInvalid2606, %cusan_isInvalidLeft2608, !dbg !1273
  %cusan_isInvalidFinal2610 = or i1 %cusan_isInvalid2609, %cusan_isInvalidPtr2584, !dbg !1273
  %cusan_isInvalidOrEpoch2611 = or i1 %cusan_isInvalidFinal2610, %cusan_isEpochInvalidOrPtr2595, !dbg !1273
  br i1 %cusan_isInvalidOrEpoch2611, label %cusan_warn2612, label %mem.cont2613, !dbg !1273, !prof !1092

mem.cont2613:                                     ; preds = %cusan_warn2612, %mem.cont2582
  %153 = load i32, ptr %cusan_rawPtr2586, align 4, !dbg !1273, !origUse0 !1257, !cusan_instrumented !317
  %154 = mul nsw i32 %152, %153, !dbg !1274
  %155 = add nsw i32 %151, %154, !dbg !1275
  %156 = sext i32 %155 to i64, !dbg !1270
  %157 = getelementptr inbounds float, ptr %150, i64 %156, !dbg !1270
  %cusan_origPtrInt288 = ptrtoint ptr %150 to i64, !dbg !1270
  %cusan_gepPtrInt289 = ptrtoint ptr %157 to i64, !dbg !1270
  %cusan_isLocalShifted290 = lshr i64 %cusan_origPtrInt288, 48, !dbg !1270
  %cusan_isLocal291 = and i64 %cusan_isLocalShifted290, 1, !dbg !1270
  %cusan_dynOff292 = mul i64 %cusan_isLocal291, 8, !dbg !1270
  %cusan_dynOff293 = add i64 %cusan_dynOff292, 41, !dbg !1270
  %cusan_tagPart294 = lshr i64 %cusan_origPtrInt288, %cusan_dynOff293, !dbg !1270
  %cusan_tag295 = and i64 %cusan_tagPart294, 63, !dbg !1270
  %cusan_shiftBaseSize296 = add i64 %cusan_tag295, 3, !dbg !1270
  %cusan_leastBits297 = xor i64 %cusan_origPtrInt288, %cusan_gepPtrInt289, !dbg !1270
  %cusan_isInvalid298 = lshr i64 %cusan_leastBits297, %cusan_shiftBaseSize296, !dbg !1270
  %cusan_isInvalidCmp299 = icmp ugt i64 %cusan_isInvalid298, 0, !dbg !1270
  %cusan_isInvalidZExt300 = zext i1 %cusan_isInvalidCmp299 to i64, !dbg !1270
  %cusan_isInvalidShifted301 = shl i64 %cusan_isInvalidZExt300, 63, !dbg !1270
  %cusan_newGEPInt302 = or i64 %cusan_gepPtrInt289, %cusan_isInvalidShifted301, !dbg !1270
  %cusan_newGEP303 = inttoptr i64 %cusan_newGEPInt302 to ptr, !dbg !1270
  %cusan_ptrInt2614 = ptrtoint ptr %cusan_newGEP303 to i64, !dbg !1270
  %cusan_isInvalidPtr2615 = icmp uge i64 %cusan_ptrInt2614, -9223372036854775808, !dbg !1270
  %cusan_rawPtrInt2616 = and i64 %cusan_ptrInt2614, -1152640029630136321, !dbg !1270
  %cusan_rawPtr2617 = inttoptr i64 %cusan_rawPtrInt2616 to ptr, !dbg !1270
  %cusan_isLocalShifted2618 = lshr i64 %cusan_ptrInt2614, 48, !dbg !1270
  %cusan_isLocal2619 = and i64 %cusan_isLocalShifted2618, 1, !dbg !1270
  %cusan_dynOff2620 = mul i64 %cusan_isLocal2619, 8, !dbg !1270
  %cusan_dynOff2621 = add i64 %cusan_dynOff2620, 41, !dbg !1270
  %cusan_ptrEpoch2622 = lshr i64 %cusan_ptrInt2614, 54, !dbg !1270
  %cusan_ptrEpochCast2623 = trunc i64 %cusan_ptrEpoch2622 to i8, !dbg !1270
  %cusan_isEpochInvalid2624 = icmp ugt i8 %cusan_ptrEpochCast2623, %cusan_epochRem, !dbg !1270
  %cusan_isLocali12625 = trunc i64 %cusan_isLocal2619 to i1, !dbg !1270
  %cusan_isEpochInvalidOrPtr2626 = and i1 %cusan_isEpochInvalid2624, %cusan_isLocali12625, !dbg !1270
  %cusan_tagPart2627 = lshr i64 %cusan_ptrInt2614, %cusan_dynOff2621, !dbg !1270
  %cusan_tag2628 = and i64 %cusan_tagPart2627, 63, !dbg !1270
  %cusan_alignMask2629 = shl i64 8, %cusan_tag2628, !dbg !1270
  %cusan_alignMask2630 = sub i64 %cusan_alignMask2629, 1, !dbg !1270
  %cusan_alignMask2631 = xor i64 %cusan_alignMask2630, -1, !dbg !1270
  %cusan_alignedPtrInt2632 = and i64 %cusan_rawPtrInt2616, %cusan_alignMask2631, !dbg !1270
  %cusan_alignedPtr2633 = inttoptr i64 %cusan_alignedPtrInt2632 to ptr, !dbg !1270
  %cusan_exactSize2634 = load i64, ptr %cusan_alignedPtr2633, align 8, !dbg !1270
  %cusan_bound2635 = add i64 %cusan_rawPtrInt2616, 4, !dbg !1270
  %cusan_sizeBound2636 = add i64 %cusan_alignedPtrInt2632, %cusan_exactSize2634, !dbg !1270
  %cusan_isInvalid2637 = icmp ugt i64 %cusan_bound2635, %cusan_sizeBound2636, !dbg !1270
  %cusan_accessOff2638 = sub i64 %cusan_rawPtrInt2616, %cusan_alignedPtrInt2632, !dbg !1270
  %cusan_isInvalidLeft2639 = icmp slt i64 %cusan_accessOff2638, 8, !dbg !1270
  %cusan_isInvalid2640 = or i1 %cusan_isInvalid2637, %cusan_isInvalidLeft2639, !dbg !1270
  %cusan_isInvalidFinal2641 = or i1 %cusan_isInvalid2640, %cusan_isInvalidPtr2615, !dbg !1270
  %cusan_isInvalidOrEpoch2642 = or i1 %cusan_isInvalidFinal2641, %cusan_isEpochInvalidOrPtr2626, !dbg !1270
  br i1 %cusan_isInvalidOrEpoch2642, label %cusan_warn2643, label %mem.cont2644, !dbg !1270, !prof !1092

mem.cont2644:                                     ; preds = %cusan_warn2643, %mem.cont2613
  %158 = load float, ptr %cusan_rawPtr2617, align 4, !dbg !1270, !cusan_instrumented !317
  %159 = fmul contract float %149, %158, !dbg !1276
  %cusan_ptrInt2645 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr114 to i64, !dbg !1277
  %cusan_isInvalidPtr2646 = icmp uge i64 %cusan_ptrInt2645, -9223372036854775808, !dbg !1277
  %cusan_rawPtrInt2647 = and i64 %cusan_ptrInt2645, -1152640029630136321, !dbg !1277
  %cusan_rawPtr2648 = inttoptr i64 %cusan_rawPtrInt2647 to ptr, !dbg !1277
  %cusan_isLocalShifted2649 = lshr i64 %cusan_ptrInt2645, 48, !dbg !1277
  %cusan_isLocal2650 = and i64 %cusan_isLocalShifted2649, 1, !dbg !1277
  %cusan_dynOff2651 = mul i64 %cusan_isLocal2650, 8, !dbg !1277
  %cusan_dynOff2652 = add i64 %cusan_dynOff2651, 41, !dbg !1277
  %cusan_ptrEpoch2653 = lshr i64 %cusan_ptrInt2645, 54, !dbg !1277
  %cusan_ptrEpochCast2654 = trunc i64 %cusan_ptrEpoch2653 to i8, !dbg !1277
  %cusan_isEpochInvalid2655 = icmp ugt i8 %cusan_ptrEpochCast2654, %cusan_epochRem, !dbg !1277
  %cusan_isLocali12656 = trunc i64 %cusan_isLocal2650 to i1, !dbg !1277
  %cusan_isEpochInvalidOrPtr2657 = and i1 %cusan_isEpochInvalid2655, %cusan_isLocali12656, !dbg !1277
  %cusan_tagPart2658 = lshr i64 %cusan_ptrInt2645, %cusan_dynOff2652, !dbg !1277
  %cusan_tag2659 = and i64 %cusan_tagPart2658, 63, !dbg !1277
  %cusan_alignMask2660 = shl i64 8, %cusan_tag2659, !dbg !1277
  %cusan_alignMask2661 = sub i64 %cusan_alignMask2660, 1, !dbg !1277
  %cusan_alignMask2662 = xor i64 %cusan_alignMask2661, -1, !dbg !1277
  %cusan_alignedPtrInt2663 = and i64 %cusan_rawPtrInt2647, %cusan_alignMask2662, !dbg !1277
  %cusan_alignedPtr2664 = inttoptr i64 %cusan_alignedPtrInt2663 to ptr, !dbg !1277
  %cusan_exactSize2665 = load i64, ptr %cusan_alignedPtr2664, align 8, !dbg !1277
  %cusan_bound2666 = add i64 %cusan_rawPtrInt2647, 4, !dbg !1277
  %cusan_sizeBound2667 = add i64 %cusan_alignedPtrInt2663, %cusan_exactSize2665, !dbg !1277
  %cusan_isInvalid2668 = icmp ugt i64 %cusan_bound2666, %cusan_sizeBound2667, !dbg !1277
  %cusan_accessOff2669 = sub i64 %cusan_rawPtrInt2647, %cusan_alignedPtrInt2663, !dbg !1277
  %cusan_isInvalidLeft2670 = icmp slt i64 %cusan_accessOff2669, 8, !dbg !1277
  %cusan_isInvalid2671 = or i1 %cusan_isInvalid2668, %cusan_isInvalidLeft2670, !dbg !1277
  %cusan_isInvalidFinal2672 = or i1 %cusan_isInvalid2671, %cusan_isInvalidPtr2646, !dbg !1277
  %cusan_isInvalidOrEpoch2673 = or i1 %cusan_isInvalidFinal2672, %cusan_isEpochInvalidOrPtr2657, !dbg !1277
  br i1 %cusan_isInvalidOrEpoch2673, label %cusan_warn2674, label %mem.cont2675, !dbg !1277, !prof !1092

mem.cont2675:                                     ; preds = %cusan_warn2674, %mem.cont2644
  %160 = load float, ptr %cusan_rawPtr2648, align 4, !dbg !1277, !origUse0 !1190, !cusan_instrumented !317
  %161 = fadd contract float %160, %159, !dbg !1277
  %cusan_ptrInt2676 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr114 to i64, !dbg !1277
  %cusan_isInvalidPtr2677 = icmp uge i64 %cusan_ptrInt2676, -9223372036854775808, !dbg !1277
  %cusan_rawPtrInt2678 = and i64 %cusan_ptrInt2676, -1152640029630136321, !dbg !1277
  %cusan_rawPtr2679 = inttoptr i64 %cusan_rawPtrInt2678 to ptr, !dbg !1277
  %cusan_isLocalShifted2680 = lshr i64 %cusan_ptrInt2676, 48, !dbg !1277
  %cusan_isLocal2681 = and i64 %cusan_isLocalShifted2680, 1, !dbg !1277
  %cusan_dynOff2682 = mul i64 %cusan_isLocal2681, 8, !dbg !1277
  %cusan_dynOff2683 = add i64 %cusan_dynOff2682, 41, !dbg !1277
  %cusan_ptrEpoch2684 = lshr i64 %cusan_ptrInt2676, 54, !dbg !1277
  %cusan_ptrEpochCast2685 = trunc i64 %cusan_ptrEpoch2684 to i8, !dbg !1277
  %cusan_isEpochInvalid2686 = icmp ugt i8 %cusan_ptrEpochCast2685, %cusan_epochRem, !dbg !1277
  %cusan_isLocali12687 = trunc i64 %cusan_isLocal2681 to i1, !dbg !1277
  %cusan_isEpochInvalidOrPtr2688 = and i1 %cusan_isEpochInvalid2686, %cusan_isLocali12687, !dbg !1277
  %cusan_tagPart2689 = lshr i64 %cusan_ptrInt2676, %cusan_dynOff2683, !dbg !1277
  %cusan_tag2690 = and i64 %cusan_tagPart2689, 63, !dbg !1277
  %cusan_alignMask2691 = shl i64 8, %cusan_tag2690, !dbg !1277
  %cusan_alignMask2692 = sub i64 %cusan_alignMask2691, 1, !dbg !1277
  %cusan_alignMask2693 = xor i64 %cusan_alignMask2692, -1, !dbg !1277
  %cusan_alignedPtrInt2694 = and i64 %cusan_rawPtrInt2678, %cusan_alignMask2693, !dbg !1277
  %cusan_alignedPtr2695 = inttoptr i64 %cusan_alignedPtrInt2694 to ptr, !dbg !1277
  %cusan_exactSize2696 = load i64, ptr %cusan_alignedPtr2695, align 8, !dbg !1277
  %cusan_bound2697 = add i64 %cusan_rawPtrInt2678, 4, !dbg !1277
  %cusan_sizeBound2698 = add i64 %cusan_alignedPtrInt2694, %cusan_exactSize2696, !dbg !1277
  %cusan_isInvalid2699 = icmp ugt i64 %cusan_bound2697, %cusan_sizeBound2698, !dbg !1277
  %cusan_accessOff2700 = sub i64 %cusan_rawPtrInt2678, %cusan_alignedPtrInt2694, !dbg !1277
  %cusan_isInvalidLeft2701 = icmp slt i64 %cusan_accessOff2700, 8, !dbg !1277
  %cusan_isInvalid2702 = or i1 %cusan_isInvalid2699, %cusan_isInvalidLeft2701, !dbg !1277
  %cusan_isInvalidFinal2703 = or i1 %cusan_isInvalid2702, %cusan_isInvalidPtr2677, !dbg !1277
  %cusan_isInvalidOrEpoch2704 = or i1 %cusan_isInvalidFinal2703, %cusan_isEpochInvalidOrPtr2688, !dbg !1277
  br i1 %cusan_isInvalidOrEpoch2704, label %cusan_warn2705, label %mem.cont2706, !dbg !1277, !prof !1092

mem.cont2706:                                     ; preds = %cusan_warn2705, %mem.cont2675
  store float %161, ptr %cusan_rawPtr2679, align 4, !dbg !1277, !origUse1 !1190, !cusan_instrumented !317
  br label %162, !dbg !1278

162:                                              ; preds = %mem.cont2706
  %cusan_ptrInt2707 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr126 to i64, !dbg !1279
  %cusan_isInvalidPtr2708 = icmp uge i64 %cusan_ptrInt2707, -9223372036854775808, !dbg !1279
  %cusan_rawPtrInt2709 = and i64 %cusan_ptrInt2707, -1152640029630136321, !dbg !1279
  %cusan_rawPtr2710 = inttoptr i64 %cusan_rawPtrInt2709 to ptr, !dbg !1279
  %cusan_isLocalShifted2711 = lshr i64 %cusan_ptrInt2707, 48, !dbg !1279
  %cusan_isLocal2712 = and i64 %cusan_isLocalShifted2711, 1, !dbg !1279
  %cusan_dynOff2713 = mul i64 %cusan_isLocal2712, 8, !dbg !1279
  %cusan_dynOff2714 = add i64 %cusan_dynOff2713, 41, !dbg !1279
  %cusan_ptrEpoch2715 = lshr i64 %cusan_ptrInt2707, 54, !dbg !1279
  %cusan_ptrEpochCast2716 = trunc i64 %cusan_ptrEpoch2715 to i8, !dbg !1279
  %cusan_isEpochInvalid2717 = icmp ugt i8 %cusan_ptrEpochCast2716, %cusan_epochRem, !dbg !1279
  %cusan_isLocali12718 = trunc i64 %cusan_isLocal2712 to i1, !dbg !1279
  %cusan_isEpochInvalidOrPtr2719 = and i1 %cusan_isEpochInvalid2717, %cusan_isLocali12718, !dbg !1279
  %cusan_tagPart2720 = lshr i64 %cusan_ptrInt2707, %cusan_dynOff2714, !dbg !1279
  %cusan_tag2721 = and i64 %cusan_tagPart2720, 63, !dbg !1279
  %cusan_alignMask2722 = shl i64 8, %cusan_tag2721, !dbg !1279
  %cusan_alignMask2723 = sub i64 %cusan_alignMask2722, 1, !dbg !1279
  %cusan_alignMask2724 = xor i64 %cusan_alignMask2723, -1, !dbg !1279
  %cusan_alignedPtrInt2725 = and i64 %cusan_rawPtrInt2709, %cusan_alignMask2724, !dbg !1279
  %cusan_alignedPtr2726 = inttoptr i64 %cusan_alignedPtrInt2725 to ptr, !dbg !1279
  %cusan_exactSize2727 = load i64, ptr %cusan_alignedPtr2726, align 8, !dbg !1279
  %cusan_bound2728 = add i64 %cusan_rawPtrInt2709, 4, !dbg !1279
  %cusan_sizeBound2729 = add i64 %cusan_alignedPtrInt2725, %cusan_exactSize2727, !dbg !1279
  %cusan_isInvalid2730 = icmp ugt i64 %cusan_bound2728, %cusan_sizeBound2729, !dbg !1279
  %cusan_accessOff2731 = sub i64 %cusan_rawPtrInt2709, %cusan_alignedPtrInt2725, !dbg !1279
  %cusan_isInvalidLeft2732 = icmp slt i64 %cusan_accessOff2731, 8, !dbg !1279
  %cusan_isInvalid2733 = or i1 %cusan_isInvalid2730, %cusan_isInvalidLeft2732, !dbg !1279
  %cusan_isInvalidFinal2734 = or i1 %cusan_isInvalid2733, %cusan_isInvalidPtr2708, !dbg !1279
  %cusan_isInvalidOrEpoch2735 = or i1 %cusan_isInvalidFinal2734, %cusan_isEpochInvalidOrPtr2719, !dbg !1279
  br i1 %cusan_isInvalidOrEpoch2735, label %cusan_warn2736, label %mem.cont2737, !dbg !1279, !prof !1092

mem.cont2737:                                     ; preds = %cusan_warn2736, %162
  %163 = load i32, ptr %cusan_rawPtr2710, align 4, !dbg !1279, !origUse0 !1257, !cusan_instrumented !317
  %164 = add nsw i32 %163, 1, !dbg !1279
  %cusan_ptrInt2738 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr126 to i64, !dbg !1279
  %cusan_isInvalidPtr2739 = icmp uge i64 %cusan_ptrInt2738, -9223372036854775808, !dbg !1279
  %cusan_rawPtrInt2740 = and i64 %cusan_ptrInt2738, -1152640029630136321, !dbg !1279
  %cusan_rawPtr2741 = inttoptr i64 %cusan_rawPtrInt2740 to ptr, !dbg !1279
  %cusan_isLocalShifted2742 = lshr i64 %cusan_ptrInt2738, 48, !dbg !1279
  %cusan_isLocal2743 = and i64 %cusan_isLocalShifted2742, 1, !dbg !1279
  %cusan_dynOff2744 = mul i64 %cusan_isLocal2743, 8, !dbg !1279
  %cusan_dynOff2745 = add i64 %cusan_dynOff2744, 41, !dbg !1279
  %cusan_ptrEpoch2746 = lshr i64 %cusan_ptrInt2738, 54, !dbg !1279
  %cusan_ptrEpochCast2747 = trunc i64 %cusan_ptrEpoch2746 to i8, !dbg !1279
  %cusan_isEpochInvalid2748 = icmp ugt i8 %cusan_ptrEpochCast2747, %cusan_epochRem, !dbg !1279
  %cusan_isLocali12749 = trunc i64 %cusan_isLocal2743 to i1, !dbg !1279
  %cusan_isEpochInvalidOrPtr2750 = and i1 %cusan_isEpochInvalid2748, %cusan_isLocali12749, !dbg !1279
  %cusan_tagPart2751 = lshr i64 %cusan_ptrInt2738, %cusan_dynOff2745, !dbg !1279
  %cusan_tag2752 = and i64 %cusan_tagPart2751, 63, !dbg !1279
  %cusan_alignMask2753 = shl i64 8, %cusan_tag2752, !dbg !1279
  %cusan_alignMask2754 = sub i64 %cusan_alignMask2753, 1, !dbg !1279
  %cusan_alignMask2755 = xor i64 %cusan_alignMask2754, -1, !dbg !1279
  %cusan_alignedPtrInt2756 = and i64 %cusan_rawPtrInt2740, %cusan_alignMask2755, !dbg !1279
  %cusan_alignedPtr2757 = inttoptr i64 %cusan_alignedPtrInt2756 to ptr, !dbg !1279
  %cusan_exactSize2758 = load i64, ptr %cusan_alignedPtr2757, align 8, !dbg !1279
  %cusan_bound2759 = add i64 %cusan_rawPtrInt2740, 4, !dbg !1279
  %cusan_sizeBound2760 = add i64 %cusan_alignedPtrInt2756, %cusan_exactSize2758, !dbg !1279
  %cusan_isInvalid2761 = icmp ugt i64 %cusan_bound2759, %cusan_sizeBound2760, !dbg !1279
  %cusan_accessOff2762 = sub i64 %cusan_rawPtrInt2740, %cusan_alignedPtrInt2756, !dbg !1279
  %cusan_isInvalidLeft2763 = icmp slt i64 %cusan_accessOff2762, 8, !dbg !1279
  %cusan_isInvalid2764 = or i1 %cusan_isInvalid2761, %cusan_isInvalidLeft2763, !dbg !1279
  %cusan_isInvalidFinal2765 = or i1 %cusan_isInvalid2764, %cusan_isInvalidPtr2739, !dbg !1279
  %cusan_isInvalidOrEpoch2766 = or i1 %cusan_isInvalidFinal2765, %cusan_isEpochInvalidOrPtr2750, !dbg !1279
  br i1 %cusan_isInvalidOrEpoch2766, label %cusan_warn2767, label %mem.cont2768, !dbg !1279, !prof !1092

mem.cont2768:                                     ; preds = %cusan_warn2767, %mem.cont2737
  store i32 %164, ptr %cusan_rawPtr2741, align 4, !dbg !1279, !origUse1 !1257, !cusan_instrumented !317
  br label %134, !dbg !1280, !llvm.loop !1281

165:                                              ; preds = %mem.cont2358
  %cusan_ptrInt2769 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr12 to i64, !dbg !1283
  %cusan_isInvalidPtr2770 = icmp uge i64 %cusan_ptrInt2769, -9223372036854775808, !dbg !1283
  %cusan_rawPtrInt2771 = and i64 %cusan_ptrInt2769, -1152640029630136321, !dbg !1283
  %cusan_rawPtr2772 = inttoptr i64 %cusan_rawPtrInt2771 to ptr, !dbg !1283
  %cusan_isLocalShifted2773 = lshr i64 %cusan_ptrInt2769, 48, !dbg !1283
  %cusan_isLocal2774 = and i64 %cusan_isLocalShifted2773, 1, !dbg !1283
  %cusan_dynOff2775 = mul i64 %cusan_isLocal2774, 8, !dbg !1283
  %cusan_dynOff2776 = add i64 %cusan_dynOff2775, 41, !dbg !1283
  %cusan_ptrEpoch2777 = lshr i64 %cusan_ptrInt2769, 54, !dbg !1283
  %cusan_ptrEpochCast2778 = trunc i64 %cusan_ptrEpoch2777 to i8, !dbg !1283
  %cusan_isEpochInvalid2779 = icmp ugt i8 %cusan_ptrEpochCast2778, %cusan_epochRem, !dbg !1283
  %cusan_isLocali12780 = trunc i64 %cusan_isLocal2774 to i1, !dbg !1283
  %cusan_isEpochInvalidOrPtr2781 = and i1 %cusan_isEpochInvalid2779, %cusan_isLocali12780, !dbg !1283
  %cusan_tagPart2782 = lshr i64 %cusan_ptrInt2769, %cusan_dynOff2776, !dbg !1283
  %cusan_tag2783 = and i64 %cusan_tagPart2782, 63, !dbg !1283
  %cusan_alignMask2784 = shl i64 8, %cusan_tag2783, !dbg !1283
  %cusan_alignMask2785 = sub i64 %cusan_alignMask2784, 1, !dbg !1283
  %cusan_alignMask2786 = xor i64 %cusan_alignMask2785, -1, !dbg !1283
  %cusan_alignedPtrInt2787 = and i64 %cusan_rawPtrInt2771, %cusan_alignMask2786, !dbg !1283
  %cusan_alignedPtr2788 = inttoptr i64 %cusan_alignedPtrInt2787 to ptr, !dbg !1283
  %cusan_exactSize2789 = load i64, ptr %cusan_alignedPtr2788, align 8, !dbg !1283
  %cusan_bound2790 = add i64 %cusan_rawPtrInt2771, 8, !dbg !1283
  %cusan_sizeBound2791 = add i64 %cusan_alignedPtrInt2787, %cusan_exactSize2789, !dbg !1283
  %cusan_isInvalid2792 = icmp ugt i64 %cusan_bound2790, %cusan_sizeBound2791, !dbg !1283
  %cusan_accessOff2793 = sub i64 %cusan_rawPtrInt2771, %cusan_alignedPtrInt2787, !dbg !1283
  %cusan_isInvalidLeft2794 = icmp slt i64 %cusan_accessOff2793, 8, !dbg !1283
  %cusan_isInvalid2795 = or i1 %cusan_isInvalid2792, %cusan_isInvalidLeft2794, !dbg !1283
  %cusan_isInvalidFinal2796 = or i1 %cusan_isInvalid2795, %cusan_isInvalidPtr2770, !dbg !1283
  %cusan_isInvalidOrEpoch2797 = or i1 %cusan_isInvalidFinal2796, %cusan_isEpochInvalidOrPtr2781, !dbg !1283
  br i1 %cusan_isInvalidOrEpoch2797, label %cusan_warn2798, label %mem.cont2799, !dbg !1283, !prof !1092

mem.cont2799:                                     ; preds = %cusan_warn2798, %165
  %166 = load ptr, ptr %cusan_rawPtr2772, align 8, !dbg !1283, !origUse0 !1128, !cusan_instrumented !317
  %167 = getelementptr inbounds nuw float, ptr %166, i64 0, !dbg !1283
  %cusan_origPtrInt304 = ptrtoint ptr %166 to i64, !dbg !1283
  %cusan_gepPtrInt305 = ptrtoint ptr %167 to i64, !dbg !1283
  %cusan_isLocalShifted306 = lshr i64 %cusan_origPtrInt304, 48, !dbg !1283
  %cusan_isLocal307 = and i64 %cusan_isLocalShifted306, 1, !dbg !1283
  %cusan_dynOff308 = mul i64 %cusan_isLocal307, 8, !dbg !1283
  %cusan_dynOff309 = add i64 %cusan_dynOff308, 41, !dbg !1283
  %cusan_tagPart310 = lshr i64 %cusan_origPtrInt304, %cusan_dynOff309, !dbg !1283
  %cusan_tag311 = and i64 %cusan_tagPart310, 63, !dbg !1283
  %cusan_shiftBaseSize312 = add i64 %cusan_tag311, 3, !dbg !1283
  %cusan_leastBits313 = xor i64 %cusan_origPtrInt304, %cusan_gepPtrInt305, !dbg !1283
  %cusan_isInvalid314 = lshr i64 %cusan_leastBits313, %cusan_shiftBaseSize312, !dbg !1283
  %cusan_isInvalidCmp315 = icmp ugt i64 %cusan_isInvalid314, 0, !dbg !1283
  %cusan_isInvalidZExt316 = zext i1 %cusan_isInvalidCmp315 to i64, !dbg !1283
  %cusan_isInvalidShifted317 = shl i64 %cusan_isInvalidZExt316, 63, !dbg !1283
  %cusan_newGEPInt318 = or i64 %cusan_gepPtrInt305, %cusan_isInvalidShifted317, !dbg !1283
  %cusan_newGEP319 = inttoptr i64 %cusan_newGEPInt318 to ptr, !dbg !1283
  %cusan_ptrInt2800 = ptrtoint ptr %cusan_newGEP319 to i64, !dbg !1283
  %cusan_isInvalidPtr2801 = icmp uge i64 %cusan_ptrInt2800, -9223372036854775808, !dbg !1283
  %cusan_rawPtrInt2802 = and i64 %cusan_ptrInt2800, -1152640029630136321, !dbg !1283
  %cusan_rawPtr2803 = inttoptr i64 %cusan_rawPtrInt2802 to ptr, !dbg !1283
  %cusan_isLocalShifted2804 = lshr i64 %cusan_ptrInt2800, 48, !dbg !1283
  %cusan_isLocal2805 = and i64 %cusan_isLocalShifted2804, 1, !dbg !1283
  %cusan_dynOff2806 = mul i64 %cusan_isLocal2805, 8, !dbg !1283
  %cusan_dynOff2807 = add i64 %cusan_dynOff2806, 41, !dbg !1283
  %cusan_ptrEpoch2808 = lshr i64 %cusan_ptrInt2800, 54, !dbg !1283
  %cusan_ptrEpochCast2809 = trunc i64 %cusan_ptrEpoch2808 to i8, !dbg !1283
  %cusan_isEpochInvalid2810 = icmp ugt i8 %cusan_ptrEpochCast2809, %cusan_epochRem, !dbg !1283
  %cusan_isLocali12811 = trunc i64 %cusan_isLocal2805 to i1, !dbg !1283
  %cusan_isEpochInvalidOrPtr2812 = and i1 %cusan_isEpochInvalid2810, %cusan_isLocali12811, !dbg !1283
  %cusan_tagPart2813 = lshr i64 %cusan_ptrInt2800, %cusan_dynOff2807, !dbg !1283
  %cusan_tag2814 = and i64 %cusan_tagPart2813, 63, !dbg !1283
  %cusan_alignMask2815 = shl i64 8, %cusan_tag2814, !dbg !1283
  %cusan_alignMask2816 = sub i64 %cusan_alignMask2815, 1, !dbg !1283
  %cusan_alignMask2817 = xor i64 %cusan_alignMask2816, -1, !dbg !1283
  %cusan_alignedPtrInt2818 = and i64 %cusan_rawPtrInt2802, %cusan_alignMask2817, !dbg !1283
  %cusan_alignedPtr2819 = inttoptr i64 %cusan_alignedPtrInt2818 to ptr, !dbg !1283
  %cusan_exactSize2820 = load i64, ptr %cusan_alignedPtr2819, align 8, !dbg !1283
  %cusan_bound2821 = add i64 %cusan_rawPtrInt2802, 4, !dbg !1283
  %cusan_sizeBound2822 = add i64 %cusan_alignedPtrInt2818, %cusan_exactSize2820, !dbg !1283
  %cusan_isInvalid2823 = icmp ugt i64 %cusan_bound2821, %cusan_sizeBound2822, !dbg !1283
  %cusan_accessOff2824 = sub i64 %cusan_rawPtrInt2802, %cusan_alignedPtrInt2818, !dbg !1283
  %cusan_isInvalidLeft2825 = icmp slt i64 %cusan_accessOff2824, 8, !dbg !1283
  %cusan_isInvalid2826 = or i1 %cusan_isInvalid2823, %cusan_isInvalidLeft2825, !dbg !1283
  %cusan_isInvalidFinal2827 = or i1 %cusan_isInvalid2826, %cusan_isInvalidPtr2801, !dbg !1283
  %cusan_isInvalidOrEpoch2828 = or i1 %cusan_isInvalidFinal2827, %cusan_isEpochInvalidOrPtr2812, !dbg !1283
  br i1 %cusan_isInvalidOrEpoch2828, label %cusan_warn2829, label %mem.cont2830, !dbg !1283, !prof !1092

mem.cont2830:                                     ; preds = %cusan_warn2829, %mem.cont2799
  %168 = load float, ptr %cusan_rawPtr2803, align 4, !dbg !1283, !cusan_instrumented !317
  %cusan_ptrInt2831 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr24 to i64, !dbg !1284
  %cusan_isInvalidPtr2832 = icmp uge i64 %cusan_ptrInt2831, -9223372036854775808, !dbg !1284
  %cusan_rawPtrInt2833 = and i64 %cusan_ptrInt2831, -1152640029630136321, !dbg !1284
  %cusan_rawPtr2834 = inttoptr i64 %cusan_rawPtrInt2833 to ptr, !dbg !1284
  %cusan_isLocalShifted2835 = lshr i64 %cusan_ptrInt2831, 48, !dbg !1284
  %cusan_isLocal2836 = and i64 %cusan_isLocalShifted2835, 1, !dbg !1284
  %cusan_dynOff2837 = mul i64 %cusan_isLocal2836, 8, !dbg !1284
  %cusan_dynOff2838 = add i64 %cusan_dynOff2837, 41, !dbg !1284
  %cusan_ptrEpoch2839 = lshr i64 %cusan_ptrInt2831, 54, !dbg !1284
  %cusan_ptrEpochCast2840 = trunc i64 %cusan_ptrEpoch2839 to i8, !dbg !1284
  %cusan_isEpochInvalid2841 = icmp ugt i8 %cusan_ptrEpochCast2840, %cusan_epochRem, !dbg !1284
  %cusan_isLocali12842 = trunc i64 %cusan_isLocal2836 to i1, !dbg !1284
  %cusan_isEpochInvalidOrPtr2843 = and i1 %cusan_isEpochInvalid2841, %cusan_isLocali12842, !dbg !1284
  %cusan_tagPart2844 = lshr i64 %cusan_ptrInt2831, %cusan_dynOff2838, !dbg !1284
  %cusan_tag2845 = and i64 %cusan_tagPart2844, 63, !dbg !1284
  %cusan_alignMask2846 = shl i64 8, %cusan_tag2845, !dbg !1284
  %cusan_alignMask2847 = sub i64 %cusan_alignMask2846, 1, !dbg !1284
  %cusan_alignMask2848 = xor i64 %cusan_alignMask2847, -1, !dbg !1284
  %cusan_alignedPtrInt2849 = and i64 %cusan_rawPtrInt2833, %cusan_alignMask2848, !dbg !1284
  %cusan_alignedPtr2850 = inttoptr i64 %cusan_alignedPtrInt2849 to ptr, !dbg !1284
  %cusan_exactSize2851 = load i64, ptr %cusan_alignedPtr2850, align 8, !dbg !1284
  %cusan_bound2852 = add i64 %cusan_rawPtrInt2833, 8, !dbg !1284
  %cusan_sizeBound2853 = add i64 %cusan_alignedPtrInt2849, %cusan_exactSize2851, !dbg !1284
  %cusan_isInvalid2854 = icmp ugt i64 %cusan_bound2852, %cusan_sizeBound2853, !dbg !1284
  %cusan_accessOff2855 = sub i64 %cusan_rawPtrInt2833, %cusan_alignedPtrInt2849, !dbg !1284
  %cusan_isInvalidLeft2856 = icmp slt i64 %cusan_accessOff2855, 8, !dbg !1284
  %cusan_isInvalid2857 = or i1 %cusan_isInvalid2854, %cusan_isInvalidLeft2856, !dbg !1284
  %cusan_isInvalidFinal2858 = or i1 %cusan_isInvalid2857, %cusan_isInvalidPtr2832, !dbg !1284
  %cusan_isInvalidOrEpoch2859 = or i1 %cusan_isInvalidFinal2858, %cusan_isEpochInvalidOrPtr2843, !dbg !1284
  br i1 %cusan_isInvalidOrEpoch2859, label %cusan_warn2860, label %mem.cont2861, !dbg !1284, !prof !1092

mem.cont2861:                                     ; preds = %cusan_warn2860, %mem.cont2830
  %169 = load ptr, ptr %cusan_rawPtr2834, align 8, !dbg !1284, !origUse0 !1134, !cusan_instrumented !317
  %cusan_ptrInt2862 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1285
  %cusan_isInvalidPtr2863 = icmp uge i64 %cusan_ptrInt2862, -9223372036854775808, !dbg !1285
  %cusan_rawPtrInt2864 = and i64 %cusan_ptrInt2862, -1152640029630136321, !dbg !1285
  %cusan_rawPtr2865 = inttoptr i64 %cusan_rawPtrInt2864 to ptr, !dbg !1285
  %cusan_isLocalShifted2866 = lshr i64 %cusan_ptrInt2862, 48, !dbg !1285
  %cusan_isLocal2867 = and i64 %cusan_isLocalShifted2866, 1, !dbg !1285
  %cusan_dynOff2868 = mul i64 %cusan_isLocal2867, 8, !dbg !1285
  %cusan_dynOff2869 = add i64 %cusan_dynOff2868, 41, !dbg !1285
  %cusan_ptrEpoch2870 = lshr i64 %cusan_ptrInt2862, 54, !dbg !1285
  %cusan_ptrEpochCast2871 = trunc i64 %cusan_ptrEpoch2870 to i8, !dbg !1285
  %cusan_isEpochInvalid2872 = icmp ugt i8 %cusan_ptrEpochCast2871, %cusan_epochRem, !dbg !1285
  %cusan_isLocali12873 = trunc i64 %cusan_isLocal2867 to i1, !dbg !1285
  %cusan_isEpochInvalidOrPtr2874 = and i1 %cusan_isEpochInvalid2872, %cusan_isLocali12873, !dbg !1285
  %cusan_tagPart2875 = lshr i64 %cusan_ptrInt2862, %cusan_dynOff2869, !dbg !1285
  %cusan_tag2876 = and i64 %cusan_tagPart2875, 63, !dbg !1285
  %cusan_alignMask2877 = shl i64 8, %cusan_tag2876, !dbg !1285
  %cusan_alignMask2878 = sub i64 %cusan_alignMask2877, 1, !dbg !1285
  %cusan_alignMask2879 = xor i64 %cusan_alignMask2878, -1, !dbg !1285
  %cusan_alignedPtrInt2880 = and i64 %cusan_rawPtrInt2864, %cusan_alignMask2879, !dbg !1285
  %cusan_alignedPtr2881 = inttoptr i64 %cusan_alignedPtrInt2880 to ptr, !dbg !1285
  %cusan_exactSize2882 = load i64, ptr %cusan_alignedPtr2881, align 8, !dbg !1285
  %cusan_bound2883 = add i64 %cusan_rawPtrInt2864, 4, !dbg !1285
  %cusan_sizeBound2884 = add i64 %cusan_alignedPtrInt2880, %cusan_exactSize2882, !dbg !1285
  %cusan_isInvalid2885 = icmp ugt i64 %cusan_bound2883, %cusan_sizeBound2884, !dbg !1285
  %cusan_accessOff2886 = sub i64 %cusan_rawPtrInt2864, %cusan_alignedPtrInt2880, !dbg !1285
  %cusan_isInvalidLeft2887 = icmp slt i64 %cusan_accessOff2886, 8, !dbg !1285
  %cusan_isInvalid2888 = or i1 %cusan_isInvalid2885, %cusan_isInvalidLeft2887, !dbg !1285
  %cusan_isInvalidFinal2889 = or i1 %cusan_isInvalid2888, %cusan_isInvalidPtr2863, !dbg !1285
  %cusan_isInvalidOrEpoch2890 = or i1 %cusan_isInvalidFinal2889, %cusan_isEpochInvalidOrPtr2874, !dbg !1285
  br i1 %cusan_isInvalidOrEpoch2890, label %cusan_warn2891, label %mem.cont2892, !dbg !1285, !prof !1092

mem.cont2892:                                     ; preds = %cusan_warn2891, %mem.cont2861
  %170 = load i32, ptr %cusan_rawPtr2865, align 4, !dbg !1285, !origUse0 !1174, !cusan_instrumented !317
  %171 = sext i32 %170 to i64, !dbg !1284
  %172 = getelementptr inbounds float, ptr %169, i64 %171, !dbg !1284
  %cusan_origPtrInt320 = ptrtoint ptr %169 to i64, !dbg !1284
  %cusan_gepPtrInt321 = ptrtoint ptr %172 to i64, !dbg !1284
  %cusan_isLocalShifted322 = lshr i64 %cusan_origPtrInt320, 48, !dbg !1284
  %cusan_isLocal323 = and i64 %cusan_isLocalShifted322, 1, !dbg !1284
  %cusan_dynOff324 = mul i64 %cusan_isLocal323, 8, !dbg !1284
  %cusan_dynOff325 = add i64 %cusan_dynOff324, 41, !dbg !1284
  %cusan_tagPart326 = lshr i64 %cusan_origPtrInt320, %cusan_dynOff325, !dbg !1284
  %cusan_tag327 = and i64 %cusan_tagPart326, 63, !dbg !1284
  %cusan_shiftBaseSize328 = add i64 %cusan_tag327, 3, !dbg !1284
  %cusan_leastBits329 = xor i64 %cusan_origPtrInt320, %cusan_gepPtrInt321, !dbg !1284
  %cusan_isInvalid330 = lshr i64 %cusan_leastBits329, %cusan_shiftBaseSize328, !dbg !1284
  %cusan_isInvalidCmp331 = icmp ugt i64 %cusan_isInvalid330, 0, !dbg !1284
  %cusan_isInvalidZExt332 = zext i1 %cusan_isInvalidCmp331 to i64, !dbg !1284
  %cusan_isInvalidShifted333 = shl i64 %cusan_isInvalidZExt332, 63, !dbg !1284
  %cusan_newGEPInt334 = or i64 %cusan_gepPtrInt321, %cusan_isInvalidShifted333, !dbg !1284
  %cusan_newGEP335 = inttoptr i64 %cusan_newGEPInt334 to ptr, !dbg !1284
  %cusan_ptrInt2893 = ptrtoint ptr %cusan_newGEP335 to i64, !dbg !1284
  %cusan_isInvalidPtr2894 = icmp uge i64 %cusan_ptrInt2893, -9223372036854775808, !dbg !1284
  %cusan_rawPtrInt2895 = and i64 %cusan_ptrInt2893, -1152640029630136321, !dbg !1284
  %cusan_rawPtr2896 = inttoptr i64 %cusan_rawPtrInt2895 to ptr, !dbg !1284
  %cusan_isLocalShifted2897 = lshr i64 %cusan_ptrInt2893, 48, !dbg !1284
  %cusan_isLocal2898 = and i64 %cusan_isLocalShifted2897, 1, !dbg !1284
  %cusan_dynOff2899 = mul i64 %cusan_isLocal2898, 8, !dbg !1284
  %cusan_dynOff2900 = add i64 %cusan_dynOff2899, 41, !dbg !1284
  %cusan_ptrEpoch2901 = lshr i64 %cusan_ptrInt2893, 54, !dbg !1284
  %cusan_ptrEpochCast2902 = trunc i64 %cusan_ptrEpoch2901 to i8, !dbg !1284
  %cusan_isEpochInvalid2903 = icmp ugt i8 %cusan_ptrEpochCast2902, %cusan_epochRem, !dbg !1284
  %cusan_isLocali12904 = trunc i64 %cusan_isLocal2898 to i1, !dbg !1284
  %cusan_isEpochInvalidOrPtr2905 = and i1 %cusan_isEpochInvalid2903, %cusan_isLocali12904, !dbg !1284
  %cusan_tagPart2906 = lshr i64 %cusan_ptrInt2893, %cusan_dynOff2900, !dbg !1284
  %cusan_tag2907 = and i64 %cusan_tagPart2906, 63, !dbg !1284
  %cusan_alignMask2908 = shl i64 8, %cusan_tag2907, !dbg !1284
  %cusan_alignMask2909 = sub i64 %cusan_alignMask2908, 1, !dbg !1284
  %cusan_alignMask2910 = xor i64 %cusan_alignMask2909, -1, !dbg !1284
  %cusan_alignedPtrInt2911 = and i64 %cusan_rawPtrInt2895, %cusan_alignMask2910, !dbg !1284
  %cusan_alignedPtr2912 = inttoptr i64 %cusan_alignedPtrInt2911 to ptr, !dbg !1284
  %cusan_exactSize2913 = load i64, ptr %cusan_alignedPtr2912, align 8, !dbg !1284
  %cusan_bound2914 = add i64 %cusan_rawPtrInt2895, 4, !dbg !1284
  %cusan_sizeBound2915 = add i64 %cusan_alignedPtrInt2911, %cusan_exactSize2913, !dbg !1284
  %cusan_isInvalid2916 = icmp ugt i64 %cusan_bound2914, %cusan_sizeBound2915, !dbg !1284
  %cusan_accessOff2917 = sub i64 %cusan_rawPtrInt2895, %cusan_alignedPtrInt2911, !dbg !1284
  %cusan_isInvalidLeft2918 = icmp slt i64 %cusan_accessOff2917, 8, !dbg !1284
  %cusan_isInvalid2919 = or i1 %cusan_isInvalid2916, %cusan_isInvalidLeft2918, !dbg !1284
  %cusan_isInvalidFinal2920 = or i1 %cusan_isInvalid2919, %cusan_isInvalidPtr2894, !dbg !1284
  %cusan_isInvalidOrEpoch2921 = or i1 %cusan_isInvalidFinal2920, %cusan_isEpochInvalidOrPtr2905, !dbg !1284
  br i1 %cusan_isInvalidOrEpoch2921, label %cusan_warn2922, label %mem.cont2923, !dbg !1284, !prof !1092

mem.cont2923:                                     ; preds = %cusan_warn2922, %mem.cont2892
  %173 = load float, ptr %cusan_rawPtr2896, align 4, !dbg !1284, !cusan_instrumented !317
  %174 = fmul contract float %168, %173, !dbg !1286
  %cusan_ptrInt2924 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr114 to i64, !dbg !1287
  %cusan_isInvalidPtr2925 = icmp uge i64 %cusan_ptrInt2924, -9223372036854775808, !dbg !1287
  %cusan_rawPtrInt2926 = and i64 %cusan_ptrInt2924, -1152640029630136321, !dbg !1287
  %cusan_rawPtr2927 = inttoptr i64 %cusan_rawPtrInt2926 to ptr, !dbg !1287
  %cusan_isLocalShifted2928 = lshr i64 %cusan_ptrInt2924, 48, !dbg !1287
  %cusan_isLocal2929 = and i64 %cusan_isLocalShifted2928, 1, !dbg !1287
  %cusan_dynOff2930 = mul i64 %cusan_isLocal2929, 8, !dbg !1287
  %cusan_dynOff2931 = add i64 %cusan_dynOff2930, 41, !dbg !1287
  %cusan_ptrEpoch2932 = lshr i64 %cusan_ptrInt2924, 54, !dbg !1287
  %cusan_ptrEpochCast2933 = trunc i64 %cusan_ptrEpoch2932 to i8, !dbg !1287
  %cusan_isEpochInvalid2934 = icmp ugt i8 %cusan_ptrEpochCast2933, %cusan_epochRem, !dbg !1287
  %cusan_isLocali12935 = trunc i64 %cusan_isLocal2929 to i1, !dbg !1287
  %cusan_isEpochInvalidOrPtr2936 = and i1 %cusan_isEpochInvalid2934, %cusan_isLocali12935, !dbg !1287
  %cusan_tagPart2937 = lshr i64 %cusan_ptrInt2924, %cusan_dynOff2931, !dbg !1287
  %cusan_tag2938 = and i64 %cusan_tagPart2937, 63, !dbg !1287
  %cusan_alignMask2939 = shl i64 8, %cusan_tag2938, !dbg !1287
  %cusan_alignMask2940 = sub i64 %cusan_alignMask2939, 1, !dbg !1287
  %cusan_alignMask2941 = xor i64 %cusan_alignMask2940, -1, !dbg !1287
  %cusan_alignedPtrInt2942 = and i64 %cusan_rawPtrInt2926, %cusan_alignMask2941, !dbg !1287
  %cusan_alignedPtr2943 = inttoptr i64 %cusan_alignedPtrInt2942 to ptr, !dbg !1287
  %cusan_exactSize2944 = load i64, ptr %cusan_alignedPtr2943, align 8, !dbg !1287
  %cusan_bound2945 = add i64 %cusan_rawPtrInt2926, 4, !dbg !1287
  %cusan_sizeBound2946 = add i64 %cusan_alignedPtrInt2942, %cusan_exactSize2944, !dbg !1287
  %cusan_isInvalid2947 = icmp ugt i64 %cusan_bound2945, %cusan_sizeBound2946, !dbg !1287
  %cusan_accessOff2948 = sub i64 %cusan_rawPtrInt2926, %cusan_alignedPtrInt2942, !dbg !1287
  %cusan_isInvalidLeft2949 = icmp slt i64 %cusan_accessOff2948, 8, !dbg !1287
  %cusan_isInvalid2950 = or i1 %cusan_isInvalid2947, %cusan_isInvalidLeft2949, !dbg !1287
  %cusan_isInvalidFinal2951 = or i1 %cusan_isInvalid2950, %cusan_isInvalidPtr2925, !dbg !1287
  %cusan_isInvalidOrEpoch2952 = or i1 %cusan_isInvalidFinal2951, %cusan_isEpochInvalidOrPtr2936, !dbg !1287
  br i1 %cusan_isInvalidOrEpoch2952, label %cusan_warn2953, label %mem.cont2954, !dbg !1287, !prof !1092

mem.cont2954:                                     ; preds = %cusan_warn2953, %mem.cont2923
  %175 = load float, ptr %cusan_rawPtr2927, align 4, !dbg !1287, !origUse0 !1190, !cusan_instrumented !317
  %176 = fadd contract float %174, %175, !dbg !1288
  %cusan_ptrInt2955 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr42 to i64, !dbg !1289
  %cusan_isInvalidPtr2956 = icmp uge i64 %cusan_ptrInt2955, -9223372036854775808, !dbg !1289
  %cusan_rawPtrInt2957 = and i64 %cusan_ptrInt2955, -1152640029630136321, !dbg !1289
  %cusan_rawPtr2958 = inttoptr i64 %cusan_rawPtrInt2957 to ptr, !dbg !1289
  %cusan_isLocalShifted2959 = lshr i64 %cusan_ptrInt2955, 48, !dbg !1289
  %cusan_isLocal2960 = and i64 %cusan_isLocalShifted2959, 1, !dbg !1289
  %cusan_dynOff2961 = mul i64 %cusan_isLocal2960, 8, !dbg !1289
  %cusan_dynOff2962 = add i64 %cusan_dynOff2961, 41, !dbg !1289
  %cusan_ptrEpoch2963 = lshr i64 %cusan_ptrInt2955, 54, !dbg !1289
  %cusan_ptrEpochCast2964 = trunc i64 %cusan_ptrEpoch2963 to i8, !dbg !1289
  %cusan_isEpochInvalid2965 = icmp ugt i8 %cusan_ptrEpochCast2964, %cusan_epochRem, !dbg !1289
  %cusan_isLocali12966 = trunc i64 %cusan_isLocal2960 to i1, !dbg !1289
  %cusan_isEpochInvalidOrPtr2967 = and i1 %cusan_isEpochInvalid2965, %cusan_isLocali12966, !dbg !1289
  %cusan_tagPart2968 = lshr i64 %cusan_ptrInt2955, %cusan_dynOff2962, !dbg !1289
  %cusan_tag2969 = and i64 %cusan_tagPart2968, 63, !dbg !1289
  %cusan_alignMask2970 = shl i64 8, %cusan_tag2969, !dbg !1289
  %cusan_alignMask2971 = sub i64 %cusan_alignMask2970, 1, !dbg !1289
  %cusan_alignMask2972 = xor i64 %cusan_alignMask2971, -1, !dbg !1289
  %cusan_alignedPtrInt2973 = and i64 %cusan_rawPtrInt2957, %cusan_alignMask2972, !dbg !1289
  %cusan_alignedPtr2974 = inttoptr i64 %cusan_alignedPtrInt2973 to ptr, !dbg !1289
  %cusan_exactSize2975 = load i64, ptr %cusan_alignedPtr2974, align 8, !dbg !1289
  %cusan_bound2976 = add i64 %cusan_rawPtrInt2957, 8, !dbg !1289
  %cusan_sizeBound2977 = add i64 %cusan_alignedPtrInt2973, %cusan_exactSize2975, !dbg !1289
  %cusan_isInvalid2978 = icmp ugt i64 %cusan_bound2976, %cusan_sizeBound2977, !dbg !1289
  %cusan_accessOff2979 = sub i64 %cusan_rawPtrInt2957, %cusan_alignedPtrInt2973, !dbg !1289
  %cusan_isInvalidLeft2980 = icmp slt i64 %cusan_accessOff2979, 8, !dbg !1289
  %cusan_isInvalid2981 = or i1 %cusan_isInvalid2978, %cusan_isInvalidLeft2980, !dbg !1289
  %cusan_isInvalidFinal2982 = or i1 %cusan_isInvalid2981, %cusan_isInvalidPtr2956, !dbg !1289
  %cusan_isInvalidOrEpoch2983 = or i1 %cusan_isInvalidFinal2982, %cusan_isEpochInvalidOrPtr2967, !dbg !1289
  br i1 %cusan_isInvalidOrEpoch2983, label %cusan_warn2984, label %mem.cont2985, !dbg !1289, !prof !1092

mem.cont2985:                                     ; preds = %cusan_warn2984, %mem.cont2954
  %177 = load ptr, ptr %cusan_rawPtr2958, align 8, !dbg !1289, !origUse0 !1143, !cusan_instrumented !317
  %cusan_ptrInt2986 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1290
  %cusan_isInvalidPtr2987 = icmp uge i64 %cusan_ptrInt2986, -9223372036854775808, !dbg !1290
  %cusan_rawPtrInt2988 = and i64 %cusan_ptrInt2986, -1152640029630136321, !dbg !1290
  %cusan_rawPtr2989 = inttoptr i64 %cusan_rawPtrInt2988 to ptr, !dbg !1290
  %cusan_isLocalShifted2990 = lshr i64 %cusan_ptrInt2986, 48, !dbg !1290
  %cusan_isLocal2991 = and i64 %cusan_isLocalShifted2990, 1, !dbg !1290
  %cusan_dynOff2992 = mul i64 %cusan_isLocal2991, 8, !dbg !1290
  %cusan_dynOff2993 = add i64 %cusan_dynOff2992, 41, !dbg !1290
  %cusan_ptrEpoch2994 = lshr i64 %cusan_ptrInt2986, 54, !dbg !1290
  %cusan_ptrEpochCast2995 = trunc i64 %cusan_ptrEpoch2994 to i8, !dbg !1290
  %cusan_isEpochInvalid2996 = icmp ugt i8 %cusan_ptrEpochCast2995, %cusan_epochRem, !dbg !1290
  %cusan_isLocali12997 = trunc i64 %cusan_isLocal2991 to i1, !dbg !1290
  %cusan_isEpochInvalidOrPtr2998 = and i1 %cusan_isEpochInvalid2996, %cusan_isLocali12997, !dbg !1290
  %cusan_tagPart2999 = lshr i64 %cusan_ptrInt2986, %cusan_dynOff2993, !dbg !1290
  %cusan_tag3000 = and i64 %cusan_tagPart2999, 63, !dbg !1290
  %cusan_alignMask3001 = shl i64 8, %cusan_tag3000, !dbg !1290
  %cusan_alignMask3002 = sub i64 %cusan_alignMask3001, 1, !dbg !1290
  %cusan_alignMask3003 = xor i64 %cusan_alignMask3002, -1, !dbg !1290
  %cusan_alignedPtrInt3004 = and i64 %cusan_rawPtrInt2988, %cusan_alignMask3003, !dbg !1290
  %cusan_alignedPtr3005 = inttoptr i64 %cusan_alignedPtrInt3004 to ptr, !dbg !1290
  %cusan_exactSize3006 = load i64, ptr %cusan_alignedPtr3005, align 8, !dbg !1290
  %cusan_bound3007 = add i64 %cusan_rawPtrInt2988, 4, !dbg !1290
  %cusan_sizeBound3008 = add i64 %cusan_alignedPtrInt3004, %cusan_exactSize3006, !dbg !1290
  %cusan_isInvalid3009 = icmp ugt i64 %cusan_bound3007, %cusan_sizeBound3008, !dbg !1290
  %cusan_accessOff3010 = sub i64 %cusan_rawPtrInt2988, %cusan_alignedPtrInt3004, !dbg !1290
  %cusan_isInvalidLeft3011 = icmp slt i64 %cusan_accessOff3010, 8, !dbg !1290
  %cusan_isInvalid3012 = or i1 %cusan_isInvalid3009, %cusan_isInvalidLeft3011, !dbg !1290
  %cusan_isInvalidFinal3013 = or i1 %cusan_isInvalid3012, %cusan_isInvalidPtr2987, !dbg !1290
  %cusan_isInvalidOrEpoch3014 = or i1 %cusan_isInvalidFinal3013, %cusan_isEpochInvalidOrPtr2998, !dbg !1290
  br i1 %cusan_isInvalidOrEpoch3014, label %cusan_warn3015, label %mem.cont3016, !dbg !1290, !prof !1092

mem.cont3016:                                     ; preds = %cusan_warn3015, %mem.cont2985
  %178 = load i32, ptr %cusan_rawPtr2989, align 4, !dbg !1290, !origUse0 !1174, !cusan_instrumented !317
  %179 = sext i32 %178 to i64, !dbg !1289
  %180 = getelementptr inbounds float, ptr %177, i64 %179, !dbg !1289
  %cusan_origPtrInt336 = ptrtoint ptr %177 to i64, !dbg !1289
  %cusan_gepPtrInt337 = ptrtoint ptr %180 to i64, !dbg !1289
  %cusan_isLocalShifted338 = lshr i64 %cusan_origPtrInt336, 48, !dbg !1289
  %cusan_isLocal339 = and i64 %cusan_isLocalShifted338, 1, !dbg !1289
  %cusan_dynOff340 = mul i64 %cusan_isLocal339, 8, !dbg !1289
  %cusan_dynOff341 = add i64 %cusan_dynOff340, 41, !dbg !1289
  %cusan_tagPart342 = lshr i64 %cusan_origPtrInt336, %cusan_dynOff341, !dbg !1289
  %cusan_tag343 = and i64 %cusan_tagPart342, 63, !dbg !1289
  %cusan_shiftBaseSize344 = add i64 %cusan_tag343, 3, !dbg !1289
  %cusan_leastBits345 = xor i64 %cusan_origPtrInt336, %cusan_gepPtrInt337, !dbg !1289
  %cusan_isInvalid346 = lshr i64 %cusan_leastBits345, %cusan_shiftBaseSize344, !dbg !1289
  %cusan_isInvalidCmp347 = icmp ugt i64 %cusan_isInvalid346, 0, !dbg !1289
  %cusan_isInvalidZExt348 = zext i1 %cusan_isInvalidCmp347 to i64, !dbg !1289
  %cusan_isInvalidShifted349 = shl i64 %cusan_isInvalidZExt348, 63, !dbg !1289
  %cusan_newGEPInt350 = or i64 %cusan_gepPtrInt337, %cusan_isInvalidShifted349, !dbg !1289
  %cusan_newGEP351 = inttoptr i64 %cusan_newGEPInt350 to ptr, !dbg !1289
  %cusan_ptrInt3017 = ptrtoint ptr %cusan_newGEP351 to i64, !dbg !1289
  %cusan_isInvalidPtr3018 = icmp uge i64 %cusan_ptrInt3017, -9223372036854775808, !dbg !1289
  %cusan_rawPtrInt3019 = and i64 %cusan_ptrInt3017, -1152640029630136321, !dbg !1289
  %cusan_rawPtr3020 = inttoptr i64 %cusan_rawPtrInt3019 to ptr, !dbg !1289
  %cusan_isLocalShifted3021 = lshr i64 %cusan_ptrInt3017, 48, !dbg !1289
  %cusan_isLocal3022 = and i64 %cusan_isLocalShifted3021, 1, !dbg !1289
  %cusan_dynOff3023 = mul i64 %cusan_isLocal3022, 8, !dbg !1289
  %cusan_dynOff3024 = add i64 %cusan_dynOff3023, 41, !dbg !1289
  %cusan_ptrEpoch3025 = lshr i64 %cusan_ptrInt3017, 54, !dbg !1289
  %cusan_ptrEpochCast3026 = trunc i64 %cusan_ptrEpoch3025 to i8, !dbg !1289
  %cusan_isEpochInvalid3027 = icmp ugt i8 %cusan_ptrEpochCast3026, %cusan_epochRem, !dbg !1289
  %cusan_isLocali13028 = trunc i64 %cusan_isLocal3022 to i1, !dbg !1289
  %cusan_isEpochInvalidOrPtr3029 = and i1 %cusan_isEpochInvalid3027, %cusan_isLocali13028, !dbg !1289
  %cusan_tagPart3030 = lshr i64 %cusan_ptrInt3017, %cusan_dynOff3024, !dbg !1289
  %cusan_tag3031 = and i64 %cusan_tagPart3030, 63, !dbg !1289
  %cusan_alignMask3032 = shl i64 8, %cusan_tag3031, !dbg !1289
  %cusan_alignMask3033 = sub i64 %cusan_alignMask3032, 1, !dbg !1289
  %cusan_alignMask3034 = xor i64 %cusan_alignMask3033, -1, !dbg !1289
  %cusan_alignedPtrInt3035 = and i64 %cusan_rawPtrInt3019, %cusan_alignMask3034, !dbg !1289
  %cusan_alignedPtr3036 = inttoptr i64 %cusan_alignedPtrInt3035 to ptr, !dbg !1289
  %cusan_exactSize3037 = load i64, ptr %cusan_alignedPtr3036, align 8, !dbg !1289
  %cusan_bound3038 = add i64 %cusan_rawPtrInt3019, 4, !dbg !1289
  %cusan_sizeBound3039 = add i64 %cusan_alignedPtrInt3035, %cusan_exactSize3037, !dbg !1289
  %cusan_isInvalid3040 = icmp ugt i64 %cusan_bound3038, %cusan_sizeBound3039, !dbg !1289
  %cusan_accessOff3041 = sub i64 %cusan_rawPtrInt3019, %cusan_alignedPtrInt3035, !dbg !1289
  %cusan_isInvalidLeft3042 = icmp slt i64 %cusan_accessOff3041, 8, !dbg !1289
  %cusan_isInvalid3043 = or i1 %cusan_isInvalid3040, %cusan_isInvalidLeft3042, !dbg !1289
  %cusan_isInvalidFinal3044 = or i1 %cusan_isInvalid3043, %cusan_isInvalidPtr3018, !dbg !1289
  %cusan_isInvalidOrEpoch3045 = or i1 %cusan_isInvalidFinal3044, %cusan_isEpochInvalidOrPtr3029, !dbg !1289
  br i1 %cusan_isInvalidOrEpoch3045, label %cusan_warn3046, label %mem.cont3047, !dbg !1289, !prof !1092

mem.cont3047:                                     ; preds = %cusan_warn3046, %mem.cont3016
  %181 = load float, ptr %cusan_rawPtr3020, align 4, !dbg !1289, !cusan_instrumented !317
  %182 = fadd contract float %176, %181, !dbg !1291
  %cusan_ptrInt3048 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64
  %cusan_isInvalidPtr3049 = icmp uge i64 %cusan_ptrInt3048, -9223372036854775808
  %cusan_rawPtrInt3050 = and i64 %cusan_ptrInt3048, -1152640029630136321
  %cusan_rawPtr3051 = inttoptr i64 %cusan_rawPtrInt3050 to ptr
  %cusan_isLocalShifted3052 = lshr i64 %cusan_ptrInt3048, 48
  %cusan_isLocal3053 = and i64 %cusan_isLocalShifted3052, 1
  %cusan_dynOff3054 = mul i64 %cusan_isLocal3053, 8
  %cusan_dynOff3055 = add i64 %cusan_dynOff3054, 41
  %cusan_ptrEpoch3056 = lshr i64 %cusan_ptrInt3048, 54
  %cusan_ptrEpochCast3057 = trunc i64 %cusan_ptrEpoch3056 to i8
  %cusan_isEpochInvalid3058 = icmp ugt i8 %cusan_ptrEpochCast3057, %cusan_epochRem
  %cusan_isLocali13059 = trunc i64 %cusan_isLocal3053 to i1
  %cusan_isEpochInvalidOrPtr3060 = and i1 %cusan_isEpochInvalid3058, %cusan_isLocali13059
  %cusan_tagPart3061 = lshr i64 %cusan_ptrInt3048, %cusan_dynOff3055
  %cusan_tag3062 = and i64 %cusan_tagPart3061, 63
  %cusan_alignMask3063 = shl i64 8, %cusan_tag3062
  %cusan_alignMask3064 = sub i64 %cusan_alignMask3063, 1
  %cusan_alignMask3065 = xor i64 %cusan_alignMask3064, -1
  %cusan_alignedPtrInt3066 = and i64 %cusan_rawPtrInt3050, %cusan_alignMask3065
  %cusan_alignedPtr3067 = inttoptr i64 %cusan_alignedPtrInt3066 to ptr
  %cusan_exactSize3068 = load i64, ptr %cusan_alignedPtr3067, align 8
  %cusan_bound3069 = add i64 %cusan_rawPtrInt3050, 4
  %cusan_sizeBound3070 = add i64 %cusan_alignedPtrInt3066, %cusan_exactSize3068
  %cusan_isInvalid3071 = icmp ugt i64 %cusan_bound3069, %cusan_sizeBound3070
  %cusan_accessOff3072 = sub i64 %cusan_rawPtrInt3050, %cusan_alignedPtrInt3066
  %cusan_isInvalidLeft3073 = icmp slt i64 %cusan_accessOff3072, 8
  %cusan_isInvalid3074 = or i1 %cusan_isInvalid3071, %cusan_isInvalidLeft3073
  %cusan_isInvalidFinal3075 = or i1 %cusan_isInvalid3074, %cusan_isInvalidPtr3049
  %cusan_isInvalidOrEpoch3076 = or i1 %cusan_isInvalidFinal3075, %cusan_isEpochInvalidOrPtr3060
  br i1 %cusan_isInvalidOrEpoch3076, label %cusan_warn3077, label %mem.cont3078, !prof !1092

mem.cont3078:                                     ; preds = %cusan_warn3077, %mem.cont3047
  store float %182, ptr %cusan_rawPtr3051, align 4, !origUse1 !1292, !cusan_instrumented !317
    #dbg_declare(ptr %25, !1293, !DIExpression(), !1294)
  %cusan_ptrInt3079 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64, !dbg !1296
  %cusan_isInvalidPtr3080 = icmp uge i64 %cusan_ptrInt3079, -9223372036854775808, !dbg !1296
  %cusan_rawPtrInt3081 = and i64 %cusan_ptrInt3079, -1152640029630136321, !dbg !1296
  %cusan_rawPtr3082 = inttoptr i64 %cusan_rawPtrInt3081 to ptr, !dbg !1296
  %cusan_isLocalShifted3083 = lshr i64 %cusan_ptrInt3079, 48, !dbg !1296
  %cusan_isLocal3084 = and i64 %cusan_isLocalShifted3083, 1, !dbg !1296
  %cusan_dynOff3085 = mul i64 %cusan_isLocal3084, 8, !dbg !1296
  %cusan_dynOff3086 = add i64 %cusan_dynOff3085, 41, !dbg !1296
  %cusan_ptrEpoch3087 = lshr i64 %cusan_ptrInt3079, 54, !dbg !1296
  %cusan_ptrEpochCast3088 = trunc i64 %cusan_ptrEpoch3087 to i8, !dbg !1296
  %cusan_isEpochInvalid3089 = icmp ugt i8 %cusan_ptrEpochCast3088, %cusan_epochRem, !dbg !1296
  %cusan_isLocali13090 = trunc i64 %cusan_isLocal3084 to i1, !dbg !1296
  %cusan_isEpochInvalidOrPtr3091 = and i1 %cusan_isEpochInvalid3089, %cusan_isLocali13090, !dbg !1296
  %cusan_tagPart3092 = lshr i64 %cusan_ptrInt3079, %cusan_dynOff3086, !dbg !1296
  %cusan_tag3093 = and i64 %cusan_tagPart3092, 63, !dbg !1296
  %cusan_alignMask3094 = shl i64 8, %cusan_tag3093, !dbg !1296
  %cusan_alignMask3095 = sub i64 %cusan_alignMask3094, 1, !dbg !1296
  %cusan_alignMask3096 = xor i64 %cusan_alignMask3095, -1, !dbg !1296
  %cusan_alignedPtrInt3097 = and i64 %cusan_rawPtrInt3081, %cusan_alignMask3096, !dbg !1296
  %cusan_alignedPtr3098 = inttoptr i64 %cusan_alignedPtrInt3097 to ptr, !dbg !1296
  %cusan_exactSize3099 = load i64, ptr %cusan_alignedPtr3098, align 8, !dbg !1296
  %cusan_bound3100 = add i64 %cusan_rawPtrInt3081, 4, !dbg !1296
  %cusan_sizeBound3101 = add i64 %cusan_alignedPtrInt3097, %cusan_exactSize3099, !dbg !1296
  %cusan_isInvalid3102 = icmp ugt i64 %cusan_bound3100, %cusan_sizeBound3101, !dbg !1296
  %cusan_accessOff3103 = sub i64 %cusan_rawPtrInt3081, %cusan_alignedPtrInt3097, !dbg !1296
  %cusan_isInvalidLeft3104 = icmp slt i64 %cusan_accessOff3103, 8, !dbg !1296
  %cusan_isInvalid3105 = or i1 %cusan_isInvalid3102, %cusan_isInvalidLeft3104, !dbg !1296
  %cusan_isInvalidFinal3106 = or i1 %cusan_isInvalid3105, %cusan_isInvalidPtr3080, !dbg !1296
  %cusan_isInvalidOrEpoch3107 = or i1 %cusan_isInvalidFinal3106, %cusan_isEpochInvalidOrPtr3091, !dbg !1296
  br i1 %cusan_isInvalidOrEpoch3107, label %cusan_warn3108, label %mem.cont3109, !dbg !1296, !prof !1092

mem.cont3109:                                     ; preds = %cusan_warn3108, %mem.cont3078
  %183 = load float, ptr %cusan_rawPtr3082, align 4, !dbg !1296, !origUse0 !1292, !cusan_instrumented !317
  %cusan_ptrInt3110 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64
  %cusan_isInvalidPtr3111 = icmp uge i64 %cusan_ptrInt3110, -9223372036854775808
  %cusan_rawPtrInt3112 = and i64 %cusan_ptrInt3110, -1152640029630136321
  %cusan_rawPtr3113 = inttoptr i64 %cusan_rawPtrInt3112 to ptr
  %cusan_isLocalShifted3114 = lshr i64 %cusan_ptrInt3110, 48
  %cusan_isLocal3115 = and i64 %cusan_isLocalShifted3114, 1
  %cusan_dynOff3116 = mul i64 %cusan_isLocal3115, 8
  %cusan_dynOff3117 = add i64 %cusan_dynOff3116, 41
  %cusan_ptrEpoch3118 = lshr i64 %cusan_ptrInt3110, 54
  %cusan_ptrEpochCast3119 = trunc i64 %cusan_ptrEpoch3118 to i8
  %cusan_isEpochInvalid3120 = icmp ugt i8 %cusan_ptrEpochCast3119, %cusan_epochRem
  %cusan_isLocali13121 = trunc i64 %cusan_isLocal3115 to i1
  %cusan_isEpochInvalidOrPtr3122 = and i1 %cusan_isEpochInvalid3120, %cusan_isLocali13121
  %cusan_tagPart3123 = lshr i64 %cusan_ptrInt3110, %cusan_dynOff3117
  %cusan_tag3124 = and i64 %cusan_tagPart3123, 63
  %cusan_alignMask3125 = shl i64 8, %cusan_tag3124
  %cusan_alignMask3126 = sub i64 %cusan_alignMask3125, 1
  %cusan_alignMask3127 = xor i64 %cusan_alignMask3126, -1
  %cusan_alignedPtrInt3128 = and i64 %cusan_rawPtrInt3112, %cusan_alignMask3127
  %cusan_alignedPtr3129 = inttoptr i64 %cusan_alignedPtrInt3128 to ptr
  %cusan_exactSize3130 = load i64, ptr %cusan_alignedPtr3129, align 8
  %cusan_bound3131 = add i64 %cusan_rawPtrInt3112, 4
  %cusan_sizeBound3132 = add i64 %cusan_alignedPtrInt3128, %cusan_exactSize3130
  %cusan_isInvalid3133 = icmp ugt i64 %cusan_bound3131, %cusan_sizeBound3132
  %cusan_accessOff3134 = sub i64 %cusan_rawPtrInt3112, %cusan_alignedPtrInt3128
  %cusan_isInvalidLeft3135 = icmp slt i64 %cusan_accessOff3134, 8
  %cusan_isInvalid3136 = or i1 %cusan_isInvalid3133, %cusan_isInvalidLeft3135
  %cusan_isInvalidFinal3137 = or i1 %cusan_isInvalid3136, %cusan_isInvalidPtr3111
  %cusan_isInvalidOrEpoch3138 = or i1 %cusan_isInvalidFinal3137, %cusan_isEpochInvalidOrPtr3122
  br i1 %cusan_isInvalidOrEpoch3138, label %cusan_warn3139, label %mem.cont3140, !prof !1092

mem.cont3140:                                     ; preds = %cusan_warn3139, %mem.cont3109
  store float %183, ptr %cusan_rawPtr3113, align 4, !origUse1 !1297, !cusan_instrumented !317
    #dbg_declare(ptr %24, !1298, !DIExpression(), !1299)
  %cusan_ptrInt3141 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1301
  %cusan_isInvalidPtr3142 = icmp uge i64 %cusan_ptrInt3141, -9223372036854775808, !dbg !1301
  %cusan_rawPtrInt3143 = and i64 %cusan_ptrInt3141, -1152640029630136321, !dbg !1301
  %cusan_rawPtr3144 = inttoptr i64 %cusan_rawPtrInt3143 to ptr, !dbg !1301
  %cusan_isLocalShifted3145 = lshr i64 %cusan_ptrInt3141, 48, !dbg !1301
  %cusan_isLocal3146 = and i64 %cusan_isLocalShifted3145, 1, !dbg !1301
  %cusan_dynOff3147 = mul i64 %cusan_isLocal3146, 8, !dbg !1301
  %cusan_dynOff3148 = add i64 %cusan_dynOff3147, 41, !dbg !1301
  %cusan_ptrEpoch3149 = lshr i64 %cusan_ptrInt3141, 54, !dbg !1301
  %cusan_ptrEpochCast3150 = trunc i64 %cusan_ptrEpoch3149 to i8, !dbg !1301
  %cusan_isEpochInvalid3151 = icmp ugt i8 %cusan_ptrEpochCast3150, %cusan_epochRem, !dbg !1301
  %cusan_isLocali13152 = trunc i64 %cusan_isLocal3146 to i1, !dbg !1301
  %cusan_isEpochInvalidOrPtr3153 = and i1 %cusan_isEpochInvalid3151, %cusan_isLocali13152, !dbg !1301
  %cusan_tagPart3154 = lshr i64 %cusan_ptrInt3141, %cusan_dynOff3148, !dbg !1301
  %cusan_tag3155 = and i64 %cusan_tagPart3154, 63, !dbg !1301
  %cusan_alignMask3156 = shl i64 8, %cusan_tag3155, !dbg !1301
  %cusan_alignMask3157 = sub i64 %cusan_alignMask3156, 1, !dbg !1301
  %cusan_alignMask3158 = xor i64 %cusan_alignMask3157, -1, !dbg !1301
  %cusan_alignedPtrInt3159 = and i64 %cusan_rawPtrInt3143, %cusan_alignMask3158, !dbg !1301
  %cusan_alignedPtr3160 = inttoptr i64 %cusan_alignedPtrInt3159 to ptr, !dbg !1301
  %cusan_exactSize3161 = load i64, ptr %cusan_alignedPtr3160, align 8, !dbg !1301
  %cusan_bound3162 = add i64 %cusan_rawPtrInt3143, 4, !dbg !1301
  %cusan_sizeBound3163 = add i64 %cusan_alignedPtrInt3159, %cusan_exactSize3161, !dbg !1301
  %cusan_isInvalid3164 = icmp ugt i64 %cusan_bound3162, %cusan_sizeBound3163, !dbg !1301
  %cusan_accessOff3165 = sub i64 %cusan_rawPtrInt3143, %cusan_alignedPtrInt3159, !dbg !1301
  %cusan_isInvalidLeft3166 = icmp slt i64 %cusan_accessOff3165, 8, !dbg !1301
  %cusan_isInvalid3167 = or i1 %cusan_isInvalid3164, %cusan_isInvalidLeft3166, !dbg !1301
  %cusan_isInvalidFinal3168 = or i1 %cusan_isInvalid3167, %cusan_isInvalidPtr3142, !dbg !1301
  %cusan_isInvalidOrEpoch3169 = or i1 %cusan_isInvalidFinal3168, %cusan_isEpochInvalidOrPtr3153, !dbg !1301
  br i1 %cusan_isInvalidOrEpoch3169, label %cusan_warn3170, label %mem.cont3171, !dbg !1301, !prof !1092

mem.cont3171:                                     ; preds = %cusan_warn3170, %mem.cont3140
  %184 = load float, ptr %cusan_rawPtr3144, align 4, !dbg !1301, !origUse0 !1297, !cusan_instrumented !317
  %185 = call float @llvm.nvvm.fabs.f32(float %184), !dbg !1302
  %186 = fmul float %185, 0x4007154760000000, !dbg !1302
  %187 = call float @llvm.nvvm.ex2.approx.ftz.f(float %186) #8, !dbg !1302
  %188 = fadd float 1.000000e+00, %187, !dbg !1302
  %189 = call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %188) #10, !dbg !1302, !srcloc !1303
  %190 = call float @llvm.nvvm.fma.rn.f(float %189, float -2.000000e+00, float 1.000000e+00) #8, !dbg !1302
  %191 = fcmp oge float %185, 0x4022059680000000, !dbg !1302
  br i1 %191, label %192, label %193, !dbg !1302

192:                                              ; preds = %mem.cont3171
  br label %193, !dbg !1302

193:                                              ; preds = %192, %mem.cont3171
  %194 = phi float [ 1.000000e+00, %192 ], [ %190, %mem.cont3171 ], !dbg !1302
  %195 = bitcast float %194 to i32, !dbg !1302
  %196 = bitcast float %184 to i32, !dbg !1302
  %197 = and i32 %196, -2147483648, !dbg !1302
  %198 = or i32 %195, %197, !dbg !1302
  %199 = bitcast i32 %198 to float, !dbg !1302
  %200 = fmul float %184, %184, !dbg !1302
  %201 = call float @llvm.nvvm.fma.rn.f(float 0x3F901E1040000000, float %200, float 0xBFAAC795C0000000) #8, !dbg !1302
  %202 = call float @llvm.nvvm.fma.rn.f(float %201, float %200, float 0x3FC10B2820000000) #8, !dbg !1302
  %203 = call float @llvm.nvvm.fma.rn.f(float %202, float %200, float 0xBFD5553DA0000000) #8, !dbg !1302
  %204 = call float @llvm.nvvm.fma.rn.f(float %203, float %200, float 0.000000e+00) #8, !dbg !1302
  %205 = call float @llvm.nvvm.fma.rn.f(float %204, float %184, float %184) #8, !dbg !1302
  %206 = fcmp oge float %185, 0x3FE3333340000000, !dbg !1302
  br i1 %206, label %207, label %208, !dbg !1302

207:                                              ; preds = %193
  br label %209, !dbg !1302

208:                                              ; preds = %193
  br label %209, !dbg !1302

209:                                              ; preds = %208, %207
  %210 = phi float [ %199, %207 ], [ %205, %208 ], !dbg !1302
  %cusan_ptrInt3172 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr90 to i64, !dbg !1304
  %cusan_isInvalidPtr3173 = icmp uge i64 %cusan_ptrInt3172, -9223372036854775808, !dbg !1304
  %cusan_rawPtrInt3174 = and i64 %cusan_ptrInt3172, -1152640029630136321, !dbg !1304
  %cusan_rawPtr3175 = inttoptr i64 %cusan_rawPtrInt3174 to ptr, !dbg !1304
  %cusan_isLocalShifted3176 = lshr i64 %cusan_ptrInt3172, 48, !dbg !1304
  %cusan_isLocal3177 = and i64 %cusan_isLocalShifted3176, 1, !dbg !1304
  %cusan_dynOff3178 = mul i64 %cusan_isLocal3177, 8, !dbg !1304
  %cusan_dynOff3179 = add i64 %cusan_dynOff3178, 41, !dbg !1304
  %cusan_ptrEpoch3180 = lshr i64 %cusan_ptrInt3172, 54, !dbg !1304
  %cusan_ptrEpochCast3181 = trunc i64 %cusan_ptrEpoch3180 to i8, !dbg !1304
  %cusan_isEpochInvalid3182 = icmp ugt i8 %cusan_ptrEpochCast3181, %cusan_epochRem, !dbg !1304
  %cusan_isLocali13183 = trunc i64 %cusan_isLocal3177 to i1, !dbg !1304
  %cusan_isEpochInvalidOrPtr3184 = and i1 %cusan_isEpochInvalid3182, %cusan_isLocali13183, !dbg !1304
  %cusan_tagPart3185 = lshr i64 %cusan_ptrInt3172, %cusan_dynOff3179, !dbg !1304
  %cusan_tag3186 = and i64 %cusan_tagPart3185, 63, !dbg !1304
  %cusan_alignMask3187 = shl i64 8, %cusan_tag3186, !dbg !1304
  %cusan_alignMask3188 = sub i64 %cusan_alignMask3187, 1, !dbg !1304
  %cusan_alignMask3189 = xor i64 %cusan_alignMask3188, -1, !dbg !1304
  %cusan_alignedPtrInt3190 = and i64 %cusan_rawPtrInt3174, %cusan_alignMask3189, !dbg !1304
  %cusan_alignedPtr3191 = inttoptr i64 %cusan_alignedPtrInt3190 to ptr, !dbg !1304
  %cusan_exactSize3192 = load i64, ptr %cusan_alignedPtr3191, align 8, !dbg !1304
  %cusan_bound3193 = add i64 %cusan_rawPtrInt3174, 4, !dbg !1304
  %cusan_sizeBound3194 = add i64 %cusan_alignedPtrInt3190, %cusan_exactSize3192, !dbg !1304
  %cusan_isInvalid3195 = icmp ugt i64 %cusan_bound3193, %cusan_sizeBound3194, !dbg !1304
  %cusan_accessOff3196 = sub i64 %cusan_rawPtrInt3174, %cusan_alignedPtrInt3190, !dbg !1304
  %cusan_isInvalidLeft3197 = icmp slt i64 %cusan_accessOff3196, 8, !dbg !1304
  %cusan_isInvalid3198 = or i1 %cusan_isInvalid3195, %cusan_isInvalidLeft3197, !dbg !1304
  %cusan_isInvalidFinal3199 = or i1 %cusan_isInvalid3198, %cusan_isInvalidPtr3173, !dbg !1304
  %cusan_isInvalidOrEpoch3200 = or i1 %cusan_isInvalidFinal3199, %cusan_isEpochInvalidOrPtr3184, !dbg !1304
  br i1 %cusan_isInvalidOrEpoch3200, label %cusan_warn3201, label %mem.cont3202, !dbg !1304, !prof !1092

mem.cont3202:                                     ; preds = %cusan_warn3201, %209
  store float %210, ptr %cusan_rawPtr3175, align 4, !dbg !1304, !origUse1 !1305, !cusan_instrumented !317
  %cusan_ptrInt3203 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr84 to i64, !dbg !1306
  %cusan_isInvalidPtr3204 = icmp uge i64 %cusan_ptrInt3203, -9223372036854775808, !dbg !1306
  %cusan_rawPtrInt3205 = and i64 %cusan_ptrInt3203, -1152640029630136321, !dbg !1306
  %cusan_rawPtr3206 = inttoptr i64 %cusan_rawPtrInt3205 to ptr, !dbg !1306
  %cusan_isLocalShifted3207 = lshr i64 %cusan_ptrInt3203, 48, !dbg !1306
  %cusan_isLocal3208 = and i64 %cusan_isLocalShifted3207, 1, !dbg !1306
  %cusan_dynOff3209 = mul i64 %cusan_isLocal3208, 8, !dbg !1306
  %cusan_dynOff3210 = add i64 %cusan_dynOff3209, 41, !dbg !1306
  %cusan_ptrEpoch3211 = lshr i64 %cusan_ptrInt3203, 54, !dbg !1306
  %cusan_ptrEpochCast3212 = trunc i64 %cusan_ptrEpoch3211 to i8, !dbg !1306
  %cusan_isEpochInvalid3213 = icmp ugt i8 %cusan_ptrEpochCast3212, %cusan_epochRem, !dbg !1306
  %cusan_isLocali13214 = trunc i64 %cusan_isLocal3208 to i1, !dbg !1306
  %cusan_isEpochInvalidOrPtr3215 = and i1 %cusan_isEpochInvalid3213, %cusan_isLocali13214, !dbg !1306
  %cusan_tagPart3216 = lshr i64 %cusan_ptrInt3203, %cusan_dynOff3210, !dbg !1306
  %cusan_tag3217 = and i64 %cusan_tagPart3216, 63, !dbg !1306
  %cusan_alignMask3218 = shl i64 8, %cusan_tag3217, !dbg !1306
  %cusan_alignMask3219 = sub i64 %cusan_alignMask3218, 1, !dbg !1306
  %cusan_alignMask3220 = xor i64 %cusan_alignMask3219, -1, !dbg !1306
  %cusan_alignedPtrInt3221 = and i64 %cusan_rawPtrInt3205, %cusan_alignMask3220, !dbg !1306
  %cusan_alignedPtr3222 = inttoptr i64 %cusan_alignedPtrInt3221 to ptr, !dbg !1306
  %cusan_exactSize3223 = load i64, ptr %cusan_alignedPtr3222, align 8, !dbg !1306
  %cusan_bound3224 = add i64 %cusan_rawPtrInt3205, 4, !dbg !1306
  %cusan_sizeBound3225 = add i64 %cusan_alignedPtrInt3221, %cusan_exactSize3223, !dbg !1306
  %cusan_isInvalid3226 = icmp ugt i64 %cusan_bound3224, %cusan_sizeBound3225, !dbg !1306
  %cusan_accessOff3227 = sub i64 %cusan_rawPtrInt3205, %cusan_alignedPtrInt3221, !dbg !1306
  %cusan_isInvalidLeft3228 = icmp slt i64 %cusan_accessOff3227, 8, !dbg !1306
  %cusan_isInvalid3229 = or i1 %cusan_isInvalid3226, %cusan_isInvalidLeft3228, !dbg !1306
  %cusan_isInvalidFinal3230 = or i1 %cusan_isInvalid3229, %cusan_isInvalidPtr3204, !dbg !1306
  %cusan_isInvalidOrEpoch3231 = or i1 %cusan_isInvalidFinal3230, %cusan_isEpochInvalidOrPtr3215, !dbg !1306
  br i1 %cusan_isInvalidOrEpoch3231, label %cusan_warn3232, label %mem.cont3233, !dbg !1306, !prof !1092

mem.cont3233:                                     ; preds = %cusan_warn3232, %mem.cont3202
  %211 = load float, ptr %cusan_rawPtr3206, align 4, !dbg !1306, !origUse0 !1239, !cusan_instrumented !317
  %212 = fsub contract float 1.000000e+00, %211, !dbg !1307
  %cusan_ptrInt3234 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr18 to i64, !dbg !1308
  %cusan_isInvalidPtr3235 = icmp uge i64 %cusan_ptrInt3234, -9223372036854775808, !dbg !1308
  %cusan_rawPtrInt3236 = and i64 %cusan_ptrInt3234, -1152640029630136321, !dbg !1308
  %cusan_rawPtr3237 = inttoptr i64 %cusan_rawPtrInt3236 to ptr, !dbg !1308
  %cusan_isLocalShifted3238 = lshr i64 %cusan_ptrInt3234, 48, !dbg !1308
  %cusan_isLocal3239 = and i64 %cusan_isLocalShifted3238, 1, !dbg !1308
  %cusan_dynOff3240 = mul i64 %cusan_isLocal3239, 8, !dbg !1308
  %cusan_dynOff3241 = add i64 %cusan_dynOff3240, 41, !dbg !1308
  %cusan_ptrEpoch3242 = lshr i64 %cusan_ptrInt3234, 54, !dbg !1308
  %cusan_ptrEpochCast3243 = trunc i64 %cusan_ptrEpoch3242 to i8, !dbg !1308
  %cusan_isEpochInvalid3244 = icmp ugt i8 %cusan_ptrEpochCast3243, %cusan_epochRem, !dbg !1308
  %cusan_isLocali13245 = trunc i64 %cusan_isLocal3239 to i1, !dbg !1308
  %cusan_isEpochInvalidOrPtr3246 = and i1 %cusan_isEpochInvalid3244, %cusan_isLocali13245, !dbg !1308
  %cusan_tagPart3247 = lshr i64 %cusan_ptrInt3234, %cusan_dynOff3241, !dbg !1308
  %cusan_tag3248 = and i64 %cusan_tagPart3247, 63, !dbg !1308
  %cusan_alignMask3249 = shl i64 8, %cusan_tag3248, !dbg !1308
  %cusan_alignMask3250 = sub i64 %cusan_alignMask3249, 1, !dbg !1308
  %cusan_alignMask3251 = xor i64 %cusan_alignMask3250, -1, !dbg !1308
  %cusan_alignedPtrInt3252 = and i64 %cusan_rawPtrInt3236, %cusan_alignMask3251, !dbg !1308
  %cusan_alignedPtr3253 = inttoptr i64 %cusan_alignedPtrInt3252 to ptr, !dbg !1308
  %cusan_exactSize3254 = load i64, ptr %cusan_alignedPtr3253, align 8, !dbg !1308
  %cusan_bound3255 = add i64 %cusan_rawPtrInt3236, 8, !dbg !1308
  %cusan_sizeBound3256 = add i64 %cusan_alignedPtrInt3252, %cusan_exactSize3254, !dbg !1308
  %cusan_isInvalid3257 = icmp ugt i64 %cusan_bound3255, %cusan_sizeBound3256, !dbg !1308
  %cusan_accessOff3258 = sub i64 %cusan_rawPtrInt3236, %cusan_alignedPtrInt3252, !dbg !1308
  %cusan_isInvalidLeft3259 = icmp slt i64 %cusan_accessOff3258, 8, !dbg !1308
  %cusan_isInvalid3260 = or i1 %cusan_isInvalid3257, %cusan_isInvalidLeft3259, !dbg !1308
  %cusan_isInvalidFinal3261 = or i1 %cusan_isInvalid3260, %cusan_isInvalidPtr3235, !dbg !1308
  %cusan_isInvalidOrEpoch3262 = or i1 %cusan_isInvalidFinal3261, %cusan_isEpochInvalidOrPtr3246, !dbg !1308
  br i1 %cusan_isInvalidOrEpoch3262, label %cusan_warn3263, label %mem.cont3264, !dbg !1308, !prof !1092

mem.cont3264:                                     ; preds = %cusan_warn3263, %mem.cont3233
  %213 = load ptr, ptr %cusan_rawPtr3237, align 8, !dbg !1308, !origUse0 !1131, !cusan_instrumented !317
  %cusan_ptrInt3265 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1309
  %cusan_isInvalidPtr3266 = icmp uge i64 %cusan_ptrInt3265, -9223372036854775808, !dbg !1309
  %cusan_rawPtrInt3267 = and i64 %cusan_ptrInt3265, -1152640029630136321, !dbg !1309
  %cusan_rawPtr3268 = inttoptr i64 %cusan_rawPtrInt3267 to ptr, !dbg !1309
  %cusan_isLocalShifted3269 = lshr i64 %cusan_ptrInt3265, 48, !dbg !1309
  %cusan_isLocal3270 = and i64 %cusan_isLocalShifted3269, 1, !dbg !1309
  %cusan_dynOff3271 = mul i64 %cusan_isLocal3270, 8, !dbg !1309
  %cusan_dynOff3272 = add i64 %cusan_dynOff3271, 41, !dbg !1309
  %cusan_ptrEpoch3273 = lshr i64 %cusan_ptrInt3265, 54, !dbg !1309
  %cusan_ptrEpochCast3274 = trunc i64 %cusan_ptrEpoch3273 to i8, !dbg !1309
  %cusan_isEpochInvalid3275 = icmp ugt i8 %cusan_ptrEpochCast3274, %cusan_epochRem, !dbg !1309
  %cusan_isLocali13276 = trunc i64 %cusan_isLocal3270 to i1, !dbg !1309
  %cusan_isEpochInvalidOrPtr3277 = and i1 %cusan_isEpochInvalid3275, %cusan_isLocali13276, !dbg !1309
  %cusan_tagPart3278 = lshr i64 %cusan_ptrInt3265, %cusan_dynOff3272, !dbg !1309
  %cusan_tag3279 = and i64 %cusan_tagPart3278, 63, !dbg !1309
  %cusan_alignMask3280 = shl i64 8, %cusan_tag3279, !dbg !1309
  %cusan_alignMask3281 = sub i64 %cusan_alignMask3280, 1, !dbg !1309
  %cusan_alignMask3282 = xor i64 %cusan_alignMask3281, -1, !dbg !1309
  %cusan_alignedPtrInt3283 = and i64 %cusan_rawPtrInt3267, %cusan_alignMask3282, !dbg !1309
  %cusan_alignedPtr3284 = inttoptr i64 %cusan_alignedPtrInt3283 to ptr, !dbg !1309
  %cusan_exactSize3285 = load i64, ptr %cusan_alignedPtr3284, align 8, !dbg !1309
  %cusan_bound3286 = add i64 %cusan_rawPtrInt3267, 4, !dbg !1309
  %cusan_sizeBound3287 = add i64 %cusan_alignedPtrInt3283, %cusan_exactSize3285, !dbg !1309
  %cusan_isInvalid3288 = icmp ugt i64 %cusan_bound3286, %cusan_sizeBound3287, !dbg !1309
  %cusan_accessOff3289 = sub i64 %cusan_rawPtrInt3267, %cusan_alignedPtrInt3283, !dbg !1309
  %cusan_isInvalidLeft3290 = icmp slt i64 %cusan_accessOff3289, 8, !dbg !1309
  %cusan_isInvalid3291 = or i1 %cusan_isInvalid3288, %cusan_isInvalidLeft3290, !dbg !1309
  %cusan_isInvalidFinal3292 = or i1 %cusan_isInvalid3291, %cusan_isInvalidPtr3266, !dbg !1309
  %cusan_isInvalidOrEpoch3293 = or i1 %cusan_isInvalidFinal3292, %cusan_isEpochInvalidOrPtr3277, !dbg !1309
  br i1 %cusan_isInvalidOrEpoch3293, label %cusan_warn3294, label %mem.cont3295, !dbg !1309, !prof !1092

mem.cont3295:                                     ; preds = %cusan_warn3294, %mem.cont3264
  %214 = load i32, ptr %cusan_rawPtr3268, align 4, !dbg !1309, !origUse0 !1174, !cusan_instrumented !317
  %215 = sext i32 %214 to i64, !dbg !1308
  %216 = getelementptr inbounds float, ptr %213, i64 %215, !dbg !1308
  %cusan_origPtrInt352 = ptrtoint ptr %213 to i64, !dbg !1308
  %cusan_gepPtrInt353 = ptrtoint ptr %216 to i64, !dbg !1308
  %cusan_isLocalShifted354 = lshr i64 %cusan_origPtrInt352, 48, !dbg !1308
  %cusan_isLocal355 = and i64 %cusan_isLocalShifted354, 1, !dbg !1308
  %cusan_dynOff356 = mul i64 %cusan_isLocal355, 8, !dbg !1308
  %cusan_dynOff357 = add i64 %cusan_dynOff356, 41, !dbg !1308
  %cusan_tagPart358 = lshr i64 %cusan_origPtrInt352, %cusan_dynOff357, !dbg !1308
  %cusan_tag359 = and i64 %cusan_tagPart358, 63, !dbg !1308
  %cusan_shiftBaseSize360 = add i64 %cusan_tag359, 3, !dbg !1308
  %cusan_leastBits361 = xor i64 %cusan_origPtrInt352, %cusan_gepPtrInt353, !dbg !1308
  %cusan_isInvalid362 = lshr i64 %cusan_leastBits361, %cusan_shiftBaseSize360, !dbg !1308
  %cusan_isInvalidCmp363 = icmp ugt i64 %cusan_isInvalid362, 0, !dbg !1308
  %cusan_isInvalidZExt364 = zext i1 %cusan_isInvalidCmp363 to i64, !dbg !1308
  %cusan_isInvalidShifted365 = shl i64 %cusan_isInvalidZExt364, 63, !dbg !1308
  %cusan_newGEPInt366 = or i64 %cusan_gepPtrInt353, %cusan_isInvalidShifted365, !dbg !1308
  %cusan_newGEP367 = inttoptr i64 %cusan_newGEPInt366 to ptr, !dbg !1308
  %cusan_ptrInt3296 = ptrtoint ptr %cusan_newGEP367 to i64, !dbg !1308
  %cusan_isInvalidPtr3297 = icmp uge i64 %cusan_ptrInt3296, -9223372036854775808, !dbg !1308
  %cusan_rawPtrInt3298 = and i64 %cusan_ptrInt3296, -1152640029630136321, !dbg !1308
  %cusan_rawPtr3299 = inttoptr i64 %cusan_rawPtrInt3298 to ptr, !dbg !1308
  %cusan_isLocalShifted3300 = lshr i64 %cusan_ptrInt3296, 48, !dbg !1308
  %cusan_isLocal3301 = and i64 %cusan_isLocalShifted3300, 1, !dbg !1308
  %cusan_dynOff3302 = mul i64 %cusan_isLocal3301, 8, !dbg !1308
  %cusan_dynOff3303 = add i64 %cusan_dynOff3302, 41, !dbg !1308
  %cusan_ptrEpoch3304 = lshr i64 %cusan_ptrInt3296, 54, !dbg !1308
  %cusan_ptrEpochCast3305 = trunc i64 %cusan_ptrEpoch3304 to i8, !dbg !1308
  %cusan_isEpochInvalid3306 = icmp ugt i8 %cusan_ptrEpochCast3305, %cusan_epochRem, !dbg !1308
  %cusan_isLocali13307 = trunc i64 %cusan_isLocal3301 to i1, !dbg !1308
  %cusan_isEpochInvalidOrPtr3308 = and i1 %cusan_isEpochInvalid3306, %cusan_isLocali13307, !dbg !1308
  %cusan_tagPart3309 = lshr i64 %cusan_ptrInt3296, %cusan_dynOff3303, !dbg !1308
  %cusan_tag3310 = and i64 %cusan_tagPart3309, 63, !dbg !1308
  %cusan_alignMask3311 = shl i64 8, %cusan_tag3310, !dbg !1308
  %cusan_alignMask3312 = sub i64 %cusan_alignMask3311, 1, !dbg !1308
  %cusan_alignMask3313 = xor i64 %cusan_alignMask3312, -1, !dbg !1308
  %cusan_alignedPtrInt3314 = and i64 %cusan_rawPtrInt3298, %cusan_alignMask3313, !dbg !1308
  %cusan_alignedPtr3315 = inttoptr i64 %cusan_alignedPtrInt3314 to ptr, !dbg !1308
  %cusan_exactSize3316 = load i64, ptr %cusan_alignedPtr3315, align 8, !dbg !1308
  %cusan_bound3317 = add i64 %cusan_rawPtrInt3298, 4, !dbg !1308
  %cusan_sizeBound3318 = add i64 %cusan_alignedPtrInt3314, %cusan_exactSize3316, !dbg !1308
  %cusan_isInvalid3319 = icmp ugt i64 %cusan_bound3317, %cusan_sizeBound3318, !dbg !1308
  %cusan_accessOff3320 = sub i64 %cusan_rawPtrInt3298, %cusan_alignedPtrInt3314, !dbg !1308
  %cusan_isInvalidLeft3321 = icmp slt i64 %cusan_accessOff3320, 8, !dbg !1308
  %cusan_isInvalid3322 = or i1 %cusan_isInvalid3319, %cusan_isInvalidLeft3321, !dbg !1308
  %cusan_isInvalidFinal3323 = or i1 %cusan_isInvalid3322, %cusan_isInvalidPtr3297, !dbg !1308
  %cusan_isInvalidOrEpoch3324 = or i1 %cusan_isInvalidFinal3323, %cusan_isEpochInvalidOrPtr3308, !dbg !1308
  br i1 %cusan_isInvalidOrEpoch3324, label %cusan_warn3325, label %mem.cont3326, !dbg !1308, !prof !1092

mem.cont3326:                                     ; preds = %cusan_warn3325, %mem.cont3295
  %217 = load float, ptr %cusan_rawPtr3299, align 4, !dbg !1308, !cusan_instrumented !317
  %218 = fmul contract float %212, %217, !dbg !1310
  %cusan_ptrInt3327 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr84 to i64, !dbg !1311
  %cusan_isInvalidPtr3328 = icmp uge i64 %cusan_ptrInt3327, -9223372036854775808, !dbg !1311
  %cusan_rawPtrInt3329 = and i64 %cusan_ptrInt3327, -1152640029630136321, !dbg !1311
  %cusan_rawPtr3330 = inttoptr i64 %cusan_rawPtrInt3329 to ptr, !dbg !1311
  %cusan_isLocalShifted3331 = lshr i64 %cusan_ptrInt3327, 48, !dbg !1311
  %cusan_isLocal3332 = and i64 %cusan_isLocalShifted3331, 1, !dbg !1311
  %cusan_dynOff3333 = mul i64 %cusan_isLocal3332, 8, !dbg !1311
  %cusan_dynOff3334 = add i64 %cusan_dynOff3333, 41, !dbg !1311
  %cusan_ptrEpoch3335 = lshr i64 %cusan_ptrInt3327, 54, !dbg !1311
  %cusan_ptrEpochCast3336 = trunc i64 %cusan_ptrEpoch3335 to i8, !dbg !1311
  %cusan_isEpochInvalid3337 = icmp ugt i8 %cusan_ptrEpochCast3336, %cusan_epochRem, !dbg !1311
  %cusan_isLocali13338 = trunc i64 %cusan_isLocal3332 to i1, !dbg !1311
  %cusan_isEpochInvalidOrPtr3339 = and i1 %cusan_isEpochInvalid3337, %cusan_isLocali13338, !dbg !1311
  %cusan_tagPart3340 = lshr i64 %cusan_ptrInt3327, %cusan_dynOff3334, !dbg !1311
  %cusan_tag3341 = and i64 %cusan_tagPart3340, 63, !dbg !1311
  %cusan_alignMask3342 = shl i64 8, %cusan_tag3341, !dbg !1311
  %cusan_alignMask3343 = sub i64 %cusan_alignMask3342, 1, !dbg !1311
  %cusan_alignMask3344 = xor i64 %cusan_alignMask3343, -1, !dbg !1311
  %cusan_alignedPtrInt3345 = and i64 %cusan_rawPtrInt3329, %cusan_alignMask3344, !dbg !1311
  %cusan_alignedPtr3346 = inttoptr i64 %cusan_alignedPtrInt3345 to ptr, !dbg !1311
  %cusan_exactSize3347 = load i64, ptr %cusan_alignedPtr3346, align 8, !dbg !1311
  %cusan_bound3348 = add i64 %cusan_rawPtrInt3329, 4, !dbg !1311
  %cusan_sizeBound3349 = add i64 %cusan_alignedPtrInt3345, %cusan_exactSize3347, !dbg !1311
  %cusan_isInvalid3350 = icmp ugt i64 %cusan_bound3348, %cusan_sizeBound3349, !dbg !1311
  %cusan_accessOff3351 = sub i64 %cusan_rawPtrInt3329, %cusan_alignedPtrInt3345, !dbg !1311
  %cusan_isInvalidLeft3352 = icmp slt i64 %cusan_accessOff3351, 8, !dbg !1311
  %cusan_isInvalid3353 = or i1 %cusan_isInvalid3350, %cusan_isInvalidLeft3352, !dbg !1311
  %cusan_isInvalidFinal3354 = or i1 %cusan_isInvalid3353, %cusan_isInvalidPtr3328, !dbg !1311
  %cusan_isInvalidOrEpoch3355 = or i1 %cusan_isInvalidFinal3354, %cusan_isEpochInvalidOrPtr3339, !dbg !1311
  br i1 %cusan_isInvalidOrEpoch3355, label %cusan_warn3356, label %mem.cont3357, !dbg !1311, !prof !1092

mem.cont3357:                                     ; preds = %cusan_warn3356, %mem.cont3326
  %219 = load float, ptr %cusan_rawPtr3330, align 4, !dbg !1311, !origUse0 !1239, !cusan_instrumented !317
  %cusan_ptrInt3358 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr90 to i64, !dbg !1312
  %cusan_isInvalidPtr3359 = icmp uge i64 %cusan_ptrInt3358, -9223372036854775808, !dbg !1312
  %cusan_rawPtrInt3360 = and i64 %cusan_ptrInt3358, -1152640029630136321, !dbg !1312
  %cusan_rawPtr3361 = inttoptr i64 %cusan_rawPtrInt3360 to ptr, !dbg !1312
  %cusan_isLocalShifted3362 = lshr i64 %cusan_ptrInt3358, 48, !dbg !1312
  %cusan_isLocal3363 = and i64 %cusan_isLocalShifted3362, 1, !dbg !1312
  %cusan_dynOff3364 = mul i64 %cusan_isLocal3363, 8, !dbg !1312
  %cusan_dynOff3365 = add i64 %cusan_dynOff3364, 41, !dbg !1312
  %cusan_ptrEpoch3366 = lshr i64 %cusan_ptrInt3358, 54, !dbg !1312
  %cusan_ptrEpochCast3367 = trunc i64 %cusan_ptrEpoch3366 to i8, !dbg !1312
  %cusan_isEpochInvalid3368 = icmp ugt i8 %cusan_ptrEpochCast3367, %cusan_epochRem, !dbg !1312
  %cusan_isLocali13369 = trunc i64 %cusan_isLocal3363 to i1, !dbg !1312
  %cusan_isEpochInvalidOrPtr3370 = and i1 %cusan_isEpochInvalid3368, %cusan_isLocali13369, !dbg !1312
  %cusan_tagPart3371 = lshr i64 %cusan_ptrInt3358, %cusan_dynOff3365, !dbg !1312
  %cusan_tag3372 = and i64 %cusan_tagPart3371, 63, !dbg !1312
  %cusan_alignMask3373 = shl i64 8, %cusan_tag3372, !dbg !1312
  %cusan_alignMask3374 = sub i64 %cusan_alignMask3373, 1, !dbg !1312
  %cusan_alignMask3375 = xor i64 %cusan_alignMask3374, -1, !dbg !1312
  %cusan_alignedPtrInt3376 = and i64 %cusan_rawPtrInt3360, %cusan_alignMask3375, !dbg !1312
  %cusan_alignedPtr3377 = inttoptr i64 %cusan_alignedPtrInt3376 to ptr, !dbg !1312
  %cusan_exactSize3378 = load i64, ptr %cusan_alignedPtr3377, align 8, !dbg !1312
  %cusan_bound3379 = add i64 %cusan_rawPtrInt3360, 4, !dbg !1312
  %cusan_sizeBound3380 = add i64 %cusan_alignedPtrInt3376, %cusan_exactSize3378, !dbg !1312
  %cusan_isInvalid3381 = icmp ugt i64 %cusan_bound3379, %cusan_sizeBound3380, !dbg !1312
  %cusan_accessOff3382 = sub i64 %cusan_rawPtrInt3360, %cusan_alignedPtrInt3376, !dbg !1312
  %cusan_isInvalidLeft3383 = icmp slt i64 %cusan_accessOff3382, 8, !dbg !1312
  %cusan_isInvalid3384 = or i1 %cusan_isInvalid3381, %cusan_isInvalidLeft3383, !dbg !1312
  %cusan_isInvalidFinal3385 = or i1 %cusan_isInvalid3384, %cusan_isInvalidPtr3359, !dbg !1312
  %cusan_isInvalidOrEpoch3386 = or i1 %cusan_isInvalidFinal3385, %cusan_isEpochInvalidOrPtr3370, !dbg !1312
  br i1 %cusan_isInvalidOrEpoch3386, label %cusan_warn3387, label %mem.cont3388, !dbg !1312, !prof !1092

mem.cont3388:                                     ; preds = %cusan_warn3387, %mem.cont3357
  %220 = load float, ptr %cusan_rawPtr3361, align 4, !dbg !1312, !origUse0 !1305, !cusan_instrumented !317
  %221 = fmul contract float %219, %220, !dbg !1313
  %222 = fadd contract float %218, %221, !dbg !1314
  %cusan_ptrInt3389 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr18 to i64, !dbg !1315
  %cusan_isInvalidPtr3390 = icmp uge i64 %cusan_ptrInt3389, -9223372036854775808, !dbg !1315
  %cusan_rawPtrInt3391 = and i64 %cusan_ptrInt3389, -1152640029630136321, !dbg !1315
  %cusan_rawPtr3392 = inttoptr i64 %cusan_rawPtrInt3391 to ptr, !dbg !1315
  %cusan_isLocalShifted3393 = lshr i64 %cusan_ptrInt3389, 48, !dbg !1315
  %cusan_isLocal3394 = and i64 %cusan_isLocalShifted3393, 1, !dbg !1315
  %cusan_dynOff3395 = mul i64 %cusan_isLocal3394, 8, !dbg !1315
  %cusan_dynOff3396 = add i64 %cusan_dynOff3395, 41, !dbg !1315
  %cusan_ptrEpoch3397 = lshr i64 %cusan_ptrInt3389, 54, !dbg !1315
  %cusan_ptrEpochCast3398 = trunc i64 %cusan_ptrEpoch3397 to i8, !dbg !1315
  %cusan_isEpochInvalid3399 = icmp ugt i8 %cusan_ptrEpochCast3398, %cusan_epochRem, !dbg !1315
  %cusan_isLocali13400 = trunc i64 %cusan_isLocal3394 to i1, !dbg !1315
  %cusan_isEpochInvalidOrPtr3401 = and i1 %cusan_isEpochInvalid3399, %cusan_isLocali13400, !dbg !1315
  %cusan_tagPart3402 = lshr i64 %cusan_ptrInt3389, %cusan_dynOff3396, !dbg !1315
  %cusan_tag3403 = and i64 %cusan_tagPart3402, 63, !dbg !1315
  %cusan_alignMask3404 = shl i64 8, %cusan_tag3403, !dbg !1315
  %cusan_alignMask3405 = sub i64 %cusan_alignMask3404, 1, !dbg !1315
  %cusan_alignMask3406 = xor i64 %cusan_alignMask3405, -1, !dbg !1315
  %cusan_alignedPtrInt3407 = and i64 %cusan_rawPtrInt3391, %cusan_alignMask3406, !dbg !1315
  %cusan_alignedPtr3408 = inttoptr i64 %cusan_alignedPtrInt3407 to ptr, !dbg !1315
  %cusan_exactSize3409 = load i64, ptr %cusan_alignedPtr3408, align 8, !dbg !1315
  %cusan_bound3410 = add i64 %cusan_rawPtrInt3391, 8, !dbg !1315
  %cusan_sizeBound3411 = add i64 %cusan_alignedPtrInt3407, %cusan_exactSize3409, !dbg !1315
  %cusan_isInvalid3412 = icmp ugt i64 %cusan_bound3410, %cusan_sizeBound3411, !dbg !1315
  %cusan_accessOff3413 = sub i64 %cusan_rawPtrInt3391, %cusan_alignedPtrInt3407, !dbg !1315
  %cusan_isInvalidLeft3414 = icmp slt i64 %cusan_accessOff3413, 8, !dbg !1315
  %cusan_isInvalid3415 = or i1 %cusan_isInvalid3412, %cusan_isInvalidLeft3414, !dbg !1315
  %cusan_isInvalidFinal3416 = or i1 %cusan_isInvalid3415, %cusan_isInvalidPtr3390, !dbg !1315
  %cusan_isInvalidOrEpoch3417 = or i1 %cusan_isInvalidFinal3416, %cusan_isEpochInvalidOrPtr3401, !dbg !1315
  br i1 %cusan_isInvalidOrEpoch3417, label %cusan_warn3418, label %mem.cont3419, !dbg !1315, !prof !1092

mem.cont3419:                                     ; preds = %cusan_warn3418, %mem.cont3388
  %223 = load ptr, ptr %cusan_rawPtr3392, align 8, !dbg !1315, !origUse0 !1131, !cusan_instrumented !317
  %cusan_ptrInt3420 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr78 to i64, !dbg !1316
  %cusan_isInvalidPtr3421 = icmp uge i64 %cusan_ptrInt3420, -9223372036854775808, !dbg !1316
  %cusan_rawPtrInt3422 = and i64 %cusan_ptrInt3420, -1152640029630136321, !dbg !1316
  %cusan_rawPtr3423 = inttoptr i64 %cusan_rawPtrInt3422 to ptr, !dbg !1316
  %cusan_isLocalShifted3424 = lshr i64 %cusan_ptrInt3420, 48, !dbg !1316
  %cusan_isLocal3425 = and i64 %cusan_isLocalShifted3424, 1, !dbg !1316
  %cusan_dynOff3426 = mul i64 %cusan_isLocal3425, 8, !dbg !1316
  %cusan_dynOff3427 = add i64 %cusan_dynOff3426, 41, !dbg !1316
  %cusan_ptrEpoch3428 = lshr i64 %cusan_ptrInt3420, 54, !dbg !1316
  %cusan_ptrEpochCast3429 = trunc i64 %cusan_ptrEpoch3428 to i8, !dbg !1316
  %cusan_isEpochInvalid3430 = icmp ugt i8 %cusan_ptrEpochCast3429, %cusan_epochRem, !dbg !1316
  %cusan_isLocali13431 = trunc i64 %cusan_isLocal3425 to i1, !dbg !1316
  %cusan_isEpochInvalidOrPtr3432 = and i1 %cusan_isEpochInvalid3430, %cusan_isLocali13431, !dbg !1316
  %cusan_tagPart3433 = lshr i64 %cusan_ptrInt3420, %cusan_dynOff3427, !dbg !1316
  %cusan_tag3434 = and i64 %cusan_tagPart3433, 63, !dbg !1316
  %cusan_alignMask3435 = shl i64 8, %cusan_tag3434, !dbg !1316
  %cusan_alignMask3436 = sub i64 %cusan_alignMask3435, 1, !dbg !1316
  %cusan_alignMask3437 = xor i64 %cusan_alignMask3436, -1, !dbg !1316
  %cusan_alignedPtrInt3438 = and i64 %cusan_rawPtrInt3422, %cusan_alignMask3437, !dbg !1316
  %cusan_alignedPtr3439 = inttoptr i64 %cusan_alignedPtrInt3438 to ptr, !dbg !1316
  %cusan_exactSize3440 = load i64, ptr %cusan_alignedPtr3439, align 8, !dbg !1316
  %cusan_bound3441 = add i64 %cusan_rawPtrInt3422, 4, !dbg !1316
  %cusan_sizeBound3442 = add i64 %cusan_alignedPtrInt3438, %cusan_exactSize3440, !dbg !1316
  %cusan_isInvalid3443 = icmp ugt i64 %cusan_bound3441, %cusan_sizeBound3442, !dbg !1316
  %cusan_accessOff3444 = sub i64 %cusan_rawPtrInt3422, %cusan_alignedPtrInt3438, !dbg !1316
  %cusan_isInvalidLeft3445 = icmp slt i64 %cusan_accessOff3444, 8, !dbg !1316
  %cusan_isInvalid3446 = or i1 %cusan_isInvalid3443, %cusan_isInvalidLeft3445, !dbg !1316
  %cusan_isInvalidFinal3447 = or i1 %cusan_isInvalid3446, %cusan_isInvalidPtr3421, !dbg !1316
  %cusan_isInvalidOrEpoch3448 = or i1 %cusan_isInvalidFinal3447, %cusan_isEpochInvalidOrPtr3432, !dbg !1316
  br i1 %cusan_isInvalidOrEpoch3448, label %cusan_warn3449, label %mem.cont3450, !dbg !1316, !prof !1092

mem.cont3450:                                     ; preds = %cusan_warn3449, %mem.cont3419
  %224 = load i32, ptr %cusan_rawPtr3423, align 4, !dbg !1316, !origUse0 !1174, !cusan_instrumented !317
  %225 = sext i32 %224 to i64, !dbg !1315
  %226 = getelementptr inbounds float, ptr %223, i64 %225, !dbg !1315
  %cusan_origPtrInt368 = ptrtoint ptr %223 to i64, !dbg !1317
  %cusan_gepPtrInt369 = ptrtoint ptr %226 to i64, !dbg !1317
  %cusan_isLocalShifted370 = lshr i64 %cusan_origPtrInt368, 48, !dbg !1317
  %cusan_isLocal371 = and i64 %cusan_isLocalShifted370, 1, !dbg !1317
  %cusan_dynOff372 = mul i64 %cusan_isLocal371, 8, !dbg !1317
  %cusan_dynOff373 = add i64 %cusan_dynOff372, 41, !dbg !1317
  %cusan_tagPart374 = lshr i64 %cusan_origPtrInt368, %cusan_dynOff373, !dbg !1317
  %cusan_tag375 = and i64 %cusan_tagPart374, 63, !dbg !1317
  %cusan_shiftBaseSize376 = add i64 %cusan_tag375, 3, !dbg !1317
  %cusan_leastBits377 = xor i64 %cusan_origPtrInt368, %cusan_gepPtrInt369, !dbg !1317
  %cusan_isInvalid378 = lshr i64 %cusan_leastBits377, %cusan_shiftBaseSize376, !dbg !1317
  %cusan_isInvalidCmp379 = icmp ugt i64 %cusan_isInvalid378, 0, !dbg !1317
  %cusan_isInvalidZExt380 = zext i1 %cusan_isInvalidCmp379 to i64, !dbg !1317
  %cusan_isInvalidShifted381 = shl i64 %cusan_isInvalidZExt380, 63, !dbg !1317
  %cusan_newGEPInt382 = or i64 %cusan_gepPtrInt369, %cusan_isInvalidShifted381, !dbg !1317
  %cusan_newGEP383 = inttoptr i64 %cusan_newGEPInt382 to ptr, !dbg !1317
  %cusan_ptrInt3451 = ptrtoint ptr %cusan_newGEP383 to i64, !dbg !1317
  %cusan_isInvalidPtr3452 = icmp uge i64 %cusan_ptrInt3451, -9223372036854775808, !dbg !1317
  %cusan_rawPtrInt3453 = and i64 %cusan_ptrInt3451, -1152640029630136321, !dbg !1317
  %cusan_rawPtr3454 = inttoptr i64 %cusan_rawPtrInt3453 to ptr, !dbg !1317
  %cusan_isLocalShifted3455 = lshr i64 %cusan_ptrInt3451, 48, !dbg !1317
  %cusan_isLocal3456 = and i64 %cusan_isLocalShifted3455, 1, !dbg !1317
  %cusan_dynOff3457 = mul i64 %cusan_isLocal3456, 8, !dbg !1317
  %cusan_dynOff3458 = add i64 %cusan_dynOff3457, 41, !dbg !1317
  %cusan_ptrEpoch3459 = lshr i64 %cusan_ptrInt3451, 54, !dbg !1317
  %cusan_ptrEpochCast3460 = trunc i64 %cusan_ptrEpoch3459 to i8, !dbg !1317
  %cusan_isEpochInvalid3461 = icmp ugt i8 %cusan_ptrEpochCast3460, %cusan_epochRem, !dbg !1317
  %cusan_isLocali13462 = trunc i64 %cusan_isLocal3456 to i1, !dbg !1317
  %cusan_isEpochInvalidOrPtr3463 = and i1 %cusan_isEpochInvalid3461, %cusan_isLocali13462, !dbg !1317
  %cusan_tagPart3464 = lshr i64 %cusan_ptrInt3451, %cusan_dynOff3458, !dbg !1317
  %cusan_tag3465 = and i64 %cusan_tagPart3464, 63, !dbg !1317
  %cusan_alignMask3466 = shl i64 8, %cusan_tag3465, !dbg !1317
  %cusan_alignMask3467 = sub i64 %cusan_alignMask3466, 1, !dbg !1317
  %cusan_alignMask3468 = xor i64 %cusan_alignMask3467, -1, !dbg !1317
  %cusan_alignedPtrInt3469 = and i64 %cusan_rawPtrInt3453, %cusan_alignMask3468, !dbg !1317
  %cusan_alignedPtr3470 = inttoptr i64 %cusan_alignedPtrInt3469 to ptr, !dbg !1317
  %cusan_exactSize3471 = load i64, ptr %cusan_alignedPtr3470, align 8, !dbg !1317
  %cusan_bound3472 = add i64 %cusan_rawPtrInt3453, 4, !dbg !1317
  %cusan_sizeBound3473 = add i64 %cusan_alignedPtrInt3469, %cusan_exactSize3471, !dbg !1317
  %cusan_isInvalid3474 = icmp ugt i64 %cusan_bound3472, %cusan_sizeBound3473, !dbg !1317
  %cusan_accessOff3475 = sub i64 %cusan_rawPtrInt3453, %cusan_alignedPtrInt3469, !dbg !1317
  %cusan_isInvalidLeft3476 = icmp slt i64 %cusan_accessOff3475, 8, !dbg !1317
  %cusan_isInvalid3477 = or i1 %cusan_isInvalid3474, %cusan_isInvalidLeft3476, !dbg !1317
  %cusan_isInvalidFinal3478 = or i1 %cusan_isInvalid3477, %cusan_isInvalidPtr3452, !dbg !1317
  %cusan_isInvalidOrEpoch3479 = or i1 %cusan_isInvalidFinal3478, %cusan_isEpochInvalidOrPtr3463, !dbg !1317
  br i1 %cusan_isInvalidOrEpoch3479, label %cusan_warn3480, label %mem.cont3481, !dbg !1317, !prof !1092

mem.cont3481:                                     ; preds = %cusan_warn3480, %mem.cont3450
  store float %222, ptr %cusan_rawPtr3454, align 4, !dbg !1317, !cusan_instrumented !317
  ret void, !dbg !1318

cusan_warn:                                       ; preds = %11
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont

cusan_warn397:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont398

cusan_warn428:                                    ; preds = %mem.cont398
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont429

cusan_warn459:                                    ; preds = %mem.cont429
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont460

cusan_warn490:                                    ; preds = %mem.cont460
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont491

cusan_warn521:                                    ; preds = %mem.cont491
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont522

cusan_warn552:                                    ; preds = %mem.cont522
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont553

cusan_warn583:                                    ; preds = %mem.cont553
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont584

cusan_warn614:                                    ; preds = %mem.cont584
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont615

cusan_warn645:                                    ; preds = %mem.cont615
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont646

cusan_warn676:                                    ; preds = %mem.cont646
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont677

cusan_warn707:                                    ; preds = %mem.cont677
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont708

cusan_warn738:                                    ; preds = %mem.cont708
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1162, !cusan_instrumented !317
  br label %mem.cont739, !dbg !1162

cusan_warn769:                                    ; preds = %mem.cont739
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1180, !cusan_instrumented !317
  br label %mem.cont770, !dbg !1180

cusan_warn800:                                    ; preds = %mem.cont770
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1183, !cusan_instrumented !317
  br label %mem.cont801, !dbg !1183

cusan_warn831:                                    ; preds = %mem.cont801
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1186, !cusan_instrumented !317
  br label %mem.cont832, !dbg !1186

cusan_warn862:                                    ; preds = %mem.cont832
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1189, !cusan_instrumented !317
  br label %mem.cont863, !dbg !1189

cusan_warn893:                                    ; preds = %mem.cont863
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1193, !cusan_instrumented !317
  br label %mem.cont894, !dbg !1193

cusan_warn924:                                    ; preds = %51
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1196, !cusan_instrumented !317
  br label %mem.cont925, !dbg !1196

cusan_warn955:                                    ; preds = %mem.cont925
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1198, !cusan_instrumented !317
  br label %mem.cont956, !dbg !1198

cusan_warn986:                                    ; preds = %55
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1201, !cusan_instrumented !317
  br label %mem.cont987, !dbg !1201

cusan_warn1017:                                   ; preds = %mem.cont987
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1203, !cusan_instrumented !317
  br label %mem.cont1018, !dbg !1203

cusan_warn1048:                                   ; preds = %mem.cont1018
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1201, !cusan_instrumented !317
  br label %mem.cont1049, !dbg !1201

cusan_warn1079:                                   ; preds = %mem.cont1049
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1204, !cusan_instrumented !317
  br label %mem.cont1080, !dbg !1204

cusan_warn1110:                                   ; preds = %mem.cont1080
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1205, !cusan_instrumented !317
  br label %mem.cont1111, !dbg !1205

cusan_warn1141:                                   ; preds = %mem.cont1111
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1206, !cusan_instrumented !317
  br label %mem.cont1142, !dbg !1206

cusan_warn1172:                                   ; preds = %mem.cont1142
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1207, !cusan_instrumented !317
  br label %mem.cont1173, !dbg !1207

cusan_warn1203:                                   ; preds = %mem.cont1173
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1204, !cusan_instrumented !317
  br label %mem.cont1204, !dbg !1204

cusan_warn1234:                                   ; preds = %mem.cont1204
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1211, !cusan_instrumented !317
  br label %mem.cont1235, !dbg !1211

cusan_warn1265:                                   ; preds = %mem.cont1235
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1211, !cusan_instrumented !317
  br label %mem.cont1266, !dbg !1211

cusan_warn1296:                                   ; preds = %mem.cont1266
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1212, !cusan_instrumented !317
  br label %mem.cont1297, !dbg !1212

cusan_warn1327:                                   ; preds = %mem.cont1297
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1213, !cusan_instrumented !317
  br label %mem.cont1328, !dbg !1213

cusan_warn1358:                                   ; preds = %mem.cont1328
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1212, !cusan_instrumented !317
  br label %mem.cont1359, !dbg !1212

cusan_warn1389:                                   ; preds = %mem.cont1359
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1214, !cusan_instrumented !317
  br label %mem.cont1390, !dbg !1214

cusan_warn1420:                                   ; preds = %mem.cont1390
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1215, !cusan_instrumented !317
  br label %mem.cont1421, !dbg !1215

cusan_warn1451:                                   ; preds = %mem.cont1421
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1216, !cusan_instrumented !317
  br label %mem.cont1452, !dbg !1216

cusan_warn1482:                                   ; preds = %mem.cont1452
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1217, !cusan_instrumented !317
  br label %mem.cont1483, !dbg !1217

cusan_warn1513:                                   ; preds = %mem.cont1483
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1214, !cusan_instrumented !317
  br label %mem.cont1514, !dbg !1214

cusan_warn1544:                                   ; preds = %mem.cont1514
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1221, !cusan_instrumented !317
  br label %mem.cont1545, !dbg !1221

cusan_warn1575:                                   ; preds = %mem.cont1545
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1221, !cusan_instrumented !317
  br label %mem.cont1576, !dbg !1221

cusan_warn1606:                                   ; preds = %90
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1223, !cusan_instrumented !317
  br label %mem.cont1607, !dbg !1223

cusan_warn1637:                                   ; preds = %mem.cont1607
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1223, !cusan_instrumented !317
  br label %mem.cont1638, !dbg !1223

cusan_warn1668:                                   ; preds = %93
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1228, !cusan_instrumented !317
  br label %mem.cont1669, !dbg !1228

cusan_warn1699:                                   ; preds = %mem.cont1669
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1228, !cusan_instrumented !317
  br label %mem.cont1700, !dbg !1228

cusan_warn1730:                                   ; preds = %mem.cont1700
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1229, !cusan_instrumented !317
  br label %mem.cont1731, !dbg !1229

cusan_warn1761:                                   ; preds = %mem.cont1731
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1230, !cusan_instrumented !317
  br label %mem.cont1762, !dbg !1230

cusan_warn1792:                                   ; preds = %mem.cont1762
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1229, !cusan_instrumented !317
  br label %mem.cont1793, !dbg !1229

cusan_warn1823:                                   ; preds = %mem.cont1793
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1232, !cusan_instrumented !317
  br label %mem.cont1824, !dbg !1232

cusan_warn1854:                                   ; preds = %mem.cont1824
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1234, !cusan_instrumented !317
  br label %mem.cont1855, !dbg !1234

cusan_warn1885:                                   ; preds = %mem.cont1855
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1235, !cusan_instrumented !317
  br label %mem.cont1886, !dbg !1235

cusan_warn1916:                                   ; preds = %mem.cont1886
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1234, !cusan_instrumented !317
  br label %mem.cont1917, !dbg !1234

cusan_warn1947:                                   ; preds = %mem.cont1917
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1238, !cusan_instrumented !317
  br label %mem.cont1948, !dbg !1238

cusan_warn1978:                                   ; preds = %mem.cont1948
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1240, !cusan_instrumented !317
  br label %mem.cont1979, !dbg !1240

cusan_warn2009:                                   ; preds = %mem.cont1979
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1240, !cusan_instrumented !317
  br label %mem.cont2010, !dbg !1240

cusan_warn2040:                                   ; preds = %mem.cont2010
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1241, !cusan_instrumented !317
  br label %mem.cont2041, !dbg !1241

cusan_warn2071:                                   ; preds = %mem.cont2041
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1242, !cusan_instrumented !317
  br label %mem.cont2072, !dbg !1242

cusan_warn2102:                                   ; preds = %mem.cont2072
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1241, !cusan_instrumented !317
  br label %mem.cont2103, !dbg !1241

cusan_warn2133:                                   ; preds = %mem.cont2103
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1244, !cusan_instrumented !317
  br label %mem.cont2134, !dbg !1244

cusan_warn2164:                                   ; preds = %mem.cont2134
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1246, !cusan_instrumented !317
  br label %mem.cont2165, !dbg !1246

cusan_warn2195:                                   ; preds = %mem.cont2165
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1247, !cusan_instrumented !317
  br label %mem.cont2196, !dbg !1247

cusan_warn2226:                                   ; preds = %mem.cont2196
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1246, !cusan_instrumented !317
  br label %mem.cont2227, !dbg !1246

cusan_warn2257:                                   ; preds = %mem.cont2227
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1250, !cusan_instrumented !317
  br label %mem.cont2258, !dbg !1250

cusan_warn2264:                                   ; preds = %mem.cont2258
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1252, !cusan_instrumented !317
  br label %mem.cont2265, !dbg !1252

cusan_warn2295:                                   ; preds = %mem.cont2265
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1256, !cusan_instrumented !317
  br label %mem.cont2296, !dbg !1256

cusan_warn2326:                                   ; preds = %134
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1259, !cusan_instrumented !317
  br label %mem.cont2327, !dbg !1259

cusan_warn2357:                                   ; preds = %mem.cont2327
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1261, !cusan_instrumented !317
  br label %mem.cont2358, !dbg !1261

cusan_warn2388:                                   ; preds = %138
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1264, !cusan_instrumented !317
  br label %mem.cont2389, !dbg !1264

cusan_warn2395:                                   ; preds = %mem.cont2389
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1266, !cusan_instrumented !317
  br label %mem.cont2396, !dbg !1266

cusan_warn2426:                                   ; preds = %mem.cont2396
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1267, !cusan_instrumented !317
  br label %mem.cont2427, !dbg !1267

cusan_warn2457:                                   ; preds = %mem.cont2427
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1268, !cusan_instrumented !317
  br label %mem.cont2458, !dbg !1268

cusan_warn2488:                                   ; preds = %mem.cont2458
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1267, !cusan_instrumented !317
  br label %mem.cont2489, !dbg !1267

cusan_warn2519:                                   ; preds = %mem.cont2489
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1270, !cusan_instrumented !317
  br label %mem.cont2520, !dbg !1270

cusan_warn2550:                                   ; preds = %mem.cont2520
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1271, !cusan_instrumented !317
  br label %mem.cont2551, !dbg !1271

cusan_warn2581:                                   ; preds = %mem.cont2551
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1272, !cusan_instrumented !317
  br label %mem.cont2582, !dbg !1272

cusan_warn2612:                                   ; preds = %mem.cont2582
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1273, !cusan_instrumented !317
  br label %mem.cont2613, !dbg !1273

cusan_warn2643:                                   ; preds = %mem.cont2613
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1270, !cusan_instrumented !317
  br label %mem.cont2644, !dbg !1270

cusan_warn2674:                                   ; preds = %mem.cont2644
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1277, !cusan_instrumented !317
  br label %mem.cont2675, !dbg !1277

cusan_warn2705:                                   ; preds = %mem.cont2675
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1277, !cusan_instrumented !317
  br label %mem.cont2706, !dbg !1277

cusan_warn2736:                                   ; preds = %162
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1279, !cusan_instrumented !317
  br label %mem.cont2737, !dbg !1279

cusan_warn2767:                                   ; preds = %mem.cont2737
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1279, !cusan_instrumented !317
  br label %mem.cont2768, !dbg !1279

cusan_warn2798:                                   ; preds = %165
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1283, !cusan_instrumented !317
  br label %mem.cont2799, !dbg !1283

cusan_warn2829:                                   ; preds = %mem.cont2799
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1283, !cusan_instrumented !317
  br label %mem.cont2830, !dbg !1283

cusan_warn2860:                                   ; preds = %mem.cont2830
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1284, !cusan_instrumented !317
  br label %mem.cont2861, !dbg !1284

cusan_warn2891:                                   ; preds = %mem.cont2861
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1285, !cusan_instrumented !317
  br label %mem.cont2892, !dbg !1285

cusan_warn2922:                                   ; preds = %mem.cont2892
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1284, !cusan_instrumented !317
  br label %mem.cont2923, !dbg !1284

cusan_warn2953:                                   ; preds = %mem.cont2923
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1287, !cusan_instrumented !317
  br label %mem.cont2954, !dbg !1287

cusan_warn2984:                                   ; preds = %mem.cont2954
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1289, !cusan_instrumented !317
  br label %mem.cont2985, !dbg !1289

cusan_warn3015:                                   ; preds = %mem.cont2985
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1290, !cusan_instrumented !317
  br label %mem.cont3016, !dbg !1290

cusan_warn3046:                                   ; preds = %mem.cont3016
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1289, !cusan_instrumented !317
  br label %mem.cont3047, !dbg !1289

cusan_warn3077:                                   ; preds = %mem.cont3047
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont3078

cusan_warn3108:                                   ; preds = %mem.cont3078
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1296, !cusan_instrumented !317
  br label %mem.cont3109, !dbg !1296

cusan_warn3139:                                   ; preds = %mem.cont3109
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !317
  br label %mem.cont3140

cusan_warn3170:                                   ; preds = %mem.cont3140
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1301, !cusan_instrumented !317
  br label %mem.cont3171, !dbg !1301

cusan_warn3201:                                   ; preds = %209
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1304, !cusan_instrumented !317
  br label %mem.cont3202, !dbg !1304

cusan_warn3232:                                   ; preds = %mem.cont3202
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1306, !cusan_instrumented !317
  br label %mem.cont3233, !dbg !1306

cusan_warn3263:                                   ; preds = %mem.cont3233
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1308, !cusan_instrumented !317
  br label %mem.cont3264, !dbg !1308

cusan_warn3294:                                   ; preds = %mem.cont3264
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1309, !cusan_instrumented !317
  br label %mem.cont3295, !dbg !1309

cusan_warn3325:                                   ; preds = %mem.cont3295
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1308, !cusan_instrumented !317
  br label %mem.cont3326, !dbg !1308

cusan_warn3356:                                   ; preds = %mem.cont3326
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1311, !cusan_instrumented !317
  br label %mem.cont3357, !dbg !1311

cusan_warn3387:                                   ; preds = %mem.cont3357
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1312, !cusan_instrumented !317
  br label %mem.cont3388, !dbg !1312

cusan_warn3418:                                   ; preds = %mem.cont3388
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1315, !cusan_instrumented !317
  br label %mem.cont3419, !dbg !1315

cusan_warn3449:                                   ; preds = %mem.cont3419
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1316, !cusan_instrumented !317
  br label %mem.cont3450, !dbg !1316

cusan_warn3480:                                   ; preds = %mem.cont3450
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1317, !cusan_instrumented !317
  br label %mem.cont3481, !dbg !1317
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #5

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rn.f(float, float, float) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.hi(double) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.lo(double) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.lohi.i2d(i32, i32) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.round.f(float) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.fma.rn.d(double, double, double) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare double @llvm.nvvm.rcp.approx.ftz.d(double) #5

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #6 {
cusan_exact_warning_bb:
  %7 = zext i1 %4 to i64
  %8 = zext i1 %5 to i64
  %9 = zext i1 %6 to i64
  %cusan_vaBuf = alloca [7 x i64], align 8
  store i64 %0, ptr %cusan_vaBuf, align 8, !cusan_inserted !317
  %cusan_printf1 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 8
  store i64 %1, ptr %cusan_printf1, align 8, !cusan_inserted !317
  %cusan_printf2 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 16
  store i64 %2, ptr %cusan_printf2, align 8, !cusan_inserted !317
  %cusan_printf3 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 24
  store i64 %3, ptr %cusan_printf3, align 8, !cusan_inserted !317
  %cusan_printf4 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 32
  store i64 %7, ptr %cusan_printf4, align 8, !cusan_inserted !317
  %cusan_printf5 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 40
  store i64 %8, ptr %cusan_printf5, align 8, !cusan_inserted !317
  %cusan_printf6 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 48
  store i64 %9, ptr %cusan_printf6, align 8, !cusan_inserted !317
  %10 = call i32 @vprintf(ptr nonnull @cusan_fmt, ptr nonnull %cusan_vaBuf)
  ret void
}

declare i32 @vprintf(ptr, ptr) local_unnamed_addr

; Function Attrs: alwaysinline
define void @cusan_dummy_warning() local_unnamed_addr #6 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #7

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #7

attributes #0 = { convergent mustprogress noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { convergent noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #2 = { convergent noinline norecurse nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { convergent nocallback nounwind }
attributes #4 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #6 = { alwaysinline }
attributes #7 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #8 = { nounwind }
attributes #9 = { convergent nounwind }
attributes #10 = { nounwind memory(none) }

!llvm.module.flags = !{!1082, !1083, !1084, !1085, !1086, !1087}
!llvm.dbg.cu = !{!8}
!nvvm.annotations = !{}
!llvm.ident = !{!1088, !1089}
!nvvmir.version = !{!1090}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression(DW_OP_constu, 8, DW_OP_swap, DW_OP_xderef))
!1 = distinct !DIGlobalVariable(name: "update_gate", scope: !2, file: !3, line: 66, type: !1079, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "GPU_forward_pass_gru", linkageName: "_Z20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_", scope: !3, file: !3, line: 60, type: !4, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, retainedNodes: !317)
!3 = !DIFile(filename: "./gru_kernel.cu", directory: "/home/john/nvidia/Tango/GPU/GRU")
!4 = !DISubroutineType(types: !5)
!5 = !{null, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !9, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !10, retainedTypes: !35, globals: !127, imports: !128, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "gru_host.cu", directory: "/home/john/nvidia/Tango/GPU/GRU")
!10 = !{!11}
!11 = distinct !DICompositeType(tag: DW_TAG_enumeration_type, name: "sm_selector", scope: !13, file: !12, line: 84, baseType: !16, size: 64, flags: DIFlagEnumClass, elements: !18, identifier: "_ZTSN2nv6target6detail11sm_selectorE")
!12 = !DIFile(filename: "/opt/cuda/include/nv/target", directory: "")
!13 = !DINamespace(name: "detail", scope: !14)
!14 = !DINamespace(name: "target", scope: !15)
!15 = !DINamespace(name: "nv", scope: null)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "base_int_t", scope: !13, file: !12, line: 47, baseType: !17)
!17 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34}
!19 = !DIEnumerator(name: "sm_35", value: 35, isUnsigned: true)
!20 = !DIEnumerator(name: "sm_37", value: 37, isUnsigned: true)
!21 = !DIEnumerator(name: "sm_50", value: 50, isUnsigned: true)
!22 = !DIEnumerator(name: "sm_52", value: 52, isUnsigned: true)
!23 = !DIEnumerator(name: "sm_53", value: 53, isUnsigned: true)
!24 = !DIEnumerator(name: "sm_60", value: 60, isUnsigned: true)
!25 = !DIEnumerator(name: "sm_61", value: 61, isUnsigned: true)
!26 = !DIEnumerator(name: "sm_62", value: 62, isUnsigned: true)
!27 = !DIEnumerator(name: "sm_70", value: 70, isUnsigned: true)
!28 = !DIEnumerator(name: "sm_72", value: 72, isUnsigned: true)
!29 = !DIEnumerator(name: "sm_75", value: 75, isUnsigned: true)
!30 = !DIEnumerator(name: "sm_80", value: 80, isUnsigned: true)
!31 = !DIEnumerator(name: "sm_86", value: 86, isUnsigned: true)
!32 = !DIEnumerator(name: "sm_87", value: 87, isUnsigned: true)
!33 = !DIEnumerator(name: "sm_89", value: 89, isUnsigned: true)
!34 = !DIEnumerator(name: "sm_90", value: 90, isUnsigned: true)
!35 = !{!36, !43, !68, !99}
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "target_description", scope: !13, file: !12, line: 74, size: 64, flags: DIFlagTypePassByValue | DIFlagNonTrivial, elements: !37, identifier: "_ZTSN2nv6target6detail18target_descriptionE")
!37 = !{!38, !39}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "targets", scope: !36, file: !12, line: 76, baseType: !16, size: 64)
!39 = !DISubprogram(name: "target_description", scope: !36, file: !12, line: 78, type: !40, scopeLine: 78, flags: DIFlagPrototyped, spFlags: 0)
!40 = !DISubroutineType(types: !41)
!41 = !{null, !42, !16}
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dim3", file: !44, line: 426, size: 96, flags: DIFlagTypePassByValue | DIFlagNonTrivial, elements: !45, identifier: "_ZTS4dim3")
!44 = !DIFile(filename: "/opt/cuda/include/vector_types.h", directory: "")
!45 = !{!46, !48, !49, !50, !54, !63}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !43, file: !44, line: 428, baseType: !47, size: 32)
!47 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !43, file: !44, line: 428, baseType: !47, size: 32, offset: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !43, file: !44, line: 428, baseType: !47, size: 32, offset: 64)
!50 = !DISubprogram(name: "dim3", scope: !43, file: !44, line: 431, type: !51, scopeLine: 431, flags: DIFlagPrototyped, spFlags: 0)
!51 = !DISubroutineType(types: !52)
!52 = !{null, !53, !47, !47, !47}
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!54 = !DISubprogram(name: "dim3", scope: !43, file: !44, line: 432, type: !55, scopeLine: 432, flags: DIFlagPrototyped, spFlags: 0)
!55 = !DISubroutineType(types: !56)
!56 = !{null, !53, !57}
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint3", file: !44, line: 388, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "uint3", file: !44, line: 196, size: 96, flags: DIFlagTypePassByValue, elements: !59, identifier: "_ZTS5uint3")
!59 = !{!60, !61, !62}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !58, file: !44, line: 198, baseType: !47, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !58, file: !44, line: 198, baseType: !47, size: 32, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !58, file: !44, line: 198, baseType: !47, size: 32, offset: 64)
!63 = !DISubprogram(name: "operator uint3", linkageName: "_ZNK4dim3cv5uint3Ev", scope: !43, file: !44, line: 433, type: !64, scopeLine: 433, flags: DIFlagPrototyped, spFlags: 0)
!64 = !DISubroutineType(types: !65)
!65 = !{!57, !66}
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!67 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !43)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__cuda_builtin_threadIdx_t", file: !69, line: 52, size: 8, flags: DIFlagTypePassByReference, elements: !70, identifier: "_ZTS26__cuda_builtin_threadIdx_t")
!69 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!70 = !{!71, !74, !75, !76, !81, !84, !88, !92, !95}
!71 = !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_xEv", scope: !68, file: !69, line: 53, type: !72, scopeLine: 53, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!72 = !DISubroutineType(types: !73)
!73 = !{!47}
!74 = !DISubprogram(name: "__fetch_builtin_y", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_yEv", scope: !68, file: !69, line: 54, type: !72, scopeLine: 54, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!75 = !DISubprogram(name: "__fetch_builtin_z", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_zEv", scope: !68, file: !69, line: 55, type: !72, scopeLine: 55, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!76 = !DISubprogram(name: "operator dim3", linkageName: "_ZNK26__cuda_builtin_threadIdx_tcv4dim3Ev", scope: !68, file: !69, line: 58, type: !77, scopeLine: 58, flags: DIFlagPrototyped, spFlags: 0)
!77 = !DISubroutineType(types: !78)
!78 = !{!43, !79}
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!80 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !68)
!81 = !DISubprogram(name: "operator uint3", linkageName: "_ZNK26__cuda_builtin_threadIdx_tcv5uint3Ev", scope: !68, file: !69, line: 59, type: !82, scopeLine: 59, flags: DIFlagPrototyped, spFlags: 0)
!82 = !DISubroutineType(types: !83)
!83 = !{!58, !79}
!84 = !DISubprogram(name: "__cuda_builtin_threadIdx_t", scope: !68, file: !69, line: 62, type: !85, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!85 = !DISubroutineType(types: !86)
!86 = !{null, !87}
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!88 = !DISubprogram(name: "__cuda_builtin_threadIdx_t", scope: !68, file: !69, line: 62, type: !89, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!89 = !DISubroutineType(types: !90)
!90 = !{null, !87, !91}
!91 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !80, size: 64)
!92 = !DISubprogram(name: "operator=", linkageName: "_ZNK26__cuda_builtin_threadIdx_taSERKS_", scope: !68, file: !69, line: 62, type: !93, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !79, !91}
!95 = !DISubprogram(name: "operator&", linkageName: "_ZNK26__cuda_builtin_threadIdx_tadEv", scope: !68, file: !69, line: 62, type: !96, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!96 = !DISubroutineType(types: !97)
!97 = !{!98, !79}
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__cuda_builtin_blockDim_t", file: !69, line: 78, size: 8, flags: DIFlagTypePassByReference, elements: !100, identifier: "_ZTS25__cuda_builtin_blockDim_t")
!100 = !{!101, !102, !103, !104, !109, !112, !116, !120, !123}
!101 = !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN25__cuda_builtin_blockDim_t17__fetch_builtin_xEv", scope: !99, file: !69, line: 79, type: !72, scopeLine: 79, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!102 = !DISubprogram(name: "__fetch_builtin_y", linkageName: "_ZN25__cuda_builtin_blockDim_t17__fetch_builtin_yEv", scope: !99, file: !69, line: 80, type: !72, scopeLine: 80, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!103 = !DISubprogram(name: "__fetch_builtin_z", linkageName: "_ZN25__cuda_builtin_blockDim_t17__fetch_builtin_zEv", scope: !99, file: !69, line: 81, type: !72, scopeLine: 81, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!104 = !DISubprogram(name: "operator dim3", linkageName: "_ZNK25__cuda_builtin_blockDim_tcv4dim3Ev", scope: !99, file: !69, line: 84, type: !105, scopeLine: 84, flags: DIFlagPrototyped, spFlags: 0)
!105 = !DISubroutineType(types: !106)
!106 = !{!43, !107}
!107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!108 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !99)
!109 = !DISubprogram(name: "operator uint3", linkageName: "_ZNK25__cuda_builtin_blockDim_tcv5uint3Ev", scope: !99, file: !69, line: 85, type: !110, scopeLine: 85, flags: DIFlagPrototyped, spFlags: 0)
!110 = !DISubroutineType(types: !111)
!111 = !{!58, !107}
!112 = !DISubprogram(name: "__cuda_builtin_blockDim_t", scope: !99, file: !69, line: 88, type: !113, scopeLine: 88, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!113 = !DISubroutineType(types: !114)
!114 = !{null, !115}
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!116 = !DISubprogram(name: "__cuda_builtin_blockDim_t", scope: !99, file: !69, line: 88, type: !117, scopeLine: 88, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !115, !119}
!119 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !108, size: 64)
!120 = !DISubprogram(name: "operator=", linkageName: "_ZNK25__cuda_builtin_blockDim_taSERKS_", scope: !99, file: !69, line: 88, type: !121, scopeLine: 88, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!121 = !DISubroutineType(types: !122)
!122 = !{null, !107, !119}
!123 = !DISubprogram(name: "operator&", linkageName: "_ZNK25__cuda_builtin_blockDim_tadEv", scope: !99, file: !69, line: 88, type: !124, scopeLine: 88, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!124 = !DISubroutineType(types: !125)
!125 = !{!126, !107}
!126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!127 = !{!0}
!128 = !{!129, !136, !140, !142, !144, !146, !148, !152, !154, !156, !158, !160, !162, !164, !166, !168, !170, !172, !174, !176, !178, !180, !184, !186, !188, !190, !194, !199, !201, !203, !208, !212, !214, !216, !218, !220, !222, !224, !226, !228, !233, !237, !239, !244, !248, !250, !252, !254, !256, !258, !262, !264, !266, !270, !278, !282, !284, !286, !288, !290, !294, !296, !298, !302, !304, !306, !308, !310, !312, !314, !318, !320, !322, !326, !332, !334, !336, !340, !342, !344, !346, !348, !350, !352, !354, !358, !362, !364, !366, !371, !373, !375, !377, !379, !381, !383, !385, !390, !392, !394, !396, !398, !400, !404, !406, !408, !410, !412, !414, !416, !418, !420, !422, !424, !426, !428, !430, !432, !434, !438, !440, !444, !446, !448, !450, !452, !454, !459, !461, !463, !465, !467, !469, !471, !473, !475, !477, !479, !481, !483, !486, !488, !490, !492, !494, !496, !498, !500, !502, !504, !506, !508, !510, !512, !514, !516, !518, !520, !522, !524, !526, !528, !530, !532, !534, !536, !538, !540, !542, !544, !546, !548, !552, !554, !558, !560, !562, !564, !566, !568, !570, !572, !574, !576, !580, !582, !586, !588, !590, !592, !596, !598, !602, !604, !606, !608, !610, !612, !614, !616, !618, !620, !622, !624, !626, !630, !632, !636, !638, !640, !642, !644, !646, !650, !652, !654, !656, !658, !660, !662, !666, !670, !672, !674, !676, !678, !682, !684, !688, !690, !692, !694, !696, !698, !700, !704, !706, !710, !712, !714, !716, !718, !720, !722, !724, !726, !728, !732, !736, !742, !746, !754, !759, !761, !763, !767, !771, !781, !783, !787, !791, !795, !800, !802, !806, !810, !814, !822, !826, !830, !832, !836, !840, !844, !850, !854, !858, !860, !868, !872, !879, !881, !883, !887, !891, !895, !899, !903, !907, !908, !909, !910, !912, !913, !914, !915, !916, !917, !918, !920, !921, !922, !923, !924, !925, !926, !927, !932, !933, !934, !935, !936, !937, !938, !939, !940, !941, !942, !943, !944, !945, !946, !947, !948, !949, !950, !951, !952, !953, !954, !955, !956, !959, !961, !963, !965, !967, !969, !971, !973, !975, !977, !979, !981, !983, !985, !987, !989, !991, !993, !995, !997, !999, !1001, !1003, !1005, !1007, !1009, !1011, !1013, !1015, !1017, !1019, !1021, !1023, !1025, !1027, !1029, !1031, !1033, !1035, !1037, !1039, !1041, !1043, !1045, !1047, !1049, !1051, !1053, !1055, !1057, !1059, !1061, !1063, !1065, !1067, !1068, !1069, !1073, !1075, !1077}
!129 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !131, file: !132, line: 200)
!130 = !DINamespace(name: "std", scope: null)
!131 = !DISubprogram(name: "abs", linkageName: "_ZL3absi", scope: !132, file: !132, line: 30, type: !133, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!132 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math_forward_declares.h", directory: "/home/john")
!133 = !DISubroutineType(types: !134)
!134 = !{!135, !135}
!135 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!136 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !137, file: !132, line: 201)
!137 = !DISubprogram(name: "acos", linkageName: "_ZL4acosf", scope: !132, file: !132, line: 32, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!138 = !DISubroutineType(types: !139)
!139 = !{!7, !7}
!140 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !141, file: !132, line: 202)
!141 = !DISubprogram(name: "acosh", linkageName: "_ZL5acoshf", scope: !132, file: !132, line: 34, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!142 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !143, file: !132, line: 203)
!143 = !DISubprogram(name: "asin", linkageName: "_ZL4asinf", scope: !132, file: !132, line: 36, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!144 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !145, file: !132, line: 204)
!145 = !DISubprogram(name: "asinh", linkageName: "_ZL5asinhf", scope: !132, file: !132, line: 38, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!146 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !147, file: !132, line: 205)
!147 = !DISubprogram(name: "atan", linkageName: "_ZL4atanf", scope: !132, file: !132, line: 42, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!148 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !149, file: !132, line: 206)
!149 = !DISubprogram(name: "atan2", linkageName: "_ZL5atan2ff", scope: !132, file: !132, line: 40, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!150 = !DISubroutineType(types: !151)
!151 = !{!7, !7, !7}
!152 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !153, file: !132, line: 207)
!153 = !DISubprogram(name: "atanh", linkageName: "_ZL5atanhf", scope: !132, file: !132, line: 44, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!154 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !155, file: !132, line: 208)
!155 = !DISubprogram(name: "cbrt", linkageName: "_ZL4cbrtf", scope: !132, file: !132, line: 46, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!156 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !157, file: !132, line: 209)
!157 = !DISubprogram(name: "ceil", linkageName: "_ZL4ceilf", scope: !132, file: !132, line: 48, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!158 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !159, file: !132, line: 210)
!159 = !DISubprogram(name: "copysign", linkageName: "_ZL8copysignff", scope: !132, file: !132, line: 50, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!160 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !161, file: !132, line: 211)
!161 = !DISubprogram(name: "cos", linkageName: "_ZL3cosf", scope: !132, file: !132, line: 52, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!162 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !163, file: !132, line: 212)
!163 = !DISubprogram(name: "cosh", linkageName: "_ZL4coshf", scope: !132, file: !132, line: 54, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!164 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !165, file: !132, line: 213)
!165 = !DISubprogram(name: "erf", linkageName: "_ZL3erff", scope: !132, file: !132, line: 58, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!166 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !167, file: !132, line: 214)
!167 = !DISubprogram(name: "erfc", linkageName: "_ZL4erfcf", scope: !132, file: !132, line: 56, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!168 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !169, file: !132, line: 215)
!169 = !DISubprogram(name: "exp", linkageName: "_ZL3expf", scope: !132, file: !132, line: 62, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!170 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !171, file: !132, line: 216)
!171 = !DISubprogram(name: "exp2", linkageName: "_ZL4exp2f", scope: !132, file: !132, line: 60, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!172 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !173, file: !132, line: 217)
!173 = !DISubprogram(name: "expm1", linkageName: "_ZL5expm1f", scope: !132, file: !132, line: 64, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!174 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !175, file: !132, line: 218)
!175 = !DISubprogram(name: "fabs", linkageName: "_ZL4fabsf", scope: !132, file: !132, line: 66, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!176 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !177, file: !132, line: 219)
!177 = !DISubprogram(name: "fdim", linkageName: "_ZL4fdimff", scope: !132, file: !132, line: 68, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!178 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !179, file: !132, line: 220)
!179 = !DISubprogram(name: "floor", linkageName: "_ZL5floorf", scope: !132, file: !132, line: 70, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!180 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !181, file: !132, line: 221)
!181 = !DISubprogram(name: "fma", linkageName: "_ZL3fmafff", scope: !132, file: !132, line: 72, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!182 = !DISubroutineType(types: !183)
!183 = !{!7, !7, !7, !7}
!184 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !185, file: !132, line: 222)
!185 = !DISubprogram(name: "fmax", linkageName: "_ZL4fmaxff", scope: !132, file: !132, line: 74, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!186 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !187, file: !132, line: 223)
!187 = !DISubprogram(name: "fmin", linkageName: "_ZL4fminff", scope: !132, file: !132, line: 76, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!188 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !189, file: !132, line: 224)
!189 = !DISubprogram(name: "fmod", linkageName: "_ZL4fmodff", scope: !132, file: !132, line: 78, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!190 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !191, file: !132, line: 225)
!191 = !DISubprogram(name: "fpclassify", linkageName: "_ZL10fpclassifyf", scope: !132, file: !132, line: 80, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!192 = !DISubroutineType(types: !193)
!193 = !{!135, !7}
!194 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !195, file: !132, line: 226)
!195 = !DISubprogram(name: "frexp", linkageName: "_ZL5frexpfPi", scope: !132, file: !132, line: 82, type: !196, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!196 = !DISubroutineType(types: !197)
!197 = !{!7, !7, !198}
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 64)
!199 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !200, file: !132, line: 227)
!200 = !DISubprogram(name: "hypot", linkageName: "_ZL5hypotff", scope: !132, file: !132, line: 84, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!201 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !202, file: !132, line: 228)
!202 = !DISubprogram(name: "ilogb", linkageName: "_ZL5ilogbf", scope: !132, file: !132, line: 86, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!203 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !204, file: !132, line: 229)
!204 = !DISubprogram(name: "isfinite", linkageName: "_ZL8isfinitef", scope: !132, file: !132, line: 91, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!205 = !DISubroutineType(types: !206)
!206 = !{!207, !7}
!207 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!208 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !209, file: !132, line: 230)
!209 = !DISubprogram(name: "isgreater", linkageName: "_ZL9isgreaterff", scope: !132, file: !132, line: 95, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!210 = !DISubroutineType(types: !211)
!211 = !{!207, !7, !7}
!212 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !213, file: !132, line: 231)
!213 = !DISubprogram(name: "isgreaterequal", linkageName: "_ZL14isgreaterequalff", scope: !132, file: !132, line: 94, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!214 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !215, file: !132, line: 232)
!215 = !DISubprogram(name: "isinf", linkageName: "_ZL5isinff", scope: !132, file: !132, line: 100, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!216 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !217, file: !132, line: 233)
!217 = !DISubprogram(name: "isless", linkageName: "_ZL6islessff", scope: !132, file: !132, line: 104, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!218 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !219, file: !132, line: 234)
!219 = !DISubprogram(name: "islessequal", linkageName: "_ZL11islessequalff", scope: !132, file: !132, line: 103, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!220 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !221, file: !132, line: 235)
!221 = !DISubprogram(name: "islessgreater", linkageName: "_ZL13islessgreaterff", scope: !132, file: !132, line: 106, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!222 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !223, file: !132, line: 236)
!223 = !DISubprogram(name: "isnan", linkageName: "_ZL5isnanf", scope: !132, file: !132, line: 111, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!224 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !225, file: !132, line: 237)
!225 = !DISubprogram(name: "isnormal", linkageName: "_ZL8isnormalf", scope: !132, file: !132, line: 113, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!226 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !227, file: !132, line: 238)
!227 = !DISubprogram(name: "isunordered", linkageName: "_ZL11isunorderedff", scope: !132, file: !132, line: 115, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!228 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !229, file: !132, line: 239)
!229 = !DISubprogram(name: "labs", linkageName: "_ZL4labsl", scope: !132, file: !132, line: 116, type: !230, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!230 = !DISubroutineType(types: !231)
!231 = !{!232, !232}
!232 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!233 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !234, file: !132, line: 240)
!234 = !DISubprogram(name: "ldexp", linkageName: "_ZL5ldexpfi", scope: !132, file: !132, line: 118, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!235 = !DISubroutineType(types: !236)
!236 = !{!7, !7, !135}
!237 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !238, file: !132, line: 241)
!238 = !DISubprogram(name: "lgamma", linkageName: "_ZL6lgammaf", scope: !132, file: !132, line: 120, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!239 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !240, file: !132, line: 242)
!240 = !DISubprogram(name: "llabs", linkageName: "_ZL5llabsx", scope: !132, file: !132, line: 121, type: !241, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!241 = !DISubroutineType(types: !242)
!242 = !{!243, !243}
!243 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!244 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !245, file: !132, line: 243)
!245 = !DISubprogram(name: "llrint", linkageName: "_ZL6llrintf", scope: !132, file: !132, line: 123, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!246 = !DISubroutineType(types: !247)
!247 = !{!243, !7}
!248 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !249, file: !132, line: 244)
!249 = !DISubprogram(name: "log", linkageName: "_ZL3logf", scope: !132, file: !132, line: 133, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!250 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !251, file: !132, line: 245)
!251 = !DISubprogram(name: "log10", linkageName: "_ZL5log10f", scope: !132, file: !132, line: 125, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!252 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !253, file: !132, line: 246)
!253 = !DISubprogram(name: "log1p", linkageName: "_ZL5log1pf", scope: !132, file: !132, line: 127, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!254 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !255, file: !132, line: 247)
!255 = !DISubprogram(name: "log2", linkageName: "_ZL4log2f", scope: !132, file: !132, line: 129, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!256 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !257, file: !132, line: 248)
!257 = !DISubprogram(name: "logb", linkageName: "_ZL4logbf", scope: !132, file: !132, line: 131, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!258 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !259, file: !132, line: 249)
!259 = !DISubprogram(name: "lrint", linkageName: "_ZL5lrintf", scope: !132, file: !132, line: 135, type: !260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!260 = !DISubroutineType(types: !261)
!261 = !{!232, !7}
!262 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !263, file: !132, line: 250)
!263 = !DISubprogram(name: "lround", linkageName: "_ZL6lroundf", scope: !132, file: !132, line: 137, type: !260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!264 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !265, file: !132, line: 251)
!265 = !DISubprogram(name: "llround", linkageName: "_ZL7llroundf", scope: !132, file: !132, line: 138, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!266 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !267, file: !132, line: 252)
!267 = !DISubprogram(name: "modf", linkageName: "_ZL4modffPf", scope: !132, file: !132, line: 140, type: !268, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!268 = !DISubroutineType(types: !269)
!269 = !{!7, !7, !6}
!270 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !271, file: !132, line: 253)
!271 = !DISubprogram(name: "nan", linkageName: "_ZL3nanPKc", scope: !132, file: !132, line: 141, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!272 = !DISubroutineType(types: !273)
!273 = !{!274, !275}
!274 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 64)
!276 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !277)
!277 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!278 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !279, file: !132, line: 254)
!279 = !DISubprogram(name: "nanf", linkageName: "_ZL4nanfPKc", scope: !132, file: !132, line: 142, type: !280, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!280 = !DISubroutineType(types: !281)
!281 = !{!7, !275}
!282 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !283, file: !132, line: 255)
!283 = !DISubprogram(name: "nearbyint", linkageName: "_ZL9nearbyintf", scope: !132, file: !132, line: 144, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!284 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !285, file: !132, line: 256)
!285 = !DISubprogram(name: "nextafter", linkageName: "_ZL9nextafterff", scope: !132, file: !132, line: 146, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!286 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !287, file: !132, line: 257)
!287 = !DISubprogram(name: "pow", linkageName: "_ZL3powfi", scope: !132, file: !132, line: 150, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!288 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !289, file: !132, line: 258)
!289 = !DISubprogram(name: "remainder", linkageName: "_ZL9remainderff", scope: !132, file: !132, line: 152, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!290 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !291, file: !132, line: 259)
!291 = !DISubprogram(name: "remquo", linkageName: "_ZL6remquoffPi", scope: !132, file: !132, line: 154, type: !292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!292 = !DISubroutineType(types: !293)
!293 = !{!7, !7, !7, !198}
!294 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !295, file: !132, line: 260)
!295 = !DISubprogram(name: "rint", linkageName: "_ZL4rintf", scope: !132, file: !132, line: 156, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!296 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !297, file: !132, line: 261)
!297 = !DISubprogram(name: "round", linkageName: "_ZL5roundf", scope: !132, file: !132, line: 158, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!298 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !299, file: !132, line: 262)
!299 = !DISubprogram(name: "scalbln", linkageName: "_ZL7scalblnfl", scope: !132, file: !132, line: 160, type: !300, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!300 = !DISubroutineType(types: !301)
!301 = !{!7, !7, !232}
!302 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !303, file: !132, line: 263)
!303 = !DISubprogram(name: "scalbn", linkageName: "_ZL6scalbnfi", scope: !132, file: !132, line: 162, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!304 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !305, file: !132, line: 264)
!305 = !DISubprogram(name: "signbit", linkageName: "_ZL7signbitf", scope: !132, file: !132, line: 167, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!306 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !307, file: !132, line: 265)
!307 = !DISubprogram(name: "sin", linkageName: "_ZL3sinf", scope: !132, file: !132, line: 169, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!308 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !309, file: !132, line: 266)
!309 = !DISubprogram(name: "sinh", linkageName: "_ZL4sinhf", scope: !132, file: !132, line: 171, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!310 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !311, file: !132, line: 267)
!311 = !DISubprogram(name: "sqrt", linkageName: "_ZL4sqrtf", scope: !132, file: !132, line: 173, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!312 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !313, file: !132, line: 268)
!313 = !DISubprogram(name: "tan", linkageName: "_ZL3tanf", scope: !132, file: !132, line: 175, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!314 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !315, file: !132, line: 269)
!315 = distinct !DISubprogram(name: "tanh", linkageName: "_ZL4tanhf", scope: !316, file: !316, line: 176, type: !138, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !8, retainedNodes: !317)
!316 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!317 = !{}
!318 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !319, file: !132, line: 270)
!319 = !DISubprogram(name: "tgamma", linkageName: "_ZL6tgammaf", scope: !132, file: !132, line: 179, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!320 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !321, file: !132, line: 271)
!321 = !DISubprogram(name: "trunc", linkageName: "_ZL5truncf", scope: !132, file: !132, line: 181, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!322 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !323, file: !325, line: 52)
!323 = !DISubprogram(name: "abs", scope: !324, file: !324, line: 980, type: !133, flags: DIFlagPrototyped, spFlags: 0)
!324 = !DIFile(filename: "/usr/include/stdlib.h", directory: "")
!325 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/bits/std_abs.h", directory: "")
!326 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !327, file: !331, line: 89)
!327 = !DISubprogram(name: "acos", scope: !328, file: !328, line: 53, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!328 = !DIFile(filename: "/usr/include/bits/mathcalls.h", directory: "")
!329 = !DISubroutineType(types: !330)
!330 = !{!274, !274}
!331 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cmath", directory: "")
!332 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !333, file: !331, line: 108)
!333 = !DISubprogram(name: "asin", scope: !328, file: !328, line: 55, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!334 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !335, file: !331, line: 127)
!335 = !DISubprogram(name: "atan", scope: !328, file: !328, line: 57, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!336 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !337, file: !331, line: 146)
!337 = !DISubprogram(name: "atan2", scope: !328, file: !328, line: 59, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!338 = !DISubroutineType(types: !339)
!339 = !{!274, !274, !274}
!340 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !341, file: !331, line: 158)
!341 = !DISubprogram(name: "ceil", scope: !328, file: !328, line: 174, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!342 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !343, file: !331, line: 177)
!343 = !DISubprogram(name: "cos", scope: !328, file: !328, line: 62, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!344 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !345, file: !331, line: 196)
!345 = !DISubprogram(name: "cosh", scope: !328, file: !328, line: 71, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!346 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !347, file: !331, line: 215)
!347 = !DISubprogram(name: "exp", scope: !328, file: !328, line: 95, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!348 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !349, file: !331, line: 234)
!349 = !DISubprogram(name: "fabs", scope: !328, file: !328, line: 177, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!350 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !351, file: !331, line: 253)
!351 = !DISubprogram(name: "floor", scope: !328, file: !328, line: 180, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!352 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !353, file: !331, line: 272)
!353 = !DISubprogram(name: "fmod", scope: !328, file: !328, line: 183, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!354 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !355, file: !331, line: 284)
!355 = !DISubprogram(name: "frexp", scope: !328, file: !328, line: 98, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!356 = !DISubroutineType(types: !357)
!357 = !{!274, !274, !198}
!358 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !359, file: !331, line: 303)
!359 = !DISubprogram(name: "ldexp", scope: !328, file: !328, line: 101, type: !360, flags: DIFlagPrototyped, spFlags: 0)
!360 = !DISubroutineType(types: !361)
!361 = !{!274, !274, !135}
!362 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !363, file: !331, line: 322)
!363 = !DISubprogram(name: "log", scope: !328, file: !328, line: 104, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!364 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !365, file: !331, line: 341)
!365 = !DISubprogram(name: "log10", scope: !328, file: !328, line: 107, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!366 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !367, file: !331, line: 360)
!367 = !DISubprogram(name: "modf", scope: !328, file: !328, line: 110, type: !368, flags: DIFlagPrototyped, spFlags: 0)
!368 = !DISubroutineType(types: !369)
!369 = !{!274, !274, !370}
!370 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !274, size: 64)
!371 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !372, file: !331, line: 372)
!372 = !DISubprogram(name: "pow", scope: !328, file: !328, line: 155, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!373 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !374, file: !331, line: 400)
!374 = !DISubprogram(name: "sin", scope: !328, file: !328, line: 64, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!375 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !376, file: !331, line: 419)
!376 = !DISubprogram(name: "sinh", scope: !328, file: !328, line: 73, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!377 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !378, file: !331, line: 438)
!378 = !DISubprogram(name: "sqrt", scope: !328, file: !328, line: 158, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!379 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !380, file: !331, line: 457)
!380 = !DISubprogram(name: "tan", scope: !328, file: !328, line: 66, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!381 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !382, file: !331, line: 476)
!382 = !DISubprogram(name: "tanh", scope: !328, file: !328, line: 75, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!383 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !384, file: !331, line: 1820)
!384 = !DISubprogram(name: "acosf", scope: !328, file: !328, line: 53, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!385 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !386, file: !331, line: 1823)
!386 = !DISubprogram(name: "acosl", scope: !328, file: !328, line: 53, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!387 = !DISubroutineType(types: !388)
!388 = !{!389, !389}
!389 = !DIBasicType(name: "long double", size: 64, encoding: DW_ATE_float)
!390 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !391, file: !331, line: 1827)
!391 = !DISubprogram(name: "asinf", scope: !328, file: !328, line: 55, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!392 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !393, file: !331, line: 1830)
!393 = !DISubprogram(name: "asinl", scope: !328, file: !328, line: 55, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!394 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !395, file: !331, line: 1834)
!395 = !DISubprogram(name: "atanf", scope: !328, file: !328, line: 57, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!396 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !397, file: !331, line: 1837)
!397 = !DISubprogram(name: "atanl", scope: !328, file: !328, line: 57, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!398 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !399, file: !331, line: 1841)
!399 = !DISubprogram(name: "atan2f", scope: !328, file: !328, line: 59, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!400 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !401, file: !331, line: 1844)
!401 = !DISubprogram(name: "atan2l", scope: !328, file: !328, line: 59, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!402 = !DISubroutineType(types: !403)
!403 = !{!389, !389, !389}
!404 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !405, file: !331, line: 1848)
!405 = !DISubprogram(name: "ceilf", scope: !328, file: !328, line: 174, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!406 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !407, file: !331, line: 1851)
!407 = !DISubprogram(name: "ceill", scope: !328, file: !328, line: 174, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!408 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !409, file: !331, line: 1855)
!409 = !DISubprogram(name: "cosf", scope: !328, file: !328, line: 62, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!410 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !411, file: !331, line: 1858)
!411 = !DISubprogram(name: "cosl", scope: !328, file: !328, line: 62, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!412 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !413, file: !331, line: 1862)
!413 = !DISubprogram(name: "coshf", scope: !328, file: !328, line: 71, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!414 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !415, file: !331, line: 1865)
!415 = !DISubprogram(name: "coshl", scope: !328, file: !328, line: 71, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!416 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !417, file: !331, line: 1869)
!417 = !DISubprogram(name: "expf", scope: !328, file: !328, line: 95, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!418 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !419, file: !331, line: 1872)
!419 = !DISubprogram(name: "expl", scope: !328, file: !328, line: 95, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!420 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !421, file: !331, line: 1876)
!421 = !DISubprogram(name: "fabsf", scope: !328, file: !328, line: 177, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!422 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !423, file: !331, line: 1879)
!423 = !DISubprogram(name: "fabsl", scope: !328, file: !328, line: 177, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!424 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !425, file: !331, line: 1883)
!425 = !DISubprogram(name: "floorf", scope: !328, file: !328, line: 180, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!426 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !427, file: !331, line: 1886)
!427 = !DISubprogram(name: "floorl", scope: !328, file: !328, line: 180, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!428 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !429, file: !331, line: 1890)
!429 = !DISubprogram(name: "fmodf", scope: !328, file: !328, line: 183, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!430 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !431, file: !331, line: 1893)
!431 = !DISubprogram(name: "fmodl", scope: !328, file: !328, line: 183, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!432 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !433, file: !331, line: 1897)
!433 = !DISubprogram(name: "frexpf", scope: !328, file: !328, line: 98, type: !196, flags: DIFlagPrototyped, spFlags: 0)
!434 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !435, file: !331, line: 1900)
!435 = !DISubprogram(name: "frexpl", scope: !328, file: !328, line: 98, type: !436, flags: DIFlagPrototyped, spFlags: 0)
!436 = !DISubroutineType(types: !437)
!437 = !{!389, !389, !198}
!438 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !439, file: !331, line: 1904)
!439 = !DISubprogram(name: "ldexpf", scope: !328, file: !328, line: 101, type: !235, flags: DIFlagPrototyped, spFlags: 0)
!440 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !441, file: !331, line: 1907)
!441 = !DISubprogram(name: "ldexpl", scope: !328, file: !328, line: 101, type: !442, flags: DIFlagPrototyped, spFlags: 0)
!442 = !DISubroutineType(types: !443)
!443 = !{!389, !389, !135}
!444 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !445, file: !331, line: 1911)
!445 = !DISubprogram(name: "logf", scope: !328, file: !328, line: 104, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!446 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !447, file: !331, line: 1914)
!447 = !DISubprogram(name: "logl", scope: !328, file: !328, line: 104, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!448 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !449, file: !331, line: 1918)
!449 = !DISubprogram(name: "log10f", scope: !328, file: !328, line: 107, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!450 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !451, file: !331, line: 1921)
!451 = !DISubprogram(name: "log10l", scope: !328, file: !328, line: 107, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!452 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !453, file: !331, line: 1925)
!453 = !DISubprogram(name: "modff", scope: !328, file: !328, line: 110, type: !268, flags: DIFlagPrototyped, spFlags: 0)
!454 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !455, file: !331, line: 1928)
!455 = !DISubprogram(name: "modfl", scope: !328, file: !328, line: 110, type: !456, flags: DIFlagPrototyped, spFlags: 0)
!456 = !DISubroutineType(types: !457)
!457 = !{!389, !389, !458}
!458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !389, size: 64)
!459 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !460, file: !331, line: 1932)
!460 = !DISubprogram(name: "powf", scope: !328, file: !328, line: 155, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!461 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !462, file: !331, line: 1935)
!462 = !DISubprogram(name: "powl", scope: !328, file: !328, line: 155, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!463 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !464, file: !331, line: 1939)
!464 = !DISubprogram(name: "sinf", scope: !328, file: !328, line: 64, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!465 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !466, file: !331, line: 1942)
!466 = !DISubprogram(name: "sinl", scope: !328, file: !328, line: 64, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!467 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !468, file: !331, line: 1946)
!468 = !DISubprogram(name: "sinhf", scope: !328, file: !328, line: 73, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!469 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !470, file: !331, line: 1949)
!470 = !DISubprogram(name: "sinhl", scope: !328, file: !328, line: 73, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!471 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !472, file: !331, line: 1953)
!472 = !DISubprogram(name: "sqrtf", scope: !328, file: !328, line: 158, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!473 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !474, file: !331, line: 1956)
!474 = !DISubprogram(name: "sqrtl", scope: !328, file: !328, line: 158, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!475 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !476, file: !331, line: 1960)
!476 = !DISubprogram(name: "tanf", scope: !328, file: !328, line: 66, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!477 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !478, file: !331, line: 1963)
!478 = !DISubprogram(name: "tanl", scope: !328, file: !328, line: 66, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!479 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !480, file: !331, line: 1967)
!480 = !DISubprogram(name: "tanhf", scope: !328, file: !328, line: 75, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!481 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !482, file: !331, line: 1970)
!482 = !DISubprogram(name: "tanhl", scope: !328, file: !328, line: 75, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!483 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !484, file: !331, line: 2085)
!484 = !DIDerivedType(tag: DW_TAG_typedef, name: "double_t", file: !485, line: 164, baseType: !274)
!485 = !DIFile(filename: "/usr/include/math.h", directory: "")
!486 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !487, file: !331, line: 2086)
!487 = !DIDerivedType(tag: DW_TAG_typedef, name: "float_t", file: !485, line: 163, baseType: !7)
!488 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !489, file: !331, line: 2090)
!489 = !DISubprogram(name: "acosh", scope: !328, file: !328, line: 85, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!490 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !491, file: !331, line: 2091)
!491 = !DISubprogram(name: "acoshf", scope: !328, file: !328, line: 85, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!492 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !493, file: !331, line: 2092)
!493 = !DISubprogram(name: "acoshl", scope: !328, file: !328, line: 85, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!494 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !495, file: !331, line: 2094)
!495 = !DISubprogram(name: "asinh", scope: !328, file: !328, line: 87, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!496 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !497, file: !331, line: 2095)
!497 = !DISubprogram(name: "asinhf", scope: !328, file: !328, line: 87, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!498 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !499, file: !331, line: 2096)
!499 = !DISubprogram(name: "asinhl", scope: !328, file: !328, line: 87, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!500 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !501, file: !331, line: 2098)
!501 = !DISubprogram(name: "atanh", scope: !328, file: !328, line: 89, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!502 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !503, file: !331, line: 2099)
!503 = !DISubprogram(name: "atanhf", scope: !328, file: !328, line: 89, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!504 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !505, file: !331, line: 2100)
!505 = !DISubprogram(name: "atanhl", scope: !328, file: !328, line: 89, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!506 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !507, file: !331, line: 2102)
!507 = !DISubprogram(name: "cbrt", scope: !328, file: !328, line: 167, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!508 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !509, file: !331, line: 2103)
!509 = !DISubprogram(name: "cbrtf", scope: !328, file: !328, line: 167, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!510 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !511, file: !331, line: 2104)
!511 = !DISubprogram(name: "cbrtl", scope: !328, file: !328, line: 167, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!512 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !513, file: !331, line: 2106)
!513 = !DISubprogram(name: "copysign", scope: !328, file: !328, line: 213, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!514 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !515, file: !331, line: 2107)
!515 = !DISubprogram(name: "copysignf", scope: !328, file: !328, line: 213, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!516 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !517, file: !331, line: 2108)
!517 = !DISubprogram(name: "copysignl", scope: !328, file: !328, line: 213, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!518 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !519, file: !331, line: 2110)
!519 = !DISubprogram(name: "erf", scope: !328, file: !328, line: 246, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!520 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !521, file: !331, line: 2111)
!521 = !DISubprogram(name: "erff", scope: !328, file: !328, line: 246, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!522 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !523, file: !331, line: 2112)
!523 = !DISubprogram(name: "erfl", scope: !328, file: !328, line: 246, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!524 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !525, file: !331, line: 2114)
!525 = !DISubprogram(name: "erfc", scope: !328, file: !328, line: 247, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!526 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !527, file: !331, line: 2115)
!527 = !DISubprogram(name: "erfcf", scope: !328, file: !328, line: 247, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!528 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !529, file: !331, line: 2116)
!529 = !DISubprogram(name: "erfcl", scope: !328, file: !328, line: 247, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!530 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !531, file: !331, line: 2118)
!531 = !DISubprogram(name: "exp2", scope: !328, file: !328, line: 145, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!532 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !533, file: !331, line: 2119)
!533 = !DISubprogram(name: "exp2f", scope: !328, file: !328, line: 145, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!534 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !535, file: !331, line: 2120)
!535 = !DISubprogram(name: "exp2l", scope: !328, file: !328, line: 145, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!536 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !537, file: !331, line: 2122)
!537 = !DISubprogram(name: "expm1", scope: !328, file: !328, line: 134, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!538 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !539, file: !331, line: 2123)
!539 = !DISubprogram(name: "expm1f", scope: !328, file: !328, line: 134, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!540 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !541, file: !331, line: 2124)
!541 = !DISubprogram(name: "expm1l", scope: !328, file: !328, line: 134, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!542 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !543, file: !331, line: 2126)
!543 = !DISubprogram(name: "fdim", scope: !328, file: !328, line: 344, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!544 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !545, file: !331, line: 2127)
!545 = !DISubprogram(name: "fdimf", scope: !328, file: !328, line: 344, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!546 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !547, file: !331, line: 2128)
!547 = !DISubprogram(name: "fdiml", scope: !328, file: !328, line: 344, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!548 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !549, file: !331, line: 2130)
!549 = !DISubprogram(name: "fma", scope: !328, file: !328, line: 355, type: !550, flags: DIFlagPrototyped, spFlags: 0)
!550 = !DISubroutineType(types: !551)
!551 = !{!274, !274, !274, !274}
!552 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !553, file: !331, line: 2131)
!553 = !DISubprogram(name: "fmaf", scope: !328, file: !328, line: 355, type: !182, flags: DIFlagPrototyped, spFlags: 0)
!554 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !555, file: !331, line: 2132)
!555 = !DISubprogram(name: "fmal", scope: !328, file: !328, line: 355, type: !556, flags: DIFlagPrototyped, spFlags: 0)
!556 = !DISubroutineType(types: !557)
!557 = !{!389, !389, !389, !389}
!558 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !559, file: !331, line: 2134)
!559 = !DISubprogram(name: "fmax", scope: !328, file: !328, line: 348, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!560 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !561, file: !331, line: 2135)
!561 = !DISubprogram(name: "fmaxf", scope: !328, file: !328, line: 348, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!562 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !563, file: !331, line: 2136)
!563 = !DISubprogram(name: "fmaxl", scope: !328, file: !328, line: 348, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!564 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !565, file: !331, line: 2138)
!565 = !DISubprogram(name: "fmin", scope: !328, file: !328, line: 351, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!566 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !567, file: !331, line: 2139)
!567 = !DISubprogram(name: "fminf", scope: !328, file: !328, line: 351, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!568 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !569, file: !331, line: 2140)
!569 = !DISubprogram(name: "fminl", scope: !328, file: !328, line: 351, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!570 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !571, file: !331, line: 2142)
!571 = !DISubprogram(name: "hypot", scope: !328, file: !328, line: 162, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!572 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !573, file: !331, line: 2143)
!573 = !DISubprogram(name: "hypotf", scope: !328, file: !328, line: 162, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!574 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !575, file: !331, line: 2144)
!575 = !DISubprogram(name: "hypotl", scope: !328, file: !328, line: 162, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!576 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !577, file: !331, line: 2146)
!577 = !DISubprogram(name: "ilogb", scope: !328, file: !328, line: 298, type: !578, flags: DIFlagPrototyped, spFlags: 0)
!578 = !DISubroutineType(types: !579)
!579 = !{!135, !274}
!580 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !581, file: !331, line: 2147)
!581 = !DISubprogram(name: "ilogbf", scope: !328, file: !328, line: 298, type: !192, flags: DIFlagPrototyped, spFlags: 0)
!582 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !583, file: !331, line: 2148)
!583 = !DISubprogram(name: "ilogbl", scope: !328, file: !328, line: 298, type: !584, flags: DIFlagPrototyped, spFlags: 0)
!584 = !DISubroutineType(types: !585)
!585 = !{!135, !389}
!586 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !587, file: !331, line: 2150)
!587 = !DISubprogram(name: "lgamma", scope: !328, file: !328, line: 248, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!588 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !589, file: !331, line: 2151)
!589 = !DISubprogram(name: "lgammaf", scope: !328, file: !328, line: 248, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!590 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !591, file: !331, line: 2152)
!591 = !DISubprogram(name: "lgammal", scope: !328, file: !328, line: 248, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!592 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !593, file: !331, line: 2155)
!593 = !DISubprogram(name: "llrint", scope: !328, file: !328, line: 334, type: !594, flags: DIFlagPrototyped, spFlags: 0)
!594 = !DISubroutineType(types: !595)
!595 = !{!243, !274}
!596 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !597, file: !331, line: 2156)
!597 = !DISubprogram(name: "llrintf", scope: !328, file: !328, line: 334, type: !246, flags: DIFlagPrototyped, spFlags: 0)
!598 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !599, file: !331, line: 2157)
!599 = !DISubprogram(name: "llrintl", scope: !328, file: !328, line: 334, type: !600, flags: DIFlagPrototyped, spFlags: 0)
!600 = !DISubroutineType(types: !601)
!601 = !{!243, !389}
!602 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !603, file: !331, line: 2159)
!603 = !DISubprogram(name: "llround", scope: !328, file: !328, line: 340, type: !594, flags: DIFlagPrototyped, spFlags: 0)
!604 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !605, file: !331, line: 2160)
!605 = !DISubprogram(name: "llroundf", scope: !328, file: !328, line: 340, type: !246, flags: DIFlagPrototyped, spFlags: 0)
!606 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !607, file: !331, line: 2161)
!607 = !DISubprogram(name: "llroundl", scope: !328, file: !328, line: 340, type: !600, flags: DIFlagPrototyped, spFlags: 0)
!608 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !609, file: !331, line: 2164)
!609 = !DISubprogram(name: "log1p", scope: !328, file: !328, line: 137, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!610 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !611, file: !331, line: 2165)
!611 = !DISubprogram(name: "log1pf", scope: !328, file: !328, line: 137, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!612 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !613, file: !331, line: 2166)
!613 = !DISubprogram(name: "log1pl", scope: !328, file: !328, line: 137, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!614 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !615, file: !331, line: 2168)
!615 = !DISubprogram(name: "log2", scope: !328, file: !328, line: 148, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!616 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !617, file: !331, line: 2169)
!617 = !DISubprogram(name: "log2f", scope: !328, file: !328, line: 148, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!618 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !619, file: !331, line: 2170)
!619 = !DISubprogram(name: "log2l", scope: !328, file: !328, line: 148, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!620 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !621, file: !331, line: 2172)
!621 = !DISubprogram(name: "logb", scope: !328, file: !328, line: 140, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!622 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !623, file: !331, line: 2173)
!623 = !DISubprogram(name: "logbf", scope: !328, file: !328, line: 140, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!624 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !625, file: !331, line: 2174)
!625 = !DISubprogram(name: "logbl", scope: !328, file: !328, line: 140, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!626 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !627, file: !331, line: 2176)
!627 = !DISubprogram(name: "lrint", scope: !328, file: !328, line: 332, type: !628, flags: DIFlagPrototyped, spFlags: 0)
!628 = !DISubroutineType(types: !629)
!629 = !{!232, !274}
!630 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !631, file: !331, line: 2177)
!631 = !DISubprogram(name: "lrintf", scope: !328, file: !328, line: 332, type: !260, flags: DIFlagPrototyped, spFlags: 0)
!632 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !633, file: !331, line: 2178)
!633 = !DISubprogram(name: "lrintl", scope: !328, file: !328, line: 332, type: !634, flags: DIFlagPrototyped, spFlags: 0)
!634 = !DISubroutineType(types: !635)
!635 = !{!232, !389}
!636 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !637, file: !331, line: 2180)
!637 = !DISubprogram(name: "lround", scope: !328, file: !328, line: 338, type: !628, flags: DIFlagPrototyped, spFlags: 0)
!638 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !639, file: !331, line: 2181)
!639 = !DISubprogram(name: "lroundf", scope: !328, file: !328, line: 338, type: !260, flags: DIFlagPrototyped, spFlags: 0)
!640 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !641, file: !331, line: 2182)
!641 = !DISubprogram(name: "lroundl", scope: !328, file: !328, line: 338, type: !634, flags: DIFlagPrototyped, spFlags: 0)
!642 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !643, file: !331, line: 2184)
!643 = !DISubprogram(name: "nan", scope: !328, file: !328, line: 218, type: !272, flags: DIFlagPrototyped, spFlags: 0)
!644 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !645, file: !331, line: 2185)
!645 = !DISubprogram(name: "nanf", scope: !328, file: !328, line: 218, type: !280, flags: DIFlagPrototyped, spFlags: 0)
!646 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !647, file: !331, line: 2186)
!647 = !DISubprogram(name: "nanl", scope: !328, file: !328, line: 218, type: !648, flags: DIFlagPrototyped, spFlags: 0)
!648 = !DISubroutineType(types: !649)
!649 = !{!389, !275}
!650 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !651, file: !331, line: 2188)
!651 = !DISubprogram(name: "nearbyint", scope: !328, file: !328, line: 312, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!652 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !653, file: !331, line: 2189)
!653 = !DISubprogram(name: "nearbyintf", scope: !328, file: !328, line: 312, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!654 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !655, file: !331, line: 2190)
!655 = !DISubprogram(name: "nearbyintl", scope: !328, file: !328, line: 312, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!656 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !657, file: !331, line: 2192)
!657 = !DISubprogram(name: "nextafter", scope: !328, file: !328, line: 277, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!658 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !659, file: !331, line: 2193)
!659 = !DISubprogram(name: "nextafterf", scope: !328, file: !328, line: 277, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!660 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !661, file: !331, line: 2194)
!661 = !DISubprogram(name: "nextafterl", scope: !328, file: !328, line: 277, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!662 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !663, file: !331, line: 2196)
!663 = !DISubprogram(name: "nexttoward", scope: !328, file: !328, line: 279, type: !664, flags: DIFlagPrototyped, spFlags: 0)
!664 = !DISubroutineType(types: !665)
!665 = !{!274, !274, !389}
!666 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !667, file: !331, line: 2197)
!667 = !DISubprogram(name: "nexttowardf", scope: !328, file: !328, line: 279, type: !668, flags: DIFlagPrototyped, spFlags: 0)
!668 = !DISubroutineType(types: !669)
!669 = !{!7, !7, !389}
!670 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !671, file: !331, line: 2198)
!671 = !DISubprogram(name: "nexttowardl", scope: !328, file: !328, line: 279, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!672 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !673, file: !331, line: 2200)
!673 = !DISubprogram(name: "remainder", scope: !328, file: !328, line: 290, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!674 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !675, file: !331, line: 2201)
!675 = !DISubprogram(name: "remainderf", scope: !328, file: !328, line: 290, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!676 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !677, file: !331, line: 2202)
!677 = !DISubprogram(name: "remainderl", scope: !328, file: !328, line: 290, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!678 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !679, file: !331, line: 2204)
!679 = !DISubprogram(name: "remquo", scope: !328, file: !328, line: 325, type: !680, flags: DIFlagPrototyped, spFlags: 0)
!680 = !DISubroutineType(types: !681)
!681 = !{!274, !274, !274, !198}
!682 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !683, file: !331, line: 2205)
!683 = !DISubprogram(name: "remquof", scope: !328, file: !328, line: 325, type: !292, flags: DIFlagPrototyped, spFlags: 0)
!684 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !685, file: !331, line: 2206)
!685 = !DISubprogram(name: "remquol", scope: !328, file: !328, line: 325, type: !686, flags: DIFlagPrototyped, spFlags: 0)
!686 = !DISubroutineType(types: !687)
!687 = !{!389, !389, !389, !198}
!688 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !689, file: !331, line: 2208)
!689 = !DISubprogram(name: "rint", scope: !328, file: !328, line: 274, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!690 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !691, file: !331, line: 2209)
!691 = !DISubprogram(name: "rintf", scope: !328, file: !328, line: 274, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!692 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !693, file: !331, line: 2210)
!693 = !DISubprogram(name: "rintl", scope: !328, file: !328, line: 274, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!694 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !695, file: !331, line: 2212)
!695 = !DISubprogram(name: "round", scope: !328, file: !328, line: 316, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!696 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !697, file: !331, line: 2213)
!697 = !DISubprogram(name: "roundf", scope: !328, file: !328, line: 316, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!698 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !699, file: !331, line: 2214)
!699 = !DISubprogram(name: "roundl", scope: !328, file: !328, line: 316, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!700 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !701, file: !331, line: 2216)
!701 = !DISubprogram(name: "scalbln", scope: !328, file: !328, line: 308, type: !702, flags: DIFlagPrototyped, spFlags: 0)
!702 = !DISubroutineType(types: !703)
!703 = !{!274, !274, !232}
!704 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !705, file: !331, line: 2217)
!705 = !DISubprogram(name: "scalblnf", scope: !328, file: !328, line: 308, type: !300, flags: DIFlagPrototyped, spFlags: 0)
!706 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !707, file: !331, line: 2218)
!707 = !DISubprogram(name: "scalblnl", scope: !328, file: !328, line: 308, type: !708, flags: DIFlagPrototyped, spFlags: 0)
!708 = !DISubroutineType(types: !709)
!709 = !{!389, !389, !232}
!710 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !711, file: !331, line: 2220)
!711 = !DISubprogram(name: "scalbn", scope: !328, file: !328, line: 294, type: !360, flags: DIFlagPrototyped, spFlags: 0)
!712 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !713, file: !331, line: 2221)
!713 = !DISubprogram(name: "scalbnf", scope: !328, file: !328, line: 294, type: !235, flags: DIFlagPrototyped, spFlags: 0)
!714 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !715, file: !331, line: 2222)
!715 = !DISubprogram(name: "scalbnl", scope: !328, file: !328, line: 294, type: !442, flags: DIFlagPrototyped, spFlags: 0)
!716 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !717, file: !331, line: 2224)
!717 = !DISubprogram(name: "tgamma", scope: !328, file: !328, line: 253, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!718 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !719, file: !331, line: 2225)
!719 = !DISubprogram(name: "tgammaf", scope: !328, file: !328, line: 253, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!720 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !721, file: !331, line: 2226)
!721 = !DISubprogram(name: "tgammal", scope: !328, file: !328, line: 253, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!722 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !723, file: !331, line: 2228)
!723 = !DISubprogram(name: "trunc", scope: !328, file: !328, line: 320, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!724 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !725, file: !331, line: 2229)
!725 = !DISubprogram(name: "truncf", scope: !328, file: !328, line: 320, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!726 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !727, file: !331, line: 2230)
!727 = !DISubprogram(name: "truncl", scope: !328, file: !328, line: 320, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!728 = !DIImportedEntity(tag: DW_TAG_imported_module, scope: !729, entity: !730, file: !731, line: 58)
!729 = !DINamespace(name: "__gnu_debug", scope: null)
!730 = !DINamespace(name: "__debug", scope: !130)
!731 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/debug/debug.h", directory: "")
!732 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !733, file: !735, line: 131)
!733 = !DIDerivedType(tag: DW_TAG_typedef, name: "div_t", file: !324, line: 63, baseType: !734)
!734 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !324, line: 59, size: 64, flags: DIFlagFwdDecl, identifier: "_ZTS5div_t")
!735 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cstdlib", directory: "")
!736 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !737, file: !735, line: 132)
!737 = !DIDerivedType(tag: DW_TAG_typedef, name: "ldiv_t", file: !324, line: 71, baseType: !738)
!738 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !324, line: 67, size: 128, flags: DIFlagTypePassByValue, elements: !739, identifier: "_ZTS6ldiv_t")
!739 = !{!740, !741}
!740 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !738, file: !324, line: 69, baseType: !232, size: 64)
!741 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !738, file: !324, line: 70, baseType: !232, size: 64, offset: 64)
!742 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !743, file: !735, line: 134)
!743 = !DISubprogram(name: "abort", scope: !324, file: !324, line: 730, type: !744, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!744 = !DISubroutineType(types: !745)
!745 = !{null}
!746 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !747, file: !735, line: 136)
!747 = !DISubprogram(name: "aligned_alloc", scope: !324, file: !324, line: 724, type: !748, flags: DIFlagPrototyped, spFlags: 0)
!748 = !DISubroutineType(types: !749)
!749 = !{!750, !751, !751}
!750 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!751 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !752, line: 18, baseType: !753)
!752 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__stddef_size_t.h", directory: "/home/john")
!753 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!754 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !755, file: !735, line: 138)
!755 = !DISubprogram(name: "atexit", scope: !324, file: !324, line: 734, type: !756, flags: DIFlagPrototyped, spFlags: 0)
!756 = !DISubroutineType(types: !757)
!757 = !{!135, !758}
!758 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !744, size: 64)
!759 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !760, file: !735, line: 141)
!760 = !DISubprogram(name: "at_quick_exit", scope: !324, file: !324, line: 739, type: !756, flags: DIFlagPrototyped, spFlags: 0)
!761 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !762, file: !735, line: 144)
!762 = !DISubprogram(name: "atof", scope: !324, file: !324, line: 102, type: !272, flags: DIFlagPrototyped, spFlags: 0)
!763 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !764, file: !735, line: 145)
!764 = !DISubprogram(name: "atoi", scope: !324, file: !324, line: 105, type: !765, flags: DIFlagPrototyped, spFlags: 0)
!765 = !DISubroutineType(types: !766)
!766 = !{!135, !275}
!767 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !768, file: !735, line: 146)
!768 = !DISubprogram(name: "atol", scope: !324, file: !324, line: 108, type: !769, flags: DIFlagPrototyped, spFlags: 0)
!769 = !DISubroutineType(types: !770)
!770 = !{!232, !275}
!771 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !772, file: !735, line: 147)
!772 = !DISubprogram(name: "bsearch", scope: !324, file: !324, line: 960, type: !773, flags: DIFlagPrototyped, spFlags: 0)
!773 = !DISubroutineType(types: !774)
!774 = !{!750, !775, !775, !751, !751, !777}
!775 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !776, size: 64)
!776 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!777 = !DIDerivedType(tag: DW_TAG_typedef, name: "__compar_fn_t", file: !324, line: 948, baseType: !778)
!778 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !779, size: 64)
!779 = !DISubroutineType(types: !780)
!780 = !{!135, !775, !775}
!781 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !782, file: !735, line: 148)
!782 = !DISubprogram(name: "calloc", scope: !324, file: !324, line: 675, type: !748, flags: DIFlagPrototyped, spFlags: 0)
!783 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !784, file: !735, line: 149)
!784 = !DISubprogram(name: "div", scope: !324, file: !324, line: 992, type: !785, flags: DIFlagPrototyped, spFlags: 0)
!785 = !DISubroutineType(types: !786)
!786 = !{!733, !135, !135}
!787 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !788, file: !735, line: 150)
!788 = !DISubprogram(name: "exit", scope: !324, file: !324, line: 756, type: !789, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!789 = !DISubroutineType(types: !790)
!790 = !{null, !135}
!791 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !792, file: !735, line: 151)
!792 = !DISubprogram(name: "free", scope: !324, file: !324, line: 687, type: !793, flags: DIFlagPrototyped, spFlags: 0)
!793 = !DISubroutineType(types: !794)
!794 = !{null, !750}
!795 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !796, file: !735, line: 152)
!796 = !DISubprogram(name: "getenv", scope: !324, file: !324, line: 773, type: !797, flags: DIFlagPrototyped, spFlags: 0)
!797 = !DISubroutineType(types: !798)
!798 = !{!799, !275}
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !277, size: 64)
!800 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !801, file: !735, line: 153)
!801 = !DISubprogram(name: "labs", scope: !324, file: !324, line: 981, type: !230, flags: DIFlagPrototyped, spFlags: 0)
!802 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !803, file: !735, line: 154)
!803 = !DISubprogram(name: "ldiv", scope: !324, file: !324, line: 994, type: !804, flags: DIFlagPrototyped, spFlags: 0)
!804 = !DISubroutineType(types: !805)
!805 = !{!737, !232, !232}
!806 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !807, file: !735, line: 155)
!807 = !DISubprogram(name: "malloc", scope: !324, file: !324, line: 672, type: !808, flags: DIFlagPrototyped, spFlags: 0)
!808 = !DISubroutineType(types: !809)
!809 = !{!750, !751}
!810 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !811, file: !735, line: 157)
!811 = !DISubprogram(name: "mblen", scope: !324, file: !324, line: 1062, type: !812, flags: DIFlagPrototyped, spFlags: 0)
!812 = !DISubroutineType(types: !813)
!813 = !{!135, !275, !751}
!814 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !815, file: !735, line: 158)
!815 = !DISubprogram(name: "mbstowcs", scope: !324, file: !324, line: 1073, type: !816, flags: DIFlagPrototyped, spFlags: 0)
!816 = !DISubroutineType(types: !817)
!817 = !{!751, !818, !821, !751}
!818 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !819)
!819 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !820, size: 64)
!820 = !DIBasicType(name: "wchar_t", size: 32, encoding: DW_ATE_signed)
!821 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !275)
!822 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !823, file: !735, line: 159)
!823 = !DISubprogram(name: "mbtowc", scope: !324, file: !324, line: 1065, type: !824, flags: DIFlagPrototyped, spFlags: 0)
!824 = !DISubroutineType(types: !825)
!825 = !{!135, !818, !821, !751}
!826 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !827, file: !735, line: 161)
!827 = !DISubprogram(name: "qsort", scope: !324, file: !324, line: 970, type: !828, flags: DIFlagPrototyped, spFlags: 0)
!828 = !DISubroutineType(types: !829)
!829 = !{null, !750, !751, !751, !777}
!830 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !831, file: !735, line: 164)
!831 = !DISubprogram(name: "quick_exit", scope: !324, file: !324, line: 762, type: !789, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!832 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !833, file: !735, line: 167)
!833 = !DISubprogram(name: "rand", scope: !324, file: !324, line: 573, type: !834, flags: DIFlagPrototyped, spFlags: 0)
!834 = !DISubroutineType(types: !835)
!835 = !{!135}
!836 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !837, file: !735, line: 168)
!837 = !DISubprogram(name: "realloc", scope: !324, file: !324, line: 683, type: !838, flags: DIFlagPrototyped, spFlags: 0)
!838 = !DISubroutineType(types: !839)
!839 = !{!750, !750, !751}
!840 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !841, file: !735, line: 169)
!841 = !DISubprogram(name: "srand", scope: !324, file: !324, line: 575, type: !842, flags: DIFlagPrototyped, spFlags: 0)
!842 = !DISubroutineType(types: !843)
!843 = !{null, !47}
!844 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !845, file: !735, line: 170)
!845 = !DISubprogram(name: "strtod", scope: !324, file: !324, line: 118, type: !846, flags: DIFlagPrototyped, spFlags: 0)
!846 = !DISubroutineType(types: !847)
!847 = !{!274, !821, !848}
!848 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !849)
!849 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !799, size: 64)
!850 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !851, file: !735, line: 171)
!851 = !DISubprogram(name: "strtol", linkageName: "__isoc23_strtol", scope: !324, file: !324, line: 215, type: !852, flags: DIFlagPrototyped, spFlags: 0)
!852 = !DISubroutineType(types: !853)
!853 = !{!232, !821, !848, !135}
!854 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !855, file: !735, line: 172)
!855 = !DISubprogram(name: "strtoul", linkageName: "__isoc23_strtoul", scope: !324, file: !324, line: 219, type: !856, flags: DIFlagPrototyped, spFlags: 0)
!856 = !DISubroutineType(types: !857)
!857 = !{!753, !821, !848, !135}
!858 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !859, file: !735, line: 173)
!859 = !DISubprogram(name: "system", scope: !324, file: !324, line: 923, type: !765, flags: DIFlagPrototyped, spFlags: 0)
!860 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !861, file: !735, line: 175)
!861 = !DISubprogram(name: "wcstombs", scope: !324, file: !324, line: 1077, type: !862, flags: DIFlagPrototyped, spFlags: 0)
!862 = !DISubroutineType(types: !863)
!863 = !{!751, !864, !865, !751}
!864 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !799)
!865 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !866)
!866 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !867, size: 64)
!867 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !820)
!868 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !869, file: !735, line: 176)
!869 = !DISubprogram(name: "wctomb", scope: !324, file: !324, line: 1069, type: !870, flags: DIFlagPrototyped, spFlags: 0)
!870 = !DISubroutineType(types: !871)
!871 = !{!135, !799, !820}
!872 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !874, file: !735, line: 204)
!873 = !DINamespace(name: "__gnu_cxx", scope: null)
!874 = !DIDerivedType(tag: DW_TAG_typedef, name: "lldiv_t", file: !324, line: 81, baseType: !875)
!875 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !324, line: 77, size: 128, flags: DIFlagTypePassByValue, elements: !876, identifier: "_ZTS7lldiv_t")
!876 = !{!877, !878}
!877 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !875, file: !324, line: 79, baseType: !243, size: 64)
!878 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !875, file: !324, line: 80, baseType: !243, size: 64, offset: 64)
!879 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !880, file: !735, line: 210)
!880 = !DISubprogram(name: "_Exit", scope: !324, file: !324, line: 768, type: !789, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!881 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !882, file: !735, line: 214)
!882 = !DISubprogram(name: "llabs", scope: !324, file: !324, line: 984, type: !241, flags: DIFlagPrototyped, spFlags: 0)
!883 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !884, file: !735, line: 220)
!884 = !DISubprogram(name: "lldiv", scope: !324, file: !324, line: 998, type: !885, flags: DIFlagPrototyped, spFlags: 0)
!885 = !DISubroutineType(types: !886)
!886 = !{!874, !243, !243}
!887 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !888, file: !735, line: 231)
!888 = !DISubprogram(name: "atoll", scope: !324, file: !324, line: 113, type: !889, flags: DIFlagPrototyped, spFlags: 0)
!889 = !DISubroutineType(types: !890)
!890 = !{!243, !275}
!891 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !892, file: !735, line: 232)
!892 = !DISubprogram(name: "strtoll", linkageName: "__isoc23_strtoll", scope: !324, file: !324, line: 238, type: !893, flags: DIFlagPrototyped, spFlags: 0)
!893 = !DISubroutineType(types: !894)
!894 = !{!243, !821, !848, !135}
!895 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !896, file: !735, line: 233)
!896 = !DISubprogram(name: "strtoull", linkageName: "__isoc23_strtoull", scope: !324, file: !324, line: 243, type: !897, flags: DIFlagPrototyped, spFlags: 0)
!897 = !DISubroutineType(types: !898)
!898 = !{!17, !821, !848, !135}
!899 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !900, file: !735, line: 235)
!900 = !DISubprogram(name: "strtof", scope: !324, file: !324, line: 124, type: !901, flags: DIFlagPrototyped, spFlags: 0)
!901 = !DISubroutineType(types: !902)
!902 = !{!7, !821, !848}
!903 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !904, file: !735, line: 236)
!904 = !DISubprogram(name: "strtold", scope: !324, file: !324, line: 127, type: !905, flags: DIFlagPrototyped, spFlags: 0)
!905 = !DISubroutineType(types: !906)
!906 = !{!389, !821, !848}
!907 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !874, file: !735, line: 244)
!908 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !880, file: !735, line: 246)
!909 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !882, file: !735, line: 248)
!910 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !911, file: !735, line: 249)
!911 = !DISubprogram(name: "div", linkageName: "_ZN9__gnu_cxx3divExx", scope: !873, file: !735, line: 217, type: !885, flags: DIFlagPrototyped, spFlags: 0)
!912 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !884, file: !735, line: 250)
!913 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !888, file: !735, line: 252)
!914 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !900, file: !735, line: 253)
!915 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !892, file: !735, line: 254)
!916 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !896, file: !735, line: 255)
!917 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !904, file: !735, line: 256)
!918 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !743, file: !919, line: 38)
!919 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/stdlib.h", directory: "")
!920 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !755, file: !919, line: 39)
!921 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !788, file: !919, line: 40)
!922 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !760, file: !919, line: 43)
!923 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !831, file: !919, line: 46)
!924 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !880, file: !919, line: 49)
!925 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !733, file: !919, line: 54)
!926 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !737, file: !919, line: 55)
!927 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !928, file: !919, line: 57)
!928 = !DISubprogram(name: "abs", linkageName: "_ZSt3absg", scope: !130, file: !325, line: 137, type: !929, flags: DIFlagPrototyped, spFlags: 0)
!929 = !DISubroutineType(types: !930)
!930 = !{!931, !931}
!931 = !DIBasicType(name: "__float128", size: 128, encoding: DW_ATE_float)
!932 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !762, file: !919, line: 58)
!933 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !764, file: !919, line: 59)
!934 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !768, file: !919, line: 60)
!935 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !772, file: !919, line: 61)
!936 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !782, file: !919, line: 62)
!937 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !911, file: !919, line: 63)
!938 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !792, file: !919, line: 64)
!939 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !796, file: !919, line: 65)
!940 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !801, file: !919, line: 66)
!941 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !803, file: !919, line: 67)
!942 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !807, file: !919, line: 68)
!943 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !811, file: !919, line: 70)
!944 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !815, file: !919, line: 71)
!945 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !823, file: !919, line: 72)
!946 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !827, file: !919, line: 74)
!947 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !833, file: !919, line: 75)
!948 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !837, file: !919, line: 76)
!949 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !841, file: !919, line: 77)
!950 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !845, file: !919, line: 78)
!951 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !851, file: !919, line: 79)
!952 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !855, file: !919, line: 80)
!953 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !859, file: !919, line: 81)
!954 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !861, file: !919, line: 83)
!955 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !869, file: !919, line: 84)
!956 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !957, file: !316, line: 443)
!957 = !DISubprogram(name: "acosf", linkageName: "_ZL5acosff", scope: !958, file: !958, line: 63, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!958 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!959 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !960, file: !316, line: 444)
!960 = !DISubprogram(name: "acoshf", linkageName: "_ZL6acoshff", scope: !958, file: !958, line: 65, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!961 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !962, file: !316, line: 445)
!962 = !DISubprogram(name: "asinf", linkageName: "_ZL5asinff", scope: !958, file: !958, line: 67, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!963 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !964, file: !316, line: 446)
!964 = !DISubprogram(name: "asinhf", linkageName: "_ZL6asinhff", scope: !958, file: !958, line: 69, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!965 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !966, file: !316, line: 447)
!966 = !DISubprogram(name: "atan2f", linkageName: "_ZL6atan2fff", scope: !958, file: !958, line: 72, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!967 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !968, file: !316, line: 448)
!968 = !DISubprogram(name: "atanf", linkageName: "_ZL5atanff", scope: !958, file: !958, line: 73, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!969 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !970, file: !316, line: 449)
!970 = !DISubprogram(name: "atanhf", linkageName: "_ZL6atanhff", scope: !958, file: !958, line: 75, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!971 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !972, file: !316, line: 450)
!972 = !DISubprogram(name: "cbrtf", linkageName: "_ZL5cbrtff", scope: !958, file: !958, line: 77, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!973 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !974, file: !316, line: 451)
!974 = !DISubprogram(name: "ceilf", linkageName: "_ZL5ceilff", scope: !958, file: !958, line: 79, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!975 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !976, file: !316, line: 452)
!976 = !DISubprogram(name: "copysignf", linkageName: "_ZL9copysignfff", scope: !958, file: !958, line: 83, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!977 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !978, file: !316, line: 453)
!978 = !DISubprogram(name: "cosf", linkageName: "_ZL4cosff", scope: !958, file: !958, line: 87, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!979 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !980, file: !316, line: 454)
!980 = !DISubprogram(name: "coshf", linkageName: "_ZL5coshff", scope: !958, file: !958, line: 91, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!981 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !982, file: !316, line: 455)
!982 = !DISubprogram(name: "erfcf", linkageName: "_ZL5erfcff", scope: !958, file: !958, line: 100, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!983 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !984, file: !316, line: 456)
!984 = !DISubprogram(name: "erff", linkageName: "_ZL4erfff", scope: !958, file: !958, line: 105, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!985 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !986, file: !316, line: 457)
!986 = !DISubprogram(name: "exp2f", linkageName: "_ZL5exp2ff", scope: !958, file: !958, line: 112, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!987 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !988, file: !316, line: 458)
!988 = !DISubprogram(name: "expf", linkageName: "_ZL4expff", scope: !958, file: !958, line: 113, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!989 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !990, file: !316, line: 459)
!990 = !DISubprogram(name: "expm1f", linkageName: "_ZL6expm1ff", scope: !958, file: !958, line: 115, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!991 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !992, file: !316, line: 460)
!992 = !DISubprogram(name: "fabsf", linkageName: "_ZL5fabsff", scope: !958, file: !958, line: 116, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!993 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !994, file: !316, line: 461)
!994 = !DISubprogram(name: "fdimf", linkageName: "_ZL5fdimfff", scope: !958, file: !958, line: 118, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!995 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !996, file: !316, line: 462)
!996 = !DISubprogram(name: "floorf", linkageName: "_ZL6floorff", scope: !958, file: !958, line: 128, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!997 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !998, file: !316, line: 463)
!998 = !DISubprogram(name: "fmaf", linkageName: "_ZL4fmaffff", scope: !958, file: !958, line: 132, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!999 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1000, file: !316, line: 464)
!1000 = !DISubprogram(name: "fmaxf", linkageName: "_ZL5fmaxfff", scope: !958, file: !958, line: 136, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1001 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1002, file: !316, line: 465)
!1002 = !DISubprogram(name: "fminf", linkageName: "_ZL5fminfff", scope: !958, file: !958, line: 138, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1003 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1004, file: !316, line: 466)
!1004 = !DISubprogram(name: "fmodf", linkageName: "_ZL5fmodfff", scope: !958, file: !958, line: 140, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1005 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1006, file: !316, line: 467)
!1006 = !DISubprogram(name: "frexpf", linkageName: "_ZL6frexpffPi", scope: !958, file: !958, line: 142, type: !196, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1007 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1008, file: !316, line: 468)
!1008 = !DISubprogram(name: "hypotf", linkageName: "_ZL6hypotfff", scope: !958, file: !958, line: 144, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1009 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1010, file: !316, line: 469)
!1010 = !DISubprogram(name: "ilogbf", linkageName: "_ZL6ilogbff", scope: !958, file: !958, line: 146, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1011 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1012, file: !316, line: 470)
!1012 = !DISubprogram(name: "ldexpf", linkageName: "_ZL6ldexpffi", scope: !958, file: !958, line: 159, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1013 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1014, file: !316, line: 471)
!1014 = !DISubprogram(name: "lgammaf", linkageName: "_ZL7lgammaff", scope: !958, file: !958, line: 161, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1015 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1016, file: !316, line: 472)
!1016 = !DISubprogram(name: "llrintf", linkageName: "_ZL7llrintff", scope: !958, file: !958, line: 170, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1017 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1018, file: !316, line: 473)
!1018 = !DISubprogram(name: "llroundf", linkageName: "_ZL8llroundff", scope: !958, file: !958, line: 172, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1019 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1020, file: !316, line: 474)
!1020 = !DISubprogram(name: "log10f", linkageName: "_ZL6log10ff", scope: !958, file: !958, line: 177, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1021 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1022, file: !316, line: 475)
!1022 = !DISubprogram(name: "log1pf", linkageName: "_ZL6log1pff", scope: !958, file: !958, line: 179, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1023 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1024, file: !316, line: 476)
!1024 = !DISubprogram(name: "log2f", linkageName: "_ZL5log2ff", scope: !958, file: !958, line: 181, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1025 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1026, file: !316, line: 477)
!1026 = !DISubprogram(name: "logbf", linkageName: "_ZL5logbff", scope: !958, file: !958, line: 185, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1027 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1028, file: !316, line: 478)
!1028 = !DISubprogram(name: "logf", linkageName: "_ZL4logff", scope: !958, file: !958, line: 186, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1029 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1030, file: !316, line: 479)
!1030 = !DISubprogram(name: "lrintf", linkageName: "_ZL6lrintff", scope: !958, file: !958, line: 191, type: !260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1031 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1032, file: !316, line: 480)
!1032 = !DISubprogram(name: "lroundf", linkageName: "_ZL7lroundff", scope: !958, file: !958, line: 193, type: !260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1033 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1034, file: !316, line: 481)
!1034 = !DISubprogram(name: "modff", linkageName: "_ZL5modfffPf", scope: !958, file: !958, line: 203, type: !268, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1035 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1036, file: !316, line: 482)
!1036 = !DISubprogram(name: "nearbyintf", linkageName: "_ZL10nearbyintff", scope: !958, file: !958, line: 205, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1037 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1038, file: !316, line: 483)
!1038 = !DISubprogram(name: "nextafterf", linkageName: "_ZL10nextafterfff", scope: !958, file: !958, line: 209, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1039 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1040, file: !316, line: 484)
!1040 = !DISubprogram(name: "powf", linkageName: "_ZL4powfff", scope: !958, file: !958, line: 235, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1041 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1042, file: !316, line: 485)
!1042 = !DISubprogram(name: "remainderf", linkageName: "_ZL10remainderfff", scope: !958, file: !958, line: 243, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1043 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1044, file: !316, line: 486)
!1044 = !DISubprogram(name: "remquof", linkageName: "_ZL7remquofffPi", scope: !958, file: !958, line: 249, type: !292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1045 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1046, file: !316, line: 487)
!1046 = !DISubprogram(name: "rintf", linkageName: "_ZL5rintff", scope: !958, file: !958, line: 260, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1047 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1048, file: !316, line: 488)
!1048 = !DISubprogram(name: "roundf", linkageName: "_ZL6roundff", scope: !958, file: !958, line: 174, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1049 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1050, file: !316, line: 489)
!1050 = !DISubprogram(name: "scalblnf", linkageName: "_ZL8scalblnffl", scope: !958, file: !958, line: 290, type: !300, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1051 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1052, file: !316, line: 490)
!1052 = !DISubprogram(name: "scalbnf", linkageName: "_ZL7scalbnffi", scope: !958, file: !958, line: 282, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1053 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1054, file: !316, line: 491)
!1054 = !DISubprogram(name: "sinf", linkageName: "_ZL4sinff", scope: !958, file: !958, line: 310, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1055 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1056, file: !316, line: 492)
!1056 = !DISubprogram(name: "sinhf", linkageName: "_ZL5sinhff", scope: !958, file: !958, line: 314, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1057 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1058, file: !316, line: 493)
!1058 = !DISubprogram(name: "sqrtf", linkageName: "_ZL5sqrtff", scope: !958, file: !958, line: 318, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1059 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1060, file: !316, line: 494)
!1060 = !DISubprogram(name: "tanf", linkageName: "_ZL4tanff", scope: !958, file: !958, line: 320, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1061 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1062, file: !316, line: 495)
!1062 = distinct !DISubprogram(name: "tanhf", linkageName: "_ZL5tanhff", scope: !958, file: !958, line: 322, type: !138, scopeLine: 322, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !8, retainedNodes: !317)
!1063 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1064, file: !316, line: 496)
!1064 = !DISubprogram(name: "tgammaf", linkageName: "_ZL7tgammaff", scope: !958, file: !958, line: 324, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1065 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1066, file: !316, line: 497)
!1066 = !DISubprogram(name: "truncf", linkageName: "_ZL6truncff", scope: !958, file: !958, line: 326, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1067 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !14, entity: !11, file: !12, line: 181)
!1068 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !14, entity: !36, file: !12, line: 182)
!1069 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !14, entity: !1070, file: !12, line: 208)
!1070 = !DISubprogram(name: "is_exactly", linkageName: "_ZN2nv6target6detail10is_exactlyENS1_11sm_selectorE", scope: !13, file: !12, line: 153, type: !1071, flags: DIFlagPrototyped, spFlags: 0)
!1071 = !DISubroutineType(types: !1072)
!1072 = !{!36, !11}
!1073 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !14, entity: !1074, file: !12, line: 209)
!1074 = !DISubprogram(name: "provides", linkageName: "_ZN2nv6target6detail8providesENS1_11sm_selectorE", scope: !13, file: !12, line: 158, type: !1071, flags: DIFlagPrototyped, spFlags: 0)
!1075 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !928, file: !1076, line: 38)
!1076 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/math.h", directory: "")
!1077 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !1078, file: !1076, line: 54)
!1078 = !DISubprogram(name: "modf", linkageName: "_ZSt4modfePe", scope: !130, file: !331, line: 368, type: !456, flags: DIFlagPrototyped, spFlags: 0)
!1079 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 3200, elements: !1080)
!1080 = !{!1081}
!1081 = !DISubrange(count: 100)
!1082 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1083 = !{i32 7, !"Dwarf Version", i32 2}
!1084 = !{i32 2, !"Debug Info Version", i32 3}
!1085 = !{i32 1, !"wchar_size", i32 4}
!1086 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!1087 = !{i32 7, !"frame-pointer", i32 2}
!1088 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!1089 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!1090 = !{i32 2, i32 0}
!1091 = distinct !DISubprogram(name: "hard_sigmoid", linkageName: "_Z12hard_sigmoidf", scope: !3, file: !3, line: 21, type: !138, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, retainedNodes: !317)
!1092 = !{!"branch_weights", i32 0, i32 1}
!1093 = !{i64 94006857372592}
!1094 = !DILocalVariable(name: "x", arg: 1, scope: !1091, file: !3, line: 21, type: !7)
!1095 = !DILocation(line: 21, column: 37, scope: !1091)
!1096 = !DILocation(line: 23, column: 9, scope: !1097)
!1097 = distinct !DILexicalBlock(scope: !1091, file: !3, line: 23, column: 9)
!1098 = !DILocation(line: 23, column: 10, scope: !1097)
!1099 = !DILocation(line: 24, column: 9, scope: !1097)
!1100 = !{i64 94006857371424}
!1101 = !DILocation(line: 26, column: 12, scope: !1102)
!1102 = distinct !DILexicalBlock(scope: !1097, file: !3, line: 26, column: 12)
!1103 = !DILocation(line: 26, column: 13, scope: !1102)
!1104 = !DILocation(line: 27, column: 13, scope: !1102)
!1105 = !DILocation(line: 29, column: 24, scope: !1102)
!1106 = !DILocation(line: 29, column: 23, scope: !1102)
!1107 = !DILocation(line: 29, column: 26, scope: !1102)
!1108 = !DILocation(line: 29, column: 19, scope: !1102)
!1109 = !DILocation(line: 29, column: 13, scope: !1102)
!1110 = !DILocation(line: 30, column: 1, scope: !1091)
!1111 = distinct !DISubprogram(name: "gpu_sigmoid", linkageName: "_Z11gpu_sigmoidf", scope: !3, file: !3, line: 32, type: !138, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, retainedNodes: !317)
!1112 = !{i64 94006857401776}
!1113 = !DILocalVariable(name: "x", arg: 1, scope: !1111, file: !3, line: 32, type: !7)
!1114 = !DILocation(line: 32, column: 36, scope: !1111)
!1115 = !DILocation(line: 34, column: 25, scope: !1111)
!1116 = !DILocation(line: 34, column: 24, scope: !1111)
!1117 = !{i64 94006857401648}
!1118 = !DILocalVariable(name: "__a", arg: 1, scope: !1119, file: !958, line: 321, type: !274)
!1119 = distinct !DISubprogram(name: "tanh", linkageName: "_ZL4tanhd", scope: !958, file: !958, line: 321, type: !329, scopeLine: 321, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !8, retainedNodes: !317)
!1120 = !DILocation(line: 321, column: 31, scope: !1119, inlinedAt: !1121)
!1121 = distinct !DILocation(line: 34, column: 16, scope: !1111)
!1122 = !DILocation(line: 321, column: 55, scope: !1119, inlinedAt: !1121)
!1123 = !DILocation(line: 321, column: 45, scope: !1119, inlinedAt: !1121)
!1124 = !DILocation(line: 34, column: 15, scope: !1111)
!1125 = !DILocation(line: 34, column: 28, scope: !1111)
!1126 = !DILocation(line: 34, column: 12, scope: !1111)
!1127 = !DILocation(line: 34, column: 5, scope: !1111)
!1128 = !{i64 94006857440096}
!1129 = !DILocalVariable(name: "x_t", arg: 1, scope: !2, file: !3, line: 60, type: !6)
!1130 = !DILocation(line: 60, column: 45, scope: !2)
!1131 = !{i64 94006857440224}
!1132 = !DILocalVariable(name: "GPU_states", arg: 2, scope: !2, file: !3, line: 60, type: !6)
!1133 = !DILocation(line: 60, column: 57, scope: !2)
!1134 = !{i64 94006857440352}
!1135 = !DILocalVariable(name: "GPU_kernel_h_w", arg: 3, scope: !2, file: !3, line: 60, type: !6)
!1136 = !DILocation(line: 60, column: 76, scope: !2)
!1137 = !{i64 94006857440480}
!1138 = !DILocalVariable(name: "GPU_kernel_r_w", arg: 4, scope: !2, file: !3, line: 60, type: !6)
!1139 = !DILocation(line: 60, column: 98, scope: !2)
!1140 = !{i64 94006857440608}
!1141 = !DILocalVariable(name: "GPU_kernel_z_w", arg: 5, scope: !2, file: !3, line: 60, type: !6)
!1142 = !DILocation(line: 60, column: 120, scope: !2)
!1143 = !{i64 94006857440736}
!1144 = !DILocalVariable(name: "GPU_bias_h", arg: 6, scope: !2, file: !3, line: 60, type: !6)
!1145 = !DILocation(line: 60, column: 142, scope: !2)
!1146 = !{i64 94006857440864}
!1147 = !DILocalVariable(name: "GPU_bias_r", arg: 7, scope: !2, file: !3, line: 60, type: !6)
!1148 = !DILocation(line: 60, column: 160, scope: !2)
!1149 = !{i64 94006857440992}
!1150 = !DILocalVariable(name: "GPU_bias_z", arg: 8, scope: !2, file: !3, line: 60, type: !6)
!1151 = !DILocation(line: 60, column: 178, scope: !2)
!1152 = !{i64 94006857441120}
!1153 = !DILocalVariable(name: "GPU_rec_h_w", arg: 9, scope: !2, file: !3, line: 60, type: !6)
!1154 = !DILocation(line: 60, column: 196, scope: !2)
!1155 = !{i64 94006857441248}
!1156 = !DILocalVariable(name: "GPU_rec_r_w", arg: 10, scope: !2, file: !3, line: 60, type: !6)
!1157 = !DILocation(line: 60, column: 215, scope: !2)
!1158 = !{i64 94006857441376}
!1159 = !DILocalVariable(name: "GPU_rec_z_w", arg: 11, scope: !2, file: !3, line: 60, type: !6)
!1160 = !DILocation(line: 60, column: 234, scope: !2)
!1161 = !DILocalVariable(name: "index", scope: !2, file: !3, line: 62, type: !135)
!1162 = !DILocation(line: 62, column: 9, scope: !2)
!1163 = !DILocation(line: 53, column: 3, scope: !1164, inlinedAt: !1165)
!1164 = distinct !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_xEv", scope: !68, file: !69, line: 53, type: !72, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, declaration: !71)
!1165 = distinct !DILocation(line: 62, column: 17, scope: !2)
!1166 = !DILocation(line: 79, column: 3, scope: !1167, inlinedAt: !1168)
!1167 = distinct !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN25__cuda_builtin_blockDim_t17__fetch_builtin_xEv", scope: !99, file: !69, line: 79, type: !72, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, declaration: !101)
!1168 = distinct !DILocation(line: 62, column: 31, scope: !2)
!1169 = !DILocation(line: 62, column: 29, scope: !2)
!1170 = !DILocation(line: 54, column: 3, scope: !1171, inlinedAt: !1172)
!1171 = distinct !DISubprogram(name: "__fetch_builtin_y", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_yEv", scope: !68, file: !69, line: 54, type: !72, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, declaration: !74)
!1172 = distinct !DILocation(line: 62, column: 44, scope: !2)
!1173 = !DILocation(line: 62, column: 42, scope: !2)
!1174 = !{i64 94006857441504}
!1175 = !DILocalVariable(name: "z", scope: !2, file: !3, line: 63, type: !7)
!1176 = !DILocation(line: 63, column: 11, scope: !2)
!1177 = !DILocalVariable(name: "h", scope: !2, file: !3, line: 63, type: !7)
!1178 = !DILocation(line: 63, column: 13, scope: !2)
!1179 = !DILocalVariable(name: "num_units", scope: !2, file: !3, line: 65, type: !135)
!1180 = !DILocation(line: 65, column: 9, scope: !2)
!1181 = !{i64 94006857441888}
!1182 = !DILocalVariable(name: "rec_z", scope: !2, file: !3, line: 68, type: !7)
!1183 = !DILocation(line: 68, column: 8, scope: !2)
!1184 = !{i64 94006857442016}
!1185 = !DILocalVariable(name: "rec_r", scope: !2, file: !3, line: 68, type: !7)
!1186 = !DILocation(line: 68, column: 20, scope: !2)
!1187 = !{i64 94006857442144}
!1188 = !DILocalVariable(name: "rec_h", scope: !2, file: !3, line: 68, type: !7)
!1189 = !DILocation(line: 68, column: 32, scope: !2)
!1190 = !{i64 94006857442272}
!1191 = !DILocalVariable(name: "i", scope: !1192, file: !3, line: 71, type: !135)
!1192 = distinct !DILexicalBlock(scope: !2, file: !3, line: 71, column: 5)
!1193 = !DILocation(line: 71, column: 13, scope: !1192)
!1194 = !{i64 94006857442400}
!1195 = !DILocation(line: 71, column: 9, scope: !1192)
!1196 = !DILocation(line: 71, column: 17, scope: !1197)
!1197 = distinct !DILexicalBlock(scope: !1192, file: !3, line: 71, column: 5)
!1198 = !DILocation(line: 71, column: 21, scope: !1197)
!1199 = !DILocation(line: 71, column: 19, scope: !1197)
!1200 = !DILocation(line: 71, column: 5, scope: !1192)
!1201 = !DILocation(line: 73, column: 19, scope: !1202)
!1202 = distinct !DILexicalBlock(scope: !1197, file: !3, line: 72, column: 2)
!1203 = !DILocation(line: 73, column: 30, scope: !1202)
!1204 = !DILocation(line: 73, column: 35, scope: !1202)
!1205 = !DILocation(line: 73, column: 47, scope: !1202)
!1206 = !DILocation(line: 73, column: 55, scope: !1202)
!1207 = !DILocation(line: 73, column: 67, scope: !1202)
!1208 = !DILocation(line: 73, column: 65, scope: !1202)
!1209 = !DILocation(line: 73, column: 53, scope: !1202)
!1210 = !DILocation(line: 73, column: 33, scope: !1202)
!1211 = !DILocation(line: 73, column: 16, scope: !1202)
!1212 = !DILocation(line: 74, column: 19, scope: !1202)
!1213 = !DILocation(line: 74, column: 30, scope: !1202)
!1214 = !DILocation(line: 74, column: 35, scope: !1202)
!1215 = !DILocation(line: 74, column: 47, scope: !1202)
!1216 = !DILocation(line: 74, column: 55, scope: !1202)
!1217 = !DILocation(line: 74, column: 67, scope: !1202)
!1218 = !DILocation(line: 74, column: 65, scope: !1202)
!1219 = !DILocation(line: 74, column: 53, scope: !1202)
!1220 = !DILocation(line: 74, column: 33, scope: !1202)
!1221 = !DILocation(line: 74, column: 16, scope: !1202)
!1222 = !DILocation(line: 76, column: 2, scope: !1202)
!1223 = !DILocation(line: 71, column: 33, scope: !1197)
!1224 = !DILocation(line: 71, column: 5, scope: !1197)
!1225 = distinct !{!1225, !1200, !1226, !1227}
!1226 = !DILocation(line: 76, column: 2, scope: !1192)
!1227 = !{!"llvm.loop.mustprogress"}
!1228 = !DILocation(line: 79, column: 20, scope: !2)
!1229 = !DILocation(line: 79, column: 29, scope: !2)
!1230 = !DILocation(line: 79, column: 44, scope: !2)
!1231 = !DILocation(line: 79, column: 27, scope: !2)
!1232 = !DILocation(line: 80, column: 11, scope: !2)
!1233 = !DILocation(line: 80, column: 9, scope: !2)
!1234 = !DILocation(line: 80, column: 19, scope: !2)
!1235 = !DILocation(line: 80, column: 30, scope: !2)
!1236 = !DILocation(line: 80, column: 17, scope: !2)
!1237 = !DILocation(line: 79, column: 6, scope: !2)
!1238 = !DILocation(line: 79, column: 4, scope: !2)
!1239 = !{i64 94006857441632}
!1240 = !DILocation(line: 83, column: 37, scope: !2)
!1241 = !DILocation(line: 83, column: 46, scope: !2)
!1242 = !DILocation(line: 83, column: 61, scope: !2)
!1243 = !DILocation(line: 83, column: 44, scope: !2)
!1244 = !DILocation(line: 84, column: 28, scope: !2)
!1245 = !DILocation(line: 84, column: 26, scope: !2)
!1246 = !DILocation(line: 84, column: 36, scope: !2)
!1247 = !DILocation(line: 84, column: 47, scope: !2)
!1248 = !DILocation(line: 84, column: 34, scope: !2)
!1249 = !DILocation(line: 83, column: 23, scope: !2)
!1250 = !DILocation(line: 83, column: 14, scope: !2)
!1251 = !DILocation(line: 83, column: 2, scope: !2)
!1252 = !DILocation(line: 83, column: 21, scope: !2)
!1253 = !DILocation(line: 86, column: 2, scope: !2)
!1254 = !DILocalVariable(name: "i", scope: !1255, file: !3, line: 89, type: !135)
!1255 = distinct !DILexicalBlock(scope: !2, file: !3, line: 89, column: 5)
!1256 = !DILocation(line: 89, column: 13, scope: !1255)
!1257 = !{i64 94006857442528}
!1258 = !DILocation(line: 89, column: 9, scope: !1255)
!1259 = !DILocation(line: 89, column: 17, scope: !1260)
!1260 = distinct !DILexicalBlock(scope: !1255, file: !3, line: 89, column: 5)
!1261 = !DILocation(line: 89, column: 21, scope: !1260)
!1262 = !DILocation(line: 89, column: 19, scope: !1260)
!1263 = !DILocation(line: 89, column: 5, scope: !1255)
!1264 = !DILocation(line: 91, column: 31, scope: !1265)
!1265 = distinct !DILexicalBlock(scope: !1260, file: !3, line: 90, column: 2)
!1266 = !DILocation(line: 91, column: 19, scope: !1265)
!1267 = !DILocation(line: 91, column: 36, scope: !1265)
!1268 = !DILocation(line: 91, column: 47, scope: !1265)
!1269 = !DILocation(line: 91, column: 34, scope: !1265)
!1270 = !DILocation(line: 91, column: 52, scope: !1265)
!1271 = !DILocation(line: 91, column: 64, scope: !1265)
!1272 = !DILocation(line: 91, column: 72, scope: !1265)
!1273 = !DILocation(line: 91, column: 84, scope: !1265)
!1274 = !DILocation(line: 91, column: 82, scope: !1265)
!1275 = !DILocation(line: 91, column: 70, scope: !1265)
!1276 = !DILocation(line: 91, column: 50, scope: !1265)
!1277 = !DILocation(line: 91, column: 16, scope: !1265)
!1278 = !DILocation(line: 92, column: 2, scope: !1265)
!1279 = !DILocation(line: 89, column: 33, scope: !1260)
!1280 = !DILocation(line: 89, column: 5, scope: !1260)
!1281 = distinct !{!1281, !1263, !1282, !1227}
!1282 = !DILocation(line: 92, column: 2, scope: !1255)
!1283 = !DILocation(line: 95, column: 12, scope: !2)
!1284 = !DILocation(line: 95, column: 21, scope: !2)
!1285 = !DILocation(line: 95, column: 36, scope: !2)
!1286 = !DILocation(line: 95, column: 19, scope: !2)
!1287 = !DILocation(line: 95, column: 47, scope: !2)
!1288 = !DILocation(line: 95, column: 44, scope: !2)
!1289 = !DILocation(line: 95, column: 55, scope: !2)
!1290 = !DILocation(line: 95, column: 66, scope: !2)
!1291 = !DILocation(line: 95, column: 53, scope: !2)
!1292 = !{i64 94006857429168}
!1293 = !DILocalVariable(name: "__x", arg: 1, scope: !315, file: !316, line: 176, type: !7)
!1294 = !DILocation(line: 176, column: 29, scope: !315, inlinedAt: !1295)
!1295 = distinct !DILocation(line: 95, column: 6, scope: !2)
!1296 = !DILocation(line: 176, column: 51, scope: !315, inlinedAt: !1295)
!1297 = !{i64 94006857429040}
!1298 = !DILocalVariable(name: "__a", arg: 1, scope: !1062, file: !958, line: 322, type: !7)
!1299 = !DILocation(line: 322, column: 30, scope: !1062, inlinedAt: !1300)
!1300 = distinct !DILocation(line: 176, column: 43, scope: !315, inlinedAt: !1295)
!1301 = !DILocation(line: 322, column: 55, scope: !1062, inlinedAt: !1300)
!1302 = !DILocation(line: 322, column: 44, scope: !1062, inlinedAt: !1300)
!1303 = !{i32 21684}
!1304 = !DILocation(line: 95, column: 4, scope: !2)
!1305 = !{i64 94006857441760}
!1306 = !DILocation(line: 98, column: 27, scope: !2)
!1307 = !DILocation(line: 98, column: 25, scope: !2)
!1308 = !DILocation(line: 98, column: 32, scope: !2)
!1309 = !DILocation(line: 98, column: 43, scope: !2)
!1310 = !DILocation(line: 98, column: 30, scope: !2)
!1311 = !DILocation(line: 98, column: 53, scope: !2)
!1312 = !DILocation(line: 98, column: 58, scope: !2)
!1313 = !DILocation(line: 98, column: 56, scope: !2)
!1314 = !DILocation(line: 98, column: 50, scope: !2)
!1315 = !DILocation(line: 98, column: 2, scope: !2)
!1316 = !DILocation(line: 98, column: 13, scope: !2)
!1317 = !DILocation(line: 98, column: 20, scope: !2)
!1318 = !DILocation(line: 99, column: 1, scope: !2)
