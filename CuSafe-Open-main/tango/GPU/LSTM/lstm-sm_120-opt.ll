; ModuleID = './lstm-sm_120.ll'
source_filename = "lstm.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u = internal unnamed_addr addrspace(3) global [100 x double] undef, align 8, !dbg !0
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent mustprogress noinline nounwind optnone
define dso_local noundef double @_Z12hard_sigmoidd(double noundef %0) local_unnamed_addr #0 !dbg !1617 {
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
  br i1 %cusan_isInvalid, label %cusan_warn, label %mem.cont, !prof !1618

mem.cont:                                         ; preds = %cusan_warn, %1
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %14 = alloca [16 x i8], align 16
  store i64 16, ptr %14, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt = ptrtoint ptr %14 to i64
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr
  %15 = alloca [16 x i8], align 16
  store i64 16, ptr %15, align 8, !cusan_inserted !1604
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
  %cusan_bound = add i64 %cusan_rawPtrInt, 8
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid10 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff11 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft12 = icmp slt i64 %cusan_accessOff11, 8
  %cusan_isInvalid13 = or i1 %cusan_isInvalid10, %cusan_isInvalidLeft12
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid13, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn14, label %mem.cont15, !prof !1618

mem.cont15:                                       ; preds = %cusan_warn14, %mem.cont
  store double %0, ptr %cusan_rawPtr, align 8, !origUse1 !1619, !cusan_instrumented !1604
    #dbg_declare(ptr %15, !1620, !DIExpression(), !1621)
  %cusan_ptrInt16 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64, !dbg !1622
  %cusan_isInvalidPtr17 = icmp uge i64 %cusan_ptrInt16, -9223372036854775808, !dbg !1622
  %cusan_rawPtrInt18 = and i64 %cusan_ptrInt16, -1152640029630136321, !dbg !1622
  %cusan_rawPtr19 = inttoptr i64 %cusan_rawPtrInt18 to ptr, !dbg !1622
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt16, 48, !dbg !1622
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !1622
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !1622
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !1622
  %cusan_ptrEpoch24 = lshr i64 %cusan_ptrInt16, 54, !dbg !1622
  %cusan_ptrEpochCast25 = trunc i64 %cusan_ptrEpoch24 to i8, !dbg !1622
  %cusan_isEpochInvalid26 = icmp ugt i8 %cusan_ptrEpochCast25, %cusan_epochRem, !dbg !1622
  %cusan_isLocali127 = trunc i64 %cusan_isLocal21 to i1, !dbg !1622
  %cusan_isEpochInvalidOrPtr28 = and i1 %cusan_isEpochInvalid26, %cusan_isLocali127, !dbg !1622
  %cusan_tagPart29 = lshr i64 %cusan_ptrInt16, %cusan_dynOff23, !dbg !1622
  %cusan_tag30 = and i64 %cusan_tagPart29, 63, !dbg !1622
  %cusan_alignMask31 = shl i64 8, %cusan_tag30, !dbg !1622
  %cusan_alignMask32 = sub i64 %cusan_alignMask31, 1, !dbg !1622
  %cusan_alignMask33 = xor i64 %cusan_alignMask32, -1, !dbg !1622
  %cusan_alignedPtrInt34 = and i64 %cusan_rawPtrInt18, %cusan_alignMask33, !dbg !1622
  %cusan_alignedPtr35 = inttoptr i64 %cusan_alignedPtrInt34 to ptr, !dbg !1622
  %cusan_exactSize36 = load i64, ptr %cusan_alignedPtr35, align 8, !dbg !1622
  %cusan_bound37 = add i64 %cusan_rawPtrInt18, 8, !dbg !1622
  %cusan_sizeBound38 = add i64 %cusan_alignedPtrInt34, %cusan_exactSize36, !dbg !1622
  %cusan_isInvalid39 = icmp ugt i64 %cusan_bound37, %cusan_sizeBound38, !dbg !1622
  %cusan_accessOff40 = sub i64 %cusan_rawPtrInt18, %cusan_alignedPtrInt34, !dbg !1622
  %cusan_isInvalidLeft41 = icmp slt i64 %cusan_accessOff40, 8, !dbg !1622
  %cusan_isInvalid42 = or i1 %cusan_isInvalid39, %cusan_isInvalidLeft41, !dbg !1622
  %cusan_isInvalidFinal43 = or i1 %cusan_isInvalid42, %cusan_isInvalidPtr17, !dbg !1622
  %cusan_isInvalidOrEpoch44 = or i1 %cusan_isInvalidFinal43, %cusan_isEpochInvalidOrPtr28, !dbg !1622
  br i1 %cusan_isInvalidOrEpoch44, label %cusan_warn45, label %mem.cont46, !dbg !1622, !prof !1618

mem.cont46:                                       ; preds = %cusan_warn45, %mem.cont15
  %16 = load double, ptr %cusan_rawPtr19, align 8, !dbg !1622, !origUse0 !1619, !cusan_instrumented !1604
  %17 = fcmp contract olt double %16, -2.500000e+00, !dbg !1624
  br i1 %17, label %18, label %19, !dbg !1624

18:                                               ; preds = %mem.cont46
  %cusan_ptrInt47 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1625
  %cusan_isInvalidPtr48 = icmp uge i64 %cusan_ptrInt47, -9223372036854775808, !dbg !1625
  %cusan_rawPtrInt49 = and i64 %cusan_ptrInt47, -1152640029630136321, !dbg !1625
  %cusan_rawPtr50 = inttoptr i64 %cusan_rawPtrInt49 to ptr, !dbg !1625
  %cusan_isLocalShifted51 = lshr i64 %cusan_ptrInt47, 48, !dbg !1625
  %cusan_isLocal52 = and i64 %cusan_isLocalShifted51, 1, !dbg !1625
  %cusan_dynOff53 = mul i64 %cusan_isLocal52, 8, !dbg !1625
  %cusan_dynOff54 = add i64 %cusan_dynOff53, 41, !dbg !1625
  %cusan_ptrEpoch55 = lshr i64 %cusan_ptrInt47, 54, !dbg !1625
  %cusan_ptrEpochCast56 = trunc i64 %cusan_ptrEpoch55 to i8, !dbg !1625
  %cusan_isEpochInvalid57 = icmp ugt i8 %cusan_ptrEpochCast56, %cusan_epochRem, !dbg !1625
  %cusan_isLocali158 = trunc i64 %cusan_isLocal52 to i1, !dbg !1625
  %cusan_isEpochInvalidOrPtr59 = and i1 %cusan_isEpochInvalid57, %cusan_isLocali158, !dbg !1625
  %cusan_tagPart60 = lshr i64 %cusan_ptrInt47, %cusan_dynOff54, !dbg !1625
  %cusan_tag61 = and i64 %cusan_tagPart60, 63, !dbg !1625
  %cusan_alignMask62 = shl i64 8, %cusan_tag61, !dbg !1625
  %cusan_alignMask63 = sub i64 %cusan_alignMask62, 1, !dbg !1625
  %cusan_alignMask64 = xor i64 %cusan_alignMask63, -1, !dbg !1625
  %cusan_alignedPtrInt65 = and i64 %cusan_rawPtrInt49, %cusan_alignMask64, !dbg !1625
  %cusan_alignedPtr66 = inttoptr i64 %cusan_alignedPtrInt65 to ptr, !dbg !1625
  %cusan_exactSize67 = load i64, ptr %cusan_alignedPtr66, align 8, !dbg !1625
  %cusan_bound68 = add i64 %cusan_rawPtrInt49, 8, !dbg !1625
  %cusan_sizeBound69 = add i64 %cusan_alignedPtrInt65, %cusan_exactSize67, !dbg !1625
  %cusan_isInvalid70 = icmp ugt i64 %cusan_bound68, %cusan_sizeBound69, !dbg !1625
  %cusan_accessOff71 = sub i64 %cusan_rawPtrInt49, %cusan_alignedPtrInt65, !dbg !1625
  %cusan_isInvalidLeft72 = icmp slt i64 %cusan_accessOff71, 8, !dbg !1625
  %cusan_isInvalid73 = or i1 %cusan_isInvalid70, %cusan_isInvalidLeft72, !dbg !1625
  %cusan_isInvalidFinal74 = or i1 %cusan_isInvalid73, %cusan_isInvalidPtr48, !dbg !1625
  %cusan_isInvalidOrEpoch75 = or i1 %cusan_isInvalidFinal74, %cusan_isEpochInvalidOrPtr59, !dbg !1625
  br i1 %cusan_isInvalidOrEpoch75, label %cusan_warn76, label %mem.cont77, !dbg !1625, !prof !1618

mem.cont77:                                       ; preds = %cusan_warn76, %18
  store double 0.000000e+00, ptr %cusan_rawPtr50, align 8, !dbg !1625, !origUse1 !1626, !cusan_instrumented !1604
  br label %27, !dbg !1625

19:                                               ; preds = %mem.cont46
  %cusan_ptrInt78 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64, !dbg !1627
  %cusan_isInvalidPtr79 = icmp uge i64 %cusan_ptrInt78, -9223372036854775808, !dbg !1627
  %cusan_rawPtrInt80 = and i64 %cusan_ptrInt78, -1152640029630136321, !dbg !1627
  %cusan_rawPtr81 = inttoptr i64 %cusan_rawPtrInt80 to ptr, !dbg !1627
  %cusan_isLocalShifted82 = lshr i64 %cusan_ptrInt78, 48, !dbg !1627
  %cusan_isLocal83 = and i64 %cusan_isLocalShifted82, 1, !dbg !1627
  %cusan_dynOff84 = mul i64 %cusan_isLocal83, 8, !dbg !1627
  %cusan_dynOff85 = add i64 %cusan_dynOff84, 41, !dbg !1627
  %cusan_ptrEpoch86 = lshr i64 %cusan_ptrInt78, 54, !dbg !1627
  %cusan_ptrEpochCast87 = trunc i64 %cusan_ptrEpoch86 to i8, !dbg !1627
  %cusan_isEpochInvalid88 = icmp ugt i8 %cusan_ptrEpochCast87, %cusan_epochRem, !dbg !1627
  %cusan_isLocali189 = trunc i64 %cusan_isLocal83 to i1, !dbg !1627
  %cusan_isEpochInvalidOrPtr90 = and i1 %cusan_isEpochInvalid88, %cusan_isLocali189, !dbg !1627
  %cusan_tagPart91 = lshr i64 %cusan_ptrInt78, %cusan_dynOff85, !dbg !1627
  %cusan_tag92 = and i64 %cusan_tagPart91, 63, !dbg !1627
  %cusan_alignMask93 = shl i64 8, %cusan_tag92, !dbg !1627
  %cusan_alignMask94 = sub i64 %cusan_alignMask93, 1, !dbg !1627
  %cusan_alignMask95 = xor i64 %cusan_alignMask94, -1, !dbg !1627
  %cusan_alignedPtrInt96 = and i64 %cusan_rawPtrInt80, %cusan_alignMask95, !dbg !1627
  %cusan_alignedPtr97 = inttoptr i64 %cusan_alignedPtrInt96 to ptr, !dbg !1627
  %cusan_exactSize98 = load i64, ptr %cusan_alignedPtr97, align 8, !dbg !1627
  %cusan_bound99 = add i64 %cusan_rawPtrInt80, 8, !dbg !1627
  %cusan_sizeBound100 = add i64 %cusan_alignedPtrInt96, %cusan_exactSize98, !dbg !1627
  %cusan_isInvalid101 = icmp ugt i64 %cusan_bound99, %cusan_sizeBound100, !dbg !1627
  %cusan_accessOff102 = sub i64 %cusan_rawPtrInt80, %cusan_alignedPtrInt96, !dbg !1627
  %cusan_isInvalidLeft103 = icmp slt i64 %cusan_accessOff102, 8, !dbg !1627
  %cusan_isInvalid104 = or i1 %cusan_isInvalid101, %cusan_isInvalidLeft103, !dbg !1627
  %cusan_isInvalidFinal105 = or i1 %cusan_isInvalid104, %cusan_isInvalidPtr79, !dbg !1627
  %cusan_isInvalidOrEpoch106 = or i1 %cusan_isInvalidFinal105, %cusan_isEpochInvalidOrPtr90, !dbg !1627
  br i1 %cusan_isInvalidOrEpoch106, label %cusan_warn107, label %mem.cont108, !dbg !1627, !prof !1618

mem.cont108:                                      ; preds = %cusan_warn107, %19
  %20 = load double, ptr %cusan_rawPtr81, align 8, !dbg !1627, !origUse0 !1619, !cusan_instrumented !1604
  %21 = fcmp contract ogt double %20, 2.500000e+00, !dbg !1630
  br i1 %21, label %22, label %23, !dbg !1630

22:                                               ; preds = %mem.cont108
  %cusan_ptrInt109 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1631
  %cusan_isInvalidPtr110 = icmp uge i64 %cusan_ptrInt109, -9223372036854775808, !dbg !1631
  %cusan_rawPtrInt111 = and i64 %cusan_ptrInt109, -1152640029630136321, !dbg !1631
  %cusan_rawPtr112 = inttoptr i64 %cusan_rawPtrInt111 to ptr, !dbg !1631
  %cusan_isLocalShifted113 = lshr i64 %cusan_ptrInt109, 48, !dbg !1631
  %cusan_isLocal114 = and i64 %cusan_isLocalShifted113, 1, !dbg !1631
  %cusan_dynOff115 = mul i64 %cusan_isLocal114, 8, !dbg !1631
  %cusan_dynOff116 = add i64 %cusan_dynOff115, 41, !dbg !1631
  %cusan_ptrEpoch117 = lshr i64 %cusan_ptrInt109, 54, !dbg !1631
  %cusan_ptrEpochCast118 = trunc i64 %cusan_ptrEpoch117 to i8, !dbg !1631
  %cusan_isEpochInvalid119 = icmp ugt i8 %cusan_ptrEpochCast118, %cusan_epochRem, !dbg !1631
  %cusan_isLocali1120 = trunc i64 %cusan_isLocal114 to i1, !dbg !1631
  %cusan_isEpochInvalidOrPtr121 = and i1 %cusan_isEpochInvalid119, %cusan_isLocali1120, !dbg !1631
  %cusan_tagPart122 = lshr i64 %cusan_ptrInt109, %cusan_dynOff116, !dbg !1631
  %cusan_tag123 = and i64 %cusan_tagPart122, 63, !dbg !1631
  %cusan_alignMask124 = shl i64 8, %cusan_tag123, !dbg !1631
  %cusan_alignMask125 = sub i64 %cusan_alignMask124, 1, !dbg !1631
  %cusan_alignMask126 = xor i64 %cusan_alignMask125, -1, !dbg !1631
  %cusan_alignedPtrInt127 = and i64 %cusan_rawPtrInt111, %cusan_alignMask126, !dbg !1631
  %cusan_alignedPtr128 = inttoptr i64 %cusan_alignedPtrInt127 to ptr, !dbg !1631
  %cusan_exactSize129 = load i64, ptr %cusan_alignedPtr128, align 8, !dbg !1631
  %cusan_bound130 = add i64 %cusan_rawPtrInt111, 8, !dbg !1631
  %cusan_sizeBound131 = add i64 %cusan_alignedPtrInt127, %cusan_exactSize129, !dbg !1631
  %cusan_isInvalid132 = icmp ugt i64 %cusan_bound130, %cusan_sizeBound131, !dbg !1631
  %cusan_accessOff133 = sub i64 %cusan_rawPtrInt111, %cusan_alignedPtrInt127, !dbg !1631
  %cusan_isInvalidLeft134 = icmp slt i64 %cusan_accessOff133, 8, !dbg !1631
  %cusan_isInvalid135 = or i1 %cusan_isInvalid132, %cusan_isInvalidLeft134, !dbg !1631
  %cusan_isInvalidFinal136 = or i1 %cusan_isInvalid135, %cusan_isInvalidPtr110, !dbg !1631
  %cusan_isInvalidOrEpoch137 = or i1 %cusan_isInvalidFinal136, %cusan_isEpochInvalidOrPtr121, !dbg !1631
  br i1 %cusan_isInvalidOrEpoch137, label %cusan_warn138, label %mem.cont139, !dbg !1631, !prof !1618

mem.cont139:                                      ; preds = %cusan_warn138, %22
  store double 1.000000e+00, ptr %cusan_rawPtr112, align 8, !dbg !1631, !origUse1 !1626, !cusan_instrumented !1604
  br label %27, !dbg !1631

23:                                               ; preds = %mem.cont108
  %cusan_ptrInt140 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr6 to i64, !dbg !1632
  %cusan_isInvalidPtr141 = icmp uge i64 %cusan_ptrInt140, -9223372036854775808, !dbg !1632
  %cusan_rawPtrInt142 = and i64 %cusan_ptrInt140, -1152640029630136321, !dbg !1632
  %cusan_rawPtr143 = inttoptr i64 %cusan_rawPtrInt142 to ptr, !dbg !1632
  %cusan_isLocalShifted144 = lshr i64 %cusan_ptrInt140, 48, !dbg !1632
  %cusan_isLocal145 = and i64 %cusan_isLocalShifted144, 1, !dbg !1632
  %cusan_dynOff146 = mul i64 %cusan_isLocal145, 8, !dbg !1632
  %cusan_dynOff147 = add i64 %cusan_dynOff146, 41, !dbg !1632
  %cusan_ptrEpoch148 = lshr i64 %cusan_ptrInt140, 54, !dbg !1632
  %cusan_ptrEpochCast149 = trunc i64 %cusan_ptrEpoch148 to i8, !dbg !1632
  %cusan_isEpochInvalid150 = icmp ugt i8 %cusan_ptrEpochCast149, %cusan_epochRem, !dbg !1632
  %cusan_isLocali1151 = trunc i64 %cusan_isLocal145 to i1, !dbg !1632
  %cusan_isEpochInvalidOrPtr152 = and i1 %cusan_isEpochInvalid150, %cusan_isLocali1151, !dbg !1632
  %cusan_tagPart153 = lshr i64 %cusan_ptrInt140, %cusan_dynOff147, !dbg !1632
  %cusan_tag154 = and i64 %cusan_tagPart153, 63, !dbg !1632
  %cusan_alignMask155 = shl i64 8, %cusan_tag154, !dbg !1632
  %cusan_alignMask156 = sub i64 %cusan_alignMask155, 1, !dbg !1632
  %cusan_alignMask157 = xor i64 %cusan_alignMask156, -1, !dbg !1632
  %cusan_alignedPtrInt158 = and i64 %cusan_rawPtrInt142, %cusan_alignMask157, !dbg !1632
  %cusan_alignedPtr159 = inttoptr i64 %cusan_alignedPtrInt158 to ptr, !dbg !1632
  %cusan_exactSize160 = load i64, ptr %cusan_alignedPtr159, align 8, !dbg !1632
  %cusan_bound161 = add i64 %cusan_rawPtrInt142, 8, !dbg !1632
  %cusan_sizeBound162 = add i64 %cusan_alignedPtrInt158, %cusan_exactSize160, !dbg !1632
  %cusan_isInvalid163 = icmp ugt i64 %cusan_bound161, %cusan_sizeBound162, !dbg !1632
  %cusan_accessOff164 = sub i64 %cusan_rawPtrInt142, %cusan_alignedPtrInt158, !dbg !1632
  %cusan_isInvalidLeft165 = icmp slt i64 %cusan_accessOff164, 8, !dbg !1632
  %cusan_isInvalid166 = or i1 %cusan_isInvalid163, %cusan_isInvalidLeft165, !dbg !1632
  %cusan_isInvalidFinal167 = or i1 %cusan_isInvalid166, %cusan_isInvalidPtr141, !dbg !1632
  %cusan_isInvalidOrEpoch168 = or i1 %cusan_isInvalidFinal167, %cusan_isEpochInvalidOrPtr152, !dbg !1632
  br i1 %cusan_isInvalidOrEpoch168, label %cusan_warn169, label %mem.cont170, !dbg !1632, !prof !1618

mem.cont170:                                      ; preds = %cusan_warn169, %23
  %24 = load double, ptr %cusan_rawPtr143, align 8, !dbg !1632, !origUse0 !1619, !cusan_instrumented !1604
  %25 = fmul contract double 2.000000e-01, %24, !dbg !1633
  %26 = fadd contract double %25, 5.000000e-01, !dbg !1634
  %cusan_ptrInt171 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1635
  %cusan_isInvalidPtr172 = icmp uge i64 %cusan_ptrInt171, -9223372036854775808, !dbg !1635
  %cusan_rawPtrInt173 = and i64 %cusan_ptrInt171, -1152640029630136321, !dbg !1635
  %cusan_rawPtr174 = inttoptr i64 %cusan_rawPtrInt173 to ptr, !dbg !1635
  %cusan_isLocalShifted175 = lshr i64 %cusan_ptrInt171, 48, !dbg !1635
  %cusan_isLocal176 = and i64 %cusan_isLocalShifted175, 1, !dbg !1635
  %cusan_dynOff177 = mul i64 %cusan_isLocal176, 8, !dbg !1635
  %cusan_dynOff178 = add i64 %cusan_dynOff177, 41, !dbg !1635
  %cusan_ptrEpoch179 = lshr i64 %cusan_ptrInt171, 54, !dbg !1635
  %cusan_ptrEpochCast180 = trunc i64 %cusan_ptrEpoch179 to i8, !dbg !1635
  %cusan_isEpochInvalid181 = icmp ugt i8 %cusan_ptrEpochCast180, %cusan_epochRem, !dbg !1635
  %cusan_isLocali1182 = trunc i64 %cusan_isLocal176 to i1, !dbg !1635
  %cusan_isEpochInvalidOrPtr183 = and i1 %cusan_isEpochInvalid181, %cusan_isLocali1182, !dbg !1635
  %cusan_tagPart184 = lshr i64 %cusan_ptrInt171, %cusan_dynOff178, !dbg !1635
  %cusan_tag185 = and i64 %cusan_tagPart184, 63, !dbg !1635
  %cusan_alignMask186 = shl i64 8, %cusan_tag185, !dbg !1635
  %cusan_alignMask187 = sub i64 %cusan_alignMask186, 1, !dbg !1635
  %cusan_alignMask188 = xor i64 %cusan_alignMask187, -1, !dbg !1635
  %cusan_alignedPtrInt189 = and i64 %cusan_rawPtrInt173, %cusan_alignMask188, !dbg !1635
  %cusan_alignedPtr190 = inttoptr i64 %cusan_alignedPtrInt189 to ptr, !dbg !1635
  %cusan_exactSize191 = load i64, ptr %cusan_alignedPtr190, align 8, !dbg !1635
  %cusan_bound192 = add i64 %cusan_rawPtrInt173, 8, !dbg !1635
  %cusan_sizeBound193 = add i64 %cusan_alignedPtrInt189, %cusan_exactSize191, !dbg !1635
  %cusan_isInvalid194 = icmp ugt i64 %cusan_bound192, %cusan_sizeBound193, !dbg !1635
  %cusan_accessOff195 = sub i64 %cusan_rawPtrInt173, %cusan_alignedPtrInt189, !dbg !1635
  %cusan_isInvalidLeft196 = icmp slt i64 %cusan_accessOff195, 8, !dbg !1635
  %cusan_isInvalid197 = or i1 %cusan_isInvalid194, %cusan_isInvalidLeft196, !dbg !1635
  %cusan_isInvalidFinal198 = or i1 %cusan_isInvalid197, %cusan_isInvalidPtr172, !dbg !1635
  %cusan_isInvalidOrEpoch199 = or i1 %cusan_isInvalidFinal198, %cusan_isEpochInvalidOrPtr183, !dbg !1635
  br i1 %cusan_isInvalidOrEpoch199, label %cusan_warn200, label %mem.cont201, !dbg !1635, !prof !1618

mem.cont201:                                      ; preds = %cusan_warn200, %mem.cont170
  store double %26, ptr %cusan_rawPtr174, align 8, !dbg !1635, !origUse1 !1626, !cusan_instrumented !1604
  br label %27, !dbg !1635

27:                                               ; preds = %mem.cont201, %mem.cont139, %mem.cont77
  %cusan_ptrInt202 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1636
  %cusan_isInvalidPtr203 = icmp uge i64 %cusan_ptrInt202, -9223372036854775808, !dbg !1636
  %cusan_rawPtrInt204 = and i64 %cusan_ptrInt202, -1152640029630136321, !dbg !1636
  %cusan_rawPtr205 = inttoptr i64 %cusan_rawPtrInt204 to ptr, !dbg !1636
  %cusan_isLocalShifted206 = lshr i64 %cusan_ptrInt202, 48, !dbg !1636
  %cusan_isLocal207 = and i64 %cusan_isLocalShifted206, 1, !dbg !1636
  %cusan_dynOff208 = mul i64 %cusan_isLocal207, 8, !dbg !1636
  %cusan_dynOff209 = add i64 %cusan_dynOff208, 41, !dbg !1636
  %cusan_ptrEpoch210 = lshr i64 %cusan_ptrInt202, 54, !dbg !1636
  %cusan_ptrEpochCast211 = trunc i64 %cusan_ptrEpoch210 to i8, !dbg !1636
  %cusan_isEpochInvalid212 = icmp ugt i8 %cusan_ptrEpochCast211, %cusan_epochRem, !dbg !1636
  %cusan_isLocali1213 = trunc i64 %cusan_isLocal207 to i1, !dbg !1636
  %cusan_isEpochInvalidOrPtr214 = and i1 %cusan_isEpochInvalid212, %cusan_isLocali1213, !dbg !1636
  %cusan_tagPart215 = lshr i64 %cusan_ptrInt202, %cusan_dynOff209, !dbg !1636
  %cusan_tag216 = and i64 %cusan_tagPart215, 63, !dbg !1636
  %cusan_alignMask217 = shl i64 8, %cusan_tag216, !dbg !1636
  %cusan_alignMask218 = sub i64 %cusan_alignMask217, 1, !dbg !1636
  %cusan_alignMask219 = xor i64 %cusan_alignMask218, -1, !dbg !1636
  %cusan_alignedPtrInt220 = and i64 %cusan_rawPtrInt204, %cusan_alignMask219, !dbg !1636
  %cusan_alignedPtr221 = inttoptr i64 %cusan_alignedPtrInt220 to ptr, !dbg !1636
  %cusan_exactSize222 = load i64, ptr %cusan_alignedPtr221, align 8, !dbg !1636
  %cusan_bound223 = add i64 %cusan_rawPtrInt204, 8, !dbg !1636
  %cusan_sizeBound224 = add i64 %cusan_alignedPtrInt220, %cusan_exactSize222, !dbg !1636
  %cusan_isInvalid225 = icmp ugt i64 %cusan_bound223, %cusan_sizeBound224, !dbg !1636
  %cusan_accessOff226 = sub i64 %cusan_rawPtrInt204, %cusan_alignedPtrInt220, !dbg !1636
  %cusan_isInvalidLeft227 = icmp slt i64 %cusan_accessOff226, 8, !dbg !1636
  %cusan_isInvalid228 = or i1 %cusan_isInvalid225, %cusan_isInvalidLeft227, !dbg !1636
  %cusan_isInvalidFinal229 = or i1 %cusan_isInvalid228, %cusan_isInvalidPtr203, !dbg !1636
  %cusan_isInvalidOrEpoch230 = or i1 %cusan_isInvalidFinal229, %cusan_isEpochInvalidOrPtr214, !dbg !1636
  br i1 %cusan_isInvalidOrEpoch230, label %cusan_warn231, label %mem.cont232, !dbg !1636, !prof !1618

mem.cont232:                                      ; preds = %cusan_warn231, %27
  %28 = load double, ptr %cusan_rawPtr205, align 8, !dbg !1636, !origUse0 !1626, !cusan_instrumented !1604
  ret double %28, !dbg !1636

cusan_warn:                                       ; preds = %1
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont

cusan_warn14:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont15

cusan_warn45:                                     ; preds = %mem.cont15
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1622, !cusan_instrumented !1604
  br label %mem.cont46, !dbg !1622

cusan_warn76:                                     ; preds = %18
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1625, !cusan_instrumented !1604
  br label %mem.cont77, !dbg !1625

cusan_warn107:                                    ; preds = %19
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1627, !cusan_instrumented !1604
  br label %mem.cont108, !dbg !1627

cusan_warn138:                                    ; preds = %22
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1631, !cusan_instrumented !1604
  br label %mem.cont139, !dbg !1631

cusan_warn169:                                    ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1632, !cusan_instrumented !1604
  br label %mem.cont170, !dbg !1632

cusan_warn200:                                    ; preds = %mem.cont170
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1635, !cusan_instrumented !1604
  br label %mem.cont201, !dbg !1635

cusan_warn231:                                    ; preds = %27
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1636, !cusan_instrumented !1604
  br label %mem.cont232, !dbg !1636
}

; Function Attrs: convergent noinline norecurse nounwind optnone
define dso_local ptx_kernel void @_Z11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9, ptr noundef %10, ptr noundef %11, ptr noundef %12, ptr noundef %13, ptr noundef %14) local_unnamed_addr #1 !dbg !2 {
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
  %16 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %17 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %18 = add i32 %17, %16
  %19 = add i32 %cusan_tid_x, %18
  %20 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %21 = mul i32 %cusan_blk_z, %20
  %22 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %23 = add i32 %22, %21
  %24 = add i32 %cusan_blk_x, %23
  %25 = mul i32 %24, %blockSize
  %26 = add i32 %19, %25
  %cusan_epochIdx = urem i32 %26, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64
  %27 = add i64 %cusan_lowerV, 1
  %cusan_isInvalidRight = icmp ugt i64 %27, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288)
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64)
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0
  %cusan_isInvalid749 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft
  br i1 %cusan_isInvalid749, label %cusan_warn, label %mem.cont, !prof !1618

mem.cont:                                         ; preds = %cusan_warn, %15
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %28 = alloca [16 x i8], align 16
  store i64 16, ptr %28, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt = ptrtoint ptr %28 to i64
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr
  %29 = alloca [16 x i8], align 16
  store i64 16, ptr %29, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt4 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt5 = ptrtoint ptr %29 to i64
  %cusan_allocaShiftedPtrInt6 = add i64 %cusan_allocaPtrInt5, 8
  %cusan_allocaShiftedPtr7 = inttoptr i64 %cusan_allocaShiftedPtrInt6 to ptr
  %cusan_allocaTaggedShiftedInt8 = or i64 %cusan_allocaShiftedPtrInt6, %cusan_allocaTagInt4
  %cusan_allocaTaggedShiftedPtr9 = inttoptr i64 %cusan_allocaTaggedShiftedInt8 to ptr
  %30 = alloca [16 x i8], align 16
  store i64 16, ptr %30, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt10 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt11 = ptrtoint ptr %30 to i64
  %cusan_allocaShiftedPtrInt12 = add i64 %cusan_allocaPtrInt11, 8
  %cusan_allocaShiftedPtr13 = inttoptr i64 %cusan_allocaShiftedPtrInt12 to ptr
  %cusan_allocaTaggedShiftedInt14 = or i64 %cusan_allocaShiftedPtrInt12, %cusan_allocaTagInt10
  %cusan_allocaTaggedShiftedPtr15 = inttoptr i64 %cusan_allocaTaggedShiftedInt14 to ptr
  %31 = alloca [16 x i8], align 16
  store i64 16, ptr %31, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt16 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt17 = ptrtoint ptr %31 to i64
  %cusan_allocaShiftedPtrInt18 = add i64 %cusan_allocaPtrInt17, 8
  %cusan_allocaShiftedPtr19 = inttoptr i64 %cusan_allocaShiftedPtrInt18 to ptr
  %cusan_allocaTaggedShiftedInt20 = or i64 %cusan_allocaShiftedPtrInt18, %cusan_allocaTagInt16
  %cusan_allocaTaggedShiftedPtr21 = inttoptr i64 %cusan_allocaTaggedShiftedInt20 to ptr
  %32 = alloca [16 x i8], align 16
  store i64 16, ptr %32, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt22 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt23 = ptrtoint ptr %32 to i64
  %cusan_allocaShiftedPtrInt24 = add i64 %cusan_allocaPtrInt23, 8
  %cusan_allocaShiftedPtr25 = inttoptr i64 %cusan_allocaShiftedPtrInt24 to ptr
  %cusan_allocaTaggedShiftedInt26 = or i64 %cusan_allocaShiftedPtrInt24, %cusan_allocaTagInt22
  %cusan_allocaTaggedShiftedPtr27 = inttoptr i64 %cusan_allocaTaggedShiftedInt26 to ptr
  %33 = alloca [16 x i8], align 16
  store i64 16, ptr %33, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt28 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt29 = ptrtoint ptr %33 to i64
  %cusan_allocaShiftedPtrInt30 = add i64 %cusan_allocaPtrInt29, 8
  %cusan_allocaShiftedPtr31 = inttoptr i64 %cusan_allocaShiftedPtrInt30 to ptr
  %cusan_allocaTaggedShiftedInt32 = or i64 %cusan_allocaShiftedPtrInt30, %cusan_allocaTagInt28
  %cusan_allocaTaggedShiftedPtr33 = inttoptr i64 %cusan_allocaTaggedShiftedInt32 to ptr
  %34 = alloca [16 x i8], align 16
  store i64 16, ptr %34, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt34 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt35 = ptrtoint ptr %34 to i64
  %cusan_allocaShiftedPtrInt36 = add i64 %cusan_allocaPtrInt35, 8
  %cusan_allocaShiftedPtr37 = inttoptr i64 %cusan_allocaShiftedPtrInt36 to ptr
  %cusan_allocaTaggedShiftedInt38 = or i64 %cusan_allocaShiftedPtrInt36, %cusan_allocaTagInt34
  %cusan_allocaTaggedShiftedPtr39 = inttoptr i64 %cusan_allocaTaggedShiftedInt38 to ptr
  %35 = alloca [16 x i8], align 16
  store i64 16, ptr %35, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt40 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt41 = ptrtoint ptr %35 to i64
  %cusan_allocaShiftedPtrInt42 = add i64 %cusan_allocaPtrInt41, 8
  %cusan_allocaShiftedPtr43 = inttoptr i64 %cusan_allocaShiftedPtrInt42 to ptr
  %cusan_allocaTaggedShiftedInt44 = or i64 %cusan_allocaShiftedPtrInt42, %cusan_allocaTagInt40
  %cusan_allocaTaggedShiftedPtr45 = inttoptr i64 %cusan_allocaTaggedShiftedInt44 to ptr
  %36 = alloca [16 x i8], align 16
  store i64 16, ptr %36, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt46 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt47 = ptrtoint ptr %36 to i64
  %cusan_allocaShiftedPtrInt48 = add i64 %cusan_allocaPtrInt47, 8
  %cusan_allocaShiftedPtr49 = inttoptr i64 %cusan_allocaShiftedPtrInt48 to ptr
  %cusan_allocaTaggedShiftedInt50 = or i64 %cusan_allocaShiftedPtrInt48, %cusan_allocaTagInt46
  %cusan_allocaTaggedShiftedPtr51 = inttoptr i64 %cusan_allocaTaggedShiftedInt50 to ptr
  %37 = alloca [16 x i8], align 16
  store i64 16, ptr %37, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt52 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt53 = ptrtoint ptr %37 to i64
  %cusan_allocaShiftedPtrInt54 = add i64 %cusan_allocaPtrInt53, 8
  %cusan_allocaShiftedPtr55 = inttoptr i64 %cusan_allocaShiftedPtrInt54 to ptr
  %cusan_allocaTaggedShiftedInt56 = or i64 %cusan_allocaShiftedPtrInt54, %cusan_allocaTagInt52
  %cusan_allocaTaggedShiftedPtr57 = inttoptr i64 %cusan_allocaTaggedShiftedInt56 to ptr
  %38 = alloca [16 x i8], align 16
  store i64 16, ptr %38, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt58 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt59 = ptrtoint ptr %38 to i64
  %cusan_allocaShiftedPtrInt60 = add i64 %cusan_allocaPtrInt59, 8
  %cusan_allocaShiftedPtr61 = inttoptr i64 %cusan_allocaShiftedPtrInt60 to ptr
  %cusan_allocaTaggedShiftedInt62 = or i64 %cusan_allocaShiftedPtrInt60, %cusan_allocaTagInt58
  %cusan_allocaTaggedShiftedPtr63 = inttoptr i64 %cusan_allocaTaggedShiftedInt62 to ptr
  %39 = alloca [16 x i8], align 16
  store i64 16, ptr %39, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt64 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt65 = ptrtoint ptr %39 to i64
  %cusan_allocaShiftedPtrInt66 = add i64 %cusan_allocaPtrInt65, 8
  %cusan_allocaShiftedPtr67 = inttoptr i64 %cusan_allocaShiftedPtrInt66 to ptr
  %cusan_allocaTaggedShiftedInt68 = or i64 %cusan_allocaShiftedPtrInt66, %cusan_allocaTagInt64
  %cusan_allocaTaggedShiftedPtr69 = inttoptr i64 %cusan_allocaTaggedShiftedInt68 to ptr
  %40 = alloca [16 x i8], align 16
  store i64 16, ptr %40, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt70 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt71 = ptrtoint ptr %40 to i64
  %cusan_allocaShiftedPtrInt72 = add i64 %cusan_allocaPtrInt71, 8
  %cusan_allocaShiftedPtr73 = inttoptr i64 %cusan_allocaShiftedPtrInt72 to ptr
  %cusan_allocaTaggedShiftedInt74 = or i64 %cusan_allocaShiftedPtrInt72, %cusan_allocaTagInt70
  %cusan_allocaTaggedShiftedPtr75 = inttoptr i64 %cusan_allocaTaggedShiftedInt74 to ptr
  %41 = alloca [16 x i8], align 16
  store i64 16, ptr %41, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt76 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt77 = ptrtoint ptr %41 to i64
  %cusan_allocaShiftedPtrInt78 = add i64 %cusan_allocaPtrInt77, 8
  %cusan_allocaShiftedPtr79 = inttoptr i64 %cusan_allocaShiftedPtrInt78 to ptr
  %cusan_allocaTaggedShiftedInt80 = or i64 %cusan_allocaShiftedPtrInt78, %cusan_allocaTagInt76
  %cusan_allocaTaggedShiftedPtr81 = inttoptr i64 %cusan_allocaTaggedShiftedInt80 to ptr
  %42 = alloca [16 x i8], align 16
  store i64 16, ptr %42, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt82 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt83 = ptrtoint ptr %42 to i64
  %cusan_allocaShiftedPtrInt84 = add i64 %cusan_allocaPtrInt83, 8
  %cusan_allocaShiftedPtr85 = inttoptr i64 %cusan_allocaShiftedPtrInt84 to ptr
  %cusan_allocaTaggedShiftedInt86 = or i64 %cusan_allocaShiftedPtrInt84, %cusan_allocaTagInt82
  %cusan_allocaTaggedShiftedPtr87 = inttoptr i64 %cusan_allocaTaggedShiftedInt86 to ptr
  %43 = alloca [16 x i8], align 16
  store i64 16, ptr %43, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt88 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt89 = ptrtoint ptr %43 to i64
  %cusan_allocaShiftedPtrInt90 = add i64 %cusan_allocaPtrInt89, 8
  %cusan_allocaShiftedPtr91 = inttoptr i64 %cusan_allocaShiftedPtrInt90 to ptr
  %cusan_allocaTaggedShiftedInt92 = or i64 %cusan_allocaShiftedPtrInt90, %cusan_allocaTagInt88
  %cusan_allocaTaggedShiftedPtr93 = inttoptr i64 %cusan_allocaTaggedShiftedInt92 to ptr
  %44 = alloca [16 x i8], align 16
  store i64 16, ptr %44, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt94 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt95 = ptrtoint ptr %44 to i64
  %cusan_allocaShiftedPtrInt96 = add i64 %cusan_allocaPtrInt95, 8
  %cusan_allocaShiftedPtr97 = inttoptr i64 %cusan_allocaShiftedPtrInt96 to ptr
  %cusan_allocaTaggedShiftedInt98 = or i64 %cusan_allocaShiftedPtrInt96, %cusan_allocaTagInt94
  %cusan_allocaTaggedShiftedPtr99 = inttoptr i64 %cusan_allocaTaggedShiftedInt98 to ptr
  %45 = alloca [16 x i8], align 16
  store i64 16, ptr %45, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt100 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt101 = ptrtoint ptr %45 to i64
  %cusan_allocaShiftedPtrInt102 = add i64 %cusan_allocaPtrInt101, 8
  %cusan_allocaShiftedPtr103 = inttoptr i64 %cusan_allocaShiftedPtrInt102 to ptr
  %cusan_allocaTaggedShiftedInt104 = or i64 %cusan_allocaShiftedPtrInt102, %cusan_allocaTagInt100
  %cusan_allocaTaggedShiftedPtr105 = inttoptr i64 %cusan_allocaTaggedShiftedInt104 to ptr
  %46 = alloca [16 x i8], align 16
  store i64 16, ptr %46, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt106 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt107 = ptrtoint ptr %46 to i64
  %cusan_allocaShiftedPtrInt108 = add i64 %cusan_allocaPtrInt107, 8
  %cusan_allocaShiftedPtr109 = inttoptr i64 %cusan_allocaShiftedPtrInt108 to ptr
  %cusan_allocaTaggedShiftedInt110 = or i64 %cusan_allocaShiftedPtrInt108, %cusan_allocaTagInt106
  %cusan_allocaTaggedShiftedPtr111 = inttoptr i64 %cusan_allocaTaggedShiftedInt110 to ptr
  %47 = alloca [12 x i8], align 16
  store i64 12, ptr %47, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt112 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt113 = ptrtoint ptr %47 to i64
  %cusan_allocaShiftedPtrInt114 = add i64 %cusan_allocaPtrInt113, 8
  %cusan_allocaShiftedPtr115 = inttoptr i64 %cusan_allocaShiftedPtrInt114 to ptr
  %cusan_allocaTaggedShiftedInt116 = or i64 %cusan_allocaShiftedPtrInt114, %cusan_allocaTagInt112
  %cusan_allocaTaggedShiftedPtr117 = inttoptr i64 %cusan_allocaTaggedShiftedInt116 to ptr
  %48 = alloca [16 x i8], align 16
  store i64 16, ptr %48, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt118 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt119 = ptrtoint ptr %48 to i64
  %cusan_allocaShiftedPtrInt120 = add i64 %cusan_allocaPtrInt119, 8
  %cusan_allocaShiftedPtr121 = inttoptr i64 %cusan_allocaShiftedPtrInt120 to ptr
  %cusan_allocaTaggedShiftedInt122 = or i64 %cusan_allocaShiftedPtrInt120, %cusan_allocaTagInt118
  %cusan_allocaTaggedShiftedPtr123 = inttoptr i64 %cusan_allocaTaggedShiftedInt122 to ptr
  %49 = alloca [16 x i8], align 16
  store i64 16, ptr %49, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt124 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt125 = ptrtoint ptr %49 to i64
  %cusan_allocaShiftedPtrInt126 = add i64 %cusan_allocaPtrInt125, 8
  %cusan_allocaShiftedPtr127 = inttoptr i64 %cusan_allocaShiftedPtrInt126 to ptr
  %cusan_allocaTaggedShiftedInt128 = or i64 %cusan_allocaShiftedPtrInt126, %cusan_allocaTagInt124
  %cusan_allocaTaggedShiftedPtr129 = inttoptr i64 %cusan_allocaTaggedShiftedInt128 to ptr
  %50 = alloca [16 x i8], align 16
  store i64 16, ptr %50, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt130 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt131 = ptrtoint ptr %50 to i64
  %cusan_allocaShiftedPtrInt132 = add i64 %cusan_allocaPtrInt131, 8
  %cusan_allocaShiftedPtr133 = inttoptr i64 %cusan_allocaShiftedPtrInt132 to ptr
  %cusan_allocaTaggedShiftedInt134 = or i64 %cusan_allocaShiftedPtrInt132, %cusan_allocaTagInt130
  %cusan_allocaTaggedShiftedPtr135 = inttoptr i64 %cusan_allocaTaggedShiftedInt134 to ptr
  %51 = alloca [16 x i8], align 16
  store i64 16, ptr %51, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt136 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt137 = ptrtoint ptr %51 to i64
  %cusan_allocaShiftedPtrInt138 = add i64 %cusan_allocaPtrInt137, 8
  %cusan_allocaShiftedPtr139 = inttoptr i64 %cusan_allocaShiftedPtrInt138 to ptr
  %cusan_allocaTaggedShiftedInt140 = or i64 %cusan_allocaShiftedPtrInt138, %cusan_allocaTagInt136
  %cusan_allocaTaggedShiftedPtr141 = inttoptr i64 %cusan_allocaTaggedShiftedInt140 to ptr
  %52 = alloca [16 x i8], align 16
  store i64 16, ptr %52, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt142 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt143 = ptrtoint ptr %52 to i64
  %cusan_allocaShiftedPtrInt144 = add i64 %cusan_allocaPtrInt143, 8
  %cusan_allocaShiftedPtr145 = inttoptr i64 %cusan_allocaShiftedPtrInt144 to ptr
  %cusan_allocaTaggedShiftedInt146 = or i64 %cusan_allocaShiftedPtrInt144, %cusan_allocaTagInt142
  %cusan_allocaTaggedShiftedPtr147 = inttoptr i64 %cusan_allocaTaggedShiftedInt146 to ptr
  %53 = alloca [16 x i8], align 16
  store i64 16, ptr %53, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt148 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt149 = ptrtoint ptr %53 to i64
  %cusan_allocaShiftedPtrInt150 = add i64 %cusan_allocaPtrInt149, 8
  %cusan_allocaShiftedPtr151 = inttoptr i64 %cusan_allocaShiftedPtrInt150 to ptr
  %cusan_allocaTaggedShiftedInt152 = or i64 %cusan_allocaShiftedPtrInt150, %cusan_allocaTagInt148
  %cusan_allocaTaggedShiftedPtr153 = inttoptr i64 %cusan_allocaTaggedShiftedInt152 to ptr
  %54 = alloca [16 x i8], align 16
  store i64 16, ptr %54, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt154 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt155 = ptrtoint ptr %54 to i64
  %cusan_allocaShiftedPtrInt156 = add i64 %cusan_allocaPtrInt155, 8
  %cusan_allocaShiftedPtr157 = inttoptr i64 %cusan_allocaShiftedPtrInt156 to ptr
  %cusan_allocaTaggedShiftedInt158 = or i64 %cusan_allocaShiftedPtrInt156, %cusan_allocaTagInt154
  %cusan_allocaTaggedShiftedPtr159 = inttoptr i64 %cusan_allocaTaggedShiftedInt158 to ptr
  %55 = alloca [24 x i8], align 32
  store i64 24, ptr %55, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt160 = or i64 %cusan_epochShifted, 1407374883553280
  %cusan_allocaPtrInt161 = ptrtoint ptr %55 to i64
  %cusan_allocaShiftedPtrInt162 = add i64 %cusan_allocaPtrInt161, 8
  %cusan_allocaShiftedPtr163 = inttoptr i64 %cusan_allocaShiftedPtrInt162 to ptr
  %cusan_allocaTaggedShiftedInt164 = or i64 %cusan_allocaShiftedPtrInt162, %cusan_allocaTagInt160
  %cusan_allocaTaggedShiftedPtr165 = inttoptr i64 %cusan_allocaTaggedShiftedInt164 to ptr
  %56 = alloca [16 x i8], align 16
  store i64 16, ptr %56, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt166 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt167 = ptrtoint ptr %56 to i64
  %cusan_allocaShiftedPtrInt168 = add i64 %cusan_allocaPtrInt167, 8
  %cusan_allocaShiftedPtr169 = inttoptr i64 %cusan_allocaShiftedPtrInt168 to ptr
  %cusan_allocaTaggedShiftedInt170 = or i64 %cusan_allocaShiftedPtrInt168, %cusan_allocaTagInt166
  %cusan_allocaTaggedShiftedPtr171 = inttoptr i64 %cusan_allocaTaggedShiftedInt170 to ptr
  %57 = alloca [16 x i8], align 16
  store i64 16, ptr %57, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt172 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt173 = ptrtoint ptr %57 to i64
  %cusan_allocaShiftedPtrInt174 = add i64 %cusan_allocaPtrInt173, 8
  %cusan_allocaShiftedPtr175 = inttoptr i64 %cusan_allocaShiftedPtrInt174 to ptr
  %cusan_allocaTaggedShiftedInt176 = or i64 %cusan_allocaShiftedPtrInt174, %cusan_allocaTagInt172
  %cusan_allocaTaggedShiftedPtr177 = inttoptr i64 %cusan_allocaTaggedShiftedInt176 to ptr
  %58 = alloca [16 x i8], align 16
  store i64 16, ptr %58, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt178 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt179 = ptrtoint ptr %58 to i64
  %cusan_allocaShiftedPtrInt180 = add i64 %cusan_allocaPtrInt179, 8
  %cusan_allocaShiftedPtr181 = inttoptr i64 %cusan_allocaShiftedPtrInt180 to ptr
  %cusan_allocaTaggedShiftedInt182 = or i64 %cusan_allocaShiftedPtrInt180, %cusan_allocaTagInt178
  %cusan_allocaTaggedShiftedPtr183 = inttoptr i64 %cusan_allocaTaggedShiftedInt182 to ptr
  %59 = alloca [16 x i8], align 16
  store i64 16, ptr %59, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt184 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt185 = ptrtoint ptr %59 to i64
  %cusan_allocaShiftedPtrInt186 = add i64 %cusan_allocaPtrInt185, 8
  %cusan_allocaShiftedPtr187 = inttoptr i64 %cusan_allocaShiftedPtrInt186 to ptr
  %cusan_allocaTaggedShiftedInt188 = or i64 %cusan_allocaShiftedPtrInt186, %cusan_allocaTagInt184
  %cusan_allocaTaggedShiftedPtr189 = inttoptr i64 %cusan_allocaTaggedShiftedInt188 to ptr
  %60 = alloca [16 x i8], align 16
  store i64 16, ptr %60, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt190 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt191 = ptrtoint ptr %60 to i64
  %cusan_allocaShiftedPtrInt192 = add i64 %cusan_allocaPtrInt191, 8
  %cusan_allocaShiftedPtr193 = inttoptr i64 %cusan_allocaShiftedPtrInt192 to ptr
  %cusan_allocaTaggedShiftedInt194 = or i64 %cusan_allocaShiftedPtrInt192, %cusan_allocaTagInt190
  %cusan_allocaTaggedShiftedPtr195 = inttoptr i64 %cusan_allocaTaggedShiftedInt194 to ptr
  %61 = alloca [12 x i8], align 16
  store i64 12, ptr %61, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt196 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt197 = ptrtoint ptr %61 to i64
  %cusan_allocaShiftedPtrInt198 = add i64 %cusan_allocaPtrInt197, 8
  %cusan_allocaShiftedPtr199 = inttoptr i64 %cusan_allocaShiftedPtrInt198 to ptr
  %cusan_allocaTaggedShiftedInt200 = or i64 %cusan_allocaShiftedPtrInt198, %cusan_allocaTagInt196
  %cusan_allocaTaggedShiftedPtr201 = inttoptr i64 %cusan_allocaTaggedShiftedInt200 to ptr
  %62 = alloca [12 x i8], align 16
  store i64 12, ptr %62, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt202 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt203 = ptrtoint ptr %62 to i64
  %cusan_allocaShiftedPtrInt204 = add i64 %cusan_allocaPtrInt203, 8
  %cusan_allocaShiftedPtr205 = inttoptr i64 %cusan_allocaShiftedPtrInt204 to ptr
  %cusan_allocaTaggedShiftedInt206 = or i64 %cusan_allocaShiftedPtrInt204, %cusan_allocaTagInt202
  %cusan_allocaTaggedShiftedPtr207 = inttoptr i64 %cusan_allocaTaggedShiftedInt206 to ptr
  %63 = alloca [16 x i8], align 16
  store i64 16, ptr %63, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt208 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt209 = ptrtoint ptr %63 to i64
  %cusan_allocaShiftedPtrInt210 = add i64 %cusan_allocaPtrInt209, 8
  %cusan_allocaShiftedPtr211 = inttoptr i64 %cusan_allocaShiftedPtrInt210 to ptr
  %cusan_allocaTaggedShiftedInt212 = or i64 %cusan_allocaShiftedPtrInt210, %cusan_allocaTagInt208
  %cusan_allocaTaggedShiftedPtr213 = inttoptr i64 %cusan_allocaTaggedShiftedInt212 to ptr
  %64 = alloca [12 x i8], align 16
  store i64 12, ptr %64, align 8, !cusan_inserted !1604
  %cusan_allocaTagInt214 = or i64 %cusan_epochShifted, 844424930131968
  %cusan_allocaPtrInt215 = ptrtoint ptr %64 to i64
  %cusan_allocaShiftedPtrInt216 = add i64 %cusan_allocaPtrInt215, 8
  %cusan_allocaShiftedPtr217 = inttoptr i64 %cusan_allocaShiftedPtrInt216 to ptr
  %cusan_allocaTaggedShiftedInt218 = or i64 %cusan_allocaShiftedPtrInt216, %cusan_allocaTagInt214
  %cusan_allocaTaggedShiftedPtr219 = inttoptr i64 %cusan_allocaTaggedShiftedInt218 to ptr
  %cusan_ptrInt = ptrtoint ptr %cusan_allocaTaggedShiftedPtr27 to i64
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr
  %cusan_isLocalShifted750 = lshr i64 %cusan_ptrInt, 48
  %cusan_isLocal751 = and i64 %cusan_isLocalShifted750, 1
  %cusan_dynOff752 = mul i64 %cusan_isLocal751, 8
  %cusan_dynOff753 = add i64 %cusan_dynOff752, 41
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem
  %cusan_isLocali1 = trunc i64 %cusan_isLocal751 to i1
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1
  %cusan_tagPart754 = lshr i64 %cusan_ptrInt, %cusan_dynOff753
  %cusan_tag755 = and i64 %cusan_tagPart754, 63
  %cusan_alignMask = shl i64 8, %cusan_tag755
  %cusan_alignMask756 = sub i64 %cusan_alignMask, 1
  %cusan_alignMask757 = xor i64 %cusan_alignMask756, -1
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask757
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8
  %cusan_bound = add i64 %cusan_rawPtrInt, 8
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize
  %cusan_isInvalid758 = icmp ugt i64 %cusan_bound, %cusan_sizeBound
  %cusan_accessOff759 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt
  %cusan_isInvalidLeft760 = icmp slt i64 %cusan_accessOff759, 8
  %cusan_isInvalid761 = or i1 %cusan_isInvalid758, %cusan_isInvalidLeft760
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid761, %cusan_isInvalidPtr
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn762, label %mem.cont763, !prof !1618

mem.cont763:                                      ; preds = %cusan_warn762, %mem.cont
  store ptr %0, ptr %cusan_rawPtr, align 8, !origUse1 !1637, !cusan_instrumented !1604
    #dbg_declare(ptr %32, !1638, !DIExpression(), !1639)
  %cusan_ptrInt764 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr33 to i64
  %cusan_isInvalidPtr765 = icmp uge i64 %cusan_ptrInt764, -9223372036854775808
  %cusan_rawPtrInt766 = and i64 %cusan_ptrInt764, -1152640029630136321
  %cusan_rawPtr767 = inttoptr i64 %cusan_rawPtrInt766 to ptr
  %cusan_isLocalShifted768 = lshr i64 %cusan_ptrInt764, 48
  %cusan_isLocal769 = and i64 %cusan_isLocalShifted768, 1
  %cusan_dynOff770 = mul i64 %cusan_isLocal769, 8
  %cusan_dynOff771 = add i64 %cusan_dynOff770, 41
  %cusan_ptrEpoch772 = lshr i64 %cusan_ptrInt764, 54
  %cusan_ptrEpochCast773 = trunc i64 %cusan_ptrEpoch772 to i8
  %cusan_isEpochInvalid774 = icmp ugt i8 %cusan_ptrEpochCast773, %cusan_epochRem
  %cusan_isLocali1775 = trunc i64 %cusan_isLocal769 to i1
  %cusan_isEpochInvalidOrPtr776 = and i1 %cusan_isEpochInvalid774, %cusan_isLocali1775
  %cusan_tagPart777 = lshr i64 %cusan_ptrInt764, %cusan_dynOff771
  %cusan_tag778 = and i64 %cusan_tagPart777, 63
  %cusan_alignMask779 = shl i64 8, %cusan_tag778
  %cusan_alignMask780 = sub i64 %cusan_alignMask779, 1
  %cusan_alignMask781 = xor i64 %cusan_alignMask780, -1
  %cusan_alignedPtrInt782 = and i64 %cusan_rawPtrInt766, %cusan_alignMask781
  %cusan_alignedPtr783 = inttoptr i64 %cusan_alignedPtrInt782 to ptr
  %cusan_exactSize784 = load i64, ptr %cusan_alignedPtr783, align 8
  %cusan_bound785 = add i64 %cusan_rawPtrInt766, 8
  %cusan_sizeBound786 = add i64 %cusan_alignedPtrInt782, %cusan_exactSize784
  %cusan_isInvalid787 = icmp ugt i64 %cusan_bound785, %cusan_sizeBound786
  %cusan_accessOff788 = sub i64 %cusan_rawPtrInt766, %cusan_alignedPtrInt782
  %cusan_isInvalidLeft789 = icmp slt i64 %cusan_accessOff788, 8
  %cusan_isInvalid790 = or i1 %cusan_isInvalid787, %cusan_isInvalidLeft789
  %cusan_isInvalidFinal791 = or i1 %cusan_isInvalid790, %cusan_isInvalidPtr765
  %cusan_isInvalidOrEpoch792 = or i1 %cusan_isInvalidFinal791, %cusan_isEpochInvalidOrPtr776
  br i1 %cusan_isInvalidOrEpoch792, label %cusan_warn793, label %mem.cont794, !prof !1618

mem.cont794:                                      ; preds = %cusan_warn793, %mem.cont763
  store ptr %1, ptr %cusan_rawPtr767, align 8, !origUse1 !1640, !cusan_instrumented !1604
    #dbg_declare(ptr %33, !1641, !DIExpression(), !1642)
  %cusan_ptrInt795 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr39 to i64
  %cusan_isInvalidPtr796 = icmp uge i64 %cusan_ptrInt795, -9223372036854775808
  %cusan_rawPtrInt797 = and i64 %cusan_ptrInt795, -1152640029630136321
  %cusan_rawPtr798 = inttoptr i64 %cusan_rawPtrInt797 to ptr
  %cusan_isLocalShifted799 = lshr i64 %cusan_ptrInt795, 48
  %cusan_isLocal800 = and i64 %cusan_isLocalShifted799, 1
  %cusan_dynOff801 = mul i64 %cusan_isLocal800, 8
  %cusan_dynOff802 = add i64 %cusan_dynOff801, 41
  %cusan_ptrEpoch803 = lshr i64 %cusan_ptrInt795, 54
  %cusan_ptrEpochCast804 = trunc i64 %cusan_ptrEpoch803 to i8
  %cusan_isEpochInvalid805 = icmp ugt i8 %cusan_ptrEpochCast804, %cusan_epochRem
  %cusan_isLocali1806 = trunc i64 %cusan_isLocal800 to i1
  %cusan_isEpochInvalidOrPtr807 = and i1 %cusan_isEpochInvalid805, %cusan_isLocali1806
  %cusan_tagPart808 = lshr i64 %cusan_ptrInt795, %cusan_dynOff802
  %cusan_tag809 = and i64 %cusan_tagPart808, 63
  %cusan_alignMask810 = shl i64 8, %cusan_tag809
  %cusan_alignMask811 = sub i64 %cusan_alignMask810, 1
  %cusan_alignMask812 = xor i64 %cusan_alignMask811, -1
  %cusan_alignedPtrInt813 = and i64 %cusan_rawPtrInt797, %cusan_alignMask812
  %cusan_alignedPtr814 = inttoptr i64 %cusan_alignedPtrInt813 to ptr
  %cusan_exactSize815 = load i64, ptr %cusan_alignedPtr814, align 8
  %cusan_bound816 = add i64 %cusan_rawPtrInt797, 8
  %cusan_sizeBound817 = add i64 %cusan_alignedPtrInt813, %cusan_exactSize815
  %cusan_isInvalid818 = icmp ugt i64 %cusan_bound816, %cusan_sizeBound817
  %cusan_accessOff819 = sub i64 %cusan_rawPtrInt797, %cusan_alignedPtrInt813
  %cusan_isInvalidLeft820 = icmp slt i64 %cusan_accessOff819, 8
  %cusan_isInvalid821 = or i1 %cusan_isInvalid818, %cusan_isInvalidLeft820
  %cusan_isInvalidFinal822 = or i1 %cusan_isInvalid821, %cusan_isInvalidPtr796
  %cusan_isInvalidOrEpoch823 = or i1 %cusan_isInvalidFinal822, %cusan_isEpochInvalidOrPtr807
  br i1 %cusan_isInvalidOrEpoch823, label %cusan_warn824, label %mem.cont825, !prof !1618

mem.cont825:                                      ; preds = %cusan_warn824, %mem.cont794
  store ptr %2, ptr %cusan_rawPtr798, align 8, !origUse1 !1643, !cusan_instrumented !1604
    #dbg_declare(ptr %34, !1644, !DIExpression(), !1645)
  %cusan_ptrInt826 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr45 to i64
  %cusan_isInvalidPtr827 = icmp uge i64 %cusan_ptrInt826, -9223372036854775808
  %cusan_rawPtrInt828 = and i64 %cusan_ptrInt826, -1152640029630136321
  %cusan_rawPtr829 = inttoptr i64 %cusan_rawPtrInt828 to ptr
  %cusan_isLocalShifted830 = lshr i64 %cusan_ptrInt826, 48
  %cusan_isLocal831 = and i64 %cusan_isLocalShifted830, 1
  %cusan_dynOff832 = mul i64 %cusan_isLocal831, 8
  %cusan_dynOff833 = add i64 %cusan_dynOff832, 41
  %cusan_ptrEpoch834 = lshr i64 %cusan_ptrInt826, 54
  %cusan_ptrEpochCast835 = trunc i64 %cusan_ptrEpoch834 to i8
  %cusan_isEpochInvalid836 = icmp ugt i8 %cusan_ptrEpochCast835, %cusan_epochRem
  %cusan_isLocali1837 = trunc i64 %cusan_isLocal831 to i1
  %cusan_isEpochInvalidOrPtr838 = and i1 %cusan_isEpochInvalid836, %cusan_isLocali1837
  %cusan_tagPart839 = lshr i64 %cusan_ptrInt826, %cusan_dynOff833
  %cusan_tag840 = and i64 %cusan_tagPart839, 63
  %cusan_alignMask841 = shl i64 8, %cusan_tag840
  %cusan_alignMask842 = sub i64 %cusan_alignMask841, 1
  %cusan_alignMask843 = xor i64 %cusan_alignMask842, -1
  %cusan_alignedPtrInt844 = and i64 %cusan_rawPtrInt828, %cusan_alignMask843
  %cusan_alignedPtr845 = inttoptr i64 %cusan_alignedPtrInt844 to ptr
  %cusan_exactSize846 = load i64, ptr %cusan_alignedPtr845, align 8
  %cusan_bound847 = add i64 %cusan_rawPtrInt828, 8
  %cusan_sizeBound848 = add i64 %cusan_alignedPtrInt844, %cusan_exactSize846
  %cusan_isInvalid849 = icmp ugt i64 %cusan_bound847, %cusan_sizeBound848
  %cusan_accessOff850 = sub i64 %cusan_rawPtrInt828, %cusan_alignedPtrInt844
  %cusan_isInvalidLeft851 = icmp slt i64 %cusan_accessOff850, 8
  %cusan_isInvalid852 = or i1 %cusan_isInvalid849, %cusan_isInvalidLeft851
  %cusan_isInvalidFinal853 = or i1 %cusan_isInvalid852, %cusan_isInvalidPtr827
  %cusan_isInvalidOrEpoch854 = or i1 %cusan_isInvalidFinal853, %cusan_isEpochInvalidOrPtr838
  br i1 %cusan_isInvalidOrEpoch854, label %cusan_warn855, label %mem.cont856, !prof !1618

mem.cont856:                                      ; preds = %cusan_warn855, %mem.cont825
  store ptr %3, ptr %cusan_rawPtr829, align 8, !origUse1 !1646, !cusan_instrumented !1604
    #dbg_declare(ptr %35, !1647, !DIExpression(), !1648)
  %cusan_ptrInt857 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr51 to i64
  %cusan_isInvalidPtr858 = icmp uge i64 %cusan_ptrInt857, -9223372036854775808
  %cusan_rawPtrInt859 = and i64 %cusan_ptrInt857, -1152640029630136321
  %cusan_rawPtr860 = inttoptr i64 %cusan_rawPtrInt859 to ptr
  %cusan_isLocalShifted861 = lshr i64 %cusan_ptrInt857, 48
  %cusan_isLocal862 = and i64 %cusan_isLocalShifted861, 1
  %cusan_dynOff863 = mul i64 %cusan_isLocal862, 8
  %cusan_dynOff864 = add i64 %cusan_dynOff863, 41
  %cusan_ptrEpoch865 = lshr i64 %cusan_ptrInt857, 54
  %cusan_ptrEpochCast866 = trunc i64 %cusan_ptrEpoch865 to i8
  %cusan_isEpochInvalid867 = icmp ugt i8 %cusan_ptrEpochCast866, %cusan_epochRem
  %cusan_isLocali1868 = trunc i64 %cusan_isLocal862 to i1
  %cusan_isEpochInvalidOrPtr869 = and i1 %cusan_isEpochInvalid867, %cusan_isLocali1868
  %cusan_tagPart870 = lshr i64 %cusan_ptrInt857, %cusan_dynOff864
  %cusan_tag871 = and i64 %cusan_tagPart870, 63
  %cusan_alignMask872 = shl i64 8, %cusan_tag871
  %cusan_alignMask873 = sub i64 %cusan_alignMask872, 1
  %cusan_alignMask874 = xor i64 %cusan_alignMask873, -1
  %cusan_alignedPtrInt875 = and i64 %cusan_rawPtrInt859, %cusan_alignMask874
  %cusan_alignedPtr876 = inttoptr i64 %cusan_alignedPtrInt875 to ptr
  %cusan_exactSize877 = load i64, ptr %cusan_alignedPtr876, align 8
  %cusan_bound878 = add i64 %cusan_rawPtrInt859, 8
  %cusan_sizeBound879 = add i64 %cusan_alignedPtrInt875, %cusan_exactSize877
  %cusan_isInvalid880 = icmp ugt i64 %cusan_bound878, %cusan_sizeBound879
  %cusan_accessOff881 = sub i64 %cusan_rawPtrInt859, %cusan_alignedPtrInt875
  %cusan_isInvalidLeft882 = icmp slt i64 %cusan_accessOff881, 8
  %cusan_isInvalid883 = or i1 %cusan_isInvalid880, %cusan_isInvalidLeft882
  %cusan_isInvalidFinal884 = or i1 %cusan_isInvalid883, %cusan_isInvalidPtr858
  %cusan_isInvalidOrEpoch885 = or i1 %cusan_isInvalidFinal884, %cusan_isEpochInvalidOrPtr869
  br i1 %cusan_isInvalidOrEpoch885, label %cusan_warn886, label %mem.cont887, !prof !1618

mem.cont887:                                      ; preds = %cusan_warn886, %mem.cont856
  store ptr %4, ptr %cusan_rawPtr860, align 8, !origUse1 !1649, !cusan_instrumented !1604
    #dbg_declare(ptr %36, !1650, !DIExpression(), !1651)
  %cusan_ptrInt888 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr57 to i64
  %cusan_isInvalidPtr889 = icmp uge i64 %cusan_ptrInt888, -9223372036854775808
  %cusan_rawPtrInt890 = and i64 %cusan_ptrInt888, -1152640029630136321
  %cusan_rawPtr891 = inttoptr i64 %cusan_rawPtrInt890 to ptr
  %cusan_isLocalShifted892 = lshr i64 %cusan_ptrInt888, 48
  %cusan_isLocal893 = and i64 %cusan_isLocalShifted892, 1
  %cusan_dynOff894 = mul i64 %cusan_isLocal893, 8
  %cusan_dynOff895 = add i64 %cusan_dynOff894, 41
  %cusan_ptrEpoch896 = lshr i64 %cusan_ptrInt888, 54
  %cusan_ptrEpochCast897 = trunc i64 %cusan_ptrEpoch896 to i8
  %cusan_isEpochInvalid898 = icmp ugt i8 %cusan_ptrEpochCast897, %cusan_epochRem
  %cusan_isLocali1899 = trunc i64 %cusan_isLocal893 to i1
  %cusan_isEpochInvalidOrPtr900 = and i1 %cusan_isEpochInvalid898, %cusan_isLocali1899
  %cusan_tagPart901 = lshr i64 %cusan_ptrInt888, %cusan_dynOff895
  %cusan_tag902 = and i64 %cusan_tagPart901, 63
  %cusan_alignMask903 = shl i64 8, %cusan_tag902
  %cusan_alignMask904 = sub i64 %cusan_alignMask903, 1
  %cusan_alignMask905 = xor i64 %cusan_alignMask904, -1
  %cusan_alignedPtrInt906 = and i64 %cusan_rawPtrInt890, %cusan_alignMask905
  %cusan_alignedPtr907 = inttoptr i64 %cusan_alignedPtrInt906 to ptr
  %cusan_exactSize908 = load i64, ptr %cusan_alignedPtr907, align 8
  %cusan_bound909 = add i64 %cusan_rawPtrInt890, 8
  %cusan_sizeBound910 = add i64 %cusan_alignedPtrInt906, %cusan_exactSize908
  %cusan_isInvalid911 = icmp ugt i64 %cusan_bound909, %cusan_sizeBound910
  %cusan_accessOff912 = sub i64 %cusan_rawPtrInt890, %cusan_alignedPtrInt906
  %cusan_isInvalidLeft913 = icmp slt i64 %cusan_accessOff912, 8
  %cusan_isInvalid914 = or i1 %cusan_isInvalid911, %cusan_isInvalidLeft913
  %cusan_isInvalidFinal915 = or i1 %cusan_isInvalid914, %cusan_isInvalidPtr889
  %cusan_isInvalidOrEpoch916 = or i1 %cusan_isInvalidFinal915, %cusan_isEpochInvalidOrPtr900
  br i1 %cusan_isInvalidOrEpoch916, label %cusan_warn917, label %mem.cont918, !prof !1618

mem.cont918:                                      ; preds = %cusan_warn917, %mem.cont887
  store ptr %5, ptr %cusan_rawPtr891, align 8, !origUse1 !1652, !cusan_instrumented !1604
    #dbg_declare(ptr %37, !1653, !DIExpression(), !1654)
  %cusan_ptrInt919 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr63 to i64
  %cusan_isInvalidPtr920 = icmp uge i64 %cusan_ptrInt919, -9223372036854775808
  %cusan_rawPtrInt921 = and i64 %cusan_ptrInt919, -1152640029630136321
  %cusan_rawPtr922 = inttoptr i64 %cusan_rawPtrInt921 to ptr
  %cusan_isLocalShifted923 = lshr i64 %cusan_ptrInt919, 48
  %cusan_isLocal924 = and i64 %cusan_isLocalShifted923, 1
  %cusan_dynOff925 = mul i64 %cusan_isLocal924, 8
  %cusan_dynOff926 = add i64 %cusan_dynOff925, 41
  %cusan_ptrEpoch927 = lshr i64 %cusan_ptrInt919, 54
  %cusan_ptrEpochCast928 = trunc i64 %cusan_ptrEpoch927 to i8
  %cusan_isEpochInvalid929 = icmp ugt i8 %cusan_ptrEpochCast928, %cusan_epochRem
  %cusan_isLocali1930 = trunc i64 %cusan_isLocal924 to i1
  %cusan_isEpochInvalidOrPtr931 = and i1 %cusan_isEpochInvalid929, %cusan_isLocali1930
  %cusan_tagPart932 = lshr i64 %cusan_ptrInt919, %cusan_dynOff926
  %cusan_tag933 = and i64 %cusan_tagPart932, 63
  %cusan_alignMask934 = shl i64 8, %cusan_tag933
  %cusan_alignMask935 = sub i64 %cusan_alignMask934, 1
  %cusan_alignMask936 = xor i64 %cusan_alignMask935, -1
  %cusan_alignedPtrInt937 = and i64 %cusan_rawPtrInt921, %cusan_alignMask936
  %cusan_alignedPtr938 = inttoptr i64 %cusan_alignedPtrInt937 to ptr
  %cusan_exactSize939 = load i64, ptr %cusan_alignedPtr938, align 8
  %cusan_bound940 = add i64 %cusan_rawPtrInt921, 8
  %cusan_sizeBound941 = add i64 %cusan_alignedPtrInt937, %cusan_exactSize939
  %cusan_isInvalid942 = icmp ugt i64 %cusan_bound940, %cusan_sizeBound941
  %cusan_accessOff943 = sub i64 %cusan_rawPtrInt921, %cusan_alignedPtrInt937
  %cusan_isInvalidLeft944 = icmp slt i64 %cusan_accessOff943, 8
  %cusan_isInvalid945 = or i1 %cusan_isInvalid942, %cusan_isInvalidLeft944
  %cusan_isInvalidFinal946 = or i1 %cusan_isInvalid945, %cusan_isInvalidPtr920
  %cusan_isInvalidOrEpoch947 = or i1 %cusan_isInvalidFinal946, %cusan_isEpochInvalidOrPtr931
  br i1 %cusan_isInvalidOrEpoch947, label %cusan_warn948, label %mem.cont949, !prof !1618

mem.cont949:                                      ; preds = %cusan_warn948, %mem.cont918
  store ptr %6, ptr %cusan_rawPtr922, align 8, !origUse1 !1655, !cusan_instrumented !1604
    #dbg_declare(ptr %38, !1656, !DIExpression(), !1657)
  %cusan_ptrInt950 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr69 to i64
  %cusan_isInvalidPtr951 = icmp uge i64 %cusan_ptrInt950, -9223372036854775808
  %cusan_rawPtrInt952 = and i64 %cusan_ptrInt950, -1152640029630136321
  %cusan_rawPtr953 = inttoptr i64 %cusan_rawPtrInt952 to ptr
  %cusan_isLocalShifted954 = lshr i64 %cusan_ptrInt950, 48
  %cusan_isLocal955 = and i64 %cusan_isLocalShifted954, 1
  %cusan_dynOff956 = mul i64 %cusan_isLocal955, 8
  %cusan_dynOff957 = add i64 %cusan_dynOff956, 41
  %cusan_ptrEpoch958 = lshr i64 %cusan_ptrInt950, 54
  %cusan_ptrEpochCast959 = trunc i64 %cusan_ptrEpoch958 to i8
  %cusan_isEpochInvalid960 = icmp ugt i8 %cusan_ptrEpochCast959, %cusan_epochRem
  %cusan_isLocali1961 = trunc i64 %cusan_isLocal955 to i1
  %cusan_isEpochInvalidOrPtr962 = and i1 %cusan_isEpochInvalid960, %cusan_isLocali1961
  %cusan_tagPart963 = lshr i64 %cusan_ptrInt950, %cusan_dynOff957
  %cusan_tag964 = and i64 %cusan_tagPart963, 63
  %cusan_alignMask965 = shl i64 8, %cusan_tag964
  %cusan_alignMask966 = sub i64 %cusan_alignMask965, 1
  %cusan_alignMask967 = xor i64 %cusan_alignMask966, -1
  %cusan_alignedPtrInt968 = and i64 %cusan_rawPtrInt952, %cusan_alignMask967
  %cusan_alignedPtr969 = inttoptr i64 %cusan_alignedPtrInt968 to ptr
  %cusan_exactSize970 = load i64, ptr %cusan_alignedPtr969, align 8
  %cusan_bound971 = add i64 %cusan_rawPtrInt952, 8
  %cusan_sizeBound972 = add i64 %cusan_alignedPtrInt968, %cusan_exactSize970
  %cusan_isInvalid973 = icmp ugt i64 %cusan_bound971, %cusan_sizeBound972
  %cusan_accessOff974 = sub i64 %cusan_rawPtrInt952, %cusan_alignedPtrInt968
  %cusan_isInvalidLeft975 = icmp slt i64 %cusan_accessOff974, 8
  %cusan_isInvalid976 = or i1 %cusan_isInvalid973, %cusan_isInvalidLeft975
  %cusan_isInvalidFinal977 = or i1 %cusan_isInvalid976, %cusan_isInvalidPtr951
  %cusan_isInvalidOrEpoch978 = or i1 %cusan_isInvalidFinal977, %cusan_isEpochInvalidOrPtr962
  br i1 %cusan_isInvalidOrEpoch978, label %cusan_warn979, label %mem.cont980, !prof !1618

mem.cont980:                                      ; preds = %cusan_warn979, %mem.cont949
  store ptr %7, ptr %cusan_rawPtr953, align 8, !origUse1 !1658, !cusan_instrumented !1604
    #dbg_declare(ptr %39, !1659, !DIExpression(), !1660)
  %cusan_ptrInt981 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr75 to i64
  %cusan_isInvalidPtr982 = icmp uge i64 %cusan_ptrInt981, -9223372036854775808
  %cusan_rawPtrInt983 = and i64 %cusan_ptrInt981, -1152640029630136321
  %cusan_rawPtr984 = inttoptr i64 %cusan_rawPtrInt983 to ptr
  %cusan_isLocalShifted985 = lshr i64 %cusan_ptrInt981, 48
  %cusan_isLocal986 = and i64 %cusan_isLocalShifted985, 1
  %cusan_dynOff987 = mul i64 %cusan_isLocal986, 8
  %cusan_dynOff988 = add i64 %cusan_dynOff987, 41
  %cusan_ptrEpoch989 = lshr i64 %cusan_ptrInt981, 54
  %cusan_ptrEpochCast990 = trunc i64 %cusan_ptrEpoch989 to i8
  %cusan_isEpochInvalid991 = icmp ugt i8 %cusan_ptrEpochCast990, %cusan_epochRem
  %cusan_isLocali1992 = trunc i64 %cusan_isLocal986 to i1
  %cusan_isEpochInvalidOrPtr993 = and i1 %cusan_isEpochInvalid991, %cusan_isLocali1992
  %cusan_tagPart994 = lshr i64 %cusan_ptrInt981, %cusan_dynOff988
  %cusan_tag995 = and i64 %cusan_tagPart994, 63
  %cusan_alignMask996 = shl i64 8, %cusan_tag995
  %cusan_alignMask997 = sub i64 %cusan_alignMask996, 1
  %cusan_alignMask998 = xor i64 %cusan_alignMask997, -1
  %cusan_alignedPtrInt999 = and i64 %cusan_rawPtrInt983, %cusan_alignMask998
  %cusan_alignedPtr1000 = inttoptr i64 %cusan_alignedPtrInt999 to ptr
  %cusan_exactSize1001 = load i64, ptr %cusan_alignedPtr1000, align 8
  %cusan_bound1002 = add i64 %cusan_rawPtrInt983, 8
  %cusan_sizeBound1003 = add i64 %cusan_alignedPtrInt999, %cusan_exactSize1001
  %cusan_isInvalid1004 = icmp ugt i64 %cusan_bound1002, %cusan_sizeBound1003
  %cusan_accessOff1005 = sub i64 %cusan_rawPtrInt983, %cusan_alignedPtrInt999
  %cusan_isInvalidLeft1006 = icmp slt i64 %cusan_accessOff1005, 8
  %cusan_isInvalid1007 = or i1 %cusan_isInvalid1004, %cusan_isInvalidLeft1006
  %cusan_isInvalidFinal1008 = or i1 %cusan_isInvalid1007, %cusan_isInvalidPtr982
  %cusan_isInvalidOrEpoch1009 = or i1 %cusan_isInvalidFinal1008, %cusan_isEpochInvalidOrPtr993
  br i1 %cusan_isInvalidOrEpoch1009, label %cusan_warn1010, label %mem.cont1011, !prof !1618

mem.cont1011:                                     ; preds = %cusan_warn1010, %mem.cont980
  store ptr %8, ptr %cusan_rawPtr984, align 8, !origUse1 !1661, !cusan_instrumented !1604
    #dbg_declare(ptr %40, !1662, !DIExpression(), !1663)
  %cusan_ptrInt1012 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr81 to i64
  %cusan_isInvalidPtr1013 = icmp uge i64 %cusan_ptrInt1012, -9223372036854775808
  %cusan_rawPtrInt1014 = and i64 %cusan_ptrInt1012, -1152640029630136321
  %cusan_rawPtr1015 = inttoptr i64 %cusan_rawPtrInt1014 to ptr
  %cusan_isLocalShifted1016 = lshr i64 %cusan_ptrInt1012, 48
  %cusan_isLocal1017 = and i64 %cusan_isLocalShifted1016, 1
  %cusan_dynOff1018 = mul i64 %cusan_isLocal1017, 8
  %cusan_dynOff1019 = add i64 %cusan_dynOff1018, 41
  %cusan_ptrEpoch1020 = lshr i64 %cusan_ptrInt1012, 54
  %cusan_ptrEpochCast1021 = trunc i64 %cusan_ptrEpoch1020 to i8
  %cusan_isEpochInvalid1022 = icmp ugt i8 %cusan_ptrEpochCast1021, %cusan_epochRem
  %cusan_isLocali11023 = trunc i64 %cusan_isLocal1017 to i1
  %cusan_isEpochInvalidOrPtr1024 = and i1 %cusan_isEpochInvalid1022, %cusan_isLocali11023
  %cusan_tagPart1025 = lshr i64 %cusan_ptrInt1012, %cusan_dynOff1019
  %cusan_tag1026 = and i64 %cusan_tagPart1025, 63
  %cusan_alignMask1027 = shl i64 8, %cusan_tag1026
  %cusan_alignMask1028 = sub i64 %cusan_alignMask1027, 1
  %cusan_alignMask1029 = xor i64 %cusan_alignMask1028, -1
  %cusan_alignedPtrInt1030 = and i64 %cusan_rawPtrInt1014, %cusan_alignMask1029
  %cusan_alignedPtr1031 = inttoptr i64 %cusan_alignedPtrInt1030 to ptr
  %cusan_exactSize1032 = load i64, ptr %cusan_alignedPtr1031, align 8
  %cusan_bound1033 = add i64 %cusan_rawPtrInt1014, 8
  %cusan_sizeBound1034 = add i64 %cusan_alignedPtrInt1030, %cusan_exactSize1032
  %cusan_isInvalid1035 = icmp ugt i64 %cusan_bound1033, %cusan_sizeBound1034
  %cusan_accessOff1036 = sub i64 %cusan_rawPtrInt1014, %cusan_alignedPtrInt1030
  %cusan_isInvalidLeft1037 = icmp slt i64 %cusan_accessOff1036, 8
  %cusan_isInvalid1038 = or i1 %cusan_isInvalid1035, %cusan_isInvalidLeft1037
  %cusan_isInvalidFinal1039 = or i1 %cusan_isInvalid1038, %cusan_isInvalidPtr1013
  %cusan_isInvalidOrEpoch1040 = or i1 %cusan_isInvalidFinal1039, %cusan_isEpochInvalidOrPtr1024
  br i1 %cusan_isInvalidOrEpoch1040, label %cusan_warn1041, label %mem.cont1042, !prof !1618

mem.cont1042:                                     ; preds = %cusan_warn1041, %mem.cont1011
  store ptr %9, ptr %cusan_rawPtr1015, align 8, !origUse1 !1664, !cusan_instrumented !1604
    #dbg_declare(ptr %41, !1665, !DIExpression(), !1666)
  %cusan_ptrInt1043 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr87 to i64
  %cusan_isInvalidPtr1044 = icmp uge i64 %cusan_ptrInt1043, -9223372036854775808
  %cusan_rawPtrInt1045 = and i64 %cusan_ptrInt1043, -1152640029630136321
  %cusan_rawPtr1046 = inttoptr i64 %cusan_rawPtrInt1045 to ptr
  %cusan_isLocalShifted1047 = lshr i64 %cusan_ptrInt1043, 48
  %cusan_isLocal1048 = and i64 %cusan_isLocalShifted1047, 1
  %cusan_dynOff1049 = mul i64 %cusan_isLocal1048, 8
  %cusan_dynOff1050 = add i64 %cusan_dynOff1049, 41
  %cusan_ptrEpoch1051 = lshr i64 %cusan_ptrInt1043, 54
  %cusan_ptrEpochCast1052 = trunc i64 %cusan_ptrEpoch1051 to i8
  %cusan_isEpochInvalid1053 = icmp ugt i8 %cusan_ptrEpochCast1052, %cusan_epochRem
  %cusan_isLocali11054 = trunc i64 %cusan_isLocal1048 to i1
  %cusan_isEpochInvalidOrPtr1055 = and i1 %cusan_isEpochInvalid1053, %cusan_isLocali11054
  %cusan_tagPart1056 = lshr i64 %cusan_ptrInt1043, %cusan_dynOff1050
  %cusan_tag1057 = and i64 %cusan_tagPart1056, 63
  %cusan_alignMask1058 = shl i64 8, %cusan_tag1057
  %cusan_alignMask1059 = sub i64 %cusan_alignMask1058, 1
  %cusan_alignMask1060 = xor i64 %cusan_alignMask1059, -1
  %cusan_alignedPtrInt1061 = and i64 %cusan_rawPtrInt1045, %cusan_alignMask1060
  %cusan_alignedPtr1062 = inttoptr i64 %cusan_alignedPtrInt1061 to ptr
  %cusan_exactSize1063 = load i64, ptr %cusan_alignedPtr1062, align 8
  %cusan_bound1064 = add i64 %cusan_rawPtrInt1045, 8
  %cusan_sizeBound1065 = add i64 %cusan_alignedPtrInt1061, %cusan_exactSize1063
  %cusan_isInvalid1066 = icmp ugt i64 %cusan_bound1064, %cusan_sizeBound1065
  %cusan_accessOff1067 = sub i64 %cusan_rawPtrInt1045, %cusan_alignedPtrInt1061
  %cusan_isInvalidLeft1068 = icmp slt i64 %cusan_accessOff1067, 8
  %cusan_isInvalid1069 = or i1 %cusan_isInvalid1066, %cusan_isInvalidLeft1068
  %cusan_isInvalidFinal1070 = or i1 %cusan_isInvalid1069, %cusan_isInvalidPtr1044
  %cusan_isInvalidOrEpoch1071 = or i1 %cusan_isInvalidFinal1070, %cusan_isEpochInvalidOrPtr1055
  br i1 %cusan_isInvalidOrEpoch1071, label %cusan_warn1072, label %mem.cont1073, !prof !1618

mem.cont1073:                                     ; preds = %cusan_warn1072, %mem.cont1042
  store ptr %10, ptr %cusan_rawPtr1046, align 8, !origUse1 !1667, !cusan_instrumented !1604
    #dbg_declare(ptr %42, !1668, !DIExpression(), !1669)
  %cusan_ptrInt1074 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr93 to i64
  %cusan_isInvalidPtr1075 = icmp uge i64 %cusan_ptrInt1074, -9223372036854775808
  %cusan_rawPtrInt1076 = and i64 %cusan_ptrInt1074, -1152640029630136321
  %cusan_rawPtr1077 = inttoptr i64 %cusan_rawPtrInt1076 to ptr
  %cusan_isLocalShifted1078 = lshr i64 %cusan_ptrInt1074, 48
  %cusan_isLocal1079 = and i64 %cusan_isLocalShifted1078, 1
  %cusan_dynOff1080 = mul i64 %cusan_isLocal1079, 8
  %cusan_dynOff1081 = add i64 %cusan_dynOff1080, 41
  %cusan_ptrEpoch1082 = lshr i64 %cusan_ptrInt1074, 54
  %cusan_ptrEpochCast1083 = trunc i64 %cusan_ptrEpoch1082 to i8
  %cusan_isEpochInvalid1084 = icmp ugt i8 %cusan_ptrEpochCast1083, %cusan_epochRem
  %cusan_isLocali11085 = trunc i64 %cusan_isLocal1079 to i1
  %cusan_isEpochInvalidOrPtr1086 = and i1 %cusan_isEpochInvalid1084, %cusan_isLocali11085
  %cusan_tagPart1087 = lshr i64 %cusan_ptrInt1074, %cusan_dynOff1081
  %cusan_tag1088 = and i64 %cusan_tagPart1087, 63
  %cusan_alignMask1089 = shl i64 8, %cusan_tag1088
  %cusan_alignMask1090 = sub i64 %cusan_alignMask1089, 1
  %cusan_alignMask1091 = xor i64 %cusan_alignMask1090, -1
  %cusan_alignedPtrInt1092 = and i64 %cusan_rawPtrInt1076, %cusan_alignMask1091
  %cusan_alignedPtr1093 = inttoptr i64 %cusan_alignedPtrInt1092 to ptr
  %cusan_exactSize1094 = load i64, ptr %cusan_alignedPtr1093, align 8
  %cusan_bound1095 = add i64 %cusan_rawPtrInt1076, 8
  %cusan_sizeBound1096 = add i64 %cusan_alignedPtrInt1092, %cusan_exactSize1094
  %cusan_isInvalid1097 = icmp ugt i64 %cusan_bound1095, %cusan_sizeBound1096
  %cusan_accessOff1098 = sub i64 %cusan_rawPtrInt1076, %cusan_alignedPtrInt1092
  %cusan_isInvalidLeft1099 = icmp slt i64 %cusan_accessOff1098, 8
  %cusan_isInvalid1100 = or i1 %cusan_isInvalid1097, %cusan_isInvalidLeft1099
  %cusan_isInvalidFinal1101 = or i1 %cusan_isInvalid1100, %cusan_isInvalidPtr1075
  %cusan_isInvalidOrEpoch1102 = or i1 %cusan_isInvalidFinal1101, %cusan_isEpochInvalidOrPtr1086
  br i1 %cusan_isInvalidOrEpoch1102, label %cusan_warn1103, label %mem.cont1104, !prof !1618

mem.cont1104:                                     ; preds = %cusan_warn1103, %mem.cont1073
  store ptr %11, ptr %cusan_rawPtr1077, align 8, !origUse1 !1670, !cusan_instrumented !1604
    #dbg_declare(ptr %43, !1671, !DIExpression(), !1672)
  %cusan_ptrInt1105 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr99 to i64
  %cusan_isInvalidPtr1106 = icmp uge i64 %cusan_ptrInt1105, -9223372036854775808
  %cusan_rawPtrInt1107 = and i64 %cusan_ptrInt1105, -1152640029630136321
  %cusan_rawPtr1108 = inttoptr i64 %cusan_rawPtrInt1107 to ptr
  %cusan_isLocalShifted1109 = lshr i64 %cusan_ptrInt1105, 48
  %cusan_isLocal1110 = and i64 %cusan_isLocalShifted1109, 1
  %cusan_dynOff1111 = mul i64 %cusan_isLocal1110, 8
  %cusan_dynOff1112 = add i64 %cusan_dynOff1111, 41
  %cusan_ptrEpoch1113 = lshr i64 %cusan_ptrInt1105, 54
  %cusan_ptrEpochCast1114 = trunc i64 %cusan_ptrEpoch1113 to i8
  %cusan_isEpochInvalid1115 = icmp ugt i8 %cusan_ptrEpochCast1114, %cusan_epochRem
  %cusan_isLocali11116 = trunc i64 %cusan_isLocal1110 to i1
  %cusan_isEpochInvalidOrPtr1117 = and i1 %cusan_isEpochInvalid1115, %cusan_isLocali11116
  %cusan_tagPart1118 = lshr i64 %cusan_ptrInt1105, %cusan_dynOff1112
  %cusan_tag1119 = and i64 %cusan_tagPart1118, 63
  %cusan_alignMask1120 = shl i64 8, %cusan_tag1119
  %cusan_alignMask1121 = sub i64 %cusan_alignMask1120, 1
  %cusan_alignMask1122 = xor i64 %cusan_alignMask1121, -1
  %cusan_alignedPtrInt1123 = and i64 %cusan_rawPtrInt1107, %cusan_alignMask1122
  %cusan_alignedPtr1124 = inttoptr i64 %cusan_alignedPtrInt1123 to ptr
  %cusan_exactSize1125 = load i64, ptr %cusan_alignedPtr1124, align 8
  %cusan_bound1126 = add i64 %cusan_rawPtrInt1107, 8
  %cusan_sizeBound1127 = add i64 %cusan_alignedPtrInt1123, %cusan_exactSize1125
  %cusan_isInvalid1128 = icmp ugt i64 %cusan_bound1126, %cusan_sizeBound1127
  %cusan_accessOff1129 = sub i64 %cusan_rawPtrInt1107, %cusan_alignedPtrInt1123
  %cusan_isInvalidLeft1130 = icmp slt i64 %cusan_accessOff1129, 8
  %cusan_isInvalid1131 = or i1 %cusan_isInvalid1128, %cusan_isInvalidLeft1130
  %cusan_isInvalidFinal1132 = or i1 %cusan_isInvalid1131, %cusan_isInvalidPtr1106
  %cusan_isInvalidOrEpoch1133 = or i1 %cusan_isInvalidFinal1132, %cusan_isEpochInvalidOrPtr1117
  br i1 %cusan_isInvalidOrEpoch1133, label %cusan_warn1134, label %mem.cont1135, !prof !1618

mem.cont1135:                                     ; preds = %cusan_warn1134, %mem.cont1104
  store ptr %12, ptr %cusan_rawPtr1108, align 8, !origUse1 !1673, !cusan_instrumented !1604
    #dbg_declare(ptr %44, !1674, !DIExpression(), !1675)
  %cusan_ptrInt1136 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr105 to i64
  %cusan_isInvalidPtr1137 = icmp uge i64 %cusan_ptrInt1136, -9223372036854775808
  %cusan_rawPtrInt1138 = and i64 %cusan_ptrInt1136, -1152640029630136321
  %cusan_rawPtr1139 = inttoptr i64 %cusan_rawPtrInt1138 to ptr
  %cusan_isLocalShifted1140 = lshr i64 %cusan_ptrInt1136, 48
  %cusan_isLocal1141 = and i64 %cusan_isLocalShifted1140, 1
  %cusan_dynOff1142 = mul i64 %cusan_isLocal1141, 8
  %cusan_dynOff1143 = add i64 %cusan_dynOff1142, 41
  %cusan_ptrEpoch1144 = lshr i64 %cusan_ptrInt1136, 54
  %cusan_ptrEpochCast1145 = trunc i64 %cusan_ptrEpoch1144 to i8
  %cusan_isEpochInvalid1146 = icmp ugt i8 %cusan_ptrEpochCast1145, %cusan_epochRem
  %cusan_isLocali11147 = trunc i64 %cusan_isLocal1141 to i1
  %cusan_isEpochInvalidOrPtr1148 = and i1 %cusan_isEpochInvalid1146, %cusan_isLocali11147
  %cusan_tagPart1149 = lshr i64 %cusan_ptrInt1136, %cusan_dynOff1143
  %cusan_tag1150 = and i64 %cusan_tagPart1149, 63
  %cusan_alignMask1151 = shl i64 8, %cusan_tag1150
  %cusan_alignMask1152 = sub i64 %cusan_alignMask1151, 1
  %cusan_alignMask1153 = xor i64 %cusan_alignMask1152, -1
  %cusan_alignedPtrInt1154 = and i64 %cusan_rawPtrInt1138, %cusan_alignMask1153
  %cusan_alignedPtr1155 = inttoptr i64 %cusan_alignedPtrInt1154 to ptr
  %cusan_exactSize1156 = load i64, ptr %cusan_alignedPtr1155, align 8
  %cusan_bound1157 = add i64 %cusan_rawPtrInt1138, 8
  %cusan_sizeBound1158 = add i64 %cusan_alignedPtrInt1154, %cusan_exactSize1156
  %cusan_isInvalid1159 = icmp ugt i64 %cusan_bound1157, %cusan_sizeBound1158
  %cusan_accessOff1160 = sub i64 %cusan_rawPtrInt1138, %cusan_alignedPtrInt1154
  %cusan_isInvalidLeft1161 = icmp slt i64 %cusan_accessOff1160, 8
  %cusan_isInvalid1162 = or i1 %cusan_isInvalid1159, %cusan_isInvalidLeft1161
  %cusan_isInvalidFinal1163 = or i1 %cusan_isInvalid1162, %cusan_isInvalidPtr1137
  %cusan_isInvalidOrEpoch1164 = or i1 %cusan_isInvalidFinal1163, %cusan_isEpochInvalidOrPtr1148
  br i1 %cusan_isInvalidOrEpoch1164, label %cusan_warn1165, label %mem.cont1166, !prof !1618

mem.cont1166:                                     ; preds = %cusan_warn1165, %mem.cont1135
  store ptr %13, ptr %cusan_rawPtr1139, align 8, !origUse1 !1676, !cusan_instrumented !1604
    #dbg_declare(ptr %45, !1677, !DIExpression(), !1678)
  %cusan_ptrInt1167 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr111 to i64
  %cusan_isInvalidPtr1168 = icmp uge i64 %cusan_ptrInt1167, -9223372036854775808
  %cusan_rawPtrInt1169 = and i64 %cusan_ptrInt1167, -1152640029630136321
  %cusan_rawPtr1170 = inttoptr i64 %cusan_rawPtrInt1169 to ptr
  %cusan_isLocalShifted1171 = lshr i64 %cusan_ptrInt1167, 48
  %cusan_isLocal1172 = and i64 %cusan_isLocalShifted1171, 1
  %cusan_dynOff1173 = mul i64 %cusan_isLocal1172, 8
  %cusan_dynOff1174 = add i64 %cusan_dynOff1173, 41
  %cusan_ptrEpoch1175 = lshr i64 %cusan_ptrInt1167, 54
  %cusan_ptrEpochCast1176 = trunc i64 %cusan_ptrEpoch1175 to i8
  %cusan_isEpochInvalid1177 = icmp ugt i8 %cusan_ptrEpochCast1176, %cusan_epochRem
  %cusan_isLocali11178 = trunc i64 %cusan_isLocal1172 to i1
  %cusan_isEpochInvalidOrPtr1179 = and i1 %cusan_isEpochInvalid1177, %cusan_isLocali11178
  %cusan_tagPart1180 = lshr i64 %cusan_ptrInt1167, %cusan_dynOff1174
  %cusan_tag1181 = and i64 %cusan_tagPart1180, 63
  %cusan_alignMask1182 = shl i64 8, %cusan_tag1181
  %cusan_alignMask1183 = sub i64 %cusan_alignMask1182, 1
  %cusan_alignMask1184 = xor i64 %cusan_alignMask1183, -1
  %cusan_alignedPtrInt1185 = and i64 %cusan_rawPtrInt1169, %cusan_alignMask1184
  %cusan_alignedPtr1186 = inttoptr i64 %cusan_alignedPtrInt1185 to ptr
  %cusan_exactSize1187 = load i64, ptr %cusan_alignedPtr1186, align 8
  %cusan_bound1188 = add i64 %cusan_rawPtrInt1169, 8
  %cusan_sizeBound1189 = add i64 %cusan_alignedPtrInt1185, %cusan_exactSize1187
  %cusan_isInvalid1190 = icmp ugt i64 %cusan_bound1188, %cusan_sizeBound1189
  %cusan_accessOff1191 = sub i64 %cusan_rawPtrInt1169, %cusan_alignedPtrInt1185
  %cusan_isInvalidLeft1192 = icmp slt i64 %cusan_accessOff1191, 8
  %cusan_isInvalid1193 = or i1 %cusan_isInvalid1190, %cusan_isInvalidLeft1192
  %cusan_isInvalidFinal1194 = or i1 %cusan_isInvalid1193, %cusan_isInvalidPtr1168
  %cusan_isInvalidOrEpoch1195 = or i1 %cusan_isInvalidFinal1194, %cusan_isEpochInvalidOrPtr1179
  br i1 %cusan_isInvalidOrEpoch1195, label %cusan_warn1196, label %mem.cont1197, !prof !1618

mem.cont1197:                                     ; preds = %cusan_warn1196, %mem.cont1166
  store ptr %14, ptr %cusan_rawPtr1170, align 8, !origUse1 !1679, !cusan_instrumented !1604
    #dbg_declare(ptr %46, !1680, !DIExpression(), !1681)
    #dbg_declare(ptr %47, !1682, !DIExpression(), !1683)
  %65 = call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1684
  %cusan_ptrInt1198 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1683
  %cusan_isInvalidPtr1199 = icmp uge i64 %cusan_ptrInt1198, -9223372036854775808, !dbg !1683
  %cusan_rawPtrInt1200 = and i64 %cusan_ptrInt1198, -1152640029630136321, !dbg !1683
  %cusan_rawPtr1201 = inttoptr i64 %cusan_rawPtrInt1200 to ptr, !dbg !1683
  %cusan_isLocalShifted1202 = lshr i64 %cusan_ptrInt1198, 48, !dbg !1683
  %cusan_isLocal1203 = and i64 %cusan_isLocalShifted1202, 1, !dbg !1683
  %cusan_dynOff1204 = mul i64 %cusan_isLocal1203, 8, !dbg !1683
  %cusan_dynOff1205 = add i64 %cusan_dynOff1204, 41, !dbg !1683
  %cusan_ptrEpoch1206 = lshr i64 %cusan_ptrInt1198, 54, !dbg !1683
  %cusan_ptrEpochCast1207 = trunc i64 %cusan_ptrEpoch1206 to i8, !dbg !1683
  %cusan_isEpochInvalid1208 = icmp ugt i8 %cusan_ptrEpochCast1207, %cusan_epochRem, !dbg !1683
  %cusan_isLocali11209 = trunc i64 %cusan_isLocal1203 to i1, !dbg !1683
  %cusan_isEpochInvalidOrPtr1210 = and i1 %cusan_isEpochInvalid1208, %cusan_isLocali11209, !dbg !1683
  %cusan_tagPart1211 = lshr i64 %cusan_ptrInt1198, %cusan_dynOff1205, !dbg !1683
  %cusan_tag1212 = and i64 %cusan_tagPart1211, 63, !dbg !1683
  %cusan_alignMask1213 = shl i64 8, %cusan_tag1212, !dbg !1683
  %cusan_alignMask1214 = sub i64 %cusan_alignMask1213, 1, !dbg !1683
  %cusan_alignMask1215 = xor i64 %cusan_alignMask1214, -1, !dbg !1683
  %cusan_alignedPtrInt1216 = and i64 %cusan_rawPtrInt1200, %cusan_alignMask1215, !dbg !1683
  %cusan_alignedPtr1217 = inttoptr i64 %cusan_alignedPtrInt1216 to ptr, !dbg !1683
  %cusan_exactSize1218 = load i64, ptr %cusan_alignedPtr1217, align 8, !dbg !1683
  %cusan_bound1219 = add i64 %cusan_rawPtrInt1200, 4, !dbg !1683
  %cusan_sizeBound1220 = add i64 %cusan_alignedPtrInt1216, %cusan_exactSize1218, !dbg !1683
  %cusan_isInvalid1221 = icmp ugt i64 %cusan_bound1219, %cusan_sizeBound1220, !dbg !1683
  %cusan_accessOff1222 = sub i64 %cusan_rawPtrInt1200, %cusan_alignedPtrInt1216, !dbg !1683
  %cusan_isInvalidLeft1223 = icmp slt i64 %cusan_accessOff1222, 8, !dbg !1683
  %cusan_isInvalid1224 = or i1 %cusan_isInvalid1221, %cusan_isInvalidLeft1223, !dbg !1683
  %cusan_isInvalidFinal1225 = or i1 %cusan_isInvalid1224, %cusan_isInvalidPtr1199, !dbg !1683
  %cusan_isInvalidOrEpoch1226 = or i1 %cusan_isInvalidFinal1225, %cusan_isEpochInvalidOrPtr1210, !dbg !1683
  br i1 %cusan_isInvalidOrEpoch1226, label %cusan_warn1227, label %mem.cont1228, !dbg !1683, !prof !1618

mem.cont1228:                                     ; preds = %cusan_warn1227, %mem.cont1197
  store i32 %65, ptr %cusan_rawPtr1201, align 4, !dbg !1683, !origUse1 !1687, !cusan_instrumented !1604
    #dbg_declare(ptr %48, !1688, !DIExpression(), !1689)
  %cusan_ptrInt1229 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr123 to i64, !dbg !1689
  %cusan_isInvalidPtr1230 = icmp uge i64 %cusan_ptrInt1229, -9223372036854775808, !dbg !1689
  %cusan_rawPtrInt1231 = and i64 %cusan_ptrInt1229, -1152640029630136321, !dbg !1689
  %cusan_rawPtr1232 = inttoptr i64 %cusan_rawPtrInt1231 to ptr, !dbg !1689
  %cusan_isLocalShifted1233 = lshr i64 %cusan_ptrInt1229, 48, !dbg !1689
  %cusan_isLocal1234 = and i64 %cusan_isLocalShifted1233, 1, !dbg !1689
  %cusan_dynOff1235 = mul i64 %cusan_isLocal1234, 8, !dbg !1689
  %cusan_dynOff1236 = add i64 %cusan_dynOff1235, 41, !dbg !1689
  %cusan_ptrEpoch1237 = lshr i64 %cusan_ptrInt1229, 54, !dbg !1689
  %cusan_ptrEpochCast1238 = trunc i64 %cusan_ptrEpoch1237 to i8, !dbg !1689
  %cusan_isEpochInvalid1239 = icmp ugt i8 %cusan_ptrEpochCast1238, %cusan_epochRem, !dbg !1689
  %cusan_isLocali11240 = trunc i64 %cusan_isLocal1234 to i1, !dbg !1689
  %cusan_isEpochInvalidOrPtr1241 = and i1 %cusan_isEpochInvalid1239, %cusan_isLocali11240, !dbg !1689
  %cusan_tagPart1242 = lshr i64 %cusan_ptrInt1229, %cusan_dynOff1236, !dbg !1689
  %cusan_tag1243 = and i64 %cusan_tagPart1242, 63, !dbg !1689
  %cusan_alignMask1244 = shl i64 8, %cusan_tag1243, !dbg !1689
  %cusan_alignMask1245 = sub i64 %cusan_alignMask1244, 1, !dbg !1689
  %cusan_alignMask1246 = xor i64 %cusan_alignMask1245, -1, !dbg !1689
  %cusan_alignedPtrInt1247 = and i64 %cusan_rawPtrInt1231, %cusan_alignMask1246, !dbg !1689
  %cusan_alignedPtr1248 = inttoptr i64 %cusan_alignedPtrInt1247 to ptr, !dbg !1689
  %cusan_exactSize1249 = load i64, ptr %cusan_alignedPtr1248, align 8, !dbg !1689
  %cusan_bound1250 = add i64 %cusan_rawPtrInt1231, 8, !dbg !1689
  %cusan_sizeBound1251 = add i64 %cusan_alignedPtrInt1247, %cusan_exactSize1249, !dbg !1689
  %cusan_isInvalid1252 = icmp ugt i64 %cusan_bound1250, %cusan_sizeBound1251, !dbg !1689
  %cusan_accessOff1253 = sub i64 %cusan_rawPtrInt1231, %cusan_alignedPtrInt1247, !dbg !1689
  %cusan_isInvalidLeft1254 = icmp slt i64 %cusan_accessOff1253, 8, !dbg !1689
  %cusan_isInvalid1255 = or i1 %cusan_isInvalid1252, %cusan_isInvalidLeft1254, !dbg !1689
  %cusan_isInvalidFinal1256 = or i1 %cusan_isInvalid1255, %cusan_isInvalidPtr1230, !dbg !1689
  %cusan_isInvalidOrEpoch1257 = or i1 %cusan_isInvalidFinal1256, %cusan_isEpochInvalidOrPtr1241, !dbg !1689
  br i1 %cusan_isInvalidOrEpoch1257, label %cusan_warn1258, label %mem.cont1259, !dbg !1689, !prof !1618

mem.cont1259:                                     ; preds = %cusan_warn1258, %mem.cont1228
  store double 0.000000e+00, ptr %cusan_rawPtr1232, align 8, !dbg !1689, !origUse1 !1690, !cusan_instrumented !1604
    #dbg_declare(ptr %49, !1691, !DIExpression(), !1692)
    #dbg_declare(ptr %50, !1693, !DIExpression(), !1694)
    #dbg_declare(ptr %51, !1695, !DIExpression(), !1696)
    #dbg_declare(ptr %52, !1697, !DIExpression(), !1698)
    #dbg_declare(ptr %53, !1699, !DIExpression(), !1700)
    #dbg_declare(ptr %54, !1701, !DIExpression(), !1702)
    #dbg_declare(ptr %55, !1703, !DIExpression(), !1707)
    #dbg_declare(ptr %56, !1708, !DIExpression(), !1709)
  %cusan_ptrInt1260 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr171 to i64, !dbg !1709
  %cusan_isInvalidPtr1261 = icmp uge i64 %cusan_ptrInt1260, -9223372036854775808, !dbg !1709
  %cusan_rawPtrInt1262 = and i64 %cusan_ptrInt1260, -1152640029630136321, !dbg !1709
  %cusan_rawPtr1263 = inttoptr i64 %cusan_rawPtrInt1262 to ptr, !dbg !1709
  %cusan_isLocalShifted1264 = lshr i64 %cusan_ptrInt1260, 48, !dbg !1709
  %cusan_isLocal1265 = and i64 %cusan_isLocalShifted1264, 1, !dbg !1709
  %cusan_dynOff1266 = mul i64 %cusan_isLocal1265, 8, !dbg !1709
  %cusan_dynOff1267 = add i64 %cusan_dynOff1266, 41, !dbg !1709
  %cusan_ptrEpoch1268 = lshr i64 %cusan_ptrInt1260, 54, !dbg !1709
  %cusan_ptrEpochCast1269 = trunc i64 %cusan_ptrEpoch1268 to i8, !dbg !1709
  %cusan_isEpochInvalid1270 = icmp ugt i8 %cusan_ptrEpochCast1269, %cusan_epochRem, !dbg !1709
  %cusan_isLocali11271 = trunc i64 %cusan_isLocal1265 to i1, !dbg !1709
  %cusan_isEpochInvalidOrPtr1272 = and i1 %cusan_isEpochInvalid1270, %cusan_isLocali11271, !dbg !1709
  %cusan_tagPart1273 = lshr i64 %cusan_ptrInt1260, %cusan_dynOff1267, !dbg !1709
  %cusan_tag1274 = and i64 %cusan_tagPart1273, 63, !dbg !1709
  %cusan_alignMask1275 = shl i64 8, %cusan_tag1274, !dbg !1709
  %cusan_alignMask1276 = sub i64 %cusan_alignMask1275, 1, !dbg !1709
  %cusan_alignMask1277 = xor i64 %cusan_alignMask1276, -1, !dbg !1709
  %cusan_alignedPtrInt1278 = and i64 %cusan_rawPtrInt1262, %cusan_alignMask1277, !dbg !1709
  %cusan_alignedPtr1279 = inttoptr i64 %cusan_alignedPtrInt1278 to ptr, !dbg !1709
  %cusan_exactSize1280 = load i64, ptr %cusan_alignedPtr1279, align 8, !dbg !1709
  %cusan_bound1281 = add i64 %cusan_rawPtrInt1262, 8, !dbg !1709
  %cusan_sizeBound1282 = add i64 %cusan_alignedPtrInt1278, %cusan_exactSize1280, !dbg !1709
  %cusan_isInvalid1283 = icmp ugt i64 %cusan_bound1281, %cusan_sizeBound1282, !dbg !1709
  %cusan_accessOff1284 = sub i64 %cusan_rawPtrInt1262, %cusan_alignedPtrInt1278, !dbg !1709
  %cusan_isInvalidLeft1285 = icmp slt i64 %cusan_accessOff1284, 8, !dbg !1709
  %cusan_isInvalid1286 = or i1 %cusan_isInvalid1283, %cusan_isInvalidLeft1285, !dbg !1709
  %cusan_isInvalidFinal1287 = or i1 %cusan_isInvalid1286, %cusan_isInvalidPtr1261, !dbg !1709
  %cusan_isInvalidOrEpoch1288 = or i1 %cusan_isInvalidFinal1287, %cusan_isEpochInvalidOrPtr1272, !dbg !1709
  br i1 %cusan_isInvalidOrEpoch1288, label %cusan_warn1289, label %mem.cont1290, !dbg !1709, !prof !1618

mem.cont1290:                                     ; preds = %cusan_warn1289, %mem.cont1259
  store double 0.000000e+00, ptr %cusan_rawPtr1263, align 8, !dbg !1709, !origUse1 !1710, !cusan_instrumented !1604
    #dbg_declare(ptr %57, !1711, !DIExpression(), !1712)
  %cusan_ptrInt1291 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr177 to i64, !dbg !1712
  %cusan_isInvalidPtr1292 = icmp uge i64 %cusan_ptrInt1291, -9223372036854775808, !dbg !1712
  %cusan_rawPtrInt1293 = and i64 %cusan_ptrInt1291, -1152640029630136321, !dbg !1712
  %cusan_rawPtr1294 = inttoptr i64 %cusan_rawPtrInt1293 to ptr, !dbg !1712
  %cusan_isLocalShifted1295 = lshr i64 %cusan_ptrInt1291, 48, !dbg !1712
  %cusan_isLocal1296 = and i64 %cusan_isLocalShifted1295, 1, !dbg !1712
  %cusan_dynOff1297 = mul i64 %cusan_isLocal1296, 8, !dbg !1712
  %cusan_dynOff1298 = add i64 %cusan_dynOff1297, 41, !dbg !1712
  %cusan_ptrEpoch1299 = lshr i64 %cusan_ptrInt1291, 54, !dbg !1712
  %cusan_ptrEpochCast1300 = trunc i64 %cusan_ptrEpoch1299 to i8, !dbg !1712
  %cusan_isEpochInvalid1301 = icmp ugt i8 %cusan_ptrEpochCast1300, %cusan_epochRem, !dbg !1712
  %cusan_isLocali11302 = trunc i64 %cusan_isLocal1296 to i1, !dbg !1712
  %cusan_isEpochInvalidOrPtr1303 = and i1 %cusan_isEpochInvalid1301, %cusan_isLocali11302, !dbg !1712
  %cusan_tagPart1304 = lshr i64 %cusan_ptrInt1291, %cusan_dynOff1298, !dbg !1712
  %cusan_tag1305 = and i64 %cusan_tagPart1304, 63, !dbg !1712
  %cusan_alignMask1306 = shl i64 8, %cusan_tag1305, !dbg !1712
  %cusan_alignMask1307 = sub i64 %cusan_alignMask1306, 1, !dbg !1712
  %cusan_alignMask1308 = xor i64 %cusan_alignMask1307, -1, !dbg !1712
  %cusan_alignedPtrInt1309 = and i64 %cusan_rawPtrInt1293, %cusan_alignMask1308, !dbg !1712
  %cusan_alignedPtr1310 = inttoptr i64 %cusan_alignedPtrInt1309 to ptr, !dbg !1712
  %cusan_exactSize1311 = load i64, ptr %cusan_alignedPtr1310, align 8, !dbg !1712
  %cusan_bound1312 = add i64 %cusan_rawPtrInt1293, 8, !dbg !1712
  %cusan_sizeBound1313 = add i64 %cusan_alignedPtrInt1309, %cusan_exactSize1311, !dbg !1712
  %cusan_isInvalid1314 = icmp ugt i64 %cusan_bound1312, %cusan_sizeBound1313, !dbg !1712
  %cusan_accessOff1315 = sub i64 %cusan_rawPtrInt1293, %cusan_alignedPtrInt1309, !dbg !1712
  %cusan_isInvalidLeft1316 = icmp slt i64 %cusan_accessOff1315, 8, !dbg !1712
  %cusan_isInvalid1317 = or i1 %cusan_isInvalid1314, %cusan_isInvalidLeft1316, !dbg !1712
  %cusan_isInvalidFinal1318 = or i1 %cusan_isInvalid1317, %cusan_isInvalidPtr1292, !dbg !1712
  %cusan_isInvalidOrEpoch1319 = or i1 %cusan_isInvalidFinal1318, %cusan_isEpochInvalidOrPtr1303, !dbg !1712
  br i1 %cusan_isInvalidOrEpoch1319, label %cusan_warn1320, label %mem.cont1321, !dbg !1712, !prof !1618

mem.cont1321:                                     ; preds = %cusan_warn1320, %mem.cont1290
  store double 0.000000e+00, ptr %cusan_rawPtr1294, align 8, !dbg !1712, !origUse1 !1713, !cusan_instrumented !1604
    #dbg_declare(ptr %58, !1714, !DIExpression(), !1715)
  %cusan_ptrInt1322 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr183 to i64, !dbg !1715
  %cusan_isInvalidPtr1323 = icmp uge i64 %cusan_ptrInt1322, -9223372036854775808, !dbg !1715
  %cusan_rawPtrInt1324 = and i64 %cusan_ptrInt1322, -1152640029630136321, !dbg !1715
  %cusan_rawPtr1325 = inttoptr i64 %cusan_rawPtrInt1324 to ptr, !dbg !1715
  %cusan_isLocalShifted1326 = lshr i64 %cusan_ptrInt1322, 48, !dbg !1715
  %cusan_isLocal1327 = and i64 %cusan_isLocalShifted1326, 1, !dbg !1715
  %cusan_dynOff1328 = mul i64 %cusan_isLocal1327, 8, !dbg !1715
  %cusan_dynOff1329 = add i64 %cusan_dynOff1328, 41, !dbg !1715
  %cusan_ptrEpoch1330 = lshr i64 %cusan_ptrInt1322, 54, !dbg !1715
  %cusan_ptrEpochCast1331 = trunc i64 %cusan_ptrEpoch1330 to i8, !dbg !1715
  %cusan_isEpochInvalid1332 = icmp ugt i8 %cusan_ptrEpochCast1331, %cusan_epochRem, !dbg !1715
  %cusan_isLocali11333 = trunc i64 %cusan_isLocal1327 to i1, !dbg !1715
  %cusan_isEpochInvalidOrPtr1334 = and i1 %cusan_isEpochInvalid1332, %cusan_isLocali11333, !dbg !1715
  %cusan_tagPart1335 = lshr i64 %cusan_ptrInt1322, %cusan_dynOff1329, !dbg !1715
  %cusan_tag1336 = and i64 %cusan_tagPart1335, 63, !dbg !1715
  %cusan_alignMask1337 = shl i64 8, %cusan_tag1336, !dbg !1715
  %cusan_alignMask1338 = sub i64 %cusan_alignMask1337, 1, !dbg !1715
  %cusan_alignMask1339 = xor i64 %cusan_alignMask1338, -1, !dbg !1715
  %cusan_alignedPtrInt1340 = and i64 %cusan_rawPtrInt1324, %cusan_alignMask1339, !dbg !1715
  %cusan_alignedPtr1341 = inttoptr i64 %cusan_alignedPtrInt1340 to ptr, !dbg !1715
  %cusan_exactSize1342 = load i64, ptr %cusan_alignedPtr1341, align 8, !dbg !1715
  %cusan_bound1343 = add i64 %cusan_rawPtrInt1324, 8, !dbg !1715
  %cusan_sizeBound1344 = add i64 %cusan_alignedPtrInt1340, %cusan_exactSize1342, !dbg !1715
  %cusan_isInvalid1345 = icmp ugt i64 %cusan_bound1343, %cusan_sizeBound1344, !dbg !1715
  %cusan_accessOff1346 = sub i64 %cusan_rawPtrInt1324, %cusan_alignedPtrInt1340, !dbg !1715
  %cusan_isInvalidLeft1347 = icmp slt i64 %cusan_accessOff1346, 8, !dbg !1715
  %cusan_isInvalid1348 = or i1 %cusan_isInvalid1345, %cusan_isInvalidLeft1347, !dbg !1715
  %cusan_isInvalidFinal1349 = or i1 %cusan_isInvalid1348, %cusan_isInvalidPtr1323, !dbg !1715
  %cusan_isInvalidOrEpoch1350 = or i1 %cusan_isInvalidFinal1349, %cusan_isEpochInvalidOrPtr1334, !dbg !1715
  br i1 %cusan_isInvalidOrEpoch1350, label %cusan_warn1351, label %mem.cont1352, !dbg !1715, !prof !1618

mem.cont1352:                                     ; preds = %cusan_warn1351, %mem.cont1321
  store double 0.000000e+00, ptr %cusan_rawPtr1325, align 8, !dbg !1715, !origUse1 !1716, !cusan_instrumented !1604
    #dbg_declare(ptr %59, !1717, !DIExpression(), !1718)
  %cusan_ptrInt1353 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr189 to i64, !dbg !1718
  %cusan_isInvalidPtr1354 = icmp uge i64 %cusan_ptrInt1353, -9223372036854775808, !dbg !1718
  %cusan_rawPtrInt1355 = and i64 %cusan_ptrInt1353, -1152640029630136321, !dbg !1718
  %cusan_rawPtr1356 = inttoptr i64 %cusan_rawPtrInt1355 to ptr, !dbg !1718
  %cusan_isLocalShifted1357 = lshr i64 %cusan_ptrInt1353, 48, !dbg !1718
  %cusan_isLocal1358 = and i64 %cusan_isLocalShifted1357, 1, !dbg !1718
  %cusan_dynOff1359 = mul i64 %cusan_isLocal1358, 8, !dbg !1718
  %cusan_dynOff1360 = add i64 %cusan_dynOff1359, 41, !dbg !1718
  %cusan_ptrEpoch1361 = lshr i64 %cusan_ptrInt1353, 54, !dbg !1718
  %cusan_ptrEpochCast1362 = trunc i64 %cusan_ptrEpoch1361 to i8, !dbg !1718
  %cusan_isEpochInvalid1363 = icmp ugt i8 %cusan_ptrEpochCast1362, %cusan_epochRem, !dbg !1718
  %cusan_isLocali11364 = trunc i64 %cusan_isLocal1358 to i1, !dbg !1718
  %cusan_isEpochInvalidOrPtr1365 = and i1 %cusan_isEpochInvalid1363, %cusan_isLocali11364, !dbg !1718
  %cusan_tagPart1366 = lshr i64 %cusan_ptrInt1353, %cusan_dynOff1360, !dbg !1718
  %cusan_tag1367 = and i64 %cusan_tagPart1366, 63, !dbg !1718
  %cusan_alignMask1368 = shl i64 8, %cusan_tag1367, !dbg !1718
  %cusan_alignMask1369 = sub i64 %cusan_alignMask1368, 1, !dbg !1718
  %cusan_alignMask1370 = xor i64 %cusan_alignMask1369, -1, !dbg !1718
  %cusan_alignedPtrInt1371 = and i64 %cusan_rawPtrInt1355, %cusan_alignMask1370, !dbg !1718
  %cusan_alignedPtr1372 = inttoptr i64 %cusan_alignedPtrInt1371 to ptr, !dbg !1718
  %cusan_exactSize1373 = load i64, ptr %cusan_alignedPtr1372, align 8, !dbg !1718
  %cusan_bound1374 = add i64 %cusan_rawPtrInt1355, 8, !dbg !1718
  %cusan_sizeBound1375 = add i64 %cusan_alignedPtrInt1371, %cusan_exactSize1373, !dbg !1718
  %cusan_isInvalid1376 = icmp ugt i64 %cusan_bound1374, %cusan_sizeBound1375, !dbg !1718
  %cusan_accessOff1377 = sub i64 %cusan_rawPtrInt1355, %cusan_alignedPtrInt1371, !dbg !1718
  %cusan_isInvalidLeft1378 = icmp slt i64 %cusan_accessOff1377, 8, !dbg !1718
  %cusan_isInvalid1379 = or i1 %cusan_isInvalid1376, %cusan_isInvalidLeft1378, !dbg !1718
  %cusan_isInvalidFinal1380 = or i1 %cusan_isInvalid1379, %cusan_isInvalidPtr1354, !dbg !1718
  %cusan_isInvalidOrEpoch1381 = or i1 %cusan_isInvalidFinal1380, %cusan_isEpochInvalidOrPtr1365, !dbg !1718
  br i1 %cusan_isInvalidOrEpoch1381, label %cusan_warn1382, label %mem.cont1383, !dbg !1718, !prof !1618

mem.cont1383:                                     ; preds = %cusan_warn1382, %mem.cont1352
  store double 0.000000e+00, ptr %cusan_rawPtr1356, align 8, !dbg !1718, !origUse1 !1719, !cusan_instrumented !1604
  %66 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 0, !dbg !1720, !origUse0 !1721
  %cusan_origPtrInt = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1722
  %cusan_gepPtrInt = ptrtoint ptr %66 to i64, !dbg !1722
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !1722
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !1722
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !1722
  %cusan_dynOff220 = add i64 %cusan_dynOff, 41, !dbg !1722
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff220, !dbg !1722
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !1722
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !1722
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !1722
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !1722
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !1722
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !1722
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !1722
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !1722
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !1722
  %cusan_ptrInt1384 = ptrtoint ptr %cusan_newGEP to i64, !dbg !1722
  %cusan_isInvalidPtr1385 = icmp uge i64 %cusan_ptrInt1384, -9223372036854775808, !dbg !1722
  %cusan_rawPtrInt1386 = and i64 %cusan_ptrInt1384, -1152640029630136321, !dbg !1722
  %cusan_rawPtr1387 = inttoptr i64 %cusan_rawPtrInt1386 to ptr, !dbg !1722
  %cusan_isLocalShifted1388 = lshr i64 %cusan_ptrInt1384, 48, !dbg !1722
  %cusan_isLocal1389 = and i64 %cusan_isLocalShifted1388, 1, !dbg !1722
  %cusan_dynOff1390 = mul i64 %cusan_isLocal1389, 8, !dbg !1722
  %cusan_dynOff1391 = add i64 %cusan_dynOff1390, 41, !dbg !1722
  %cusan_ptrEpoch1392 = lshr i64 %cusan_ptrInt1384, 54, !dbg !1722
  %cusan_ptrEpochCast1393 = trunc i64 %cusan_ptrEpoch1392 to i8, !dbg !1722
  %cusan_isEpochInvalid1394 = icmp ugt i8 %cusan_ptrEpochCast1393, %cusan_epochRem, !dbg !1722
  %cusan_isLocali11395 = trunc i64 %cusan_isLocal1389 to i1, !dbg !1722
  %cusan_isEpochInvalidOrPtr1396 = and i1 %cusan_isEpochInvalid1394, %cusan_isLocali11395, !dbg !1722
  %cusan_tagPart1397 = lshr i64 %cusan_ptrInt1384, %cusan_dynOff1391, !dbg !1722
  %cusan_tag1398 = and i64 %cusan_tagPart1397, 63, !dbg !1722
  %cusan_alignMask1399 = shl i64 8, %cusan_tag1398, !dbg !1722
  %cusan_alignMask1400 = sub i64 %cusan_alignMask1399, 1, !dbg !1722
  %cusan_alignMask1401 = xor i64 %cusan_alignMask1400, -1, !dbg !1722
  %cusan_alignedPtrInt1402 = and i64 %cusan_rawPtrInt1386, %cusan_alignMask1401, !dbg !1722
  %cusan_alignedPtr1403 = inttoptr i64 %cusan_alignedPtrInt1402 to ptr, !dbg !1722
  %cusan_exactSize1404 = load i64, ptr %cusan_alignedPtr1403, align 8, !dbg !1722
  %cusan_bound1405 = add i64 %cusan_rawPtrInt1386, 8, !dbg !1722
  %cusan_sizeBound1406 = add i64 %cusan_alignedPtrInt1402, %cusan_exactSize1404, !dbg !1722
  %cusan_isInvalid1407 = icmp ugt i64 %cusan_bound1405, %cusan_sizeBound1406, !dbg !1722
  %cusan_accessOff1408 = sub i64 %cusan_rawPtrInt1386, %cusan_alignedPtrInt1402, !dbg !1722
  %cusan_isInvalidLeft1409 = icmp slt i64 %cusan_accessOff1408, 8, !dbg !1722
  %cusan_isInvalid1410 = or i1 %cusan_isInvalid1407, %cusan_isInvalidLeft1409, !dbg !1722
  %cusan_isInvalidFinal1411 = or i1 %cusan_isInvalid1410, %cusan_isInvalidPtr1385, !dbg !1722
  %cusan_isInvalidOrEpoch1412 = or i1 %cusan_isInvalidFinal1411, %cusan_isEpochInvalidOrPtr1396, !dbg !1722
  br i1 %cusan_isInvalidOrEpoch1412, label %cusan_warn1413, label %mem.cont1414, !dbg !1722, !prof !1618

mem.cont1414:                                     ; preds = %cusan_warn1413, %mem.cont1383
  store double 0x3FEF5C28F5C28F5C, ptr %cusan_rawPtr1387, align 8, !dbg !1722, !cusan_instrumented !1604
  %67 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 1, !dbg !1723, !origUse0 !1721
  %cusan_origPtrInt221 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1724
  %cusan_gepPtrInt222 = ptrtoint ptr %67 to i64, !dbg !1724
  %cusan_isLocalShifted223 = lshr i64 %cusan_origPtrInt221, 48, !dbg !1724
  %cusan_isLocal224 = and i64 %cusan_isLocalShifted223, 1, !dbg !1724
  %cusan_dynOff225 = mul i64 %cusan_isLocal224, 8, !dbg !1724
  %cusan_dynOff226 = add i64 %cusan_dynOff225, 41, !dbg !1724
  %cusan_tagPart227 = lshr i64 %cusan_origPtrInt221, %cusan_dynOff226, !dbg !1724
  %cusan_tag228 = and i64 %cusan_tagPart227, 63, !dbg !1724
  %cusan_shiftBaseSize229 = add i64 %cusan_tag228, 3, !dbg !1724
  %cusan_leastBits230 = xor i64 %cusan_origPtrInt221, %cusan_gepPtrInt222, !dbg !1724
  %cusan_isInvalid231 = lshr i64 %cusan_leastBits230, %cusan_shiftBaseSize229, !dbg !1724
  %cusan_isInvalidCmp232 = icmp ugt i64 %cusan_isInvalid231, 0, !dbg !1724
  %cusan_isInvalidZExt233 = zext i1 %cusan_isInvalidCmp232 to i64, !dbg !1724
  %cusan_isInvalidShifted234 = shl i64 %cusan_isInvalidZExt233, 63, !dbg !1724
  %cusan_newGEPInt235 = or i64 %cusan_gepPtrInt222, %cusan_isInvalidShifted234, !dbg !1724
  %cusan_newGEP236 = inttoptr i64 %cusan_newGEPInt235 to ptr, !dbg !1724
  %cusan_ptrInt1415 = ptrtoint ptr %cusan_newGEP236 to i64, !dbg !1724
  %cusan_isInvalidPtr1416 = icmp uge i64 %cusan_ptrInt1415, -9223372036854775808, !dbg !1724
  %cusan_rawPtrInt1417 = and i64 %cusan_ptrInt1415, -1152640029630136321, !dbg !1724
  %cusan_rawPtr1418 = inttoptr i64 %cusan_rawPtrInt1417 to ptr, !dbg !1724
  %cusan_isLocalShifted1419 = lshr i64 %cusan_ptrInt1415, 48, !dbg !1724
  %cusan_isLocal1420 = and i64 %cusan_isLocalShifted1419, 1, !dbg !1724
  %cusan_dynOff1421 = mul i64 %cusan_isLocal1420, 8, !dbg !1724
  %cusan_dynOff1422 = add i64 %cusan_dynOff1421, 41, !dbg !1724
  %cusan_ptrEpoch1423 = lshr i64 %cusan_ptrInt1415, 54, !dbg !1724
  %cusan_ptrEpochCast1424 = trunc i64 %cusan_ptrEpoch1423 to i8, !dbg !1724
  %cusan_isEpochInvalid1425 = icmp ugt i8 %cusan_ptrEpochCast1424, %cusan_epochRem, !dbg !1724
  %cusan_isLocali11426 = trunc i64 %cusan_isLocal1420 to i1, !dbg !1724
  %cusan_isEpochInvalidOrPtr1427 = and i1 %cusan_isEpochInvalid1425, %cusan_isLocali11426, !dbg !1724
  %cusan_tagPart1428 = lshr i64 %cusan_ptrInt1415, %cusan_dynOff1422, !dbg !1724
  %cusan_tag1429 = and i64 %cusan_tagPart1428, 63, !dbg !1724
  %cusan_alignMask1430 = shl i64 8, %cusan_tag1429, !dbg !1724
  %cusan_alignMask1431 = sub i64 %cusan_alignMask1430, 1, !dbg !1724
  %cusan_alignMask1432 = xor i64 %cusan_alignMask1431, -1, !dbg !1724
  %cusan_alignedPtrInt1433 = and i64 %cusan_rawPtrInt1417, %cusan_alignMask1432, !dbg !1724
  %cusan_alignedPtr1434 = inttoptr i64 %cusan_alignedPtrInt1433 to ptr, !dbg !1724
  %cusan_exactSize1435 = load i64, ptr %cusan_alignedPtr1434, align 8, !dbg !1724
  %cusan_bound1436 = add i64 %cusan_rawPtrInt1417, 8, !dbg !1724
  %cusan_sizeBound1437 = add i64 %cusan_alignedPtrInt1433, %cusan_exactSize1435, !dbg !1724
  %cusan_isInvalid1438 = icmp ugt i64 %cusan_bound1436, %cusan_sizeBound1437, !dbg !1724
  %cusan_accessOff1439 = sub i64 %cusan_rawPtrInt1417, %cusan_alignedPtrInt1433, !dbg !1724
  %cusan_isInvalidLeft1440 = icmp slt i64 %cusan_accessOff1439, 8, !dbg !1724
  %cusan_isInvalid1441 = or i1 %cusan_isInvalid1438, %cusan_isInvalidLeft1440, !dbg !1724
  %cusan_isInvalidFinal1442 = or i1 %cusan_isInvalid1441, %cusan_isInvalidPtr1416, !dbg !1724
  %cusan_isInvalidOrEpoch1443 = or i1 %cusan_isInvalidFinal1442, %cusan_isEpochInvalidOrPtr1427, !dbg !1724
  br i1 %cusan_isInvalidOrEpoch1443, label %cusan_warn1444, label %mem.cont1445, !dbg !1724, !prof !1618

mem.cont1445:                                     ; preds = %cusan_warn1444, %mem.cont1414
  store double 8.800000e-01, ptr %cusan_rawPtr1418, align 8, !dbg !1724, !cusan_instrumented !1604
  %68 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 0, !dbg !1725, !origUse0 !1721
  %cusan_origPtrInt237 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1725
  %cusan_gepPtrInt238 = ptrtoint ptr %68 to i64, !dbg !1725
  %cusan_isLocalShifted239 = lshr i64 %cusan_origPtrInt237, 48, !dbg !1725
  %cusan_isLocal240 = and i64 %cusan_isLocalShifted239, 1, !dbg !1725
  %cusan_dynOff241 = mul i64 %cusan_isLocal240, 8, !dbg !1725
  %cusan_dynOff242 = add i64 %cusan_dynOff241, 41, !dbg !1725
  %cusan_tagPart243 = lshr i64 %cusan_origPtrInt237, %cusan_dynOff242, !dbg !1725
  %cusan_tag244 = and i64 %cusan_tagPart243, 63, !dbg !1725
  %cusan_shiftBaseSize245 = add i64 %cusan_tag244, 3, !dbg !1725
  %cusan_leastBits246 = xor i64 %cusan_origPtrInt237, %cusan_gepPtrInt238, !dbg !1725
  %cusan_isInvalid247 = lshr i64 %cusan_leastBits246, %cusan_shiftBaseSize245, !dbg !1725
  %cusan_isInvalidCmp248 = icmp ugt i64 %cusan_isInvalid247, 0, !dbg !1725
  %cusan_isInvalidZExt249 = zext i1 %cusan_isInvalidCmp248 to i64, !dbg !1725
  %cusan_isInvalidShifted250 = shl i64 %cusan_isInvalidZExt249, 63, !dbg !1725
  %cusan_newGEPInt251 = or i64 %cusan_gepPtrInt238, %cusan_isInvalidShifted250, !dbg !1725
  %cusan_newGEP252 = inttoptr i64 %cusan_newGEPInt251 to ptr, !dbg !1725
  %cusan_ptrInt1446 = ptrtoint ptr %cusan_newGEP252 to i64, !dbg !1725
  %cusan_isInvalidPtr1447 = icmp uge i64 %cusan_ptrInt1446, -9223372036854775808, !dbg !1725
  %cusan_rawPtrInt1448 = and i64 %cusan_ptrInt1446, -1152640029630136321, !dbg !1725
  %cusan_rawPtr1449 = inttoptr i64 %cusan_rawPtrInt1448 to ptr, !dbg !1725
  %cusan_isLocalShifted1450 = lshr i64 %cusan_ptrInt1446, 48, !dbg !1725
  %cusan_isLocal1451 = and i64 %cusan_isLocalShifted1450, 1, !dbg !1725
  %cusan_dynOff1452 = mul i64 %cusan_isLocal1451, 8, !dbg !1725
  %cusan_dynOff1453 = add i64 %cusan_dynOff1452, 41, !dbg !1725
  %cusan_ptrEpoch1454 = lshr i64 %cusan_ptrInt1446, 54, !dbg !1725
  %cusan_ptrEpochCast1455 = trunc i64 %cusan_ptrEpoch1454 to i8, !dbg !1725
  %cusan_isEpochInvalid1456 = icmp ugt i8 %cusan_ptrEpochCast1455, %cusan_epochRem, !dbg !1725
  %cusan_isLocali11457 = trunc i64 %cusan_isLocal1451 to i1, !dbg !1725
  %cusan_isEpochInvalidOrPtr1458 = and i1 %cusan_isEpochInvalid1456, %cusan_isLocali11457, !dbg !1725
  %cusan_tagPart1459 = lshr i64 %cusan_ptrInt1446, %cusan_dynOff1453, !dbg !1725
  %cusan_tag1460 = and i64 %cusan_tagPart1459, 63, !dbg !1725
  %cusan_alignMask1461 = shl i64 8, %cusan_tag1460, !dbg !1725
  %cusan_alignMask1462 = sub i64 %cusan_alignMask1461, 1, !dbg !1725
  %cusan_alignMask1463 = xor i64 %cusan_alignMask1462, -1, !dbg !1725
  %cusan_alignedPtrInt1464 = and i64 %cusan_rawPtrInt1448, %cusan_alignMask1463, !dbg !1725
  %cusan_alignedPtr1465 = inttoptr i64 %cusan_alignedPtrInt1464 to ptr, !dbg !1725
  %cusan_exactSize1466 = load i64, ptr %cusan_alignedPtr1465, align 8, !dbg !1725
  %cusan_bound1467 = add i64 %cusan_rawPtrInt1448, 8, !dbg !1725
  %cusan_sizeBound1468 = add i64 %cusan_alignedPtrInt1464, %cusan_exactSize1466, !dbg !1725
  %cusan_isInvalid1469 = icmp ugt i64 %cusan_bound1467, %cusan_sizeBound1468, !dbg !1725
  %cusan_accessOff1470 = sub i64 %cusan_rawPtrInt1448, %cusan_alignedPtrInt1464, !dbg !1725
  %cusan_isInvalidLeft1471 = icmp slt i64 %cusan_accessOff1470, 8, !dbg !1725
  %cusan_isInvalid1472 = or i1 %cusan_isInvalid1469, %cusan_isInvalidLeft1471, !dbg !1725
  %cusan_isInvalidFinal1473 = or i1 %cusan_isInvalid1472, %cusan_isInvalidPtr1447, !dbg !1725
  %cusan_isInvalidOrEpoch1474 = or i1 %cusan_isInvalidFinal1473, %cusan_isEpochInvalidOrPtr1458, !dbg !1725
  br i1 %cusan_isInvalidOrEpoch1474, label %cusan_warn1475, label %mem.cont1476, !dbg !1725, !prof !1618

mem.cont1476:                                     ; preds = %cusan_warn1475, %mem.cont1445
  %69 = load double, ptr %cusan_rawPtr1449, align 8, !dbg !1725, !cusan_instrumented !1604
  %cusan_ptrInt1477 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr63 to i64, !dbg !1726
  %cusan_isInvalidPtr1478 = icmp uge i64 %cusan_ptrInt1477, -9223372036854775808, !dbg !1726
  %cusan_rawPtrInt1479 = and i64 %cusan_ptrInt1477, -1152640029630136321, !dbg !1726
  %cusan_rawPtr1480 = inttoptr i64 %cusan_rawPtrInt1479 to ptr, !dbg !1726
  %cusan_isLocalShifted1481 = lshr i64 %cusan_ptrInt1477, 48, !dbg !1726
  %cusan_isLocal1482 = and i64 %cusan_isLocalShifted1481, 1, !dbg !1726
  %cusan_dynOff1483 = mul i64 %cusan_isLocal1482, 8, !dbg !1726
  %cusan_dynOff1484 = add i64 %cusan_dynOff1483, 41, !dbg !1726
  %cusan_ptrEpoch1485 = lshr i64 %cusan_ptrInt1477, 54, !dbg !1726
  %cusan_ptrEpochCast1486 = trunc i64 %cusan_ptrEpoch1485 to i8, !dbg !1726
  %cusan_isEpochInvalid1487 = icmp ugt i8 %cusan_ptrEpochCast1486, %cusan_epochRem, !dbg !1726
  %cusan_isLocali11488 = trunc i64 %cusan_isLocal1482 to i1, !dbg !1726
  %cusan_isEpochInvalidOrPtr1489 = and i1 %cusan_isEpochInvalid1487, %cusan_isLocali11488, !dbg !1726
  %cusan_tagPart1490 = lshr i64 %cusan_ptrInt1477, %cusan_dynOff1484, !dbg !1726
  %cusan_tag1491 = and i64 %cusan_tagPart1490, 63, !dbg !1726
  %cusan_alignMask1492 = shl i64 8, %cusan_tag1491, !dbg !1726
  %cusan_alignMask1493 = sub i64 %cusan_alignMask1492, 1, !dbg !1726
  %cusan_alignMask1494 = xor i64 %cusan_alignMask1493, -1, !dbg !1726
  %cusan_alignedPtrInt1495 = and i64 %cusan_rawPtrInt1479, %cusan_alignMask1494, !dbg !1726
  %cusan_alignedPtr1496 = inttoptr i64 %cusan_alignedPtrInt1495 to ptr, !dbg !1726
  %cusan_exactSize1497 = load i64, ptr %cusan_alignedPtr1496, align 8, !dbg !1726
  %cusan_bound1498 = add i64 %cusan_rawPtrInt1479, 8, !dbg !1726
  %cusan_sizeBound1499 = add i64 %cusan_alignedPtrInt1495, %cusan_exactSize1497, !dbg !1726
  %cusan_isInvalid1500 = icmp ugt i64 %cusan_bound1498, %cusan_sizeBound1499, !dbg !1726
  %cusan_accessOff1501 = sub i64 %cusan_rawPtrInt1479, %cusan_alignedPtrInt1495, !dbg !1726
  %cusan_isInvalidLeft1502 = icmp slt i64 %cusan_accessOff1501, 8, !dbg !1726
  %cusan_isInvalid1503 = or i1 %cusan_isInvalid1500, %cusan_isInvalidLeft1502, !dbg !1726
  %cusan_isInvalidFinal1504 = or i1 %cusan_isInvalid1503, %cusan_isInvalidPtr1478, !dbg !1726
  %cusan_isInvalidOrEpoch1505 = or i1 %cusan_isInvalidFinal1504, %cusan_isEpochInvalidOrPtr1489, !dbg !1726
  br i1 %cusan_isInvalidOrEpoch1505, label %cusan_warn1506, label %mem.cont1507, !dbg !1726, !prof !1618

mem.cont1507:                                     ; preds = %cusan_warn1506, %mem.cont1476
  %70 = load ptr, ptr %cusan_rawPtr1480, align 8, !dbg !1726, !origUse0 !1655, !cusan_instrumented !1604
  %cusan_ptrInt1508 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1727
  %cusan_isInvalidPtr1509 = icmp uge i64 %cusan_ptrInt1508, -9223372036854775808, !dbg !1727
  %cusan_rawPtrInt1510 = and i64 %cusan_ptrInt1508, -1152640029630136321, !dbg !1727
  %cusan_rawPtr1511 = inttoptr i64 %cusan_rawPtrInt1510 to ptr, !dbg !1727
  %cusan_isLocalShifted1512 = lshr i64 %cusan_ptrInt1508, 48, !dbg !1727
  %cusan_isLocal1513 = and i64 %cusan_isLocalShifted1512, 1, !dbg !1727
  %cusan_dynOff1514 = mul i64 %cusan_isLocal1513, 8, !dbg !1727
  %cusan_dynOff1515 = add i64 %cusan_dynOff1514, 41, !dbg !1727
  %cusan_ptrEpoch1516 = lshr i64 %cusan_ptrInt1508, 54, !dbg !1727
  %cusan_ptrEpochCast1517 = trunc i64 %cusan_ptrEpoch1516 to i8, !dbg !1727
  %cusan_isEpochInvalid1518 = icmp ugt i8 %cusan_ptrEpochCast1517, %cusan_epochRem, !dbg !1727
  %cusan_isLocali11519 = trunc i64 %cusan_isLocal1513 to i1, !dbg !1727
  %cusan_isEpochInvalidOrPtr1520 = and i1 %cusan_isEpochInvalid1518, %cusan_isLocali11519, !dbg !1727
  %cusan_tagPart1521 = lshr i64 %cusan_ptrInt1508, %cusan_dynOff1515, !dbg !1727
  %cusan_tag1522 = and i64 %cusan_tagPart1521, 63, !dbg !1727
  %cusan_alignMask1523 = shl i64 8, %cusan_tag1522, !dbg !1727
  %cusan_alignMask1524 = sub i64 %cusan_alignMask1523, 1, !dbg !1727
  %cusan_alignMask1525 = xor i64 %cusan_alignMask1524, -1, !dbg !1727
  %cusan_alignedPtrInt1526 = and i64 %cusan_rawPtrInt1510, %cusan_alignMask1525, !dbg !1727
  %cusan_alignedPtr1527 = inttoptr i64 %cusan_alignedPtrInt1526 to ptr, !dbg !1727
  %cusan_exactSize1528 = load i64, ptr %cusan_alignedPtr1527, align 8, !dbg !1727
  %cusan_bound1529 = add i64 %cusan_rawPtrInt1510, 4, !dbg !1727
  %cusan_sizeBound1530 = add i64 %cusan_alignedPtrInt1526, %cusan_exactSize1528, !dbg !1727
  %cusan_isInvalid1531 = icmp ugt i64 %cusan_bound1529, %cusan_sizeBound1530, !dbg !1727
  %cusan_accessOff1532 = sub i64 %cusan_rawPtrInt1510, %cusan_alignedPtrInt1526, !dbg !1727
  %cusan_isInvalidLeft1533 = icmp slt i64 %cusan_accessOff1532, 8, !dbg !1727
  %cusan_isInvalid1534 = or i1 %cusan_isInvalid1531, %cusan_isInvalidLeft1533, !dbg !1727
  %cusan_isInvalidFinal1535 = or i1 %cusan_isInvalid1534, %cusan_isInvalidPtr1509, !dbg !1727
  %cusan_isInvalidOrEpoch1536 = or i1 %cusan_isInvalidFinal1535, %cusan_isEpochInvalidOrPtr1520, !dbg !1727
  br i1 %cusan_isInvalidOrEpoch1536, label %cusan_warn1537, label %mem.cont1538, !dbg !1727, !prof !1618

mem.cont1538:                                     ; preds = %cusan_warn1537, %mem.cont1507
  %71 = load i32, ptr %cusan_rawPtr1511, align 4, !dbg !1727, !origUse0 !1687, !cusan_instrumented !1604
  %72 = sext i32 %71 to i64, !dbg !1726
  %73 = getelementptr inbounds double, ptr %70, i64 %72, !dbg !1726
  %cusan_origPtrInt253 = ptrtoint ptr %70 to i64, !dbg !1726
  %cusan_gepPtrInt254 = ptrtoint ptr %73 to i64, !dbg !1726
  %cusan_isLocalShifted255 = lshr i64 %cusan_origPtrInt253, 48, !dbg !1726
  %cusan_isLocal256 = and i64 %cusan_isLocalShifted255, 1, !dbg !1726
  %cusan_dynOff257 = mul i64 %cusan_isLocal256, 8, !dbg !1726
  %cusan_dynOff258 = add i64 %cusan_dynOff257, 41, !dbg !1726
  %cusan_tagPart259 = lshr i64 %cusan_origPtrInt253, %cusan_dynOff258, !dbg !1726
  %cusan_tag260 = and i64 %cusan_tagPart259, 63, !dbg !1726
  %cusan_shiftBaseSize261 = add i64 %cusan_tag260, 3, !dbg !1726
  %cusan_leastBits262 = xor i64 %cusan_origPtrInt253, %cusan_gepPtrInt254, !dbg !1726
  %cusan_isInvalid263 = lshr i64 %cusan_leastBits262, %cusan_shiftBaseSize261, !dbg !1726
  %cusan_isInvalidCmp264 = icmp ugt i64 %cusan_isInvalid263, 0, !dbg !1726
  %cusan_isInvalidZExt265 = zext i1 %cusan_isInvalidCmp264 to i64, !dbg !1726
  %cusan_isInvalidShifted266 = shl i64 %cusan_isInvalidZExt265, 63, !dbg !1726
  %cusan_newGEPInt267 = or i64 %cusan_gepPtrInt254, %cusan_isInvalidShifted266, !dbg !1726
  %cusan_newGEP268 = inttoptr i64 %cusan_newGEPInt267 to ptr, !dbg !1726
  %cusan_ptrInt1539 = ptrtoint ptr %cusan_newGEP268 to i64, !dbg !1726
  %cusan_isInvalidPtr1540 = icmp uge i64 %cusan_ptrInt1539, -9223372036854775808, !dbg !1726
  %cusan_rawPtrInt1541 = and i64 %cusan_ptrInt1539, -1152640029630136321, !dbg !1726
  %cusan_rawPtr1542 = inttoptr i64 %cusan_rawPtrInt1541 to ptr, !dbg !1726
  %cusan_isLocalShifted1543 = lshr i64 %cusan_ptrInt1539, 48, !dbg !1726
  %cusan_isLocal1544 = and i64 %cusan_isLocalShifted1543, 1, !dbg !1726
  %cusan_dynOff1545 = mul i64 %cusan_isLocal1544, 8, !dbg !1726
  %cusan_dynOff1546 = add i64 %cusan_dynOff1545, 41, !dbg !1726
  %cusan_ptrEpoch1547 = lshr i64 %cusan_ptrInt1539, 54, !dbg !1726
  %cusan_ptrEpochCast1548 = trunc i64 %cusan_ptrEpoch1547 to i8, !dbg !1726
  %cusan_isEpochInvalid1549 = icmp ugt i8 %cusan_ptrEpochCast1548, %cusan_epochRem, !dbg !1726
  %cusan_isLocali11550 = trunc i64 %cusan_isLocal1544 to i1, !dbg !1726
  %cusan_isEpochInvalidOrPtr1551 = and i1 %cusan_isEpochInvalid1549, %cusan_isLocali11550, !dbg !1726
  %cusan_tagPart1552 = lshr i64 %cusan_ptrInt1539, %cusan_dynOff1546, !dbg !1726
  %cusan_tag1553 = and i64 %cusan_tagPart1552, 63, !dbg !1726
  %cusan_alignMask1554 = shl i64 8, %cusan_tag1553, !dbg !1726
  %cusan_alignMask1555 = sub i64 %cusan_alignMask1554, 1, !dbg !1726
  %cusan_alignMask1556 = xor i64 %cusan_alignMask1555, -1, !dbg !1726
  %cusan_alignedPtrInt1557 = and i64 %cusan_rawPtrInt1541, %cusan_alignMask1556, !dbg !1726
  %cusan_alignedPtr1558 = inttoptr i64 %cusan_alignedPtrInt1557 to ptr, !dbg !1726
  %cusan_exactSize1559 = load i64, ptr %cusan_alignedPtr1558, align 8, !dbg !1726
  %cusan_bound1560 = add i64 %cusan_rawPtrInt1541, 8, !dbg !1726
  %cusan_sizeBound1561 = add i64 %cusan_alignedPtrInt1557, %cusan_exactSize1559, !dbg !1726
  %cusan_isInvalid1562 = icmp ugt i64 %cusan_bound1560, %cusan_sizeBound1561, !dbg !1726
  %cusan_accessOff1563 = sub i64 %cusan_rawPtrInt1541, %cusan_alignedPtrInt1557, !dbg !1726
  %cusan_isInvalidLeft1564 = icmp slt i64 %cusan_accessOff1563, 8, !dbg !1726
  %cusan_isInvalid1565 = or i1 %cusan_isInvalid1562, %cusan_isInvalidLeft1564, !dbg !1726
  %cusan_isInvalidFinal1566 = or i1 %cusan_isInvalid1565, %cusan_isInvalidPtr1540, !dbg !1726
  %cusan_isInvalidOrEpoch1567 = or i1 %cusan_isInvalidFinal1566, %cusan_isEpochInvalidOrPtr1551, !dbg !1726
  br i1 %cusan_isInvalidOrEpoch1567, label %cusan_warn1568, label %mem.cont1569, !dbg !1726, !prof !1618

mem.cont1569:                                     ; preds = %cusan_warn1568, %mem.cont1538
  %74 = load double, ptr %cusan_rawPtr1542, align 8, !dbg !1726, !cusan_instrumented !1604
  %75 = fmul contract double %69, %74, !dbg !1728
  %cusan_ptrInt1570 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr75 to i64, !dbg !1729
  %cusan_isInvalidPtr1571 = icmp uge i64 %cusan_ptrInt1570, -9223372036854775808, !dbg !1729
  %cusan_rawPtrInt1572 = and i64 %cusan_ptrInt1570, -1152640029630136321, !dbg !1729
  %cusan_rawPtr1573 = inttoptr i64 %cusan_rawPtrInt1572 to ptr, !dbg !1729
  %cusan_isLocalShifted1574 = lshr i64 %cusan_ptrInt1570, 48, !dbg !1729
  %cusan_isLocal1575 = and i64 %cusan_isLocalShifted1574, 1, !dbg !1729
  %cusan_dynOff1576 = mul i64 %cusan_isLocal1575, 8, !dbg !1729
  %cusan_dynOff1577 = add i64 %cusan_dynOff1576, 41, !dbg !1729
  %cusan_ptrEpoch1578 = lshr i64 %cusan_ptrInt1570, 54, !dbg !1729
  %cusan_ptrEpochCast1579 = trunc i64 %cusan_ptrEpoch1578 to i8, !dbg !1729
  %cusan_isEpochInvalid1580 = icmp ugt i8 %cusan_ptrEpochCast1579, %cusan_epochRem, !dbg !1729
  %cusan_isLocali11581 = trunc i64 %cusan_isLocal1575 to i1, !dbg !1729
  %cusan_isEpochInvalidOrPtr1582 = and i1 %cusan_isEpochInvalid1580, %cusan_isLocali11581, !dbg !1729
  %cusan_tagPart1583 = lshr i64 %cusan_ptrInt1570, %cusan_dynOff1577, !dbg !1729
  %cusan_tag1584 = and i64 %cusan_tagPart1583, 63, !dbg !1729
  %cusan_alignMask1585 = shl i64 8, %cusan_tag1584, !dbg !1729
  %cusan_alignMask1586 = sub i64 %cusan_alignMask1585, 1, !dbg !1729
  %cusan_alignMask1587 = xor i64 %cusan_alignMask1586, -1, !dbg !1729
  %cusan_alignedPtrInt1588 = and i64 %cusan_rawPtrInt1572, %cusan_alignMask1587, !dbg !1729
  %cusan_alignedPtr1589 = inttoptr i64 %cusan_alignedPtrInt1588 to ptr, !dbg !1729
  %cusan_exactSize1590 = load i64, ptr %cusan_alignedPtr1589, align 8, !dbg !1729
  %cusan_bound1591 = add i64 %cusan_rawPtrInt1572, 8, !dbg !1729
  %cusan_sizeBound1592 = add i64 %cusan_alignedPtrInt1588, %cusan_exactSize1590, !dbg !1729
  %cusan_isInvalid1593 = icmp ugt i64 %cusan_bound1591, %cusan_sizeBound1592, !dbg !1729
  %cusan_accessOff1594 = sub i64 %cusan_rawPtrInt1572, %cusan_alignedPtrInt1588, !dbg !1729
  %cusan_isInvalidLeft1595 = icmp slt i64 %cusan_accessOff1594, 8, !dbg !1729
  %cusan_isInvalid1596 = or i1 %cusan_isInvalid1593, %cusan_isInvalidLeft1595, !dbg !1729
  %cusan_isInvalidFinal1597 = or i1 %cusan_isInvalid1596, %cusan_isInvalidPtr1571, !dbg !1729
  %cusan_isInvalidOrEpoch1598 = or i1 %cusan_isInvalidFinal1597, %cusan_isEpochInvalidOrPtr1582, !dbg !1729
  br i1 %cusan_isInvalidOrEpoch1598, label %cusan_warn1599, label %mem.cont1600, !dbg !1729, !prof !1618

mem.cont1600:                                     ; preds = %cusan_warn1599, %mem.cont1569
  %76 = load ptr, ptr %cusan_rawPtr1573, align 8, !dbg !1729, !origUse0 !1661, !cusan_instrumented !1604
  %cusan_ptrInt1601 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1730
  %cusan_isInvalidPtr1602 = icmp uge i64 %cusan_ptrInt1601, -9223372036854775808, !dbg !1730
  %cusan_rawPtrInt1603 = and i64 %cusan_ptrInt1601, -1152640029630136321, !dbg !1730
  %cusan_rawPtr1604 = inttoptr i64 %cusan_rawPtrInt1603 to ptr, !dbg !1730
  %cusan_isLocalShifted1605 = lshr i64 %cusan_ptrInt1601, 48, !dbg !1730
  %cusan_isLocal1606 = and i64 %cusan_isLocalShifted1605, 1, !dbg !1730
  %cusan_dynOff1607 = mul i64 %cusan_isLocal1606, 8, !dbg !1730
  %cusan_dynOff1608 = add i64 %cusan_dynOff1607, 41, !dbg !1730
  %cusan_ptrEpoch1609 = lshr i64 %cusan_ptrInt1601, 54, !dbg !1730
  %cusan_ptrEpochCast1610 = trunc i64 %cusan_ptrEpoch1609 to i8, !dbg !1730
  %cusan_isEpochInvalid1611 = icmp ugt i8 %cusan_ptrEpochCast1610, %cusan_epochRem, !dbg !1730
  %cusan_isLocali11612 = trunc i64 %cusan_isLocal1606 to i1, !dbg !1730
  %cusan_isEpochInvalidOrPtr1613 = and i1 %cusan_isEpochInvalid1611, %cusan_isLocali11612, !dbg !1730
  %cusan_tagPart1614 = lshr i64 %cusan_ptrInt1601, %cusan_dynOff1608, !dbg !1730
  %cusan_tag1615 = and i64 %cusan_tagPart1614, 63, !dbg !1730
  %cusan_alignMask1616 = shl i64 8, %cusan_tag1615, !dbg !1730
  %cusan_alignMask1617 = sub i64 %cusan_alignMask1616, 1, !dbg !1730
  %cusan_alignMask1618 = xor i64 %cusan_alignMask1617, -1, !dbg !1730
  %cusan_alignedPtrInt1619 = and i64 %cusan_rawPtrInt1603, %cusan_alignMask1618, !dbg !1730
  %cusan_alignedPtr1620 = inttoptr i64 %cusan_alignedPtrInt1619 to ptr, !dbg !1730
  %cusan_exactSize1621 = load i64, ptr %cusan_alignedPtr1620, align 8, !dbg !1730
  %cusan_bound1622 = add i64 %cusan_rawPtrInt1603, 4, !dbg !1730
  %cusan_sizeBound1623 = add i64 %cusan_alignedPtrInt1619, %cusan_exactSize1621, !dbg !1730
  %cusan_isInvalid1624 = icmp ugt i64 %cusan_bound1622, %cusan_sizeBound1623, !dbg !1730
  %cusan_accessOff1625 = sub i64 %cusan_rawPtrInt1603, %cusan_alignedPtrInt1619, !dbg !1730
  %cusan_isInvalidLeft1626 = icmp slt i64 %cusan_accessOff1625, 8, !dbg !1730
  %cusan_isInvalid1627 = or i1 %cusan_isInvalid1624, %cusan_isInvalidLeft1626, !dbg !1730
  %cusan_isInvalidFinal1628 = or i1 %cusan_isInvalid1627, %cusan_isInvalidPtr1602, !dbg !1730
  %cusan_isInvalidOrEpoch1629 = or i1 %cusan_isInvalidFinal1628, %cusan_isEpochInvalidOrPtr1613, !dbg !1730
  br i1 %cusan_isInvalidOrEpoch1629, label %cusan_warn1630, label %mem.cont1631, !dbg !1730, !prof !1618

mem.cont1631:                                     ; preds = %cusan_warn1630, %mem.cont1600
  %77 = load i32, ptr %cusan_rawPtr1604, align 4, !dbg !1730, !origUse0 !1687, !cusan_instrumented !1604
  %78 = sext i32 %77 to i64, !dbg !1729
  %79 = getelementptr inbounds double, ptr %76, i64 %78, !dbg !1729
  %cusan_origPtrInt269 = ptrtoint ptr %76 to i64, !dbg !1729
  %cusan_gepPtrInt270 = ptrtoint ptr %79 to i64, !dbg !1729
  %cusan_isLocalShifted271 = lshr i64 %cusan_origPtrInt269, 48, !dbg !1729
  %cusan_isLocal272 = and i64 %cusan_isLocalShifted271, 1, !dbg !1729
  %cusan_dynOff273 = mul i64 %cusan_isLocal272, 8, !dbg !1729
  %cusan_dynOff274 = add i64 %cusan_dynOff273, 41, !dbg !1729
  %cusan_tagPart275 = lshr i64 %cusan_origPtrInt269, %cusan_dynOff274, !dbg !1729
  %cusan_tag276 = and i64 %cusan_tagPart275, 63, !dbg !1729
  %cusan_shiftBaseSize277 = add i64 %cusan_tag276, 3, !dbg !1729
  %cusan_leastBits278 = xor i64 %cusan_origPtrInt269, %cusan_gepPtrInt270, !dbg !1729
  %cusan_isInvalid279 = lshr i64 %cusan_leastBits278, %cusan_shiftBaseSize277, !dbg !1729
  %cusan_isInvalidCmp280 = icmp ugt i64 %cusan_isInvalid279, 0, !dbg !1729
  %cusan_isInvalidZExt281 = zext i1 %cusan_isInvalidCmp280 to i64, !dbg !1729
  %cusan_isInvalidShifted282 = shl i64 %cusan_isInvalidZExt281, 63, !dbg !1729
  %cusan_newGEPInt283 = or i64 %cusan_gepPtrInt270, %cusan_isInvalidShifted282, !dbg !1729
  %cusan_newGEP284 = inttoptr i64 %cusan_newGEPInt283 to ptr, !dbg !1729
  %cusan_ptrInt1632 = ptrtoint ptr %cusan_newGEP284 to i64, !dbg !1729
  %cusan_isInvalidPtr1633 = icmp uge i64 %cusan_ptrInt1632, -9223372036854775808, !dbg !1729
  %cusan_rawPtrInt1634 = and i64 %cusan_ptrInt1632, -1152640029630136321, !dbg !1729
  %cusan_rawPtr1635 = inttoptr i64 %cusan_rawPtrInt1634 to ptr, !dbg !1729
  %cusan_isLocalShifted1636 = lshr i64 %cusan_ptrInt1632, 48, !dbg !1729
  %cusan_isLocal1637 = and i64 %cusan_isLocalShifted1636, 1, !dbg !1729
  %cusan_dynOff1638 = mul i64 %cusan_isLocal1637, 8, !dbg !1729
  %cusan_dynOff1639 = add i64 %cusan_dynOff1638, 41, !dbg !1729
  %cusan_ptrEpoch1640 = lshr i64 %cusan_ptrInt1632, 54, !dbg !1729
  %cusan_ptrEpochCast1641 = trunc i64 %cusan_ptrEpoch1640 to i8, !dbg !1729
  %cusan_isEpochInvalid1642 = icmp ugt i8 %cusan_ptrEpochCast1641, %cusan_epochRem, !dbg !1729
  %cusan_isLocali11643 = trunc i64 %cusan_isLocal1637 to i1, !dbg !1729
  %cusan_isEpochInvalidOrPtr1644 = and i1 %cusan_isEpochInvalid1642, %cusan_isLocali11643, !dbg !1729
  %cusan_tagPart1645 = lshr i64 %cusan_ptrInt1632, %cusan_dynOff1639, !dbg !1729
  %cusan_tag1646 = and i64 %cusan_tagPart1645, 63, !dbg !1729
  %cusan_alignMask1647 = shl i64 8, %cusan_tag1646, !dbg !1729
  %cusan_alignMask1648 = sub i64 %cusan_alignMask1647, 1, !dbg !1729
  %cusan_alignMask1649 = xor i64 %cusan_alignMask1648, -1, !dbg !1729
  %cusan_alignedPtrInt1650 = and i64 %cusan_rawPtrInt1634, %cusan_alignMask1649, !dbg !1729
  %cusan_alignedPtr1651 = inttoptr i64 %cusan_alignedPtrInt1650 to ptr, !dbg !1729
  %cusan_exactSize1652 = load i64, ptr %cusan_alignedPtr1651, align 8, !dbg !1729
  %cusan_bound1653 = add i64 %cusan_rawPtrInt1634, 8, !dbg !1729
  %cusan_sizeBound1654 = add i64 %cusan_alignedPtrInt1650, %cusan_exactSize1652, !dbg !1729
  %cusan_isInvalid1655 = icmp ugt i64 %cusan_bound1653, %cusan_sizeBound1654, !dbg !1729
  %cusan_accessOff1656 = sub i64 %cusan_rawPtrInt1634, %cusan_alignedPtrInt1650, !dbg !1729
  %cusan_isInvalidLeft1657 = icmp slt i64 %cusan_accessOff1656, 8, !dbg !1729
  %cusan_isInvalid1658 = or i1 %cusan_isInvalid1655, %cusan_isInvalidLeft1657, !dbg !1729
  %cusan_isInvalidFinal1659 = or i1 %cusan_isInvalid1658, %cusan_isInvalidPtr1633, !dbg !1729
  %cusan_isInvalidOrEpoch1660 = or i1 %cusan_isInvalidFinal1659, %cusan_isEpochInvalidOrPtr1644, !dbg !1729
  br i1 %cusan_isInvalidOrEpoch1660, label %cusan_warn1661, label %mem.cont1662, !dbg !1729, !prof !1618

mem.cont1662:                                     ; preds = %cusan_warn1661, %mem.cont1631
  %80 = load double, ptr %cusan_rawPtr1635, align 8, !dbg !1729, !cusan_instrumented !1604
  %81 = fadd contract double %75, %80, !dbg !1731
  %cusan_ptrInt1663 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64
  %cusan_isInvalidPtr1664 = icmp uge i64 %cusan_ptrInt1663, -9223372036854775808
  %cusan_rawPtrInt1665 = and i64 %cusan_ptrInt1663, -1152640029630136321
  %cusan_rawPtr1666 = inttoptr i64 %cusan_rawPtrInt1665 to ptr
  %cusan_isLocalShifted1667 = lshr i64 %cusan_ptrInt1663, 48
  %cusan_isLocal1668 = and i64 %cusan_isLocalShifted1667, 1
  %cusan_dynOff1669 = mul i64 %cusan_isLocal1668, 8
  %cusan_dynOff1670 = add i64 %cusan_dynOff1669, 41
  %cusan_ptrEpoch1671 = lshr i64 %cusan_ptrInt1663, 54
  %cusan_ptrEpochCast1672 = trunc i64 %cusan_ptrEpoch1671 to i8
  %cusan_isEpochInvalid1673 = icmp ugt i8 %cusan_ptrEpochCast1672, %cusan_epochRem
  %cusan_isLocali11674 = trunc i64 %cusan_isLocal1668 to i1
  %cusan_isEpochInvalidOrPtr1675 = and i1 %cusan_isEpochInvalid1673, %cusan_isLocali11674
  %cusan_tagPart1676 = lshr i64 %cusan_ptrInt1663, %cusan_dynOff1670
  %cusan_tag1677 = and i64 %cusan_tagPart1676, 63
  %cusan_alignMask1678 = shl i64 8, %cusan_tag1677
  %cusan_alignMask1679 = sub i64 %cusan_alignMask1678, 1
  %cusan_alignMask1680 = xor i64 %cusan_alignMask1679, -1
  %cusan_alignedPtrInt1681 = and i64 %cusan_rawPtrInt1665, %cusan_alignMask1680
  %cusan_alignedPtr1682 = inttoptr i64 %cusan_alignedPtrInt1681 to ptr
  %cusan_exactSize1683 = load i64, ptr %cusan_alignedPtr1682, align 8
  %cusan_bound1684 = add i64 %cusan_rawPtrInt1665, 8
  %cusan_sizeBound1685 = add i64 %cusan_alignedPtrInt1681, %cusan_exactSize1683
  %cusan_isInvalid1686 = icmp ugt i64 %cusan_bound1684, %cusan_sizeBound1685
  %cusan_accessOff1687 = sub i64 %cusan_rawPtrInt1665, %cusan_alignedPtrInt1681
  %cusan_isInvalidLeft1688 = icmp slt i64 %cusan_accessOff1687, 8
  %cusan_isInvalid1689 = or i1 %cusan_isInvalid1686, %cusan_isInvalidLeft1688
  %cusan_isInvalidFinal1690 = or i1 %cusan_isInvalid1689, %cusan_isInvalidPtr1664
  %cusan_isInvalidOrEpoch1691 = or i1 %cusan_isInvalidFinal1690, %cusan_isEpochInvalidOrPtr1675
  br i1 %cusan_isInvalidOrEpoch1691, label %cusan_warn1692, label %mem.cont1693, !prof !1618

mem.cont1693:                                     ; preds = %cusan_warn1692, %mem.cont1662
  store double %81, ptr %cusan_rawPtr1666, align 8, !origUse1 !1732, !cusan_instrumented !1604
    #dbg_declare(ptr %28, !1733, !DIExpression(), !1735)
  %cusan_ptrInt1694 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !1737
  %cusan_isInvalidPtr1695 = icmp uge i64 %cusan_ptrInt1694, -9223372036854775808, !dbg !1737
  %cusan_rawPtrInt1696 = and i64 %cusan_ptrInt1694, -1152640029630136321, !dbg !1737
  %cusan_rawPtr1697 = inttoptr i64 %cusan_rawPtrInt1696 to ptr, !dbg !1737
  %cusan_isLocalShifted1698 = lshr i64 %cusan_ptrInt1694, 48, !dbg !1737
  %cusan_isLocal1699 = and i64 %cusan_isLocalShifted1698, 1, !dbg !1737
  %cusan_dynOff1700 = mul i64 %cusan_isLocal1699, 8, !dbg !1737
  %cusan_dynOff1701 = add i64 %cusan_dynOff1700, 41, !dbg !1737
  %cusan_ptrEpoch1702 = lshr i64 %cusan_ptrInt1694, 54, !dbg !1737
  %cusan_ptrEpochCast1703 = trunc i64 %cusan_ptrEpoch1702 to i8, !dbg !1737
  %cusan_isEpochInvalid1704 = icmp ugt i8 %cusan_ptrEpochCast1703, %cusan_epochRem, !dbg !1737
  %cusan_isLocali11705 = trunc i64 %cusan_isLocal1699 to i1, !dbg !1737
  %cusan_isEpochInvalidOrPtr1706 = and i1 %cusan_isEpochInvalid1704, %cusan_isLocali11705, !dbg !1737
  %cusan_tagPart1707 = lshr i64 %cusan_ptrInt1694, %cusan_dynOff1701, !dbg !1737
  %cusan_tag1708 = and i64 %cusan_tagPart1707, 63, !dbg !1737
  %cusan_alignMask1709 = shl i64 8, %cusan_tag1708, !dbg !1737
  %cusan_alignMask1710 = sub i64 %cusan_alignMask1709, 1, !dbg !1737
  %cusan_alignMask1711 = xor i64 %cusan_alignMask1710, -1, !dbg !1737
  %cusan_alignedPtrInt1712 = and i64 %cusan_rawPtrInt1696, %cusan_alignMask1711, !dbg !1737
  %cusan_alignedPtr1713 = inttoptr i64 %cusan_alignedPtrInt1712 to ptr, !dbg !1737
  %cusan_exactSize1714 = load i64, ptr %cusan_alignedPtr1713, align 8, !dbg !1737
  %cusan_bound1715 = add i64 %cusan_rawPtrInt1696, 8, !dbg !1737
  %cusan_sizeBound1716 = add i64 %cusan_alignedPtrInt1712, %cusan_exactSize1714, !dbg !1737
  %cusan_isInvalid1717 = icmp ugt i64 %cusan_bound1715, %cusan_sizeBound1716, !dbg !1737
  %cusan_accessOff1718 = sub i64 %cusan_rawPtrInt1696, %cusan_alignedPtrInt1712, !dbg !1737
  %cusan_isInvalidLeft1719 = icmp slt i64 %cusan_accessOff1718, 8, !dbg !1737
  %cusan_isInvalid1720 = or i1 %cusan_isInvalid1717, %cusan_isInvalidLeft1719, !dbg !1737
  %cusan_isInvalidFinal1721 = or i1 %cusan_isInvalid1720, %cusan_isInvalidPtr1695, !dbg !1737
  %cusan_isInvalidOrEpoch1722 = or i1 %cusan_isInvalidFinal1721, %cusan_isEpochInvalidOrPtr1706, !dbg !1737
  br i1 %cusan_isInvalidOrEpoch1722, label %cusan_warn1723, label %mem.cont1724, !dbg !1737, !prof !1618

mem.cont1724:                                     ; preds = %cusan_warn1723, %mem.cont1693
  %82 = load double, ptr %cusan_rawPtr1697, align 8, !dbg !1737, !origUse0 !1732, !cusan_instrumented !1604
  %83 = call i32 @llvm.nvvm.d2i.hi(double %82) #7, !dbg !1738
  %84 = and i32 %83, 2147483647, !dbg !1738
  %85 = call i32 @llvm.nvvm.d2i.lo(double %82) #7, !dbg !1738
  %86 = call double @llvm.nvvm.lohi.i2d(i32 %85, i32 %84) #7, !dbg !1738
  %87 = fcmp oge double %86, 0x3FE4F92224DD2F1A, !dbg !1738
  br i1 %87, label %88, label %130, !dbg !1738

88:                                               ; preds = %mem.cont1724
  %89 = fmul double 2.000000e+00, %86, !dbg !1738
  %90 = fptrunc double %89 to float, !dbg !1738
  %91 = fmul float %90, 0x3FF7154760000000, !dbg !1738
  %92 = call float @llvm.nvvm.round.f(float %91) #7, !dbg !1738
  %93 = fpext float %92 to double, !dbg !1738
  %94 = fsub double -0.000000e+00, %93, !dbg !1738
  %95 = call double @llvm.nvvm.fma.rn.d(double %94, double 0x3FE62E42FEFA39EF, double %89) #7, !dbg !1738
  %96 = call double @llvm.nvvm.fma.rn.d(double 0x3E5AE904A4741B81, double %95, double 0x3E928A27F89B6999) #7, !dbg !1738
  %97 = call double @llvm.nvvm.fma.rn.d(double %96, double %95, double 0x3EC71DE715FF7E07) #7, !dbg !1738
  %98 = call double @llvm.nvvm.fma.rn.d(double %97, double %95, double 0x3EFA019A6B0AC45A) #7, !dbg !1738
  %99 = call double @llvm.nvvm.fma.rn.d(double %98, double %95, double 0x3F2A01A017EED94F) #7, !dbg !1738
  %100 = call double @llvm.nvvm.fma.rn.d(double %99, double %95, double 0x3F56C16C17F2A71B) #7, !dbg !1738
  %101 = call double @llvm.nvvm.fma.rn.d(double %100, double %95, double 0x3F811111111173C4) #7, !dbg !1738
  %102 = call double @llvm.nvvm.fma.rn.d(double %101, double %95, double 0x3FA555555555211A) #7, !dbg !1738
  %103 = call double @llvm.nvvm.fma.rn.d(double %102, double %95, double 0x3FC5555555555540) #7, !dbg !1738
  %104 = call double @llvm.nvvm.fma.rn.d(double %103, double %95, double 0x3FE0000000000005) #7, !dbg !1738
  %105 = fmul double %104, %95, !dbg !1738
  %106 = call double @llvm.nvvm.fma.rn.d(double %105, double %95, double %95) #7, !dbg !1738
  %107 = call float @llvm.nvvm.ex2.approx.ftz.f(float %92) #7, !dbg !1738
  %108 = fpext float %107 to double, !dbg !1738
  %109 = fsub double 1.000000e+00, %108, !dbg !1738
  %110 = fsub double -0.000000e+00, %106, !dbg !1738
  %111 = call double @llvm.nvvm.fma.rn.d(double %110, double %108, double %109) #7, !dbg !1738
  %112 = fsub double 2.000000e+00, %111, !dbg !1738
  %113 = call double @llvm.nvvm.rcp.approx.ftz.d(double %112) #7, !dbg !1738
  %114 = fsub double -0.000000e+00, %112, !dbg !1738
  %115 = call double @llvm.nvvm.fma.rn.d(double %114, double %113, double 1.000000e+00) #7, !dbg !1738
  %116 = call double @llvm.nvvm.fma.rn.d(double %115, double %115, double %115) #7, !dbg !1738
  %117 = call double @llvm.nvvm.fma.rn.d(double %116, double %113, double %113) #7, !dbg !1738
  %118 = fsub double -0.000000e+00, %117, !dbg !1738
  %119 = call double @llvm.nvvm.fma.rn.d(double 2.000000e+00, double %118, double 1.000000e+00) #7, !dbg !1738
  %120 = icmp sge i32 %84, 1077088194, !dbg !1738
  br i1 %120, label %121, label %122, !dbg !1738

121:                                              ; preds = %88
  br label %122, !dbg !1738

122:                                              ; preds = %121, %88
  %123 = phi double [ 1.000000e+00, %121 ], [ %119, %88 ], !dbg !1738
  %124 = call i32 @llvm.nvvm.d2i.hi(double %82) #7, !dbg !1738
  %125 = call i32 @llvm.nvvm.d2i.lo(double %123) #7, !dbg !1738
  %126 = call i32 @llvm.nvvm.d2i.hi(double %123) #7, !dbg !1738
  %127 = and i32 %124, -2147483648, !dbg !1738
  %128 = or i32 %127, %126, !dbg !1738
  %129 = call double @llvm.nvvm.lohi.i2d(i32 %125, i32 %128) #7, !dbg !1738
  br label %144, !dbg !1738

130:                                              ; preds = %mem.cont1724
  %131 = fmul double %82, %82, !dbg !1738
  %132 = call double @llvm.nvvm.fma.rn.d(double 0xBEF0BC46E2F5E964, double %131, double 0x3F14359F420AFC3D) #7, !dbg !1738
  %133 = call double @llvm.nvvm.fma.rn.d(double %132, double %131, double 0xBF2DF9F0728C5D84) #7, !dbg !1738
  %134 = call double @llvm.nvvm.fma.rn.d(double %133, double %131, double 0x3F4337D1CEC4F033) #7, !dbg !1738
  %135 = call double @llvm.nvvm.fma.rn.d(double %134, double %131, double 0xBF57D6E9674335B3) #7, !dbg !1738
  %136 = call double @llvm.nvvm.fma.rn.d(double %135, double %131, double 0x3F6D6D000D7AAD3D) #7, !dbg !1738
  %137 = call double @llvm.nvvm.fma.rn.d(double %136, double %131, double 0xBF8226E1F3CF1EF5) #7, !dbg !1738
  %138 = call double @llvm.nvvm.fma.rn.d(double %137, double %131, double 0x3F9664F47EC0C8CF) #7, !dbg !1738
  %139 = call double @llvm.nvvm.fma.rn.d(double %138, double %131, double 0xBFABA1BA1B80AB40) #7, !dbg !1738
  %140 = call double @llvm.nvvm.fma.rn.d(double %139, double %131, double 0x3FC111111110FA4A) #7, !dbg !1738
  %141 = call double @llvm.nvvm.fma.rn.d(double %140, double %131, double 0xBFD5555555555550) #7, !dbg !1738
  %142 = call double @llvm.nvvm.fma.rn.d(double %141, double %131, double 0.000000e+00) #7, !dbg !1738
  %143 = call double @llvm.nvvm.fma.rn.d(double %142, double %82, double %82) #7, !dbg !1738
  br label %144, !dbg !1738

144:                                              ; preds = %130, %122
  %145 = phi double [ %129, %122 ], [ %143, %130 ], !dbg !1738
  %cusan_ptrInt1725 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr129 to i64, !dbg !1739
  %cusan_isInvalidPtr1726 = icmp uge i64 %cusan_ptrInt1725, -9223372036854775808, !dbg !1739
  %cusan_rawPtrInt1727 = and i64 %cusan_ptrInt1725, -1152640029630136321, !dbg !1739
  %cusan_rawPtr1728 = inttoptr i64 %cusan_rawPtrInt1727 to ptr, !dbg !1739
  %cusan_isLocalShifted1729 = lshr i64 %cusan_ptrInt1725, 48, !dbg !1739
  %cusan_isLocal1730 = and i64 %cusan_isLocalShifted1729, 1, !dbg !1739
  %cusan_dynOff1731 = mul i64 %cusan_isLocal1730, 8, !dbg !1739
  %cusan_dynOff1732 = add i64 %cusan_dynOff1731, 41, !dbg !1739
  %cusan_ptrEpoch1733 = lshr i64 %cusan_ptrInt1725, 54, !dbg !1739
  %cusan_ptrEpochCast1734 = trunc i64 %cusan_ptrEpoch1733 to i8, !dbg !1739
  %cusan_isEpochInvalid1735 = icmp ugt i8 %cusan_ptrEpochCast1734, %cusan_epochRem, !dbg !1739
  %cusan_isLocali11736 = trunc i64 %cusan_isLocal1730 to i1, !dbg !1739
  %cusan_isEpochInvalidOrPtr1737 = and i1 %cusan_isEpochInvalid1735, %cusan_isLocali11736, !dbg !1739
  %cusan_tagPart1738 = lshr i64 %cusan_ptrInt1725, %cusan_dynOff1732, !dbg !1739
  %cusan_tag1739 = and i64 %cusan_tagPart1738, 63, !dbg !1739
  %cusan_alignMask1740 = shl i64 8, %cusan_tag1739, !dbg !1739
  %cusan_alignMask1741 = sub i64 %cusan_alignMask1740, 1, !dbg !1739
  %cusan_alignMask1742 = xor i64 %cusan_alignMask1741, -1, !dbg !1739
  %cusan_alignedPtrInt1743 = and i64 %cusan_rawPtrInt1727, %cusan_alignMask1742, !dbg !1739
  %cusan_alignedPtr1744 = inttoptr i64 %cusan_alignedPtrInt1743 to ptr, !dbg !1739
  %cusan_exactSize1745 = load i64, ptr %cusan_alignedPtr1744, align 8, !dbg !1739
  %cusan_bound1746 = add i64 %cusan_rawPtrInt1727, 8, !dbg !1739
  %cusan_sizeBound1747 = add i64 %cusan_alignedPtrInt1743, %cusan_exactSize1745, !dbg !1739
  %cusan_isInvalid1748 = icmp ugt i64 %cusan_bound1746, %cusan_sizeBound1747, !dbg !1739
  %cusan_accessOff1749 = sub i64 %cusan_rawPtrInt1727, %cusan_alignedPtrInt1743, !dbg !1739
  %cusan_isInvalidLeft1750 = icmp slt i64 %cusan_accessOff1749, 8, !dbg !1739
  %cusan_isInvalid1751 = or i1 %cusan_isInvalid1748, %cusan_isInvalidLeft1750, !dbg !1739
  %cusan_isInvalidFinal1752 = or i1 %cusan_isInvalid1751, %cusan_isInvalidPtr1726, !dbg !1739
  %cusan_isInvalidOrEpoch1753 = or i1 %cusan_isInvalidFinal1752, %cusan_isEpochInvalidOrPtr1737, !dbg !1739
  br i1 %cusan_isInvalidOrEpoch1753, label %cusan_warn1754, label %mem.cont1755, !dbg !1739, !prof !1618

mem.cont1755:                                     ; preds = %cusan_warn1754, %144
  store double %145, ptr %cusan_rawPtr1728, align 8, !dbg !1739, !origUse1 !1740, !cusan_instrumented !1604
  %146 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 0, !dbg !1741, !origUse0 !1721
  %cusan_origPtrInt285 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1741
  %cusan_gepPtrInt286 = ptrtoint ptr %146 to i64, !dbg !1741
  %cusan_isLocalShifted287 = lshr i64 %cusan_origPtrInt285, 48, !dbg !1741
  %cusan_isLocal288 = and i64 %cusan_isLocalShifted287, 1, !dbg !1741
  %cusan_dynOff289 = mul i64 %cusan_isLocal288, 8, !dbg !1741
  %cusan_dynOff290 = add i64 %cusan_dynOff289, 41, !dbg !1741
  %cusan_tagPart291 = lshr i64 %cusan_origPtrInt285, %cusan_dynOff290, !dbg !1741
  %cusan_tag292 = and i64 %cusan_tagPart291, 63, !dbg !1741
  %cusan_shiftBaseSize293 = add i64 %cusan_tag292, 3, !dbg !1741
  %cusan_leastBits294 = xor i64 %cusan_origPtrInt285, %cusan_gepPtrInt286, !dbg !1741
  %cusan_isInvalid295 = lshr i64 %cusan_leastBits294, %cusan_shiftBaseSize293, !dbg !1741
  %cusan_isInvalidCmp296 = icmp ugt i64 %cusan_isInvalid295, 0, !dbg !1741
  %cusan_isInvalidZExt297 = zext i1 %cusan_isInvalidCmp296 to i64, !dbg !1741
  %cusan_isInvalidShifted298 = shl i64 %cusan_isInvalidZExt297, 63, !dbg !1741
  %cusan_newGEPInt299 = or i64 %cusan_gepPtrInt286, %cusan_isInvalidShifted298, !dbg !1741
  %cusan_newGEP300 = inttoptr i64 %cusan_newGEPInt299 to ptr, !dbg !1741
  %cusan_ptrInt1756 = ptrtoint ptr %cusan_newGEP300 to i64, !dbg !1741
  %cusan_isInvalidPtr1757 = icmp uge i64 %cusan_ptrInt1756, -9223372036854775808, !dbg !1741
  %cusan_rawPtrInt1758 = and i64 %cusan_ptrInt1756, -1152640029630136321, !dbg !1741
  %cusan_rawPtr1759 = inttoptr i64 %cusan_rawPtrInt1758 to ptr, !dbg !1741
  %cusan_isLocalShifted1760 = lshr i64 %cusan_ptrInt1756, 48, !dbg !1741
  %cusan_isLocal1761 = and i64 %cusan_isLocalShifted1760, 1, !dbg !1741
  %cusan_dynOff1762 = mul i64 %cusan_isLocal1761, 8, !dbg !1741
  %cusan_dynOff1763 = add i64 %cusan_dynOff1762, 41, !dbg !1741
  %cusan_ptrEpoch1764 = lshr i64 %cusan_ptrInt1756, 54, !dbg !1741
  %cusan_ptrEpochCast1765 = trunc i64 %cusan_ptrEpoch1764 to i8, !dbg !1741
  %cusan_isEpochInvalid1766 = icmp ugt i8 %cusan_ptrEpochCast1765, %cusan_epochRem, !dbg !1741
  %cusan_isLocali11767 = trunc i64 %cusan_isLocal1761 to i1, !dbg !1741
  %cusan_isEpochInvalidOrPtr1768 = and i1 %cusan_isEpochInvalid1766, %cusan_isLocali11767, !dbg !1741
  %cusan_tagPart1769 = lshr i64 %cusan_ptrInt1756, %cusan_dynOff1763, !dbg !1741
  %cusan_tag1770 = and i64 %cusan_tagPart1769, 63, !dbg !1741
  %cusan_alignMask1771 = shl i64 8, %cusan_tag1770, !dbg !1741
  %cusan_alignMask1772 = sub i64 %cusan_alignMask1771, 1, !dbg !1741
  %cusan_alignMask1773 = xor i64 %cusan_alignMask1772, -1, !dbg !1741
  %cusan_alignedPtrInt1774 = and i64 %cusan_rawPtrInt1758, %cusan_alignMask1773, !dbg !1741
  %cusan_alignedPtr1775 = inttoptr i64 %cusan_alignedPtrInt1774 to ptr, !dbg !1741
  %cusan_exactSize1776 = load i64, ptr %cusan_alignedPtr1775, align 8, !dbg !1741
  %cusan_bound1777 = add i64 %cusan_rawPtrInt1758, 8, !dbg !1741
  %cusan_sizeBound1778 = add i64 %cusan_alignedPtrInt1774, %cusan_exactSize1776, !dbg !1741
  %cusan_isInvalid1779 = icmp ugt i64 %cusan_bound1777, %cusan_sizeBound1778, !dbg !1741
  %cusan_accessOff1780 = sub i64 %cusan_rawPtrInt1758, %cusan_alignedPtrInt1774, !dbg !1741
  %cusan_isInvalidLeft1781 = icmp slt i64 %cusan_accessOff1780, 8, !dbg !1741
  %cusan_isInvalid1782 = or i1 %cusan_isInvalid1779, %cusan_isInvalidLeft1781, !dbg !1741
  %cusan_isInvalidFinal1783 = or i1 %cusan_isInvalid1782, %cusan_isInvalidPtr1757, !dbg !1741
  %cusan_isInvalidOrEpoch1784 = or i1 %cusan_isInvalidFinal1783, %cusan_isEpochInvalidOrPtr1768, !dbg !1741
  br i1 %cusan_isInvalidOrEpoch1784, label %cusan_warn1785, label %mem.cont1786, !dbg !1741, !prof !1618

mem.cont1786:                                     ; preds = %cusan_warn1785, %mem.cont1755
  %147 = load double, ptr %cusan_rawPtr1759, align 8, !dbg !1741, !cusan_instrumented !1604
  %cusan_ptrInt1787 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr27 to i64, !dbg !1742
  %cusan_isInvalidPtr1788 = icmp uge i64 %cusan_ptrInt1787, -9223372036854775808, !dbg !1742
  %cusan_rawPtrInt1789 = and i64 %cusan_ptrInt1787, -1152640029630136321, !dbg !1742
  %cusan_rawPtr1790 = inttoptr i64 %cusan_rawPtrInt1789 to ptr, !dbg !1742
  %cusan_isLocalShifted1791 = lshr i64 %cusan_ptrInt1787, 48, !dbg !1742
  %cusan_isLocal1792 = and i64 %cusan_isLocalShifted1791, 1, !dbg !1742
  %cusan_dynOff1793 = mul i64 %cusan_isLocal1792, 8, !dbg !1742
  %cusan_dynOff1794 = add i64 %cusan_dynOff1793, 41, !dbg !1742
  %cusan_ptrEpoch1795 = lshr i64 %cusan_ptrInt1787, 54, !dbg !1742
  %cusan_ptrEpochCast1796 = trunc i64 %cusan_ptrEpoch1795 to i8, !dbg !1742
  %cusan_isEpochInvalid1797 = icmp ugt i8 %cusan_ptrEpochCast1796, %cusan_epochRem, !dbg !1742
  %cusan_isLocali11798 = trunc i64 %cusan_isLocal1792 to i1, !dbg !1742
  %cusan_isEpochInvalidOrPtr1799 = and i1 %cusan_isEpochInvalid1797, %cusan_isLocali11798, !dbg !1742
  %cusan_tagPart1800 = lshr i64 %cusan_ptrInt1787, %cusan_dynOff1794, !dbg !1742
  %cusan_tag1801 = and i64 %cusan_tagPart1800, 63, !dbg !1742
  %cusan_alignMask1802 = shl i64 8, %cusan_tag1801, !dbg !1742
  %cusan_alignMask1803 = sub i64 %cusan_alignMask1802, 1, !dbg !1742
  %cusan_alignMask1804 = xor i64 %cusan_alignMask1803, -1, !dbg !1742
  %cusan_alignedPtrInt1805 = and i64 %cusan_rawPtrInt1789, %cusan_alignMask1804, !dbg !1742
  %cusan_alignedPtr1806 = inttoptr i64 %cusan_alignedPtrInt1805 to ptr, !dbg !1742
  %cusan_exactSize1807 = load i64, ptr %cusan_alignedPtr1806, align 8, !dbg !1742
  %cusan_bound1808 = add i64 %cusan_rawPtrInt1789, 8, !dbg !1742
  %cusan_sizeBound1809 = add i64 %cusan_alignedPtrInt1805, %cusan_exactSize1807, !dbg !1742
  %cusan_isInvalid1810 = icmp ugt i64 %cusan_bound1808, %cusan_sizeBound1809, !dbg !1742
  %cusan_accessOff1811 = sub i64 %cusan_rawPtrInt1789, %cusan_alignedPtrInt1805, !dbg !1742
  %cusan_isInvalidLeft1812 = icmp slt i64 %cusan_accessOff1811, 8, !dbg !1742
  %cusan_isInvalid1813 = or i1 %cusan_isInvalid1810, %cusan_isInvalidLeft1812, !dbg !1742
  %cusan_isInvalidFinal1814 = or i1 %cusan_isInvalid1813, %cusan_isInvalidPtr1788, !dbg !1742
  %cusan_isInvalidOrEpoch1815 = or i1 %cusan_isInvalidFinal1814, %cusan_isEpochInvalidOrPtr1799, !dbg !1742
  br i1 %cusan_isInvalidOrEpoch1815, label %cusan_warn1816, label %mem.cont1817, !dbg !1742, !prof !1618

mem.cont1817:                                     ; preds = %cusan_warn1816, %mem.cont1786
  %148 = load ptr, ptr %cusan_rawPtr1790, align 8, !dbg !1742, !origUse0 !1637, !cusan_instrumented !1604
  %cusan_ptrInt1818 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1743
  %cusan_isInvalidPtr1819 = icmp uge i64 %cusan_ptrInt1818, -9223372036854775808, !dbg !1743
  %cusan_rawPtrInt1820 = and i64 %cusan_ptrInt1818, -1152640029630136321, !dbg !1743
  %cusan_rawPtr1821 = inttoptr i64 %cusan_rawPtrInt1820 to ptr, !dbg !1743
  %cusan_isLocalShifted1822 = lshr i64 %cusan_ptrInt1818, 48, !dbg !1743
  %cusan_isLocal1823 = and i64 %cusan_isLocalShifted1822, 1, !dbg !1743
  %cusan_dynOff1824 = mul i64 %cusan_isLocal1823, 8, !dbg !1743
  %cusan_dynOff1825 = add i64 %cusan_dynOff1824, 41, !dbg !1743
  %cusan_ptrEpoch1826 = lshr i64 %cusan_ptrInt1818, 54, !dbg !1743
  %cusan_ptrEpochCast1827 = trunc i64 %cusan_ptrEpoch1826 to i8, !dbg !1743
  %cusan_isEpochInvalid1828 = icmp ugt i8 %cusan_ptrEpochCast1827, %cusan_epochRem, !dbg !1743
  %cusan_isLocali11829 = trunc i64 %cusan_isLocal1823 to i1, !dbg !1743
  %cusan_isEpochInvalidOrPtr1830 = and i1 %cusan_isEpochInvalid1828, %cusan_isLocali11829, !dbg !1743
  %cusan_tagPart1831 = lshr i64 %cusan_ptrInt1818, %cusan_dynOff1825, !dbg !1743
  %cusan_tag1832 = and i64 %cusan_tagPart1831, 63, !dbg !1743
  %cusan_alignMask1833 = shl i64 8, %cusan_tag1832, !dbg !1743
  %cusan_alignMask1834 = sub i64 %cusan_alignMask1833, 1, !dbg !1743
  %cusan_alignMask1835 = xor i64 %cusan_alignMask1834, -1, !dbg !1743
  %cusan_alignedPtrInt1836 = and i64 %cusan_rawPtrInt1820, %cusan_alignMask1835, !dbg !1743
  %cusan_alignedPtr1837 = inttoptr i64 %cusan_alignedPtrInt1836 to ptr, !dbg !1743
  %cusan_exactSize1838 = load i64, ptr %cusan_alignedPtr1837, align 8, !dbg !1743
  %cusan_bound1839 = add i64 %cusan_rawPtrInt1820, 4, !dbg !1743
  %cusan_sizeBound1840 = add i64 %cusan_alignedPtrInt1836, %cusan_exactSize1838, !dbg !1743
  %cusan_isInvalid1841 = icmp ugt i64 %cusan_bound1839, %cusan_sizeBound1840, !dbg !1743
  %cusan_accessOff1842 = sub i64 %cusan_rawPtrInt1820, %cusan_alignedPtrInt1836, !dbg !1743
  %cusan_isInvalidLeft1843 = icmp slt i64 %cusan_accessOff1842, 8, !dbg !1743
  %cusan_isInvalid1844 = or i1 %cusan_isInvalid1841, %cusan_isInvalidLeft1843, !dbg !1743
  %cusan_isInvalidFinal1845 = or i1 %cusan_isInvalid1844, %cusan_isInvalidPtr1819, !dbg !1743
  %cusan_isInvalidOrEpoch1846 = or i1 %cusan_isInvalidFinal1845, %cusan_isEpochInvalidOrPtr1830, !dbg !1743
  br i1 %cusan_isInvalidOrEpoch1846, label %cusan_warn1847, label %mem.cont1848, !dbg !1743, !prof !1618

mem.cont1848:                                     ; preds = %cusan_warn1847, %mem.cont1817
  %149 = load i32, ptr %cusan_rawPtr1821, align 4, !dbg !1743, !origUse0 !1687, !cusan_instrumented !1604
  %150 = sext i32 %149 to i64, !dbg !1742
  %151 = getelementptr inbounds double, ptr %148, i64 %150, !dbg !1742
  %cusan_origPtrInt301 = ptrtoint ptr %148 to i64, !dbg !1742
  %cusan_gepPtrInt302 = ptrtoint ptr %151 to i64, !dbg !1742
  %cusan_isLocalShifted303 = lshr i64 %cusan_origPtrInt301, 48, !dbg !1742
  %cusan_isLocal304 = and i64 %cusan_isLocalShifted303, 1, !dbg !1742
  %cusan_dynOff305 = mul i64 %cusan_isLocal304, 8, !dbg !1742
  %cusan_dynOff306 = add i64 %cusan_dynOff305, 41, !dbg !1742
  %cusan_tagPart307 = lshr i64 %cusan_origPtrInt301, %cusan_dynOff306, !dbg !1742
  %cusan_tag308 = and i64 %cusan_tagPart307, 63, !dbg !1742
  %cusan_shiftBaseSize309 = add i64 %cusan_tag308, 3, !dbg !1742
  %cusan_leastBits310 = xor i64 %cusan_origPtrInt301, %cusan_gepPtrInt302, !dbg !1742
  %cusan_isInvalid311 = lshr i64 %cusan_leastBits310, %cusan_shiftBaseSize309, !dbg !1742
  %cusan_isInvalidCmp312 = icmp ugt i64 %cusan_isInvalid311, 0, !dbg !1742
  %cusan_isInvalidZExt313 = zext i1 %cusan_isInvalidCmp312 to i64, !dbg !1742
  %cusan_isInvalidShifted314 = shl i64 %cusan_isInvalidZExt313, 63, !dbg !1742
  %cusan_newGEPInt315 = or i64 %cusan_gepPtrInt302, %cusan_isInvalidShifted314, !dbg !1742
  %cusan_newGEP316 = inttoptr i64 %cusan_newGEPInt315 to ptr, !dbg !1742
  %cusan_ptrInt1849 = ptrtoint ptr %cusan_newGEP316 to i64, !dbg !1742
  %cusan_isInvalidPtr1850 = icmp uge i64 %cusan_ptrInt1849, -9223372036854775808, !dbg !1742
  %cusan_rawPtrInt1851 = and i64 %cusan_ptrInt1849, -1152640029630136321, !dbg !1742
  %cusan_rawPtr1852 = inttoptr i64 %cusan_rawPtrInt1851 to ptr, !dbg !1742
  %cusan_isLocalShifted1853 = lshr i64 %cusan_ptrInt1849, 48, !dbg !1742
  %cusan_isLocal1854 = and i64 %cusan_isLocalShifted1853, 1, !dbg !1742
  %cusan_dynOff1855 = mul i64 %cusan_isLocal1854, 8, !dbg !1742
  %cusan_dynOff1856 = add i64 %cusan_dynOff1855, 41, !dbg !1742
  %cusan_ptrEpoch1857 = lshr i64 %cusan_ptrInt1849, 54, !dbg !1742
  %cusan_ptrEpochCast1858 = trunc i64 %cusan_ptrEpoch1857 to i8, !dbg !1742
  %cusan_isEpochInvalid1859 = icmp ugt i8 %cusan_ptrEpochCast1858, %cusan_epochRem, !dbg !1742
  %cusan_isLocali11860 = trunc i64 %cusan_isLocal1854 to i1, !dbg !1742
  %cusan_isEpochInvalidOrPtr1861 = and i1 %cusan_isEpochInvalid1859, %cusan_isLocali11860, !dbg !1742
  %cusan_tagPart1862 = lshr i64 %cusan_ptrInt1849, %cusan_dynOff1856, !dbg !1742
  %cusan_tag1863 = and i64 %cusan_tagPart1862, 63, !dbg !1742
  %cusan_alignMask1864 = shl i64 8, %cusan_tag1863, !dbg !1742
  %cusan_alignMask1865 = sub i64 %cusan_alignMask1864, 1, !dbg !1742
  %cusan_alignMask1866 = xor i64 %cusan_alignMask1865, -1, !dbg !1742
  %cusan_alignedPtrInt1867 = and i64 %cusan_rawPtrInt1851, %cusan_alignMask1866, !dbg !1742
  %cusan_alignedPtr1868 = inttoptr i64 %cusan_alignedPtrInt1867 to ptr, !dbg !1742
  %cusan_exactSize1869 = load i64, ptr %cusan_alignedPtr1868, align 8, !dbg !1742
  %cusan_bound1870 = add i64 %cusan_rawPtrInt1851, 8, !dbg !1742
  %cusan_sizeBound1871 = add i64 %cusan_alignedPtrInt1867, %cusan_exactSize1869, !dbg !1742
  %cusan_isInvalid1872 = icmp ugt i64 %cusan_bound1870, %cusan_sizeBound1871, !dbg !1742
  %cusan_accessOff1873 = sub i64 %cusan_rawPtrInt1851, %cusan_alignedPtrInt1867, !dbg !1742
  %cusan_isInvalidLeft1874 = icmp slt i64 %cusan_accessOff1873, 8, !dbg !1742
  %cusan_isInvalid1875 = or i1 %cusan_isInvalid1872, %cusan_isInvalidLeft1874, !dbg !1742
  %cusan_isInvalidFinal1876 = or i1 %cusan_isInvalid1875, %cusan_isInvalidPtr1850, !dbg !1742
  %cusan_isInvalidOrEpoch1877 = or i1 %cusan_isInvalidFinal1876, %cusan_isEpochInvalidOrPtr1861, !dbg !1742
  br i1 %cusan_isInvalidOrEpoch1877, label %cusan_warn1878, label %mem.cont1879, !dbg !1742, !prof !1618

mem.cont1879:                                     ; preds = %cusan_warn1878, %mem.cont1848
  %152 = load double, ptr %cusan_rawPtr1852, align 8, !dbg !1742, !cusan_instrumented !1604
  %153 = fmul contract double %147, %152, !dbg !1744
  %cusan_ptrInt1880 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr39 to i64, !dbg !1745
  %cusan_isInvalidPtr1881 = icmp uge i64 %cusan_ptrInt1880, -9223372036854775808, !dbg !1745
  %cusan_rawPtrInt1882 = and i64 %cusan_ptrInt1880, -1152640029630136321, !dbg !1745
  %cusan_rawPtr1883 = inttoptr i64 %cusan_rawPtrInt1882 to ptr, !dbg !1745
  %cusan_isLocalShifted1884 = lshr i64 %cusan_ptrInt1880, 48, !dbg !1745
  %cusan_isLocal1885 = and i64 %cusan_isLocalShifted1884, 1, !dbg !1745
  %cusan_dynOff1886 = mul i64 %cusan_isLocal1885, 8, !dbg !1745
  %cusan_dynOff1887 = add i64 %cusan_dynOff1886, 41, !dbg !1745
  %cusan_ptrEpoch1888 = lshr i64 %cusan_ptrInt1880, 54, !dbg !1745
  %cusan_ptrEpochCast1889 = trunc i64 %cusan_ptrEpoch1888 to i8, !dbg !1745
  %cusan_isEpochInvalid1890 = icmp ugt i8 %cusan_ptrEpochCast1889, %cusan_epochRem, !dbg !1745
  %cusan_isLocali11891 = trunc i64 %cusan_isLocal1885 to i1, !dbg !1745
  %cusan_isEpochInvalidOrPtr1892 = and i1 %cusan_isEpochInvalid1890, %cusan_isLocali11891, !dbg !1745
  %cusan_tagPart1893 = lshr i64 %cusan_ptrInt1880, %cusan_dynOff1887, !dbg !1745
  %cusan_tag1894 = and i64 %cusan_tagPart1893, 63, !dbg !1745
  %cusan_alignMask1895 = shl i64 8, %cusan_tag1894, !dbg !1745
  %cusan_alignMask1896 = sub i64 %cusan_alignMask1895, 1, !dbg !1745
  %cusan_alignMask1897 = xor i64 %cusan_alignMask1896, -1, !dbg !1745
  %cusan_alignedPtrInt1898 = and i64 %cusan_rawPtrInt1882, %cusan_alignMask1897, !dbg !1745
  %cusan_alignedPtr1899 = inttoptr i64 %cusan_alignedPtrInt1898 to ptr, !dbg !1745
  %cusan_exactSize1900 = load i64, ptr %cusan_alignedPtr1899, align 8, !dbg !1745
  %cusan_bound1901 = add i64 %cusan_rawPtrInt1882, 8, !dbg !1745
  %cusan_sizeBound1902 = add i64 %cusan_alignedPtrInt1898, %cusan_exactSize1900, !dbg !1745
  %cusan_isInvalid1903 = icmp ugt i64 %cusan_bound1901, %cusan_sizeBound1902, !dbg !1745
  %cusan_accessOff1904 = sub i64 %cusan_rawPtrInt1882, %cusan_alignedPtrInt1898, !dbg !1745
  %cusan_isInvalidLeft1905 = icmp slt i64 %cusan_accessOff1904, 8, !dbg !1745
  %cusan_isInvalid1906 = or i1 %cusan_isInvalid1903, %cusan_isInvalidLeft1905, !dbg !1745
  %cusan_isInvalidFinal1907 = or i1 %cusan_isInvalid1906, %cusan_isInvalidPtr1881, !dbg !1745
  %cusan_isInvalidOrEpoch1908 = or i1 %cusan_isInvalidFinal1907, %cusan_isEpochInvalidOrPtr1892, !dbg !1745
  br i1 %cusan_isInvalidOrEpoch1908, label %cusan_warn1909, label %mem.cont1910, !dbg !1745, !prof !1618

mem.cont1910:                                     ; preds = %cusan_warn1909, %mem.cont1879
  %154 = load ptr, ptr %cusan_rawPtr1883, align 8, !dbg !1745, !origUse0 !1643, !cusan_instrumented !1604
  %cusan_ptrInt1911 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1746
  %cusan_isInvalidPtr1912 = icmp uge i64 %cusan_ptrInt1911, -9223372036854775808, !dbg !1746
  %cusan_rawPtrInt1913 = and i64 %cusan_ptrInt1911, -1152640029630136321, !dbg !1746
  %cusan_rawPtr1914 = inttoptr i64 %cusan_rawPtrInt1913 to ptr, !dbg !1746
  %cusan_isLocalShifted1915 = lshr i64 %cusan_ptrInt1911, 48, !dbg !1746
  %cusan_isLocal1916 = and i64 %cusan_isLocalShifted1915, 1, !dbg !1746
  %cusan_dynOff1917 = mul i64 %cusan_isLocal1916, 8, !dbg !1746
  %cusan_dynOff1918 = add i64 %cusan_dynOff1917, 41, !dbg !1746
  %cusan_ptrEpoch1919 = lshr i64 %cusan_ptrInt1911, 54, !dbg !1746
  %cusan_ptrEpochCast1920 = trunc i64 %cusan_ptrEpoch1919 to i8, !dbg !1746
  %cusan_isEpochInvalid1921 = icmp ugt i8 %cusan_ptrEpochCast1920, %cusan_epochRem, !dbg !1746
  %cusan_isLocali11922 = trunc i64 %cusan_isLocal1916 to i1, !dbg !1746
  %cusan_isEpochInvalidOrPtr1923 = and i1 %cusan_isEpochInvalid1921, %cusan_isLocali11922, !dbg !1746
  %cusan_tagPart1924 = lshr i64 %cusan_ptrInt1911, %cusan_dynOff1918, !dbg !1746
  %cusan_tag1925 = and i64 %cusan_tagPart1924, 63, !dbg !1746
  %cusan_alignMask1926 = shl i64 8, %cusan_tag1925, !dbg !1746
  %cusan_alignMask1927 = sub i64 %cusan_alignMask1926, 1, !dbg !1746
  %cusan_alignMask1928 = xor i64 %cusan_alignMask1927, -1, !dbg !1746
  %cusan_alignedPtrInt1929 = and i64 %cusan_rawPtrInt1913, %cusan_alignMask1928, !dbg !1746
  %cusan_alignedPtr1930 = inttoptr i64 %cusan_alignedPtrInt1929 to ptr, !dbg !1746
  %cusan_exactSize1931 = load i64, ptr %cusan_alignedPtr1930, align 8, !dbg !1746
  %cusan_bound1932 = add i64 %cusan_rawPtrInt1913, 4, !dbg !1746
  %cusan_sizeBound1933 = add i64 %cusan_alignedPtrInt1929, %cusan_exactSize1931, !dbg !1746
  %cusan_isInvalid1934 = icmp ugt i64 %cusan_bound1932, %cusan_sizeBound1933, !dbg !1746
  %cusan_accessOff1935 = sub i64 %cusan_rawPtrInt1913, %cusan_alignedPtrInt1929, !dbg !1746
  %cusan_isInvalidLeft1936 = icmp slt i64 %cusan_accessOff1935, 8, !dbg !1746
  %cusan_isInvalid1937 = or i1 %cusan_isInvalid1934, %cusan_isInvalidLeft1936, !dbg !1746
  %cusan_isInvalidFinal1938 = or i1 %cusan_isInvalid1937, %cusan_isInvalidPtr1912, !dbg !1746
  %cusan_isInvalidOrEpoch1939 = or i1 %cusan_isInvalidFinal1938, %cusan_isEpochInvalidOrPtr1923, !dbg !1746
  br i1 %cusan_isInvalidOrEpoch1939, label %cusan_warn1940, label %mem.cont1941, !dbg !1746, !prof !1618

mem.cont1941:                                     ; preds = %cusan_warn1940, %mem.cont1910
  %155 = load i32, ptr %cusan_rawPtr1914, align 4, !dbg !1746, !origUse0 !1687, !cusan_instrumented !1604
  %156 = sext i32 %155 to i64, !dbg !1745
  %157 = getelementptr inbounds double, ptr %154, i64 %156, !dbg !1745
  %cusan_origPtrInt317 = ptrtoint ptr %154 to i64, !dbg !1745
  %cusan_gepPtrInt318 = ptrtoint ptr %157 to i64, !dbg !1745
  %cusan_isLocalShifted319 = lshr i64 %cusan_origPtrInt317, 48, !dbg !1745
  %cusan_isLocal320 = and i64 %cusan_isLocalShifted319, 1, !dbg !1745
  %cusan_dynOff321 = mul i64 %cusan_isLocal320, 8, !dbg !1745
  %cusan_dynOff322 = add i64 %cusan_dynOff321, 41, !dbg !1745
  %cusan_tagPart323 = lshr i64 %cusan_origPtrInt317, %cusan_dynOff322, !dbg !1745
  %cusan_tag324 = and i64 %cusan_tagPart323, 63, !dbg !1745
  %cusan_shiftBaseSize325 = add i64 %cusan_tag324, 3, !dbg !1745
  %cusan_leastBits326 = xor i64 %cusan_origPtrInt317, %cusan_gepPtrInt318, !dbg !1745
  %cusan_isInvalid327 = lshr i64 %cusan_leastBits326, %cusan_shiftBaseSize325, !dbg !1745
  %cusan_isInvalidCmp328 = icmp ugt i64 %cusan_isInvalid327, 0, !dbg !1745
  %cusan_isInvalidZExt329 = zext i1 %cusan_isInvalidCmp328 to i64, !dbg !1745
  %cusan_isInvalidShifted330 = shl i64 %cusan_isInvalidZExt329, 63, !dbg !1745
  %cusan_newGEPInt331 = or i64 %cusan_gepPtrInt318, %cusan_isInvalidShifted330, !dbg !1745
  %cusan_newGEP332 = inttoptr i64 %cusan_newGEPInt331 to ptr, !dbg !1745
  %cusan_ptrInt1942 = ptrtoint ptr %cusan_newGEP332 to i64, !dbg !1745
  %cusan_isInvalidPtr1943 = icmp uge i64 %cusan_ptrInt1942, -9223372036854775808, !dbg !1745
  %cusan_rawPtrInt1944 = and i64 %cusan_ptrInt1942, -1152640029630136321, !dbg !1745
  %cusan_rawPtr1945 = inttoptr i64 %cusan_rawPtrInt1944 to ptr, !dbg !1745
  %cusan_isLocalShifted1946 = lshr i64 %cusan_ptrInt1942, 48, !dbg !1745
  %cusan_isLocal1947 = and i64 %cusan_isLocalShifted1946, 1, !dbg !1745
  %cusan_dynOff1948 = mul i64 %cusan_isLocal1947, 8, !dbg !1745
  %cusan_dynOff1949 = add i64 %cusan_dynOff1948, 41, !dbg !1745
  %cusan_ptrEpoch1950 = lshr i64 %cusan_ptrInt1942, 54, !dbg !1745
  %cusan_ptrEpochCast1951 = trunc i64 %cusan_ptrEpoch1950 to i8, !dbg !1745
  %cusan_isEpochInvalid1952 = icmp ugt i8 %cusan_ptrEpochCast1951, %cusan_epochRem, !dbg !1745
  %cusan_isLocali11953 = trunc i64 %cusan_isLocal1947 to i1, !dbg !1745
  %cusan_isEpochInvalidOrPtr1954 = and i1 %cusan_isEpochInvalid1952, %cusan_isLocali11953, !dbg !1745
  %cusan_tagPart1955 = lshr i64 %cusan_ptrInt1942, %cusan_dynOff1949, !dbg !1745
  %cusan_tag1956 = and i64 %cusan_tagPart1955, 63, !dbg !1745
  %cusan_alignMask1957 = shl i64 8, %cusan_tag1956, !dbg !1745
  %cusan_alignMask1958 = sub i64 %cusan_alignMask1957, 1, !dbg !1745
  %cusan_alignMask1959 = xor i64 %cusan_alignMask1958, -1, !dbg !1745
  %cusan_alignedPtrInt1960 = and i64 %cusan_rawPtrInt1944, %cusan_alignMask1959, !dbg !1745
  %cusan_alignedPtr1961 = inttoptr i64 %cusan_alignedPtrInt1960 to ptr, !dbg !1745
  %cusan_exactSize1962 = load i64, ptr %cusan_alignedPtr1961, align 8, !dbg !1745
  %cusan_bound1963 = add i64 %cusan_rawPtrInt1944, 8, !dbg !1745
  %cusan_sizeBound1964 = add i64 %cusan_alignedPtrInt1960, %cusan_exactSize1962, !dbg !1745
  %cusan_isInvalid1965 = icmp ugt i64 %cusan_bound1963, %cusan_sizeBound1964, !dbg !1745
  %cusan_accessOff1966 = sub i64 %cusan_rawPtrInt1944, %cusan_alignedPtrInt1960, !dbg !1745
  %cusan_isInvalidLeft1967 = icmp slt i64 %cusan_accessOff1966, 8, !dbg !1745
  %cusan_isInvalid1968 = or i1 %cusan_isInvalid1965, %cusan_isInvalidLeft1967, !dbg !1745
  %cusan_isInvalidFinal1969 = or i1 %cusan_isInvalid1968, %cusan_isInvalidPtr1943, !dbg !1745
  %cusan_isInvalidOrEpoch1970 = or i1 %cusan_isInvalidFinal1969, %cusan_isEpochInvalidOrPtr1954, !dbg !1745
  br i1 %cusan_isInvalidOrEpoch1970, label %cusan_warn1971, label %mem.cont1972, !dbg !1745, !prof !1618

mem.cont1972:                                     ; preds = %cusan_warn1971, %mem.cont1941
  %158 = load double, ptr %cusan_rawPtr1945, align 8, !dbg !1745, !cusan_instrumented !1604
  %159 = fadd contract double %153, %158, !dbg !1747
  %160 = call contract noundef double @_Z12hard_sigmoidd(double noundef %159) #8, !dbg !1748
  %cusan_ptrInt1973 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr135 to i64, !dbg !1749
  %cusan_isInvalidPtr1974 = icmp uge i64 %cusan_ptrInt1973, -9223372036854775808, !dbg !1749
  %cusan_rawPtrInt1975 = and i64 %cusan_ptrInt1973, -1152640029630136321, !dbg !1749
  %cusan_rawPtr1976 = inttoptr i64 %cusan_rawPtrInt1975 to ptr, !dbg !1749
  %cusan_isLocalShifted1977 = lshr i64 %cusan_ptrInt1973, 48, !dbg !1749
  %cusan_isLocal1978 = and i64 %cusan_isLocalShifted1977, 1, !dbg !1749
  %cusan_dynOff1979 = mul i64 %cusan_isLocal1978, 8, !dbg !1749
  %cusan_dynOff1980 = add i64 %cusan_dynOff1979, 41, !dbg !1749
  %cusan_ptrEpoch1981 = lshr i64 %cusan_ptrInt1973, 54, !dbg !1749
  %cusan_ptrEpochCast1982 = trunc i64 %cusan_ptrEpoch1981 to i8, !dbg !1749
  %cusan_isEpochInvalid1983 = icmp ugt i8 %cusan_ptrEpochCast1982, %cusan_epochRem, !dbg !1749
  %cusan_isLocali11984 = trunc i64 %cusan_isLocal1978 to i1, !dbg !1749
  %cusan_isEpochInvalidOrPtr1985 = and i1 %cusan_isEpochInvalid1983, %cusan_isLocali11984, !dbg !1749
  %cusan_tagPart1986 = lshr i64 %cusan_ptrInt1973, %cusan_dynOff1980, !dbg !1749
  %cusan_tag1987 = and i64 %cusan_tagPart1986, 63, !dbg !1749
  %cusan_alignMask1988 = shl i64 8, %cusan_tag1987, !dbg !1749
  %cusan_alignMask1989 = sub i64 %cusan_alignMask1988, 1, !dbg !1749
  %cusan_alignMask1990 = xor i64 %cusan_alignMask1989, -1, !dbg !1749
  %cusan_alignedPtrInt1991 = and i64 %cusan_rawPtrInt1975, %cusan_alignMask1990, !dbg !1749
  %cusan_alignedPtr1992 = inttoptr i64 %cusan_alignedPtrInt1991 to ptr, !dbg !1749
  %cusan_exactSize1993 = load i64, ptr %cusan_alignedPtr1992, align 8, !dbg !1749
  %cusan_bound1994 = add i64 %cusan_rawPtrInt1975, 8, !dbg !1749
  %cusan_sizeBound1995 = add i64 %cusan_alignedPtrInt1991, %cusan_exactSize1993, !dbg !1749
  %cusan_isInvalid1996 = icmp ugt i64 %cusan_bound1994, %cusan_sizeBound1995, !dbg !1749
  %cusan_accessOff1997 = sub i64 %cusan_rawPtrInt1975, %cusan_alignedPtrInt1991, !dbg !1749
  %cusan_isInvalidLeft1998 = icmp slt i64 %cusan_accessOff1997, 8, !dbg !1749
  %cusan_isInvalid1999 = or i1 %cusan_isInvalid1996, %cusan_isInvalidLeft1998, !dbg !1749
  %cusan_isInvalidFinal2000 = or i1 %cusan_isInvalid1999, %cusan_isInvalidPtr1974, !dbg !1749
  %cusan_isInvalidOrEpoch2001 = or i1 %cusan_isInvalidFinal2000, %cusan_isEpochInvalidOrPtr1985, !dbg !1749
  br i1 %cusan_isInvalidOrEpoch2001, label %cusan_warn2002, label %mem.cont2003, !dbg !1749, !prof !1618

mem.cont2003:                                     ; preds = %cusan_warn2002, %mem.cont1972
  store double %160, ptr %cusan_rawPtr1976, align 8, !dbg !1749, !origUse1 !1750, !cusan_instrumented !1604
  %161 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 0, !dbg !1751, !origUse0 !1721
  %cusan_origPtrInt333 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1751
  %cusan_gepPtrInt334 = ptrtoint ptr %161 to i64, !dbg !1751
  %cusan_isLocalShifted335 = lshr i64 %cusan_origPtrInt333, 48, !dbg !1751
  %cusan_isLocal336 = and i64 %cusan_isLocalShifted335, 1, !dbg !1751
  %cusan_dynOff337 = mul i64 %cusan_isLocal336, 8, !dbg !1751
  %cusan_dynOff338 = add i64 %cusan_dynOff337, 41, !dbg !1751
  %cusan_tagPart339 = lshr i64 %cusan_origPtrInt333, %cusan_dynOff338, !dbg !1751
  %cusan_tag340 = and i64 %cusan_tagPart339, 63, !dbg !1751
  %cusan_shiftBaseSize341 = add i64 %cusan_tag340, 3, !dbg !1751
  %cusan_leastBits342 = xor i64 %cusan_origPtrInt333, %cusan_gepPtrInt334, !dbg !1751
  %cusan_isInvalid343 = lshr i64 %cusan_leastBits342, %cusan_shiftBaseSize341, !dbg !1751
  %cusan_isInvalidCmp344 = icmp ugt i64 %cusan_isInvalid343, 0, !dbg !1751
  %cusan_isInvalidZExt345 = zext i1 %cusan_isInvalidCmp344 to i64, !dbg !1751
  %cusan_isInvalidShifted346 = shl i64 %cusan_isInvalidZExt345, 63, !dbg !1751
  %cusan_newGEPInt347 = or i64 %cusan_gepPtrInt334, %cusan_isInvalidShifted346, !dbg !1751
  %cusan_newGEP348 = inttoptr i64 %cusan_newGEPInt347 to ptr, !dbg !1751
  %cusan_ptrInt2004 = ptrtoint ptr %cusan_newGEP348 to i64, !dbg !1751
  %cusan_isInvalidPtr2005 = icmp uge i64 %cusan_ptrInt2004, -9223372036854775808, !dbg !1751
  %cusan_rawPtrInt2006 = and i64 %cusan_ptrInt2004, -1152640029630136321, !dbg !1751
  %cusan_rawPtr2007 = inttoptr i64 %cusan_rawPtrInt2006 to ptr, !dbg !1751
  %cusan_isLocalShifted2008 = lshr i64 %cusan_ptrInt2004, 48, !dbg !1751
  %cusan_isLocal2009 = and i64 %cusan_isLocalShifted2008, 1, !dbg !1751
  %cusan_dynOff2010 = mul i64 %cusan_isLocal2009, 8, !dbg !1751
  %cusan_dynOff2011 = add i64 %cusan_dynOff2010, 41, !dbg !1751
  %cusan_ptrEpoch2012 = lshr i64 %cusan_ptrInt2004, 54, !dbg !1751
  %cusan_ptrEpochCast2013 = trunc i64 %cusan_ptrEpoch2012 to i8, !dbg !1751
  %cusan_isEpochInvalid2014 = icmp ugt i8 %cusan_ptrEpochCast2013, %cusan_epochRem, !dbg !1751
  %cusan_isLocali12015 = trunc i64 %cusan_isLocal2009 to i1, !dbg !1751
  %cusan_isEpochInvalidOrPtr2016 = and i1 %cusan_isEpochInvalid2014, %cusan_isLocali12015, !dbg !1751
  %cusan_tagPart2017 = lshr i64 %cusan_ptrInt2004, %cusan_dynOff2011, !dbg !1751
  %cusan_tag2018 = and i64 %cusan_tagPart2017, 63, !dbg !1751
  %cusan_alignMask2019 = shl i64 8, %cusan_tag2018, !dbg !1751
  %cusan_alignMask2020 = sub i64 %cusan_alignMask2019, 1, !dbg !1751
  %cusan_alignMask2021 = xor i64 %cusan_alignMask2020, -1, !dbg !1751
  %cusan_alignedPtrInt2022 = and i64 %cusan_rawPtrInt2006, %cusan_alignMask2021, !dbg !1751
  %cusan_alignedPtr2023 = inttoptr i64 %cusan_alignedPtrInt2022 to ptr, !dbg !1751
  %cusan_exactSize2024 = load i64, ptr %cusan_alignedPtr2023, align 8, !dbg !1751
  %cusan_bound2025 = add i64 %cusan_rawPtrInt2006, 8, !dbg !1751
  %cusan_sizeBound2026 = add i64 %cusan_alignedPtrInt2022, %cusan_exactSize2024, !dbg !1751
  %cusan_isInvalid2027 = icmp ugt i64 %cusan_bound2025, %cusan_sizeBound2026, !dbg !1751
  %cusan_accessOff2028 = sub i64 %cusan_rawPtrInt2006, %cusan_alignedPtrInt2022, !dbg !1751
  %cusan_isInvalidLeft2029 = icmp slt i64 %cusan_accessOff2028, 8, !dbg !1751
  %cusan_isInvalid2030 = or i1 %cusan_isInvalid2027, %cusan_isInvalidLeft2029, !dbg !1751
  %cusan_isInvalidFinal2031 = or i1 %cusan_isInvalid2030, %cusan_isInvalidPtr2005, !dbg !1751
  %cusan_isInvalidOrEpoch2032 = or i1 %cusan_isInvalidFinal2031, %cusan_isEpochInvalidOrPtr2016, !dbg !1751
  br i1 %cusan_isInvalidOrEpoch2032, label %cusan_warn2033, label %mem.cont2034, !dbg !1751, !prof !1618

mem.cont2034:                                     ; preds = %cusan_warn2033, %mem.cont2003
  %162 = load double, ptr %cusan_rawPtr2007, align 8, !dbg !1751, !cusan_instrumented !1604
  %cusan_ptrInt2035 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr45 to i64, !dbg !1752
  %cusan_isInvalidPtr2036 = icmp uge i64 %cusan_ptrInt2035, -9223372036854775808, !dbg !1752
  %cusan_rawPtrInt2037 = and i64 %cusan_ptrInt2035, -1152640029630136321, !dbg !1752
  %cusan_rawPtr2038 = inttoptr i64 %cusan_rawPtrInt2037 to ptr, !dbg !1752
  %cusan_isLocalShifted2039 = lshr i64 %cusan_ptrInt2035, 48, !dbg !1752
  %cusan_isLocal2040 = and i64 %cusan_isLocalShifted2039, 1, !dbg !1752
  %cusan_dynOff2041 = mul i64 %cusan_isLocal2040, 8, !dbg !1752
  %cusan_dynOff2042 = add i64 %cusan_dynOff2041, 41, !dbg !1752
  %cusan_ptrEpoch2043 = lshr i64 %cusan_ptrInt2035, 54, !dbg !1752
  %cusan_ptrEpochCast2044 = trunc i64 %cusan_ptrEpoch2043 to i8, !dbg !1752
  %cusan_isEpochInvalid2045 = icmp ugt i8 %cusan_ptrEpochCast2044, %cusan_epochRem, !dbg !1752
  %cusan_isLocali12046 = trunc i64 %cusan_isLocal2040 to i1, !dbg !1752
  %cusan_isEpochInvalidOrPtr2047 = and i1 %cusan_isEpochInvalid2045, %cusan_isLocali12046, !dbg !1752
  %cusan_tagPart2048 = lshr i64 %cusan_ptrInt2035, %cusan_dynOff2042, !dbg !1752
  %cusan_tag2049 = and i64 %cusan_tagPart2048, 63, !dbg !1752
  %cusan_alignMask2050 = shl i64 8, %cusan_tag2049, !dbg !1752
  %cusan_alignMask2051 = sub i64 %cusan_alignMask2050, 1, !dbg !1752
  %cusan_alignMask2052 = xor i64 %cusan_alignMask2051, -1, !dbg !1752
  %cusan_alignedPtrInt2053 = and i64 %cusan_rawPtrInt2037, %cusan_alignMask2052, !dbg !1752
  %cusan_alignedPtr2054 = inttoptr i64 %cusan_alignedPtrInt2053 to ptr, !dbg !1752
  %cusan_exactSize2055 = load i64, ptr %cusan_alignedPtr2054, align 8, !dbg !1752
  %cusan_bound2056 = add i64 %cusan_rawPtrInt2037, 8, !dbg !1752
  %cusan_sizeBound2057 = add i64 %cusan_alignedPtrInt2053, %cusan_exactSize2055, !dbg !1752
  %cusan_isInvalid2058 = icmp ugt i64 %cusan_bound2056, %cusan_sizeBound2057, !dbg !1752
  %cusan_accessOff2059 = sub i64 %cusan_rawPtrInt2037, %cusan_alignedPtrInt2053, !dbg !1752
  %cusan_isInvalidLeft2060 = icmp slt i64 %cusan_accessOff2059, 8, !dbg !1752
  %cusan_isInvalid2061 = or i1 %cusan_isInvalid2058, %cusan_isInvalidLeft2060, !dbg !1752
  %cusan_isInvalidFinal2062 = or i1 %cusan_isInvalid2061, %cusan_isInvalidPtr2036, !dbg !1752
  %cusan_isInvalidOrEpoch2063 = or i1 %cusan_isInvalidFinal2062, %cusan_isEpochInvalidOrPtr2047, !dbg !1752
  br i1 %cusan_isInvalidOrEpoch2063, label %cusan_warn2064, label %mem.cont2065, !dbg !1752, !prof !1618

mem.cont2065:                                     ; preds = %cusan_warn2064, %mem.cont2034
  %163 = load ptr, ptr %cusan_rawPtr2038, align 8, !dbg !1752, !origUse0 !1646, !cusan_instrumented !1604
  %cusan_ptrInt2066 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1753
  %cusan_isInvalidPtr2067 = icmp uge i64 %cusan_ptrInt2066, -9223372036854775808, !dbg !1753
  %cusan_rawPtrInt2068 = and i64 %cusan_ptrInt2066, -1152640029630136321, !dbg !1753
  %cusan_rawPtr2069 = inttoptr i64 %cusan_rawPtrInt2068 to ptr, !dbg !1753
  %cusan_isLocalShifted2070 = lshr i64 %cusan_ptrInt2066, 48, !dbg !1753
  %cusan_isLocal2071 = and i64 %cusan_isLocalShifted2070, 1, !dbg !1753
  %cusan_dynOff2072 = mul i64 %cusan_isLocal2071, 8, !dbg !1753
  %cusan_dynOff2073 = add i64 %cusan_dynOff2072, 41, !dbg !1753
  %cusan_ptrEpoch2074 = lshr i64 %cusan_ptrInt2066, 54, !dbg !1753
  %cusan_ptrEpochCast2075 = trunc i64 %cusan_ptrEpoch2074 to i8, !dbg !1753
  %cusan_isEpochInvalid2076 = icmp ugt i8 %cusan_ptrEpochCast2075, %cusan_epochRem, !dbg !1753
  %cusan_isLocali12077 = trunc i64 %cusan_isLocal2071 to i1, !dbg !1753
  %cusan_isEpochInvalidOrPtr2078 = and i1 %cusan_isEpochInvalid2076, %cusan_isLocali12077, !dbg !1753
  %cusan_tagPart2079 = lshr i64 %cusan_ptrInt2066, %cusan_dynOff2073, !dbg !1753
  %cusan_tag2080 = and i64 %cusan_tagPart2079, 63, !dbg !1753
  %cusan_alignMask2081 = shl i64 8, %cusan_tag2080, !dbg !1753
  %cusan_alignMask2082 = sub i64 %cusan_alignMask2081, 1, !dbg !1753
  %cusan_alignMask2083 = xor i64 %cusan_alignMask2082, -1, !dbg !1753
  %cusan_alignedPtrInt2084 = and i64 %cusan_rawPtrInt2068, %cusan_alignMask2083, !dbg !1753
  %cusan_alignedPtr2085 = inttoptr i64 %cusan_alignedPtrInt2084 to ptr, !dbg !1753
  %cusan_exactSize2086 = load i64, ptr %cusan_alignedPtr2085, align 8, !dbg !1753
  %cusan_bound2087 = add i64 %cusan_rawPtrInt2068, 4, !dbg !1753
  %cusan_sizeBound2088 = add i64 %cusan_alignedPtrInt2084, %cusan_exactSize2086, !dbg !1753
  %cusan_isInvalid2089 = icmp ugt i64 %cusan_bound2087, %cusan_sizeBound2088, !dbg !1753
  %cusan_accessOff2090 = sub i64 %cusan_rawPtrInt2068, %cusan_alignedPtrInt2084, !dbg !1753
  %cusan_isInvalidLeft2091 = icmp slt i64 %cusan_accessOff2090, 8, !dbg !1753
  %cusan_isInvalid2092 = or i1 %cusan_isInvalid2089, %cusan_isInvalidLeft2091, !dbg !1753
  %cusan_isInvalidFinal2093 = or i1 %cusan_isInvalid2092, %cusan_isInvalidPtr2067, !dbg !1753
  %cusan_isInvalidOrEpoch2094 = or i1 %cusan_isInvalidFinal2093, %cusan_isEpochInvalidOrPtr2078, !dbg !1753
  br i1 %cusan_isInvalidOrEpoch2094, label %cusan_warn2095, label %mem.cont2096, !dbg !1753, !prof !1618

mem.cont2096:                                     ; preds = %cusan_warn2095, %mem.cont2065
  %164 = load i32, ptr %cusan_rawPtr2069, align 4, !dbg !1753, !origUse0 !1687, !cusan_instrumented !1604
  %165 = sext i32 %164 to i64, !dbg !1752
  %166 = getelementptr inbounds double, ptr %163, i64 %165, !dbg !1752
  %cusan_origPtrInt349 = ptrtoint ptr %163 to i64, !dbg !1752
  %cusan_gepPtrInt350 = ptrtoint ptr %166 to i64, !dbg !1752
  %cusan_isLocalShifted351 = lshr i64 %cusan_origPtrInt349, 48, !dbg !1752
  %cusan_isLocal352 = and i64 %cusan_isLocalShifted351, 1, !dbg !1752
  %cusan_dynOff353 = mul i64 %cusan_isLocal352, 8, !dbg !1752
  %cusan_dynOff354 = add i64 %cusan_dynOff353, 41, !dbg !1752
  %cusan_tagPart355 = lshr i64 %cusan_origPtrInt349, %cusan_dynOff354, !dbg !1752
  %cusan_tag356 = and i64 %cusan_tagPart355, 63, !dbg !1752
  %cusan_shiftBaseSize357 = add i64 %cusan_tag356, 3, !dbg !1752
  %cusan_leastBits358 = xor i64 %cusan_origPtrInt349, %cusan_gepPtrInt350, !dbg !1752
  %cusan_isInvalid359 = lshr i64 %cusan_leastBits358, %cusan_shiftBaseSize357, !dbg !1752
  %cusan_isInvalidCmp360 = icmp ugt i64 %cusan_isInvalid359, 0, !dbg !1752
  %cusan_isInvalidZExt361 = zext i1 %cusan_isInvalidCmp360 to i64, !dbg !1752
  %cusan_isInvalidShifted362 = shl i64 %cusan_isInvalidZExt361, 63, !dbg !1752
  %cusan_newGEPInt363 = or i64 %cusan_gepPtrInt350, %cusan_isInvalidShifted362, !dbg !1752
  %cusan_newGEP364 = inttoptr i64 %cusan_newGEPInt363 to ptr, !dbg !1752
  %cusan_ptrInt2097 = ptrtoint ptr %cusan_newGEP364 to i64, !dbg !1752
  %cusan_isInvalidPtr2098 = icmp uge i64 %cusan_ptrInt2097, -9223372036854775808, !dbg !1752
  %cusan_rawPtrInt2099 = and i64 %cusan_ptrInt2097, -1152640029630136321, !dbg !1752
  %cusan_rawPtr2100 = inttoptr i64 %cusan_rawPtrInt2099 to ptr, !dbg !1752
  %cusan_isLocalShifted2101 = lshr i64 %cusan_ptrInt2097, 48, !dbg !1752
  %cusan_isLocal2102 = and i64 %cusan_isLocalShifted2101, 1, !dbg !1752
  %cusan_dynOff2103 = mul i64 %cusan_isLocal2102, 8, !dbg !1752
  %cusan_dynOff2104 = add i64 %cusan_dynOff2103, 41, !dbg !1752
  %cusan_ptrEpoch2105 = lshr i64 %cusan_ptrInt2097, 54, !dbg !1752
  %cusan_ptrEpochCast2106 = trunc i64 %cusan_ptrEpoch2105 to i8, !dbg !1752
  %cusan_isEpochInvalid2107 = icmp ugt i8 %cusan_ptrEpochCast2106, %cusan_epochRem, !dbg !1752
  %cusan_isLocali12108 = trunc i64 %cusan_isLocal2102 to i1, !dbg !1752
  %cusan_isEpochInvalidOrPtr2109 = and i1 %cusan_isEpochInvalid2107, %cusan_isLocali12108, !dbg !1752
  %cusan_tagPart2110 = lshr i64 %cusan_ptrInt2097, %cusan_dynOff2104, !dbg !1752
  %cusan_tag2111 = and i64 %cusan_tagPart2110, 63, !dbg !1752
  %cusan_alignMask2112 = shl i64 8, %cusan_tag2111, !dbg !1752
  %cusan_alignMask2113 = sub i64 %cusan_alignMask2112, 1, !dbg !1752
  %cusan_alignMask2114 = xor i64 %cusan_alignMask2113, -1, !dbg !1752
  %cusan_alignedPtrInt2115 = and i64 %cusan_rawPtrInt2099, %cusan_alignMask2114, !dbg !1752
  %cusan_alignedPtr2116 = inttoptr i64 %cusan_alignedPtrInt2115 to ptr, !dbg !1752
  %cusan_exactSize2117 = load i64, ptr %cusan_alignedPtr2116, align 8, !dbg !1752
  %cusan_bound2118 = add i64 %cusan_rawPtrInt2099, 8, !dbg !1752
  %cusan_sizeBound2119 = add i64 %cusan_alignedPtrInt2115, %cusan_exactSize2117, !dbg !1752
  %cusan_isInvalid2120 = icmp ugt i64 %cusan_bound2118, %cusan_sizeBound2119, !dbg !1752
  %cusan_accessOff2121 = sub i64 %cusan_rawPtrInt2099, %cusan_alignedPtrInt2115, !dbg !1752
  %cusan_isInvalidLeft2122 = icmp slt i64 %cusan_accessOff2121, 8, !dbg !1752
  %cusan_isInvalid2123 = or i1 %cusan_isInvalid2120, %cusan_isInvalidLeft2122, !dbg !1752
  %cusan_isInvalidFinal2124 = or i1 %cusan_isInvalid2123, %cusan_isInvalidPtr2098, !dbg !1752
  %cusan_isInvalidOrEpoch2125 = or i1 %cusan_isInvalidFinal2124, %cusan_isEpochInvalidOrPtr2109, !dbg !1752
  br i1 %cusan_isInvalidOrEpoch2125, label %cusan_warn2126, label %mem.cont2127, !dbg !1752, !prof !1618

mem.cont2127:                                     ; preds = %cusan_warn2126, %mem.cont2096
  %167 = load double, ptr %cusan_rawPtr2100, align 8, !dbg !1752, !cusan_instrumented !1604
  %168 = fmul contract double %162, %167, !dbg !1754
  %cusan_ptrInt2128 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr57 to i64, !dbg !1755
  %cusan_isInvalidPtr2129 = icmp uge i64 %cusan_ptrInt2128, -9223372036854775808, !dbg !1755
  %cusan_rawPtrInt2130 = and i64 %cusan_ptrInt2128, -1152640029630136321, !dbg !1755
  %cusan_rawPtr2131 = inttoptr i64 %cusan_rawPtrInt2130 to ptr, !dbg !1755
  %cusan_isLocalShifted2132 = lshr i64 %cusan_ptrInt2128, 48, !dbg !1755
  %cusan_isLocal2133 = and i64 %cusan_isLocalShifted2132, 1, !dbg !1755
  %cusan_dynOff2134 = mul i64 %cusan_isLocal2133, 8, !dbg !1755
  %cusan_dynOff2135 = add i64 %cusan_dynOff2134, 41, !dbg !1755
  %cusan_ptrEpoch2136 = lshr i64 %cusan_ptrInt2128, 54, !dbg !1755
  %cusan_ptrEpochCast2137 = trunc i64 %cusan_ptrEpoch2136 to i8, !dbg !1755
  %cusan_isEpochInvalid2138 = icmp ugt i8 %cusan_ptrEpochCast2137, %cusan_epochRem, !dbg !1755
  %cusan_isLocali12139 = trunc i64 %cusan_isLocal2133 to i1, !dbg !1755
  %cusan_isEpochInvalidOrPtr2140 = and i1 %cusan_isEpochInvalid2138, %cusan_isLocali12139, !dbg !1755
  %cusan_tagPart2141 = lshr i64 %cusan_ptrInt2128, %cusan_dynOff2135, !dbg !1755
  %cusan_tag2142 = and i64 %cusan_tagPart2141, 63, !dbg !1755
  %cusan_alignMask2143 = shl i64 8, %cusan_tag2142, !dbg !1755
  %cusan_alignMask2144 = sub i64 %cusan_alignMask2143, 1, !dbg !1755
  %cusan_alignMask2145 = xor i64 %cusan_alignMask2144, -1, !dbg !1755
  %cusan_alignedPtrInt2146 = and i64 %cusan_rawPtrInt2130, %cusan_alignMask2145, !dbg !1755
  %cusan_alignedPtr2147 = inttoptr i64 %cusan_alignedPtrInt2146 to ptr, !dbg !1755
  %cusan_exactSize2148 = load i64, ptr %cusan_alignedPtr2147, align 8, !dbg !1755
  %cusan_bound2149 = add i64 %cusan_rawPtrInt2130, 8, !dbg !1755
  %cusan_sizeBound2150 = add i64 %cusan_alignedPtrInt2146, %cusan_exactSize2148, !dbg !1755
  %cusan_isInvalid2151 = icmp ugt i64 %cusan_bound2149, %cusan_sizeBound2150, !dbg !1755
  %cusan_accessOff2152 = sub i64 %cusan_rawPtrInt2130, %cusan_alignedPtrInt2146, !dbg !1755
  %cusan_isInvalidLeft2153 = icmp slt i64 %cusan_accessOff2152, 8, !dbg !1755
  %cusan_isInvalid2154 = or i1 %cusan_isInvalid2151, %cusan_isInvalidLeft2153, !dbg !1755
  %cusan_isInvalidFinal2155 = or i1 %cusan_isInvalid2154, %cusan_isInvalidPtr2129, !dbg !1755
  %cusan_isInvalidOrEpoch2156 = or i1 %cusan_isInvalidFinal2155, %cusan_isEpochInvalidOrPtr2140, !dbg !1755
  br i1 %cusan_isInvalidOrEpoch2156, label %cusan_warn2157, label %mem.cont2158, !dbg !1755, !prof !1618

mem.cont2158:                                     ; preds = %cusan_warn2157, %mem.cont2127
  %169 = load ptr, ptr %cusan_rawPtr2131, align 8, !dbg !1755, !origUse0 !1652, !cusan_instrumented !1604
  %cusan_ptrInt2159 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1756
  %cusan_isInvalidPtr2160 = icmp uge i64 %cusan_ptrInt2159, -9223372036854775808, !dbg !1756
  %cusan_rawPtrInt2161 = and i64 %cusan_ptrInt2159, -1152640029630136321, !dbg !1756
  %cusan_rawPtr2162 = inttoptr i64 %cusan_rawPtrInt2161 to ptr, !dbg !1756
  %cusan_isLocalShifted2163 = lshr i64 %cusan_ptrInt2159, 48, !dbg !1756
  %cusan_isLocal2164 = and i64 %cusan_isLocalShifted2163, 1, !dbg !1756
  %cusan_dynOff2165 = mul i64 %cusan_isLocal2164, 8, !dbg !1756
  %cusan_dynOff2166 = add i64 %cusan_dynOff2165, 41, !dbg !1756
  %cusan_ptrEpoch2167 = lshr i64 %cusan_ptrInt2159, 54, !dbg !1756
  %cusan_ptrEpochCast2168 = trunc i64 %cusan_ptrEpoch2167 to i8, !dbg !1756
  %cusan_isEpochInvalid2169 = icmp ugt i8 %cusan_ptrEpochCast2168, %cusan_epochRem, !dbg !1756
  %cusan_isLocali12170 = trunc i64 %cusan_isLocal2164 to i1, !dbg !1756
  %cusan_isEpochInvalidOrPtr2171 = and i1 %cusan_isEpochInvalid2169, %cusan_isLocali12170, !dbg !1756
  %cusan_tagPart2172 = lshr i64 %cusan_ptrInt2159, %cusan_dynOff2166, !dbg !1756
  %cusan_tag2173 = and i64 %cusan_tagPart2172, 63, !dbg !1756
  %cusan_alignMask2174 = shl i64 8, %cusan_tag2173, !dbg !1756
  %cusan_alignMask2175 = sub i64 %cusan_alignMask2174, 1, !dbg !1756
  %cusan_alignMask2176 = xor i64 %cusan_alignMask2175, -1, !dbg !1756
  %cusan_alignedPtrInt2177 = and i64 %cusan_rawPtrInt2161, %cusan_alignMask2176, !dbg !1756
  %cusan_alignedPtr2178 = inttoptr i64 %cusan_alignedPtrInt2177 to ptr, !dbg !1756
  %cusan_exactSize2179 = load i64, ptr %cusan_alignedPtr2178, align 8, !dbg !1756
  %cusan_bound2180 = add i64 %cusan_rawPtrInt2161, 4, !dbg !1756
  %cusan_sizeBound2181 = add i64 %cusan_alignedPtrInt2177, %cusan_exactSize2179, !dbg !1756
  %cusan_isInvalid2182 = icmp ugt i64 %cusan_bound2180, %cusan_sizeBound2181, !dbg !1756
  %cusan_accessOff2183 = sub i64 %cusan_rawPtrInt2161, %cusan_alignedPtrInt2177, !dbg !1756
  %cusan_isInvalidLeft2184 = icmp slt i64 %cusan_accessOff2183, 8, !dbg !1756
  %cusan_isInvalid2185 = or i1 %cusan_isInvalid2182, %cusan_isInvalidLeft2184, !dbg !1756
  %cusan_isInvalidFinal2186 = or i1 %cusan_isInvalid2185, %cusan_isInvalidPtr2160, !dbg !1756
  %cusan_isInvalidOrEpoch2187 = or i1 %cusan_isInvalidFinal2186, %cusan_isEpochInvalidOrPtr2171, !dbg !1756
  br i1 %cusan_isInvalidOrEpoch2187, label %cusan_warn2188, label %mem.cont2189, !dbg !1756, !prof !1618

mem.cont2189:                                     ; preds = %cusan_warn2188, %mem.cont2158
  %170 = load i32, ptr %cusan_rawPtr2162, align 4, !dbg !1756, !origUse0 !1687, !cusan_instrumented !1604
  %171 = sext i32 %170 to i64, !dbg !1755
  %172 = getelementptr inbounds double, ptr %169, i64 %171, !dbg !1755
  %cusan_origPtrInt365 = ptrtoint ptr %169 to i64, !dbg !1755
  %cusan_gepPtrInt366 = ptrtoint ptr %172 to i64, !dbg !1755
  %cusan_isLocalShifted367 = lshr i64 %cusan_origPtrInt365, 48, !dbg !1755
  %cusan_isLocal368 = and i64 %cusan_isLocalShifted367, 1, !dbg !1755
  %cusan_dynOff369 = mul i64 %cusan_isLocal368, 8, !dbg !1755
  %cusan_dynOff370 = add i64 %cusan_dynOff369, 41, !dbg !1755
  %cusan_tagPart371 = lshr i64 %cusan_origPtrInt365, %cusan_dynOff370, !dbg !1755
  %cusan_tag372 = and i64 %cusan_tagPart371, 63, !dbg !1755
  %cusan_shiftBaseSize373 = add i64 %cusan_tag372, 3, !dbg !1755
  %cusan_leastBits374 = xor i64 %cusan_origPtrInt365, %cusan_gepPtrInt366, !dbg !1755
  %cusan_isInvalid375 = lshr i64 %cusan_leastBits374, %cusan_shiftBaseSize373, !dbg !1755
  %cusan_isInvalidCmp376 = icmp ugt i64 %cusan_isInvalid375, 0, !dbg !1755
  %cusan_isInvalidZExt377 = zext i1 %cusan_isInvalidCmp376 to i64, !dbg !1755
  %cusan_isInvalidShifted378 = shl i64 %cusan_isInvalidZExt377, 63, !dbg !1755
  %cusan_newGEPInt379 = or i64 %cusan_gepPtrInt366, %cusan_isInvalidShifted378, !dbg !1755
  %cusan_newGEP380 = inttoptr i64 %cusan_newGEPInt379 to ptr, !dbg !1755
  %cusan_ptrInt2190 = ptrtoint ptr %cusan_newGEP380 to i64, !dbg !1755
  %cusan_isInvalidPtr2191 = icmp uge i64 %cusan_ptrInt2190, -9223372036854775808, !dbg !1755
  %cusan_rawPtrInt2192 = and i64 %cusan_ptrInt2190, -1152640029630136321, !dbg !1755
  %cusan_rawPtr2193 = inttoptr i64 %cusan_rawPtrInt2192 to ptr, !dbg !1755
  %cusan_isLocalShifted2194 = lshr i64 %cusan_ptrInt2190, 48, !dbg !1755
  %cusan_isLocal2195 = and i64 %cusan_isLocalShifted2194, 1, !dbg !1755
  %cusan_dynOff2196 = mul i64 %cusan_isLocal2195, 8, !dbg !1755
  %cusan_dynOff2197 = add i64 %cusan_dynOff2196, 41, !dbg !1755
  %cusan_ptrEpoch2198 = lshr i64 %cusan_ptrInt2190, 54, !dbg !1755
  %cusan_ptrEpochCast2199 = trunc i64 %cusan_ptrEpoch2198 to i8, !dbg !1755
  %cusan_isEpochInvalid2200 = icmp ugt i8 %cusan_ptrEpochCast2199, %cusan_epochRem, !dbg !1755
  %cusan_isLocali12201 = trunc i64 %cusan_isLocal2195 to i1, !dbg !1755
  %cusan_isEpochInvalidOrPtr2202 = and i1 %cusan_isEpochInvalid2200, %cusan_isLocali12201, !dbg !1755
  %cusan_tagPart2203 = lshr i64 %cusan_ptrInt2190, %cusan_dynOff2197, !dbg !1755
  %cusan_tag2204 = and i64 %cusan_tagPart2203, 63, !dbg !1755
  %cusan_alignMask2205 = shl i64 8, %cusan_tag2204, !dbg !1755
  %cusan_alignMask2206 = sub i64 %cusan_alignMask2205, 1, !dbg !1755
  %cusan_alignMask2207 = xor i64 %cusan_alignMask2206, -1, !dbg !1755
  %cusan_alignedPtrInt2208 = and i64 %cusan_rawPtrInt2192, %cusan_alignMask2207, !dbg !1755
  %cusan_alignedPtr2209 = inttoptr i64 %cusan_alignedPtrInt2208 to ptr, !dbg !1755
  %cusan_exactSize2210 = load i64, ptr %cusan_alignedPtr2209, align 8, !dbg !1755
  %cusan_bound2211 = add i64 %cusan_rawPtrInt2192, 8, !dbg !1755
  %cusan_sizeBound2212 = add i64 %cusan_alignedPtrInt2208, %cusan_exactSize2210, !dbg !1755
  %cusan_isInvalid2213 = icmp ugt i64 %cusan_bound2211, %cusan_sizeBound2212, !dbg !1755
  %cusan_accessOff2214 = sub i64 %cusan_rawPtrInt2192, %cusan_alignedPtrInt2208, !dbg !1755
  %cusan_isInvalidLeft2215 = icmp slt i64 %cusan_accessOff2214, 8, !dbg !1755
  %cusan_isInvalid2216 = or i1 %cusan_isInvalid2213, %cusan_isInvalidLeft2215, !dbg !1755
  %cusan_isInvalidFinal2217 = or i1 %cusan_isInvalid2216, %cusan_isInvalidPtr2191, !dbg !1755
  %cusan_isInvalidOrEpoch2218 = or i1 %cusan_isInvalidFinal2217, %cusan_isEpochInvalidOrPtr2202, !dbg !1755
  br i1 %cusan_isInvalidOrEpoch2218, label %cusan_warn2219, label %mem.cont2220, !dbg !1755, !prof !1618

mem.cont2220:                                     ; preds = %cusan_warn2219, %mem.cont2189
  %173 = load double, ptr %cusan_rawPtr2193, align 8, !dbg !1755, !cusan_instrumented !1604
  %174 = fadd contract double %168, %173, !dbg !1757
  %175 = call contract noundef double @_Z12hard_sigmoidd(double noundef %174) #8, !dbg !1758
  %cusan_ptrInt2221 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr141 to i64, !dbg !1759
  %cusan_isInvalidPtr2222 = icmp uge i64 %cusan_ptrInt2221, -9223372036854775808, !dbg !1759
  %cusan_rawPtrInt2223 = and i64 %cusan_ptrInt2221, -1152640029630136321, !dbg !1759
  %cusan_rawPtr2224 = inttoptr i64 %cusan_rawPtrInt2223 to ptr, !dbg !1759
  %cusan_isLocalShifted2225 = lshr i64 %cusan_ptrInt2221, 48, !dbg !1759
  %cusan_isLocal2226 = and i64 %cusan_isLocalShifted2225, 1, !dbg !1759
  %cusan_dynOff2227 = mul i64 %cusan_isLocal2226, 8, !dbg !1759
  %cusan_dynOff2228 = add i64 %cusan_dynOff2227, 41, !dbg !1759
  %cusan_ptrEpoch2229 = lshr i64 %cusan_ptrInt2221, 54, !dbg !1759
  %cusan_ptrEpochCast2230 = trunc i64 %cusan_ptrEpoch2229 to i8, !dbg !1759
  %cusan_isEpochInvalid2231 = icmp ugt i8 %cusan_ptrEpochCast2230, %cusan_epochRem, !dbg !1759
  %cusan_isLocali12232 = trunc i64 %cusan_isLocal2226 to i1, !dbg !1759
  %cusan_isEpochInvalidOrPtr2233 = and i1 %cusan_isEpochInvalid2231, %cusan_isLocali12232, !dbg !1759
  %cusan_tagPart2234 = lshr i64 %cusan_ptrInt2221, %cusan_dynOff2228, !dbg !1759
  %cusan_tag2235 = and i64 %cusan_tagPart2234, 63, !dbg !1759
  %cusan_alignMask2236 = shl i64 8, %cusan_tag2235, !dbg !1759
  %cusan_alignMask2237 = sub i64 %cusan_alignMask2236, 1, !dbg !1759
  %cusan_alignMask2238 = xor i64 %cusan_alignMask2237, -1, !dbg !1759
  %cusan_alignedPtrInt2239 = and i64 %cusan_rawPtrInt2223, %cusan_alignMask2238, !dbg !1759
  %cusan_alignedPtr2240 = inttoptr i64 %cusan_alignedPtrInt2239 to ptr, !dbg !1759
  %cusan_exactSize2241 = load i64, ptr %cusan_alignedPtr2240, align 8, !dbg !1759
  %cusan_bound2242 = add i64 %cusan_rawPtrInt2223, 8, !dbg !1759
  %cusan_sizeBound2243 = add i64 %cusan_alignedPtrInt2239, %cusan_exactSize2241, !dbg !1759
  %cusan_isInvalid2244 = icmp ugt i64 %cusan_bound2242, %cusan_sizeBound2243, !dbg !1759
  %cusan_accessOff2245 = sub i64 %cusan_rawPtrInt2223, %cusan_alignedPtrInt2239, !dbg !1759
  %cusan_isInvalidLeft2246 = icmp slt i64 %cusan_accessOff2245, 8, !dbg !1759
  %cusan_isInvalid2247 = or i1 %cusan_isInvalid2244, %cusan_isInvalidLeft2246, !dbg !1759
  %cusan_isInvalidFinal2248 = or i1 %cusan_isInvalid2247, %cusan_isInvalidPtr2222, !dbg !1759
  %cusan_isInvalidOrEpoch2249 = or i1 %cusan_isInvalidFinal2248, %cusan_isEpochInvalidOrPtr2233, !dbg !1759
  br i1 %cusan_isInvalidOrEpoch2249, label %cusan_warn2250, label %mem.cont2251, !dbg !1759, !prof !1618

mem.cont2251:                                     ; preds = %cusan_warn2250, %mem.cont2220
  store double %175, ptr %cusan_rawPtr2224, align 8, !dbg !1759, !origUse1 !1760, !cusan_instrumented !1604
  %176 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 0, !dbg !1761, !origUse0 !1721
  %cusan_origPtrInt381 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1761
  %cusan_gepPtrInt382 = ptrtoint ptr %176 to i64, !dbg !1761
  %cusan_isLocalShifted383 = lshr i64 %cusan_origPtrInt381, 48, !dbg !1761
  %cusan_isLocal384 = and i64 %cusan_isLocalShifted383, 1, !dbg !1761
  %cusan_dynOff385 = mul i64 %cusan_isLocal384, 8, !dbg !1761
  %cusan_dynOff386 = add i64 %cusan_dynOff385, 41, !dbg !1761
  %cusan_tagPart387 = lshr i64 %cusan_origPtrInt381, %cusan_dynOff386, !dbg !1761
  %cusan_tag388 = and i64 %cusan_tagPart387, 63, !dbg !1761
  %cusan_shiftBaseSize389 = add i64 %cusan_tag388, 3, !dbg !1761
  %cusan_leastBits390 = xor i64 %cusan_origPtrInt381, %cusan_gepPtrInt382, !dbg !1761
  %cusan_isInvalid391 = lshr i64 %cusan_leastBits390, %cusan_shiftBaseSize389, !dbg !1761
  %cusan_isInvalidCmp392 = icmp ugt i64 %cusan_isInvalid391, 0, !dbg !1761
  %cusan_isInvalidZExt393 = zext i1 %cusan_isInvalidCmp392 to i64, !dbg !1761
  %cusan_isInvalidShifted394 = shl i64 %cusan_isInvalidZExt393, 63, !dbg !1761
  %cusan_newGEPInt395 = or i64 %cusan_gepPtrInt382, %cusan_isInvalidShifted394, !dbg !1761
  %cusan_newGEP396 = inttoptr i64 %cusan_newGEPInt395 to ptr, !dbg !1761
  %cusan_ptrInt2252 = ptrtoint ptr %cusan_newGEP396 to i64, !dbg !1761
  %cusan_isInvalidPtr2253 = icmp uge i64 %cusan_ptrInt2252, -9223372036854775808, !dbg !1761
  %cusan_rawPtrInt2254 = and i64 %cusan_ptrInt2252, -1152640029630136321, !dbg !1761
  %cusan_rawPtr2255 = inttoptr i64 %cusan_rawPtrInt2254 to ptr, !dbg !1761
  %cusan_isLocalShifted2256 = lshr i64 %cusan_ptrInt2252, 48, !dbg !1761
  %cusan_isLocal2257 = and i64 %cusan_isLocalShifted2256, 1, !dbg !1761
  %cusan_dynOff2258 = mul i64 %cusan_isLocal2257, 8, !dbg !1761
  %cusan_dynOff2259 = add i64 %cusan_dynOff2258, 41, !dbg !1761
  %cusan_ptrEpoch2260 = lshr i64 %cusan_ptrInt2252, 54, !dbg !1761
  %cusan_ptrEpochCast2261 = trunc i64 %cusan_ptrEpoch2260 to i8, !dbg !1761
  %cusan_isEpochInvalid2262 = icmp ugt i8 %cusan_ptrEpochCast2261, %cusan_epochRem, !dbg !1761
  %cusan_isLocali12263 = trunc i64 %cusan_isLocal2257 to i1, !dbg !1761
  %cusan_isEpochInvalidOrPtr2264 = and i1 %cusan_isEpochInvalid2262, %cusan_isLocali12263, !dbg !1761
  %cusan_tagPart2265 = lshr i64 %cusan_ptrInt2252, %cusan_dynOff2259, !dbg !1761
  %cusan_tag2266 = and i64 %cusan_tagPart2265, 63, !dbg !1761
  %cusan_alignMask2267 = shl i64 8, %cusan_tag2266, !dbg !1761
  %cusan_alignMask2268 = sub i64 %cusan_alignMask2267, 1, !dbg !1761
  %cusan_alignMask2269 = xor i64 %cusan_alignMask2268, -1, !dbg !1761
  %cusan_alignedPtrInt2270 = and i64 %cusan_rawPtrInt2254, %cusan_alignMask2269, !dbg !1761
  %cusan_alignedPtr2271 = inttoptr i64 %cusan_alignedPtrInt2270 to ptr, !dbg !1761
  %cusan_exactSize2272 = load i64, ptr %cusan_alignedPtr2271, align 8, !dbg !1761
  %cusan_bound2273 = add i64 %cusan_rawPtrInt2254, 8, !dbg !1761
  %cusan_sizeBound2274 = add i64 %cusan_alignedPtrInt2270, %cusan_exactSize2272, !dbg !1761
  %cusan_isInvalid2275 = icmp ugt i64 %cusan_bound2273, %cusan_sizeBound2274, !dbg !1761
  %cusan_accessOff2276 = sub i64 %cusan_rawPtrInt2254, %cusan_alignedPtrInt2270, !dbg !1761
  %cusan_isInvalidLeft2277 = icmp slt i64 %cusan_accessOff2276, 8, !dbg !1761
  %cusan_isInvalid2278 = or i1 %cusan_isInvalid2275, %cusan_isInvalidLeft2277, !dbg !1761
  %cusan_isInvalidFinal2279 = or i1 %cusan_isInvalid2278, %cusan_isInvalidPtr2253, !dbg !1761
  %cusan_isInvalidOrEpoch2280 = or i1 %cusan_isInvalidFinal2279, %cusan_isEpochInvalidOrPtr2264, !dbg !1761
  br i1 %cusan_isInvalidOrEpoch2280, label %cusan_warn2281, label %mem.cont2282, !dbg !1761, !prof !1618

mem.cont2282:                                     ; preds = %cusan_warn2281, %mem.cont2251
  %177 = load double, ptr %cusan_rawPtr2255, align 8, !dbg !1761, !cusan_instrumented !1604
  %cusan_ptrInt2283 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr81 to i64, !dbg !1762
  %cusan_isInvalidPtr2284 = icmp uge i64 %cusan_ptrInt2283, -9223372036854775808, !dbg !1762
  %cusan_rawPtrInt2285 = and i64 %cusan_ptrInt2283, -1152640029630136321, !dbg !1762
  %cusan_rawPtr2286 = inttoptr i64 %cusan_rawPtrInt2285 to ptr, !dbg !1762
  %cusan_isLocalShifted2287 = lshr i64 %cusan_ptrInt2283, 48, !dbg !1762
  %cusan_isLocal2288 = and i64 %cusan_isLocalShifted2287, 1, !dbg !1762
  %cusan_dynOff2289 = mul i64 %cusan_isLocal2288, 8, !dbg !1762
  %cusan_dynOff2290 = add i64 %cusan_dynOff2289, 41, !dbg !1762
  %cusan_ptrEpoch2291 = lshr i64 %cusan_ptrInt2283, 54, !dbg !1762
  %cusan_ptrEpochCast2292 = trunc i64 %cusan_ptrEpoch2291 to i8, !dbg !1762
  %cusan_isEpochInvalid2293 = icmp ugt i8 %cusan_ptrEpochCast2292, %cusan_epochRem, !dbg !1762
  %cusan_isLocali12294 = trunc i64 %cusan_isLocal2288 to i1, !dbg !1762
  %cusan_isEpochInvalidOrPtr2295 = and i1 %cusan_isEpochInvalid2293, %cusan_isLocali12294, !dbg !1762
  %cusan_tagPart2296 = lshr i64 %cusan_ptrInt2283, %cusan_dynOff2290, !dbg !1762
  %cusan_tag2297 = and i64 %cusan_tagPart2296, 63, !dbg !1762
  %cusan_alignMask2298 = shl i64 8, %cusan_tag2297, !dbg !1762
  %cusan_alignMask2299 = sub i64 %cusan_alignMask2298, 1, !dbg !1762
  %cusan_alignMask2300 = xor i64 %cusan_alignMask2299, -1, !dbg !1762
  %cusan_alignedPtrInt2301 = and i64 %cusan_rawPtrInt2285, %cusan_alignMask2300, !dbg !1762
  %cusan_alignedPtr2302 = inttoptr i64 %cusan_alignedPtrInt2301 to ptr, !dbg !1762
  %cusan_exactSize2303 = load i64, ptr %cusan_alignedPtr2302, align 8, !dbg !1762
  %cusan_bound2304 = add i64 %cusan_rawPtrInt2285, 8, !dbg !1762
  %cusan_sizeBound2305 = add i64 %cusan_alignedPtrInt2301, %cusan_exactSize2303, !dbg !1762
  %cusan_isInvalid2306 = icmp ugt i64 %cusan_bound2304, %cusan_sizeBound2305, !dbg !1762
  %cusan_accessOff2307 = sub i64 %cusan_rawPtrInt2285, %cusan_alignedPtrInt2301, !dbg !1762
  %cusan_isInvalidLeft2308 = icmp slt i64 %cusan_accessOff2307, 8, !dbg !1762
  %cusan_isInvalid2309 = or i1 %cusan_isInvalid2306, %cusan_isInvalidLeft2308, !dbg !1762
  %cusan_isInvalidFinal2310 = or i1 %cusan_isInvalid2309, %cusan_isInvalidPtr2284, !dbg !1762
  %cusan_isInvalidOrEpoch2311 = or i1 %cusan_isInvalidFinal2310, %cusan_isEpochInvalidOrPtr2295, !dbg !1762
  br i1 %cusan_isInvalidOrEpoch2311, label %cusan_warn2312, label %mem.cont2313, !dbg !1762, !prof !1618

mem.cont2313:                                     ; preds = %cusan_warn2312, %mem.cont2282
  %178 = load ptr, ptr %cusan_rawPtr2286, align 8, !dbg !1762, !origUse0 !1664, !cusan_instrumented !1604
  %cusan_ptrInt2314 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1763
  %cusan_isInvalidPtr2315 = icmp uge i64 %cusan_ptrInt2314, -9223372036854775808, !dbg !1763
  %cusan_rawPtrInt2316 = and i64 %cusan_ptrInt2314, -1152640029630136321, !dbg !1763
  %cusan_rawPtr2317 = inttoptr i64 %cusan_rawPtrInt2316 to ptr, !dbg !1763
  %cusan_isLocalShifted2318 = lshr i64 %cusan_ptrInt2314, 48, !dbg !1763
  %cusan_isLocal2319 = and i64 %cusan_isLocalShifted2318, 1, !dbg !1763
  %cusan_dynOff2320 = mul i64 %cusan_isLocal2319, 8, !dbg !1763
  %cusan_dynOff2321 = add i64 %cusan_dynOff2320, 41, !dbg !1763
  %cusan_ptrEpoch2322 = lshr i64 %cusan_ptrInt2314, 54, !dbg !1763
  %cusan_ptrEpochCast2323 = trunc i64 %cusan_ptrEpoch2322 to i8, !dbg !1763
  %cusan_isEpochInvalid2324 = icmp ugt i8 %cusan_ptrEpochCast2323, %cusan_epochRem, !dbg !1763
  %cusan_isLocali12325 = trunc i64 %cusan_isLocal2319 to i1, !dbg !1763
  %cusan_isEpochInvalidOrPtr2326 = and i1 %cusan_isEpochInvalid2324, %cusan_isLocali12325, !dbg !1763
  %cusan_tagPart2327 = lshr i64 %cusan_ptrInt2314, %cusan_dynOff2321, !dbg !1763
  %cusan_tag2328 = and i64 %cusan_tagPart2327, 63, !dbg !1763
  %cusan_alignMask2329 = shl i64 8, %cusan_tag2328, !dbg !1763
  %cusan_alignMask2330 = sub i64 %cusan_alignMask2329, 1, !dbg !1763
  %cusan_alignMask2331 = xor i64 %cusan_alignMask2330, -1, !dbg !1763
  %cusan_alignedPtrInt2332 = and i64 %cusan_rawPtrInt2316, %cusan_alignMask2331, !dbg !1763
  %cusan_alignedPtr2333 = inttoptr i64 %cusan_alignedPtrInt2332 to ptr, !dbg !1763
  %cusan_exactSize2334 = load i64, ptr %cusan_alignedPtr2333, align 8, !dbg !1763
  %cusan_bound2335 = add i64 %cusan_rawPtrInt2316, 4, !dbg !1763
  %cusan_sizeBound2336 = add i64 %cusan_alignedPtrInt2332, %cusan_exactSize2334, !dbg !1763
  %cusan_isInvalid2337 = icmp ugt i64 %cusan_bound2335, %cusan_sizeBound2336, !dbg !1763
  %cusan_accessOff2338 = sub i64 %cusan_rawPtrInt2316, %cusan_alignedPtrInt2332, !dbg !1763
  %cusan_isInvalidLeft2339 = icmp slt i64 %cusan_accessOff2338, 8, !dbg !1763
  %cusan_isInvalid2340 = or i1 %cusan_isInvalid2337, %cusan_isInvalidLeft2339, !dbg !1763
  %cusan_isInvalidFinal2341 = or i1 %cusan_isInvalid2340, %cusan_isInvalidPtr2315, !dbg !1763
  %cusan_isInvalidOrEpoch2342 = or i1 %cusan_isInvalidFinal2341, %cusan_isEpochInvalidOrPtr2326, !dbg !1763
  br i1 %cusan_isInvalidOrEpoch2342, label %cusan_warn2343, label %mem.cont2344, !dbg !1763, !prof !1618

mem.cont2344:                                     ; preds = %cusan_warn2343, %mem.cont2313
  %179 = load i32, ptr %cusan_rawPtr2317, align 4, !dbg !1763, !origUse0 !1687, !cusan_instrumented !1604
  %180 = sext i32 %179 to i64, !dbg !1762
  %181 = getelementptr inbounds double, ptr %178, i64 %180, !dbg !1762
  %cusan_origPtrInt397 = ptrtoint ptr %178 to i64, !dbg !1762
  %cusan_gepPtrInt398 = ptrtoint ptr %181 to i64, !dbg !1762
  %cusan_isLocalShifted399 = lshr i64 %cusan_origPtrInt397, 48, !dbg !1762
  %cusan_isLocal400 = and i64 %cusan_isLocalShifted399, 1, !dbg !1762
  %cusan_dynOff401 = mul i64 %cusan_isLocal400, 8, !dbg !1762
  %cusan_dynOff402 = add i64 %cusan_dynOff401, 41, !dbg !1762
  %cusan_tagPart403 = lshr i64 %cusan_origPtrInt397, %cusan_dynOff402, !dbg !1762
  %cusan_tag404 = and i64 %cusan_tagPart403, 63, !dbg !1762
  %cusan_shiftBaseSize405 = add i64 %cusan_tag404, 3, !dbg !1762
  %cusan_leastBits406 = xor i64 %cusan_origPtrInt397, %cusan_gepPtrInt398, !dbg !1762
  %cusan_isInvalid407 = lshr i64 %cusan_leastBits406, %cusan_shiftBaseSize405, !dbg !1762
  %cusan_isInvalidCmp408 = icmp ugt i64 %cusan_isInvalid407, 0, !dbg !1762
  %cusan_isInvalidZExt409 = zext i1 %cusan_isInvalidCmp408 to i64, !dbg !1762
  %cusan_isInvalidShifted410 = shl i64 %cusan_isInvalidZExt409, 63, !dbg !1762
  %cusan_newGEPInt411 = or i64 %cusan_gepPtrInt398, %cusan_isInvalidShifted410, !dbg !1762
  %cusan_newGEP412 = inttoptr i64 %cusan_newGEPInt411 to ptr, !dbg !1762
  %cusan_ptrInt2345 = ptrtoint ptr %cusan_newGEP412 to i64, !dbg !1762
  %cusan_isInvalidPtr2346 = icmp uge i64 %cusan_ptrInt2345, -9223372036854775808, !dbg !1762
  %cusan_rawPtrInt2347 = and i64 %cusan_ptrInt2345, -1152640029630136321, !dbg !1762
  %cusan_rawPtr2348 = inttoptr i64 %cusan_rawPtrInt2347 to ptr, !dbg !1762
  %cusan_isLocalShifted2349 = lshr i64 %cusan_ptrInt2345, 48, !dbg !1762
  %cusan_isLocal2350 = and i64 %cusan_isLocalShifted2349, 1, !dbg !1762
  %cusan_dynOff2351 = mul i64 %cusan_isLocal2350, 8, !dbg !1762
  %cusan_dynOff2352 = add i64 %cusan_dynOff2351, 41, !dbg !1762
  %cusan_ptrEpoch2353 = lshr i64 %cusan_ptrInt2345, 54, !dbg !1762
  %cusan_ptrEpochCast2354 = trunc i64 %cusan_ptrEpoch2353 to i8, !dbg !1762
  %cusan_isEpochInvalid2355 = icmp ugt i8 %cusan_ptrEpochCast2354, %cusan_epochRem, !dbg !1762
  %cusan_isLocali12356 = trunc i64 %cusan_isLocal2350 to i1, !dbg !1762
  %cusan_isEpochInvalidOrPtr2357 = and i1 %cusan_isEpochInvalid2355, %cusan_isLocali12356, !dbg !1762
  %cusan_tagPart2358 = lshr i64 %cusan_ptrInt2345, %cusan_dynOff2352, !dbg !1762
  %cusan_tag2359 = and i64 %cusan_tagPart2358, 63, !dbg !1762
  %cusan_alignMask2360 = shl i64 8, %cusan_tag2359, !dbg !1762
  %cusan_alignMask2361 = sub i64 %cusan_alignMask2360, 1, !dbg !1762
  %cusan_alignMask2362 = xor i64 %cusan_alignMask2361, -1, !dbg !1762
  %cusan_alignedPtrInt2363 = and i64 %cusan_rawPtrInt2347, %cusan_alignMask2362, !dbg !1762
  %cusan_alignedPtr2364 = inttoptr i64 %cusan_alignedPtrInt2363 to ptr, !dbg !1762
  %cusan_exactSize2365 = load i64, ptr %cusan_alignedPtr2364, align 8, !dbg !1762
  %cusan_bound2366 = add i64 %cusan_rawPtrInt2347, 8, !dbg !1762
  %cusan_sizeBound2367 = add i64 %cusan_alignedPtrInt2363, %cusan_exactSize2365, !dbg !1762
  %cusan_isInvalid2368 = icmp ugt i64 %cusan_bound2366, %cusan_sizeBound2367, !dbg !1762
  %cusan_accessOff2369 = sub i64 %cusan_rawPtrInt2347, %cusan_alignedPtrInt2363, !dbg !1762
  %cusan_isInvalidLeft2370 = icmp slt i64 %cusan_accessOff2369, 8, !dbg !1762
  %cusan_isInvalid2371 = or i1 %cusan_isInvalid2368, %cusan_isInvalidLeft2370, !dbg !1762
  %cusan_isInvalidFinal2372 = or i1 %cusan_isInvalid2371, %cusan_isInvalidPtr2346, !dbg !1762
  %cusan_isInvalidOrEpoch2373 = or i1 %cusan_isInvalidFinal2372, %cusan_isEpochInvalidOrPtr2357, !dbg !1762
  br i1 %cusan_isInvalidOrEpoch2373, label %cusan_warn2374, label %mem.cont2375, !dbg !1762, !prof !1618

mem.cont2375:                                     ; preds = %cusan_warn2374, %mem.cont2344
  %182 = load double, ptr %cusan_rawPtr2348, align 8, !dbg !1762, !cusan_instrumented !1604
  %183 = fmul contract double %177, %182, !dbg !1764
  %cusan_ptrInt2376 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr93 to i64, !dbg !1765
  %cusan_isInvalidPtr2377 = icmp uge i64 %cusan_ptrInt2376, -9223372036854775808, !dbg !1765
  %cusan_rawPtrInt2378 = and i64 %cusan_ptrInt2376, -1152640029630136321, !dbg !1765
  %cusan_rawPtr2379 = inttoptr i64 %cusan_rawPtrInt2378 to ptr, !dbg !1765
  %cusan_isLocalShifted2380 = lshr i64 %cusan_ptrInt2376, 48, !dbg !1765
  %cusan_isLocal2381 = and i64 %cusan_isLocalShifted2380, 1, !dbg !1765
  %cusan_dynOff2382 = mul i64 %cusan_isLocal2381, 8, !dbg !1765
  %cusan_dynOff2383 = add i64 %cusan_dynOff2382, 41, !dbg !1765
  %cusan_ptrEpoch2384 = lshr i64 %cusan_ptrInt2376, 54, !dbg !1765
  %cusan_ptrEpochCast2385 = trunc i64 %cusan_ptrEpoch2384 to i8, !dbg !1765
  %cusan_isEpochInvalid2386 = icmp ugt i8 %cusan_ptrEpochCast2385, %cusan_epochRem, !dbg !1765
  %cusan_isLocali12387 = trunc i64 %cusan_isLocal2381 to i1, !dbg !1765
  %cusan_isEpochInvalidOrPtr2388 = and i1 %cusan_isEpochInvalid2386, %cusan_isLocali12387, !dbg !1765
  %cusan_tagPart2389 = lshr i64 %cusan_ptrInt2376, %cusan_dynOff2383, !dbg !1765
  %cusan_tag2390 = and i64 %cusan_tagPart2389, 63, !dbg !1765
  %cusan_alignMask2391 = shl i64 8, %cusan_tag2390, !dbg !1765
  %cusan_alignMask2392 = sub i64 %cusan_alignMask2391, 1, !dbg !1765
  %cusan_alignMask2393 = xor i64 %cusan_alignMask2392, -1, !dbg !1765
  %cusan_alignedPtrInt2394 = and i64 %cusan_rawPtrInt2378, %cusan_alignMask2393, !dbg !1765
  %cusan_alignedPtr2395 = inttoptr i64 %cusan_alignedPtrInt2394 to ptr, !dbg !1765
  %cusan_exactSize2396 = load i64, ptr %cusan_alignedPtr2395, align 8, !dbg !1765
  %cusan_bound2397 = add i64 %cusan_rawPtrInt2378, 8, !dbg !1765
  %cusan_sizeBound2398 = add i64 %cusan_alignedPtrInt2394, %cusan_exactSize2396, !dbg !1765
  %cusan_isInvalid2399 = icmp ugt i64 %cusan_bound2397, %cusan_sizeBound2398, !dbg !1765
  %cusan_accessOff2400 = sub i64 %cusan_rawPtrInt2378, %cusan_alignedPtrInt2394, !dbg !1765
  %cusan_isInvalidLeft2401 = icmp slt i64 %cusan_accessOff2400, 8, !dbg !1765
  %cusan_isInvalid2402 = or i1 %cusan_isInvalid2399, %cusan_isInvalidLeft2401, !dbg !1765
  %cusan_isInvalidFinal2403 = or i1 %cusan_isInvalid2402, %cusan_isInvalidPtr2377, !dbg !1765
  %cusan_isInvalidOrEpoch2404 = or i1 %cusan_isInvalidFinal2403, %cusan_isEpochInvalidOrPtr2388, !dbg !1765
  br i1 %cusan_isInvalidOrEpoch2404, label %cusan_warn2405, label %mem.cont2406, !dbg !1765, !prof !1618

mem.cont2406:                                     ; preds = %cusan_warn2405, %mem.cont2375
  %184 = load ptr, ptr %cusan_rawPtr2379, align 8, !dbg !1765, !origUse0 !1670, !cusan_instrumented !1604
  %cusan_ptrInt2407 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1766
  %cusan_isInvalidPtr2408 = icmp uge i64 %cusan_ptrInt2407, -9223372036854775808, !dbg !1766
  %cusan_rawPtrInt2409 = and i64 %cusan_ptrInt2407, -1152640029630136321, !dbg !1766
  %cusan_rawPtr2410 = inttoptr i64 %cusan_rawPtrInt2409 to ptr, !dbg !1766
  %cusan_isLocalShifted2411 = lshr i64 %cusan_ptrInt2407, 48, !dbg !1766
  %cusan_isLocal2412 = and i64 %cusan_isLocalShifted2411, 1, !dbg !1766
  %cusan_dynOff2413 = mul i64 %cusan_isLocal2412, 8, !dbg !1766
  %cusan_dynOff2414 = add i64 %cusan_dynOff2413, 41, !dbg !1766
  %cusan_ptrEpoch2415 = lshr i64 %cusan_ptrInt2407, 54, !dbg !1766
  %cusan_ptrEpochCast2416 = trunc i64 %cusan_ptrEpoch2415 to i8, !dbg !1766
  %cusan_isEpochInvalid2417 = icmp ugt i8 %cusan_ptrEpochCast2416, %cusan_epochRem, !dbg !1766
  %cusan_isLocali12418 = trunc i64 %cusan_isLocal2412 to i1, !dbg !1766
  %cusan_isEpochInvalidOrPtr2419 = and i1 %cusan_isEpochInvalid2417, %cusan_isLocali12418, !dbg !1766
  %cusan_tagPart2420 = lshr i64 %cusan_ptrInt2407, %cusan_dynOff2414, !dbg !1766
  %cusan_tag2421 = and i64 %cusan_tagPart2420, 63, !dbg !1766
  %cusan_alignMask2422 = shl i64 8, %cusan_tag2421, !dbg !1766
  %cusan_alignMask2423 = sub i64 %cusan_alignMask2422, 1, !dbg !1766
  %cusan_alignMask2424 = xor i64 %cusan_alignMask2423, -1, !dbg !1766
  %cusan_alignedPtrInt2425 = and i64 %cusan_rawPtrInt2409, %cusan_alignMask2424, !dbg !1766
  %cusan_alignedPtr2426 = inttoptr i64 %cusan_alignedPtrInt2425 to ptr, !dbg !1766
  %cusan_exactSize2427 = load i64, ptr %cusan_alignedPtr2426, align 8, !dbg !1766
  %cusan_bound2428 = add i64 %cusan_rawPtrInt2409, 4, !dbg !1766
  %cusan_sizeBound2429 = add i64 %cusan_alignedPtrInt2425, %cusan_exactSize2427, !dbg !1766
  %cusan_isInvalid2430 = icmp ugt i64 %cusan_bound2428, %cusan_sizeBound2429, !dbg !1766
  %cusan_accessOff2431 = sub i64 %cusan_rawPtrInt2409, %cusan_alignedPtrInt2425, !dbg !1766
  %cusan_isInvalidLeft2432 = icmp slt i64 %cusan_accessOff2431, 8, !dbg !1766
  %cusan_isInvalid2433 = or i1 %cusan_isInvalid2430, %cusan_isInvalidLeft2432, !dbg !1766
  %cusan_isInvalidFinal2434 = or i1 %cusan_isInvalid2433, %cusan_isInvalidPtr2408, !dbg !1766
  %cusan_isInvalidOrEpoch2435 = or i1 %cusan_isInvalidFinal2434, %cusan_isEpochInvalidOrPtr2419, !dbg !1766
  br i1 %cusan_isInvalidOrEpoch2435, label %cusan_warn2436, label %mem.cont2437, !dbg !1766, !prof !1618

mem.cont2437:                                     ; preds = %cusan_warn2436, %mem.cont2406
  %185 = load i32, ptr %cusan_rawPtr2410, align 4, !dbg !1766, !origUse0 !1687, !cusan_instrumented !1604
  %186 = sext i32 %185 to i64, !dbg !1765
  %187 = getelementptr inbounds double, ptr %184, i64 %186, !dbg !1765
  %cusan_origPtrInt413 = ptrtoint ptr %184 to i64, !dbg !1765
  %cusan_gepPtrInt414 = ptrtoint ptr %187 to i64, !dbg !1765
  %cusan_isLocalShifted415 = lshr i64 %cusan_origPtrInt413, 48, !dbg !1765
  %cusan_isLocal416 = and i64 %cusan_isLocalShifted415, 1, !dbg !1765
  %cusan_dynOff417 = mul i64 %cusan_isLocal416, 8, !dbg !1765
  %cusan_dynOff418 = add i64 %cusan_dynOff417, 41, !dbg !1765
  %cusan_tagPart419 = lshr i64 %cusan_origPtrInt413, %cusan_dynOff418, !dbg !1765
  %cusan_tag420 = and i64 %cusan_tagPart419, 63, !dbg !1765
  %cusan_shiftBaseSize421 = add i64 %cusan_tag420, 3, !dbg !1765
  %cusan_leastBits422 = xor i64 %cusan_origPtrInt413, %cusan_gepPtrInt414, !dbg !1765
  %cusan_isInvalid423 = lshr i64 %cusan_leastBits422, %cusan_shiftBaseSize421, !dbg !1765
  %cusan_isInvalidCmp424 = icmp ugt i64 %cusan_isInvalid423, 0, !dbg !1765
  %cusan_isInvalidZExt425 = zext i1 %cusan_isInvalidCmp424 to i64, !dbg !1765
  %cusan_isInvalidShifted426 = shl i64 %cusan_isInvalidZExt425, 63, !dbg !1765
  %cusan_newGEPInt427 = or i64 %cusan_gepPtrInt414, %cusan_isInvalidShifted426, !dbg !1765
  %cusan_newGEP428 = inttoptr i64 %cusan_newGEPInt427 to ptr, !dbg !1765
  %cusan_ptrInt2438 = ptrtoint ptr %cusan_newGEP428 to i64, !dbg !1765
  %cusan_isInvalidPtr2439 = icmp uge i64 %cusan_ptrInt2438, -9223372036854775808, !dbg !1765
  %cusan_rawPtrInt2440 = and i64 %cusan_ptrInt2438, -1152640029630136321, !dbg !1765
  %cusan_rawPtr2441 = inttoptr i64 %cusan_rawPtrInt2440 to ptr, !dbg !1765
  %cusan_isLocalShifted2442 = lshr i64 %cusan_ptrInt2438, 48, !dbg !1765
  %cusan_isLocal2443 = and i64 %cusan_isLocalShifted2442, 1, !dbg !1765
  %cusan_dynOff2444 = mul i64 %cusan_isLocal2443, 8, !dbg !1765
  %cusan_dynOff2445 = add i64 %cusan_dynOff2444, 41, !dbg !1765
  %cusan_ptrEpoch2446 = lshr i64 %cusan_ptrInt2438, 54, !dbg !1765
  %cusan_ptrEpochCast2447 = trunc i64 %cusan_ptrEpoch2446 to i8, !dbg !1765
  %cusan_isEpochInvalid2448 = icmp ugt i8 %cusan_ptrEpochCast2447, %cusan_epochRem, !dbg !1765
  %cusan_isLocali12449 = trunc i64 %cusan_isLocal2443 to i1, !dbg !1765
  %cusan_isEpochInvalidOrPtr2450 = and i1 %cusan_isEpochInvalid2448, %cusan_isLocali12449, !dbg !1765
  %cusan_tagPart2451 = lshr i64 %cusan_ptrInt2438, %cusan_dynOff2445, !dbg !1765
  %cusan_tag2452 = and i64 %cusan_tagPart2451, 63, !dbg !1765
  %cusan_alignMask2453 = shl i64 8, %cusan_tag2452, !dbg !1765
  %cusan_alignMask2454 = sub i64 %cusan_alignMask2453, 1, !dbg !1765
  %cusan_alignMask2455 = xor i64 %cusan_alignMask2454, -1, !dbg !1765
  %cusan_alignedPtrInt2456 = and i64 %cusan_rawPtrInt2440, %cusan_alignMask2455, !dbg !1765
  %cusan_alignedPtr2457 = inttoptr i64 %cusan_alignedPtrInt2456 to ptr, !dbg !1765
  %cusan_exactSize2458 = load i64, ptr %cusan_alignedPtr2457, align 8, !dbg !1765
  %cusan_bound2459 = add i64 %cusan_rawPtrInt2440, 8, !dbg !1765
  %cusan_sizeBound2460 = add i64 %cusan_alignedPtrInt2456, %cusan_exactSize2458, !dbg !1765
  %cusan_isInvalid2461 = icmp ugt i64 %cusan_bound2459, %cusan_sizeBound2460, !dbg !1765
  %cusan_accessOff2462 = sub i64 %cusan_rawPtrInt2440, %cusan_alignedPtrInt2456, !dbg !1765
  %cusan_isInvalidLeft2463 = icmp slt i64 %cusan_accessOff2462, 8, !dbg !1765
  %cusan_isInvalid2464 = or i1 %cusan_isInvalid2461, %cusan_isInvalidLeft2463, !dbg !1765
  %cusan_isInvalidFinal2465 = or i1 %cusan_isInvalid2464, %cusan_isInvalidPtr2439, !dbg !1765
  %cusan_isInvalidOrEpoch2466 = or i1 %cusan_isInvalidFinal2465, %cusan_isEpochInvalidOrPtr2450, !dbg !1765
  br i1 %cusan_isInvalidOrEpoch2466, label %cusan_warn2467, label %mem.cont2468, !dbg !1765, !prof !1618

mem.cont2468:                                     ; preds = %cusan_warn2467, %mem.cont2437
  %188 = load double, ptr %cusan_rawPtr2441, align 8, !dbg !1765, !cusan_instrumented !1604
  %189 = fadd contract double %183, %188, !dbg !1767
  %190 = call contract noundef double @_Z12hard_sigmoidd(double noundef %189) #8, !dbg !1768
  %cusan_ptrInt2469 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr147 to i64, !dbg !1769
  %cusan_isInvalidPtr2470 = icmp uge i64 %cusan_ptrInt2469, -9223372036854775808, !dbg !1769
  %cusan_rawPtrInt2471 = and i64 %cusan_ptrInt2469, -1152640029630136321, !dbg !1769
  %cusan_rawPtr2472 = inttoptr i64 %cusan_rawPtrInt2471 to ptr, !dbg !1769
  %cusan_isLocalShifted2473 = lshr i64 %cusan_ptrInt2469, 48, !dbg !1769
  %cusan_isLocal2474 = and i64 %cusan_isLocalShifted2473, 1, !dbg !1769
  %cusan_dynOff2475 = mul i64 %cusan_isLocal2474, 8, !dbg !1769
  %cusan_dynOff2476 = add i64 %cusan_dynOff2475, 41, !dbg !1769
  %cusan_ptrEpoch2477 = lshr i64 %cusan_ptrInt2469, 54, !dbg !1769
  %cusan_ptrEpochCast2478 = trunc i64 %cusan_ptrEpoch2477 to i8, !dbg !1769
  %cusan_isEpochInvalid2479 = icmp ugt i8 %cusan_ptrEpochCast2478, %cusan_epochRem, !dbg !1769
  %cusan_isLocali12480 = trunc i64 %cusan_isLocal2474 to i1, !dbg !1769
  %cusan_isEpochInvalidOrPtr2481 = and i1 %cusan_isEpochInvalid2479, %cusan_isLocali12480, !dbg !1769
  %cusan_tagPart2482 = lshr i64 %cusan_ptrInt2469, %cusan_dynOff2476, !dbg !1769
  %cusan_tag2483 = and i64 %cusan_tagPart2482, 63, !dbg !1769
  %cusan_alignMask2484 = shl i64 8, %cusan_tag2483, !dbg !1769
  %cusan_alignMask2485 = sub i64 %cusan_alignMask2484, 1, !dbg !1769
  %cusan_alignMask2486 = xor i64 %cusan_alignMask2485, -1, !dbg !1769
  %cusan_alignedPtrInt2487 = and i64 %cusan_rawPtrInt2471, %cusan_alignMask2486, !dbg !1769
  %cusan_alignedPtr2488 = inttoptr i64 %cusan_alignedPtrInt2487 to ptr, !dbg !1769
  %cusan_exactSize2489 = load i64, ptr %cusan_alignedPtr2488, align 8, !dbg !1769
  %cusan_bound2490 = add i64 %cusan_rawPtrInt2471, 8, !dbg !1769
  %cusan_sizeBound2491 = add i64 %cusan_alignedPtrInt2487, %cusan_exactSize2489, !dbg !1769
  %cusan_isInvalid2492 = icmp ugt i64 %cusan_bound2490, %cusan_sizeBound2491, !dbg !1769
  %cusan_accessOff2493 = sub i64 %cusan_rawPtrInt2471, %cusan_alignedPtrInt2487, !dbg !1769
  %cusan_isInvalidLeft2494 = icmp slt i64 %cusan_accessOff2493, 8, !dbg !1769
  %cusan_isInvalid2495 = or i1 %cusan_isInvalid2492, %cusan_isInvalidLeft2494, !dbg !1769
  %cusan_isInvalidFinal2496 = or i1 %cusan_isInvalid2495, %cusan_isInvalidPtr2470, !dbg !1769
  %cusan_isInvalidOrEpoch2497 = or i1 %cusan_isInvalidFinal2496, %cusan_isEpochInvalidOrPtr2481, !dbg !1769
  br i1 %cusan_isInvalidOrEpoch2497, label %cusan_warn2498, label %mem.cont2499, !dbg !1769, !prof !1618

mem.cont2499:                                     ; preds = %cusan_warn2498, %mem.cont2468
  store double %190, ptr %cusan_rawPtr2472, align 8, !dbg !1769, !origUse1 !1770, !cusan_instrumented !1604
  %cusan_ptrInt2500 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr129 to i64, !dbg !1771
  %cusan_isInvalidPtr2501 = icmp uge i64 %cusan_ptrInt2500, -9223372036854775808, !dbg !1771
  %cusan_rawPtrInt2502 = and i64 %cusan_ptrInt2500, -1152640029630136321, !dbg !1771
  %cusan_rawPtr2503 = inttoptr i64 %cusan_rawPtrInt2502 to ptr, !dbg !1771
  %cusan_isLocalShifted2504 = lshr i64 %cusan_ptrInt2500, 48, !dbg !1771
  %cusan_isLocal2505 = and i64 %cusan_isLocalShifted2504, 1, !dbg !1771
  %cusan_dynOff2506 = mul i64 %cusan_isLocal2505, 8, !dbg !1771
  %cusan_dynOff2507 = add i64 %cusan_dynOff2506, 41, !dbg !1771
  %cusan_ptrEpoch2508 = lshr i64 %cusan_ptrInt2500, 54, !dbg !1771
  %cusan_ptrEpochCast2509 = trunc i64 %cusan_ptrEpoch2508 to i8, !dbg !1771
  %cusan_isEpochInvalid2510 = icmp ugt i8 %cusan_ptrEpochCast2509, %cusan_epochRem, !dbg !1771
  %cusan_isLocali12511 = trunc i64 %cusan_isLocal2505 to i1, !dbg !1771
  %cusan_isEpochInvalidOrPtr2512 = and i1 %cusan_isEpochInvalid2510, %cusan_isLocali12511, !dbg !1771
  %cusan_tagPart2513 = lshr i64 %cusan_ptrInt2500, %cusan_dynOff2507, !dbg !1771
  %cusan_tag2514 = and i64 %cusan_tagPart2513, 63, !dbg !1771
  %cusan_alignMask2515 = shl i64 8, %cusan_tag2514, !dbg !1771
  %cusan_alignMask2516 = sub i64 %cusan_alignMask2515, 1, !dbg !1771
  %cusan_alignMask2517 = xor i64 %cusan_alignMask2516, -1, !dbg !1771
  %cusan_alignedPtrInt2518 = and i64 %cusan_rawPtrInt2502, %cusan_alignMask2517, !dbg !1771
  %cusan_alignedPtr2519 = inttoptr i64 %cusan_alignedPtrInt2518 to ptr, !dbg !1771
  %cusan_exactSize2520 = load i64, ptr %cusan_alignedPtr2519, align 8, !dbg !1771
  %cusan_bound2521 = add i64 %cusan_rawPtrInt2502, 8, !dbg !1771
  %cusan_sizeBound2522 = add i64 %cusan_alignedPtrInt2518, %cusan_exactSize2520, !dbg !1771
  %cusan_isInvalid2523 = icmp ugt i64 %cusan_bound2521, %cusan_sizeBound2522, !dbg !1771
  %cusan_accessOff2524 = sub i64 %cusan_rawPtrInt2502, %cusan_alignedPtrInt2518, !dbg !1771
  %cusan_isInvalidLeft2525 = icmp slt i64 %cusan_accessOff2524, 8, !dbg !1771
  %cusan_isInvalid2526 = or i1 %cusan_isInvalid2523, %cusan_isInvalidLeft2525, !dbg !1771
  %cusan_isInvalidFinal2527 = or i1 %cusan_isInvalid2526, %cusan_isInvalidPtr2501, !dbg !1771
  %cusan_isInvalidOrEpoch2528 = or i1 %cusan_isInvalidFinal2527, %cusan_isEpochInvalidOrPtr2512, !dbg !1771
  br i1 %cusan_isInvalidOrEpoch2528, label %cusan_warn2529, label %mem.cont2530, !dbg !1771, !prof !1618

mem.cont2530:                                     ; preds = %cusan_warn2529, %mem.cont2499
  %191 = load double, ptr %cusan_rawPtr2503, align 8, !dbg !1771, !origUse0 !1740, !cusan_instrumented !1604
  %cusan_ptrInt2531 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr135 to i64, !dbg !1772
  %cusan_isInvalidPtr2532 = icmp uge i64 %cusan_ptrInt2531, -9223372036854775808, !dbg !1772
  %cusan_rawPtrInt2533 = and i64 %cusan_ptrInt2531, -1152640029630136321, !dbg !1772
  %cusan_rawPtr2534 = inttoptr i64 %cusan_rawPtrInt2533 to ptr, !dbg !1772
  %cusan_isLocalShifted2535 = lshr i64 %cusan_ptrInt2531, 48, !dbg !1772
  %cusan_isLocal2536 = and i64 %cusan_isLocalShifted2535, 1, !dbg !1772
  %cusan_dynOff2537 = mul i64 %cusan_isLocal2536, 8, !dbg !1772
  %cusan_dynOff2538 = add i64 %cusan_dynOff2537, 41, !dbg !1772
  %cusan_ptrEpoch2539 = lshr i64 %cusan_ptrInt2531, 54, !dbg !1772
  %cusan_ptrEpochCast2540 = trunc i64 %cusan_ptrEpoch2539 to i8, !dbg !1772
  %cusan_isEpochInvalid2541 = icmp ugt i8 %cusan_ptrEpochCast2540, %cusan_epochRem, !dbg !1772
  %cusan_isLocali12542 = trunc i64 %cusan_isLocal2536 to i1, !dbg !1772
  %cusan_isEpochInvalidOrPtr2543 = and i1 %cusan_isEpochInvalid2541, %cusan_isLocali12542, !dbg !1772
  %cusan_tagPart2544 = lshr i64 %cusan_ptrInt2531, %cusan_dynOff2538, !dbg !1772
  %cusan_tag2545 = and i64 %cusan_tagPart2544, 63, !dbg !1772
  %cusan_alignMask2546 = shl i64 8, %cusan_tag2545, !dbg !1772
  %cusan_alignMask2547 = sub i64 %cusan_alignMask2546, 1, !dbg !1772
  %cusan_alignMask2548 = xor i64 %cusan_alignMask2547, -1, !dbg !1772
  %cusan_alignedPtrInt2549 = and i64 %cusan_rawPtrInt2533, %cusan_alignMask2548, !dbg !1772
  %cusan_alignedPtr2550 = inttoptr i64 %cusan_alignedPtrInt2549 to ptr, !dbg !1772
  %cusan_exactSize2551 = load i64, ptr %cusan_alignedPtr2550, align 8, !dbg !1772
  %cusan_bound2552 = add i64 %cusan_rawPtrInt2533, 8, !dbg !1772
  %cusan_sizeBound2553 = add i64 %cusan_alignedPtrInt2549, %cusan_exactSize2551, !dbg !1772
  %cusan_isInvalid2554 = icmp ugt i64 %cusan_bound2552, %cusan_sizeBound2553, !dbg !1772
  %cusan_accessOff2555 = sub i64 %cusan_rawPtrInt2533, %cusan_alignedPtrInt2549, !dbg !1772
  %cusan_isInvalidLeft2556 = icmp slt i64 %cusan_accessOff2555, 8, !dbg !1772
  %cusan_isInvalid2557 = or i1 %cusan_isInvalid2554, %cusan_isInvalidLeft2556, !dbg !1772
  %cusan_isInvalidFinal2558 = or i1 %cusan_isInvalid2557, %cusan_isInvalidPtr2532, !dbg !1772
  %cusan_isInvalidOrEpoch2559 = or i1 %cusan_isInvalidFinal2558, %cusan_isEpochInvalidOrPtr2543, !dbg !1772
  br i1 %cusan_isInvalidOrEpoch2559, label %cusan_warn2560, label %mem.cont2561, !dbg !1772, !prof !1618

mem.cont2561:                                     ; preds = %cusan_warn2560, %mem.cont2530
  %192 = load double, ptr %cusan_rawPtr2534, align 8, !dbg !1772, !origUse0 !1750, !cusan_instrumented !1604
  %193 = fmul contract double %191, %192, !dbg !1773
  %cusan_ptrInt2562 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr141 to i64, !dbg !1774
  %cusan_isInvalidPtr2563 = icmp uge i64 %cusan_ptrInt2562, -9223372036854775808, !dbg !1774
  %cusan_rawPtrInt2564 = and i64 %cusan_ptrInt2562, -1152640029630136321, !dbg !1774
  %cusan_rawPtr2565 = inttoptr i64 %cusan_rawPtrInt2564 to ptr, !dbg !1774
  %cusan_isLocalShifted2566 = lshr i64 %cusan_ptrInt2562, 48, !dbg !1774
  %cusan_isLocal2567 = and i64 %cusan_isLocalShifted2566, 1, !dbg !1774
  %cusan_dynOff2568 = mul i64 %cusan_isLocal2567, 8, !dbg !1774
  %cusan_dynOff2569 = add i64 %cusan_dynOff2568, 41, !dbg !1774
  %cusan_ptrEpoch2570 = lshr i64 %cusan_ptrInt2562, 54, !dbg !1774
  %cusan_ptrEpochCast2571 = trunc i64 %cusan_ptrEpoch2570 to i8, !dbg !1774
  %cusan_isEpochInvalid2572 = icmp ugt i8 %cusan_ptrEpochCast2571, %cusan_epochRem, !dbg !1774
  %cusan_isLocali12573 = trunc i64 %cusan_isLocal2567 to i1, !dbg !1774
  %cusan_isEpochInvalidOrPtr2574 = and i1 %cusan_isEpochInvalid2572, %cusan_isLocali12573, !dbg !1774
  %cusan_tagPart2575 = lshr i64 %cusan_ptrInt2562, %cusan_dynOff2569, !dbg !1774
  %cusan_tag2576 = and i64 %cusan_tagPart2575, 63, !dbg !1774
  %cusan_alignMask2577 = shl i64 8, %cusan_tag2576, !dbg !1774
  %cusan_alignMask2578 = sub i64 %cusan_alignMask2577, 1, !dbg !1774
  %cusan_alignMask2579 = xor i64 %cusan_alignMask2578, -1, !dbg !1774
  %cusan_alignedPtrInt2580 = and i64 %cusan_rawPtrInt2564, %cusan_alignMask2579, !dbg !1774
  %cusan_alignedPtr2581 = inttoptr i64 %cusan_alignedPtrInt2580 to ptr, !dbg !1774
  %cusan_exactSize2582 = load i64, ptr %cusan_alignedPtr2581, align 8, !dbg !1774
  %cusan_bound2583 = add i64 %cusan_rawPtrInt2564, 8, !dbg !1774
  %cusan_sizeBound2584 = add i64 %cusan_alignedPtrInt2580, %cusan_exactSize2582, !dbg !1774
  %cusan_isInvalid2585 = icmp ugt i64 %cusan_bound2583, %cusan_sizeBound2584, !dbg !1774
  %cusan_accessOff2586 = sub i64 %cusan_rawPtrInt2564, %cusan_alignedPtrInt2580, !dbg !1774
  %cusan_isInvalidLeft2587 = icmp slt i64 %cusan_accessOff2586, 8, !dbg !1774
  %cusan_isInvalid2588 = or i1 %cusan_isInvalid2585, %cusan_isInvalidLeft2587, !dbg !1774
  %cusan_isInvalidFinal2589 = or i1 %cusan_isInvalid2588, %cusan_isInvalidPtr2563, !dbg !1774
  %cusan_isInvalidOrEpoch2590 = or i1 %cusan_isInvalidFinal2589, %cusan_isEpochInvalidOrPtr2574, !dbg !1774
  br i1 %cusan_isInvalidOrEpoch2590, label %cusan_warn2591, label %mem.cont2592, !dbg !1774, !prof !1618

mem.cont2592:                                     ; preds = %cusan_warn2591, %mem.cont2561
  %194 = load double, ptr %cusan_rawPtr2565, align 8, !dbg !1774, !origUse0 !1760, !cusan_instrumented !1604
  %cusan_ptrInt2593 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr123 to i64, !dbg !1775
  %cusan_isInvalidPtr2594 = icmp uge i64 %cusan_ptrInt2593, -9223372036854775808, !dbg !1775
  %cusan_rawPtrInt2595 = and i64 %cusan_ptrInt2593, -1152640029630136321, !dbg !1775
  %cusan_rawPtr2596 = inttoptr i64 %cusan_rawPtrInt2595 to ptr, !dbg !1775
  %cusan_isLocalShifted2597 = lshr i64 %cusan_ptrInt2593, 48, !dbg !1775
  %cusan_isLocal2598 = and i64 %cusan_isLocalShifted2597, 1, !dbg !1775
  %cusan_dynOff2599 = mul i64 %cusan_isLocal2598, 8, !dbg !1775
  %cusan_dynOff2600 = add i64 %cusan_dynOff2599, 41, !dbg !1775
  %cusan_ptrEpoch2601 = lshr i64 %cusan_ptrInt2593, 54, !dbg !1775
  %cusan_ptrEpochCast2602 = trunc i64 %cusan_ptrEpoch2601 to i8, !dbg !1775
  %cusan_isEpochInvalid2603 = icmp ugt i8 %cusan_ptrEpochCast2602, %cusan_epochRem, !dbg !1775
  %cusan_isLocali12604 = trunc i64 %cusan_isLocal2598 to i1, !dbg !1775
  %cusan_isEpochInvalidOrPtr2605 = and i1 %cusan_isEpochInvalid2603, %cusan_isLocali12604, !dbg !1775
  %cusan_tagPart2606 = lshr i64 %cusan_ptrInt2593, %cusan_dynOff2600, !dbg !1775
  %cusan_tag2607 = and i64 %cusan_tagPart2606, 63, !dbg !1775
  %cusan_alignMask2608 = shl i64 8, %cusan_tag2607, !dbg !1775
  %cusan_alignMask2609 = sub i64 %cusan_alignMask2608, 1, !dbg !1775
  %cusan_alignMask2610 = xor i64 %cusan_alignMask2609, -1, !dbg !1775
  %cusan_alignedPtrInt2611 = and i64 %cusan_rawPtrInt2595, %cusan_alignMask2610, !dbg !1775
  %cusan_alignedPtr2612 = inttoptr i64 %cusan_alignedPtrInt2611 to ptr, !dbg !1775
  %cusan_exactSize2613 = load i64, ptr %cusan_alignedPtr2612, align 8, !dbg !1775
  %cusan_bound2614 = add i64 %cusan_rawPtrInt2595, 8, !dbg !1775
  %cusan_sizeBound2615 = add i64 %cusan_alignedPtrInt2611, %cusan_exactSize2613, !dbg !1775
  %cusan_isInvalid2616 = icmp ugt i64 %cusan_bound2614, %cusan_sizeBound2615, !dbg !1775
  %cusan_accessOff2617 = sub i64 %cusan_rawPtrInt2595, %cusan_alignedPtrInt2611, !dbg !1775
  %cusan_isInvalidLeft2618 = icmp slt i64 %cusan_accessOff2617, 8, !dbg !1775
  %cusan_isInvalid2619 = or i1 %cusan_isInvalid2616, %cusan_isInvalidLeft2618, !dbg !1775
  %cusan_isInvalidFinal2620 = or i1 %cusan_isInvalid2619, %cusan_isInvalidPtr2594, !dbg !1775
  %cusan_isInvalidOrEpoch2621 = or i1 %cusan_isInvalidFinal2620, %cusan_isEpochInvalidOrPtr2605, !dbg !1775
  br i1 %cusan_isInvalidOrEpoch2621, label %cusan_warn2622, label %mem.cont2623, !dbg !1775, !prof !1618

mem.cont2623:                                     ; preds = %cusan_warn2622, %mem.cont2592
  %195 = load double, ptr %cusan_rawPtr2596, align 8, !dbg !1775, !origUse0 !1690, !cusan_instrumented !1604
  %196 = fmul contract double %194, %195, !dbg !1776
  %197 = fadd contract double %193, %196, !dbg !1777
  %cusan_ptrInt2624 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr153 to i64, !dbg !1778
  %cusan_isInvalidPtr2625 = icmp uge i64 %cusan_ptrInt2624, -9223372036854775808, !dbg !1778
  %cusan_rawPtrInt2626 = and i64 %cusan_ptrInt2624, -1152640029630136321, !dbg !1778
  %cusan_rawPtr2627 = inttoptr i64 %cusan_rawPtrInt2626 to ptr, !dbg !1778
  %cusan_isLocalShifted2628 = lshr i64 %cusan_ptrInt2624, 48, !dbg !1778
  %cusan_isLocal2629 = and i64 %cusan_isLocalShifted2628, 1, !dbg !1778
  %cusan_dynOff2630 = mul i64 %cusan_isLocal2629, 8, !dbg !1778
  %cusan_dynOff2631 = add i64 %cusan_dynOff2630, 41, !dbg !1778
  %cusan_ptrEpoch2632 = lshr i64 %cusan_ptrInt2624, 54, !dbg !1778
  %cusan_ptrEpochCast2633 = trunc i64 %cusan_ptrEpoch2632 to i8, !dbg !1778
  %cusan_isEpochInvalid2634 = icmp ugt i8 %cusan_ptrEpochCast2633, %cusan_epochRem, !dbg !1778
  %cusan_isLocali12635 = trunc i64 %cusan_isLocal2629 to i1, !dbg !1778
  %cusan_isEpochInvalidOrPtr2636 = and i1 %cusan_isEpochInvalid2634, %cusan_isLocali12635, !dbg !1778
  %cusan_tagPart2637 = lshr i64 %cusan_ptrInt2624, %cusan_dynOff2631, !dbg !1778
  %cusan_tag2638 = and i64 %cusan_tagPart2637, 63, !dbg !1778
  %cusan_alignMask2639 = shl i64 8, %cusan_tag2638, !dbg !1778
  %cusan_alignMask2640 = sub i64 %cusan_alignMask2639, 1, !dbg !1778
  %cusan_alignMask2641 = xor i64 %cusan_alignMask2640, -1, !dbg !1778
  %cusan_alignedPtrInt2642 = and i64 %cusan_rawPtrInt2626, %cusan_alignMask2641, !dbg !1778
  %cusan_alignedPtr2643 = inttoptr i64 %cusan_alignedPtrInt2642 to ptr, !dbg !1778
  %cusan_exactSize2644 = load i64, ptr %cusan_alignedPtr2643, align 8, !dbg !1778
  %cusan_bound2645 = add i64 %cusan_rawPtrInt2626, 8, !dbg !1778
  %cusan_sizeBound2646 = add i64 %cusan_alignedPtrInt2642, %cusan_exactSize2644, !dbg !1778
  %cusan_isInvalid2647 = icmp ugt i64 %cusan_bound2645, %cusan_sizeBound2646, !dbg !1778
  %cusan_accessOff2648 = sub i64 %cusan_rawPtrInt2626, %cusan_alignedPtrInt2642, !dbg !1778
  %cusan_isInvalidLeft2649 = icmp slt i64 %cusan_accessOff2648, 8, !dbg !1778
  %cusan_isInvalid2650 = or i1 %cusan_isInvalid2647, %cusan_isInvalidLeft2649, !dbg !1778
  %cusan_isInvalidFinal2651 = or i1 %cusan_isInvalid2650, %cusan_isInvalidPtr2625, !dbg !1778
  %cusan_isInvalidOrEpoch2652 = or i1 %cusan_isInvalidFinal2651, %cusan_isEpochInvalidOrPtr2636, !dbg !1778
  br i1 %cusan_isInvalidOrEpoch2652, label %cusan_warn2653, label %mem.cont2654, !dbg !1778, !prof !1618

mem.cont2654:                                     ; preds = %cusan_warn2653, %mem.cont2623
  store double %197, ptr %cusan_rawPtr2627, align 8, !dbg !1778, !origUse1 !1779, !cusan_instrumented !1604
  %cusan_ptrInt2655 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr153 to i64, !dbg !1780
  %cusan_isInvalidPtr2656 = icmp uge i64 %cusan_ptrInt2655, -9223372036854775808, !dbg !1780
  %cusan_rawPtrInt2657 = and i64 %cusan_ptrInt2655, -1152640029630136321, !dbg !1780
  %cusan_rawPtr2658 = inttoptr i64 %cusan_rawPtrInt2657 to ptr, !dbg !1780
  %cusan_isLocalShifted2659 = lshr i64 %cusan_ptrInt2655, 48, !dbg !1780
  %cusan_isLocal2660 = and i64 %cusan_isLocalShifted2659, 1, !dbg !1780
  %cusan_dynOff2661 = mul i64 %cusan_isLocal2660, 8, !dbg !1780
  %cusan_dynOff2662 = add i64 %cusan_dynOff2661, 41, !dbg !1780
  %cusan_ptrEpoch2663 = lshr i64 %cusan_ptrInt2655, 54, !dbg !1780
  %cusan_ptrEpochCast2664 = trunc i64 %cusan_ptrEpoch2663 to i8, !dbg !1780
  %cusan_isEpochInvalid2665 = icmp ugt i8 %cusan_ptrEpochCast2664, %cusan_epochRem, !dbg !1780
  %cusan_isLocali12666 = trunc i64 %cusan_isLocal2660 to i1, !dbg !1780
  %cusan_isEpochInvalidOrPtr2667 = and i1 %cusan_isEpochInvalid2665, %cusan_isLocali12666, !dbg !1780
  %cusan_tagPart2668 = lshr i64 %cusan_ptrInt2655, %cusan_dynOff2662, !dbg !1780
  %cusan_tag2669 = and i64 %cusan_tagPart2668, 63, !dbg !1780
  %cusan_alignMask2670 = shl i64 8, %cusan_tag2669, !dbg !1780
  %cusan_alignMask2671 = sub i64 %cusan_alignMask2670, 1, !dbg !1780
  %cusan_alignMask2672 = xor i64 %cusan_alignMask2671, -1, !dbg !1780
  %cusan_alignedPtrInt2673 = and i64 %cusan_rawPtrInt2657, %cusan_alignMask2672, !dbg !1780
  %cusan_alignedPtr2674 = inttoptr i64 %cusan_alignedPtrInt2673 to ptr, !dbg !1780
  %cusan_exactSize2675 = load i64, ptr %cusan_alignedPtr2674, align 8, !dbg !1780
  %cusan_bound2676 = add i64 %cusan_rawPtrInt2657, 8, !dbg !1780
  %cusan_sizeBound2677 = add i64 %cusan_alignedPtrInt2673, %cusan_exactSize2675, !dbg !1780
  %cusan_isInvalid2678 = icmp ugt i64 %cusan_bound2676, %cusan_sizeBound2677, !dbg !1780
  %cusan_accessOff2679 = sub i64 %cusan_rawPtrInt2657, %cusan_alignedPtrInt2673, !dbg !1780
  %cusan_isInvalidLeft2680 = icmp slt i64 %cusan_accessOff2679, 8, !dbg !1780
  %cusan_isInvalid2681 = or i1 %cusan_isInvalid2678, %cusan_isInvalidLeft2680, !dbg !1780
  %cusan_isInvalidFinal2682 = or i1 %cusan_isInvalid2681, %cusan_isInvalidPtr2656, !dbg !1780
  %cusan_isInvalidOrEpoch2683 = or i1 %cusan_isInvalidFinal2682, %cusan_isEpochInvalidOrPtr2667, !dbg !1780
  br i1 %cusan_isInvalidOrEpoch2683, label %cusan_warn2684, label %mem.cont2685, !dbg !1780, !prof !1618

mem.cont2685:                                     ; preds = %cusan_warn2684, %mem.cont2654
  %198 = load double, ptr %cusan_rawPtr2658, align 8, !dbg !1780, !origUse0 !1779, !cusan_instrumented !1604
  %cusan_ptrInt2686 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr123 to i64, !dbg !1781
  %cusan_isInvalidPtr2687 = icmp uge i64 %cusan_ptrInt2686, -9223372036854775808, !dbg !1781
  %cusan_rawPtrInt2688 = and i64 %cusan_ptrInt2686, -1152640029630136321, !dbg !1781
  %cusan_rawPtr2689 = inttoptr i64 %cusan_rawPtrInt2688 to ptr, !dbg !1781
  %cusan_isLocalShifted2690 = lshr i64 %cusan_ptrInt2686, 48, !dbg !1781
  %cusan_isLocal2691 = and i64 %cusan_isLocalShifted2690, 1, !dbg !1781
  %cusan_dynOff2692 = mul i64 %cusan_isLocal2691, 8, !dbg !1781
  %cusan_dynOff2693 = add i64 %cusan_dynOff2692, 41, !dbg !1781
  %cusan_ptrEpoch2694 = lshr i64 %cusan_ptrInt2686, 54, !dbg !1781
  %cusan_ptrEpochCast2695 = trunc i64 %cusan_ptrEpoch2694 to i8, !dbg !1781
  %cusan_isEpochInvalid2696 = icmp ugt i8 %cusan_ptrEpochCast2695, %cusan_epochRem, !dbg !1781
  %cusan_isLocali12697 = trunc i64 %cusan_isLocal2691 to i1, !dbg !1781
  %cusan_isEpochInvalidOrPtr2698 = and i1 %cusan_isEpochInvalid2696, %cusan_isLocali12697, !dbg !1781
  %cusan_tagPart2699 = lshr i64 %cusan_ptrInt2686, %cusan_dynOff2693, !dbg !1781
  %cusan_tag2700 = and i64 %cusan_tagPart2699, 63, !dbg !1781
  %cusan_alignMask2701 = shl i64 8, %cusan_tag2700, !dbg !1781
  %cusan_alignMask2702 = sub i64 %cusan_alignMask2701, 1, !dbg !1781
  %cusan_alignMask2703 = xor i64 %cusan_alignMask2702, -1, !dbg !1781
  %cusan_alignedPtrInt2704 = and i64 %cusan_rawPtrInt2688, %cusan_alignMask2703, !dbg !1781
  %cusan_alignedPtr2705 = inttoptr i64 %cusan_alignedPtrInt2704 to ptr, !dbg !1781
  %cusan_exactSize2706 = load i64, ptr %cusan_alignedPtr2705, align 8, !dbg !1781
  %cusan_bound2707 = add i64 %cusan_rawPtrInt2688, 8, !dbg !1781
  %cusan_sizeBound2708 = add i64 %cusan_alignedPtrInt2704, %cusan_exactSize2706, !dbg !1781
  %cusan_isInvalid2709 = icmp ugt i64 %cusan_bound2707, %cusan_sizeBound2708, !dbg !1781
  %cusan_accessOff2710 = sub i64 %cusan_rawPtrInt2688, %cusan_alignedPtrInt2704, !dbg !1781
  %cusan_isInvalidLeft2711 = icmp slt i64 %cusan_accessOff2710, 8, !dbg !1781
  %cusan_isInvalid2712 = or i1 %cusan_isInvalid2709, %cusan_isInvalidLeft2711, !dbg !1781
  %cusan_isInvalidFinal2713 = or i1 %cusan_isInvalid2712, %cusan_isInvalidPtr2687, !dbg !1781
  %cusan_isInvalidOrEpoch2714 = or i1 %cusan_isInvalidFinal2713, %cusan_isEpochInvalidOrPtr2698, !dbg !1781
  br i1 %cusan_isInvalidOrEpoch2714, label %cusan_warn2715, label %mem.cont2716, !dbg !1781, !prof !1618

mem.cont2716:                                     ; preds = %cusan_warn2715, %mem.cont2685
  store double %198, ptr %cusan_rawPtr2689, align 8, !dbg !1781, !origUse1 !1690, !cusan_instrumented !1604
  %cusan_ptrInt2717 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr147 to i64, !dbg !1782
  %cusan_isInvalidPtr2718 = icmp uge i64 %cusan_ptrInt2717, -9223372036854775808, !dbg !1782
  %cusan_rawPtrInt2719 = and i64 %cusan_ptrInt2717, -1152640029630136321, !dbg !1782
  %cusan_rawPtr2720 = inttoptr i64 %cusan_rawPtrInt2719 to ptr, !dbg !1782
  %cusan_isLocalShifted2721 = lshr i64 %cusan_ptrInt2717, 48, !dbg !1782
  %cusan_isLocal2722 = and i64 %cusan_isLocalShifted2721, 1, !dbg !1782
  %cusan_dynOff2723 = mul i64 %cusan_isLocal2722, 8, !dbg !1782
  %cusan_dynOff2724 = add i64 %cusan_dynOff2723, 41, !dbg !1782
  %cusan_ptrEpoch2725 = lshr i64 %cusan_ptrInt2717, 54, !dbg !1782
  %cusan_ptrEpochCast2726 = trunc i64 %cusan_ptrEpoch2725 to i8, !dbg !1782
  %cusan_isEpochInvalid2727 = icmp ugt i8 %cusan_ptrEpochCast2726, %cusan_epochRem, !dbg !1782
  %cusan_isLocali12728 = trunc i64 %cusan_isLocal2722 to i1, !dbg !1782
  %cusan_isEpochInvalidOrPtr2729 = and i1 %cusan_isEpochInvalid2727, %cusan_isLocali12728, !dbg !1782
  %cusan_tagPart2730 = lshr i64 %cusan_ptrInt2717, %cusan_dynOff2724, !dbg !1782
  %cusan_tag2731 = and i64 %cusan_tagPart2730, 63, !dbg !1782
  %cusan_alignMask2732 = shl i64 8, %cusan_tag2731, !dbg !1782
  %cusan_alignMask2733 = sub i64 %cusan_alignMask2732, 1, !dbg !1782
  %cusan_alignMask2734 = xor i64 %cusan_alignMask2733, -1, !dbg !1782
  %cusan_alignedPtrInt2735 = and i64 %cusan_rawPtrInt2719, %cusan_alignMask2734, !dbg !1782
  %cusan_alignedPtr2736 = inttoptr i64 %cusan_alignedPtrInt2735 to ptr, !dbg !1782
  %cusan_exactSize2737 = load i64, ptr %cusan_alignedPtr2736, align 8, !dbg !1782
  %cusan_bound2738 = add i64 %cusan_rawPtrInt2719, 8, !dbg !1782
  %cusan_sizeBound2739 = add i64 %cusan_alignedPtrInt2735, %cusan_exactSize2737, !dbg !1782
  %cusan_isInvalid2740 = icmp ugt i64 %cusan_bound2738, %cusan_sizeBound2739, !dbg !1782
  %cusan_accessOff2741 = sub i64 %cusan_rawPtrInt2719, %cusan_alignedPtrInt2735, !dbg !1782
  %cusan_isInvalidLeft2742 = icmp slt i64 %cusan_accessOff2741, 8, !dbg !1782
  %cusan_isInvalid2743 = or i1 %cusan_isInvalid2740, %cusan_isInvalidLeft2742, !dbg !1782
  %cusan_isInvalidFinal2744 = or i1 %cusan_isInvalid2743, %cusan_isInvalidPtr2718, !dbg !1782
  %cusan_isInvalidOrEpoch2745 = or i1 %cusan_isInvalidFinal2744, %cusan_isEpochInvalidOrPtr2729, !dbg !1782
  br i1 %cusan_isInvalidOrEpoch2745, label %cusan_warn2746, label %mem.cont2747, !dbg !1782, !prof !1618

mem.cont2747:                                     ; preds = %cusan_warn2746, %mem.cont2716
  %199 = load double, ptr %cusan_rawPtr2720, align 8, !dbg !1782, !origUse0 !1770, !cusan_instrumented !1604
  %cusan_ptrInt2748 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr153 to i64, !dbg !1783
  %cusan_isInvalidPtr2749 = icmp uge i64 %cusan_ptrInt2748, -9223372036854775808, !dbg !1783
  %cusan_rawPtrInt2750 = and i64 %cusan_ptrInt2748, -1152640029630136321, !dbg !1783
  %cusan_rawPtr2751 = inttoptr i64 %cusan_rawPtrInt2750 to ptr, !dbg !1783
  %cusan_isLocalShifted2752 = lshr i64 %cusan_ptrInt2748, 48, !dbg !1783
  %cusan_isLocal2753 = and i64 %cusan_isLocalShifted2752, 1, !dbg !1783
  %cusan_dynOff2754 = mul i64 %cusan_isLocal2753, 8, !dbg !1783
  %cusan_dynOff2755 = add i64 %cusan_dynOff2754, 41, !dbg !1783
  %cusan_ptrEpoch2756 = lshr i64 %cusan_ptrInt2748, 54, !dbg !1783
  %cusan_ptrEpochCast2757 = trunc i64 %cusan_ptrEpoch2756 to i8, !dbg !1783
  %cusan_isEpochInvalid2758 = icmp ugt i8 %cusan_ptrEpochCast2757, %cusan_epochRem, !dbg !1783
  %cusan_isLocali12759 = trunc i64 %cusan_isLocal2753 to i1, !dbg !1783
  %cusan_isEpochInvalidOrPtr2760 = and i1 %cusan_isEpochInvalid2758, %cusan_isLocali12759, !dbg !1783
  %cusan_tagPart2761 = lshr i64 %cusan_ptrInt2748, %cusan_dynOff2755, !dbg !1783
  %cusan_tag2762 = and i64 %cusan_tagPart2761, 63, !dbg !1783
  %cusan_alignMask2763 = shl i64 8, %cusan_tag2762, !dbg !1783
  %cusan_alignMask2764 = sub i64 %cusan_alignMask2763, 1, !dbg !1783
  %cusan_alignMask2765 = xor i64 %cusan_alignMask2764, -1, !dbg !1783
  %cusan_alignedPtrInt2766 = and i64 %cusan_rawPtrInt2750, %cusan_alignMask2765, !dbg !1783
  %cusan_alignedPtr2767 = inttoptr i64 %cusan_alignedPtrInt2766 to ptr, !dbg !1783
  %cusan_exactSize2768 = load i64, ptr %cusan_alignedPtr2767, align 8, !dbg !1783
  %cusan_bound2769 = add i64 %cusan_rawPtrInt2750, 8, !dbg !1783
  %cusan_sizeBound2770 = add i64 %cusan_alignedPtrInt2766, %cusan_exactSize2768, !dbg !1783
  %cusan_isInvalid2771 = icmp ugt i64 %cusan_bound2769, %cusan_sizeBound2770, !dbg !1783
  %cusan_accessOff2772 = sub i64 %cusan_rawPtrInt2750, %cusan_alignedPtrInt2766, !dbg !1783
  %cusan_isInvalidLeft2773 = icmp slt i64 %cusan_accessOff2772, 8, !dbg !1783
  %cusan_isInvalid2774 = or i1 %cusan_isInvalid2771, %cusan_isInvalidLeft2773, !dbg !1783
  %cusan_isInvalidFinal2775 = or i1 %cusan_isInvalid2774, %cusan_isInvalidPtr2749, !dbg !1783
  %cusan_isInvalidOrEpoch2776 = or i1 %cusan_isInvalidFinal2775, %cusan_isEpochInvalidOrPtr2760, !dbg !1783
  br i1 %cusan_isInvalidOrEpoch2776, label %cusan_warn2777, label %mem.cont2778, !dbg !1783, !prof !1618

mem.cont2778:                                     ; preds = %cusan_warn2777, %mem.cont2747
  %200 = load double, ptr %cusan_rawPtr2751, align 8, !dbg !1783, !origUse0 !1779, !cusan_instrumented !1604
  %cusan_ptrInt2779 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr9 to i64
  %cusan_isInvalidPtr2780 = icmp uge i64 %cusan_ptrInt2779, -9223372036854775808
  %cusan_rawPtrInt2781 = and i64 %cusan_ptrInt2779, -1152640029630136321
  %cusan_rawPtr2782 = inttoptr i64 %cusan_rawPtrInt2781 to ptr
  %cusan_isLocalShifted2783 = lshr i64 %cusan_ptrInt2779, 48
  %cusan_isLocal2784 = and i64 %cusan_isLocalShifted2783, 1
  %cusan_dynOff2785 = mul i64 %cusan_isLocal2784, 8
  %cusan_dynOff2786 = add i64 %cusan_dynOff2785, 41
  %cusan_ptrEpoch2787 = lshr i64 %cusan_ptrInt2779, 54
  %cusan_ptrEpochCast2788 = trunc i64 %cusan_ptrEpoch2787 to i8
  %cusan_isEpochInvalid2789 = icmp ugt i8 %cusan_ptrEpochCast2788, %cusan_epochRem
  %cusan_isLocali12790 = trunc i64 %cusan_isLocal2784 to i1
  %cusan_isEpochInvalidOrPtr2791 = and i1 %cusan_isEpochInvalid2789, %cusan_isLocali12790
  %cusan_tagPart2792 = lshr i64 %cusan_ptrInt2779, %cusan_dynOff2786
  %cusan_tag2793 = and i64 %cusan_tagPart2792, 63
  %cusan_alignMask2794 = shl i64 8, %cusan_tag2793
  %cusan_alignMask2795 = sub i64 %cusan_alignMask2794, 1
  %cusan_alignMask2796 = xor i64 %cusan_alignMask2795, -1
  %cusan_alignedPtrInt2797 = and i64 %cusan_rawPtrInt2781, %cusan_alignMask2796
  %cusan_alignedPtr2798 = inttoptr i64 %cusan_alignedPtrInt2797 to ptr
  %cusan_exactSize2799 = load i64, ptr %cusan_alignedPtr2798, align 8
  %cusan_bound2800 = add i64 %cusan_rawPtrInt2781, 8
  %cusan_sizeBound2801 = add i64 %cusan_alignedPtrInt2797, %cusan_exactSize2799
  %cusan_isInvalid2802 = icmp ugt i64 %cusan_bound2800, %cusan_sizeBound2801
  %cusan_accessOff2803 = sub i64 %cusan_rawPtrInt2781, %cusan_alignedPtrInt2797
  %cusan_isInvalidLeft2804 = icmp slt i64 %cusan_accessOff2803, 8
  %cusan_isInvalid2805 = or i1 %cusan_isInvalid2802, %cusan_isInvalidLeft2804
  %cusan_isInvalidFinal2806 = or i1 %cusan_isInvalid2805, %cusan_isInvalidPtr2780
  %cusan_isInvalidOrEpoch2807 = or i1 %cusan_isInvalidFinal2806, %cusan_isEpochInvalidOrPtr2791
  br i1 %cusan_isInvalidOrEpoch2807, label %cusan_warn2808, label %mem.cont2809, !prof !1618

mem.cont2809:                                     ; preds = %cusan_warn2808, %mem.cont2778
  store double %200, ptr %cusan_rawPtr2782, align 8, !origUse1 !1784, !cusan_instrumented !1604
    #dbg_declare(ptr %29, !1733, !DIExpression(), !1785)
  %cusan_ptrInt2810 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr9 to i64, !dbg !1787
  %cusan_isInvalidPtr2811 = icmp uge i64 %cusan_ptrInt2810, -9223372036854775808, !dbg !1787
  %cusan_rawPtrInt2812 = and i64 %cusan_ptrInt2810, -1152640029630136321, !dbg !1787
  %cusan_rawPtr2813 = inttoptr i64 %cusan_rawPtrInt2812 to ptr, !dbg !1787
  %cusan_isLocalShifted2814 = lshr i64 %cusan_ptrInt2810, 48, !dbg !1787
  %cusan_isLocal2815 = and i64 %cusan_isLocalShifted2814, 1, !dbg !1787
  %cusan_dynOff2816 = mul i64 %cusan_isLocal2815, 8, !dbg !1787
  %cusan_dynOff2817 = add i64 %cusan_dynOff2816, 41, !dbg !1787
  %cusan_ptrEpoch2818 = lshr i64 %cusan_ptrInt2810, 54, !dbg !1787
  %cusan_ptrEpochCast2819 = trunc i64 %cusan_ptrEpoch2818 to i8, !dbg !1787
  %cusan_isEpochInvalid2820 = icmp ugt i8 %cusan_ptrEpochCast2819, %cusan_epochRem, !dbg !1787
  %cusan_isLocali12821 = trunc i64 %cusan_isLocal2815 to i1, !dbg !1787
  %cusan_isEpochInvalidOrPtr2822 = and i1 %cusan_isEpochInvalid2820, %cusan_isLocali12821, !dbg !1787
  %cusan_tagPart2823 = lshr i64 %cusan_ptrInt2810, %cusan_dynOff2817, !dbg !1787
  %cusan_tag2824 = and i64 %cusan_tagPart2823, 63, !dbg !1787
  %cusan_alignMask2825 = shl i64 8, %cusan_tag2824, !dbg !1787
  %cusan_alignMask2826 = sub i64 %cusan_alignMask2825, 1, !dbg !1787
  %cusan_alignMask2827 = xor i64 %cusan_alignMask2826, -1, !dbg !1787
  %cusan_alignedPtrInt2828 = and i64 %cusan_rawPtrInt2812, %cusan_alignMask2827, !dbg !1787
  %cusan_alignedPtr2829 = inttoptr i64 %cusan_alignedPtrInt2828 to ptr, !dbg !1787
  %cusan_exactSize2830 = load i64, ptr %cusan_alignedPtr2829, align 8, !dbg !1787
  %cusan_bound2831 = add i64 %cusan_rawPtrInt2812, 8, !dbg !1787
  %cusan_sizeBound2832 = add i64 %cusan_alignedPtrInt2828, %cusan_exactSize2830, !dbg !1787
  %cusan_isInvalid2833 = icmp ugt i64 %cusan_bound2831, %cusan_sizeBound2832, !dbg !1787
  %cusan_accessOff2834 = sub i64 %cusan_rawPtrInt2812, %cusan_alignedPtrInt2828, !dbg !1787
  %cusan_isInvalidLeft2835 = icmp slt i64 %cusan_accessOff2834, 8, !dbg !1787
  %cusan_isInvalid2836 = or i1 %cusan_isInvalid2833, %cusan_isInvalidLeft2835, !dbg !1787
  %cusan_isInvalidFinal2837 = or i1 %cusan_isInvalid2836, %cusan_isInvalidPtr2811, !dbg !1787
  %cusan_isInvalidOrEpoch2838 = or i1 %cusan_isInvalidFinal2837, %cusan_isEpochInvalidOrPtr2822, !dbg !1787
  br i1 %cusan_isInvalidOrEpoch2838, label %cusan_warn2839, label %mem.cont2840, !dbg !1787, !prof !1618

mem.cont2840:                                     ; preds = %cusan_warn2839, %mem.cont2809
  %201 = load double, ptr %cusan_rawPtr2813, align 8, !dbg !1787, !origUse0 !1784, !cusan_instrumented !1604
  %202 = call i32 @llvm.nvvm.d2i.hi(double %201) #7, !dbg !1788
  %203 = and i32 %202, 2147483647, !dbg !1788
  %204 = call i32 @llvm.nvvm.d2i.lo(double %201) #7, !dbg !1788
  %205 = call double @llvm.nvvm.lohi.i2d(i32 %204, i32 %203) #7, !dbg !1788
  %206 = fcmp oge double %205, 0x3FE4F92224DD2F1A, !dbg !1788
  br i1 %206, label %207, label %249, !dbg !1788

207:                                              ; preds = %mem.cont2840
  %208 = fmul double 2.000000e+00, %205, !dbg !1788
  %209 = fptrunc double %208 to float, !dbg !1788
  %210 = fmul float %209, 0x3FF7154760000000, !dbg !1788
  %211 = call float @llvm.nvvm.round.f(float %210) #7, !dbg !1788
  %212 = fpext float %211 to double, !dbg !1788
  %213 = fsub double -0.000000e+00, %212, !dbg !1788
  %214 = call double @llvm.nvvm.fma.rn.d(double %213, double 0x3FE62E42FEFA39EF, double %208) #7, !dbg !1788
  %215 = call double @llvm.nvvm.fma.rn.d(double 0x3E5AE904A4741B81, double %214, double 0x3E928A27F89B6999) #7, !dbg !1788
  %216 = call double @llvm.nvvm.fma.rn.d(double %215, double %214, double 0x3EC71DE715FF7E07) #7, !dbg !1788
  %217 = call double @llvm.nvvm.fma.rn.d(double %216, double %214, double 0x3EFA019A6B0AC45A) #7, !dbg !1788
  %218 = call double @llvm.nvvm.fma.rn.d(double %217, double %214, double 0x3F2A01A017EED94F) #7, !dbg !1788
  %219 = call double @llvm.nvvm.fma.rn.d(double %218, double %214, double 0x3F56C16C17F2A71B) #7, !dbg !1788
  %220 = call double @llvm.nvvm.fma.rn.d(double %219, double %214, double 0x3F811111111173C4) #7, !dbg !1788
  %221 = call double @llvm.nvvm.fma.rn.d(double %220, double %214, double 0x3FA555555555211A) #7, !dbg !1788
  %222 = call double @llvm.nvvm.fma.rn.d(double %221, double %214, double 0x3FC5555555555540) #7, !dbg !1788
  %223 = call double @llvm.nvvm.fma.rn.d(double %222, double %214, double 0x3FE0000000000005) #7, !dbg !1788
  %224 = fmul double %223, %214, !dbg !1788
  %225 = call double @llvm.nvvm.fma.rn.d(double %224, double %214, double %214) #7, !dbg !1788
  %226 = call float @llvm.nvvm.ex2.approx.ftz.f(float %211) #7, !dbg !1788
  %227 = fpext float %226 to double, !dbg !1788
  %228 = fsub double 1.000000e+00, %227, !dbg !1788
  %229 = fsub double -0.000000e+00, %225, !dbg !1788
  %230 = call double @llvm.nvvm.fma.rn.d(double %229, double %227, double %228) #7, !dbg !1788
  %231 = fsub double 2.000000e+00, %230, !dbg !1788
  %232 = call double @llvm.nvvm.rcp.approx.ftz.d(double %231) #7, !dbg !1788
  %233 = fsub double -0.000000e+00, %231, !dbg !1788
  %234 = call double @llvm.nvvm.fma.rn.d(double %233, double %232, double 1.000000e+00) #7, !dbg !1788
  %235 = call double @llvm.nvvm.fma.rn.d(double %234, double %234, double %234) #7, !dbg !1788
  %236 = call double @llvm.nvvm.fma.rn.d(double %235, double %232, double %232) #7, !dbg !1788
  %237 = fsub double -0.000000e+00, %236, !dbg !1788
  %238 = call double @llvm.nvvm.fma.rn.d(double 2.000000e+00, double %237, double 1.000000e+00) #7, !dbg !1788
  %239 = icmp sge i32 %203, 1077088194, !dbg !1788
  br i1 %239, label %240, label %241, !dbg !1788

240:                                              ; preds = %207
  br label %241, !dbg !1788

241:                                              ; preds = %240, %207
  %242 = phi double [ 1.000000e+00, %240 ], [ %238, %207 ], !dbg !1788
  %243 = call i32 @llvm.nvvm.d2i.hi(double %201) #7, !dbg !1788
  %244 = call i32 @llvm.nvvm.d2i.lo(double %242) #7, !dbg !1788
  %245 = call i32 @llvm.nvvm.d2i.hi(double %242) #7, !dbg !1788
  %246 = and i32 %243, -2147483648, !dbg !1788
  %247 = or i32 %246, %245, !dbg !1788
  %248 = call double @llvm.nvvm.lohi.i2d(i32 %244, i32 %247) #7, !dbg !1788
  br label %263, !dbg !1788

249:                                              ; preds = %mem.cont2840
  %250 = fmul double %201, %201, !dbg !1788
  %251 = call double @llvm.nvvm.fma.rn.d(double 0xBEF0BC46E2F5E964, double %250, double 0x3F14359F420AFC3D) #7, !dbg !1788
  %252 = call double @llvm.nvvm.fma.rn.d(double %251, double %250, double 0xBF2DF9F0728C5D84) #7, !dbg !1788
  %253 = call double @llvm.nvvm.fma.rn.d(double %252, double %250, double 0x3F4337D1CEC4F033) #7, !dbg !1788
  %254 = call double @llvm.nvvm.fma.rn.d(double %253, double %250, double 0xBF57D6E9674335B3) #7, !dbg !1788
  %255 = call double @llvm.nvvm.fma.rn.d(double %254, double %250, double 0x3F6D6D000D7AAD3D) #7, !dbg !1788
  %256 = call double @llvm.nvvm.fma.rn.d(double %255, double %250, double 0xBF8226E1F3CF1EF5) #7, !dbg !1788
  %257 = call double @llvm.nvvm.fma.rn.d(double %256, double %250, double 0x3F9664F47EC0C8CF) #7, !dbg !1788
  %258 = call double @llvm.nvvm.fma.rn.d(double %257, double %250, double 0xBFABA1BA1B80AB40) #7, !dbg !1788
  %259 = call double @llvm.nvvm.fma.rn.d(double %258, double %250, double 0x3FC111111110FA4A) #7, !dbg !1788
  %260 = call double @llvm.nvvm.fma.rn.d(double %259, double %250, double 0xBFD5555555555550) #7, !dbg !1788
  %261 = call double @llvm.nvvm.fma.rn.d(double %260, double %250, double 0.000000e+00) #7, !dbg !1788
  %262 = call double @llvm.nvvm.fma.rn.d(double %261, double %201, double %201) #7, !dbg !1788
  br label %263, !dbg !1788

263:                                              ; preds = %249, %241
  %264 = phi double [ %248, %241 ], [ %262, %249 ], !dbg !1788
  %265 = fmul contract double %199, %264, !dbg !1789
  %cusan_ptrInt2841 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr159 to i64, !dbg !1790
  %cusan_isInvalidPtr2842 = icmp uge i64 %cusan_ptrInt2841, -9223372036854775808, !dbg !1790
  %cusan_rawPtrInt2843 = and i64 %cusan_ptrInt2841, -1152640029630136321, !dbg !1790
  %cusan_rawPtr2844 = inttoptr i64 %cusan_rawPtrInt2843 to ptr, !dbg !1790
  %cusan_isLocalShifted2845 = lshr i64 %cusan_ptrInt2841, 48, !dbg !1790
  %cusan_isLocal2846 = and i64 %cusan_isLocalShifted2845, 1, !dbg !1790
  %cusan_dynOff2847 = mul i64 %cusan_isLocal2846, 8, !dbg !1790
  %cusan_dynOff2848 = add i64 %cusan_dynOff2847, 41, !dbg !1790
  %cusan_ptrEpoch2849 = lshr i64 %cusan_ptrInt2841, 54, !dbg !1790
  %cusan_ptrEpochCast2850 = trunc i64 %cusan_ptrEpoch2849 to i8, !dbg !1790
  %cusan_isEpochInvalid2851 = icmp ugt i8 %cusan_ptrEpochCast2850, %cusan_epochRem, !dbg !1790
  %cusan_isLocali12852 = trunc i64 %cusan_isLocal2846 to i1, !dbg !1790
  %cusan_isEpochInvalidOrPtr2853 = and i1 %cusan_isEpochInvalid2851, %cusan_isLocali12852, !dbg !1790
  %cusan_tagPart2854 = lshr i64 %cusan_ptrInt2841, %cusan_dynOff2848, !dbg !1790
  %cusan_tag2855 = and i64 %cusan_tagPart2854, 63, !dbg !1790
  %cusan_alignMask2856 = shl i64 8, %cusan_tag2855, !dbg !1790
  %cusan_alignMask2857 = sub i64 %cusan_alignMask2856, 1, !dbg !1790
  %cusan_alignMask2858 = xor i64 %cusan_alignMask2857, -1, !dbg !1790
  %cusan_alignedPtrInt2859 = and i64 %cusan_rawPtrInt2843, %cusan_alignMask2858, !dbg !1790
  %cusan_alignedPtr2860 = inttoptr i64 %cusan_alignedPtrInt2859 to ptr, !dbg !1790
  %cusan_exactSize2861 = load i64, ptr %cusan_alignedPtr2860, align 8, !dbg !1790
  %cusan_bound2862 = add i64 %cusan_rawPtrInt2843, 8, !dbg !1790
  %cusan_sizeBound2863 = add i64 %cusan_alignedPtrInt2859, %cusan_exactSize2861, !dbg !1790
  %cusan_isInvalid2864 = icmp ugt i64 %cusan_bound2862, %cusan_sizeBound2863, !dbg !1790
  %cusan_accessOff2865 = sub i64 %cusan_rawPtrInt2843, %cusan_alignedPtrInt2859, !dbg !1790
  %cusan_isInvalidLeft2866 = icmp slt i64 %cusan_accessOff2865, 8, !dbg !1790
  %cusan_isInvalid2867 = or i1 %cusan_isInvalid2864, %cusan_isInvalidLeft2866, !dbg !1790
  %cusan_isInvalidFinal2868 = or i1 %cusan_isInvalid2867, %cusan_isInvalidPtr2842, !dbg !1790
  %cusan_isInvalidOrEpoch2869 = or i1 %cusan_isInvalidFinal2868, %cusan_isEpochInvalidOrPtr2853, !dbg !1790
  br i1 %cusan_isInvalidOrEpoch2869, label %cusan_warn2870, label %mem.cont2871, !dbg !1790, !prof !1618

mem.cont2871:                                     ; preds = %cusan_warn2870, %263
  store double %265, ptr %cusan_rawPtr2844, align 8, !dbg !1790, !origUse1 !1791, !cusan_instrumented !1604
  %cusan_ptrInt2872 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr159 to i64, !dbg !1792
  %cusan_isInvalidPtr2873 = icmp uge i64 %cusan_ptrInt2872, -9223372036854775808, !dbg !1792
  %cusan_rawPtrInt2874 = and i64 %cusan_ptrInt2872, -1152640029630136321, !dbg !1792
  %cusan_rawPtr2875 = inttoptr i64 %cusan_rawPtrInt2874 to ptr, !dbg !1792
  %cusan_isLocalShifted2876 = lshr i64 %cusan_ptrInt2872, 48, !dbg !1792
  %cusan_isLocal2877 = and i64 %cusan_isLocalShifted2876, 1, !dbg !1792
  %cusan_dynOff2878 = mul i64 %cusan_isLocal2877, 8, !dbg !1792
  %cusan_dynOff2879 = add i64 %cusan_dynOff2878, 41, !dbg !1792
  %cusan_ptrEpoch2880 = lshr i64 %cusan_ptrInt2872, 54, !dbg !1792
  %cusan_ptrEpochCast2881 = trunc i64 %cusan_ptrEpoch2880 to i8, !dbg !1792
  %cusan_isEpochInvalid2882 = icmp ugt i8 %cusan_ptrEpochCast2881, %cusan_epochRem, !dbg !1792
  %cusan_isLocali12883 = trunc i64 %cusan_isLocal2877 to i1, !dbg !1792
  %cusan_isEpochInvalidOrPtr2884 = and i1 %cusan_isEpochInvalid2882, %cusan_isLocali12883, !dbg !1792
  %cusan_tagPart2885 = lshr i64 %cusan_ptrInt2872, %cusan_dynOff2879, !dbg !1792
  %cusan_tag2886 = and i64 %cusan_tagPart2885, 63, !dbg !1792
  %cusan_alignMask2887 = shl i64 8, %cusan_tag2886, !dbg !1792
  %cusan_alignMask2888 = sub i64 %cusan_alignMask2887, 1, !dbg !1792
  %cusan_alignMask2889 = xor i64 %cusan_alignMask2888, -1, !dbg !1792
  %cusan_alignedPtrInt2890 = and i64 %cusan_rawPtrInt2874, %cusan_alignMask2889, !dbg !1792
  %cusan_alignedPtr2891 = inttoptr i64 %cusan_alignedPtrInt2890 to ptr, !dbg !1792
  %cusan_exactSize2892 = load i64, ptr %cusan_alignedPtr2891, align 8, !dbg !1792
  %cusan_bound2893 = add i64 %cusan_rawPtrInt2874, 8, !dbg !1792
  %cusan_sizeBound2894 = add i64 %cusan_alignedPtrInt2890, %cusan_exactSize2892, !dbg !1792
  %cusan_isInvalid2895 = icmp ugt i64 %cusan_bound2893, %cusan_sizeBound2894, !dbg !1792
  %cusan_accessOff2896 = sub i64 %cusan_rawPtrInt2874, %cusan_alignedPtrInt2890, !dbg !1792
  %cusan_isInvalidLeft2897 = icmp slt i64 %cusan_accessOff2896, 8, !dbg !1792
  %cusan_isInvalid2898 = or i1 %cusan_isInvalid2895, %cusan_isInvalidLeft2897, !dbg !1792
  %cusan_isInvalidFinal2899 = or i1 %cusan_isInvalid2898, %cusan_isInvalidPtr2873, !dbg !1792
  %cusan_isInvalidOrEpoch2900 = or i1 %cusan_isInvalidFinal2899, %cusan_isEpochInvalidOrPtr2884, !dbg !1792
  br i1 %cusan_isInvalidOrEpoch2900, label %cusan_warn2901, label %mem.cont2902, !dbg !1792, !prof !1618

mem.cont2902:                                     ; preds = %cusan_warn2901, %mem.cont2871
  %266 = load double, ptr %cusan_rawPtr2875, align 8, !dbg !1792, !origUse0 !1791, !cusan_instrumented !1604
  %cusan_ptrInt2903 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1793
  %cusan_isInvalidPtr2904 = icmp uge i64 %cusan_ptrInt2903, -9223372036854775808, !dbg !1793
  %cusan_rawPtrInt2905 = and i64 %cusan_ptrInt2903, -1152640029630136321, !dbg !1793
  %cusan_rawPtr2906 = inttoptr i64 %cusan_rawPtrInt2905 to ptr, !dbg !1793
  %cusan_isLocalShifted2907 = lshr i64 %cusan_ptrInt2903, 48, !dbg !1793
  %cusan_isLocal2908 = and i64 %cusan_isLocalShifted2907, 1, !dbg !1793
  %cusan_dynOff2909 = mul i64 %cusan_isLocal2908, 8, !dbg !1793
  %cusan_dynOff2910 = add i64 %cusan_dynOff2909, 41, !dbg !1793
  %cusan_ptrEpoch2911 = lshr i64 %cusan_ptrInt2903, 54, !dbg !1793
  %cusan_ptrEpochCast2912 = trunc i64 %cusan_ptrEpoch2911 to i8, !dbg !1793
  %cusan_isEpochInvalid2913 = icmp ugt i8 %cusan_ptrEpochCast2912, %cusan_epochRem, !dbg !1793
  %cusan_isLocali12914 = trunc i64 %cusan_isLocal2908 to i1, !dbg !1793
  %cusan_isEpochInvalidOrPtr2915 = and i1 %cusan_isEpochInvalid2913, %cusan_isLocali12914, !dbg !1793
  %cusan_tagPart2916 = lshr i64 %cusan_ptrInt2903, %cusan_dynOff2910, !dbg !1793
  %cusan_tag2917 = and i64 %cusan_tagPart2916, 63, !dbg !1793
  %cusan_alignMask2918 = shl i64 8, %cusan_tag2917, !dbg !1793
  %cusan_alignMask2919 = sub i64 %cusan_alignMask2918, 1, !dbg !1793
  %cusan_alignMask2920 = xor i64 %cusan_alignMask2919, -1, !dbg !1793
  %cusan_alignedPtrInt2921 = and i64 %cusan_rawPtrInt2905, %cusan_alignMask2920, !dbg !1793
  %cusan_alignedPtr2922 = inttoptr i64 %cusan_alignedPtrInt2921 to ptr, !dbg !1793
  %cusan_exactSize2923 = load i64, ptr %cusan_alignedPtr2922, align 8, !dbg !1793
  %cusan_bound2924 = add i64 %cusan_rawPtrInt2905, 4, !dbg !1793
  %cusan_sizeBound2925 = add i64 %cusan_alignedPtrInt2921, %cusan_exactSize2923, !dbg !1793
  %cusan_isInvalid2926 = icmp ugt i64 %cusan_bound2924, %cusan_sizeBound2925, !dbg !1793
  %cusan_accessOff2927 = sub i64 %cusan_rawPtrInt2905, %cusan_alignedPtrInt2921, !dbg !1793
  %cusan_isInvalidLeft2928 = icmp slt i64 %cusan_accessOff2927, 8, !dbg !1793
  %cusan_isInvalid2929 = or i1 %cusan_isInvalid2926, %cusan_isInvalidLeft2928, !dbg !1793
  %cusan_isInvalidFinal2930 = or i1 %cusan_isInvalid2929, %cusan_isInvalidPtr2904, !dbg !1793
  %cusan_isInvalidOrEpoch2931 = or i1 %cusan_isInvalidFinal2930, %cusan_isEpochInvalidOrPtr2915, !dbg !1793
  br i1 %cusan_isInvalidOrEpoch2931, label %cusan_warn2932, label %mem.cont2933, !dbg !1793, !prof !1618

mem.cont2933:                                     ; preds = %cusan_warn2932, %mem.cont2902
  %267 = load i32, ptr %cusan_rawPtr2906, align 4, !dbg !1793, !origUse0 !1687, !cusan_instrumented !1604
  %268 = sext i32 %267 to i64, !dbg !1794
  %269 = getelementptr inbounds [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr), i64 0, i64 %268, !dbg !1794
  %cusan_lowerV2934 = ptrtoint ptr %269 to i64, !dbg !1795
  %270 = add i64 %cusan_lowerV2934, 8, !dbg !1795
  %cusan_isInvalidRight2935 = icmp ugt i64 %270, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), i64 800), !dbg !1795
  %cusan_accessOff2936 = sub i64 %cusan_lowerV2934, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), !dbg !1795
  %cusan_isInvalidLeft2937 = icmp slt i64 %cusan_accessOff2936, 0, !dbg !1795
  %cusan_isInvalid2938 = or i1 %cusan_isInvalidRight2935, %cusan_isInvalidLeft2937, !dbg !1795
  br i1 %cusan_isInvalid2938, label %cusan_warn2939, label %mem.cont2940, !dbg !1795, !prof !1618

mem.cont2940:                                     ; preds = %cusan_warn2939, %mem.cont2933
  store double %266, ptr %269, align 8, !dbg !1795
  call void @llvm.nvvm.barrier0(), !dbg !1796
  %cusan_ptrInt2941 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1797
  %cusan_isInvalidPtr2942 = icmp uge i64 %cusan_ptrInt2941, -9223372036854775808, !dbg !1797
  %cusan_rawPtrInt2943 = and i64 %cusan_ptrInt2941, -1152640029630136321, !dbg !1797
  %cusan_rawPtr2944 = inttoptr i64 %cusan_rawPtrInt2943 to ptr, !dbg !1797
  %cusan_isLocalShifted2945 = lshr i64 %cusan_ptrInt2941, 48, !dbg !1797
  %cusan_isLocal2946 = and i64 %cusan_isLocalShifted2945, 1, !dbg !1797
  %cusan_dynOff2947 = mul i64 %cusan_isLocal2946, 8, !dbg !1797
  %cusan_dynOff2948 = add i64 %cusan_dynOff2947, 41, !dbg !1797
  %cusan_ptrEpoch2949 = lshr i64 %cusan_ptrInt2941, 54, !dbg !1797
  %cusan_ptrEpochCast2950 = trunc i64 %cusan_ptrEpoch2949 to i8, !dbg !1797
  %cusan_isEpochInvalid2951 = icmp ugt i8 %cusan_ptrEpochCast2950, %cusan_epochRem, !dbg !1797
  %cusan_isLocali12952 = trunc i64 %cusan_isLocal2946 to i1, !dbg !1797
  %cusan_isEpochInvalidOrPtr2953 = and i1 %cusan_isEpochInvalid2951, %cusan_isLocali12952, !dbg !1797
  %cusan_tagPart2954 = lshr i64 %cusan_ptrInt2941, %cusan_dynOff2948, !dbg !1797
  %cusan_tag2955 = and i64 %cusan_tagPart2954, 63, !dbg !1797
  %cusan_alignMask2956 = shl i64 8, %cusan_tag2955, !dbg !1797
  %cusan_alignMask2957 = sub i64 %cusan_alignMask2956, 1, !dbg !1797
  %cusan_alignMask2958 = xor i64 %cusan_alignMask2957, -1, !dbg !1797
  %cusan_alignedPtrInt2959 = and i64 %cusan_rawPtrInt2943, %cusan_alignMask2958, !dbg !1797
  %cusan_alignedPtr2960 = inttoptr i64 %cusan_alignedPtrInt2959 to ptr, !dbg !1797
  %cusan_exactSize2961 = load i64, ptr %cusan_alignedPtr2960, align 8, !dbg !1797
  %cusan_bound2962 = add i64 %cusan_rawPtrInt2943, 4, !dbg !1797
  %cusan_sizeBound2963 = add i64 %cusan_alignedPtrInt2959, %cusan_exactSize2961, !dbg !1797
  %cusan_isInvalid2964 = icmp ugt i64 %cusan_bound2962, %cusan_sizeBound2963, !dbg !1797
  %cusan_accessOff2965 = sub i64 %cusan_rawPtrInt2943, %cusan_alignedPtrInt2959, !dbg !1797
  %cusan_isInvalidLeft2966 = icmp slt i64 %cusan_accessOff2965, 8, !dbg !1797
  %cusan_isInvalid2967 = or i1 %cusan_isInvalid2964, %cusan_isInvalidLeft2966, !dbg !1797
  %cusan_isInvalidFinal2968 = or i1 %cusan_isInvalid2967, %cusan_isInvalidPtr2942, !dbg !1797
  %cusan_isInvalidOrEpoch2969 = or i1 %cusan_isInvalidFinal2968, %cusan_isEpochInvalidOrPtr2953, !dbg !1797
  br i1 %cusan_isInvalidOrEpoch2969, label %cusan_warn2970, label %mem.cont2971, !dbg !1797, !prof !1618

mem.cont2971:                                     ; preds = %cusan_warn2970, %mem.cont2940
  %271 = load i32, ptr %cusan_rawPtr2944, align 4, !dbg !1797, !origUse0 !1687, !cusan_instrumented !1604
  %272 = icmp eq i32 %271, 0, !dbg !1799
  br i1 %272, label %273, label %300, !dbg !1799

273:                                              ; preds = %mem.cont2971
    #dbg_declare(ptr %60, !1800, !DIExpression(), !1802)
  %cusan_ptrInt2972 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr105 to i64, !dbg !1803
  %cusan_isInvalidPtr2973 = icmp uge i64 %cusan_ptrInt2972, -9223372036854775808, !dbg !1803
  %cusan_rawPtrInt2974 = and i64 %cusan_ptrInt2972, -1152640029630136321, !dbg !1803
  %cusan_rawPtr2975 = inttoptr i64 %cusan_rawPtrInt2974 to ptr, !dbg !1803
  %cusan_isLocalShifted2976 = lshr i64 %cusan_ptrInt2972, 48, !dbg !1803
  %cusan_isLocal2977 = and i64 %cusan_isLocalShifted2976, 1, !dbg !1803
  %cusan_dynOff2978 = mul i64 %cusan_isLocal2977, 8, !dbg !1803
  %cusan_dynOff2979 = add i64 %cusan_dynOff2978, 41, !dbg !1803
  %cusan_ptrEpoch2980 = lshr i64 %cusan_ptrInt2972, 54, !dbg !1803
  %cusan_ptrEpochCast2981 = trunc i64 %cusan_ptrEpoch2980 to i8, !dbg !1803
  %cusan_isEpochInvalid2982 = icmp ugt i8 %cusan_ptrEpochCast2981, %cusan_epochRem, !dbg !1803
  %cusan_isLocali12983 = trunc i64 %cusan_isLocal2977 to i1, !dbg !1803
  %cusan_isEpochInvalidOrPtr2984 = and i1 %cusan_isEpochInvalid2982, %cusan_isLocali12983, !dbg !1803
  %cusan_tagPart2985 = lshr i64 %cusan_ptrInt2972, %cusan_dynOff2979, !dbg !1803
  %cusan_tag2986 = and i64 %cusan_tagPart2985, 63, !dbg !1803
  %cusan_alignMask2987 = shl i64 8, %cusan_tag2986, !dbg !1803
  %cusan_alignMask2988 = sub i64 %cusan_alignMask2987, 1, !dbg !1803
  %cusan_alignMask2989 = xor i64 %cusan_alignMask2988, -1, !dbg !1803
  %cusan_alignedPtrInt2990 = and i64 %cusan_rawPtrInt2974, %cusan_alignMask2989, !dbg !1803
  %cusan_alignedPtr2991 = inttoptr i64 %cusan_alignedPtrInt2990 to ptr, !dbg !1803
  %cusan_exactSize2992 = load i64, ptr %cusan_alignedPtr2991, align 8, !dbg !1803
  %cusan_bound2993 = add i64 %cusan_rawPtrInt2974, 8, !dbg !1803
  %cusan_sizeBound2994 = add i64 %cusan_alignedPtrInt2990, %cusan_exactSize2992, !dbg !1803
  %cusan_isInvalid2995 = icmp ugt i64 %cusan_bound2993, %cusan_sizeBound2994, !dbg !1803
  %cusan_accessOff2996 = sub i64 %cusan_rawPtrInt2974, %cusan_alignedPtrInt2990, !dbg !1803
  %cusan_isInvalidLeft2997 = icmp slt i64 %cusan_accessOff2996, 8, !dbg !1803
  %cusan_isInvalid2998 = or i1 %cusan_isInvalid2995, %cusan_isInvalidLeft2997, !dbg !1803
  %cusan_isInvalidFinal2999 = or i1 %cusan_isInvalid2998, %cusan_isInvalidPtr2973, !dbg !1803
  %cusan_isInvalidOrEpoch3000 = or i1 %cusan_isInvalidFinal2999, %cusan_isEpochInvalidOrPtr2984, !dbg !1803
  br i1 %cusan_isInvalidOrEpoch3000, label %cusan_warn3001, label %mem.cont3002, !dbg !1803, !prof !1618

mem.cont3002:                                     ; preds = %cusan_warn3001, %273
  %274 = load ptr, ptr %cusan_rawPtr2975, align 8, !dbg !1803, !origUse0 !1676, !cusan_instrumented !1604
  %cusan_ptrInt3003 = ptrtoint ptr %274 to i64, !dbg !1804
  %cusan_isInvalidPtr3004 = icmp uge i64 %cusan_ptrInt3003, -9223372036854775808, !dbg !1804
  %cusan_rawPtrInt3005 = and i64 %cusan_ptrInt3003, -1152640029630136321, !dbg !1804
  %cusan_rawPtr3006 = inttoptr i64 %cusan_rawPtrInt3005 to ptr, !dbg !1804
  %cusan_isLocalShifted3007 = lshr i64 %cusan_ptrInt3003, 48, !dbg !1804
  %cusan_isLocal3008 = and i64 %cusan_isLocalShifted3007, 1, !dbg !1804
  %cusan_dynOff3009 = mul i64 %cusan_isLocal3008, 8, !dbg !1804
  %cusan_dynOff3010 = add i64 %cusan_dynOff3009, 41, !dbg !1804
  %cusan_ptrEpoch3011 = lshr i64 %cusan_ptrInt3003, 54, !dbg !1804
  %cusan_ptrEpochCast3012 = trunc i64 %cusan_ptrEpoch3011 to i8, !dbg !1804
  %cusan_isEpochInvalid3013 = icmp ugt i8 %cusan_ptrEpochCast3012, %cusan_epochRem, !dbg !1804
  %cusan_isLocali13014 = trunc i64 %cusan_isLocal3008 to i1, !dbg !1804
  %cusan_isEpochInvalidOrPtr3015 = and i1 %cusan_isEpochInvalid3013, %cusan_isLocali13014, !dbg !1804
  %cusan_tagPart3016 = lshr i64 %cusan_ptrInt3003, %cusan_dynOff3010, !dbg !1804
  %cusan_tag3017 = and i64 %cusan_tagPart3016, 63, !dbg !1804
  %cusan_alignMask3018 = shl i64 8, %cusan_tag3017, !dbg !1804
  %cusan_alignMask3019 = sub i64 %cusan_alignMask3018, 1, !dbg !1804
  %cusan_alignMask3020 = xor i64 %cusan_alignMask3019, -1, !dbg !1804
  %cusan_alignedPtrInt3021 = and i64 %cusan_rawPtrInt3005, %cusan_alignMask3020, !dbg !1804
  %cusan_alignedPtr3022 = inttoptr i64 %cusan_alignedPtrInt3021 to ptr, !dbg !1804
  %cusan_exactSize3023 = load i64, ptr %cusan_alignedPtr3022, align 8, !dbg !1804
  %cusan_bound3024 = add i64 %cusan_rawPtrInt3005, 8, !dbg !1804
  %cusan_sizeBound3025 = add i64 %cusan_alignedPtrInt3021, %cusan_exactSize3023, !dbg !1804
  %cusan_isInvalid3026 = icmp ugt i64 %cusan_bound3024, %cusan_sizeBound3025, !dbg !1804
  %cusan_accessOff3027 = sub i64 %cusan_rawPtrInt3005, %cusan_alignedPtrInt3021, !dbg !1804
  %cusan_isInvalidLeft3028 = icmp slt i64 %cusan_accessOff3027, 8, !dbg !1804
  %cusan_isInvalid3029 = or i1 %cusan_isInvalid3026, %cusan_isInvalidLeft3028, !dbg !1804
  %cusan_isInvalidFinal3030 = or i1 %cusan_isInvalid3029, %cusan_isInvalidPtr3004, !dbg !1804
  %cusan_isInvalidOrEpoch3031 = or i1 %cusan_isInvalidFinal3030, %cusan_isEpochInvalidOrPtr3015, !dbg !1804
  br i1 %cusan_isInvalidOrEpoch3031, label %cusan_warn3032, label %mem.cont3033, !dbg !1804, !prof !1618

mem.cont3033:                                     ; preds = %cusan_warn3032, %mem.cont3002
  %275 = load double, ptr %cusan_rawPtr3006, align 8, !dbg !1804, !cusan_instrumented !1604
  %cusan_ptrInt3034 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr195 to i64, !dbg !1802
  %cusan_isInvalidPtr3035 = icmp uge i64 %cusan_ptrInt3034, -9223372036854775808, !dbg !1802
  %cusan_rawPtrInt3036 = and i64 %cusan_ptrInt3034, -1152640029630136321, !dbg !1802
  %cusan_rawPtr3037 = inttoptr i64 %cusan_rawPtrInt3036 to ptr, !dbg !1802
  %cusan_isLocalShifted3038 = lshr i64 %cusan_ptrInt3034, 48, !dbg !1802
  %cusan_isLocal3039 = and i64 %cusan_isLocalShifted3038, 1, !dbg !1802
  %cusan_dynOff3040 = mul i64 %cusan_isLocal3039, 8, !dbg !1802
  %cusan_dynOff3041 = add i64 %cusan_dynOff3040, 41, !dbg !1802
  %cusan_ptrEpoch3042 = lshr i64 %cusan_ptrInt3034, 54, !dbg !1802
  %cusan_ptrEpochCast3043 = trunc i64 %cusan_ptrEpoch3042 to i8, !dbg !1802
  %cusan_isEpochInvalid3044 = icmp ugt i8 %cusan_ptrEpochCast3043, %cusan_epochRem, !dbg !1802
  %cusan_isLocali13045 = trunc i64 %cusan_isLocal3039 to i1, !dbg !1802
  %cusan_isEpochInvalidOrPtr3046 = and i1 %cusan_isEpochInvalid3044, %cusan_isLocali13045, !dbg !1802
  %cusan_tagPart3047 = lshr i64 %cusan_ptrInt3034, %cusan_dynOff3041, !dbg !1802
  %cusan_tag3048 = and i64 %cusan_tagPart3047, 63, !dbg !1802
  %cusan_alignMask3049 = shl i64 8, %cusan_tag3048, !dbg !1802
  %cusan_alignMask3050 = sub i64 %cusan_alignMask3049, 1, !dbg !1802
  %cusan_alignMask3051 = xor i64 %cusan_alignMask3050, -1, !dbg !1802
  %cusan_alignedPtrInt3052 = and i64 %cusan_rawPtrInt3036, %cusan_alignMask3051, !dbg !1802
  %cusan_alignedPtr3053 = inttoptr i64 %cusan_alignedPtrInt3052 to ptr, !dbg !1802
  %cusan_exactSize3054 = load i64, ptr %cusan_alignedPtr3053, align 8, !dbg !1802
  %cusan_bound3055 = add i64 %cusan_rawPtrInt3036, 8, !dbg !1802
  %cusan_sizeBound3056 = add i64 %cusan_alignedPtrInt3052, %cusan_exactSize3054, !dbg !1802
  %cusan_isInvalid3057 = icmp ugt i64 %cusan_bound3055, %cusan_sizeBound3056, !dbg !1802
  %cusan_accessOff3058 = sub i64 %cusan_rawPtrInt3036, %cusan_alignedPtrInt3052, !dbg !1802
  %cusan_isInvalidLeft3059 = icmp slt i64 %cusan_accessOff3058, 8, !dbg !1802
  %cusan_isInvalid3060 = or i1 %cusan_isInvalid3057, %cusan_isInvalidLeft3059, !dbg !1802
  %cusan_isInvalidFinal3061 = or i1 %cusan_isInvalid3060, %cusan_isInvalidPtr3035, !dbg !1802
  %cusan_isInvalidOrEpoch3062 = or i1 %cusan_isInvalidFinal3061, %cusan_isEpochInvalidOrPtr3046, !dbg !1802
  br i1 %cusan_isInvalidOrEpoch3062, label %cusan_warn3063, label %mem.cont3064, !dbg !1802, !prof !1618

mem.cont3064:                                     ; preds = %cusan_warn3063, %mem.cont3033
  store double %275, ptr %cusan_rawPtr3037, align 8, !dbg !1802, !origUse1 !1805, !cusan_instrumented !1604
    #dbg_declare(ptr %61, !1806, !DIExpression(), !1808)
  %cusan_ptrInt3065 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr201 to i64, !dbg !1808
  %cusan_isInvalidPtr3066 = icmp uge i64 %cusan_ptrInt3065, -9223372036854775808, !dbg !1808
  %cusan_rawPtrInt3067 = and i64 %cusan_ptrInt3065, -1152640029630136321, !dbg !1808
  %cusan_rawPtr3068 = inttoptr i64 %cusan_rawPtrInt3067 to ptr, !dbg !1808
  %cusan_isLocalShifted3069 = lshr i64 %cusan_ptrInt3065, 48, !dbg !1808
  %cusan_isLocal3070 = and i64 %cusan_isLocalShifted3069, 1, !dbg !1808
  %cusan_dynOff3071 = mul i64 %cusan_isLocal3070, 8, !dbg !1808
  %cusan_dynOff3072 = add i64 %cusan_dynOff3071, 41, !dbg !1808
  %cusan_ptrEpoch3073 = lshr i64 %cusan_ptrInt3065, 54, !dbg !1808
  %cusan_ptrEpochCast3074 = trunc i64 %cusan_ptrEpoch3073 to i8, !dbg !1808
  %cusan_isEpochInvalid3075 = icmp ugt i8 %cusan_ptrEpochCast3074, %cusan_epochRem, !dbg !1808
  %cusan_isLocali13076 = trunc i64 %cusan_isLocal3070 to i1, !dbg !1808
  %cusan_isEpochInvalidOrPtr3077 = and i1 %cusan_isEpochInvalid3075, %cusan_isLocali13076, !dbg !1808
  %cusan_tagPart3078 = lshr i64 %cusan_ptrInt3065, %cusan_dynOff3072, !dbg !1808
  %cusan_tag3079 = and i64 %cusan_tagPart3078, 63, !dbg !1808
  %cusan_alignMask3080 = shl i64 8, %cusan_tag3079, !dbg !1808
  %cusan_alignMask3081 = sub i64 %cusan_alignMask3080, 1, !dbg !1808
  %cusan_alignMask3082 = xor i64 %cusan_alignMask3081, -1, !dbg !1808
  %cusan_alignedPtrInt3083 = and i64 %cusan_rawPtrInt3067, %cusan_alignMask3082, !dbg !1808
  %cusan_alignedPtr3084 = inttoptr i64 %cusan_alignedPtrInt3083 to ptr, !dbg !1808
  %cusan_exactSize3085 = load i64, ptr %cusan_alignedPtr3084, align 8, !dbg !1808
  %cusan_bound3086 = add i64 %cusan_rawPtrInt3067, 4, !dbg !1808
  %cusan_sizeBound3087 = add i64 %cusan_alignedPtrInt3083, %cusan_exactSize3085, !dbg !1808
  %cusan_isInvalid3088 = icmp ugt i64 %cusan_bound3086, %cusan_sizeBound3087, !dbg !1808
  %cusan_accessOff3089 = sub i64 %cusan_rawPtrInt3067, %cusan_alignedPtrInt3083, !dbg !1808
  %cusan_isInvalidLeft3090 = icmp slt i64 %cusan_accessOff3089, 8, !dbg !1808
  %cusan_isInvalid3091 = or i1 %cusan_isInvalid3088, %cusan_isInvalidLeft3090, !dbg !1808
  %cusan_isInvalidFinal3092 = or i1 %cusan_isInvalid3091, %cusan_isInvalidPtr3066, !dbg !1808
  %cusan_isInvalidOrEpoch3093 = or i1 %cusan_isInvalidFinal3092, %cusan_isEpochInvalidOrPtr3077, !dbg !1808
  br i1 %cusan_isInvalidOrEpoch3093, label %cusan_warn3094, label %mem.cont3095, !dbg !1808, !prof !1618

mem.cont3095:                                     ; preds = %cusan_warn3094, %mem.cont3064
  store i32 0, ptr %cusan_rawPtr3068, align 4, !dbg !1808, !origUse1 !1809, !cusan_instrumented !1604
  br label %276, !dbg !1810

276:                                              ; preds = %mem.cont3381, %mem.cont3095
  %cusan_ptrInt3096 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr201 to i64, !dbg !1811
  %cusan_isInvalidPtr3097 = icmp uge i64 %cusan_ptrInt3096, -9223372036854775808, !dbg !1811
  %cusan_rawPtrInt3098 = and i64 %cusan_ptrInt3096, -1152640029630136321, !dbg !1811
  %cusan_rawPtr3099 = inttoptr i64 %cusan_rawPtrInt3098 to ptr, !dbg !1811
  %cusan_isLocalShifted3100 = lshr i64 %cusan_ptrInt3096, 48, !dbg !1811
  %cusan_isLocal3101 = and i64 %cusan_isLocalShifted3100, 1, !dbg !1811
  %cusan_dynOff3102 = mul i64 %cusan_isLocal3101, 8, !dbg !1811
  %cusan_dynOff3103 = add i64 %cusan_dynOff3102, 41, !dbg !1811
  %cusan_ptrEpoch3104 = lshr i64 %cusan_ptrInt3096, 54, !dbg !1811
  %cusan_ptrEpochCast3105 = trunc i64 %cusan_ptrEpoch3104 to i8, !dbg !1811
  %cusan_isEpochInvalid3106 = icmp ugt i8 %cusan_ptrEpochCast3105, %cusan_epochRem, !dbg !1811
  %cusan_isLocali13107 = trunc i64 %cusan_isLocal3101 to i1, !dbg !1811
  %cusan_isEpochInvalidOrPtr3108 = and i1 %cusan_isEpochInvalid3106, %cusan_isLocali13107, !dbg !1811
  %cusan_tagPart3109 = lshr i64 %cusan_ptrInt3096, %cusan_dynOff3103, !dbg !1811
  %cusan_tag3110 = and i64 %cusan_tagPart3109, 63, !dbg !1811
  %cusan_alignMask3111 = shl i64 8, %cusan_tag3110, !dbg !1811
  %cusan_alignMask3112 = sub i64 %cusan_alignMask3111, 1, !dbg !1811
  %cusan_alignMask3113 = xor i64 %cusan_alignMask3112, -1, !dbg !1811
  %cusan_alignedPtrInt3114 = and i64 %cusan_rawPtrInt3098, %cusan_alignMask3113, !dbg !1811
  %cusan_alignedPtr3115 = inttoptr i64 %cusan_alignedPtrInt3114 to ptr, !dbg !1811
  %cusan_exactSize3116 = load i64, ptr %cusan_alignedPtr3115, align 8, !dbg !1811
  %cusan_bound3117 = add i64 %cusan_rawPtrInt3098, 4, !dbg !1811
  %cusan_sizeBound3118 = add i64 %cusan_alignedPtrInt3114, %cusan_exactSize3116, !dbg !1811
  %cusan_isInvalid3119 = icmp ugt i64 %cusan_bound3117, %cusan_sizeBound3118, !dbg !1811
  %cusan_accessOff3120 = sub i64 %cusan_rawPtrInt3098, %cusan_alignedPtrInt3114, !dbg !1811
  %cusan_isInvalidLeft3121 = icmp slt i64 %cusan_accessOff3120, 8, !dbg !1811
  %cusan_isInvalid3122 = or i1 %cusan_isInvalid3119, %cusan_isInvalidLeft3121, !dbg !1811
  %cusan_isInvalidFinal3123 = or i1 %cusan_isInvalid3122, %cusan_isInvalidPtr3097, !dbg !1811
  %cusan_isInvalidOrEpoch3124 = or i1 %cusan_isInvalidFinal3123, %cusan_isEpochInvalidOrPtr3108, !dbg !1811
  br i1 %cusan_isInvalidOrEpoch3124, label %cusan_warn3125, label %mem.cont3126, !dbg !1811, !prof !1618

mem.cont3126:                                     ; preds = %cusan_warn3125, %276
  %277 = load i32, ptr %cusan_rawPtr3099, align 4, !dbg !1811, !origUse0 !1809, !cusan_instrumented !1604
  %278 = icmp slt i32 %277, 100, !dbg !1813
  br i1 %278, label %279, label %296, !dbg !1814

279:                                              ; preds = %mem.cont3126
  %cusan_ptrInt3127 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr99 to i64, !dbg !1815
  %cusan_isInvalidPtr3128 = icmp uge i64 %cusan_ptrInt3127, -9223372036854775808, !dbg !1815
  %cusan_rawPtrInt3129 = and i64 %cusan_ptrInt3127, -1152640029630136321, !dbg !1815
  %cusan_rawPtr3130 = inttoptr i64 %cusan_rawPtrInt3129 to ptr, !dbg !1815
  %cusan_isLocalShifted3131 = lshr i64 %cusan_ptrInt3127, 48, !dbg !1815
  %cusan_isLocal3132 = and i64 %cusan_isLocalShifted3131, 1, !dbg !1815
  %cusan_dynOff3133 = mul i64 %cusan_isLocal3132, 8, !dbg !1815
  %cusan_dynOff3134 = add i64 %cusan_dynOff3133, 41, !dbg !1815
  %cusan_ptrEpoch3135 = lshr i64 %cusan_ptrInt3127, 54, !dbg !1815
  %cusan_ptrEpochCast3136 = trunc i64 %cusan_ptrEpoch3135 to i8, !dbg !1815
  %cusan_isEpochInvalid3137 = icmp ugt i8 %cusan_ptrEpochCast3136, %cusan_epochRem, !dbg !1815
  %cusan_isLocali13138 = trunc i64 %cusan_isLocal3132 to i1, !dbg !1815
  %cusan_isEpochInvalidOrPtr3139 = and i1 %cusan_isEpochInvalid3137, %cusan_isLocali13138, !dbg !1815
  %cusan_tagPart3140 = lshr i64 %cusan_ptrInt3127, %cusan_dynOff3134, !dbg !1815
  %cusan_tag3141 = and i64 %cusan_tagPart3140, 63, !dbg !1815
  %cusan_alignMask3142 = shl i64 8, %cusan_tag3141, !dbg !1815
  %cusan_alignMask3143 = sub i64 %cusan_alignMask3142, 1, !dbg !1815
  %cusan_alignMask3144 = xor i64 %cusan_alignMask3143, -1, !dbg !1815
  %cusan_alignedPtrInt3145 = and i64 %cusan_rawPtrInt3129, %cusan_alignMask3144, !dbg !1815
  %cusan_alignedPtr3146 = inttoptr i64 %cusan_alignedPtrInt3145 to ptr, !dbg !1815
  %cusan_exactSize3147 = load i64, ptr %cusan_alignedPtr3146, align 8, !dbg !1815
  %cusan_bound3148 = add i64 %cusan_rawPtrInt3129, 8, !dbg !1815
  %cusan_sizeBound3149 = add i64 %cusan_alignedPtrInt3145, %cusan_exactSize3147, !dbg !1815
  %cusan_isInvalid3150 = icmp ugt i64 %cusan_bound3148, %cusan_sizeBound3149, !dbg !1815
  %cusan_accessOff3151 = sub i64 %cusan_rawPtrInt3129, %cusan_alignedPtrInt3145, !dbg !1815
  %cusan_isInvalidLeft3152 = icmp slt i64 %cusan_accessOff3151, 8, !dbg !1815
  %cusan_isInvalid3153 = or i1 %cusan_isInvalid3150, %cusan_isInvalidLeft3152, !dbg !1815
  %cusan_isInvalidFinal3154 = or i1 %cusan_isInvalid3153, %cusan_isInvalidPtr3128, !dbg !1815
  %cusan_isInvalidOrEpoch3155 = or i1 %cusan_isInvalidFinal3154, %cusan_isEpochInvalidOrPtr3139, !dbg !1815
  br i1 %cusan_isInvalidOrEpoch3155, label %cusan_warn3156, label %mem.cont3157, !dbg !1815, !prof !1618

mem.cont3157:                                     ; preds = %cusan_warn3156, %279
  %280 = load ptr, ptr %cusan_rawPtr3130, align 8, !dbg !1815, !origUse0 !1673, !cusan_instrumented !1604
  %cusan_ptrInt3158 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr201 to i64, !dbg !1817
  %cusan_isInvalidPtr3159 = icmp uge i64 %cusan_ptrInt3158, -9223372036854775808, !dbg !1817
  %cusan_rawPtrInt3160 = and i64 %cusan_ptrInt3158, -1152640029630136321, !dbg !1817
  %cusan_rawPtr3161 = inttoptr i64 %cusan_rawPtrInt3160 to ptr, !dbg !1817
  %cusan_isLocalShifted3162 = lshr i64 %cusan_ptrInt3158, 48, !dbg !1817
  %cusan_isLocal3163 = and i64 %cusan_isLocalShifted3162, 1, !dbg !1817
  %cusan_dynOff3164 = mul i64 %cusan_isLocal3163, 8, !dbg !1817
  %cusan_dynOff3165 = add i64 %cusan_dynOff3164, 41, !dbg !1817
  %cusan_ptrEpoch3166 = lshr i64 %cusan_ptrInt3158, 54, !dbg !1817
  %cusan_ptrEpochCast3167 = trunc i64 %cusan_ptrEpoch3166 to i8, !dbg !1817
  %cusan_isEpochInvalid3168 = icmp ugt i8 %cusan_ptrEpochCast3167, %cusan_epochRem, !dbg !1817
  %cusan_isLocali13169 = trunc i64 %cusan_isLocal3163 to i1, !dbg !1817
  %cusan_isEpochInvalidOrPtr3170 = and i1 %cusan_isEpochInvalid3168, %cusan_isLocali13169, !dbg !1817
  %cusan_tagPart3171 = lshr i64 %cusan_ptrInt3158, %cusan_dynOff3165, !dbg !1817
  %cusan_tag3172 = and i64 %cusan_tagPart3171, 63, !dbg !1817
  %cusan_alignMask3173 = shl i64 8, %cusan_tag3172, !dbg !1817
  %cusan_alignMask3174 = sub i64 %cusan_alignMask3173, 1, !dbg !1817
  %cusan_alignMask3175 = xor i64 %cusan_alignMask3174, -1, !dbg !1817
  %cusan_alignedPtrInt3176 = and i64 %cusan_rawPtrInt3160, %cusan_alignMask3175, !dbg !1817
  %cusan_alignedPtr3177 = inttoptr i64 %cusan_alignedPtrInt3176 to ptr, !dbg !1817
  %cusan_exactSize3178 = load i64, ptr %cusan_alignedPtr3177, align 8, !dbg !1817
  %cusan_bound3179 = add i64 %cusan_rawPtrInt3160, 4, !dbg !1817
  %cusan_sizeBound3180 = add i64 %cusan_alignedPtrInt3176, %cusan_exactSize3178, !dbg !1817
  %cusan_isInvalid3181 = icmp ugt i64 %cusan_bound3179, %cusan_sizeBound3180, !dbg !1817
  %cusan_accessOff3182 = sub i64 %cusan_rawPtrInt3160, %cusan_alignedPtrInt3176, !dbg !1817
  %cusan_isInvalidLeft3183 = icmp slt i64 %cusan_accessOff3182, 8, !dbg !1817
  %cusan_isInvalid3184 = or i1 %cusan_isInvalid3181, %cusan_isInvalidLeft3183, !dbg !1817
  %cusan_isInvalidFinal3185 = or i1 %cusan_isInvalid3184, %cusan_isInvalidPtr3159, !dbg !1817
  %cusan_isInvalidOrEpoch3186 = or i1 %cusan_isInvalidFinal3185, %cusan_isEpochInvalidOrPtr3170, !dbg !1817
  br i1 %cusan_isInvalidOrEpoch3186, label %cusan_warn3187, label %mem.cont3188, !dbg !1817, !prof !1618

mem.cont3188:                                     ; preds = %cusan_warn3187, %mem.cont3157
  %281 = load i32, ptr %cusan_rawPtr3161, align 4, !dbg !1817, !origUse0 !1809, !cusan_instrumented !1604
  %282 = sext i32 %281 to i64, !dbg !1815
  %283 = getelementptr inbounds double, ptr %280, i64 %282, !dbg !1815
  %cusan_origPtrInt429 = ptrtoint ptr %280 to i64, !dbg !1815
  %cusan_gepPtrInt430 = ptrtoint ptr %283 to i64, !dbg !1815
  %cusan_isLocalShifted431 = lshr i64 %cusan_origPtrInt429, 48, !dbg !1815
  %cusan_isLocal432 = and i64 %cusan_isLocalShifted431, 1, !dbg !1815
  %cusan_dynOff433 = mul i64 %cusan_isLocal432, 8, !dbg !1815
  %cusan_dynOff434 = add i64 %cusan_dynOff433, 41, !dbg !1815
  %cusan_tagPart435 = lshr i64 %cusan_origPtrInt429, %cusan_dynOff434, !dbg !1815
  %cusan_tag436 = and i64 %cusan_tagPart435, 63, !dbg !1815
  %cusan_shiftBaseSize437 = add i64 %cusan_tag436, 3, !dbg !1815
  %cusan_leastBits438 = xor i64 %cusan_origPtrInt429, %cusan_gepPtrInt430, !dbg !1815
  %cusan_isInvalid439 = lshr i64 %cusan_leastBits438, %cusan_shiftBaseSize437, !dbg !1815
  %cusan_isInvalidCmp440 = icmp ugt i64 %cusan_isInvalid439, 0, !dbg !1815
  %cusan_isInvalidZExt441 = zext i1 %cusan_isInvalidCmp440 to i64, !dbg !1815
  %cusan_isInvalidShifted442 = shl i64 %cusan_isInvalidZExt441, 63, !dbg !1815
  %cusan_newGEPInt443 = or i64 %cusan_gepPtrInt430, %cusan_isInvalidShifted442, !dbg !1815
  %cusan_newGEP444 = inttoptr i64 %cusan_newGEPInt443 to ptr, !dbg !1815
  %cusan_ptrInt3189 = ptrtoint ptr %cusan_newGEP444 to i64, !dbg !1815
  %cusan_isInvalidPtr3190 = icmp uge i64 %cusan_ptrInt3189, -9223372036854775808, !dbg !1815
  %cusan_rawPtrInt3191 = and i64 %cusan_ptrInt3189, -1152640029630136321, !dbg !1815
  %cusan_rawPtr3192 = inttoptr i64 %cusan_rawPtrInt3191 to ptr, !dbg !1815
  %cusan_isLocalShifted3193 = lshr i64 %cusan_ptrInt3189, 48, !dbg !1815
  %cusan_isLocal3194 = and i64 %cusan_isLocalShifted3193, 1, !dbg !1815
  %cusan_dynOff3195 = mul i64 %cusan_isLocal3194, 8, !dbg !1815
  %cusan_dynOff3196 = add i64 %cusan_dynOff3195, 41, !dbg !1815
  %cusan_ptrEpoch3197 = lshr i64 %cusan_ptrInt3189, 54, !dbg !1815
  %cusan_ptrEpochCast3198 = trunc i64 %cusan_ptrEpoch3197 to i8, !dbg !1815
  %cusan_isEpochInvalid3199 = icmp ugt i8 %cusan_ptrEpochCast3198, %cusan_epochRem, !dbg !1815
  %cusan_isLocali13200 = trunc i64 %cusan_isLocal3194 to i1, !dbg !1815
  %cusan_isEpochInvalidOrPtr3201 = and i1 %cusan_isEpochInvalid3199, %cusan_isLocali13200, !dbg !1815
  %cusan_tagPart3202 = lshr i64 %cusan_ptrInt3189, %cusan_dynOff3196, !dbg !1815
  %cusan_tag3203 = and i64 %cusan_tagPart3202, 63, !dbg !1815
  %cusan_alignMask3204 = shl i64 8, %cusan_tag3203, !dbg !1815
  %cusan_alignMask3205 = sub i64 %cusan_alignMask3204, 1, !dbg !1815
  %cusan_alignMask3206 = xor i64 %cusan_alignMask3205, -1, !dbg !1815
  %cusan_alignedPtrInt3207 = and i64 %cusan_rawPtrInt3191, %cusan_alignMask3206, !dbg !1815
  %cusan_alignedPtr3208 = inttoptr i64 %cusan_alignedPtrInt3207 to ptr, !dbg !1815
  %cusan_exactSize3209 = load i64, ptr %cusan_alignedPtr3208, align 8, !dbg !1815
  %cusan_bound3210 = add i64 %cusan_rawPtrInt3191, 8, !dbg !1815
  %cusan_sizeBound3211 = add i64 %cusan_alignedPtrInt3207, %cusan_exactSize3209, !dbg !1815
  %cusan_isInvalid3212 = icmp ugt i64 %cusan_bound3210, %cusan_sizeBound3211, !dbg !1815
  %cusan_accessOff3213 = sub i64 %cusan_rawPtrInt3191, %cusan_alignedPtrInt3207, !dbg !1815
  %cusan_isInvalidLeft3214 = icmp slt i64 %cusan_accessOff3213, 8, !dbg !1815
  %cusan_isInvalid3215 = or i1 %cusan_isInvalid3212, %cusan_isInvalidLeft3214, !dbg !1815
  %cusan_isInvalidFinal3216 = or i1 %cusan_isInvalid3215, %cusan_isInvalidPtr3190, !dbg !1815
  %cusan_isInvalidOrEpoch3217 = or i1 %cusan_isInvalidFinal3216, %cusan_isEpochInvalidOrPtr3201, !dbg !1815
  br i1 %cusan_isInvalidOrEpoch3217, label %cusan_warn3218, label %mem.cont3219, !dbg !1815, !prof !1618

mem.cont3219:                                     ; preds = %cusan_warn3218, %mem.cont3188
  %284 = load double, ptr %cusan_rawPtr3192, align 8, !dbg !1815, !cusan_instrumented !1604
  %cusan_ptrInt3220 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr201 to i64, !dbg !1818
  %cusan_isInvalidPtr3221 = icmp uge i64 %cusan_ptrInt3220, -9223372036854775808, !dbg !1818
  %cusan_rawPtrInt3222 = and i64 %cusan_ptrInt3220, -1152640029630136321, !dbg !1818
  %cusan_rawPtr3223 = inttoptr i64 %cusan_rawPtrInt3222 to ptr, !dbg !1818
  %cusan_isLocalShifted3224 = lshr i64 %cusan_ptrInt3220, 48, !dbg !1818
  %cusan_isLocal3225 = and i64 %cusan_isLocalShifted3224, 1, !dbg !1818
  %cusan_dynOff3226 = mul i64 %cusan_isLocal3225, 8, !dbg !1818
  %cusan_dynOff3227 = add i64 %cusan_dynOff3226, 41, !dbg !1818
  %cusan_ptrEpoch3228 = lshr i64 %cusan_ptrInt3220, 54, !dbg !1818
  %cusan_ptrEpochCast3229 = trunc i64 %cusan_ptrEpoch3228 to i8, !dbg !1818
  %cusan_isEpochInvalid3230 = icmp ugt i8 %cusan_ptrEpochCast3229, %cusan_epochRem, !dbg !1818
  %cusan_isLocali13231 = trunc i64 %cusan_isLocal3225 to i1, !dbg !1818
  %cusan_isEpochInvalidOrPtr3232 = and i1 %cusan_isEpochInvalid3230, %cusan_isLocali13231, !dbg !1818
  %cusan_tagPart3233 = lshr i64 %cusan_ptrInt3220, %cusan_dynOff3227, !dbg !1818
  %cusan_tag3234 = and i64 %cusan_tagPart3233, 63, !dbg !1818
  %cusan_alignMask3235 = shl i64 8, %cusan_tag3234, !dbg !1818
  %cusan_alignMask3236 = sub i64 %cusan_alignMask3235, 1, !dbg !1818
  %cusan_alignMask3237 = xor i64 %cusan_alignMask3236, -1, !dbg !1818
  %cusan_alignedPtrInt3238 = and i64 %cusan_rawPtrInt3222, %cusan_alignMask3237, !dbg !1818
  %cusan_alignedPtr3239 = inttoptr i64 %cusan_alignedPtrInt3238 to ptr, !dbg !1818
  %cusan_exactSize3240 = load i64, ptr %cusan_alignedPtr3239, align 8, !dbg !1818
  %cusan_bound3241 = add i64 %cusan_rawPtrInt3222, 4, !dbg !1818
  %cusan_sizeBound3242 = add i64 %cusan_alignedPtrInt3238, %cusan_exactSize3240, !dbg !1818
  %cusan_isInvalid3243 = icmp ugt i64 %cusan_bound3241, %cusan_sizeBound3242, !dbg !1818
  %cusan_accessOff3244 = sub i64 %cusan_rawPtrInt3222, %cusan_alignedPtrInt3238, !dbg !1818
  %cusan_isInvalidLeft3245 = icmp slt i64 %cusan_accessOff3244, 8, !dbg !1818
  %cusan_isInvalid3246 = or i1 %cusan_isInvalid3243, %cusan_isInvalidLeft3245, !dbg !1818
  %cusan_isInvalidFinal3247 = or i1 %cusan_isInvalid3246, %cusan_isInvalidPtr3221, !dbg !1818
  %cusan_isInvalidOrEpoch3248 = or i1 %cusan_isInvalidFinal3247, %cusan_isEpochInvalidOrPtr3232, !dbg !1818
  br i1 %cusan_isInvalidOrEpoch3248, label %cusan_warn3249, label %mem.cont3250, !dbg !1818, !prof !1618

mem.cont3250:                                     ; preds = %cusan_warn3249, %mem.cont3219
  %285 = load i32, ptr %cusan_rawPtr3223, align 4, !dbg !1818, !origUse0 !1809, !cusan_instrumented !1604
  %286 = sext i32 %285 to i64, !dbg !1819
  %287 = getelementptr inbounds [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr), i64 0, i64 %286, !dbg !1819
  %cusan_lowerV3251 = ptrtoint ptr %287 to i64, !dbg !1819
  %288 = add i64 %cusan_lowerV3251, 8, !dbg !1819
  %cusan_isInvalidRight3252 = icmp ugt i64 %288, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), i64 800), !dbg !1819
  %cusan_accessOff3253 = sub i64 %cusan_lowerV3251, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), !dbg !1819
  %cusan_isInvalidLeft3254 = icmp slt i64 %cusan_accessOff3253, 0, !dbg !1819
  %cusan_isInvalid3255 = or i1 %cusan_isInvalidRight3252, %cusan_isInvalidLeft3254, !dbg !1819
  br i1 %cusan_isInvalid3255, label %cusan_warn3256, label %mem.cont3257, !dbg !1819, !prof !1618

mem.cont3257:                                     ; preds = %cusan_warn3256, %mem.cont3250
  %289 = load double, ptr %287, align 8, !dbg !1819
  %290 = fmul contract double %284, %289, !dbg !1820
  %cusan_ptrInt3258 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr195 to i64, !dbg !1821
  %cusan_isInvalidPtr3259 = icmp uge i64 %cusan_ptrInt3258, -9223372036854775808, !dbg !1821
  %cusan_rawPtrInt3260 = and i64 %cusan_ptrInt3258, -1152640029630136321, !dbg !1821
  %cusan_rawPtr3261 = inttoptr i64 %cusan_rawPtrInt3260 to ptr, !dbg !1821
  %cusan_isLocalShifted3262 = lshr i64 %cusan_ptrInt3258, 48, !dbg !1821
  %cusan_isLocal3263 = and i64 %cusan_isLocalShifted3262, 1, !dbg !1821
  %cusan_dynOff3264 = mul i64 %cusan_isLocal3263, 8, !dbg !1821
  %cusan_dynOff3265 = add i64 %cusan_dynOff3264, 41, !dbg !1821
  %cusan_ptrEpoch3266 = lshr i64 %cusan_ptrInt3258, 54, !dbg !1821
  %cusan_ptrEpochCast3267 = trunc i64 %cusan_ptrEpoch3266 to i8, !dbg !1821
  %cusan_isEpochInvalid3268 = icmp ugt i8 %cusan_ptrEpochCast3267, %cusan_epochRem, !dbg !1821
  %cusan_isLocali13269 = trunc i64 %cusan_isLocal3263 to i1, !dbg !1821
  %cusan_isEpochInvalidOrPtr3270 = and i1 %cusan_isEpochInvalid3268, %cusan_isLocali13269, !dbg !1821
  %cusan_tagPart3271 = lshr i64 %cusan_ptrInt3258, %cusan_dynOff3265, !dbg !1821
  %cusan_tag3272 = and i64 %cusan_tagPart3271, 63, !dbg !1821
  %cusan_alignMask3273 = shl i64 8, %cusan_tag3272, !dbg !1821
  %cusan_alignMask3274 = sub i64 %cusan_alignMask3273, 1, !dbg !1821
  %cusan_alignMask3275 = xor i64 %cusan_alignMask3274, -1, !dbg !1821
  %cusan_alignedPtrInt3276 = and i64 %cusan_rawPtrInt3260, %cusan_alignMask3275, !dbg !1821
  %cusan_alignedPtr3277 = inttoptr i64 %cusan_alignedPtrInt3276 to ptr, !dbg !1821
  %cusan_exactSize3278 = load i64, ptr %cusan_alignedPtr3277, align 8, !dbg !1821
  %cusan_bound3279 = add i64 %cusan_rawPtrInt3260, 8, !dbg !1821
  %cusan_sizeBound3280 = add i64 %cusan_alignedPtrInt3276, %cusan_exactSize3278, !dbg !1821
  %cusan_isInvalid3281 = icmp ugt i64 %cusan_bound3279, %cusan_sizeBound3280, !dbg !1821
  %cusan_accessOff3282 = sub i64 %cusan_rawPtrInt3260, %cusan_alignedPtrInt3276, !dbg !1821
  %cusan_isInvalidLeft3283 = icmp slt i64 %cusan_accessOff3282, 8, !dbg !1821
  %cusan_isInvalid3284 = or i1 %cusan_isInvalid3281, %cusan_isInvalidLeft3283, !dbg !1821
  %cusan_isInvalidFinal3285 = or i1 %cusan_isInvalid3284, %cusan_isInvalidPtr3259, !dbg !1821
  %cusan_isInvalidOrEpoch3286 = or i1 %cusan_isInvalidFinal3285, %cusan_isEpochInvalidOrPtr3270, !dbg !1821
  br i1 %cusan_isInvalidOrEpoch3286, label %cusan_warn3287, label %mem.cont3288, !dbg !1821, !prof !1618

mem.cont3288:                                     ; preds = %cusan_warn3287, %mem.cont3257
  %291 = load double, ptr %cusan_rawPtr3261, align 8, !dbg !1821, !origUse0 !1805, !cusan_instrumented !1604
  %292 = fadd contract double %291, %290, !dbg !1821
  %cusan_ptrInt3289 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr195 to i64, !dbg !1821
  %cusan_isInvalidPtr3290 = icmp uge i64 %cusan_ptrInt3289, -9223372036854775808, !dbg !1821
  %cusan_rawPtrInt3291 = and i64 %cusan_ptrInt3289, -1152640029630136321, !dbg !1821
  %cusan_rawPtr3292 = inttoptr i64 %cusan_rawPtrInt3291 to ptr, !dbg !1821
  %cusan_isLocalShifted3293 = lshr i64 %cusan_ptrInt3289, 48, !dbg !1821
  %cusan_isLocal3294 = and i64 %cusan_isLocalShifted3293, 1, !dbg !1821
  %cusan_dynOff3295 = mul i64 %cusan_isLocal3294, 8, !dbg !1821
  %cusan_dynOff3296 = add i64 %cusan_dynOff3295, 41, !dbg !1821
  %cusan_ptrEpoch3297 = lshr i64 %cusan_ptrInt3289, 54, !dbg !1821
  %cusan_ptrEpochCast3298 = trunc i64 %cusan_ptrEpoch3297 to i8, !dbg !1821
  %cusan_isEpochInvalid3299 = icmp ugt i8 %cusan_ptrEpochCast3298, %cusan_epochRem, !dbg !1821
  %cusan_isLocali13300 = trunc i64 %cusan_isLocal3294 to i1, !dbg !1821
  %cusan_isEpochInvalidOrPtr3301 = and i1 %cusan_isEpochInvalid3299, %cusan_isLocali13300, !dbg !1821
  %cusan_tagPart3302 = lshr i64 %cusan_ptrInt3289, %cusan_dynOff3296, !dbg !1821
  %cusan_tag3303 = and i64 %cusan_tagPart3302, 63, !dbg !1821
  %cusan_alignMask3304 = shl i64 8, %cusan_tag3303, !dbg !1821
  %cusan_alignMask3305 = sub i64 %cusan_alignMask3304, 1, !dbg !1821
  %cusan_alignMask3306 = xor i64 %cusan_alignMask3305, -1, !dbg !1821
  %cusan_alignedPtrInt3307 = and i64 %cusan_rawPtrInt3291, %cusan_alignMask3306, !dbg !1821
  %cusan_alignedPtr3308 = inttoptr i64 %cusan_alignedPtrInt3307 to ptr, !dbg !1821
  %cusan_exactSize3309 = load i64, ptr %cusan_alignedPtr3308, align 8, !dbg !1821
  %cusan_bound3310 = add i64 %cusan_rawPtrInt3291, 8, !dbg !1821
  %cusan_sizeBound3311 = add i64 %cusan_alignedPtrInt3307, %cusan_exactSize3309, !dbg !1821
  %cusan_isInvalid3312 = icmp ugt i64 %cusan_bound3310, %cusan_sizeBound3311, !dbg !1821
  %cusan_accessOff3313 = sub i64 %cusan_rawPtrInt3291, %cusan_alignedPtrInt3307, !dbg !1821
  %cusan_isInvalidLeft3314 = icmp slt i64 %cusan_accessOff3313, 8, !dbg !1821
  %cusan_isInvalid3315 = or i1 %cusan_isInvalid3312, %cusan_isInvalidLeft3314, !dbg !1821
  %cusan_isInvalidFinal3316 = or i1 %cusan_isInvalid3315, %cusan_isInvalidPtr3290, !dbg !1821
  %cusan_isInvalidOrEpoch3317 = or i1 %cusan_isInvalidFinal3316, %cusan_isEpochInvalidOrPtr3301, !dbg !1821
  br i1 %cusan_isInvalidOrEpoch3317, label %cusan_warn3318, label %mem.cont3319, !dbg !1821, !prof !1618

mem.cont3319:                                     ; preds = %cusan_warn3318, %mem.cont3288
  store double %292, ptr %cusan_rawPtr3292, align 8, !dbg !1821, !origUse1 !1805, !cusan_instrumented !1604
  br label %293, !dbg !1822

293:                                              ; preds = %mem.cont3319
  %cusan_ptrInt3320 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr201 to i64, !dbg !1823
  %cusan_isInvalidPtr3321 = icmp uge i64 %cusan_ptrInt3320, -9223372036854775808, !dbg !1823
  %cusan_rawPtrInt3322 = and i64 %cusan_ptrInt3320, -1152640029630136321, !dbg !1823
  %cusan_rawPtr3323 = inttoptr i64 %cusan_rawPtrInt3322 to ptr, !dbg !1823
  %cusan_isLocalShifted3324 = lshr i64 %cusan_ptrInt3320, 48, !dbg !1823
  %cusan_isLocal3325 = and i64 %cusan_isLocalShifted3324, 1, !dbg !1823
  %cusan_dynOff3326 = mul i64 %cusan_isLocal3325, 8, !dbg !1823
  %cusan_dynOff3327 = add i64 %cusan_dynOff3326, 41, !dbg !1823
  %cusan_ptrEpoch3328 = lshr i64 %cusan_ptrInt3320, 54, !dbg !1823
  %cusan_ptrEpochCast3329 = trunc i64 %cusan_ptrEpoch3328 to i8, !dbg !1823
  %cusan_isEpochInvalid3330 = icmp ugt i8 %cusan_ptrEpochCast3329, %cusan_epochRem, !dbg !1823
  %cusan_isLocali13331 = trunc i64 %cusan_isLocal3325 to i1, !dbg !1823
  %cusan_isEpochInvalidOrPtr3332 = and i1 %cusan_isEpochInvalid3330, %cusan_isLocali13331, !dbg !1823
  %cusan_tagPart3333 = lshr i64 %cusan_ptrInt3320, %cusan_dynOff3327, !dbg !1823
  %cusan_tag3334 = and i64 %cusan_tagPart3333, 63, !dbg !1823
  %cusan_alignMask3335 = shl i64 8, %cusan_tag3334, !dbg !1823
  %cusan_alignMask3336 = sub i64 %cusan_alignMask3335, 1, !dbg !1823
  %cusan_alignMask3337 = xor i64 %cusan_alignMask3336, -1, !dbg !1823
  %cusan_alignedPtrInt3338 = and i64 %cusan_rawPtrInt3322, %cusan_alignMask3337, !dbg !1823
  %cusan_alignedPtr3339 = inttoptr i64 %cusan_alignedPtrInt3338 to ptr, !dbg !1823
  %cusan_exactSize3340 = load i64, ptr %cusan_alignedPtr3339, align 8, !dbg !1823
  %cusan_bound3341 = add i64 %cusan_rawPtrInt3322, 4, !dbg !1823
  %cusan_sizeBound3342 = add i64 %cusan_alignedPtrInt3338, %cusan_exactSize3340, !dbg !1823
  %cusan_isInvalid3343 = icmp ugt i64 %cusan_bound3341, %cusan_sizeBound3342, !dbg !1823
  %cusan_accessOff3344 = sub i64 %cusan_rawPtrInt3322, %cusan_alignedPtrInt3338, !dbg !1823
  %cusan_isInvalidLeft3345 = icmp slt i64 %cusan_accessOff3344, 8, !dbg !1823
  %cusan_isInvalid3346 = or i1 %cusan_isInvalid3343, %cusan_isInvalidLeft3345, !dbg !1823
  %cusan_isInvalidFinal3347 = or i1 %cusan_isInvalid3346, %cusan_isInvalidPtr3321, !dbg !1823
  %cusan_isInvalidOrEpoch3348 = or i1 %cusan_isInvalidFinal3347, %cusan_isEpochInvalidOrPtr3332, !dbg !1823
  br i1 %cusan_isInvalidOrEpoch3348, label %cusan_warn3349, label %mem.cont3350, !dbg !1823, !prof !1618

mem.cont3350:                                     ; preds = %cusan_warn3349, %293
  %294 = load i32, ptr %cusan_rawPtr3323, align 4, !dbg !1823, !origUse0 !1809, !cusan_instrumented !1604
  %295 = add nsw i32 %294, 1, !dbg !1823
  %cusan_ptrInt3351 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr201 to i64, !dbg !1823
  %cusan_isInvalidPtr3352 = icmp uge i64 %cusan_ptrInt3351, -9223372036854775808, !dbg !1823
  %cusan_rawPtrInt3353 = and i64 %cusan_ptrInt3351, -1152640029630136321, !dbg !1823
  %cusan_rawPtr3354 = inttoptr i64 %cusan_rawPtrInt3353 to ptr, !dbg !1823
  %cusan_isLocalShifted3355 = lshr i64 %cusan_ptrInt3351, 48, !dbg !1823
  %cusan_isLocal3356 = and i64 %cusan_isLocalShifted3355, 1, !dbg !1823
  %cusan_dynOff3357 = mul i64 %cusan_isLocal3356, 8, !dbg !1823
  %cusan_dynOff3358 = add i64 %cusan_dynOff3357, 41, !dbg !1823
  %cusan_ptrEpoch3359 = lshr i64 %cusan_ptrInt3351, 54, !dbg !1823
  %cusan_ptrEpochCast3360 = trunc i64 %cusan_ptrEpoch3359 to i8, !dbg !1823
  %cusan_isEpochInvalid3361 = icmp ugt i8 %cusan_ptrEpochCast3360, %cusan_epochRem, !dbg !1823
  %cusan_isLocali13362 = trunc i64 %cusan_isLocal3356 to i1, !dbg !1823
  %cusan_isEpochInvalidOrPtr3363 = and i1 %cusan_isEpochInvalid3361, %cusan_isLocali13362, !dbg !1823
  %cusan_tagPart3364 = lshr i64 %cusan_ptrInt3351, %cusan_dynOff3358, !dbg !1823
  %cusan_tag3365 = and i64 %cusan_tagPart3364, 63, !dbg !1823
  %cusan_alignMask3366 = shl i64 8, %cusan_tag3365, !dbg !1823
  %cusan_alignMask3367 = sub i64 %cusan_alignMask3366, 1, !dbg !1823
  %cusan_alignMask3368 = xor i64 %cusan_alignMask3367, -1, !dbg !1823
  %cusan_alignedPtrInt3369 = and i64 %cusan_rawPtrInt3353, %cusan_alignMask3368, !dbg !1823
  %cusan_alignedPtr3370 = inttoptr i64 %cusan_alignedPtrInt3369 to ptr, !dbg !1823
  %cusan_exactSize3371 = load i64, ptr %cusan_alignedPtr3370, align 8, !dbg !1823
  %cusan_bound3372 = add i64 %cusan_rawPtrInt3353, 4, !dbg !1823
  %cusan_sizeBound3373 = add i64 %cusan_alignedPtrInt3369, %cusan_exactSize3371, !dbg !1823
  %cusan_isInvalid3374 = icmp ugt i64 %cusan_bound3372, %cusan_sizeBound3373, !dbg !1823
  %cusan_accessOff3375 = sub i64 %cusan_rawPtrInt3353, %cusan_alignedPtrInt3369, !dbg !1823
  %cusan_isInvalidLeft3376 = icmp slt i64 %cusan_accessOff3375, 8, !dbg !1823
  %cusan_isInvalid3377 = or i1 %cusan_isInvalid3374, %cusan_isInvalidLeft3376, !dbg !1823
  %cusan_isInvalidFinal3378 = or i1 %cusan_isInvalid3377, %cusan_isInvalidPtr3352, !dbg !1823
  %cusan_isInvalidOrEpoch3379 = or i1 %cusan_isInvalidFinal3378, %cusan_isEpochInvalidOrPtr3363, !dbg !1823
  br i1 %cusan_isInvalidOrEpoch3379, label %cusan_warn3380, label %mem.cont3381, !dbg !1823, !prof !1618

mem.cont3381:                                     ; preds = %cusan_warn3380, %mem.cont3350
  store i32 %295, ptr %cusan_rawPtr3354, align 4, !dbg !1823, !origUse1 !1809, !cusan_instrumented !1604
  br label %276, !dbg !1824, !llvm.loop !1825

296:                                              ; preds = %mem.cont3126
  %cusan_ptrInt3382 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr195 to i64, !dbg !1828
  %cusan_isInvalidPtr3383 = icmp uge i64 %cusan_ptrInt3382, -9223372036854775808, !dbg !1828
  %cusan_rawPtrInt3384 = and i64 %cusan_ptrInt3382, -1152640029630136321, !dbg !1828
  %cusan_rawPtr3385 = inttoptr i64 %cusan_rawPtrInt3384 to ptr, !dbg !1828
  %cusan_isLocalShifted3386 = lshr i64 %cusan_ptrInt3382, 48, !dbg !1828
  %cusan_isLocal3387 = and i64 %cusan_isLocalShifted3386, 1, !dbg !1828
  %cusan_dynOff3388 = mul i64 %cusan_isLocal3387, 8, !dbg !1828
  %cusan_dynOff3389 = add i64 %cusan_dynOff3388, 41, !dbg !1828
  %cusan_ptrEpoch3390 = lshr i64 %cusan_ptrInt3382, 54, !dbg !1828
  %cusan_ptrEpochCast3391 = trunc i64 %cusan_ptrEpoch3390 to i8, !dbg !1828
  %cusan_isEpochInvalid3392 = icmp ugt i8 %cusan_ptrEpochCast3391, %cusan_epochRem, !dbg !1828
  %cusan_isLocali13393 = trunc i64 %cusan_isLocal3387 to i1, !dbg !1828
  %cusan_isEpochInvalidOrPtr3394 = and i1 %cusan_isEpochInvalid3392, %cusan_isLocali13393, !dbg !1828
  %cusan_tagPart3395 = lshr i64 %cusan_ptrInt3382, %cusan_dynOff3389, !dbg !1828
  %cusan_tag3396 = and i64 %cusan_tagPart3395, 63, !dbg !1828
  %cusan_alignMask3397 = shl i64 8, %cusan_tag3396, !dbg !1828
  %cusan_alignMask3398 = sub i64 %cusan_alignMask3397, 1, !dbg !1828
  %cusan_alignMask3399 = xor i64 %cusan_alignMask3398, -1, !dbg !1828
  %cusan_alignedPtrInt3400 = and i64 %cusan_rawPtrInt3384, %cusan_alignMask3399, !dbg !1828
  %cusan_alignedPtr3401 = inttoptr i64 %cusan_alignedPtrInt3400 to ptr, !dbg !1828
  %cusan_exactSize3402 = load i64, ptr %cusan_alignedPtr3401, align 8, !dbg !1828
  %cusan_bound3403 = add i64 %cusan_rawPtrInt3384, 8, !dbg !1828
  %cusan_sizeBound3404 = add i64 %cusan_alignedPtrInt3400, %cusan_exactSize3402, !dbg !1828
  %cusan_isInvalid3405 = icmp ugt i64 %cusan_bound3403, %cusan_sizeBound3404, !dbg !1828
  %cusan_accessOff3406 = sub i64 %cusan_rawPtrInt3384, %cusan_alignedPtrInt3400, !dbg !1828
  %cusan_isInvalidLeft3407 = icmp slt i64 %cusan_accessOff3406, 8, !dbg !1828
  %cusan_isInvalid3408 = or i1 %cusan_isInvalid3405, %cusan_isInvalidLeft3407, !dbg !1828
  %cusan_isInvalidFinal3409 = or i1 %cusan_isInvalid3408, %cusan_isInvalidPtr3383, !dbg !1828
  %cusan_isInvalidOrEpoch3410 = or i1 %cusan_isInvalidFinal3409, %cusan_isEpochInvalidOrPtr3394, !dbg !1828
  br i1 %cusan_isInvalidOrEpoch3410, label %cusan_warn3411, label %mem.cont3412, !dbg !1828, !prof !1618

mem.cont3412:                                     ; preds = %cusan_warn3411, %296
  %297 = load double, ptr %cusan_rawPtr3385, align 8, !dbg !1828, !origUse0 !1805, !cusan_instrumented !1604
  %cusan_ptrInt3413 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr111 to i64, !dbg !1829
  %cusan_isInvalidPtr3414 = icmp uge i64 %cusan_ptrInt3413, -9223372036854775808, !dbg !1829
  %cusan_rawPtrInt3415 = and i64 %cusan_ptrInt3413, -1152640029630136321, !dbg !1829
  %cusan_rawPtr3416 = inttoptr i64 %cusan_rawPtrInt3415 to ptr, !dbg !1829
  %cusan_isLocalShifted3417 = lshr i64 %cusan_ptrInt3413, 48, !dbg !1829
  %cusan_isLocal3418 = and i64 %cusan_isLocalShifted3417, 1, !dbg !1829
  %cusan_dynOff3419 = mul i64 %cusan_isLocal3418, 8, !dbg !1829
  %cusan_dynOff3420 = add i64 %cusan_dynOff3419, 41, !dbg !1829
  %cusan_ptrEpoch3421 = lshr i64 %cusan_ptrInt3413, 54, !dbg !1829
  %cusan_ptrEpochCast3422 = trunc i64 %cusan_ptrEpoch3421 to i8, !dbg !1829
  %cusan_isEpochInvalid3423 = icmp ugt i8 %cusan_ptrEpochCast3422, %cusan_epochRem, !dbg !1829
  %cusan_isLocali13424 = trunc i64 %cusan_isLocal3418 to i1, !dbg !1829
  %cusan_isEpochInvalidOrPtr3425 = and i1 %cusan_isEpochInvalid3423, %cusan_isLocali13424, !dbg !1829
  %cusan_tagPart3426 = lshr i64 %cusan_ptrInt3413, %cusan_dynOff3420, !dbg !1829
  %cusan_tag3427 = and i64 %cusan_tagPart3426, 63, !dbg !1829
  %cusan_alignMask3428 = shl i64 8, %cusan_tag3427, !dbg !1829
  %cusan_alignMask3429 = sub i64 %cusan_alignMask3428, 1, !dbg !1829
  %cusan_alignMask3430 = xor i64 %cusan_alignMask3429, -1, !dbg !1829
  %cusan_alignedPtrInt3431 = and i64 %cusan_rawPtrInt3415, %cusan_alignMask3430, !dbg !1829
  %cusan_alignedPtr3432 = inttoptr i64 %cusan_alignedPtrInt3431 to ptr, !dbg !1829
  %cusan_exactSize3433 = load i64, ptr %cusan_alignedPtr3432, align 8, !dbg !1829
  %cusan_bound3434 = add i64 %cusan_rawPtrInt3415, 8, !dbg !1829
  %cusan_sizeBound3435 = add i64 %cusan_alignedPtrInt3431, %cusan_exactSize3433, !dbg !1829
  %cusan_isInvalid3436 = icmp ugt i64 %cusan_bound3434, %cusan_sizeBound3435, !dbg !1829
  %cusan_accessOff3437 = sub i64 %cusan_rawPtrInt3415, %cusan_alignedPtrInt3431, !dbg !1829
  %cusan_isInvalidLeft3438 = icmp slt i64 %cusan_accessOff3437, 8, !dbg !1829
  %cusan_isInvalid3439 = or i1 %cusan_isInvalid3436, %cusan_isInvalidLeft3438, !dbg !1829
  %cusan_isInvalidFinal3440 = or i1 %cusan_isInvalid3439, %cusan_isInvalidPtr3414, !dbg !1829
  %cusan_isInvalidOrEpoch3441 = or i1 %cusan_isInvalidFinal3440, %cusan_isEpochInvalidOrPtr3425, !dbg !1829
  br i1 %cusan_isInvalidOrEpoch3441, label %cusan_warn3442, label %mem.cont3443, !dbg !1829, !prof !1618

mem.cont3443:                                     ; preds = %cusan_warn3442, %mem.cont3412
  %298 = load ptr, ptr %cusan_rawPtr3416, align 8, !dbg !1829, !origUse0 !1679, !cusan_instrumented !1604
  %299 = getelementptr inbounds nuw double, ptr %298, i64 0, !dbg !1829
  %cusan_origPtrInt445 = ptrtoint ptr %298 to i64, !dbg !1830
  %cusan_gepPtrInt446 = ptrtoint ptr %299 to i64, !dbg !1830
  %cusan_isLocalShifted447 = lshr i64 %cusan_origPtrInt445, 48, !dbg !1830
  %cusan_isLocal448 = and i64 %cusan_isLocalShifted447, 1, !dbg !1830
  %cusan_dynOff449 = mul i64 %cusan_isLocal448, 8, !dbg !1830
  %cusan_dynOff450 = add i64 %cusan_dynOff449, 41, !dbg !1830
  %cusan_tagPart451 = lshr i64 %cusan_origPtrInt445, %cusan_dynOff450, !dbg !1830
  %cusan_tag452 = and i64 %cusan_tagPart451, 63, !dbg !1830
  %cusan_shiftBaseSize453 = add i64 %cusan_tag452, 3, !dbg !1830
  %cusan_leastBits454 = xor i64 %cusan_origPtrInt445, %cusan_gepPtrInt446, !dbg !1830
  %cusan_isInvalid455 = lshr i64 %cusan_leastBits454, %cusan_shiftBaseSize453, !dbg !1830
  %cusan_isInvalidCmp456 = icmp ugt i64 %cusan_isInvalid455, 0, !dbg !1830
  %cusan_isInvalidZExt457 = zext i1 %cusan_isInvalidCmp456 to i64, !dbg !1830
  %cusan_isInvalidShifted458 = shl i64 %cusan_isInvalidZExt457, 63, !dbg !1830
  %cusan_newGEPInt459 = or i64 %cusan_gepPtrInt446, %cusan_isInvalidShifted458, !dbg !1830
  %cusan_newGEP460 = inttoptr i64 %cusan_newGEPInt459 to ptr, !dbg !1830
  %cusan_ptrInt3444 = ptrtoint ptr %cusan_newGEP460 to i64, !dbg !1830
  %cusan_isInvalidPtr3445 = icmp uge i64 %cusan_ptrInt3444, -9223372036854775808, !dbg !1830
  %cusan_rawPtrInt3446 = and i64 %cusan_ptrInt3444, -1152640029630136321, !dbg !1830
  %cusan_rawPtr3447 = inttoptr i64 %cusan_rawPtrInt3446 to ptr, !dbg !1830
  %cusan_isLocalShifted3448 = lshr i64 %cusan_ptrInt3444, 48, !dbg !1830
  %cusan_isLocal3449 = and i64 %cusan_isLocalShifted3448, 1, !dbg !1830
  %cusan_dynOff3450 = mul i64 %cusan_isLocal3449, 8, !dbg !1830
  %cusan_dynOff3451 = add i64 %cusan_dynOff3450, 41, !dbg !1830
  %cusan_ptrEpoch3452 = lshr i64 %cusan_ptrInt3444, 54, !dbg !1830
  %cusan_ptrEpochCast3453 = trunc i64 %cusan_ptrEpoch3452 to i8, !dbg !1830
  %cusan_isEpochInvalid3454 = icmp ugt i8 %cusan_ptrEpochCast3453, %cusan_epochRem, !dbg !1830
  %cusan_isLocali13455 = trunc i64 %cusan_isLocal3449 to i1, !dbg !1830
  %cusan_isEpochInvalidOrPtr3456 = and i1 %cusan_isEpochInvalid3454, %cusan_isLocali13455, !dbg !1830
  %cusan_tagPart3457 = lshr i64 %cusan_ptrInt3444, %cusan_dynOff3451, !dbg !1830
  %cusan_tag3458 = and i64 %cusan_tagPart3457, 63, !dbg !1830
  %cusan_alignMask3459 = shl i64 8, %cusan_tag3458, !dbg !1830
  %cusan_alignMask3460 = sub i64 %cusan_alignMask3459, 1, !dbg !1830
  %cusan_alignMask3461 = xor i64 %cusan_alignMask3460, -1, !dbg !1830
  %cusan_alignedPtrInt3462 = and i64 %cusan_rawPtrInt3446, %cusan_alignMask3461, !dbg !1830
  %cusan_alignedPtr3463 = inttoptr i64 %cusan_alignedPtrInt3462 to ptr, !dbg !1830
  %cusan_exactSize3464 = load i64, ptr %cusan_alignedPtr3463, align 8, !dbg !1830
  %cusan_bound3465 = add i64 %cusan_rawPtrInt3446, 8, !dbg !1830
  %cusan_sizeBound3466 = add i64 %cusan_alignedPtrInt3462, %cusan_exactSize3464, !dbg !1830
  %cusan_isInvalid3467 = icmp ugt i64 %cusan_bound3465, %cusan_sizeBound3466, !dbg !1830
  %cusan_accessOff3468 = sub i64 %cusan_rawPtrInt3446, %cusan_alignedPtrInt3462, !dbg !1830
  %cusan_isInvalidLeft3469 = icmp slt i64 %cusan_accessOff3468, 8, !dbg !1830
  %cusan_isInvalid3470 = or i1 %cusan_isInvalid3467, %cusan_isInvalidLeft3469, !dbg !1830
  %cusan_isInvalidFinal3471 = or i1 %cusan_isInvalid3470, %cusan_isInvalidPtr3445, !dbg !1830
  %cusan_isInvalidOrEpoch3472 = or i1 %cusan_isInvalidFinal3471, %cusan_isEpochInvalidOrPtr3456, !dbg !1830
  br i1 %cusan_isInvalidOrEpoch3472, label %cusan_warn3473, label %mem.cont3474, !dbg !1830, !prof !1618

mem.cont3474:                                     ; preds = %cusan_warn3473, %mem.cont3443
  store double %297, ptr %cusan_rawPtr3447, align 8, !dbg !1830, !cusan_instrumented !1604
  br label %300, !dbg !1831

300:                                              ; preds = %mem.cont3474, %mem.cont2971
  call void @llvm.nvvm.barrier0(), !dbg !1832
    #dbg_declare(ptr %62, !1833, !DIExpression(), !1835)
  %cusan_ptrInt3475 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1835
  %cusan_isInvalidPtr3476 = icmp uge i64 %cusan_ptrInt3475, -9223372036854775808, !dbg !1835
  %cusan_rawPtrInt3477 = and i64 %cusan_ptrInt3475, -1152640029630136321, !dbg !1835
  %cusan_rawPtr3478 = inttoptr i64 %cusan_rawPtrInt3477 to ptr, !dbg !1835
  %cusan_isLocalShifted3479 = lshr i64 %cusan_ptrInt3475, 48, !dbg !1835
  %cusan_isLocal3480 = and i64 %cusan_isLocalShifted3479, 1, !dbg !1835
  %cusan_dynOff3481 = mul i64 %cusan_isLocal3480, 8, !dbg !1835
  %cusan_dynOff3482 = add i64 %cusan_dynOff3481, 41, !dbg !1835
  %cusan_ptrEpoch3483 = lshr i64 %cusan_ptrInt3475, 54, !dbg !1835
  %cusan_ptrEpochCast3484 = trunc i64 %cusan_ptrEpoch3483 to i8, !dbg !1835
  %cusan_isEpochInvalid3485 = icmp ugt i8 %cusan_ptrEpochCast3484, %cusan_epochRem, !dbg !1835
  %cusan_isLocali13486 = trunc i64 %cusan_isLocal3480 to i1, !dbg !1835
  %cusan_isEpochInvalidOrPtr3487 = and i1 %cusan_isEpochInvalid3485, %cusan_isLocali13486, !dbg !1835
  %cusan_tagPart3488 = lshr i64 %cusan_ptrInt3475, %cusan_dynOff3482, !dbg !1835
  %cusan_tag3489 = and i64 %cusan_tagPart3488, 63, !dbg !1835
  %cusan_alignMask3490 = shl i64 8, %cusan_tag3489, !dbg !1835
  %cusan_alignMask3491 = sub i64 %cusan_alignMask3490, 1, !dbg !1835
  %cusan_alignMask3492 = xor i64 %cusan_alignMask3491, -1, !dbg !1835
  %cusan_alignedPtrInt3493 = and i64 %cusan_rawPtrInt3477, %cusan_alignMask3492, !dbg !1835
  %cusan_alignedPtr3494 = inttoptr i64 %cusan_alignedPtrInt3493 to ptr, !dbg !1835
  %cusan_exactSize3495 = load i64, ptr %cusan_alignedPtr3494, align 8, !dbg !1835
  %cusan_bound3496 = add i64 %cusan_rawPtrInt3477, 4, !dbg !1835
  %cusan_sizeBound3497 = add i64 %cusan_alignedPtrInt3493, %cusan_exactSize3495, !dbg !1835
  %cusan_isInvalid3498 = icmp ugt i64 %cusan_bound3496, %cusan_sizeBound3497, !dbg !1835
  %cusan_accessOff3499 = sub i64 %cusan_rawPtrInt3477, %cusan_alignedPtrInt3493, !dbg !1835
  %cusan_isInvalidLeft3500 = icmp slt i64 %cusan_accessOff3499, 8, !dbg !1835
  %cusan_isInvalid3501 = or i1 %cusan_isInvalid3498, %cusan_isInvalidLeft3500, !dbg !1835
  %cusan_isInvalidFinal3502 = or i1 %cusan_isInvalid3501, %cusan_isInvalidPtr3476, !dbg !1835
  %cusan_isInvalidOrEpoch3503 = or i1 %cusan_isInvalidFinal3502, %cusan_isEpochInvalidOrPtr3487, !dbg !1835
  br i1 %cusan_isInvalidOrEpoch3503, label %cusan_warn3504, label %mem.cont3505, !dbg !1835, !prof !1618

mem.cont3505:                                     ; preds = %cusan_warn3504, %300
  store i32 0, ptr %cusan_rawPtr3478, align 4, !dbg !1835, !origUse1 !1836, !cusan_instrumented !1604
  br label %301, !dbg !1837

301:                                              ; preds = %mem.cont4494, %mem.cont3505
  %cusan_ptrInt3506 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1838
  %cusan_isInvalidPtr3507 = icmp uge i64 %cusan_ptrInt3506, -9223372036854775808, !dbg !1838
  %cusan_rawPtrInt3508 = and i64 %cusan_ptrInt3506, -1152640029630136321, !dbg !1838
  %cusan_rawPtr3509 = inttoptr i64 %cusan_rawPtrInt3508 to ptr, !dbg !1838
  %cusan_isLocalShifted3510 = lshr i64 %cusan_ptrInt3506, 48, !dbg !1838
  %cusan_isLocal3511 = and i64 %cusan_isLocalShifted3510, 1, !dbg !1838
  %cusan_dynOff3512 = mul i64 %cusan_isLocal3511, 8, !dbg !1838
  %cusan_dynOff3513 = add i64 %cusan_dynOff3512, 41, !dbg !1838
  %cusan_ptrEpoch3514 = lshr i64 %cusan_ptrInt3506, 54, !dbg !1838
  %cusan_ptrEpochCast3515 = trunc i64 %cusan_ptrEpoch3514 to i8, !dbg !1838
  %cusan_isEpochInvalid3516 = icmp ugt i8 %cusan_ptrEpochCast3515, %cusan_epochRem, !dbg !1838
  %cusan_isLocali13517 = trunc i64 %cusan_isLocal3511 to i1, !dbg !1838
  %cusan_isEpochInvalidOrPtr3518 = and i1 %cusan_isEpochInvalid3516, %cusan_isLocali13517, !dbg !1838
  %cusan_tagPart3519 = lshr i64 %cusan_ptrInt3506, %cusan_dynOff3513, !dbg !1838
  %cusan_tag3520 = and i64 %cusan_tagPart3519, 63, !dbg !1838
  %cusan_alignMask3521 = shl i64 8, %cusan_tag3520, !dbg !1838
  %cusan_alignMask3522 = sub i64 %cusan_alignMask3521, 1, !dbg !1838
  %cusan_alignMask3523 = xor i64 %cusan_alignMask3522, -1, !dbg !1838
  %cusan_alignedPtrInt3524 = and i64 %cusan_rawPtrInt3508, %cusan_alignMask3523, !dbg !1838
  %cusan_alignedPtr3525 = inttoptr i64 %cusan_alignedPtrInt3524 to ptr, !dbg !1838
  %cusan_exactSize3526 = load i64, ptr %cusan_alignedPtr3525, align 8, !dbg !1838
  %cusan_bound3527 = add i64 %cusan_rawPtrInt3508, 4, !dbg !1838
  %cusan_sizeBound3528 = add i64 %cusan_alignedPtrInt3524, %cusan_exactSize3526, !dbg !1838
  %cusan_isInvalid3529 = icmp ugt i64 %cusan_bound3527, %cusan_sizeBound3528, !dbg !1838
  %cusan_accessOff3530 = sub i64 %cusan_rawPtrInt3508, %cusan_alignedPtrInt3524, !dbg !1838
  %cusan_isInvalidLeft3531 = icmp slt i64 %cusan_accessOff3530, 8, !dbg !1838
  %cusan_isInvalid3532 = or i1 %cusan_isInvalid3529, %cusan_isInvalidLeft3531, !dbg !1838
  %cusan_isInvalidFinal3533 = or i1 %cusan_isInvalid3532, %cusan_isInvalidPtr3507, !dbg !1838
  %cusan_isInvalidOrEpoch3534 = or i1 %cusan_isInvalidFinal3533, %cusan_isEpochInvalidOrPtr3518, !dbg !1838
  br i1 %cusan_isInvalidOrEpoch3534, label %cusan_warn3535, label %mem.cont3536, !dbg !1838, !prof !1618

mem.cont3536:                                     ; preds = %cusan_warn3535, %301
  %302 = load i32, ptr %cusan_rawPtr3509, align 4, !dbg !1838, !origUse0 !1836, !cusan_instrumented !1604
  %303 = icmp slt i32 %302, 100, !dbg !1840
  br i1 %303, label %304, label %372, !dbg !1841

304:                                              ; preds = %mem.cont3536
  %cusan_ptrInt3537 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1842
  %cusan_isInvalidPtr3538 = icmp uge i64 %cusan_ptrInt3537, -9223372036854775808, !dbg !1842
  %cusan_rawPtrInt3539 = and i64 %cusan_ptrInt3537, -1152640029630136321, !dbg !1842
  %cusan_rawPtr3540 = inttoptr i64 %cusan_rawPtrInt3539 to ptr, !dbg !1842
  %cusan_isLocalShifted3541 = lshr i64 %cusan_ptrInt3537, 48, !dbg !1842
  %cusan_isLocal3542 = and i64 %cusan_isLocalShifted3541, 1, !dbg !1842
  %cusan_dynOff3543 = mul i64 %cusan_isLocal3542, 8, !dbg !1842
  %cusan_dynOff3544 = add i64 %cusan_dynOff3543, 41, !dbg !1842
  %cusan_ptrEpoch3545 = lshr i64 %cusan_ptrInt3537, 54, !dbg !1842
  %cusan_ptrEpochCast3546 = trunc i64 %cusan_ptrEpoch3545 to i8, !dbg !1842
  %cusan_isEpochInvalid3547 = icmp ugt i8 %cusan_ptrEpochCast3546, %cusan_epochRem, !dbg !1842
  %cusan_isLocali13548 = trunc i64 %cusan_isLocal3542 to i1, !dbg !1842
  %cusan_isEpochInvalidOrPtr3549 = and i1 %cusan_isEpochInvalid3547, %cusan_isLocali13548, !dbg !1842
  %cusan_tagPart3550 = lshr i64 %cusan_ptrInt3537, %cusan_dynOff3544, !dbg !1842
  %cusan_tag3551 = and i64 %cusan_tagPart3550, 63, !dbg !1842
  %cusan_alignMask3552 = shl i64 8, %cusan_tag3551, !dbg !1842
  %cusan_alignMask3553 = sub i64 %cusan_alignMask3552, 1, !dbg !1842
  %cusan_alignMask3554 = xor i64 %cusan_alignMask3553, -1, !dbg !1842
  %cusan_alignedPtrInt3555 = and i64 %cusan_rawPtrInt3539, %cusan_alignMask3554, !dbg !1842
  %cusan_alignedPtr3556 = inttoptr i64 %cusan_alignedPtrInt3555 to ptr, !dbg !1842
  %cusan_exactSize3557 = load i64, ptr %cusan_alignedPtr3556, align 8, !dbg !1842
  %cusan_bound3558 = add i64 %cusan_rawPtrInt3539, 4, !dbg !1842
  %cusan_sizeBound3559 = add i64 %cusan_alignedPtrInt3555, %cusan_exactSize3557, !dbg !1842
  %cusan_isInvalid3560 = icmp ugt i64 %cusan_bound3558, %cusan_sizeBound3559, !dbg !1842
  %cusan_accessOff3561 = sub i64 %cusan_rawPtrInt3539, %cusan_alignedPtrInt3555, !dbg !1842
  %cusan_isInvalidLeft3562 = icmp slt i64 %cusan_accessOff3561, 8, !dbg !1842
  %cusan_isInvalid3563 = or i1 %cusan_isInvalid3560, %cusan_isInvalidLeft3562, !dbg !1842
  %cusan_isInvalidFinal3564 = or i1 %cusan_isInvalid3563, %cusan_isInvalidPtr3538, !dbg !1842
  %cusan_isInvalidOrEpoch3565 = or i1 %cusan_isInvalidFinal3564, %cusan_isEpochInvalidOrPtr3549, !dbg !1842
  br i1 %cusan_isInvalidOrEpoch3565, label %cusan_warn3566, label %mem.cont3567, !dbg !1842, !prof !1618

mem.cont3567:                                     ; preds = %cusan_warn3566, %304
  %305 = load i32, ptr %cusan_rawPtr3540, align 4, !dbg !1842, !origUse0 !1836, !cusan_instrumented !1604
  %306 = sext i32 %305 to i64, !dbg !1844
  %307 = getelementptr inbounds [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr), i64 0, i64 %306, !dbg !1844
  %cusan_lowerV3568 = ptrtoint ptr %307 to i64, !dbg !1844
  %308 = add i64 %cusan_lowerV3568, 8, !dbg !1844
  %cusan_isInvalidRight3569 = icmp ugt i64 %308, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), i64 800), !dbg !1844
  %cusan_accessOff3570 = sub i64 %cusan_lowerV3568, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), !dbg !1844
  %cusan_isInvalidLeft3571 = icmp slt i64 %cusan_accessOff3570, 0, !dbg !1844
  %cusan_isInvalid3572 = or i1 %cusan_isInvalidRight3569, %cusan_isInvalidLeft3571, !dbg !1844
  br i1 %cusan_isInvalid3572, label %cusan_warn3573, label %mem.cont3574, !dbg !1844, !prof !1618

mem.cont3574:                                     ; preds = %cusan_warn3573, %mem.cont3567
  %309 = load double, ptr %307, align 8, !dbg !1844
  %cusan_ptrInt3575 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr69 to i64, !dbg !1845
  %cusan_isInvalidPtr3576 = icmp uge i64 %cusan_ptrInt3575, -9223372036854775808, !dbg !1845
  %cusan_rawPtrInt3577 = and i64 %cusan_ptrInt3575, -1152640029630136321, !dbg !1845
  %cusan_rawPtr3578 = inttoptr i64 %cusan_rawPtrInt3577 to ptr, !dbg !1845
  %cusan_isLocalShifted3579 = lshr i64 %cusan_ptrInt3575, 48, !dbg !1845
  %cusan_isLocal3580 = and i64 %cusan_isLocalShifted3579, 1, !dbg !1845
  %cusan_dynOff3581 = mul i64 %cusan_isLocal3580, 8, !dbg !1845
  %cusan_dynOff3582 = add i64 %cusan_dynOff3581, 41, !dbg !1845
  %cusan_ptrEpoch3583 = lshr i64 %cusan_ptrInt3575, 54, !dbg !1845
  %cusan_ptrEpochCast3584 = trunc i64 %cusan_ptrEpoch3583 to i8, !dbg !1845
  %cusan_isEpochInvalid3585 = icmp ugt i8 %cusan_ptrEpochCast3584, %cusan_epochRem, !dbg !1845
  %cusan_isLocali13586 = trunc i64 %cusan_isLocal3580 to i1, !dbg !1845
  %cusan_isEpochInvalidOrPtr3587 = and i1 %cusan_isEpochInvalid3585, %cusan_isLocali13586, !dbg !1845
  %cusan_tagPart3588 = lshr i64 %cusan_ptrInt3575, %cusan_dynOff3582, !dbg !1845
  %cusan_tag3589 = and i64 %cusan_tagPart3588, 63, !dbg !1845
  %cusan_alignMask3590 = shl i64 8, %cusan_tag3589, !dbg !1845
  %cusan_alignMask3591 = sub i64 %cusan_alignMask3590, 1, !dbg !1845
  %cusan_alignMask3592 = xor i64 %cusan_alignMask3591, -1, !dbg !1845
  %cusan_alignedPtrInt3593 = and i64 %cusan_rawPtrInt3577, %cusan_alignMask3592, !dbg !1845
  %cusan_alignedPtr3594 = inttoptr i64 %cusan_alignedPtrInt3593 to ptr, !dbg !1845
  %cusan_exactSize3595 = load i64, ptr %cusan_alignedPtr3594, align 8, !dbg !1845
  %cusan_bound3596 = add i64 %cusan_rawPtrInt3577, 8, !dbg !1845
  %cusan_sizeBound3597 = add i64 %cusan_alignedPtrInt3593, %cusan_exactSize3595, !dbg !1845
  %cusan_isInvalid3598 = icmp ugt i64 %cusan_bound3596, %cusan_sizeBound3597, !dbg !1845
  %cusan_accessOff3599 = sub i64 %cusan_rawPtrInt3577, %cusan_alignedPtrInt3593, !dbg !1845
  %cusan_isInvalidLeft3600 = icmp slt i64 %cusan_accessOff3599, 8, !dbg !1845
  %cusan_isInvalid3601 = or i1 %cusan_isInvalid3598, %cusan_isInvalidLeft3600, !dbg !1845
  %cusan_isInvalidFinal3602 = or i1 %cusan_isInvalid3601, %cusan_isInvalidPtr3576, !dbg !1845
  %cusan_isInvalidOrEpoch3603 = or i1 %cusan_isInvalidFinal3602, %cusan_isEpochInvalidOrPtr3587, !dbg !1845
  br i1 %cusan_isInvalidOrEpoch3603, label %cusan_warn3604, label %mem.cont3605, !dbg !1845, !prof !1618

mem.cont3605:                                     ; preds = %cusan_warn3604, %mem.cont3574
  %310 = load ptr, ptr %cusan_rawPtr3578, align 8, !dbg !1845, !origUse0 !1658, !cusan_instrumented !1604
  %cusan_ptrInt3606 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1846
  %cusan_isInvalidPtr3607 = icmp uge i64 %cusan_ptrInt3606, -9223372036854775808, !dbg !1846
  %cusan_rawPtrInt3608 = and i64 %cusan_ptrInt3606, -1152640029630136321, !dbg !1846
  %cusan_rawPtr3609 = inttoptr i64 %cusan_rawPtrInt3608 to ptr, !dbg !1846
  %cusan_isLocalShifted3610 = lshr i64 %cusan_ptrInt3606, 48, !dbg !1846
  %cusan_isLocal3611 = and i64 %cusan_isLocalShifted3610, 1, !dbg !1846
  %cusan_dynOff3612 = mul i64 %cusan_isLocal3611, 8, !dbg !1846
  %cusan_dynOff3613 = add i64 %cusan_dynOff3612, 41, !dbg !1846
  %cusan_ptrEpoch3614 = lshr i64 %cusan_ptrInt3606, 54, !dbg !1846
  %cusan_ptrEpochCast3615 = trunc i64 %cusan_ptrEpoch3614 to i8, !dbg !1846
  %cusan_isEpochInvalid3616 = icmp ugt i8 %cusan_ptrEpochCast3615, %cusan_epochRem, !dbg !1846
  %cusan_isLocali13617 = trunc i64 %cusan_isLocal3611 to i1, !dbg !1846
  %cusan_isEpochInvalidOrPtr3618 = and i1 %cusan_isEpochInvalid3616, %cusan_isLocali13617, !dbg !1846
  %cusan_tagPart3619 = lshr i64 %cusan_ptrInt3606, %cusan_dynOff3613, !dbg !1846
  %cusan_tag3620 = and i64 %cusan_tagPart3619, 63, !dbg !1846
  %cusan_alignMask3621 = shl i64 8, %cusan_tag3620, !dbg !1846
  %cusan_alignMask3622 = sub i64 %cusan_alignMask3621, 1, !dbg !1846
  %cusan_alignMask3623 = xor i64 %cusan_alignMask3622, -1, !dbg !1846
  %cusan_alignedPtrInt3624 = and i64 %cusan_rawPtrInt3608, %cusan_alignMask3623, !dbg !1846
  %cusan_alignedPtr3625 = inttoptr i64 %cusan_alignedPtrInt3624 to ptr, !dbg !1846
  %cusan_exactSize3626 = load i64, ptr %cusan_alignedPtr3625, align 8, !dbg !1846
  %cusan_bound3627 = add i64 %cusan_rawPtrInt3608, 4, !dbg !1846
  %cusan_sizeBound3628 = add i64 %cusan_alignedPtrInt3624, %cusan_exactSize3626, !dbg !1846
  %cusan_isInvalid3629 = icmp ugt i64 %cusan_bound3627, %cusan_sizeBound3628, !dbg !1846
  %cusan_accessOff3630 = sub i64 %cusan_rawPtrInt3608, %cusan_alignedPtrInt3624, !dbg !1846
  %cusan_isInvalidLeft3631 = icmp slt i64 %cusan_accessOff3630, 8, !dbg !1846
  %cusan_isInvalid3632 = or i1 %cusan_isInvalid3629, %cusan_isInvalidLeft3631, !dbg !1846
  %cusan_isInvalidFinal3633 = or i1 %cusan_isInvalid3632, %cusan_isInvalidPtr3607, !dbg !1846
  %cusan_isInvalidOrEpoch3634 = or i1 %cusan_isInvalidFinal3633, %cusan_isEpochInvalidOrPtr3618, !dbg !1846
  br i1 %cusan_isInvalidOrEpoch3634, label %cusan_warn3635, label %mem.cont3636, !dbg !1846, !prof !1618

mem.cont3636:                                     ; preds = %cusan_warn3635, %mem.cont3605
  %311 = load i32, ptr %cusan_rawPtr3609, align 4, !dbg !1846, !origUse0 !1836, !cusan_instrumented !1604
  %312 = mul nsw i32 %311, 100, !dbg !1847
  %cusan_ptrInt3637 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1848
  %cusan_isInvalidPtr3638 = icmp uge i64 %cusan_ptrInt3637, -9223372036854775808, !dbg !1848
  %cusan_rawPtrInt3639 = and i64 %cusan_ptrInt3637, -1152640029630136321, !dbg !1848
  %cusan_rawPtr3640 = inttoptr i64 %cusan_rawPtrInt3639 to ptr, !dbg !1848
  %cusan_isLocalShifted3641 = lshr i64 %cusan_ptrInt3637, 48, !dbg !1848
  %cusan_isLocal3642 = and i64 %cusan_isLocalShifted3641, 1, !dbg !1848
  %cusan_dynOff3643 = mul i64 %cusan_isLocal3642, 8, !dbg !1848
  %cusan_dynOff3644 = add i64 %cusan_dynOff3643, 41, !dbg !1848
  %cusan_ptrEpoch3645 = lshr i64 %cusan_ptrInt3637, 54, !dbg !1848
  %cusan_ptrEpochCast3646 = trunc i64 %cusan_ptrEpoch3645 to i8, !dbg !1848
  %cusan_isEpochInvalid3647 = icmp ugt i8 %cusan_ptrEpochCast3646, %cusan_epochRem, !dbg !1848
  %cusan_isLocali13648 = trunc i64 %cusan_isLocal3642 to i1, !dbg !1848
  %cusan_isEpochInvalidOrPtr3649 = and i1 %cusan_isEpochInvalid3647, %cusan_isLocali13648, !dbg !1848
  %cusan_tagPart3650 = lshr i64 %cusan_ptrInt3637, %cusan_dynOff3644, !dbg !1848
  %cusan_tag3651 = and i64 %cusan_tagPart3650, 63, !dbg !1848
  %cusan_alignMask3652 = shl i64 8, %cusan_tag3651, !dbg !1848
  %cusan_alignMask3653 = sub i64 %cusan_alignMask3652, 1, !dbg !1848
  %cusan_alignMask3654 = xor i64 %cusan_alignMask3653, -1, !dbg !1848
  %cusan_alignedPtrInt3655 = and i64 %cusan_rawPtrInt3639, %cusan_alignMask3654, !dbg !1848
  %cusan_alignedPtr3656 = inttoptr i64 %cusan_alignedPtrInt3655 to ptr, !dbg !1848
  %cusan_exactSize3657 = load i64, ptr %cusan_alignedPtr3656, align 8, !dbg !1848
  %cusan_bound3658 = add i64 %cusan_rawPtrInt3639, 4, !dbg !1848
  %cusan_sizeBound3659 = add i64 %cusan_alignedPtrInt3655, %cusan_exactSize3657, !dbg !1848
  %cusan_isInvalid3660 = icmp ugt i64 %cusan_bound3658, %cusan_sizeBound3659, !dbg !1848
  %cusan_accessOff3661 = sub i64 %cusan_rawPtrInt3639, %cusan_alignedPtrInt3655, !dbg !1848
  %cusan_isInvalidLeft3662 = icmp slt i64 %cusan_accessOff3661, 8, !dbg !1848
  %cusan_isInvalid3663 = or i1 %cusan_isInvalid3660, %cusan_isInvalidLeft3662, !dbg !1848
  %cusan_isInvalidFinal3664 = or i1 %cusan_isInvalid3663, %cusan_isInvalidPtr3638, !dbg !1848
  %cusan_isInvalidOrEpoch3665 = or i1 %cusan_isInvalidFinal3664, %cusan_isEpochInvalidOrPtr3649, !dbg !1848
  br i1 %cusan_isInvalidOrEpoch3665, label %cusan_warn3666, label %mem.cont3667, !dbg !1848, !prof !1618

mem.cont3667:                                     ; preds = %cusan_warn3666, %mem.cont3636
  %313 = load i32, ptr %cusan_rawPtr3640, align 4, !dbg !1848, !origUse0 !1687, !cusan_instrumented !1604
  %314 = add nsw i32 %312, %313, !dbg !1849
  %315 = sext i32 %314 to i64, !dbg !1845
  %316 = getelementptr inbounds double, ptr %310, i64 %315, !dbg !1845
  %cusan_origPtrInt461 = ptrtoint ptr %310 to i64, !dbg !1845
  %cusan_gepPtrInt462 = ptrtoint ptr %316 to i64, !dbg !1845
  %cusan_isLocalShifted463 = lshr i64 %cusan_origPtrInt461, 48, !dbg !1845
  %cusan_isLocal464 = and i64 %cusan_isLocalShifted463, 1, !dbg !1845
  %cusan_dynOff465 = mul i64 %cusan_isLocal464, 8, !dbg !1845
  %cusan_dynOff466 = add i64 %cusan_dynOff465, 41, !dbg !1845
  %cusan_tagPart467 = lshr i64 %cusan_origPtrInt461, %cusan_dynOff466, !dbg !1845
  %cusan_tag468 = and i64 %cusan_tagPart467, 63, !dbg !1845
  %cusan_shiftBaseSize469 = add i64 %cusan_tag468, 3, !dbg !1845
  %cusan_leastBits470 = xor i64 %cusan_origPtrInt461, %cusan_gepPtrInt462, !dbg !1845
  %cusan_isInvalid471 = lshr i64 %cusan_leastBits470, %cusan_shiftBaseSize469, !dbg !1845
  %cusan_isInvalidCmp472 = icmp ugt i64 %cusan_isInvalid471, 0, !dbg !1845
  %cusan_isInvalidZExt473 = zext i1 %cusan_isInvalidCmp472 to i64, !dbg !1845
  %cusan_isInvalidShifted474 = shl i64 %cusan_isInvalidZExt473, 63, !dbg !1845
  %cusan_newGEPInt475 = or i64 %cusan_gepPtrInt462, %cusan_isInvalidShifted474, !dbg !1845
  %cusan_newGEP476 = inttoptr i64 %cusan_newGEPInt475 to ptr, !dbg !1845
  %cusan_ptrInt3668 = ptrtoint ptr %cusan_newGEP476 to i64, !dbg !1845
  %cusan_isInvalidPtr3669 = icmp uge i64 %cusan_ptrInt3668, -9223372036854775808, !dbg !1845
  %cusan_rawPtrInt3670 = and i64 %cusan_ptrInt3668, -1152640029630136321, !dbg !1845
  %cusan_rawPtr3671 = inttoptr i64 %cusan_rawPtrInt3670 to ptr, !dbg !1845
  %cusan_isLocalShifted3672 = lshr i64 %cusan_ptrInt3668, 48, !dbg !1845
  %cusan_isLocal3673 = and i64 %cusan_isLocalShifted3672, 1, !dbg !1845
  %cusan_dynOff3674 = mul i64 %cusan_isLocal3673, 8, !dbg !1845
  %cusan_dynOff3675 = add i64 %cusan_dynOff3674, 41, !dbg !1845
  %cusan_ptrEpoch3676 = lshr i64 %cusan_ptrInt3668, 54, !dbg !1845
  %cusan_ptrEpochCast3677 = trunc i64 %cusan_ptrEpoch3676 to i8, !dbg !1845
  %cusan_isEpochInvalid3678 = icmp ugt i8 %cusan_ptrEpochCast3677, %cusan_epochRem, !dbg !1845
  %cusan_isLocali13679 = trunc i64 %cusan_isLocal3673 to i1, !dbg !1845
  %cusan_isEpochInvalidOrPtr3680 = and i1 %cusan_isEpochInvalid3678, %cusan_isLocali13679, !dbg !1845
  %cusan_tagPart3681 = lshr i64 %cusan_ptrInt3668, %cusan_dynOff3675, !dbg !1845
  %cusan_tag3682 = and i64 %cusan_tagPart3681, 63, !dbg !1845
  %cusan_alignMask3683 = shl i64 8, %cusan_tag3682, !dbg !1845
  %cusan_alignMask3684 = sub i64 %cusan_alignMask3683, 1, !dbg !1845
  %cusan_alignMask3685 = xor i64 %cusan_alignMask3684, -1, !dbg !1845
  %cusan_alignedPtrInt3686 = and i64 %cusan_rawPtrInt3670, %cusan_alignMask3685, !dbg !1845
  %cusan_alignedPtr3687 = inttoptr i64 %cusan_alignedPtrInt3686 to ptr, !dbg !1845
  %cusan_exactSize3688 = load i64, ptr %cusan_alignedPtr3687, align 8, !dbg !1845
  %cusan_bound3689 = add i64 %cusan_rawPtrInt3670, 8, !dbg !1845
  %cusan_sizeBound3690 = add i64 %cusan_alignedPtrInt3686, %cusan_exactSize3688, !dbg !1845
  %cusan_isInvalid3691 = icmp ugt i64 %cusan_bound3689, %cusan_sizeBound3690, !dbg !1845
  %cusan_accessOff3692 = sub i64 %cusan_rawPtrInt3670, %cusan_alignedPtrInt3686, !dbg !1845
  %cusan_isInvalidLeft3693 = icmp slt i64 %cusan_accessOff3692, 8, !dbg !1845
  %cusan_isInvalid3694 = or i1 %cusan_isInvalid3691, %cusan_isInvalidLeft3693, !dbg !1845
  %cusan_isInvalidFinal3695 = or i1 %cusan_isInvalid3694, %cusan_isInvalidPtr3669, !dbg !1845
  %cusan_isInvalidOrEpoch3696 = or i1 %cusan_isInvalidFinal3695, %cusan_isEpochInvalidOrPtr3680, !dbg !1845
  br i1 %cusan_isInvalidOrEpoch3696, label %cusan_warn3697, label %mem.cont3698, !dbg !1845, !prof !1618

mem.cont3698:                                     ; preds = %cusan_warn3697, %mem.cont3667
  %317 = load double, ptr %cusan_rawPtr3671, align 8, !dbg !1845, !cusan_instrumented !1604
  %318 = fmul contract double %309, %317, !dbg !1850
  %cusan_ptrInt3699 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr171 to i64, !dbg !1851
  %cusan_isInvalidPtr3700 = icmp uge i64 %cusan_ptrInt3699, -9223372036854775808, !dbg !1851
  %cusan_rawPtrInt3701 = and i64 %cusan_ptrInt3699, -1152640029630136321, !dbg !1851
  %cusan_rawPtr3702 = inttoptr i64 %cusan_rawPtrInt3701 to ptr, !dbg !1851
  %cusan_isLocalShifted3703 = lshr i64 %cusan_ptrInt3699, 48, !dbg !1851
  %cusan_isLocal3704 = and i64 %cusan_isLocalShifted3703, 1, !dbg !1851
  %cusan_dynOff3705 = mul i64 %cusan_isLocal3704, 8, !dbg !1851
  %cusan_dynOff3706 = add i64 %cusan_dynOff3705, 41, !dbg !1851
  %cusan_ptrEpoch3707 = lshr i64 %cusan_ptrInt3699, 54, !dbg !1851
  %cusan_ptrEpochCast3708 = trunc i64 %cusan_ptrEpoch3707 to i8, !dbg !1851
  %cusan_isEpochInvalid3709 = icmp ugt i8 %cusan_ptrEpochCast3708, %cusan_epochRem, !dbg !1851
  %cusan_isLocali13710 = trunc i64 %cusan_isLocal3704 to i1, !dbg !1851
  %cusan_isEpochInvalidOrPtr3711 = and i1 %cusan_isEpochInvalid3709, %cusan_isLocali13710, !dbg !1851
  %cusan_tagPart3712 = lshr i64 %cusan_ptrInt3699, %cusan_dynOff3706, !dbg !1851
  %cusan_tag3713 = and i64 %cusan_tagPart3712, 63, !dbg !1851
  %cusan_alignMask3714 = shl i64 8, %cusan_tag3713, !dbg !1851
  %cusan_alignMask3715 = sub i64 %cusan_alignMask3714, 1, !dbg !1851
  %cusan_alignMask3716 = xor i64 %cusan_alignMask3715, -1, !dbg !1851
  %cusan_alignedPtrInt3717 = and i64 %cusan_rawPtrInt3701, %cusan_alignMask3716, !dbg !1851
  %cusan_alignedPtr3718 = inttoptr i64 %cusan_alignedPtrInt3717 to ptr, !dbg !1851
  %cusan_exactSize3719 = load i64, ptr %cusan_alignedPtr3718, align 8, !dbg !1851
  %cusan_bound3720 = add i64 %cusan_rawPtrInt3701, 8, !dbg !1851
  %cusan_sizeBound3721 = add i64 %cusan_alignedPtrInt3717, %cusan_exactSize3719, !dbg !1851
  %cusan_isInvalid3722 = icmp ugt i64 %cusan_bound3720, %cusan_sizeBound3721, !dbg !1851
  %cusan_accessOff3723 = sub i64 %cusan_rawPtrInt3701, %cusan_alignedPtrInt3717, !dbg !1851
  %cusan_isInvalidLeft3724 = icmp slt i64 %cusan_accessOff3723, 8, !dbg !1851
  %cusan_isInvalid3725 = or i1 %cusan_isInvalid3722, %cusan_isInvalidLeft3724, !dbg !1851
  %cusan_isInvalidFinal3726 = or i1 %cusan_isInvalid3725, %cusan_isInvalidPtr3700, !dbg !1851
  %cusan_isInvalidOrEpoch3727 = or i1 %cusan_isInvalidFinal3726, %cusan_isEpochInvalidOrPtr3711, !dbg !1851
  br i1 %cusan_isInvalidOrEpoch3727, label %cusan_warn3728, label %mem.cont3729, !dbg !1851, !prof !1618

mem.cont3729:                                     ; preds = %cusan_warn3728, %mem.cont3698
  %319 = load double, ptr %cusan_rawPtr3702, align 8, !dbg !1851, !origUse0 !1710, !cusan_instrumented !1604
  %320 = fadd contract double %319, %318, !dbg !1851
  %cusan_ptrInt3730 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr171 to i64, !dbg !1851
  %cusan_isInvalidPtr3731 = icmp uge i64 %cusan_ptrInt3730, -9223372036854775808, !dbg !1851
  %cusan_rawPtrInt3732 = and i64 %cusan_ptrInt3730, -1152640029630136321, !dbg !1851
  %cusan_rawPtr3733 = inttoptr i64 %cusan_rawPtrInt3732 to ptr, !dbg !1851
  %cusan_isLocalShifted3734 = lshr i64 %cusan_ptrInt3730, 48, !dbg !1851
  %cusan_isLocal3735 = and i64 %cusan_isLocalShifted3734, 1, !dbg !1851
  %cusan_dynOff3736 = mul i64 %cusan_isLocal3735, 8, !dbg !1851
  %cusan_dynOff3737 = add i64 %cusan_dynOff3736, 41, !dbg !1851
  %cusan_ptrEpoch3738 = lshr i64 %cusan_ptrInt3730, 54, !dbg !1851
  %cusan_ptrEpochCast3739 = trunc i64 %cusan_ptrEpoch3738 to i8, !dbg !1851
  %cusan_isEpochInvalid3740 = icmp ugt i8 %cusan_ptrEpochCast3739, %cusan_epochRem, !dbg !1851
  %cusan_isLocali13741 = trunc i64 %cusan_isLocal3735 to i1, !dbg !1851
  %cusan_isEpochInvalidOrPtr3742 = and i1 %cusan_isEpochInvalid3740, %cusan_isLocali13741, !dbg !1851
  %cusan_tagPart3743 = lshr i64 %cusan_ptrInt3730, %cusan_dynOff3737, !dbg !1851
  %cusan_tag3744 = and i64 %cusan_tagPart3743, 63, !dbg !1851
  %cusan_alignMask3745 = shl i64 8, %cusan_tag3744, !dbg !1851
  %cusan_alignMask3746 = sub i64 %cusan_alignMask3745, 1, !dbg !1851
  %cusan_alignMask3747 = xor i64 %cusan_alignMask3746, -1, !dbg !1851
  %cusan_alignedPtrInt3748 = and i64 %cusan_rawPtrInt3732, %cusan_alignMask3747, !dbg !1851
  %cusan_alignedPtr3749 = inttoptr i64 %cusan_alignedPtrInt3748 to ptr, !dbg !1851
  %cusan_exactSize3750 = load i64, ptr %cusan_alignedPtr3749, align 8, !dbg !1851
  %cusan_bound3751 = add i64 %cusan_rawPtrInt3732, 8, !dbg !1851
  %cusan_sizeBound3752 = add i64 %cusan_alignedPtrInt3748, %cusan_exactSize3750, !dbg !1851
  %cusan_isInvalid3753 = icmp ugt i64 %cusan_bound3751, %cusan_sizeBound3752, !dbg !1851
  %cusan_accessOff3754 = sub i64 %cusan_rawPtrInt3732, %cusan_alignedPtrInt3748, !dbg !1851
  %cusan_isInvalidLeft3755 = icmp slt i64 %cusan_accessOff3754, 8, !dbg !1851
  %cusan_isInvalid3756 = or i1 %cusan_isInvalid3753, %cusan_isInvalidLeft3755, !dbg !1851
  %cusan_isInvalidFinal3757 = or i1 %cusan_isInvalid3756, %cusan_isInvalidPtr3731, !dbg !1851
  %cusan_isInvalidOrEpoch3758 = or i1 %cusan_isInvalidFinal3757, %cusan_isEpochInvalidOrPtr3742, !dbg !1851
  br i1 %cusan_isInvalidOrEpoch3758, label %cusan_warn3759, label %mem.cont3760, !dbg !1851, !prof !1618

mem.cont3760:                                     ; preds = %cusan_warn3759, %mem.cont3729
  store double %320, ptr %cusan_rawPtr3733, align 8, !dbg !1851, !origUse1 !1710, !cusan_instrumented !1604
  %cusan_ptrInt3761 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1852
  %cusan_isInvalidPtr3762 = icmp uge i64 %cusan_ptrInt3761, -9223372036854775808, !dbg !1852
  %cusan_rawPtrInt3763 = and i64 %cusan_ptrInt3761, -1152640029630136321, !dbg !1852
  %cusan_rawPtr3764 = inttoptr i64 %cusan_rawPtrInt3763 to ptr, !dbg !1852
  %cusan_isLocalShifted3765 = lshr i64 %cusan_ptrInt3761, 48, !dbg !1852
  %cusan_isLocal3766 = and i64 %cusan_isLocalShifted3765, 1, !dbg !1852
  %cusan_dynOff3767 = mul i64 %cusan_isLocal3766, 8, !dbg !1852
  %cusan_dynOff3768 = add i64 %cusan_dynOff3767, 41, !dbg !1852
  %cusan_ptrEpoch3769 = lshr i64 %cusan_ptrInt3761, 54, !dbg !1852
  %cusan_ptrEpochCast3770 = trunc i64 %cusan_ptrEpoch3769 to i8, !dbg !1852
  %cusan_isEpochInvalid3771 = icmp ugt i8 %cusan_ptrEpochCast3770, %cusan_epochRem, !dbg !1852
  %cusan_isLocali13772 = trunc i64 %cusan_isLocal3766 to i1, !dbg !1852
  %cusan_isEpochInvalidOrPtr3773 = and i1 %cusan_isEpochInvalid3771, %cusan_isLocali13772, !dbg !1852
  %cusan_tagPart3774 = lshr i64 %cusan_ptrInt3761, %cusan_dynOff3768, !dbg !1852
  %cusan_tag3775 = and i64 %cusan_tagPart3774, 63, !dbg !1852
  %cusan_alignMask3776 = shl i64 8, %cusan_tag3775, !dbg !1852
  %cusan_alignMask3777 = sub i64 %cusan_alignMask3776, 1, !dbg !1852
  %cusan_alignMask3778 = xor i64 %cusan_alignMask3777, -1, !dbg !1852
  %cusan_alignedPtrInt3779 = and i64 %cusan_rawPtrInt3763, %cusan_alignMask3778, !dbg !1852
  %cusan_alignedPtr3780 = inttoptr i64 %cusan_alignedPtrInt3779 to ptr, !dbg !1852
  %cusan_exactSize3781 = load i64, ptr %cusan_alignedPtr3780, align 8, !dbg !1852
  %cusan_bound3782 = add i64 %cusan_rawPtrInt3763, 4, !dbg !1852
  %cusan_sizeBound3783 = add i64 %cusan_alignedPtrInt3779, %cusan_exactSize3781, !dbg !1852
  %cusan_isInvalid3784 = icmp ugt i64 %cusan_bound3782, %cusan_sizeBound3783, !dbg !1852
  %cusan_accessOff3785 = sub i64 %cusan_rawPtrInt3763, %cusan_alignedPtrInt3779, !dbg !1852
  %cusan_isInvalidLeft3786 = icmp slt i64 %cusan_accessOff3785, 8, !dbg !1852
  %cusan_isInvalid3787 = or i1 %cusan_isInvalid3784, %cusan_isInvalidLeft3786, !dbg !1852
  %cusan_isInvalidFinal3788 = or i1 %cusan_isInvalid3787, %cusan_isInvalidPtr3762, !dbg !1852
  %cusan_isInvalidOrEpoch3789 = or i1 %cusan_isInvalidFinal3788, %cusan_isEpochInvalidOrPtr3773, !dbg !1852
  br i1 %cusan_isInvalidOrEpoch3789, label %cusan_warn3790, label %mem.cont3791, !dbg !1852, !prof !1618

mem.cont3791:                                     ; preds = %cusan_warn3790, %mem.cont3760
  %321 = load i32, ptr %cusan_rawPtr3764, align 4, !dbg !1852, !origUse0 !1836, !cusan_instrumented !1604
  %322 = sext i32 %321 to i64, !dbg !1853
  %323 = getelementptr inbounds [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr), i64 0, i64 %322, !dbg !1853
  %cusan_lowerV3792 = ptrtoint ptr %323 to i64, !dbg !1853
  %324 = add i64 %cusan_lowerV3792, 8, !dbg !1853
  %cusan_isInvalidRight3793 = icmp ugt i64 %324, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), i64 800), !dbg !1853
  %cusan_accessOff3794 = sub i64 %cusan_lowerV3792, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), !dbg !1853
  %cusan_isInvalidLeft3795 = icmp slt i64 %cusan_accessOff3794, 0, !dbg !1853
  %cusan_isInvalid3796 = or i1 %cusan_isInvalidRight3793, %cusan_isInvalidLeft3795, !dbg !1853
  br i1 %cusan_isInvalid3796, label %cusan_warn3797, label %mem.cont3798, !dbg !1853, !prof !1618

mem.cont3798:                                     ; preds = %cusan_warn3797, %mem.cont3791
  %325 = load double, ptr %323, align 8, !dbg !1853
  %cusan_ptrInt3799 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr33 to i64, !dbg !1854
  %cusan_isInvalidPtr3800 = icmp uge i64 %cusan_ptrInt3799, -9223372036854775808, !dbg !1854
  %cusan_rawPtrInt3801 = and i64 %cusan_ptrInt3799, -1152640029630136321, !dbg !1854
  %cusan_rawPtr3802 = inttoptr i64 %cusan_rawPtrInt3801 to ptr, !dbg !1854
  %cusan_isLocalShifted3803 = lshr i64 %cusan_ptrInt3799, 48, !dbg !1854
  %cusan_isLocal3804 = and i64 %cusan_isLocalShifted3803, 1, !dbg !1854
  %cusan_dynOff3805 = mul i64 %cusan_isLocal3804, 8, !dbg !1854
  %cusan_dynOff3806 = add i64 %cusan_dynOff3805, 41, !dbg !1854
  %cusan_ptrEpoch3807 = lshr i64 %cusan_ptrInt3799, 54, !dbg !1854
  %cusan_ptrEpochCast3808 = trunc i64 %cusan_ptrEpoch3807 to i8, !dbg !1854
  %cusan_isEpochInvalid3809 = icmp ugt i8 %cusan_ptrEpochCast3808, %cusan_epochRem, !dbg !1854
  %cusan_isLocali13810 = trunc i64 %cusan_isLocal3804 to i1, !dbg !1854
  %cusan_isEpochInvalidOrPtr3811 = and i1 %cusan_isEpochInvalid3809, %cusan_isLocali13810, !dbg !1854
  %cusan_tagPart3812 = lshr i64 %cusan_ptrInt3799, %cusan_dynOff3806, !dbg !1854
  %cusan_tag3813 = and i64 %cusan_tagPart3812, 63, !dbg !1854
  %cusan_alignMask3814 = shl i64 8, %cusan_tag3813, !dbg !1854
  %cusan_alignMask3815 = sub i64 %cusan_alignMask3814, 1, !dbg !1854
  %cusan_alignMask3816 = xor i64 %cusan_alignMask3815, -1, !dbg !1854
  %cusan_alignedPtrInt3817 = and i64 %cusan_rawPtrInt3801, %cusan_alignMask3816, !dbg !1854
  %cusan_alignedPtr3818 = inttoptr i64 %cusan_alignedPtrInt3817 to ptr, !dbg !1854
  %cusan_exactSize3819 = load i64, ptr %cusan_alignedPtr3818, align 8, !dbg !1854
  %cusan_bound3820 = add i64 %cusan_rawPtrInt3801, 8, !dbg !1854
  %cusan_sizeBound3821 = add i64 %cusan_alignedPtrInt3817, %cusan_exactSize3819, !dbg !1854
  %cusan_isInvalid3822 = icmp ugt i64 %cusan_bound3820, %cusan_sizeBound3821, !dbg !1854
  %cusan_accessOff3823 = sub i64 %cusan_rawPtrInt3801, %cusan_alignedPtrInt3817, !dbg !1854
  %cusan_isInvalidLeft3824 = icmp slt i64 %cusan_accessOff3823, 8, !dbg !1854
  %cusan_isInvalid3825 = or i1 %cusan_isInvalid3822, %cusan_isInvalidLeft3824, !dbg !1854
  %cusan_isInvalidFinal3826 = or i1 %cusan_isInvalid3825, %cusan_isInvalidPtr3800, !dbg !1854
  %cusan_isInvalidOrEpoch3827 = or i1 %cusan_isInvalidFinal3826, %cusan_isEpochInvalidOrPtr3811, !dbg !1854
  br i1 %cusan_isInvalidOrEpoch3827, label %cusan_warn3828, label %mem.cont3829, !dbg !1854, !prof !1618

mem.cont3829:                                     ; preds = %cusan_warn3828, %mem.cont3798
  %326 = load ptr, ptr %cusan_rawPtr3802, align 8, !dbg !1854, !origUse0 !1640, !cusan_instrumented !1604
  %cusan_ptrInt3830 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1855
  %cusan_isInvalidPtr3831 = icmp uge i64 %cusan_ptrInt3830, -9223372036854775808, !dbg !1855
  %cusan_rawPtrInt3832 = and i64 %cusan_ptrInt3830, -1152640029630136321, !dbg !1855
  %cusan_rawPtr3833 = inttoptr i64 %cusan_rawPtrInt3832 to ptr, !dbg !1855
  %cusan_isLocalShifted3834 = lshr i64 %cusan_ptrInt3830, 48, !dbg !1855
  %cusan_isLocal3835 = and i64 %cusan_isLocalShifted3834, 1, !dbg !1855
  %cusan_dynOff3836 = mul i64 %cusan_isLocal3835, 8, !dbg !1855
  %cusan_dynOff3837 = add i64 %cusan_dynOff3836, 41, !dbg !1855
  %cusan_ptrEpoch3838 = lshr i64 %cusan_ptrInt3830, 54, !dbg !1855
  %cusan_ptrEpochCast3839 = trunc i64 %cusan_ptrEpoch3838 to i8, !dbg !1855
  %cusan_isEpochInvalid3840 = icmp ugt i8 %cusan_ptrEpochCast3839, %cusan_epochRem, !dbg !1855
  %cusan_isLocali13841 = trunc i64 %cusan_isLocal3835 to i1, !dbg !1855
  %cusan_isEpochInvalidOrPtr3842 = and i1 %cusan_isEpochInvalid3840, %cusan_isLocali13841, !dbg !1855
  %cusan_tagPart3843 = lshr i64 %cusan_ptrInt3830, %cusan_dynOff3837, !dbg !1855
  %cusan_tag3844 = and i64 %cusan_tagPart3843, 63, !dbg !1855
  %cusan_alignMask3845 = shl i64 8, %cusan_tag3844, !dbg !1855
  %cusan_alignMask3846 = sub i64 %cusan_alignMask3845, 1, !dbg !1855
  %cusan_alignMask3847 = xor i64 %cusan_alignMask3846, -1, !dbg !1855
  %cusan_alignedPtrInt3848 = and i64 %cusan_rawPtrInt3832, %cusan_alignMask3847, !dbg !1855
  %cusan_alignedPtr3849 = inttoptr i64 %cusan_alignedPtrInt3848 to ptr, !dbg !1855
  %cusan_exactSize3850 = load i64, ptr %cusan_alignedPtr3849, align 8, !dbg !1855
  %cusan_bound3851 = add i64 %cusan_rawPtrInt3832, 4, !dbg !1855
  %cusan_sizeBound3852 = add i64 %cusan_alignedPtrInt3848, %cusan_exactSize3850, !dbg !1855
  %cusan_isInvalid3853 = icmp ugt i64 %cusan_bound3851, %cusan_sizeBound3852, !dbg !1855
  %cusan_accessOff3854 = sub i64 %cusan_rawPtrInt3832, %cusan_alignedPtrInt3848, !dbg !1855
  %cusan_isInvalidLeft3855 = icmp slt i64 %cusan_accessOff3854, 8, !dbg !1855
  %cusan_isInvalid3856 = or i1 %cusan_isInvalid3853, %cusan_isInvalidLeft3855, !dbg !1855
  %cusan_isInvalidFinal3857 = or i1 %cusan_isInvalid3856, %cusan_isInvalidPtr3831, !dbg !1855
  %cusan_isInvalidOrEpoch3858 = or i1 %cusan_isInvalidFinal3857, %cusan_isEpochInvalidOrPtr3842, !dbg !1855
  br i1 %cusan_isInvalidOrEpoch3858, label %cusan_warn3859, label %mem.cont3860, !dbg !1855, !prof !1618

mem.cont3860:                                     ; preds = %cusan_warn3859, %mem.cont3829
  %327 = load i32, ptr %cusan_rawPtr3833, align 4, !dbg !1855, !origUse0 !1836, !cusan_instrumented !1604
  %328 = mul nsw i32 %327, 100, !dbg !1856
  %cusan_ptrInt3861 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1857
  %cusan_isInvalidPtr3862 = icmp uge i64 %cusan_ptrInt3861, -9223372036854775808, !dbg !1857
  %cusan_rawPtrInt3863 = and i64 %cusan_ptrInt3861, -1152640029630136321, !dbg !1857
  %cusan_rawPtr3864 = inttoptr i64 %cusan_rawPtrInt3863 to ptr, !dbg !1857
  %cusan_isLocalShifted3865 = lshr i64 %cusan_ptrInt3861, 48, !dbg !1857
  %cusan_isLocal3866 = and i64 %cusan_isLocalShifted3865, 1, !dbg !1857
  %cusan_dynOff3867 = mul i64 %cusan_isLocal3866, 8, !dbg !1857
  %cusan_dynOff3868 = add i64 %cusan_dynOff3867, 41, !dbg !1857
  %cusan_ptrEpoch3869 = lshr i64 %cusan_ptrInt3861, 54, !dbg !1857
  %cusan_ptrEpochCast3870 = trunc i64 %cusan_ptrEpoch3869 to i8, !dbg !1857
  %cusan_isEpochInvalid3871 = icmp ugt i8 %cusan_ptrEpochCast3870, %cusan_epochRem, !dbg !1857
  %cusan_isLocali13872 = trunc i64 %cusan_isLocal3866 to i1, !dbg !1857
  %cusan_isEpochInvalidOrPtr3873 = and i1 %cusan_isEpochInvalid3871, %cusan_isLocali13872, !dbg !1857
  %cusan_tagPart3874 = lshr i64 %cusan_ptrInt3861, %cusan_dynOff3868, !dbg !1857
  %cusan_tag3875 = and i64 %cusan_tagPart3874, 63, !dbg !1857
  %cusan_alignMask3876 = shl i64 8, %cusan_tag3875, !dbg !1857
  %cusan_alignMask3877 = sub i64 %cusan_alignMask3876, 1, !dbg !1857
  %cusan_alignMask3878 = xor i64 %cusan_alignMask3877, -1, !dbg !1857
  %cusan_alignedPtrInt3879 = and i64 %cusan_rawPtrInt3863, %cusan_alignMask3878, !dbg !1857
  %cusan_alignedPtr3880 = inttoptr i64 %cusan_alignedPtrInt3879 to ptr, !dbg !1857
  %cusan_exactSize3881 = load i64, ptr %cusan_alignedPtr3880, align 8, !dbg !1857
  %cusan_bound3882 = add i64 %cusan_rawPtrInt3863, 4, !dbg !1857
  %cusan_sizeBound3883 = add i64 %cusan_alignedPtrInt3879, %cusan_exactSize3881, !dbg !1857
  %cusan_isInvalid3884 = icmp ugt i64 %cusan_bound3882, %cusan_sizeBound3883, !dbg !1857
  %cusan_accessOff3885 = sub i64 %cusan_rawPtrInt3863, %cusan_alignedPtrInt3879, !dbg !1857
  %cusan_isInvalidLeft3886 = icmp slt i64 %cusan_accessOff3885, 8, !dbg !1857
  %cusan_isInvalid3887 = or i1 %cusan_isInvalid3884, %cusan_isInvalidLeft3886, !dbg !1857
  %cusan_isInvalidFinal3888 = or i1 %cusan_isInvalid3887, %cusan_isInvalidPtr3862, !dbg !1857
  %cusan_isInvalidOrEpoch3889 = or i1 %cusan_isInvalidFinal3888, %cusan_isEpochInvalidOrPtr3873, !dbg !1857
  br i1 %cusan_isInvalidOrEpoch3889, label %cusan_warn3890, label %mem.cont3891, !dbg !1857, !prof !1618

mem.cont3891:                                     ; preds = %cusan_warn3890, %mem.cont3860
  %329 = load i32, ptr %cusan_rawPtr3864, align 4, !dbg !1857, !origUse0 !1687, !cusan_instrumented !1604
  %330 = add nsw i32 %328, %329, !dbg !1858
  %331 = sext i32 %330 to i64, !dbg !1854
  %332 = getelementptr inbounds double, ptr %326, i64 %331, !dbg !1854
  %cusan_origPtrInt477 = ptrtoint ptr %326 to i64, !dbg !1854
  %cusan_gepPtrInt478 = ptrtoint ptr %332 to i64, !dbg !1854
  %cusan_isLocalShifted479 = lshr i64 %cusan_origPtrInt477, 48, !dbg !1854
  %cusan_isLocal480 = and i64 %cusan_isLocalShifted479, 1, !dbg !1854
  %cusan_dynOff481 = mul i64 %cusan_isLocal480, 8, !dbg !1854
  %cusan_dynOff482 = add i64 %cusan_dynOff481, 41, !dbg !1854
  %cusan_tagPart483 = lshr i64 %cusan_origPtrInt477, %cusan_dynOff482, !dbg !1854
  %cusan_tag484 = and i64 %cusan_tagPart483, 63, !dbg !1854
  %cusan_shiftBaseSize485 = add i64 %cusan_tag484, 3, !dbg !1854
  %cusan_leastBits486 = xor i64 %cusan_origPtrInt477, %cusan_gepPtrInt478, !dbg !1854
  %cusan_isInvalid487 = lshr i64 %cusan_leastBits486, %cusan_shiftBaseSize485, !dbg !1854
  %cusan_isInvalidCmp488 = icmp ugt i64 %cusan_isInvalid487, 0, !dbg !1854
  %cusan_isInvalidZExt489 = zext i1 %cusan_isInvalidCmp488 to i64, !dbg !1854
  %cusan_isInvalidShifted490 = shl i64 %cusan_isInvalidZExt489, 63, !dbg !1854
  %cusan_newGEPInt491 = or i64 %cusan_gepPtrInt478, %cusan_isInvalidShifted490, !dbg !1854
  %cusan_newGEP492 = inttoptr i64 %cusan_newGEPInt491 to ptr, !dbg !1854
  %cusan_ptrInt3892 = ptrtoint ptr %cusan_newGEP492 to i64, !dbg !1854
  %cusan_isInvalidPtr3893 = icmp uge i64 %cusan_ptrInt3892, -9223372036854775808, !dbg !1854
  %cusan_rawPtrInt3894 = and i64 %cusan_ptrInt3892, -1152640029630136321, !dbg !1854
  %cusan_rawPtr3895 = inttoptr i64 %cusan_rawPtrInt3894 to ptr, !dbg !1854
  %cusan_isLocalShifted3896 = lshr i64 %cusan_ptrInt3892, 48, !dbg !1854
  %cusan_isLocal3897 = and i64 %cusan_isLocalShifted3896, 1, !dbg !1854
  %cusan_dynOff3898 = mul i64 %cusan_isLocal3897, 8, !dbg !1854
  %cusan_dynOff3899 = add i64 %cusan_dynOff3898, 41, !dbg !1854
  %cusan_ptrEpoch3900 = lshr i64 %cusan_ptrInt3892, 54, !dbg !1854
  %cusan_ptrEpochCast3901 = trunc i64 %cusan_ptrEpoch3900 to i8, !dbg !1854
  %cusan_isEpochInvalid3902 = icmp ugt i8 %cusan_ptrEpochCast3901, %cusan_epochRem, !dbg !1854
  %cusan_isLocali13903 = trunc i64 %cusan_isLocal3897 to i1, !dbg !1854
  %cusan_isEpochInvalidOrPtr3904 = and i1 %cusan_isEpochInvalid3902, %cusan_isLocali13903, !dbg !1854
  %cusan_tagPart3905 = lshr i64 %cusan_ptrInt3892, %cusan_dynOff3899, !dbg !1854
  %cusan_tag3906 = and i64 %cusan_tagPart3905, 63, !dbg !1854
  %cusan_alignMask3907 = shl i64 8, %cusan_tag3906, !dbg !1854
  %cusan_alignMask3908 = sub i64 %cusan_alignMask3907, 1, !dbg !1854
  %cusan_alignMask3909 = xor i64 %cusan_alignMask3908, -1, !dbg !1854
  %cusan_alignedPtrInt3910 = and i64 %cusan_rawPtrInt3894, %cusan_alignMask3909, !dbg !1854
  %cusan_alignedPtr3911 = inttoptr i64 %cusan_alignedPtrInt3910 to ptr, !dbg !1854
  %cusan_exactSize3912 = load i64, ptr %cusan_alignedPtr3911, align 8, !dbg !1854
  %cusan_bound3913 = add i64 %cusan_rawPtrInt3894, 8, !dbg !1854
  %cusan_sizeBound3914 = add i64 %cusan_alignedPtrInt3910, %cusan_exactSize3912, !dbg !1854
  %cusan_isInvalid3915 = icmp ugt i64 %cusan_bound3913, %cusan_sizeBound3914, !dbg !1854
  %cusan_accessOff3916 = sub i64 %cusan_rawPtrInt3894, %cusan_alignedPtrInt3910, !dbg !1854
  %cusan_isInvalidLeft3917 = icmp slt i64 %cusan_accessOff3916, 8, !dbg !1854
  %cusan_isInvalid3918 = or i1 %cusan_isInvalid3915, %cusan_isInvalidLeft3917, !dbg !1854
  %cusan_isInvalidFinal3919 = or i1 %cusan_isInvalid3918, %cusan_isInvalidPtr3893, !dbg !1854
  %cusan_isInvalidOrEpoch3920 = or i1 %cusan_isInvalidFinal3919, %cusan_isEpochInvalidOrPtr3904, !dbg !1854
  br i1 %cusan_isInvalidOrEpoch3920, label %cusan_warn3921, label %mem.cont3922, !dbg !1854, !prof !1618

mem.cont3922:                                     ; preds = %cusan_warn3921, %mem.cont3891
  %333 = load double, ptr %cusan_rawPtr3895, align 8, !dbg !1854, !cusan_instrumented !1604
  %334 = fmul contract double %325, %333, !dbg !1859
  %cusan_ptrInt3923 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr177 to i64, !dbg !1860
  %cusan_isInvalidPtr3924 = icmp uge i64 %cusan_ptrInt3923, -9223372036854775808, !dbg !1860
  %cusan_rawPtrInt3925 = and i64 %cusan_ptrInt3923, -1152640029630136321, !dbg !1860
  %cusan_rawPtr3926 = inttoptr i64 %cusan_rawPtrInt3925 to ptr, !dbg !1860
  %cusan_isLocalShifted3927 = lshr i64 %cusan_ptrInt3923, 48, !dbg !1860
  %cusan_isLocal3928 = and i64 %cusan_isLocalShifted3927, 1, !dbg !1860
  %cusan_dynOff3929 = mul i64 %cusan_isLocal3928, 8, !dbg !1860
  %cusan_dynOff3930 = add i64 %cusan_dynOff3929, 41, !dbg !1860
  %cusan_ptrEpoch3931 = lshr i64 %cusan_ptrInt3923, 54, !dbg !1860
  %cusan_ptrEpochCast3932 = trunc i64 %cusan_ptrEpoch3931 to i8, !dbg !1860
  %cusan_isEpochInvalid3933 = icmp ugt i8 %cusan_ptrEpochCast3932, %cusan_epochRem, !dbg !1860
  %cusan_isLocali13934 = trunc i64 %cusan_isLocal3928 to i1, !dbg !1860
  %cusan_isEpochInvalidOrPtr3935 = and i1 %cusan_isEpochInvalid3933, %cusan_isLocali13934, !dbg !1860
  %cusan_tagPart3936 = lshr i64 %cusan_ptrInt3923, %cusan_dynOff3930, !dbg !1860
  %cusan_tag3937 = and i64 %cusan_tagPart3936, 63, !dbg !1860
  %cusan_alignMask3938 = shl i64 8, %cusan_tag3937, !dbg !1860
  %cusan_alignMask3939 = sub i64 %cusan_alignMask3938, 1, !dbg !1860
  %cusan_alignMask3940 = xor i64 %cusan_alignMask3939, -1, !dbg !1860
  %cusan_alignedPtrInt3941 = and i64 %cusan_rawPtrInt3925, %cusan_alignMask3940, !dbg !1860
  %cusan_alignedPtr3942 = inttoptr i64 %cusan_alignedPtrInt3941 to ptr, !dbg !1860
  %cusan_exactSize3943 = load i64, ptr %cusan_alignedPtr3942, align 8, !dbg !1860
  %cusan_bound3944 = add i64 %cusan_rawPtrInt3925, 8, !dbg !1860
  %cusan_sizeBound3945 = add i64 %cusan_alignedPtrInt3941, %cusan_exactSize3943, !dbg !1860
  %cusan_isInvalid3946 = icmp ugt i64 %cusan_bound3944, %cusan_sizeBound3945, !dbg !1860
  %cusan_accessOff3947 = sub i64 %cusan_rawPtrInt3925, %cusan_alignedPtrInt3941, !dbg !1860
  %cusan_isInvalidLeft3948 = icmp slt i64 %cusan_accessOff3947, 8, !dbg !1860
  %cusan_isInvalid3949 = or i1 %cusan_isInvalid3946, %cusan_isInvalidLeft3948, !dbg !1860
  %cusan_isInvalidFinal3950 = or i1 %cusan_isInvalid3949, %cusan_isInvalidPtr3924, !dbg !1860
  %cusan_isInvalidOrEpoch3951 = or i1 %cusan_isInvalidFinal3950, %cusan_isEpochInvalidOrPtr3935, !dbg !1860
  br i1 %cusan_isInvalidOrEpoch3951, label %cusan_warn3952, label %mem.cont3953, !dbg !1860, !prof !1618

mem.cont3953:                                     ; preds = %cusan_warn3952, %mem.cont3922
  %335 = load double, ptr %cusan_rawPtr3926, align 8, !dbg !1860, !origUse0 !1713, !cusan_instrumented !1604
  %336 = fadd contract double %335, %334, !dbg !1860
  %cusan_ptrInt3954 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr177 to i64, !dbg !1860
  %cusan_isInvalidPtr3955 = icmp uge i64 %cusan_ptrInt3954, -9223372036854775808, !dbg !1860
  %cusan_rawPtrInt3956 = and i64 %cusan_ptrInt3954, -1152640029630136321, !dbg !1860
  %cusan_rawPtr3957 = inttoptr i64 %cusan_rawPtrInt3956 to ptr, !dbg !1860
  %cusan_isLocalShifted3958 = lshr i64 %cusan_ptrInt3954, 48, !dbg !1860
  %cusan_isLocal3959 = and i64 %cusan_isLocalShifted3958, 1, !dbg !1860
  %cusan_dynOff3960 = mul i64 %cusan_isLocal3959, 8, !dbg !1860
  %cusan_dynOff3961 = add i64 %cusan_dynOff3960, 41, !dbg !1860
  %cusan_ptrEpoch3962 = lshr i64 %cusan_ptrInt3954, 54, !dbg !1860
  %cusan_ptrEpochCast3963 = trunc i64 %cusan_ptrEpoch3962 to i8, !dbg !1860
  %cusan_isEpochInvalid3964 = icmp ugt i8 %cusan_ptrEpochCast3963, %cusan_epochRem, !dbg !1860
  %cusan_isLocali13965 = trunc i64 %cusan_isLocal3959 to i1, !dbg !1860
  %cusan_isEpochInvalidOrPtr3966 = and i1 %cusan_isEpochInvalid3964, %cusan_isLocali13965, !dbg !1860
  %cusan_tagPart3967 = lshr i64 %cusan_ptrInt3954, %cusan_dynOff3961, !dbg !1860
  %cusan_tag3968 = and i64 %cusan_tagPart3967, 63, !dbg !1860
  %cusan_alignMask3969 = shl i64 8, %cusan_tag3968, !dbg !1860
  %cusan_alignMask3970 = sub i64 %cusan_alignMask3969, 1, !dbg !1860
  %cusan_alignMask3971 = xor i64 %cusan_alignMask3970, -1, !dbg !1860
  %cusan_alignedPtrInt3972 = and i64 %cusan_rawPtrInt3956, %cusan_alignMask3971, !dbg !1860
  %cusan_alignedPtr3973 = inttoptr i64 %cusan_alignedPtrInt3972 to ptr, !dbg !1860
  %cusan_exactSize3974 = load i64, ptr %cusan_alignedPtr3973, align 8, !dbg !1860
  %cusan_bound3975 = add i64 %cusan_rawPtrInt3956, 8, !dbg !1860
  %cusan_sizeBound3976 = add i64 %cusan_alignedPtrInt3972, %cusan_exactSize3974, !dbg !1860
  %cusan_isInvalid3977 = icmp ugt i64 %cusan_bound3975, %cusan_sizeBound3976, !dbg !1860
  %cusan_accessOff3978 = sub i64 %cusan_rawPtrInt3956, %cusan_alignedPtrInt3972, !dbg !1860
  %cusan_isInvalidLeft3979 = icmp slt i64 %cusan_accessOff3978, 8, !dbg !1860
  %cusan_isInvalid3980 = or i1 %cusan_isInvalid3977, %cusan_isInvalidLeft3979, !dbg !1860
  %cusan_isInvalidFinal3981 = or i1 %cusan_isInvalid3980, %cusan_isInvalidPtr3955, !dbg !1860
  %cusan_isInvalidOrEpoch3982 = or i1 %cusan_isInvalidFinal3981, %cusan_isEpochInvalidOrPtr3966, !dbg !1860
  br i1 %cusan_isInvalidOrEpoch3982, label %cusan_warn3983, label %mem.cont3984, !dbg !1860, !prof !1618

mem.cont3984:                                     ; preds = %cusan_warn3983, %mem.cont3953
  store double %336, ptr %cusan_rawPtr3957, align 8, !dbg !1860, !origUse1 !1713, !cusan_instrumented !1604
  %cusan_ptrInt3985 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1861
  %cusan_isInvalidPtr3986 = icmp uge i64 %cusan_ptrInt3985, -9223372036854775808, !dbg !1861
  %cusan_rawPtrInt3987 = and i64 %cusan_ptrInt3985, -1152640029630136321, !dbg !1861
  %cusan_rawPtr3988 = inttoptr i64 %cusan_rawPtrInt3987 to ptr, !dbg !1861
  %cusan_isLocalShifted3989 = lshr i64 %cusan_ptrInt3985, 48, !dbg !1861
  %cusan_isLocal3990 = and i64 %cusan_isLocalShifted3989, 1, !dbg !1861
  %cusan_dynOff3991 = mul i64 %cusan_isLocal3990, 8, !dbg !1861
  %cusan_dynOff3992 = add i64 %cusan_dynOff3991, 41, !dbg !1861
  %cusan_ptrEpoch3993 = lshr i64 %cusan_ptrInt3985, 54, !dbg !1861
  %cusan_ptrEpochCast3994 = trunc i64 %cusan_ptrEpoch3993 to i8, !dbg !1861
  %cusan_isEpochInvalid3995 = icmp ugt i8 %cusan_ptrEpochCast3994, %cusan_epochRem, !dbg !1861
  %cusan_isLocali13996 = trunc i64 %cusan_isLocal3990 to i1, !dbg !1861
  %cusan_isEpochInvalidOrPtr3997 = and i1 %cusan_isEpochInvalid3995, %cusan_isLocali13996, !dbg !1861
  %cusan_tagPart3998 = lshr i64 %cusan_ptrInt3985, %cusan_dynOff3992, !dbg !1861
  %cusan_tag3999 = and i64 %cusan_tagPart3998, 63, !dbg !1861
  %cusan_alignMask4000 = shl i64 8, %cusan_tag3999, !dbg !1861
  %cusan_alignMask4001 = sub i64 %cusan_alignMask4000, 1, !dbg !1861
  %cusan_alignMask4002 = xor i64 %cusan_alignMask4001, -1, !dbg !1861
  %cusan_alignedPtrInt4003 = and i64 %cusan_rawPtrInt3987, %cusan_alignMask4002, !dbg !1861
  %cusan_alignedPtr4004 = inttoptr i64 %cusan_alignedPtrInt4003 to ptr, !dbg !1861
  %cusan_exactSize4005 = load i64, ptr %cusan_alignedPtr4004, align 8, !dbg !1861
  %cusan_bound4006 = add i64 %cusan_rawPtrInt3987, 4, !dbg !1861
  %cusan_sizeBound4007 = add i64 %cusan_alignedPtrInt4003, %cusan_exactSize4005, !dbg !1861
  %cusan_isInvalid4008 = icmp ugt i64 %cusan_bound4006, %cusan_sizeBound4007, !dbg !1861
  %cusan_accessOff4009 = sub i64 %cusan_rawPtrInt3987, %cusan_alignedPtrInt4003, !dbg !1861
  %cusan_isInvalidLeft4010 = icmp slt i64 %cusan_accessOff4009, 8, !dbg !1861
  %cusan_isInvalid4011 = or i1 %cusan_isInvalid4008, %cusan_isInvalidLeft4010, !dbg !1861
  %cusan_isInvalidFinal4012 = or i1 %cusan_isInvalid4011, %cusan_isInvalidPtr3986, !dbg !1861
  %cusan_isInvalidOrEpoch4013 = or i1 %cusan_isInvalidFinal4012, %cusan_isEpochInvalidOrPtr3997, !dbg !1861
  br i1 %cusan_isInvalidOrEpoch4013, label %cusan_warn4014, label %mem.cont4015, !dbg !1861, !prof !1618

mem.cont4015:                                     ; preds = %cusan_warn4014, %mem.cont3984
  %337 = load i32, ptr %cusan_rawPtr3988, align 4, !dbg !1861, !origUse0 !1836, !cusan_instrumented !1604
  %338 = sext i32 %337 to i64, !dbg !1862
  %339 = getelementptr inbounds [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr), i64 0, i64 %338, !dbg !1862
  %cusan_lowerV4016 = ptrtoint ptr %339 to i64, !dbg !1862
  %340 = add i64 %cusan_lowerV4016, 8, !dbg !1862
  %cusan_isInvalidRight4017 = icmp ugt i64 %340, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), i64 800), !dbg !1862
  %cusan_accessOff4018 = sub i64 %cusan_lowerV4016, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), !dbg !1862
  %cusan_isInvalidLeft4019 = icmp slt i64 %cusan_accessOff4018, 0, !dbg !1862
  %cusan_isInvalid4020 = or i1 %cusan_isInvalidRight4017, %cusan_isInvalidLeft4019, !dbg !1862
  br i1 %cusan_isInvalid4020, label %cusan_warn4021, label %mem.cont4022, !dbg !1862, !prof !1618

mem.cont4022:                                     ; preds = %cusan_warn4021, %mem.cont4015
  %341 = load double, ptr %339, align 8, !dbg !1862
  %cusan_ptrInt4023 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr51 to i64, !dbg !1863
  %cusan_isInvalidPtr4024 = icmp uge i64 %cusan_ptrInt4023, -9223372036854775808, !dbg !1863
  %cusan_rawPtrInt4025 = and i64 %cusan_ptrInt4023, -1152640029630136321, !dbg !1863
  %cusan_rawPtr4026 = inttoptr i64 %cusan_rawPtrInt4025 to ptr, !dbg !1863
  %cusan_isLocalShifted4027 = lshr i64 %cusan_ptrInt4023, 48, !dbg !1863
  %cusan_isLocal4028 = and i64 %cusan_isLocalShifted4027, 1, !dbg !1863
  %cusan_dynOff4029 = mul i64 %cusan_isLocal4028, 8, !dbg !1863
  %cusan_dynOff4030 = add i64 %cusan_dynOff4029, 41, !dbg !1863
  %cusan_ptrEpoch4031 = lshr i64 %cusan_ptrInt4023, 54, !dbg !1863
  %cusan_ptrEpochCast4032 = trunc i64 %cusan_ptrEpoch4031 to i8, !dbg !1863
  %cusan_isEpochInvalid4033 = icmp ugt i8 %cusan_ptrEpochCast4032, %cusan_epochRem, !dbg !1863
  %cusan_isLocali14034 = trunc i64 %cusan_isLocal4028 to i1, !dbg !1863
  %cusan_isEpochInvalidOrPtr4035 = and i1 %cusan_isEpochInvalid4033, %cusan_isLocali14034, !dbg !1863
  %cusan_tagPart4036 = lshr i64 %cusan_ptrInt4023, %cusan_dynOff4030, !dbg !1863
  %cusan_tag4037 = and i64 %cusan_tagPart4036, 63, !dbg !1863
  %cusan_alignMask4038 = shl i64 8, %cusan_tag4037, !dbg !1863
  %cusan_alignMask4039 = sub i64 %cusan_alignMask4038, 1, !dbg !1863
  %cusan_alignMask4040 = xor i64 %cusan_alignMask4039, -1, !dbg !1863
  %cusan_alignedPtrInt4041 = and i64 %cusan_rawPtrInt4025, %cusan_alignMask4040, !dbg !1863
  %cusan_alignedPtr4042 = inttoptr i64 %cusan_alignedPtrInt4041 to ptr, !dbg !1863
  %cusan_exactSize4043 = load i64, ptr %cusan_alignedPtr4042, align 8, !dbg !1863
  %cusan_bound4044 = add i64 %cusan_rawPtrInt4025, 8, !dbg !1863
  %cusan_sizeBound4045 = add i64 %cusan_alignedPtrInt4041, %cusan_exactSize4043, !dbg !1863
  %cusan_isInvalid4046 = icmp ugt i64 %cusan_bound4044, %cusan_sizeBound4045, !dbg !1863
  %cusan_accessOff4047 = sub i64 %cusan_rawPtrInt4025, %cusan_alignedPtrInt4041, !dbg !1863
  %cusan_isInvalidLeft4048 = icmp slt i64 %cusan_accessOff4047, 8, !dbg !1863
  %cusan_isInvalid4049 = or i1 %cusan_isInvalid4046, %cusan_isInvalidLeft4048, !dbg !1863
  %cusan_isInvalidFinal4050 = or i1 %cusan_isInvalid4049, %cusan_isInvalidPtr4024, !dbg !1863
  %cusan_isInvalidOrEpoch4051 = or i1 %cusan_isInvalidFinal4050, %cusan_isEpochInvalidOrPtr4035, !dbg !1863
  br i1 %cusan_isInvalidOrEpoch4051, label %cusan_warn4052, label %mem.cont4053, !dbg !1863, !prof !1618

mem.cont4053:                                     ; preds = %cusan_warn4052, %mem.cont4022
  %342 = load ptr, ptr %cusan_rawPtr4026, align 8, !dbg !1863, !origUse0 !1649, !cusan_instrumented !1604
  %cusan_ptrInt4054 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1864
  %cusan_isInvalidPtr4055 = icmp uge i64 %cusan_ptrInt4054, -9223372036854775808, !dbg !1864
  %cusan_rawPtrInt4056 = and i64 %cusan_ptrInt4054, -1152640029630136321, !dbg !1864
  %cusan_rawPtr4057 = inttoptr i64 %cusan_rawPtrInt4056 to ptr, !dbg !1864
  %cusan_isLocalShifted4058 = lshr i64 %cusan_ptrInt4054, 48, !dbg !1864
  %cusan_isLocal4059 = and i64 %cusan_isLocalShifted4058, 1, !dbg !1864
  %cusan_dynOff4060 = mul i64 %cusan_isLocal4059, 8, !dbg !1864
  %cusan_dynOff4061 = add i64 %cusan_dynOff4060, 41, !dbg !1864
  %cusan_ptrEpoch4062 = lshr i64 %cusan_ptrInt4054, 54, !dbg !1864
  %cusan_ptrEpochCast4063 = trunc i64 %cusan_ptrEpoch4062 to i8, !dbg !1864
  %cusan_isEpochInvalid4064 = icmp ugt i8 %cusan_ptrEpochCast4063, %cusan_epochRem, !dbg !1864
  %cusan_isLocali14065 = trunc i64 %cusan_isLocal4059 to i1, !dbg !1864
  %cusan_isEpochInvalidOrPtr4066 = and i1 %cusan_isEpochInvalid4064, %cusan_isLocali14065, !dbg !1864
  %cusan_tagPart4067 = lshr i64 %cusan_ptrInt4054, %cusan_dynOff4061, !dbg !1864
  %cusan_tag4068 = and i64 %cusan_tagPart4067, 63, !dbg !1864
  %cusan_alignMask4069 = shl i64 8, %cusan_tag4068, !dbg !1864
  %cusan_alignMask4070 = sub i64 %cusan_alignMask4069, 1, !dbg !1864
  %cusan_alignMask4071 = xor i64 %cusan_alignMask4070, -1, !dbg !1864
  %cusan_alignedPtrInt4072 = and i64 %cusan_rawPtrInt4056, %cusan_alignMask4071, !dbg !1864
  %cusan_alignedPtr4073 = inttoptr i64 %cusan_alignedPtrInt4072 to ptr, !dbg !1864
  %cusan_exactSize4074 = load i64, ptr %cusan_alignedPtr4073, align 8, !dbg !1864
  %cusan_bound4075 = add i64 %cusan_rawPtrInt4056, 4, !dbg !1864
  %cusan_sizeBound4076 = add i64 %cusan_alignedPtrInt4072, %cusan_exactSize4074, !dbg !1864
  %cusan_isInvalid4077 = icmp ugt i64 %cusan_bound4075, %cusan_sizeBound4076, !dbg !1864
  %cusan_accessOff4078 = sub i64 %cusan_rawPtrInt4056, %cusan_alignedPtrInt4072, !dbg !1864
  %cusan_isInvalidLeft4079 = icmp slt i64 %cusan_accessOff4078, 8, !dbg !1864
  %cusan_isInvalid4080 = or i1 %cusan_isInvalid4077, %cusan_isInvalidLeft4079, !dbg !1864
  %cusan_isInvalidFinal4081 = or i1 %cusan_isInvalid4080, %cusan_isInvalidPtr4055, !dbg !1864
  %cusan_isInvalidOrEpoch4082 = or i1 %cusan_isInvalidFinal4081, %cusan_isEpochInvalidOrPtr4066, !dbg !1864
  br i1 %cusan_isInvalidOrEpoch4082, label %cusan_warn4083, label %mem.cont4084, !dbg !1864, !prof !1618

mem.cont4084:                                     ; preds = %cusan_warn4083, %mem.cont4053
  %343 = load i32, ptr %cusan_rawPtr4057, align 4, !dbg !1864, !origUse0 !1836, !cusan_instrumented !1604
  %344 = mul nsw i32 %343, 100, !dbg !1865
  %cusan_ptrInt4085 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1866
  %cusan_isInvalidPtr4086 = icmp uge i64 %cusan_ptrInt4085, -9223372036854775808, !dbg !1866
  %cusan_rawPtrInt4087 = and i64 %cusan_ptrInt4085, -1152640029630136321, !dbg !1866
  %cusan_rawPtr4088 = inttoptr i64 %cusan_rawPtrInt4087 to ptr, !dbg !1866
  %cusan_isLocalShifted4089 = lshr i64 %cusan_ptrInt4085, 48, !dbg !1866
  %cusan_isLocal4090 = and i64 %cusan_isLocalShifted4089, 1, !dbg !1866
  %cusan_dynOff4091 = mul i64 %cusan_isLocal4090, 8, !dbg !1866
  %cusan_dynOff4092 = add i64 %cusan_dynOff4091, 41, !dbg !1866
  %cusan_ptrEpoch4093 = lshr i64 %cusan_ptrInt4085, 54, !dbg !1866
  %cusan_ptrEpochCast4094 = trunc i64 %cusan_ptrEpoch4093 to i8, !dbg !1866
  %cusan_isEpochInvalid4095 = icmp ugt i8 %cusan_ptrEpochCast4094, %cusan_epochRem, !dbg !1866
  %cusan_isLocali14096 = trunc i64 %cusan_isLocal4090 to i1, !dbg !1866
  %cusan_isEpochInvalidOrPtr4097 = and i1 %cusan_isEpochInvalid4095, %cusan_isLocali14096, !dbg !1866
  %cusan_tagPart4098 = lshr i64 %cusan_ptrInt4085, %cusan_dynOff4092, !dbg !1866
  %cusan_tag4099 = and i64 %cusan_tagPart4098, 63, !dbg !1866
  %cusan_alignMask4100 = shl i64 8, %cusan_tag4099, !dbg !1866
  %cusan_alignMask4101 = sub i64 %cusan_alignMask4100, 1, !dbg !1866
  %cusan_alignMask4102 = xor i64 %cusan_alignMask4101, -1, !dbg !1866
  %cusan_alignedPtrInt4103 = and i64 %cusan_rawPtrInt4087, %cusan_alignMask4102, !dbg !1866
  %cusan_alignedPtr4104 = inttoptr i64 %cusan_alignedPtrInt4103 to ptr, !dbg !1866
  %cusan_exactSize4105 = load i64, ptr %cusan_alignedPtr4104, align 8, !dbg !1866
  %cusan_bound4106 = add i64 %cusan_rawPtrInt4087, 4, !dbg !1866
  %cusan_sizeBound4107 = add i64 %cusan_alignedPtrInt4103, %cusan_exactSize4105, !dbg !1866
  %cusan_isInvalid4108 = icmp ugt i64 %cusan_bound4106, %cusan_sizeBound4107, !dbg !1866
  %cusan_accessOff4109 = sub i64 %cusan_rawPtrInt4087, %cusan_alignedPtrInt4103, !dbg !1866
  %cusan_isInvalidLeft4110 = icmp slt i64 %cusan_accessOff4109, 8, !dbg !1866
  %cusan_isInvalid4111 = or i1 %cusan_isInvalid4108, %cusan_isInvalidLeft4110, !dbg !1866
  %cusan_isInvalidFinal4112 = or i1 %cusan_isInvalid4111, %cusan_isInvalidPtr4086, !dbg !1866
  %cusan_isInvalidOrEpoch4113 = or i1 %cusan_isInvalidFinal4112, %cusan_isEpochInvalidOrPtr4097, !dbg !1866
  br i1 %cusan_isInvalidOrEpoch4113, label %cusan_warn4114, label %mem.cont4115, !dbg !1866, !prof !1618

mem.cont4115:                                     ; preds = %cusan_warn4114, %mem.cont4084
  %345 = load i32, ptr %cusan_rawPtr4088, align 4, !dbg !1866, !origUse0 !1687, !cusan_instrumented !1604
  %346 = add nsw i32 %344, %345, !dbg !1867
  %347 = sext i32 %346 to i64, !dbg !1863
  %348 = getelementptr inbounds double, ptr %342, i64 %347, !dbg !1863
  %cusan_origPtrInt493 = ptrtoint ptr %342 to i64, !dbg !1863
  %cusan_gepPtrInt494 = ptrtoint ptr %348 to i64, !dbg !1863
  %cusan_isLocalShifted495 = lshr i64 %cusan_origPtrInt493, 48, !dbg !1863
  %cusan_isLocal496 = and i64 %cusan_isLocalShifted495, 1, !dbg !1863
  %cusan_dynOff497 = mul i64 %cusan_isLocal496, 8, !dbg !1863
  %cusan_dynOff498 = add i64 %cusan_dynOff497, 41, !dbg !1863
  %cusan_tagPart499 = lshr i64 %cusan_origPtrInt493, %cusan_dynOff498, !dbg !1863
  %cusan_tag500 = and i64 %cusan_tagPart499, 63, !dbg !1863
  %cusan_shiftBaseSize501 = add i64 %cusan_tag500, 3, !dbg !1863
  %cusan_leastBits502 = xor i64 %cusan_origPtrInt493, %cusan_gepPtrInt494, !dbg !1863
  %cusan_isInvalid503 = lshr i64 %cusan_leastBits502, %cusan_shiftBaseSize501, !dbg !1863
  %cusan_isInvalidCmp504 = icmp ugt i64 %cusan_isInvalid503, 0, !dbg !1863
  %cusan_isInvalidZExt505 = zext i1 %cusan_isInvalidCmp504 to i64, !dbg !1863
  %cusan_isInvalidShifted506 = shl i64 %cusan_isInvalidZExt505, 63, !dbg !1863
  %cusan_newGEPInt507 = or i64 %cusan_gepPtrInt494, %cusan_isInvalidShifted506, !dbg !1863
  %cusan_newGEP508 = inttoptr i64 %cusan_newGEPInt507 to ptr, !dbg !1863
  %cusan_ptrInt4116 = ptrtoint ptr %cusan_newGEP508 to i64, !dbg !1863
  %cusan_isInvalidPtr4117 = icmp uge i64 %cusan_ptrInt4116, -9223372036854775808, !dbg !1863
  %cusan_rawPtrInt4118 = and i64 %cusan_ptrInt4116, -1152640029630136321, !dbg !1863
  %cusan_rawPtr4119 = inttoptr i64 %cusan_rawPtrInt4118 to ptr, !dbg !1863
  %cusan_isLocalShifted4120 = lshr i64 %cusan_ptrInt4116, 48, !dbg !1863
  %cusan_isLocal4121 = and i64 %cusan_isLocalShifted4120, 1, !dbg !1863
  %cusan_dynOff4122 = mul i64 %cusan_isLocal4121, 8, !dbg !1863
  %cusan_dynOff4123 = add i64 %cusan_dynOff4122, 41, !dbg !1863
  %cusan_ptrEpoch4124 = lshr i64 %cusan_ptrInt4116, 54, !dbg !1863
  %cusan_ptrEpochCast4125 = trunc i64 %cusan_ptrEpoch4124 to i8, !dbg !1863
  %cusan_isEpochInvalid4126 = icmp ugt i8 %cusan_ptrEpochCast4125, %cusan_epochRem, !dbg !1863
  %cusan_isLocali14127 = trunc i64 %cusan_isLocal4121 to i1, !dbg !1863
  %cusan_isEpochInvalidOrPtr4128 = and i1 %cusan_isEpochInvalid4126, %cusan_isLocali14127, !dbg !1863
  %cusan_tagPart4129 = lshr i64 %cusan_ptrInt4116, %cusan_dynOff4123, !dbg !1863
  %cusan_tag4130 = and i64 %cusan_tagPart4129, 63, !dbg !1863
  %cusan_alignMask4131 = shl i64 8, %cusan_tag4130, !dbg !1863
  %cusan_alignMask4132 = sub i64 %cusan_alignMask4131, 1, !dbg !1863
  %cusan_alignMask4133 = xor i64 %cusan_alignMask4132, -1, !dbg !1863
  %cusan_alignedPtrInt4134 = and i64 %cusan_rawPtrInt4118, %cusan_alignMask4133, !dbg !1863
  %cusan_alignedPtr4135 = inttoptr i64 %cusan_alignedPtrInt4134 to ptr, !dbg !1863
  %cusan_exactSize4136 = load i64, ptr %cusan_alignedPtr4135, align 8, !dbg !1863
  %cusan_bound4137 = add i64 %cusan_rawPtrInt4118, 8, !dbg !1863
  %cusan_sizeBound4138 = add i64 %cusan_alignedPtrInt4134, %cusan_exactSize4136, !dbg !1863
  %cusan_isInvalid4139 = icmp ugt i64 %cusan_bound4137, %cusan_sizeBound4138, !dbg !1863
  %cusan_accessOff4140 = sub i64 %cusan_rawPtrInt4118, %cusan_alignedPtrInt4134, !dbg !1863
  %cusan_isInvalidLeft4141 = icmp slt i64 %cusan_accessOff4140, 8, !dbg !1863
  %cusan_isInvalid4142 = or i1 %cusan_isInvalid4139, %cusan_isInvalidLeft4141, !dbg !1863
  %cusan_isInvalidFinal4143 = or i1 %cusan_isInvalid4142, %cusan_isInvalidPtr4117, !dbg !1863
  %cusan_isInvalidOrEpoch4144 = or i1 %cusan_isInvalidFinal4143, %cusan_isEpochInvalidOrPtr4128, !dbg !1863
  br i1 %cusan_isInvalidOrEpoch4144, label %cusan_warn4145, label %mem.cont4146, !dbg !1863, !prof !1618

mem.cont4146:                                     ; preds = %cusan_warn4145, %mem.cont4115
  %349 = load double, ptr %cusan_rawPtr4119, align 8, !dbg !1863, !cusan_instrumented !1604
  %350 = fmul contract double %341, %349, !dbg !1868
  %cusan_ptrInt4147 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr183 to i64, !dbg !1869
  %cusan_isInvalidPtr4148 = icmp uge i64 %cusan_ptrInt4147, -9223372036854775808, !dbg !1869
  %cusan_rawPtrInt4149 = and i64 %cusan_ptrInt4147, -1152640029630136321, !dbg !1869
  %cusan_rawPtr4150 = inttoptr i64 %cusan_rawPtrInt4149 to ptr, !dbg !1869
  %cusan_isLocalShifted4151 = lshr i64 %cusan_ptrInt4147, 48, !dbg !1869
  %cusan_isLocal4152 = and i64 %cusan_isLocalShifted4151, 1, !dbg !1869
  %cusan_dynOff4153 = mul i64 %cusan_isLocal4152, 8, !dbg !1869
  %cusan_dynOff4154 = add i64 %cusan_dynOff4153, 41, !dbg !1869
  %cusan_ptrEpoch4155 = lshr i64 %cusan_ptrInt4147, 54, !dbg !1869
  %cusan_ptrEpochCast4156 = trunc i64 %cusan_ptrEpoch4155 to i8, !dbg !1869
  %cusan_isEpochInvalid4157 = icmp ugt i8 %cusan_ptrEpochCast4156, %cusan_epochRem, !dbg !1869
  %cusan_isLocali14158 = trunc i64 %cusan_isLocal4152 to i1, !dbg !1869
  %cusan_isEpochInvalidOrPtr4159 = and i1 %cusan_isEpochInvalid4157, %cusan_isLocali14158, !dbg !1869
  %cusan_tagPart4160 = lshr i64 %cusan_ptrInt4147, %cusan_dynOff4154, !dbg !1869
  %cusan_tag4161 = and i64 %cusan_tagPart4160, 63, !dbg !1869
  %cusan_alignMask4162 = shl i64 8, %cusan_tag4161, !dbg !1869
  %cusan_alignMask4163 = sub i64 %cusan_alignMask4162, 1, !dbg !1869
  %cusan_alignMask4164 = xor i64 %cusan_alignMask4163, -1, !dbg !1869
  %cusan_alignedPtrInt4165 = and i64 %cusan_rawPtrInt4149, %cusan_alignMask4164, !dbg !1869
  %cusan_alignedPtr4166 = inttoptr i64 %cusan_alignedPtrInt4165 to ptr, !dbg !1869
  %cusan_exactSize4167 = load i64, ptr %cusan_alignedPtr4166, align 8, !dbg !1869
  %cusan_bound4168 = add i64 %cusan_rawPtrInt4149, 8, !dbg !1869
  %cusan_sizeBound4169 = add i64 %cusan_alignedPtrInt4165, %cusan_exactSize4167, !dbg !1869
  %cusan_isInvalid4170 = icmp ugt i64 %cusan_bound4168, %cusan_sizeBound4169, !dbg !1869
  %cusan_accessOff4171 = sub i64 %cusan_rawPtrInt4149, %cusan_alignedPtrInt4165, !dbg !1869
  %cusan_isInvalidLeft4172 = icmp slt i64 %cusan_accessOff4171, 8, !dbg !1869
  %cusan_isInvalid4173 = or i1 %cusan_isInvalid4170, %cusan_isInvalidLeft4172, !dbg !1869
  %cusan_isInvalidFinal4174 = or i1 %cusan_isInvalid4173, %cusan_isInvalidPtr4148, !dbg !1869
  %cusan_isInvalidOrEpoch4175 = or i1 %cusan_isInvalidFinal4174, %cusan_isEpochInvalidOrPtr4159, !dbg !1869
  br i1 %cusan_isInvalidOrEpoch4175, label %cusan_warn4176, label %mem.cont4177, !dbg !1869, !prof !1618

mem.cont4177:                                     ; preds = %cusan_warn4176, %mem.cont4146
  %351 = load double, ptr %cusan_rawPtr4150, align 8, !dbg !1869, !origUse0 !1716, !cusan_instrumented !1604
  %352 = fadd contract double %351, %350, !dbg !1869
  %cusan_ptrInt4178 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr183 to i64, !dbg !1869
  %cusan_isInvalidPtr4179 = icmp uge i64 %cusan_ptrInt4178, -9223372036854775808, !dbg !1869
  %cusan_rawPtrInt4180 = and i64 %cusan_ptrInt4178, -1152640029630136321, !dbg !1869
  %cusan_rawPtr4181 = inttoptr i64 %cusan_rawPtrInt4180 to ptr, !dbg !1869
  %cusan_isLocalShifted4182 = lshr i64 %cusan_ptrInt4178, 48, !dbg !1869
  %cusan_isLocal4183 = and i64 %cusan_isLocalShifted4182, 1, !dbg !1869
  %cusan_dynOff4184 = mul i64 %cusan_isLocal4183, 8, !dbg !1869
  %cusan_dynOff4185 = add i64 %cusan_dynOff4184, 41, !dbg !1869
  %cusan_ptrEpoch4186 = lshr i64 %cusan_ptrInt4178, 54, !dbg !1869
  %cusan_ptrEpochCast4187 = trunc i64 %cusan_ptrEpoch4186 to i8, !dbg !1869
  %cusan_isEpochInvalid4188 = icmp ugt i8 %cusan_ptrEpochCast4187, %cusan_epochRem, !dbg !1869
  %cusan_isLocali14189 = trunc i64 %cusan_isLocal4183 to i1, !dbg !1869
  %cusan_isEpochInvalidOrPtr4190 = and i1 %cusan_isEpochInvalid4188, %cusan_isLocali14189, !dbg !1869
  %cusan_tagPart4191 = lshr i64 %cusan_ptrInt4178, %cusan_dynOff4185, !dbg !1869
  %cusan_tag4192 = and i64 %cusan_tagPart4191, 63, !dbg !1869
  %cusan_alignMask4193 = shl i64 8, %cusan_tag4192, !dbg !1869
  %cusan_alignMask4194 = sub i64 %cusan_alignMask4193, 1, !dbg !1869
  %cusan_alignMask4195 = xor i64 %cusan_alignMask4194, -1, !dbg !1869
  %cusan_alignedPtrInt4196 = and i64 %cusan_rawPtrInt4180, %cusan_alignMask4195, !dbg !1869
  %cusan_alignedPtr4197 = inttoptr i64 %cusan_alignedPtrInt4196 to ptr, !dbg !1869
  %cusan_exactSize4198 = load i64, ptr %cusan_alignedPtr4197, align 8, !dbg !1869
  %cusan_bound4199 = add i64 %cusan_rawPtrInt4180, 8, !dbg !1869
  %cusan_sizeBound4200 = add i64 %cusan_alignedPtrInt4196, %cusan_exactSize4198, !dbg !1869
  %cusan_isInvalid4201 = icmp ugt i64 %cusan_bound4199, %cusan_sizeBound4200, !dbg !1869
  %cusan_accessOff4202 = sub i64 %cusan_rawPtrInt4180, %cusan_alignedPtrInt4196, !dbg !1869
  %cusan_isInvalidLeft4203 = icmp slt i64 %cusan_accessOff4202, 8, !dbg !1869
  %cusan_isInvalid4204 = or i1 %cusan_isInvalid4201, %cusan_isInvalidLeft4203, !dbg !1869
  %cusan_isInvalidFinal4205 = or i1 %cusan_isInvalid4204, %cusan_isInvalidPtr4179, !dbg !1869
  %cusan_isInvalidOrEpoch4206 = or i1 %cusan_isInvalidFinal4205, %cusan_isEpochInvalidOrPtr4190, !dbg !1869
  br i1 %cusan_isInvalidOrEpoch4206, label %cusan_warn4207, label %mem.cont4208, !dbg !1869, !prof !1618

mem.cont4208:                                     ; preds = %cusan_warn4207, %mem.cont4177
  store double %352, ptr %cusan_rawPtr4181, align 8, !dbg !1869, !origUse1 !1716, !cusan_instrumented !1604
  %cusan_ptrInt4209 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1870
  %cusan_isInvalidPtr4210 = icmp uge i64 %cusan_ptrInt4209, -9223372036854775808, !dbg !1870
  %cusan_rawPtrInt4211 = and i64 %cusan_ptrInt4209, -1152640029630136321, !dbg !1870
  %cusan_rawPtr4212 = inttoptr i64 %cusan_rawPtrInt4211 to ptr, !dbg !1870
  %cusan_isLocalShifted4213 = lshr i64 %cusan_ptrInt4209, 48, !dbg !1870
  %cusan_isLocal4214 = and i64 %cusan_isLocalShifted4213, 1, !dbg !1870
  %cusan_dynOff4215 = mul i64 %cusan_isLocal4214, 8, !dbg !1870
  %cusan_dynOff4216 = add i64 %cusan_dynOff4215, 41, !dbg !1870
  %cusan_ptrEpoch4217 = lshr i64 %cusan_ptrInt4209, 54, !dbg !1870
  %cusan_ptrEpochCast4218 = trunc i64 %cusan_ptrEpoch4217 to i8, !dbg !1870
  %cusan_isEpochInvalid4219 = icmp ugt i8 %cusan_ptrEpochCast4218, %cusan_epochRem, !dbg !1870
  %cusan_isLocali14220 = trunc i64 %cusan_isLocal4214 to i1, !dbg !1870
  %cusan_isEpochInvalidOrPtr4221 = and i1 %cusan_isEpochInvalid4219, %cusan_isLocali14220, !dbg !1870
  %cusan_tagPart4222 = lshr i64 %cusan_ptrInt4209, %cusan_dynOff4216, !dbg !1870
  %cusan_tag4223 = and i64 %cusan_tagPart4222, 63, !dbg !1870
  %cusan_alignMask4224 = shl i64 8, %cusan_tag4223, !dbg !1870
  %cusan_alignMask4225 = sub i64 %cusan_alignMask4224, 1, !dbg !1870
  %cusan_alignMask4226 = xor i64 %cusan_alignMask4225, -1, !dbg !1870
  %cusan_alignedPtrInt4227 = and i64 %cusan_rawPtrInt4211, %cusan_alignMask4226, !dbg !1870
  %cusan_alignedPtr4228 = inttoptr i64 %cusan_alignedPtrInt4227 to ptr, !dbg !1870
  %cusan_exactSize4229 = load i64, ptr %cusan_alignedPtr4228, align 8, !dbg !1870
  %cusan_bound4230 = add i64 %cusan_rawPtrInt4211, 4, !dbg !1870
  %cusan_sizeBound4231 = add i64 %cusan_alignedPtrInt4227, %cusan_exactSize4229, !dbg !1870
  %cusan_isInvalid4232 = icmp ugt i64 %cusan_bound4230, %cusan_sizeBound4231, !dbg !1870
  %cusan_accessOff4233 = sub i64 %cusan_rawPtrInt4211, %cusan_alignedPtrInt4227, !dbg !1870
  %cusan_isInvalidLeft4234 = icmp slt i64 %cusan_accessOff4233, 8, !dbg !1870
  %cusan_isInvalid4235 = or i1 %cusan_isInvalid4232, %cusan_isInvalidLeft4234, !dbg !1870
  %cusan_isInvalidFinal4236 = or i1 %cusan_isInvalid4235, %cusan_isInvalidPtr4210, !dbg !1870
  %cusan_isInvalidOrEpoch4237 = or i1 %cusan_isInvalidFinal4236, %cusan_isEpochInvalidOrPtr4221, !dbg !1870
  br i1 %cusan_isInvalidOrEpoch4237, label %cusan_warn4238, label %mem.cont4239, !dbg !1870, !prof !1618

mem.cont4239:                                     ; preds = %cusan_warn4238, %mem.cont4208
  %353 = load i32, ptr %cusan_rawPtr4212, align 4, !dbg !1870, !origUse0 !1836, !cusan_instrumented !1604
  %354 = sext i32 %353 to i64, !dbg !1871
  %355 = getelementptr inbounds [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr), i64 0, i64 %354, !dbg !1871
  %cusan_lowerV4240 = ptrtoint ptr %355 to i64, !dbg !1871
  %356 = add i64 %cusan_lowerV4240, 8, !dbg !1871
  %cusan_isInvalidRight4241 = icmp ugt i64 %356, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), i64 800), !dbg !1871
  %cusan_accessOff4242 = sub i64 %cusan_lowerV4240, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), !dbg !1871
  %cusan_isInvalidLeft4243 = icmp slt i64 %cusan_accessOff4242, 0, !dbg !1871
  %cusan_isInvalid4244 = or i1 %cusan_isInvalidRight4241, %cusan_isInvalidLeft4243, !dbg !1871
  br i1 %cusan_isInvalid4244, label %cusan_warn4245, label %mem.cont4246, !dbg !1871, !prof !1618

mem.cont4246:                                     ; preds = %cusan_warn4245, %mem.cont4239
  %357 = load double, ptr %355, align 8, !dbg !1871
  %cusan_ptrInt4247 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr87 to i64, !dbg !1872
  %cusan_isInvalidPtr4248 = icmp uge i64 %cusan_ptrInt4247, -9223372036854775808, !dbg !1872
  %cusan_rawPtrInt4249 = and i64 %cusan_ptrInt4247, -1152640029630136321, !dbg !1872
  %cusan_rawPtr4250 = inttoptr i64 %cusan_rawPtrInt4249 to ptr, !dbg !1872
  %cusan_isLocalShifted4251 = lshr i64 %cusan_ptrInt4247, 48, !dbg !1872
  %cusan_isLocal4252 = and i64 %cusan_isLocalShifted4251, 1, !dbg !1872
  %cusan_dynOff4253 = mul i64 %cusan_isLocal4252, 8, !dbg !1872
  %cusan_dynOff4254 = add i64 %cusan_dynOff4253, 41, !dbg !1872
  %cusan_ptrEpoch4255 = lshr i64 %cusan_ptrInt4247, 54, !dbg !1872
  %cusan_ptrEpochCast4256 = trunc i64 %cusan_ptrEpoch4255 to i8, !dbg !1872
  %cusan_isEpochInvalid4257 = icmp ugt i8 %cusan_ptrEpochCast4256, %cusan_epochRem, !dbg !1872
  %cusan_isLocali14258 = trunc i64 %cusan_isLocal4252 to i1, !dbg !1872
  %cusan_isEpochInvalidOrPtr4259 = and i1 %cusan_isEpochInvalid4257, %cusan_isLocali14258, !dbg !1872
  %cusan_tagPart4260 = lshr i64 %cusan_ptrInt4247, %cusan_dynOff4254, !dbg !1872
  %cusan_tag4261 = and i64 %cusan_tagPart4260, 63, !dbg !1872
  %cusan_alignMask4262 = shl i64 8, %cusan_tag4261, !dbg !1872
  %cusan_alignMask4263 = sub i64 %cusan_alignMask4262, 1, !dbg !1872
  %cusan_alignMask4264 = xor i64 %cusan_alignMask4263, -1, !dbg !1872
  %cusan_alignedPtrInt4265 = and i64 %cusan_rawPtrInt4249, %cusan_alignMask4264, !dbg !1872
  %cusan_alignedPtr4266 = inttoptr i64 %cusan_alignedPtrInt4265 to ptr, !dbg !1872
  %cusan_exactSize4267 = load i64, ptr %cusan_alignedPtr4266, align 8, !dbg !1872
  %cusan_bound4268 = add i64 %cusan_rawPtrInt4249, 8, !dbg !1872
  %cusan_sizeBound4269 = add i64 %cusan_alignedPtrInt4265, %cusan_exactSize4267, !dbg !1872
  %cusan_isInvalid4270 = icmp ugt i64 %cusan_bound4268, %cusan_sizeBound4269, !dbg !1872
  %cusan_accessOff4271 = sub i64 %cusan_rawPtrInt4249, %cusan_alignedPtrInt4265, !dbg !1872
  %cusan_isInvalidLeft4272 = icmp slt i64 %cusan_accessOff4271, 8, !dbg !1872
  %cusan_isInvalid4273 = or i1 %cusan_isInvalid4270, %cusan_isInvalidLeft4272, !dbg !1872
  %cusan_isInvalidFinal4274 = or i1 %cusan_isInvalid4273, %cusan_isInvalidPtr4248, !dbg !1872
  %cusan_isInvalidOrEpoch4275 = or i1 %cusan_isInvalidFinal4274, %cusan_isEpochInvalidOrPtr4259, !dbg !1872
  br i1 %cusan_isInvalidOrEpoch4275, label %cusan_warn4276, label %mem.cont4277, !dbg !1872, !prof !1618

mem.cont4277:                                     ; preds = %cusan_warn4276, %mem.cont4246
  %358 = load ptr, ptr %cusan_rawPtr4250, align 8, !dbg !1872, !origUse0 !1667, !cusan_instrumented !1604
  %cusan_ptrInt4278 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1873
  %cusan_isInvalidPtr4279 = icmp uge i64 %cusan_ptrInt4278, -9223372036854775808, !dbg !1873
  %cusan_rawPtrInt4280 = and i64 %cusan_ptrInt4278, -1152640029630136321, !dbg !1873
  %cusan_rawPtr4281 = inttoptr i64 %cusan_rawPtrInt4280 to ptr, !dbg !1873
  %cusan_isLocalShifted4282 = lshr i64 %cusan_ptrInt4278, 48, !dbg !1873
  %cusan_isLocal4283 = and i64 %cusan_isLocalShifted4282, 1, !dbg !1873
  %cusan_dynOff4284 = mul i64 %cusan_isLocal4283, 8, !dbg !1873
  %cusan_dynOff4285 = add i64 %cusan_dynOff4284, 41, !dbg !1873
  %cusan_ptrEpoch4286 = lshr i64 %cusan_ptrInt4278, 54, !dbg !1873
  %cusan_ptrEpochCast4287 = trunc i64 %cusan_ptrEpoch4286 to i8, !dbg !1873
  %cusan_isEpochInvalid4288 = icmp ugt i8 %cusan_ptrEpochCast4287, %cusan_epochRem, !dbg !1873
  %cusan_isLocali14289 = trunc i64 %cusan_isLocal4283 to i1, !dbg !1873
  %cusan_isEpochInvalidOrPtr4290 = and i1 %cusan_isEpochInvalid4288, %cusan_isLocali14289, !dbg !1873
  %cusan_tagPart4291 = lshr i64 %cusan_ptrInt4278, %cusan_dynOff4285, !dbg !1873
  %cusan_tag4292 = and i64 %cusan_tagPart4291, 63, !dbg !1873
  %cusan_alignMask4293 = shl i64 8, %cusan_tag4292, !dbg !1873
  %cusan_alignMask4294 = sub i64 %cusan_alignMask4293, 1, !dbg !1873
  %cusan_alignMask4295 = xor i64 %cusan_alignMask4294, -1, !dbg !1873
  %cusan_alignedPtrInt4296 = and i64 %cusan_rawPtrInt4280, %cusan_alignMask4295, !dbg !1873
  %cusan_alignedPtr4297 = inttoptr i64 %cusan_alignedPtrInt4296 to ptr, !dbg !1873
  %cusan_exactSize4298 = load i64, ptr %cusan_alignedPtr4297, align 8, !dbg !1873
  %cusan_bound4299 = add i64 %cusan_rawPtrInt4280, 4, !dbg !1873
  %cusan_sizeBound4300 = add i64 %cusan_alignedPtrInt4296, %cusan_exactSize4298, !dbg !1873
  %cusan_isInvalid4301 = icmp ugt i64 %cusan_bound4299, %cusan_sizeBound4300, !dbg !1873
  %cusan_accessOff4302 = sub i64 %cusan_rawPtrInt4280, %cusan_alignedPtrInt4296, !dbg !1873
  %cusan_isInvalidLeft4303 = icmp slt i64 %cusan_accessOff4302, 8, !dbg !1873
  %cusan_isInvalid4304 = or i1 %cusan_isInvalid4301, %cusan_isInvalidLeft4303, !dbg !1873
  %cusan_isInvalidFinal4305 = or i1 %cusan_isInvalid4304, %cusan_isInvalidPtr4279, !dbg !1873
  %cusan_isInvalidOrEpoch4306 = or i1 %cusan_isInvalidFinal4305, %cusan_isEpochInvalidOrPtr4290, !dbg !1873
  br i1 %cusan_isInvalidOrEpoch4306, label %cusan_warn4307, label %mem.cont4308, !dbg !1873, !prof !1618

mem.cont4308:                                     ; preds = %cusan_warn4307, %mem.cont4277
  %359 = load i32, ptr %cusan_rawPtr4281, align 4, !dbg !1873, !origUse0 !1836, !cusan_instrumented !1604
  %360 = mul nsw i32 %359, 100, !dbg !1874
  %cusan_ptrInt4309 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1875
  %cusan_isInvalidPtr4310 = icmp uge i64 %cusan_ptrInt4309, -9223372036854775808, !dbg !1875
  %cusan_rawPtrInt4311 = and i64 %cusan_ptrInt4309, -1152640029630136321, !dbg !1875
  %cusan_rawPtr4312 = inttoptr i64 %cusan_rawPtrInt4311 to ptr, !dbg !1875
  %cusan_isLocalShifted4313 = lshr i64 %cusan_ptrInt4309, 48, !dbg !1875
  %cusan_isLocal4314 = and i64 %cusan_isLocalShifted4313, 1, !dbg !1875
  %cusan_dynOff4315 = mul i64 %cusan_isLocal4314, 8, !dbg !1875
  %cusan_dynOff4316 = add i64 %cusan_dynOff4315, 41, !dbg !1875
  %cusan_ptrEpoch4317 = lshr i64 %cusan_ptrInt4309, 54, !dbg !1875
  %cusan_ptrEpochCast4318 = trunc i64 %cusan_ptrEpoch4317 to i8, !dbg !1875
  %cusan_isEpochInvalid4319 = icmp ugt i8 %cusan_ptrEpochCast4318, %cusan_epochRem, !dbg !1875
  %cusan_isLocali14320 = trunc i64 %cusan_isLocal4314 to i1, !dbg !1875
  %cusan_isEpochInvalidOrPtr4321 = and i1 %cusan_isEpochInvalid4319, %cusan_isLocali14320, !dbg !1875
  %cusan_tagPart4322 = lshr i64 %cusan_ptrInt4309, %cusan_dynOff4316, !dbg !1875
  %cusan_tag4323 = and i64 %cusan_tagPart4322, 63, !dbg !1875
  %cusan_alignMask4324 = shl i64 8, %cusan_tag4323, !dbg !1875
  %cusan_alignMask4325 = sub i64 %cusan_alignMask4324, 1, !dbg !1875
  %cusan_alignMask4326 = xor i64 %cusan_alignMask4325, -1, !dbg !1875
  %cusan_alignedPtrInt4327 = and i64 %cusan_rawPtrInt4311, %cusan_alignMask4326, !dbg !1875
  %cusan_alignedPtr4328 = inttoptr i64 %cusan_alignedPtrInt4327 to ptr, !dbg !1875
  %cusan_exactSize4329 = load i64, ptr %cusan_alignedPtr4328, align 8, !dbg !1875
  %cusan_bound4330 = add i64 %cusan_rawPtrInt4311, 4, !dbg !1875
  %cusan_sizeBound4331 = add i64 %cusan_alignedPtrInt4327, %cusan_exactSize4329, !dbg !1875
  %cusan_isInvalid4332 = icmp ugt i64 %cusan_bound4330, %cusan_sizeBound4331, !dbg !1875
  %cusan_accessOff4333 = sub i64 %cusan_rawPtrInt4311, %cusan_alignedPtrInt4327, !dbg !1875
  %cusan_isInvalidLeft4334 = icmp slt i64 %cusan_accessOff4333, 8, !dbg !1875
  %cusan_isInvalid4335 = or i1 %cusan_isInvalid4332, %cusan_isInvalidLeft4334, !dbg !1875
  %cusan_isInvalidFinal4336 = or i1 %cusan_isInvalid4335, %cusan_isInvalidPtr4310, !dbg !1875
  %cusan_isInvalidOrEpoch4337 = or i1 %cusan_isInvalidFinal4336, %cusan_isEpochInvalidOrPtr4321, !dbg !1875
  br i1 %cusan_isInvalidOrEpoch4337, label %cusan_warn4338, label %mem.cont4339, !dbg !1875, !prof !1618

mem.cont4339:                                     ; preds = %cusan_warn4338, %mem.cont4308
  %361 = load i32, ptr %cusan_rawPtr4312, align 4, !dbg !1875, !origUse0 !1687, !cusan_instrumented !1604
  %362 = add nsw i32 %360, %361, !dbg !1876
  %363 = sext i32 %362 to i64, !dbg !1872
  %364 = getelementptr inbounds double, ptr %358, i64 %363, !dbg !1872
  %cusan_origPtrInt509 = ptrtoint ptr %358 to i64, !dbg !1872
  %cusan_gepPtrInt510 = ptrtoint ptr %364 to i64, !dbg !1872
  %cusan_isLocalShifted511 = lshr i64 %cusan_origPtrInt509, 48, !dbg !1872
  %cusan_isLocal512 = and i64 %cusan_isLocalShifted511, 1, !dbg !1872
  %cusan_dynOff513 = mul i64 %cusan_isLocal512, 8, !dbg !1872
  %cusan_dynOff514 = add i64 %cusan_dynOff513, 41, !dbg !1872
  %cusan_tagPart515 = lshr i64 %cusan_origPtrInt509, %cusan_dynOff514, !dbg !1872
  %cusan_tag516 = and i64 %cusan_tagPart515, 63, !dbg !1872
  %cusan_shiftBaseSize517 = add i64 %cusan_tag516, 3, !dbg !1872
  %cusan_leastBits518 = xor i64 %cusan_origPtrInt509, %cusan_gepPtrInt510, !dbg !1872
  %cusan_isInvalid519 = lshr i64 %cusan_leastBits518, %cusan_shiftBaseSize517, !dbg !1872
  %cusan_isInvalidCmp520 = icmp ugt i64 %cusan_isInvalid519, 0, !dbg !1872
  %cusan_isInvalidZExt521 = zext i1 %cusan_isInvalidCmp520 to i64, !dbg !1872
  %cusan_isInvalidShifted522 = shl i64 %cusan_isInvalidZExt521, 63, !dbg !1872
  %cusan_newGEPInt523 = or i64 %cusan_gepPtrInt510, %cusan_isInvalidShifted522, !dbg !1872
  %cusan_newGEP524 = inttoptr i64 %cusan_newGEPInt523 to ptr, !dbg !1872
  %cusan_ptrInt4340 = ptrtoint ptr %cusan_newGEP524 to i64, !dbg !1872
  %cusan_isInvalidPtr4341 = icmp uge i64 %cusan_ptrInt4340, -9223372036854775808, !dbg !1872
  %cusan_rawPtrInt4342 = and i64 %cusan_ptrInt4340, -1152640029630136321, !dbg !1872
  %cusan_rawPtr4343 = inttoptr i64 %cusan_rawPtrInt4342 to ptr, !dbg !1872
  %cusan_isLocalShifted4344 = lshr i64 %cusan_ptrInt4340, 48, !dbg !1872
  %cusan_isLocal4345 = and i64 %cusan_isLocalShifted4344, 1, !dbg !1872
  %cusan_dynOff4346 = mul i64 %cusan_isLocal4345, 8, !dbg !1872
  %cusan_dynOff4347 = add i64 %cusan_dynOff4346, 41, !dbg !1872
  %cusan_ptrEpoch4348 = lshr i64 %cusan_ptrInt4340, 54, !dbg !1872
  %cusan_ptrEpochCast4349 = trunc i64 %cusan_ptrEpoch4348 to i8, !dbg !1872
  %cusan_isEpochInvalid4350 = icmp ugt i8 %cusan_ptrEpochCast4349, %cusan_epochRem, !dbg !1872
  %cusan_isLocali14351 = trunc i64 %cusan_isLocal4345 to i1, !dbg !1872
  %cusan_isEpochInvalidOrPtr4352 = and i1 %cusan_isEpochInvalid4350, %cusan_isLocali14351, !dbg !1872
  %cusan_tagPart4353 = lshr i64 %cusan_ptrInt4340, %cusan_dynOff4347, !dbg !1872
  %cusan_tag4354 = and i64 %cusan_tagPart4353, 63, !dbg !1872
  %cusan_alignMask4355 = shl i64 8, %cusan_tag4354, !dbg !1872
  %cusan_alignMask4356 = sub i64 %cusan_alignMask4355, 1, !dbg !1872
  %cusan_alignMask4357 = xor i64 %cusan_alignMask4356, -1, !dbg !1872
  %cusan_alignedPtrInt4358 = and i64 %cusan_rawPtrInt4342, %cusan_alignMask4357, !dbg !1872
  %cusan_alignedPtr4359 = inttoptr i64 %cusan_alignedPtrInt4358 to ptr, !dbg !1872
  %cusan_exactSize4360 = load i64, ptr %cusan_alignedPtr4359, align 8, !dbg !1872
  %cusan_bound4361 = add i64 %cusan_rawPtrInt4342, 8, !dbg !1872
  %cusan_sizeBound4362 = add i64 %cusan_alignedPtrInt4358, %cusan_exactSize4360, !dbg !1872
  %cusan_isInvalid4363 = icmp ugt i64 %cusan_bound4361, %cusan_sizeBound4362, !dbg !1872
  %cusan_accessOff4364 = sub i64 %cusan_rawPtrInt4342, %cusan_alignedPtrInt4358, !dbg !1872
  %cusan_isInvalidLeft4365 = icmp slt i64 %cusan_accessOff4364, 8, !dbg !1872
  %cusan_isInvalid4366 = or i1 %cusan_isInvalid4363, %cusan_isInvalidLeft4365, !dbg !1872
  %cusan_isInvalidFinal4367 = or i1 %cusan_isInvalid4366, %cusan_isInvalidPtr4341, !dbg !1872
  %cusan_isInvalidOrEpoch4368 = or i1 %cusan_isInvalidFinal4367, %cusan_isEpochInvalidOrPtr4352, !dbg !1872
  br i1 %cusan_isInvalidOrEpoch4368, label %cusan_warn4369, label %mem.cont4370, !dbg !1872, !prof !1618

mem.cont4370:                                     ; preds = %cusan_warn4369, %mem.cont4339
  %365 = load double, ptr %cusan_rawPtr4343, align 8, !dbg !1872, !cusan_instrumented !1604
  %366 = fmul contract double %357, %365, !dbg !1877
  %cusan_ptrInt4371 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr189 to i64, !dbg !1878
  %cusan_isInvalidPtr4372 = icmp uge i64 %cusan_ptrInt4371, -9223372036854775808, !dbg !1878
  %cusan_rawPtrInt4373 = and i64 %cusan_ptrInt4371, -1152640029630136321, !dbg !1878
  %cusan_rawPtr4374 = inttoptr i64 %cusan_rawPtrInt4373 to ptr, !dbg !1878
  %cusan_isLocalShifted4375 = lshr i64 %cusan_ptrInt4371, 48, !dbg !1878
  %cusan_isLocal4376 = and i64 %cusan_isLocalShifted4375, 1, !dbg !1878
  %cusan_dynOff4377 = mul i64 %cusan_isLocal4376, 8, !dbg !1878
  %cusan_dynOff4378 = add i64 %cusan_dynOff4377, 41, !dbg !1878
  %cusan_ptrEpoch4379 = lshr i64 %cusan_ptrInt4371, 54, !dbg !1878
  %cusan_ptrEpochCast4380 = trunc i64 %cusan_ptrEpoch4379 to i8, !dbg !1878
  %cusan_isEpochInvalid4381 = icmp ugt i8 %cusan_ptrEpochCast4380, %cusan_epochRem, !dbg !1878
  %cusan_isLocali14382 = trunc i64 %cusan_isLocal4376 to i1, !dbg !1878
  %cusan_isEpochInvalidOrPtr4383 = and i1 %cusan_isEpochInvalid4381, %cusan_isLocali14382, !dbg !1878
  %cusan_tagPart4384 = lshr i64 %cusan_ptrInt4371, %cusan_dynOff4378, !dbg !1878
  %cusan_tag4385 = and i64 %cusan_tagPart4384, 63, !dbg !1878
  %cusan_alignMask4386 = shl i64 8, %cusan_tag4385, !dbg !1878
  %cusan_alignMask4387 = sub i64 %cusan_alignMask4386, 1, !dbg !1878
  %cusan_alignMask4388 = xor i64 %cusan_alignMask4387, -1, !dbg !1878
  %cusan_alignedPtrInt4389 = and i64 %cusan_rawPtrInt4373, %cusan_alignMask4388, !dbg !1878
  %cusan_alignedPtr4390 = inttoptr i64 %cusan_alignedPtrInt4389 to ptr, !dbg !1878
  %cusan_exactSize4391 = load i64, ptr %cusan_alignedPtr4390, align 8, !dbg !1878
  %cusan_bound4392 = add i64 %cusan_rawPtrInt4373, 8, !dbg !1878
  %cusan_sizeBound4393 = add i64 %cusan_alignedPtrInt4389, %cusan_exactSize4391, !dbg !1878
  %cusan_isInvalid4394 = icmp ugt i64 %cusan_bound4392, %cusan_sizeBound4393, !dbg !1878
  %cusan_accessOff4395 = sub i64 %cusan_rawPtrInt4373, %cusan_alignedPtrInt4389, !dbg !1878
  %cusan_isInvalidLeft4396 = icmp slt i64 %cusan_accessOff4395, 8, !dbg !1878
  %cusan_isInvalid4397 = or i1 %cusan_isInvalid4394, %cusan_isInvalidLeft4396, !dbg !1878
  %cusan_isInvalidFinal4398 = or i1 %cusan_isInvalid4397, %cusan_isInvalidPtr4372, !dbg !1878
  %cusan_isInvalidOrEpoch4399 = or i1 %cusan_isInvalidFinal4398, %cusan_isEpochInvalidOrPtr4383, !dbg !1878
  br i1 %cusan_isInvalidOrEpoch4399, label %cusan_warn4400, label %mem.cont4401, !dbg !1878, !prof !1618

mem.cont4401:                                     ; preds = %cusan_warn4400, %mem.cont4370
  %367 = load double, ptr %cusan_rawPtr4374, align 8, !dbg !1878, !origUse0 !1719, !cusan_instrumented !1604
  %368 = fadd contract double %367, %366, !dbg !1878
  %cusan_ptrInt4402 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr189 to i64, !dbg !1878
  %cusan_isInvalidPtr4403 = icmp uge i64 %cusan_ptrInt4402, -9223372036854775808, !dbg !1878
  %cusan_rawPtrInt4404 = and i64 %cusan_ptrInt4402, -1152640029630136321, !dbg !1878
  %cusan_rawPtr4405 = inttoptr i64 %cusan_rawPtrInt4404 to ptr, !dbg !1878
  %cusan_isLocalShifted4406 = lshr i64 %cusan_ptrInt4402, 48, !dbg !1878
  %cusan_isLocal4407 = and i64 %cusan_isLocalShifted4406, 1, !dbg !1878
  %cusan_dynOff4408 = mul i64 %cusan_isLocal4407, 8, !dbg !1878
  %cusan_dynOff4409 = add i64 %cusan_dynOff4408, 41, !dbg !1878
  %cusan_ptrEpoch4410 = lshr i64 %cusan_ptrInt4402, 54, !dbg !1878
  %cusan_ptrEpochCast4411 = trunc i64 %cusan_ptrEpoch4410 to i8, !dbg !1878
  %cusan_isEpochInvalid4412 = icmp ugt i8 %cusan_ptrEpochCast4411, %cusan_epochRem, !dbg !1878
  %cusan_isLocali14413 = trunc i64 %cusan_isLocal4407 to i1, !dbg !1878
  %cusan_isEpochInvalidOrPtr4414 = and i1 %cusan_isEpochInvalid4412, %cusan_isLocali14413, !dbg !1878
  %cusan_tagPart4415 = lshr i64 %cusan_ptrInt4402, %cusan_dynOff4409, !dbg !1878
  %cusan_tag4416 = and i64 %cusan_tagPart4415, 63, !dbg !1878
  %cusan_alignMask4417 = shl i64 8, %cusan_tag4416, !dbg !1878
  %cusan_alignMask4418 = sub i64 %cusan_alignMask4417, 1, !dbg !1878
  %cusan_alignMask4419 = xor i64 %cusan_alignMask4418, -1, !dbg !1878
  %cusan_alignedPtrInt4420 = and i64 %cusan_rawPtrInt4404, %cusan_alignMask4419, !dbg !1878
  %cusan_alignedPtr4421 = inttoptr i64 %cusan_alignedPtrInt4420 to ptr, !dbg !1878
  %cusan_exactSize4422 = load i64, ptr %cusan_alignedPtr4421, align 8, !dbg !1878
  %cusan_bound4423 = add i64 %cusan_rawPtrInt4404, 8, !dbg !1878
  %cusan_sizeBound4424 = add i64 %cusan_alignedPtrInt4420, %cusan_exactSize4422, !dbg !1878
  %cusan_isInvalid4425 = icmp ugt i64 %cusan_bound4423, %cusan_sizeBound4424, !dbg !1878
  %cusan_accessOff4426 = sub i64 %cusan_rawPtrInt4404, %cusan_alignedPtrInt4420, !dbg !1878
  %cusan_isInvalidLeft4427 = icmp slt i64 %cusan_accessOff4426, 8, !dbg !1878
  %cusan_isInvalid4428 = or i1 %cusan_isInvalid4425, %cusan_isInvalidLeft4427, !dbg !1878
  %cusan_isInvalidFinal4429 = or i1 %cusan_isInvalid4428, %cusan_isInvalidPtr4403, !dbg !1878
  %cusan_isInvalidOrEpoch4430 = or i1 %cusan_isInvalidFinal4429, %cusan_isEpochInvalidOrPtr4414, !dbg !1878
  br i1 %cusan_isInvalidOrEpoch4430, label %cusan_warn4431, label %mem.cont4432, !dbg !1878, !prof !1618

mem.cont4432:                                     ; preds = %cusan_warn4431, %mem.cont4401
  store double %368, ptr %cusan_rawPtr4405, align 8, !dbg !1878, !origUse1 !1719, !cusan_instrumented !1604
  br label %369, !dbg !1879

369:                                              ; preds = %mem.cont4432
  %cusan_ptrInt4433 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1880
  %cusan_isInvalidPtr4434 = icmp uge i64 %cusan_ptrInt4433, -9223372036854775808, !dbg !1880
  %cusan_rawPtrInt4435 = and i64 %cusan_ptrInt4433, -1152640029630136321, !dbg !1880
  %cusan_rawPtr4436 = inttoptr i64 %cusan_rawPtrInt4435 to ptr, !dbg !1880
  %cusan_isLocalShifted4437 = lshr i64 %cusan_ptrInt4433, 48, !dbg !1880
  %cusan_isLocal4438 = and i64 %cusan_isLocalShifted4437, 1, !dbg !1880
  %cusan_dynOff4439 = mul i64 %cusan_isLocal4438, 8, !dbg !1880
  %cusan_dynOff4440 = add i64 %cusan_dynOff4439, 41, !dbg !1880
  %cusan_ptrEpoch4441 = lshr i64 %cusan_ptrInt4433, 54, !dbg !1880
  %cusan_ptrEpochCast4442 = trunc i64 %cusan_ptrEpoch4441 to i8, !dbg !1880
  %cusan_isEpochInvalid4443 = icmp ugt i8 %cusan_ptrEpochCast4442, %cusan_epochRem, !dbg !1880
  %cusan_isLocali14444 = trunc i64 %cusan_isLocal4438 to i1, !dbg !1880
  %cusan_isEpochInvalidOrPtr4445 = and i1 %cusan_isEpochInvalid4443, %cusan_isLocali14444, !dbg !1880
  %cusan_tagPart4446 = lshr i64 %cusan_ptrInt4433, %cusan_dynOff4440, !dbg !1880
  %cusan_tag4447 = and i64 %cusan_tagPart4446, 63, !dbg !1880
  %cusan_alignMask4448 = shl i64 8, %cusan_tag4447, !dbg !1880
  %cusan_alignMask4449 = sub i64 %cusan_alignMask4448, 1, !dbg !1880
  %cusan_alignMask4450 = xor i64 %cusan_alignMask4449, -1, !dbg !1880
  %cusan_alignedPtrInt4451 = and i64 %cusan_rawPtrInt4435, %cusan_alignMask4450, !dbg !1880
  %cusan_alignedPtr4452 = inttoptr i64 %cusan_alignedPtrInt4451 to ptr, !dbg !1880
  %cusan_exactSize4453 = load i64, ptr %cusan_alignedPtr4452, align 8, !dbg !1880
  %cusan_bound4454 = add i64 %cusan_rawPtrInt4435, 4, !dbg !1880
  %cusan_sizeBound4455 = add i64 %cusan_alignedPtrInt4451, %cusan_exactSize4453, !dbg !1880
  %cusan_isInvalid4456 = icmp ugt i64 %cusan_bound4454, %cusan_sizeBound4455, !dbg !1880
  %cusan_accessOff4457 = sub i64 %cusan_rawPtrInt4435, %cusan_alignedPtrInt4451, !dbg !1880
  %cusan_isInvalidLeft4458 = icmp slt i64 %cusan_accessOff4457, 8, !dbg !1880
  %cusan_isInvalid4459 = or i1 %cusan_isInvalid4456, %cusan_isInvalidLeft4458, !dbg !1880
  %cusan_isInvalidFinal4460 = or i1 %cusan_isInvalid4459, %cusan_isInvalidPtr4434, !dbg !1880
  %cusan_isInvalidOrEpoch4461 = or i1 %cusan_isInvalidFinal4460, %cusan_isEpochInvalidOrPtr4445, !dbg !1880
  br i1 %cusan_isInvalidOrEpoch4461, label %cusan_warn4462, label %mem.cont4463, !dbg !1880, !prof !1618

mem.cont4463:                                     ; preds = %cusan_warn4462, %369
  %370 = load i32, ptr %cusan_rawPtr4436, align 4, !dbg !1880, !origUse0 !1836, !cusan_instrumented !1604
  %371 = add nsw i32 %370, 1, !dbg !1880
  %cusan_ptrInt4464 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr207 to i64, !dbg !1880
  %cusan_isInvalidPtr4465 = icmp uge i64 %cusan_ptrInt4464, -9223372036854775808, !dbg !1880
  %cusan_rawPtrInt4466 = and i64 %cusan_ptrInt4464, -1152640029630136321, !dbg !1880
  %cusan_rawPtr4467 = inttoptr i64 %cusan_rawPtrInt4466 to ptr, !dbg !1880
  %cusan_isLocalShifted4468 = lshr i64 %cusan_ptrInt4464, 48, !dbg !1880
  %cusan_isLocal4469 = and i64 %cusan_isLocalShifted4468, 1, !dbg !1880
  %cusan_dynOff4470 = mul i64 %cusan_isLocal4469, 8, !dbg !1880
  %cusan_dynOff4471 = add i64 %cusan_dynOff4470, 41, !dbg !1880
  %cusan_ptrEpoch4472 = lshr i64 %cusan_ptrInt4464, 54, !dbg !1880
  %cusan_ptrEpochCast4473 = trunc i64 %cusan_ptrEpoch4472 to i8, !dbg !1880
  %cusan_isEpochInvalid4474 = icmp ugt i8 %cusan_ptrEpochCast4473, %cusan_epochRem, !dbg !1880
  %cusan_isLocali14475 = trunc i64 %cusan_isLocal4469 to i1, !dbg !1880
  %cusan_isEpochInvalidOrPtr4476 = and i1 %cusan_isEpochInvalid4474, %cusan_isLocali14475, !dbg !1880
  %cusan_tagPart4477 = lshr i64 %cusan_ptrInt4464, %cusan_dynOff4471, !dbg !1880
  %cusan_tag4478 = and i64 %cusan_tagPart4477, 63, !dbg !1880
  %cusan_alignMask4479 = shl i64 8, %cusan_tag4478, !dbg !1880
  %cusan_alignMask4480 = sub i64 %cusan_alignMask4479, 1, !dbg !1880
  %cusan_alignMask4481 = xor i64 %cusan_alignMask4480, -1, !dbg !1880
  %cusan_alignedPtrInt4482 = and i64 %cusan_rawPtrInt4466, %cusan_alignMask4481, !dbg !1880
  %cusan_alignedPtr4483 = inttoptr i64 %cusan_alignedPtrInt4482 to ptr, !dbg !1880
  %cusan_exactSize4484 = load i64, ptr %cusan_alignedPtr4483, align 8, !dbg !1880
  %cusan_bound4485 = add i64 %cusan_rawPtrInt4466, 4, !dbg !1880
  %cusan_sizeBound4486 = add i64 %cusan_alignedPtrInt4482, %cusan_exactSize4484, !dbg !1880
  %cusan_isInvalid4487 = icmp ugt i64 %cusan_bound4485, %cusan_sizeBound4486, !dbg !1880
  %cusan_accessOff4488 = sub i64 %cusan_rawPtrInt4466, %cusan_alignedPtrInt4482, !dbg !1880
  %cusan_isInvalidLeft4489 = icmp slt i64 %cusan_accessOff4488, 8, !dbg !1880
  %cusan_isInvalid4490 = or i1 %cusan_isInvalid4487, %cusan_isInvalidLeft4489, !dbg !1880
  %cusan_isInvalidFinal4491 = or i1 %cusan_isInvalid4490, %cusan_isInvalidPtr4465, !dbg !1880
  %cusan_isInvalidOrEpoch4492 = or i1 %cusan_isInvalidFinal4491, %cusan_isEpochInvalidOrPtr4476, !dbg !1880
  br i1 %cusan_isInvalidOrEpoch4492, label %cusan_warn4493, label %mem.cont4494, !dbg !1880, !prof !1618

mem.cont4494:                                     ; preds = %cusan_warn4493, %mem.cont4463
  store i32 %371, ptr %cusan_rawPtr4467, align 4, !dbg !1880, !origUse1 !1836, !cusan_instrumented !1604
  br label %301, !dbg !1881, !llvm.loop !1882

372:                                              ; preds = %mem.cont3536
  %373 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 1, !dbg !1884, !origUse0 !1721
  %cusan_origPtrInt525 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1884
  %cusan_gepPtrInt526 = ptrtoint ptr %373 to i64, !dbg !1884
  %cusan_isLocalShifted527 = lshr i64 %cusan_origPtrInt525, 48, !dbg !1884
  %cusan_isLocal528 = and i64 %cusan_isLocalShifted527, 1, !dbg !1884
  %cusan_dynOff529 = mul i64 %cusan_isLocal528, 8, !dbg !1884
  %cusan_dynOff530 = add i64 %cusan_dynOff529, 41, !dbg !1884
  %cusan_tagPart531 = lshr i64 %cusan_origPtrInt525, %cusan_dynOff530, !dbg !1884
  %cusan_tag532 = and i64 %cusan_tagPart531, 63, !dbg !1884
  %cusan_shiftBaseSize533 = add i64 %cusan_tag532, 3, !dbg !1884
  %cusan_leastBits534 = xor i64 %cusan_origPtrInt525, %cusan_gepPtrInt526, !dbg !1884
  %cusan_isInvalid535 = lshr i64 %cusan_leastBits534, %cusan_shiftBaseSize533, !dbg !1884
  %cusan_isInvalidCmp536 = icmp ugt i64 %cusan_isInvalid535, 0, !dbg !1884
  %cusan_isInvalidZExt537 = zext i1 %cusan_isInvalidCmp536 to i64, !dbg !1884
  %cusan_isInvalidShifted538 = shl i64 %cusan_isInvalidZExt537, 63, !dbg !1884
  %cusan_newGEPInt539 = or i64 %cusan_gepPtrInt526, %cusan_isInvalidShifted538, !dbg !1884
  %cusan_newGEP540 = inttoptr i64 %cusan_newGEPInt539 to ptr, !dbg !1884
  %cusan_ptrInt4495 = ptrtoint ptr %cusan_newGEP540 to i64, !dbg !1884
  %cusan_isInvalidPtr4496 = icmp uge i64 %cusan_ptrInt4495, -9223372036854775808, !dbg !1884
  %cusan_rawPtrInt4497 = and i64 %cusan_ptrInt4495, -1152640029630136321, !dbg !1884
  %cusan_rawPtr4498 = inttoptr i64 %cusan_rawPtrInt4497 to ptr, !dbg !1884
  %cusan_isLocalShifted4499 = lshr i64 %cusan_ptrInt4495, 48, !dbg !1884
  %cusan_isLocal4500 = and i64 %cusan_isLocalShifted4499, 1, !dbg !1884
  %cusan_dynOff4501 = mul i64 %cusan_isLocal4500, 8, !dbg !1884
  %cusan_dynOff4502 = add i64 %cusan_dynOff4501, 41, !dbg !1884
  %cusan_ptrEpoch4503 = lshr i64 %cusan_ptrInt4495, 54, !dbg !1884
  %cusan_ptrEpochCast4504 = trunc i64 %cusan_ptrEpoch4503 to i8, !dbg !1884
  %cusan_isEpochInvalid4505 = icmp ugt i8 %cusan_ptrEpochCast4504, %cusan_epochRem, !dbg !1884
  %cusan_isLocali14506 = trunc i64 %cusan_isLocal4500 to i1, !dbg !1884
  %cusan_isEpochInvalidOrPtr4507 = and i1 %cusan_isEpochInvalid4505, %cusan_isLocali14506, !dbg !1884
  %cusan_tagPart4508 = lshr i64 %cusan_ptrInt4495, %cusan_dynOff4502, !dbg !1884
  %cusan_tag4509 = and i64 %cusan_tagPart4508, 63, !dbg !1884
  %cusan_alignMask4510 = shl i64 8, %cusan_tag4509, !dbg !1884
  %cusan_alignMask4511 = sub i64 %cusan_alignMask4510, 1, !dbg !1884
  %cusan_alignMask4512 = xor i64 %cusan_alignMask4511, -1, !dbg !1884
  %cusan_alignedPtrInt4513 = and i64 %cusan_rawPtrInt4497, %cusan_alignMask4512, !dbg !1884
  %cusan_alignedPtr4514 = inttoptr i64 %cusan_alignedPtrInt4513 to ptr, !dbg !1884
  %cusan_exactSize4515 = load i64, ptr %cusan_alignedPtr4514, align 8, !dbg !1884
  %cusan_bound4516 = add i64 %cusan_rawPtrInt4497, 8, !dbg !1884
  %cusan_sizeBound4517 = add i64 %cusan_alignedPtrInt4513, %cusan_exactSize4515, !dbg !1884
  %cusan_isInvalid4518 = icmp ugt i64 %cusan_bound4516, %cusan_sizeBound4517, !dbg !1884
  %cusan_accessOff4519 = sub i64 %cusan_rawPtrInt4497, %cusan_alignedPtrInt4513, !dbg !1884
  %cusan_isInvalidLeft4520 = icmp slt i64 %cusan_accessOff4519, 8, !dbg !1884
  %cusan_isInvalid4521 = or i1 %cusan_isInvalid4518, %cusan_isInvalidLeft4520, !dbg !1884
  %cusan_isInvalidFinal4522 = or i1 %cusan_isInvalid4521, %cusan_isInvalidPtr4496, !dbg !1884
  %cusan_isInvalidOrEpoch4523 = or i1 %cusan_isInvalidFinal4522, %cusan_isEpochInvalidOrPtr4507, !dbg !1884
  br i1 %cusan_isInvalidOrEpoch4523, label %cusan_warn4524, label %mem.cont4525, !dbg !1884, !prof !1618

mem.cont4525:                                     ; preds = %cusan_warn4524, %372
  %374 = load double, ptr %cusan_rawPtr4498, align 8, !dbg !1884, !cusan_instrumented !1604
  %cusan_ptrInt4526 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr63 to i64, !dbg !1885
  %cusan_isInvalidPtr4527 = icmp uge i64 %cusan_ptrInt4526, -9223372036854775808, !dbg !1885
  %cusan_rawPtrInt4528 = and i64 %cusan_ptrInt4526, -1152640029630136321, !dbg !1885
  %cusan_rawPtr4529 = inttoptr i64 %cusan_rawPtrInt4528 to ptr, !dbg !1885
  %cusan_isLocalShifted4530 = lshr i64 %cusan_ptrInt4526, 48, !dbg !1885
  %cusan_isLocal4531 = and i64 %cusan_isLocalShifted4530, 1, !dbg !1885
  %cusan_dynOff4532 = mul i64 %cusan_isLocal4531, 8, !dbg !1885
  %cusan_dynOff4533 = add i64 %cusan_dynOff4532, 41, !dbg !1885
  %cusan_ptrEpoch4534 = lshr i64 %cusan_ptrInt4526, 54, !dbg !1885
  %cusan_ptrEpochCast4535 = trunc i64 %cusan_ptrEpoch4534 to i8, !dbg !1885
  %cusan_isEpochInvalid4536 = icmp ugt i8 %cusan_ptrEpochCast4535, %cusan_epochRem, !dbg !1885
  %cusan_isLocali14537 = trunc i64 %cusan_isLocal4531 to i1, !dbg !1885
  %cusan_isEpochInvalidOrPtr4538 = and i1 %cusan_isEpochInvalid4536, %cusan_isLocali14537, !dbg !1885
  %cusan_tagPart4539 = lshr i64 %cusan_ptrInt4526, %cusan_dynOff4533, !dbg !1885
  %cusan_tag4540 = and i64 %cusan_tagPart4539, 63, !dbg !1885
  %cusan_alignMask4541 = shl i64 8, %cusan_tag4540, !dbg !1885
  %cusan_alignMask4542 = sub i64 %cusan_alignMask4541, 1, !dbg !1885
  %cusan_alignMask4543 = xor i64 %cusan_alignMask4542, -1, !dbg !1885
  %cusan_alignedPtrInt4544 = and i64 %cusan_rawPtrInt4528, %cusan_alignMask4543, !dbg !1885
  %cusan_alignedPtr4545 = inttoptr i64 %cusan_alignedPtrInt4544 to ptr, !dbg !1885
  %cusan_exactSize4546 = load i64, ptr %cusan_alignedPtr4545, align 8, !dbg !1885
  %cusan_bound4547 = add i64 %cusan_rawPtrInt4528, 8, !dbg !1885
  %cusan_sizeBound4548 = add i64 %cusan_alignedPtrInt4544, %cusan_exactSize4546, !dbg !1885
  %cusan_isInvalid4549 = icmp ugt i64 %cusan_bound4547, %cusan_sizeBound4548, !dbg !1885
  %cusan_accessOff4550 = sub i64 %cusan_rawPtrInt4528, %cusan_alignedPtrInt4544, !dbg !1885
  %cusan_isInvalidLeft4551 = icmp slt i64 %cusan_accessOff4550, 8, !dbg !1885
  %cusan_isInvalid4552 = or i1 %cusan_isInvalid4549, %cusan_isInvalidLeft4551, !dbg !1885
  %cusan_isInvalidFinal4553 = or i1 %cusan_isInvalid4552, %cusan_isInvalidPtr4527, !dbg !1885
  %cusan_isInvalidOrEpoch4554 = or i1 %cusan_isInvalidFinal4553, %cusan_isEpochInvalidOrPtr4538, !dbg !1885
  br i1 %cusan_isInvalidOrEpoch4554, label %cusan_warn4555, label %mem.cont4556, !dbg !1885, !prof !1618

mem.cont4556:                                     ; preds = %cusan_warn4555, %mem.cont4525
  %375 = load ptr, ptr %cusan_rawPtr4529, align 8, !dbg !1885, !origUse0 !1655, !cusan_instrumented !1604
  %cusan_ptrInt4557 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1886
  %cusan_isInvalidPtr4558 = icmp uge i64 %cusan_ptrInt4557, -9223372036854775808, !dbg !1886
  %cusan_rawPtrInt4559 = and i64 %cusan_ptrInt4557, -1152640029630136321, !dbg !1886
  %cusan_rawPtr4560 = inttoptr i64 %cusan_rawPtrInt4559 to ptr, !dbg !1886
  %cusan_isLocalShifted4561 = lshr i64 %cusan_ptrInt4557, 48, !dbg !1886
  %cusan_isLocal4562 = and i64 %cusan_isLocalShifted4561, 1, !dbg !1886
  %cusan_dynOff4563 = mul i64 %cusan_isLocal4562, 8, !dbg !1886
  %cusan_dynOff4564 = add i64 %cusan_dynOff4563, 41, !dbg !1886
  %cusan_ptrEpoch4565 = lshr i64 %cusan_ptrInt4557, 54, !dbg !1886
  %cusan_ptrEpochCast4566 = trunc i64 %cusan_ptrEpoch4565 to i8, !dbg !1886
  %cusan_isEpochInvalid4567 = icmp ugt i8 %cusan_ptrEpochCast4566, %cusan_epochRem, !dbg !1886
  %cusan_isLocali14568 = trunc i64 %cusan_isLocal4562 to i1, !dbg !1886
  %cusan_isEpochInvalidOrPtr4569 = and i1 %cusan_isEpochInvalid4567, %cusan_isLocali14568, !dbg !1886
  %cusan_tagPart4570 = lshr i64 %cusan_ptrInt4557, %cusan_dynOff4564, !dbg !1886
  %cusan_tag4571 = and i64 %cusan_tagPart4570, 63, !dbg !1886
  %cusan_alignMask4572 = shl i64 8, %cusan_tag4571, !dbg !1886
  %cusan_alignMask4573 = sub i64 %cusan_alignMask4572, 1, !dbg !1886
  %cusan_alignMask4574 = xor i64 %cusan_alignMask4573, -1, !dbg !1886
  %cusan_alignedPtrInt4575 = and i64 %cusan_rawPtrInt4559, %cusan_alignMask4574, !dbg !1886
  %cusan_alignedPtr4576 = inttoptr i64 %cusan_alignedPtrInt4575 to ptr, !dbg !1886
  %cusan_exactSize4577 = load i64, ptr %cusan_alignedPtr4576, align 8, !dbg !1886
  %cusan_bound4578 = add i64 %cusan_rawPtrInt4559, 4, !dbg !1886
  %cusan_sizeBound4579 = add i64 %cusan_alignedPtrInt4575, %cusan_exactSize4577, !dbg !1886
  %cusan_isInvalid4580 = icmp ugt i64 %cusan_bound4578, %cusan_sizeBound4579, !dbg !1886
  %cusan_accessOff4581 = sub i64 %cusan_rawPtrInt4559, %cusan_alignedPtrInt4575, !dbg !1886
  %cusan_isInvalidLeft4582 = icmp slt i64 %cusan_accessOff4581, 8, !dbg !1886
  %cusan_isInvalid4583 = or i1 %cusan_isInvalid4580, %cusan_isInvalidLeft4582, !dbg !1886
  %cusan_isInvalidFinal4584 = or i1 %cusan_isInvalid4583, %cusan_isInvalidPtr4558, !dbg !1886
  %cusan_isInvalidOrEpoch4585 = or i1 %cusan_isInvalidFinal4584, %cusan_isEpochInvalidOrPtr4569, !dbg !1886
  br i1 %cusan_isInvalidOrEpoch4585, label %cusan_warn4586, label %mem.cont4587, !dbg !1886, !prof !1618

mem.cont4587:                                     ; preds = %cusan_warn4586, %mem.cont4556
  %376 = load i32, ptr %cusan_rawPtr4560, align 4, !dbg !1886, !origUse0 !1687, !cusan_instrumented !1604
  %377 = sext i32 %376 to i64, !dbg !1885
  %378 = getelementptr inbounds double, ptr %375, i64 %377, !dbg !1885
  %cusan_origPtrInt541 = ptrtoint ptr %375 to i64, !dbg !1885
  %cusan_gepPtrInt542 = ptrtoint ptr %378 to i64, !dbg !1885
  %cusan_isLocalShifted543 = lshr i64 %cusan_origPtrInt541, 48, !dbg !1885
  %cusan_isLocal544 = and i64 %cusan_isLocalShifted543, 1, !dbg !1885
  %cusan_dynOff545 = mul i64 %cusan_isLocal544, 8, !dbg !1885
  %cusan_dynOff546 = add i64 %cusan_dynOff545, 41, !dbg !1885
  %cusan_tagPart547 = lshr i64 %cusan_origPtrInt541, %cusan_dynOff546, !dbg !1885
  %cusan_tag548 = and i64 %cusan_tagPart547, 63, !dbg !1885
  %cusan_shiftBaseSize549 = add i64 %cusan_tag548, 3, !dbg !1885
  %cusan_leastBits550 = xor i64 %cusan_origPtrInt541, %cusan_gepPtrInt542, !dbg !1885
  %cusan_isInvalid551 = lshr i64 %cusan_leastBits550, %cusan_shiftBaseSize549, !dbg !1885
  %cusan_isInvalidCmp552 = icmp ugt i64 %cusan_isInvalid551, 0, !dbg !1885
  %cusan_isInvalidZExt553 = zext i1 %cusan_isInvalidCmp552 to i64, !dbg !1885
  %cusan_isInvalidShifted554 = shl i64 %cusan_isInvalidZExt553, 63, !dbg !1885
  %cusan_newGEPInt555 = or i64 %cusan_gepPtrInt542, %cusan_isInvalidShifted554, !dbg !1885
  %cusan_newGEP556 = inttoptr i64 %cusan_newGEPInt555 to ptr, !dbg !1885
  %cusan_ptrInt4588 = ptrtoint ptr %cusan_newGEP556 to i64, !dbg !1885
  %cusan_isInvalidPtr4589 = icmp uge i64 %cusan_ptrInt4588, -9223372036854775808, !dbg !1885
  %cusan_rawPtrInt4590 = and i64 %cusan_ptrInt4588, -1152640029630136321, !dbg !1885
  %cusan_rawPtr4591 = inttoptr i64 %cusan_rawPtrInt4590 to ptr, !dbg !1885
  %cusan_isLocalShifted4592 = lshr i64 %cusan_ptrInt4588, 48, !dbg !1885
  %cusan_isLocal4593 = and i64 %cusan_isLocalShifted4592, 1, !dbg !1885
  %cusan_dynOff4594 = mul i64 %cusan_isLocal4593, 8, !dbg !1885
  %cusan_dynOff4595 = add i64 %cusan_dynOff4594, 41, !dbg !1885
  %cusan_ptrEpoch4596 = lshr i64 %cusan_ptrInt4588, 54, !dbg !1885
  %cusan_ptrEpochCast4597 = trunc i64 %cusan_ptrEpoch4596 to i8, !dbg !1885
  %cusan_isEpochInvalid4598 = icmp ugt i8 %cusan_ptrEpochCast4597, %cusan_epochRem, !dbg !1885
  %cusan_isLocali14599 = trunc i64 %cusan_isLocal4593 to i1, !dbg !1885
  %cusan_isEpochInvalidOrPtr4600 = and i1 %cusan_isEpochInvalid4598, %cusan_isLocali14599, !dbg !1885
  %cusan_tagPart4601 = lshr i64 %cusan_ptrInt4588, %cusan_dynOff4595, !dbg !1885
  %cusan_tag4602 = and i64 %cusan_tagPart4601, 63, !dbg !1885
  %cusan_alignMask4603 = shl i64 8, %cusan_tag4602, !dbg !1885
  %cusan_alignMask4604 = sub i64 %cusan_alignMask4603, 1, !dbg !1885
  %cusan_alignMask4605 = xor i64 %cusan_alignMask4604, -1, !dbg !1885
  %cusan_alignedPtrInt4606 = and i64 %cusan_rawPtrInt4590, %cusan_alignMask4605, !dbg !1885
  %cusan_alignedPtr4607 = inttoptr i64 %cusan_alignedPtrInt4606 to ptr, !dbg !1885
  %cusan_exactSize4608 = load i64, ptr %cusan_alignedPtr4607, align 8, !dbg !1885
  %cusan_bound4609 = add i64 %cusan_rawPtrInt4590, 8, !dbg !1885
  %cusan_sizeBound4610 = add i64 %cusan_alignedPtrInt4606, %cusan_exactSize4608, !dbg !1885
  %cusan_isInvalid4611 = icmp ugt i64 %cusan_bound4609, %cusan_sizeBound4610, !dbg !1885
  %cusan_accessOff4612 = sub i64 %cusan_rawPtrInt4590, %cusan_alignedPtrInt4606, !dbg !1885
  %cusan_isInvalidLeft4613 = icmp slt i64 %cusan_accessOff4612, 8, !dbg !1885
  %cusan_isInvalid4614 = or i1 %cusan_isInvalid4611, %cusan_isInvalidLeft4613, !dbg !1885
  %cusan_isInvalidFinal4615 = or i1 %cusan_isInvalid4614, %cusan_isInvalidPtr4589, !dbg !1885
  %cusan_isInvalidOrEpoch4616 = or i1 %cusan_isInvalidFinal4615, %cusan_isEpochInvalidOrPtr4600, !dbg !1885
  br i1 %cusan_isInvalidOrEpoch4616, label %cusan_warn4617, label %mem.cont4618, !dbg !1885, !prof !1618

mem.cont4618:                                     ; preds = %cusan_warn4617, %mem.cont4587
  %379 = load double, ptr %cusan_rawPtr4591, align 8, !dbg !1885, !cusan_instrumented !1604
  %380 = fmul contract double %374, %379, !dbg !1887
  %cusan_ptrInt4619 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr171 to i64, !dbg !1888
  %cusan_isInvalidPtr4620 = icmp uge i64 %cusan_ptrInt4619, -9223372036854775808, !dbg !1888
  %cusan_rawPtrInt4621 = and i64 %cusan_ptrInt4619, -1152640029630136321, !dbg !1888
  %cusan_rawPtr4622 = inttoptr i64 %cusan_rawPtrInt4621 to ptr, !dbg !1888
  %cusan_isLocalShifted4623 = lshr i64 %cusan_ptrInt4619, 48, !dbg !1888
  %cusan_isLocal4624 = and i64 %cusan_isLocalShifted4623, 1, !dbg !1888
  %cusan_dynOff4625 = mul i64 %cusan_isLocal4624, 8, !dbg !1888
  %cusan_dynOff4626 = add i64 %cusan_dynOff4625, 41, !dbg !1888
  %cusan_ptrEpoch4627 = lshr i64 %cusan_ptrInt4619, 54, !dbg !1888
  %cusan_ptrEpochCast4628 = trunc i64 %cusan_ptrEpoch4627 to i8, !dbg !1888
  %cusan_isEpochInvalid4629 = icmp ugt i8 %cusan_ptrEpochCast4628, %cusan_epochRem, !dbg !1888
  %cusan_isLocali14630 = trunc i64 %cusan_isLocal4624 to i1, !dbg !1888
  %cusan_isEpochInvalidOrPtr4631 = and i1 %cusan_isEpochInvalid4629, %cusan_isLocali14630, !dbg !1888
  %cusan_tagPart4632 = lshr i64 %cusan_ptrInt4619, %cusan_dynOff4626, !dbg !1888
  %cusan_tag4633 = and i64 %cusan_tagPart4632, 63, !dbg !1888
  %cusan_alignMask4634 = shl i64 8, %cusan_tag4633, !dbg !1888
  %cusan_alignMask4635 = sub i64 %cusan_alignMask4634, 1, !dbg !1888
  %cusan_alignMask4636 = xor i64 %cusan_alignMask4635, -1, !dbg !1888
  %cusan_alignedPtrInt4637 = and i64 %cusan_rawPtrInt4621, %cusan_alignMask4636, !dbg !1888
  %cusan_alignedPtr4638 = inttoptr i64 %cusan_alignedPtrInt4637 to ptr, !dbg !1888
  %cusan_exactSize4639 = load i64, ptr %cusan_alignedPtr4638, align 8, !dbg !1888
  %cusan_bound4640 = add i64 %cusan_rawPtrInt4621, 8, !dbg !1888
  %cusan_sizeBound4641 = add i64 %cusan_alignedPtrInt4637, %cusan_exactSize4639, !dbg !1888
  %cusan_isInvalid4642 = icmp ugt i64 %cusan_bound4640, %cusan_sizeBound4641, !dbg !1888
  %cusan_accessOff4643 = sub i64 %cusan_rawPtrInt4621, %cusan_alignedPtrInt4637, !dbg !1888
  %cusan_isInvalidLeft4644 = icmp slt i64 %cusan_accessOff4643, 8, !dbg !1888
  %cusan_isInvalid4645 = or i1 %cusan_isInvalid4642, %cusan_isInvalidLeft4644, !dbg !1888
  %cusan_isInvalidFinal4646 = or i1 %cusan_isInvalid4645, %cusan_isInvalidPtr4620, !dbg !1888
  %cusan_isInvalidOrEpoch4647 = or i1 %cusan_isInvalidFinal4646, %cusan_isEpochInvalidOrPtr4631, !dbg !1888
  br i1 %cusan_isInvalidOrEpoch4647, label %cusan_warn4648, label %mem.cont4649, !dbg !1888, !prof !1618

mem.cont4649:                                     ; preds = %cusan_warn4648, %mem.cont4618
  %381 = load double, ptr %cusan_rawPtr4622, align 8, !dbg !1888, !origUse0 !1710, !cusan_instrumented !1604
  %382 = fadd contract double %380, %381, !dbg !1889
  %cusan_ptrInt4650 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr75 to i64, !dbg !1890
  %cusan_isInvalidPtr4651 = icmp uge i64 %cusan_ptrInt4650, -9223372036854775808, !dbg !1890
  %cusan_rawPtrInt4652 = and i64 %cusan_ptrInt4650, -1152640029630136321, !dbg !1890
  %cusan_rawPtr4653 = inttoptr i64 %cusan_rawPtrInt4652 to ptr, !dbg !1890
  %cusan_isLocalShifted4654 = lshr i64 %cusan_ptrInt4650, 48, !dbg !1890
  %cusan_isLocal4655 = and i64 %cusan_isLocalShifted4654, 1, !dbg !1890
  %cusan_dynOff4656 = mul i64 %cusan_isLocal4655, 8, !dbg !1890
  %cusan_dynOff4657 = add i64 %cusan_dynOff4656, 41, !dbg !1890
  %cusan_ptrEpoch4658 = lshr i64 %cusan_ptrInt4650, 54, !dbg !1890
  %cusan_ptrEpochCast4659 = trunc i64 %cusan_ptrEpoch4658 to i8, !dbg !1890
  %cusan_isEpochInvalid4660 = icmp ugt i8 %cusan_ptrEpochCast4659, %cusan_epochRem, !dbg !1890
  %cusan_isLocali14661 = trunc i64 %cusan_isLocal4655 to i1, !dbg !1890
  %cusan_isEpochInvalidOrPtr4662 = and i1 %cusan_isEpochInvalid4660, %cusan_isLocali14661, !dbg !1890
  %cusan_tagPart4663 = lshr i64 %cusan_ptrInt4650, %cusan_dynOff4657, !dbg !1890
  %cusan_tag4664 = and i64 %cusan_tagPart4663, 63, !dbg !1890
  %cusan_alignMask4665 = shl i64 8, %cusan_tag4664, !dbg !1890
  %cusan_alignMask4666 = sub i64 %cusan_alignMask4665, 1, !dbg !1890
  %cusan_alignMask4667 = xor i64 %cusan_alignMask4666, -1, !dbg !1890
  %cusan_alignedPtrInt4668 = and i64 %cusan_rawPtrInt4652, %cusan_alignMask4667, !dbg !1890
  %cusan_alignedPtr4669 = inttoptr i64 %cusan_alignedPtrInt4668 to ptr, !dbg !1890
  %cusan_exactSize4670 = load i64, ptr %cusan_alignedPtr4669, align 8, !dbg !1890
  %cusan_bound4671 = add i64 %cusan_rawPtrInt4652, 8, !dbg !1890
  %cusan_sizeBound4672 = add i64 %cusan_alignedPtrInt4668, %cusan_exactSize4670, !dbg !1890
  %cusan_isInvalid4673 = icmp ugt i64 %cusan_bound4671, %cusan_sizeBound4672, !dbg !1890
  %cusan_accessOff4674 = sub i64 %cusan_rawPtrInt4652, %cusan_alignedPtrInt4668, !dbg !1890
  %cusan_isInvalidLeft4675 = icmp slt i64 %cusan_accessOff4674, 8, !dbg !1890
  %cusan_isInvalid4676 = or i1 %cusan_isInvalid4673, %cusan_isInvalidLeft4675, !dbg !1890
  %cusan_isInvalidFinal4677 = or i1 %cusan_isInvalid4676, %cusan_isInvalidPtr4651, !dbg !1890
  %cusan_isInvalidOrEpoch4678 = or i1 %cusan_isInvalidFinal4677, %cusan_isEpochInvalidOrPtr4662, !dbg !1890
  br i1 %cusan_isInvalidOrEpoch4678, label %cusan_warn4679, label %mem.cont4680, !dbg !1890, !prof !1618

mem.cont4680:                                     ; preds = %cusan_warn4679, %mem.cont4649
  %383 = load ptr, ptr %cusan_rawPtr4653, align 8, !dbg !1890, !origUse0 !1661, !cusan_instrumented !1604
  %cusan_ptrInt4681 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1891
  %cusan_isInvalidPtr4682 = icmp uge i64 %cusan_ptrInt4681, -9223372036854775808, !dbg !1891
  %cusan_rawPtrInt4683 = and i64 %cusan_ptrInt4681, -1152640029630136321, !dbg !1891
  %cusan_rawPtr4684 = inttoptr i64 %cusan_rawPtrInt4683 to ptr, !dbg !1891
  %cusan_isLocalShifted4685 = lshr i64 %cusan_ptrInt4681, 48, !dbg !1891
  %cusan_isLocal4686 = and i64 %cusan_isLocalShifted4685, 1, !dbg !1891
  %cusan_dynOff4687 = mul i64 %cusan_isLocal4686, 8, !dbg !1891
  %cusan_dynOff4688 = add i64 %cusan_dynOff4687, 41, !dbg !1891
  %cusan_ptrEpoch4689 = lshr i64 %cusan_ptrInt4681, 54, !dbg !1891
  %cusan_ptrEpochCast4690 = trunc i64 %cusan_ptrEpoch4689 to i8, !dbg !1891
  %cusan_isEpochInvalid4691 = icmp ugt i8 %cusan_ptrEpochCast4690, %cusan_epochRem, !dbg !1891
  %cusan_isLocali14692 = trunc i64 %cusan_isLocal4686 to i1, !dbg !1891
  %cusan_isEpochInvalidOrPtr4693 = and i1 %cusan_isEpochInvalid4691, %cusan_isLocali14692, !dbg !1891
  %cusan_tagPart4694 = lshr i64 %cusan_ptrInt4681, %cusan_dynOff4688, !dbg !1891
  %cusan_tag4695 = and i64 %cusan_tagPart4694, 63, !dbg !1891
  %cusan_alignMask4696 = shl i64 8, %cusan_tag4695, !dbg !1891
  %cusan_alignMask4697 = sub i64 %cusan_alignMask4696, 1, !dbg !1891
  %cusan_alignMask4698 = xor i64 %cusan_alignMask4697, -1, !dbg !1891
  %cusan_alignedPtrInt4699 = and i64 %cusan_rawPtrInt4683, %cusan_alignMask4698, !dbg !1891
  %cusan_alignedPtr4700 = inttoptr i64 %cusan_alignedPtrInt4699 to ptr, !dbg !1891
  %cusan_exactSize4701 = load i64, ptr %cusan_alignedPtr4700, align 8, !dbg !1891
  %cusan_bound4702 = add i64 %cusan_rawPtrInt4683, 4, !dbg !1891
  %cusan_sizeBound4703 = add i64 %cusan_alignedPtrInt4699, %cusan_exactSize4701, !dbg !1891
  %cusan_isInvalid4704 = icmp ugt i64 %cusan_bound4702, %cusan_sizeBound4703, !dbg !1891
  %cusan_accessOff4705 = sub i64 %cusan_rawPtrInt4683, %cusan_alignedPtrInt4699, !dbg !1891
  %cusan_isInvalidLeft4706 = icmp slt i64 %cusan_accessOff4705, 8, !dbg !1891
  %cusan_isInvalid4707 = or i1 %cusan_isInvalid4704, %cusan_isInvalidLeft4706, !dbg !1891
  %cusan_isInvalidFinal4708 = or i1 %cusan_isInvalid4707, %cusan_isInvalidPtr4682, !dbg !1891
  %cusan_isInvalidOrEpoch4709 = or i1 %cusan_isInvalidFinal4708, %cusan_isEpochInvalidOrPtr4693, !dbg !1891
  br i1 %cusan_isInvalidOrEpoch4709, label %cusan_warn4710, label %mem.cont4711, !dbg !1891, !prof !1618

mem.cont4711:                                     ; preds = %cusan_warn4710, %mem.cont4680
  %384 = load i32, ptr %cusan_rawPtr4684, align 4, !dbg !1891, !origUse0 !1687, !cusan_instrumented !1604
  %385 = sext i32 %384 to i64, !dbg !1890
  %386 = getelementptr inbounds double, ptr %383, i64 %385, !dbg !1890
  %cusan_origPtrInt557 = ptrtoint ptr %383 to i64, !dbg !1890
  %cusan_gepPtrInt558 = ptrtoint ptr %386 to i64, !dbg !1890
  %cusan_isLocalShifted559 = lshr i64 %cusan_origPtrInt557, 48, !dbg !1890
  %cusan_isLocal560 = and i64 %cusan_isLocalShifted559, 1, !dbg !1890
  %cusan_dynOff561 = mul i64 %cusan_isLocal560, 8, !dbg !1890
  %cusan_dynOff562 = add i64 %cusan_dynOff561, 41, !dbg !1890
  %cusan_tagPart563 = lshr i64 %cusan_origPtrInt557, %cusan_dynOff562, !dbg !1890
  %cusan_tag564 = and i64 %cusan_tagPart563, 63, !dbg !1890
  %cusan_shiftBaseSize565 = add i64 %cusan_tag564, 3, !dbg !1890
  %cusan_leastBits566 = xor i64 %cusan_origPtrInt557, %cusan_gepPtrInt558, !dbg !1890
  %cusan_isInvalid567 = lshr i64 %cusan_leastBits566, %cusan_shiftBaseSize565, !dbg !1890
  %cusan_isInvalidCmp568 = icmp ugt i64 %cusan_isInvalid567, 0, !dbg !1890
  %cusan_isInvalidZExt569 = zext i1 %cusan_isInvalidCmp568 to i64, !dbg !1890
  %cusan_isInvalidShifted570 = shl i64 %cusan_isInvalidZExt569, 63, !dbg !1890
  %cusan_newGEPInt571 = or i64 %cusan_gepPtrInt558, %cusan_isInvalidShifted570, !dbg !1890
  %cusan_newGEP572 = inttoptr i64 %cusan_newGEPInt571 to ptr, !dbg !1890
  %cusan_ptrInt4712 = ptrtoint ptr %cusan_newGEP572 to i64, !dbg !1890
  %cusan_isInvalidPtr4713 = icmp uge i64 %cusan_ptrInt4712, -9223372036854775808, !dbg !1890
  %cusan_rawPtrInt4714 = and i64 %cusan_ptrInt4712, -1152640029630136321, !dbg !1890
  %cusan_rawPtr4715 = inttoptr i64 %cusan_rawPtrInt4714 to ptr, !dbg !1890
  %cusan_isLocalShifted4716 = lshr i64 %cusan_ptrInt4712, 48, !dbg !1890
  %cusan_isLocal4717 = and i64 %cusan_isLocalShifted4716, 1, !dbg !1890
  %cusan_dynOff4718 = mul i64 %cusan_isLocal4717, 8, !dbg !1890
  %cusan_dynOff4719 = add i64 %cusan_dynOff4718, 41, !dbg !1890
  %cusan_ptrEpoch4720 = lshr i64 %cusan_ptrInt4712, 54, !dbg !1890
  %cusan_ptrEpochCast4721 = trunc i64 %cusan_ptrEpoch4720 to i8, !dbg !1890
  %cusan_isEpochInvalid4722 = icmp ugt i8 %cusan_ptrEpochCast4721, %cusan_epochRem, !dbg !1890
  %cusan_isLocali14723 = trunc i64 %cusan_isLocal4717 to i1, !dbg !1890
  %cusan_isEpochInvalidOrPtr4724 = and i1 %cusan_isEpochInvalid4722, %cusan_isLocali14723, !dbg !1890
  %cusan_tagPart4725 = lshr i64 %cusan_ptrInt4712, %cusan_dynOff4719, !dbg !1890
  %cusan_tag4726 = and i64 %cusan_tagPart4725, 63, !dbg !1890
  %cusan_alignMask4727 = shl i64 8, %cusan_tag4726, !dbg !1890
  %cusan_alignMask4728 = sub i64 %cusan_alignMask4727, 1, !dbg !1890
  %cusan_alignMask4729 = xor i64 %cusan_alignMask4728, -1, !dbg !1890
  %cusan_alignedPtrInt4730 = and i64 %cusan_rawPtrInt4714, %cusan_alignMask4729, !dbg !1890
  %cusan_alignedPtr4731 = inttoptr i64 %cusan_alignedPtrInt4730 to ptr, !dbg !1890
  %cusan_exactSize4732 = load i64, ptr %cusan_alignedPtr4731, align 8, !dbg !1890
  %cusan_bound4733 = add i64 %cusan_rawPtrInt4714, 8, !dbg !1890
  %cusan_sizeBound4734 = add i64 %cusan_alignedPtrInt4730, %cusan_exactSize4732, !dbg !1890
  %cusan_isInvalid4735 = icmp ugt i64 %cusan_bound4733, %cusan_sizeBound4734, !dbg !1890
  %cusan_accessOff4736 = sub i64 %cusan_rawPtrInt4714, %cusan_alignedPtrInt4730, !dbg !1890
  %cusan_isInvalidLeft4737 = icmp slt i64 %cusan_accessOff4736, 8, !dbg !1890
  %cusan_isInvalid4738 = or i1 %cusan_isInvalid4735, %cusan_isInvalidLeft4737, !dbg !1890
  %cusan_isInvalidFinal4739 = or i1 %cusan_isInvalid4738, %cusan_isInvalidPtr4713, !dbg !1890
  %cusan_isInvalidOrEpoch4740 = or i1 %cusan_isInvalidFinal4739, %cusan_isEpochInvalidOrPtr4724, !dbg !1890
  br i1 %cusan_isInvalidOrEpoch4740, label %cusan_warn4741, label %mem.cont4742, !dbg !1890, !prof !1618

mem.cont4742:                                     ; preds = %cusan_warn4741, %mem.cont4711
  %387 = load double, ptr %cusan_rawPtr4715, align 8, !dbg !1890, !cusan_instrumented !1604
  %388 = fadd contract double %382, %387, !dbg !1892
  %cusan_ptrInt4743 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr15 to i64
  %cusan_isInvalidPtr4744 = icmp uge i64 %cusan_ptrInt4743, -9223372036854775808
  %cusan_rawPtrInt4745 = and i64 %cusan_ptrInt4743, -1152640029630136321
  %cusan_rawPtr4746 = inttoptr i64 %cusan_rawPtrInt4745 to ptr
  %cusan_isLocalShifted4747 = lshr i64 %cusan_ptrInt4743, 48
  %cusan_isLocal4748 = and i64 %cusan_isLocalShifted4747, 1
  %cusan_dynOff4749 = mul i64 %cusan_isLocal4748, 8
  %cusan_dynOff4750 = add i64 %cusan_dynOff4749, 41
  %cusan_ptrEpoch4751 = lshr i64 %cusan_ptrInt4743, 54
  %cusan_ptrEpochCast4752 = trunc i64 %cusan_ptrEpoch4751 to i8
  %cusan_isEpochInvalid4753 = icmp ugt i8 %cusan_ptrEpochCast4752, %cusan_epochRem
  %cusan_isLocali14754 = trunc i64 %cusan_isLocal4748 to i1
  %cusan_isEpochInvalidOrPtr4755 = and i1 %cusan_isEpochInvalid4753, %cusan_isLocali14754
  %cusan_tagPart4756 = lshr i64 %cusan_ptrInt4743, %cusan_dynOff4750
  %cusan_tag4757 = and i64 %cusan_tagPart4756, 63
  %cusan_alignMask4758 = shl i64 8, %cusan_tag4757
  %cusan_alignMask4759 = sub i64 %cusan_alignMask4758, 1
  %cusan_alignMask4760 = xor i64 %cusan_alignMask4759, -1
  %cusan_alignedPtrInt4761 = and i64 %cusan_rawPtrInt4745, %cusan_alignMask4760
  %cusan_alignedPtr4762 = inttoptr i64 %cusan_alignedPtrInt4761 to ptr
  %cusan_exactSize4763 = load i64, ptr %cusan_alignedPtr4762, align 8
  %cusan_bound4764 = add i64 %cusan_rawPtrInt4745, 8
  %cusan_sizeBound4765 = add i64 %cusan_alignedPtrInt4761, %cusan_exactSize4763
  %cusan_isInvalid4766 = icmp ugt i64 %cusan_bound4764, %cusan_sizeBound4765
  %cusan_accessOff4767 = sub i64 %cusan_rawPtrInt4745, %cusan_alignedPtrInt4761
  %cusan_isInvalidLeft4768 = icmp slt i64 %cusan_accessOff4767, 8
  %cusan_isInvalid4769 = or i1 %cusan_isInvalid4766, %cusan_isInvalidLeft4768
  %cusan_isInvalidFinal4770 = or i1 %cusan_isInvalid4769, %cusan_isInvalidPtr4744
  %cusan_isInvalidOrEpoch4771 = or i1 %cusan_isInvalidFinal4770, %cusan_isEpochInvalidOrPtr4755
  br i1 %cusan_isInvalidOrEpoch4771, label %cusan_warn4772, label %mem.cont4773, !prof !1618

mem.cont4773:                                     ; preds = %cusan_warn4772, %mem.cont4742
  store double %388, ptr %cusan_rawPtr4746, align 8, !origUse1 !1893, !cusan_instrumented !1604
    #dbg_declare(ptr %30, !1733, !DIExpression(), !1894)
  %cusan_ptrInt4774 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr15 to i64, !dbg !1896
  %cusan_isInvalidPtr4775 = icmp uge i64 %cusan_ptrInt4774, -9223372036854775808, !dbg !1896
  %cusan_rawPtrInt4776 = and i64 %cusan_ptrInt4774, -1152640029630136321, !dbg !1896
  %cusan_rawPtr4777 = inttoptr i64 %cusan_rawPtrInt4776 to ptr, !dbg !1896
  %cusan_isLocalShifted4778 = lshr i64 %cusan_ptrInt4774, 48, !dbg !1896
  %cusan_isLocal4779 = and i64 %cusan_isLocalShifted4778, 1, !dbg !1896
  %cusan_dynOff4780 = mul i64 %cusan_isLocal4779, 8, !dbg !1896
  %cusan_dynOff4781 = add i64 %cusan_dynOff4780, 41, !dbg !1896
  %cusan_ptrEpoch4782 = lshr i64 %cusan_ptrInt4774, 54, !dbg !1896
  %cusan_ptrEpochCast4783 = trunc i64 %cusan_ptrEpoch4782 to i8, !dbg !1896
  %cusan_isEpochInvalid4784 = icmp ugt i8 %cusan_ptrEpochCast4783, %cusan_epochRem, !dbg !1896
  %cusan_isLocali14785 = trunc i64 %cusan_isLocal4779 to i1, !dbg !1896
  %cusan_isEpochInvalidOrPtr4786 = and i1 %cusan_isEpochInvalid4784, %cusan_isLocali14785, !dbg !1896
  %cusan_tagPart4787 = lshr i64 %cusan_ptrInt4774, %cusan_dynOff4781, !dbg !1896
  %cusan_tag4788 = and i64 %cusan_tagPart4787, 63, !dbg !1896
  %cusan_alignMask4789 = shl i64 8, %cusan_tag4788, !dbg !1896
  %cusan_alignMask4790 = sub i64 %cusan_alignMask4789, 1, !dbg !1896
  %cusan_alignMask4791 = xor i64 %cusan_alignMask4790, -1, !dbg !1896
  %cusan_alignedPtrInt4792 = and i64 %cusan_rawPtrInt4776, %cusan_alignMask4791, !dbg !1896
  %cusan_alignedPtr4793 = inttoptr i64 %cusan_alignedPtrInt4792 to ptr, !dbg !1896
  %cusan_exactSize4794 = load i64, ptr %cusan_alignedPtr4793, align 8, !dbg !1896
  %cusan_bound4795 = add i64 %cusan_rawPtrInt4776, 8, !dbg !1896
  %cusan_sizeBound4796 = add i64 %cusan_alignedPtrInt4792, %cusan_exactSize4794, !dbg !1896
  %cusan_isInvalid4797 = icmp ugt i64 %cusan_bound4795, %cusan_sizeBound4796, !dbg !1896
  %cusan_accessOff4798 = sub i64 %cusan_rawPtrInt4776, %cusan_alignedPtrInt4792, !dbg !1896
  %cusan_isInvalidLeft4799 = icmp slt i64 %cusan_accessOff4798, 8, !dbg !1896
  %cusan_isInvalid4800 = or i1 %cusan_isInvalid4797, %cusan_isInvalidLeft4799, !dbg !1896
  %cusan_isInvalidFinal4801 = or i1 %cusan_isInvalid4800, %cusan_isInvalidPtr4775, !dbg !1896
  %cusan_isInvalidOrEpoch4802 = or i1 %cusan_isInvalidFinal4801, %cusan_isEpochInvalidOrPtr4786, !dbg !1896
  br i1 %cusan_isInvalidOrEpoch4802, label %cusan_warn4803, label %mem.cont4804, !dbg !1896, !prof !1618

mem.cont4804:                                     ; preds = %cusan_warn4803, %mem.cont4773
  %389 = load double, ptr %cusan_rawPtr4777, align 8, !dbg !1896, !origUse0 !1893, !cusan_instrumented !1604
  %390 = call i32 @llvm.nvvm.d2i.hi(double %389) #7, !dbg !1897
  %391 = and i32 %390, 2147483647, !dbg !1897
  %392 = call i32 @llvm.nvvm.d2i.lo(double %389) #7, !dbg !1897
  %393 = call double @llvm.nvvm.lohi.i2d(i32 %392, i32 %391) #7, !dbg !1897
  %394 = fcmp oge double %393, 0x3FE4F92224DD2F1A, !dbg !1897
  br i1 %394, label %395, label %437, !dbg !1897

395:                                              ; preds = %mem.cont4804
  %396 = fmul double 2.000000e+00, %393, !dbg !1897
  %397 = fptrunc double %396 to float, !dbg !1897
  %398 = fmul float %397, 0x3FF7154760000000, !dbg !1897
  %399 = call float @llvm.nvvm.round.f(float %398) #7, !dbg !1897
  %400 = fpext float %399 to double, !dbg !1897
  %401 = fsub double -0.000000e+00, %400, !dbg !1897
  %402 = call double @llvm.nvvm.fma.rn.d(double %401, double 0x3FE62E42FEFA39EF, double %396) #7, !dbg !1897
  %403 = call double @llvm.nvvm.fma.rn.d(double 0x3E5AE904A4741B81, double %402, double 0x3E928A27F89B6999) #7, !dbg !1897
  %404 = call double @llvm.nvvm.fma.rn.d(double %403, double %402, double 0x3EC71DE715FF7E07) #7, !dbg !1897
  %405 = call double @llvm.nvvm.fma.rn.d(double %404, double %402, double 0x3EFA019A6B0AC45A) #7, !dbg !1897
  %406 = call double @llvm.nvvm.fma.rn.d(double %405, double %402, double 0x3F2A01A017EED94F) #7, !dbg !1897
  %407 = call double @llvm.nvvm.fma.rn.d(double %406, double %402, double 0x3F56C16C17F2A71B) #7, !dbg !1897
  %408 = call double @llvm.nvvm.fma.rn.d(double %407, double %402, double 0x3F811111111173C4) #7, !dbg !1897
  %409 = call double @llvm.nvvm.fma.rn.d(double %408, double %402, double 0x3FA555555555211A) #7, !dbg !1897
  %410 = call double @llvm.nvvm.fma.rn.d(double %409, double %402, double 0x3FC5555555555540) #7, !dbg !1897
  %411 = call double @llvm.nvvm.fma.rn.d(double %410, double %402, double 0x3FE0000000000005) #7, !dbg !1897
  %412 = fmul double %411, %402, !dbg !1897
  %413 = call double @llvm.nvvm.fma.rn.d(double %412, double %402, double %402) #7, !dbg !1897
  %414 = call float @llvm.nvvm.ex2.approx.ftz.f(float %399) #7, !dbg !1897
  %415 = fpext float %414 to double, !dbg !1897
  %416 = fsub double 1.000000e+00, %415, !dbg !1897
  %417 = fsub double -0.000000e+00, %413, !dbg !1897
  %418 = call double @llvm.nvvm.fma.rn.d(double %417, double %415, double %416) #7, !dbg !1897
  %419 = fsub double 2.000000e+00, %418, !dbg !1897
  %420 = call double @llvm.nvvm.rcp.approx.ftz.d(double %419) #7, !dbg !1897
  %421 = fsub double -0.000000e+00, %419, !dbg !1897
  %422 = call double @llvm.nvvm.fma.rn.d(double %421, double %420, double 1.000000e+00) #7, !dbg !1897
  %423 = call double @llvm.nvvm.fma.rn.d(double %422, double %422, double %422) #7, !dbg !1897
  %424 = call double @llvm.nvvm.fma.rn.d(double %423, double %420, double %420) #7, !dbg !1897
  %425 = fsub double -0.000000e+00, %424, !dbg !1897
  %426 = call double @llvm.nvvm.fma.rn.d(double 2.000000e+00, double %425, double 1.000000e+00) #7, !dbg !1897
  %427 = icmp sge i32 %391, 1077088194, !dbg !1897
  br i1 %427, label %428, label %429, !dbg !1897

428:                                              ; preds = %395
  br label %429, !dbg !1897

429:                                              ; preds = %428, %395
  %430 = phi double [ 1.000000e+00, %428 ], [ %426, %395 ], !dbg !1897
  %431 = call i32 @llvm.nvvm.d2i.hi(double %389) #7, !dbg !1897
  %432 = call i32 @llvm.nvvm.d2i.lo(double %430) #7, !dbg !1897
  %433 = call i32 @llvm.nvvm.d2i.hi(double %430) #7, !dbg !1897
  %434 = and i32 %431, -2147483648, !dbg !1897
  %435 = or i32 %434, %433, !dbg !1897
  %436 = call double @llvm.nvvm.lohi.i2d(i32 %432, i32 %435) #7, !dbg !1897
  br label %451, !dbg !1897

437:                                              ; preds = %mem.cont4804
  %438 = fmul double %389, %389, !dbg !1897
  %439 = call double @llvm.nvvm.fma.rn.d(double 0xBEF0BC46E2F5E964, double %438, double 0x3F14359F420AFC3D) #7, !dbg !1897
  %440 = call double @llvm.nvvm.fma.rn.d(double %439, double %438, double 0xBF2DF9F0728C5D84) #7, !dbg !1897
  %441 = call double @llvm.nvvm.fma.rn.d(double %440, double %438, double 0x3F4337D1CEC4F033) #7, !dbg !1897
  %442 = call double @llvm.nvvm.fma.rn.d(double %441, double %438, double 0xBF57D6E9674335B3) #7, !dbg !1897
  %443 = call double @llvm.nvvm.fma.rn.d(double %442, double %438, double 0x3F6D6D000D7AAD3D) #7, !dbg !1897
  %444 = call double @llvm.nvvm.fma.rn.d(double %443, double %438, double 0xBF8226E1F3CF1EF5) #7, !dbg !1897
  %445 = call double @llvm.nvvm.fma.rn.d(double %444, double %438, double 0x3F9664F47EC0C8CF) #7, !dbg !1897
  %446 = call double @llvm.nvvm.fma.rn.d(double %445, double %438, double 0xBFABA1BA1B80AB40) #7, !dbg !1897
  %447 = call double @llvm.nvvm.fma.rn.d(double %446, double %438, double 0x3FC111111110FA4A) #7, !dbg !1897
  %448 = call double @llvm.nvvm.fma.rn.d(double %447, double %438, double 0xBFD5555555555550) #7, !dbg !1897
  %449 = call double @llvm.nvvm.fma.rn.d(double %448, double %438, double 0.000000e+00) #7, !dbg !1897
  %450 = call double @llvm.nvvm.fma.rn.d(double %449, double %389, double %389) #7, !dbg !1897
  br label %451, !dbg !1897

451:                                              ; preds = %437, %429
  %452 = phi double [ %436, %429 ], [ %450, %437 ], !dbg !1897
  %cusan_ptrInt4805 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr129 to i64, !dbg !1898
  %cusan_isInvalidPtr4806 = icmp uge i64 %cusan_ptrInt4805, -9223372036854775808, !dbg !1898
  %cusan_rawPtrInt4807 = and i64 %cusan_ptrInt4805, -1152640029630136321, !dbg !1898
  %cusan_rawPtr4808 = inttoptr i64 %cusan_rawPtrInt4807 to ptr, !dbg !1898
  %cusan_isLocalShifted4809 = lshr i64 %cusan_ptrInt4805, 48, !dbg !1898
  %cusan_isLocal4810 = and i64 %cusan_isLocalShifted4809, 1, !dbg !1898
  %cusan_dynOff4811 = mul i64 %cusan_isLocal4810, 8, !dbg !1898
  %cusan_dynOff4812 = add i64 %cusan_dynOff4811, 41, !dbg !1898
  %cusan_ptrEpoch4813 = lshr i64 %cusan_ptrInt4805, 54, !dbg !1898
  %cusan_ptrEpochCast4814 = trunc i64 %cusan_ptrEpoch4813 to i8, !dbg !1898
  %cusan_isEpochInvalid4815 = icmp ugt i8 %cusan_ptrEpochCast4814, %cusan_epochRem, !dbg !1898
  %cusan_isLocali14816 = trunc i64 %cusan_isLocal4810 to i1, !dbg !1898
  %cusan_isEpochInvalidOrPtr4817 = and i1 %cusan_isEpochInvalid4815, %cusan_isLocali14816, !dbg !1898
  %cusan_tagPart4818 = lshr i64 %cusan_ptrInt4805, %cusan_dynOff4812, !dbg !1898
  %cusan_tag4819 = and i64 %cusan_tagPart4818, 63, !dbg !1898
  %cusan_alignMask4820 = shl i64 8, %cusan_tag4819, !dbg !1898
  %cusan_alignMask4821 = sub i64 %cusan_alignMask4820, 1, !dbg !1898
  %cusan_alignMask4822 = xor i64 %cusan_alignMask4821, -1, !dbg !1898
  %cusan_alignedPtrInt4823 = and i64 %cusan_rawPtrInt4807, %cusan_alignMask4822, !dbg !1898
  %cusan_alignedPtr4824 = inttoptr i64 %cusan_alignedPtrInt4823 to ptr, !dbg !1898
  %cusan_exactSize4825 = load i64, ptr %cusan_alignedPtr4824, align 8, !dbg !1898
  %cusan_bound4826 = add i64 %cusan_rawPtrInt4807, 8, !dbg !1898
  %cusan_sizeBound4827 = add i64 %cusan_alignedPtrInt4823, %cusan_exactSize4825, !dbg !1898
  %cusan_isInvalid4828 = icmp ugt i64 %cusan_bound4826, %cusan_sizeBound4827, !dbg !1898
  %cusan_accessOff4829 = sub i64 %cusan_rawPtrInt4807, %cusan_alignedPtrInt4823, !dbg !1898
  %cusan_isInvalidLeft4830 = icmp slt i64 %cusan_accessOff4829, 8, !dbg !1898
  %cusan_isInvalid4831 = or i1 %cusan_isInvalid4828, %cusan_isInvalidLeft4830, !dbg !1898
  %cusan_isInvalidFinal4832 = or i1 %cusan_isInvalid4831, %cusan_isInvalidPtr4806, !dbg !1898
  %cusan_isInvalidOrEpoch4833 = or i1 %cusan_isInvalidFinal4832, %cusan_isEpochInvalidOrPtr4817, !dbg !1898
  br i1 %cusan_isInvalidOrEpoch4833, label %cusan_warn4834, label %mem.cont4835, !dbg !1898, !prof !1618

mem.cont4835:                                     ; preds = %cusan_warn4834, %451
  store double %452, ptr %cusan_rawPtr4808, align 8, !dbg !1898, !origUse1 !1740, !cusan_instrumented !1604
  %453 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 1, !dbg !1899, !origUse0 !1721
  %cusan_origPtrInt573 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1899
  %cusan_gepPtrInt574 = ptrtoint ptr %453 to i64, !dbg !1899
  %cusan_isLocalShifted575 = lshr i64 %cusan_origPtrInt573, 48, !dbg !1899
  %cusan_isLocal576 = and i64 %cusan_isLocalShifted575, 1, !dbg !1899
  %cusan_dynOff577 = mul i64 %cusan_isLocal576, 8, !dbg !1899
  %cusan_dynOff578 = add i64 %cusan_dynOff577, 41, !dbg !1899
  %cusan_tagPart579 = lshr i64 %cusan_origPtrInt573, %cusan_dynOff578, !dbg !1899
  %cusan_tag580 = and i64 %cusan_tagPart579, 63, !dbg !1899
  %cusan_shiftBaseSize581 = add i64 %cusan_tag580, 3, !dbg !1899
  %cusan_leastBits582 = xor i64 %cusan_origPtrInt573, %cusan_gepPtrInt574, !dbg !1899
  %cusan_isInvalid583 = lshr i64 %cusan_leastBits582, %cusan_shiftBaseSize581, !dbg !1899
  %cusan_isInvalidCmp584 = icmp ugt i64 %cusan_isInvalid583, 0, !dbg !1899
  %cusan_isInvalidZExt585 = zext i1 %cusan_isInvalidCmp584 to i64, !dbg !1899
  %cusan_isInvalidShifted586 = shl i64 %cusan_isInvalidZExt585, 63, !dbg !1899
  %cusan_newGEPInt587 = or i64 %cusan_gepPtrInt574, %cusan_isInvalidShifted586, !dbg !1899
  %cusan_newGEP588 = inttoptr i64 %cusan_newGEPInt587 to ptr, !dbg !1899
  %cusan_ptrInt4836 = ptrtoint ptr %cusan_newGEP588 to i64, !dbg !1899
  %cusan_isInvalidPtr4837 = icmp uge i64 %cusan_ptrInt4836, -9223372036854775808, !dbg !1899
  %cusan_rawPtrInt4838 = and i64 %cusan_ptrInt4836, -1152640029630136321, !dbg !1899
  %cusan_rawPtr4839 = inttoptr i64 %cusan_rawPtrInt4838 to ptr, !dbg !1899
  %cusan_isLocalShifted4840 = lshr i64 %cusan_ptrInt4836, 48, !dbg !1899
  %cusan_isLocal4841 = and i64 %cusan_isLocalShifted4840, 1, !dbg !1899
  %cusan_dynOff4842 = mul i64 %cusan_isLocal4841, 8, !dbg !1899
  %cusan_dynOff4843 = add i64 %cusan_dynOff4842, 41, !dbg !1899
  %cusan_ptrEpoch4844 = lshr i64 %cusan_ptrInt4836, 54, !dbg !1899
  %cusan_ptrEpochCast4845 = trunc i64 %cusan_ptrEpoch4844 to i8, !dbg !1899
  %cusan_isEpochInvalid4846 = icmp ugt i8 %cusan_ptrEpochCast4845, %cusan_epochRem, !dbg !1899
  %cusan_isLocali14847 = trunc i64 %cusan_isLocal4841 to i1, !dbg !1899
  %cusan_isEpochInvalidOrPtr4848 = and i1 %cusan_isEpochInvalid4846, %cusan_isLocali14847, !dbg !1899
  %cusan_tagPart4849 = lshr i64 %cusan_ptrInt4836, %cusan_dynOff4843, !dbg !1899
  %cusan_tag4850 = and i64 %cusan_tagPart4849, 63, !dbg !1899
  %cusan_alignMask4851 = shl i64 8, %cusan_tag4850, !dbg !1899
  %cusan_alignMask4852 = sub i64 %cusan_alignMask4851, 1, !dbg !1899
  %cusan_alignMask4853 = xor i64 %cusan_alignMask4852, -1, !dbg !1899
  %cusan_alignedPtrInt4854 = and i64 %cusan_rawPtrInt4838, %cusan_alignMask4853, !dbg !1899
  %cusan_alignedPtr4855 = inttoptr i64 %cusan_alignedPtrInt4854 to ptr, !dbg !1899
  %cusan_exactSize4856 = load i64, ptr %cusan_alignedPtr4855, align 8, !dbg !1899
  %cusan_bound4857 = add i64 %cusan_rawPtrInt4838, 8, !dbg !1899
  %cusan_sizeBound4858 = add i64 %cusan_alignedPtrInt4854, %cusan_exactSize4856, !dbg !1899
  %cusan_isInvalid4859 = icmp ugt i64 %cusan_bound4857, %cusan_sizeBound4858, !dbg !1899
  %cusan_accessOff4860 = sub i64 %cusan_rawPtrInt4838, %cusan_alignedPtrInt4854, !dbg !1899
  %cusan_isInvalidLeft4861 = icmp slt i64 %cusan_accessOff4860, 8, !dbg !1899
  %cusan_isInvalid4862 = or i1 %cusan_isInvalid4859, %cusan_isInvalidLeft4861, !dbg !1899
  %cusan_isInvalidFinal4863 = or i1 %cusan_isInvalid4862, %cusan_isInvalidPtr4837, !dbg !1899
  %cusan_isInvalidOrEpoch4864 = or i1 %cusan_isInvalidFinal4863, %cusan_isEpochInvalidOrPtr4848, !dbg !1899
  br i1 %cusan_isInvalidOrEpoch4864, label %cusan_warn4865, label %mem.cont4866, !dbg !1899, !prof !1618

mem.cont4866:                                     ; preds = %cusan_warn4865, %mem.cont4835
  %454 = load double, ptr %cusan_rawPtr4839, align 8, !dbg !1899, !cusan_instrumented !1604
  %cusan_ptrInt4867 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr27 to i64, !dbg !1900
  %cusan_isInvalidPtr4868 = icmp uge i64 %cusan_ptrInt4867, -9223372036854775808, !dbg !1900
  %cusan_rawPtrInt4869 = and i64 %cusan_ptrInt4867, -1152640029630136321, !dbg !1900
  %cusan_rawPtr4870 = inttoptr i64 %cusan_rawPtrInt4869 to ptr, !dbg !1900
  %cusan_isLocalShifted4871 = lshr i64 %cusan_ptrInt4867, 48, !dbg !1900
  %cusan_isLocal4872 = and i64 %cusan_isLocalShifted4871, 1, !dbg !1900
  %cusan_dynOff4873 = mul i64 %cusan_isLocal4872, 8, !dbg !1900
  %cusan_dynOff4874 = add i64 %cusan_dynOff4873, 41, !dbg !1900
  %cusan_ptrEpoch4875 = lshr i64 %cusan_ptrInt4867, 54, !dbg !1900
  %cusan_ptrEpochCast4876 = trunc i64 %cusan_ptrEpoch4875 to i8, !dbg !1900
  %cusan_isEpochInvalid4877 = icmp ugt i8 %cusan_ptrEpochCast4876, %cusan_epochRem, !dbg !1900
  %cusan_isLocali14878 = trunc i64 %cusan_isLocal4872 to i1, !dbg !1900
  %cusan_isEpochInvalidOrPtr4879 = and i1 %cusan_isEpochInvalid4877, %cusan_isLocali14878, !dbg !1900
  %cusan_tagPart4880 = lshr i64 %cusan_ptrInt4867, %cusan_dynOff4874, !dbg !1900
  %cusan_tag4881 = and i64 %cusan_tagPart4880, 63, !dbg !1900
  %cusan_alignMask4882 = shl i64 8, %cusan_tag4881, !dbg !1900
  %cusan_alignMask4883 = sub i64 %cusan_alignMask4882, 1, !dbg !1900
  %cusan_alignMask4884 = xor i64 %cusan_alignMask4883, -1, !dbg !1900
  %cusan_alignedPtrInt4885 = and i64 %cusan_rawPtrInt4869, %cusan_alignMask4884, !dbg !1900
  %cusan_alignedPtr4886 = inttoptr i64 %cusan_alignedPtrInt4885 to ptr, !dbg !1900
  %cusan_exactSize4887 = load i64, ptr %cusan_alignedPtr4886, align 8, !dbg !1900
  %cusan_bound4888 = add i64 %cusan_rawPtrInt4869, 8, !dbg !1900
  %cusan_sizeBound4889 = add i64 %cusan_alignedPtrInt4885, %cusan_exactSize4887, !dbg !1900
  %cusan_isInvalid4890 = icmp ugt i64 %cusan_bound4888, %cusan_sizeBound4889, !dbg !1900
  %cusan_accessOff4891 = sub i64 %cusan_rawPtrInt4869, %cusan_alignedPtrInt4885, !dbg !1900
  %cusan_isInvalidLeft4892 = icmp slt i64 %cusan_accessOff4891, 8, !dbg !1900
  %cusan_isInvalid4893 = or i1 %cusan_isInvalid4890, %cusan_isInvalidLeft4892, !dbg !1900
  %cusan_isInvalidFinal4894 = or i1 %cusan_isInvalid4893, %cusan_isInvalidPtr4868, !dbg !1900
  %cusan_isInvalidOrEpoch4895 = or i1 %cusan_isInvalidFinal4894, %cusan_isEpochInvalidOrPtr4879, !dbg !1900
  br i1 %cusan_isInvalidOrEpoch4895, label %cusan_warn4896, label %mem.cont4897, !dbg !1900, !prof !1618

mem.cont4897:                                     ; preds = %cusan_warn4896, %mem.cont4866
  %455 = load ptr, ptr %cusan_rawPtr4870, align 8, !dbg !1900, !origUse0 !1637, !cusan_instrumented !1604
  %cusan_ptrInt4898 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1901
  %cusan_isInvalidPtr4899 = icmp uge i64 %cusan_ptrInt4898, -9223372036854775808, !dbg !1901
  %cusan_rawPtrInt4900 = and i64 %cusan_ptrInt4898, -1152640029630136321, !dbg !1901
  %cusan_rawPtr4901 = inttoptr i64 %cusan_rawPtrInt4900 to ptr, !dbg !1901
  %cusan_isLocalShifted4902 = lshr i64 %cusan_ptrInt4898, 48, !dbg !1901
  %cusan_isLocal4903 = and i64 %cusan_isLocalShifted4902, 1, !dbg !1901
  %cusan_dynOff4904 = mul i64 %cusan_isLocal4903, 8, !dbg !1901
  %cusan_dynOff4905 = add i64 %cusan_dynOff4904, 41, !dbg !1901
  %cusan_ptrEpoch4906 = lshr i64 %cusan_ptrInt4898, 54, !dbg !1901
  %cusan_ptrEpochCast4907 = trunc i64 %cusan_ptrEpoch4906 to i8, !dbg !1901
  %cusan_isEpochInvalid4908 = icmp ugt i8 %cusan_ptrEpochCast4907, %cusan_epochRem, !dbg !1901
  %cusan_isLocali14909 = trunc i64 %cusan_isLocal4903 to i1, !dbg !1901
  %cusan_isEpochInvalidOrPtr4910 = and i1 %cusan_isEpochInvalid4908, %cusan_isLocali14909, !dbg !1901
  %cusan_tagPart4911 = lshr i64 %cusan_ptrInt4898, %cusan_dynOff4905, !dbg !1901
  %cusan_tag4912 = and i64 %cusan_tagPart4911, 63, !dbg !1901
  %cusan_alignMask4913 = shl i64 8, %cusan_tag4912, !dbg !1901
  %cusan_alignMask4914 = sub i64 %cusan_alignMask4913, 1, !dbg !1901
  %cusan_alignMask4915 = xor i64 %cusan_alignMask4914, -1, !dbg !1901
  %cusan_alignedPtrInt4916 = and i64 %cusan_rawPtrInt4900, %cusan_alignMask4915, !dbg !1901
  %cusan_alignedPtr4917 = inttoptr i64 %cusan_alignedPtrInt4916 to ptr, !dbg !1901
  %cusan_exactSize4918 = load i64, ptr %cusan_alignedPtr4917, align 8, !dbg !1901
  %cusan_bound4919 = add i64 %cusan_rawPtrInt4900, 4, !dbg !1901
  %cusan_sizeBound4920 = add i64 %cusan_alignedPtrInt4916, %cusan_exactSize4918, !dbg !1901
  %cusan_isInvalid4921 = icmp ugt i64 %cusan_bound4919, %cusan_sizeBound4920, !dbg !1901
  %cusan_accessOff4922 = sub i64 %cusan_rawPtrInt4900, %cusan_alignedPtrInt4916, !dbg !1901
  %cusan_isInvalidLeft4923 = icmp slt i64 %cusan_accessOff4922, 8, !dbg !1901
  %cusan_isInvalid4924 = or i1 %cusan_isInvalid4921, %cusan_isInvalidLeft4923, !dbg !1901
  %cusan_isInvalidFinal4925 = or i1 %cusan_isInvalid4924, %cusan_isInvalidPtr4899, !dbg !1901
  %cusan_isInvalidOrEpoch4926 = or i1 %cusan_isInvalidFinal4925, %cusan_isEpochInvalidOrPtr4910, !dbg !1901
  br i1 %cusan_isInvalidOrEpoch4926, label %cusan_warn4927, label %mem.cont4928, !dbg !1901, !prof !1618

mem.cont4928:                                     ; preds = %cusan_warn4927, %mem.cont4897
  %456 = load i32, ptr %cusan_rawPtr4901, align 4, !dbg !1901, !origUse0 !1687, !cusan_instrumented !1604
  %457 = sext i32 %456 to i64, !dbg !1900
  %458 = getelementptr inbounds double, ptr %455, i64 %457, !dbg !1900
  %cusan_origPtrInt589 = ptrtoint ptr %455 to i64, !dbg !1900
  %cusan_gepPtrInt590 = ptrtoint ptr %458 to i64, !dbg !1900
  %cusan_isLocalShifted591 = lshr i64 %cusan_origPtrInt589, 48, !dbg !1900
  %cusan_isLocal592 = and i64 %cusan_isLocalShifted591, 1, !dbg !1900
  %cusan_dynOff593 = mul i64 %cusan_isLocal592, 8, !dbg !1900
  %cusan_dynOff594 = add i64 %cusan_dynOff593, 41, !dbg !1900
  %cusan_tagPart595 = lshr i64 %cusan_origPtrInt589, %cusan_dynOff594, !dbg !1900
  %cusan_tag596 = and i64 %cusan_tagPart595, 63, !dbg !1900
  %cusan_shiftBaseSize597 = add i64 %cusan_tag596, 3, !dbg !1900
  %cusan_leastBits598 = xor i64 %cusan_origPtrInt589, %cusan_gepPtrInt590, !dbg !1900
  %cusan_isInvalid599 = lshr i64 %cusan_leastBits598, %cusan_shiftBaseSize597, !dbg !1900
  %cusan_isInvalidCmp600 = icmp ugt i64 %cusan_isInvalid599, 0, !dbg !1900
  %cusan_isInvalidZExt601 = zext i1 %cusan_isInvalidCmp600 to i64, !dbg !1900
  %cusan_isInvalidShifted602 = shl i64 %cusan_isInvalidZExt601, 63, !dbg !1900
  %cusan_newGEPInt603 = or i64 %cusan_gepPtrInt590, %cusan_isInvalidShifted602, !dbg !1900
  %cusan_newGEP604 = inttoptr i64 %cusan_newGEPInt603 to ptr, !dbg !1900
  %cusan_ptrInt4929 = ptrtoint ptr %cusan_newGEP604 to i64, !dbg !1900
  %cusan_isInvalidPtr4930 = icmp uge i64 %cusan_ptrInt4929, -9223372036854775808, !dbg !1900
  %cusan_rawPtrInt4931 = and i64 %cusan_ptrInt4929, -1152640029630136321, !dbg !1900
  %cusan_rawPtr4932 = inttoptr i64 %cusan_rawPtrInt4931 to ptr, !dbg !1900
  %cusan_isLocalShifted4933 = lshr i64 %cusan_ptrInt4929, 48, !dbg !1900
  %cusan_isLocal4934 = and i64 %cusan_isLocalShifted4933, 1, !dbg !1900
  %cusan_dynOff4935 = mul i64 %cusan_isLocal4934, 8, !dbg !1900
  %cusan_dynOff4936 = add i64 %cusan_dynOff4935, 41, !dbg !1900
  %cusan_ptrEpoch4937 = lshr i64 %cusan_ptrInt4929, 54, !dbg !1900
  %cusan_ptrEpochCast4938 = trunc i64 %cusan_ptrEpoch4937 to i8, !dbg !1900
  %cusan_isEpochInvalid4939 = icmp ugt i8 %cusan_ptrEpochCast4938, %cusan_epochRem, !dbg !1900
  %cusan_isLocali14940 = trunc i64 %cusan_isLocal4934 to i1, !dbg !1900
  %cusan_isEpochInvalidOrPtr4941 = and i1 %cusan_isEpochInvalid4939, %cusan_isLocali14940, !dbg !1900
  %cusan_tagPart4942 = lshr i64 %cusan_ptrInt4929, %cusan_dynOff4936, !dbg !1900
  %cusan_tag4943 = and i64 %cusan_tagPart4942, 63, !dbg !1900
  %cusan_alignMask4944 = shl i64 8, %cusan_tag4943, !dbg !1900
  %cusan_alignMask4945 = sub i64 %cusan_alignMask4944, 1, !dbg !1900
  %cusan_alignMask4946 = xor i64 %cusan_alignMask4945, -1, !dbg !1900
  %cusan_alignedPtrInt4947 = and i64 %cusan_rawPtrInt4931, %cusan_alignMask4946, !dbg !1900
  %cusan_alignedPtr4948 = inttoptr i64 %cusan_alignedPtrInt4947 to ptr, !dbg !1900
  %cusan_exactSize4949 = load i64, ptr %cusan_alignedPtr4948, align 8, !dbg !1900
  %cusan_bound4950 = add i64 %cusan_rawPtrInt4931, 8, !dbg !1900
  %cusan_sizeBound4951 = add i64 %cusan_alignedPtrInt4947, %cusan_exactSize4949, !dbg !1900
  %cusan_isInvalid4952 = icmp ugt i64 %cusan_bound4950, %cusan_sizeBound4951, !dbg !1900
  %cusan_accessOff4953 = sub i64 %cusan_rawPtrInt4931, %cusan_alignedPtrInt4947, !dbg !1900
  %cusan_isInvalidLeft4954 = icmp slt i64 %cusan_accessOff4953, 8, !dbg !1900
  %cusan_isInvalid4955 = or i1 %cusan_isInvalid4952, %cusan_isInvalidLeft4954, !dbg !1900
  %cusan_isInvalidFinal4956 = or i1 %cusan_isInvalid4955, %cusan_isInvalidPtr4930, !dbg !1900
  %cusan_isInvalidOrEpoch4957 = or i1 %cusan_isInvalidFinal4956, %cusan_isEpochInvalidOrPtr4941, !dbg !1900
  br i1 %cusan_isInvalidOrEpoch4957, label %cusan_warn4958, label %mem.cont4959, !dbg !1900, !prof !1618

mem.cont4959:                                     ; preds = %cusan_warn4958, %mem.cont4928
  %459 = load double, ptr %cusan_rawPtr4932, align 8, !dbg !1900, !cusan_instrumented !1604
  %460 = fmul contract double %454, %459, !dbg !1902
  %cusan_ptrInt4960 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr177 to i64, !dbg !1903
  %cusan_isInvalidPtr4961 = icmp uge i64 %cusan_ptrInt4960, -9223372036854775808, !dbg !1903
  %cusan_rawPtrInt4962 = and i64 %cusan_ptrInt4960, -1152640029630136321, !dbg !1903
  %cusan_rawPtr4963 = inttoptr i64 %cusan_rawPtrInt4962 to ptr, !dbg !1903
  %cusan_isLocalShifted4964 = lshr i64 %cusan_ptrInt4960, 48, !dbg !1903
  %cusan_isLocal4965 = and i64 %cusan_isLocalShifted4964, 1, !dbg !1903
  %cusan_dynOff4966 = mul i64 %cusan_isLocal4965, 8, !dbg !1903
  %cusan_dynOff4967 = add i64 %cusan_dynOff4966, 41, !dbg !1903
  %cusan_ptrEpoch4968 = lshr i64 %cusan_ptrInt4960, 54, !dbg !1903
  %cusan_ptrEpochCast4969 = trunc i64 %cusan_ptrEpoch4968 to i8, !dbg !1903
  %cusan_isEpochInvalid4970 = icmp ugt i8 %cusan_ptrEpochCast4969, %cusan_epochRem, !dbg !1903
  %cusan_isLocali14971 = trunc i64 %cusan_isLocal4965 to i1, !dbg !1903
  %cusan_isEpochInvalidOrPtr4972 = and i1 %cusan_isEpochInvalid4970, %cusan_isLocali14971, !dbg !1903
  %cusan_tagPart4973 = lshr i64 %cusan_ptrInt4960, %cusan_dynOff4967, !dbg !1903
  %cusan_tag4974 = and i64 %cusan_tagPart4973, 63, !dbg !1903
  %cusan_alignMask4975 = shl i64 8, %cusan_tag4974, !dbg !1903
  %cusan_alignMask4976 = sub i64 %cusan_alignMask4975, 1, !dbg !1903
  %cusan_alignMask4977 = xor i64 %cusan_alignMask4976, -1, !dbg !1903
  %cusan_alignedPtrInt4978 = and i64 %cusan_rawPtrInt4962, %cusan_alignMask4977, !dbg !1903
  %cusan_alignedPtr4979 = inttoptr i64 %cusan_alignedPtrInt4978 to ptr, !dbg !1903
  %cusan_exactSize4980 = load i64, ptr %cusan_alignedPtr4979, align 8, !dbg !1903
  %cusan_bound4981 = add i64 %cusan_rawPtrInt4962, 8, !dbg !1903
  %cusan_sizeBound4982 = add i64 %cusan_alignedPtrInt4978, %cusan_exactSize4980, !dbg !1903
  %cusan_isInvalid4983 = icmp ugt i64 %cusan_bound4981, %cusan_sizeBound4982, !dbg !1903
  %cusan_accessOff4984 = sub i64 %cusan_rawPtrInt4962, %cusan_alignedPtrInt4978, !dbg !1903
  %cusan_isInvalidLeft4985 = icmp slt i64 %cusan_accessOff4984, 8, !dbg !1903
  %cusan_isInvalid4986 = or i1 %cusan_isInvalid4983, %cusan_isInvalidLeft4985, !dbg !1903
  %cusan_isInvalidFinal4987 = or i1 %cusan_isInvalid4986, %cusan_isInvalidPtr4961, !dbg !1903
  %cusan_isInvalidOrEpoch4988 = or i1 %cusan_isInvalidFinal4987, %cusan_isEpochInvalidOrPtr4972, !dbg !1903
  br i1 %cusan_isInvalidOrEpoch4988, label %cusan_warn4989, label %mem.cont4990, !dbg !1903, !prof !1618

mem.cont4990:                                     ; preds = %cusan_warn4989, %mem.cont4959
  %461 = load double, ptr %cusan_rawPtr4963, align 8, !dbg !1903, !origUse0 !1713, !cusan_instrumented !1604
  %462 = fadd contract double %460, %461, !dbg !1904
  %cusan_ptrInt4991 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr39 to i64, !dbg !1905
  %cusan_isInvalidPtr4992 = icmp uge i64 %cusan_ptrInt4991, -9223372036854775808, !dbg !1905
  %cusan_rawPtrInt4993 = and i64 %cusan_ptrInt4991, -1152640029630136321, !dbg !1905
  %cusan_rawPtr4994 = inttoptr i64 %cusan_rawPtrInt4993 to ptr, !dbg !1905
  %cusan_isLocalShifted4995 = lshr i64 %cusan_ptrInt4991, 48, !dbg !1905
  %cusan_isLocal4996 = and i64 %cusan_isLocalShifted4995, 1, !dbg !1905
  %cusan_dynOff4997 = mul i64 %cusan_isLocal4996, 8, !dbg !1905
  %cusan_dynOff4998 = add i64 %cusan_dynOff4997, 41, !dbg !1905
  %cusan_ptrEpoch4999 = lshr i64 %cusan_ptrInt4991, 54, !dbg !1905
  %cusan_ptrEpochCast5000 = trunc i64 %cusan_ptrEpoch4999 to i8, !dbg !1905
  %cusan_isEpochInvalid5001 = icmp ugt i8 %cusan_ptrEpochCast5000, %cusan_epochRem, !dbg !1905
  %cusan_isLocali15002 = trunc i64 %cusan_isLocal4996 to i1, !dbg !1905
  %cusan_isEpochInvalidOrPtr5003 = and i1 %cusan_isEpochInvalid5001, %cusan_isLocali15002, !dbg !1905
  %cusan_tagPart5004 = lshr i64 %cusan_ptrInt4991, %cusan_dynOff4998, !dbg !1905
  %cusan_tag5005 = and i64 %cusan_tagPart5004, 63, !dbg !1905
  %cusan_alignMask5006 = shl i64 8, %cusan_tag5005, !dbg !1905
  %cusan_alignMask5007 = sub i64 %cusan_alignMask5006, 1, !dbg !1905
  %cusan_alignMask5008 = xor i64 %cusan_alignMask5007, -1, !dbg !1905
  %cusan_alignedPtrInt5009 = and i64 %cusan_rawPtrInt4993, %cusan_alignMask5008, !dbg !1905
  %cusan_alignedPtr5010 = inttoptr i64 %cusan_alignedPtrInt5009 to ptr, !dbg !1905
  %cusan_exactSize5011 = load i64, ptr %cusan_alignedPtr5010, align 8, !dbg !1905
  %cusan_bound5012 = add i64 %cusan_rawPtrInt4993, 8, !dbg !1905
  %cusan_sizeBound5013 = add i64 %cusan_alignedPtrInt5009, %cusan_exactSize5011, !dbg !1905
  %cusan_isInvalid5014 = icmp ugt i64 %cusan_bound5012, %cusan_sizeBound5013, !dbg !1905
  %cusan_accessOff5015 = sub i64 %cusan_rawPtrInt4993, %cusan_alignedPtrInt5009, !dbg !1905
  %cusan_isInvalidLeft5016 = icmp slt i64 %cusan_accessOff5015, 8, !dbg !1905
  %cusan_isInvalid5017 = or i1 %cusan_isInvalid5014, %cusan_isInvalidLeft5016, !dbg !1905
  %cusan_isInvalidFinal5018 = or i1 %cusan_isInvalid5017, %cusan_isInvalidPtr4992, !dbg !1905
  %cusan_isInvalidOrEpoch5019 = or i1 %cusan_isInvalidFinal5018, %cusan_isEpochInvalidOrPtr5003, !dbg !1905
  br i1 %cusan_isInvalidOrEpoch5019, label %cusan_warn5020, label %mem.cont5021, !dbg !1905, !prof !1618

mem.cont5021:                                     ; preds = %cusan_warn5020, %mem.cont4990
  %463 = load ptr, ptr %cusan_rawPtr4994, align 8, !dbg !1905, !origUse0 !1643, !cusan_instrumented !1604
  %cusan_ptrInt5022 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1906
  %cusan_isInvalidPtr5023 = icmp uge i64 %cusan_ptrInt5022, -9223372036854775808, !dbg !1906
  %cusan_rawPtrInt5024 = and i64 %cusan_ptrInt5022, -1152640029630136321, !dbg !1906
  %cusan_rawPtr5025 = inttoptr i64 %cusan_rawPtrInt5024 to ptr, !dbg !1906
  %cusan_isLocalShifted5026 = lshr i64 %cusan_ptrInt5022, 48, !dbg !1906
  %cusan_isLocal5027 = and i64 %cusan_isLocalShifted5026, 1, !dbg !1906
  %cusan_dynOff5028 = mul i64 %cusan_isLocal5027, 8, !dbg !1906
  %cusan_dynOff5029 = add i64 %cusan_dynOff5028, 41, !dbg !1906
  %cusan_ptrEpoch5030 = lshr i64 %cusan_ptrInt5022, 54, !dbg !1906
  %cusan_ptrEpochCast5031 = trunc i64 %cusan_ptrEpoch5030 to i8, !dbg !1906
  %cusan_isEpochInvalid5032 = icmp ugt i8 %cusan_ptrEpochCast5031, %cusan_epochRem, !dbg !1906
  %cusan_isLocali15033 = trunc i64 %cusan_isLocal5027 to i1, !dbg !1906
  %cusan_isEpochInvalidOrPtr5034 = and i1 %cusan_isEpochInvalid5032, %cusan_isLocali15033, !dbg !1906
  %cusan_tagPart5035 = lshr i64 %cusan_ptrInt5022, %cusan_dynOff5029, !dbg !1906
  %cusan_tag5036 = and i64 %cusan_tagPart5035, 63, !dbg !1906
  %cusan_alignMask5037 = shl i64 8, %cusan_tag5036, !dbg !1906
  %cusan_alignMask5038 = sub i64 %cusan_alignMask5037, 1, !dbg !1906
  %cusan_alignMask5039 = xor i64 %cusan_alignMask5038, -1, !dbg !1906
  %cusan_alignedPtrInt5040 = and i64 %cusan_rawPtrInt5024, %cusan_alignMask5039, !dbg !1906
  %cusan_alignedPtr5041 = inttoptr i64 %cusan_alignedPtrInt5040 to ptr, !dbg !1906
  %cusan_exactSize5042 = load i64, ptr %cusan_alignedPtr5041, align 8, !dbg !1906
  %cusan_bound5043 = add i64 %cusan_rawPtrInt5024, 4, !dbg !1906
  %cusan_sizeBound5044 = add i64 %cusan_alignedPtrInt5040, %cusan_exactSize5042, !dbg !1906
  %cusan_isInvalid5045 = icmp ugt i64 %cusan_bound5043, %cusan_sizeBound5044, !dbg !1906
  %cusan_accessOff5046 = sub i64 %cusan_rawPtrInt5024, %cusan_alignedPtrInt5040, !dbg !1906
  %cusan_isInvalidLeft5047 = icmp slt i64 %cusan_accessOff5046, 8, !dbg !1906
  %cusan_isInvalid5048 = or i1 %cusan_isInvalid5045, %cusan_isInvalidLeft5047, !dbg !1906
  %cusan_isInvalidFinal5049 = or i1 %cusan_isInvalid5048, %cusan_isInvalidPtr5023, !dbg !1906
  %cusan_isInvalidOrEpoch5050 = or i1 %cusan_isInvalidFinal5049, %cusan_isEpochInvalidOrPtr5034, !dbg !1906
  br i1 %cusan_isInvalidOrEpoch5050, label %cusan_warn5051, label %mem.cont5052, !dbg !1906, !prof !1618

mem.cont5052:                                     ; preds = %cusan_warn5051, %mem.cont5021
  %464 = load i32, ptr %cusan_rawPtr5025, align 4, !dbg !1906, !origUse0 !1687, !cusan_instrumented !1604
  %465 = sext i32 %464 to i64, !dbg !1905
  %466 = getelementptr inbounds double, ptr %463, i64 %465, !dbg !1905
  %cusan_origPtrInt605 = ptrtoint ptr %463 to i64, !dbg !1905
  %cusan_gepPtrInt606 = ptrtoint ptr %466 to i64, !dbg !1905
  %cusan_isLocalShifted607 = lshr i64 %cusan_origPtrInt605, 48, !dbg !1905
  %cusan_isLocal608 = and i64 %cusan_isLocalShifted607, 1, !dbg !1905
  %cusan_dynOff609 = mul i64 %cusan_isLocal608, 8, !dbg !1905
  %cusan_dynOff610 = add i64 %cusan_dynOff609, 41, !dbg !1905
  %cusan_tagPart611 = lshr i64 %cusan_origPtrInt605, %cusan_dynOff610, !dbg !1905
  %cusan_tag612 = and i64 %cusan_tagPart611, 63, !dbg !1905
  %cusan_shiftBaseSize613 = add i64 %cusan_tag612, 3, !dbg !1905
  %cusan_leastBits614 = xor i64 %cusan_origPtrInt605, %cusan_gepPtrInt606, !dbg !1905
  %cusan_isInvalid615 = lshr i64 %cusan_leastBits614, %cusan_shiftBaseSize613, !dbg !1905
  %cusan_isInvalidCmp616 = icmp ugt i64 %cusan_isInvalid615, 0, !dbg !1905
  %cusan_isInvalidZExt617 = zext i1 %cusan_isInvalidCmp616 to i64, !dbg !1905
  %cusan_isInvalidShifted618 = shl i64 %cusan_isInvalidZExt617, 63, !dbg !1905
  %cusan_newGEPInt619 = or i64 %cusan_gepPtrInt606, %cusan_isInvalidShifted618, !dbg !1905
  %cusan_newGEP620 = inttoptr i64 %cusan_newGEPInt619 to ptr, !dbg !1905
  %cusan_ptrInt5053 = ptrtoint ptr %cusan_newGEP620 to i64, !dbg !1905
  %cusan_isInvalidPtr5054 = icmp uge i64 %cusan_ptrInt5053, -9223372036854775808, !dbg !1905
  %cusan_rawPtrInt5055 = and i64 %cusan_ptrInt5053, -1152640029630136321, !dbg !1905
  %cusan_rawPtr5056 = inttoptr i64 %cusan_rawPtrInt5055 to ptr, !dbg !1905
  %cusan_isLocalShifted5057 = lshr i64 %cusan_ptrInt5053, 48, !dbg !1905
  %cusan_isLocal5058 = and i64 %cusan_isLocalShifted5057, 1, !dbg !1905
  %cusan_dynOff5059 = mul i64 %cusan_isLocal5058, 8, !dbg !1905
  %cusan_dynOff5060 = add i64 %cusan_dynOff5059, 41, !dbg !1905
  %cusan_ptrEpoch5061 = lshr i64 %cusan_ptrInt5053, 54, !dbg !1905
  %cusan_ptrEpochCast5062 = trunc i64 %cusan_ptrEpoch5061 to i8, !dbg !1905
  %cusan_isEpochInvalid5063 = icmp ugt i8 %cusan_ptrEpochCast5062, %cusan_epochRem, !dbg !1905
  %cusan_isLocali15064 = trunc i64 %cusan_isLocal5058 to i1, !dbg !1905
  %cusan_isEpochInvalidOrPtr5065 = and i1 %cusan_isEpochInvalid5063, %cusan_isLocali15064, !dbg !1905
  %cusan_tagPart5066 = lshr i64 %cusan_ptrInt5053, %cusan_dynOff5060, !dbg !1905
  %cusan_tag5067 = and i64 %cusan_tagPart5066, 63, !dbg !1905
  %cusan_alignMask5068 = shl i64 8, %cusan_tag5067, !dbg !1905
  %cusan_alignMask5069 = sub i64 %cusan_alignMask5068, 1, !dbg !1905
  %cusan_alignMask5070 = xor i64 %cusan_alignMask5069, -1, !dbg !1905
  %cusan_alignedPtrInt5071 = and i64 %cusan_rawPtrInt5055, %cusan_alignMask5070, !dbg !1905
  %cusan_alignedPtr5072 = inttoptr i64 %cusan_alignedPtrInt5071 to ptr, !dbg !1905
  %cusan_exactSize5073 = load i64, ptr %cusan_alignedPtr5072, align 8, !dbg !1905
  %cusan_bound5074 = add i64 %cusan_rawPtrInt5055, 8, !dbg !1905
  %cusan_sizeBound5075 = add i64 %cusan_alignedPtrInt5071, %cusan_exactSize5073, !dbg !1905
  %cusan_isInvalid5076 = icmp ugt i64 %cusan_bound5074, %cusan_sizeBound5075, !dbg !1905
  %cusan_accessOff5077 = sub i64 %cusan_rawPtrInt5055, %cusan_alignedPtrInt5071, !dbg !1905
  %cusan_isInvalidLeft5078 = icmp slt i64 %cusan_accessOff5077, 8, !dbg !1905
  %cusan_isInvalid5079 = or i1 %cusan_isInvalid5076, %cusan_isInvalidLeft5078, !dbg !1905
  %cusan_isInvalidFinal5080 = or i1 %cusan_isInvalid5079, %cusan_isInvalidPtr5054, !dbg !1905
  %cusan_isInvalidOrEpoch5081 = or i1 %cusan_isInvalidFinal5080, %cusan_isEpochInvalidOrPtr5065, !dbg !1905
  br i1 %cusan_isInvalidOrEpoch5081, label %cusan_warn5082, label %mem.cont5083, !dbg !1905, !prof !1618

mem.cont5083:                                     ; preds = %cusan_warn5082, %mem.cont5052
  %467 = load double, ptr %cusan_rawPtr5056, align 8, !dbg !1905, !cusan_instrumented !1604
  %468 = fadd contract double %462, %467, !dbg !1907
  %469 = call contract noundef double @_Z12hard_sigmoidd(double noundef %468) #8, !dbg !1908
  %cusan_ptrInt5084 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr135 to i64, !dbg !1909
  %cusan_isInvalidPtr5085 = icmp uge i64 %cusan_ptrInt5084, -9223372036854775808, !dbg !1909
  %cusan_rawPtrInt5086 = and i64 %cusan_ptrInt5084, -1152640029630136321, !dbg !1909
  %cusan_rawPtr5087 = inttoptr i64 %cusan_rawPtrInt5086 to ptr, !dbg !1909
  %cusan_isLocalShifted5088 = lshr i64 %cusan_ptrInt5084, 48, !dbg !1909
  %cusan_isLocal5089 = and i64 %cusan_isLocalShifted5088, 1, !dbg !1909
  %cusan_dynOff5090 = mul i64 %cusan_isLocal5089, 8, !dbg !1909
  %cusan_dynOff5091 = add i64 %cusan_dynOff5090, 41, !dbg !1909
  %cusan_ptrEpoch5092 = lshr i64 %cusan_ptrInt5084, 54, !dbg !1909
  %cusan_ptrEpochCast5093 = trunc i64 %cusan_ptrEpoch5092 to i8, !dbg !1909
  %cusan_isEpochInvalid5094 = icmp ugt i8 %cusan_ptrEpochCast5093, %cusan_epochRem, !dbg !1909
  %cusan_isLocali15095 = trunc i64 %cusan_isLocal5089 to i1, !dbg !1909
  %cusan_isEpochInvalidOrPtr5096 = and i1 %cusan_isEpochInvalid5094, %cusan_isLocali15095, !dbg !1909
  %cusan_tagPart5097 = lshr i64 %cusan_ptrInt5084, %cusan_dynOff5091, !dbg !1909
  %cusan_tag5098 = and i64 %cusan_tagPart5097, 63, !dbg !1909
  %cusan_alignMask5099 = shl i64 8, %cusan_tag5098, !dbg !1909
  %cusan_alignMask5100 = sub i64 %cusan_alignMask5099, 1, !dbg !1909
  %cusan_alignMask5101 = xor i64 %cusan_alignMask5100, -1, !dbg !1909
  %cusan_alignedPtrInt5102 = and i64 %cusan_rawPtrInt5086, %cusan_alignMask5101, !dbg !1909
  %cusan_alignedPtr5103 = inttoptr i64 %cusan_alignedPtrInt5102 to ptr, !dbg !1909
  %cusan_exactSize5104 = load i64, ptr %cusan_alignedPtr5103, align 8, !dbg !1909
  %cusan_bound5105 = add i64 %cusan_rawPtrInt5086, 8, !dbg !1909
  %cusan_sizeBound5106 = add i64 %cusan_alignedPtrInt5102, %cusan_exactSize5104, !dbg !1909
  %cusan_isInvalid5107 = icmp ugt i64 %cusan_bound5105, %cusan_sizeBound5106, !dbg !1909
  %cusan_accessOff5108 = sub i64 %cusan_rawPtrInt5086, %cusan_alignedPtrInt5102, !dbg !1909
  %cusan_isInvalidLeft5109 = icmp slt i64 %cusan_accessOff5108, 8, !dbg !1909
  %cusan_isInvalid5110 = or i1 %cusan_isInvalid5107, %cusan_isInvalidLeft5109, !dbg !1909
  %cusan_isInvalidFinal5111 = or i1 %cusan_isInvalid5110, %cusan_isInvalidPtr5085, !dbg !1909
  %cusan_isInvalidOrEpoch5112 = or i1 %cusan_isInvalidFinal5111, %cusan_isEpochInvalidOrPtr5096, !dbg !1909
  br i1 %cusan_isInvalidOrEpoch5112, label %cusan_warn5113, label %mem.cont5114, !dbg !1909, !prof !1618

mem.cont5114:                                     ; preds = %cusan_warn5113, %mem.cont5083
  store double %469, ptr %cusan_rawPtr5087, align 8, !dbg !1909, !origUse1 !1750, !cusan_instrumented !1604
  %470 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 1, !dbg !1910, !origUse0 !1721
  %cusan_origPtrInt621 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1910
  %cusan_gepPtrInt622 = ptrtoint ptr %470 to i64, !dbg !1910
  %cusan_isLocalShifted623 = lshr i64 %cusan_origPtrInt621, 48, !dbg !1910
  %cusan_isLocal624 = and i64 %cusan_isLocalShifted623, 1, !dbg !1910
  %cusan_dynOff625 = mul i64 %cusan_isLocal624, 8, !dbg !1910
  %cusan_dynOff626 = add i64 %cusan_dynOff625, 41, !dbg !1910
  %cusan_tagPart627 = lshr i64 %cusan_origPtrInt621, %cusan_dynOff626, !dbg !1910
  %cusan_tag628 = and i64 %cusan_tagPart627, 63, !dbg !1910
  %cusan_shiftBaseSize629 = add i64 %cusan_tag628, 3, !dbg !1910
  %cusan_leastBits630 = xor i64 %cusan_origPtrInt621, %cusan_gepPtrInt622, !dbg !1910
  %cusan_isInvalid631 = lshr i64 %cusan_leastBits630, %cusan_shiftBaseSize629, !dbg !1910
  %cusan_isInvalidCmp632 = icmp ugt i64 %cusan_isInvalid631, 0, !dbg !1910
  %cusan_isInvalidZExt633 = zext i1 %cusan_isInvalidCmp632 to i64, !dbg !1910
  %cusan_isInvalidShifted634 = shl i64 %cusan_isInvalidZExt633, 63, !dbg !1910
  %cusan_newGEPInt635 = or i64 %cusan_gepPtrInt622, %cusan_isInvalidShifted634, !dbg !1910
  %cusan_newGEP636 = inttoptr i64 %cusan_newGEPInt635 to ptr, !dbg !1910
  %cusan_ptrInt5115 = ptrtoint ptr %cusan_newGEP636 to i64, !dbg !1910
  %cusan_isInvalidPtr5116 = icmp uge i64 %cusan_ptrInt5115, -9223372036854775808, !dbg !1910
  %cusan_rawPtrInt5117 = and i64 %cusan_ptrInt5115, -1152640029630136321, !dbg !1910
  %cusan_rawPtr5118 = inttoptr i64 %cusan_rawPtrInt5117 to ptr, !dbg !1910
  %cusan_isLocalShifted5119 = lshr i64 %cusan_ptrInt5115, 48, !dbg !1910
  %cusan_isLocal5120 = and i64 %cusan_isLocalShifted5119, 1, !dbg !1910
  %cusan_dynOff5121 = mul i64 %cusan_isLocal5120, 8, !dbg !1910
  %cusan_dynOff5122 = add i64 %cusan_dynOff5121, 41, !dbg !1910
  %cusan_ptrEpoch5123 = lshr i64 %cusan_ptrInt5115, 54, !dbg !1910
  %cusan_ptrEpochCast5124 = trunc i64 %cusan_ptrEpoch5123 to i8, !dbg !1910
  %cusan_isEpochInvalid5125 = icmp ugt i8 %cusan_ptrEpochCast5124, %cusan_epochRem, !dbg !1910
  %cusan_isLocali15126 = trunc i64 %cusan_isLocal5120 to i1, !dbg !1910
  %cusan_isEpochInvalidOrPtr5127 = and i1 %cusan_isEpochInvalid5125, %cusan_isLocali15126, !dbg !1910
  %cusan_tagPart5128 = lshr i64 %cusan_ptrInt5115, %cusan_dynOff5122, !dbg !1910
  %cusan_tag5129 = and i64 %cusan_tagPart5128, 63, !dbg !1910
  %cusan_alignMask5130 = shl i64 8, %cusan_tag5129, !dbg !1910
  %cusan_alignMask5131 = sub i64 %cusan_alignMask5130, 1, !dbg !1910
  %cusan_alignMask5132 = xor i64 %cusan_alignMask5131, -1, !dbg !1910
  %cusan_alignedPtrInt5133 = and i64 %cusan_rawPtrInt5117, %cusan_alignMask5132, !dbg !1910
  %cusan_alignedPtr5134 = inttoptr i64 %cusan_alignedPtrInt5133 to ptr, !dbg !1910
  %cusan_exactSize5135 = load i64, ptr %cusan_alignedPtr5134, align 8, !dbg !1910
  %cusan_bound5136 = add i64 %cusan_rawPtrInt5117, 8, !dbg !1910
  %cusan_sizeBound5137 = add i64 %cusan_alignedPtrInt5133, %cusan_exactSize5135, !dbg !1910
  %cusan_isInvalid5138 = icmp ugt i64 %cusan_bound5136, %cusan_sizeBound5137, !dbg !1910
  %cusan_accessOff5139 = sub i64 %cusan_rawPtrInt5117, %cusan_alignedPtrInt5133, !dbg !1910
  %cusan_isInvalidLeft5140 = icmp slt i64 %cusan_accessOff5139, 8, !dbg !1910
  %cusan_isInvalid5141 = or i1 %cusan_isInvalid5138, %cusan_isInvalidLeft5140, !dbg !1910
  %cusan_isInvalidFinal5142 = or i1 %cusan_isInvalid5141, %cusan_isInvalidPtr5116, !dbg !1910
  %cusan_isInvalidOrEpoch5143 = or i1 %cusan_isInvalidFinal5142, %cusan_isEpochInvalidOrPtr5127, !dbg !1910
  br i1 %cusan_isInvalidOrEpoch5143, label %cusan_warn5144, label %mem.cont5145, !dbg !1910, !prof !1618

mem.cont5145:                                     ; preds = %cusan_warn5144, %mem.cont5114
  %471 = load double, ptr %cusan_rawPtr5118, align 8, !dbg !1910, !cusan_instrumented !1604
  %cusan_ptrInt5146 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr45 to i64, !dbg !1911
  %cusan_isInvalidPtr5147 = icmp uge i64 %cusan_ptrInt5146, -9223372036854775808, !dbg !1911
  %cusan_rawPtrInt5148 = and i64 %cusan_ptrInt5146, -1152640029630136321, !dbg !1911
  %cusan_rawPtr5149 = inttoptr i64 %cusan_rawPtrInt5148 to ptr, !dbg !1911
  %cusan_isLocalShifted5150 = lshr i64 %cusan_ptrInt5146, 48, !dbg !1911
  %cusan_isLocal5151 = and i64 %cusan_isLocalShifted5150, 1, !dbg !1911
  %cusan_dynOff5152 = mul i64 %cusan_isLocal5151, 8, !dbg !1911
  %cusan_dynOff5153 = add i64 %cusan_dynOff5152, 41, !dbg !1911
  %cusan_ptrEpoch5154 = lshr i64 %cusan_ptrInt5146, 54, !dbg !1911
  %cusan_ptrEpochCast5155 = trunc i64 %cusan_ptrEpoch5154 to i8, !dbg !1911
  %cusan_isEpochInvalid5156 = icmp ugt i8 %cusan_ptrEpochCast5155, %cusan_epochRem, !dbg !1911
  %cusan_isLocali15157 = trunc i64 %cusan_isLocal5151 to i1, !dbg !1911
  %cusan_isEpochInvalidOrPtr5158 = and i1 %cusan_isEpochInvalid5156, %cusan_isLocali15157, !dbg !1911
  %cusan_tagPart5159 = lshr i64 %cusan_ptrInt5146, %cusan_dynOff5153, !dbg !1911
  %cusan_tag5160 = and i64 %cusan_tagPart5159, 63, !dbg !1911
  %cusan_alignMask5161 = shl i64 8, %cusan_tag5160, !dbg !1911
  %cusan_alignMask5162 = sub i64 %cusan_alignMask5161, 1, !dbg !1911
  %cusan_alignMask5163 = xor i64 %cusan_alignMask5162, -1, !dbg !1911
  %cusan_alignedPtrInt5164 = and i64 %cusan_rawPtrInt5148, %cusan_alignMask5163, !dbg !1911
  %cusan_alignedPtr5165 = inttoptr i64 %cusan_alignedPtrInt5164 to ptr, !dbg !1911
  %cusan_exactSize5166 = load i64, ptr %cusan_alignedPtr5165, align 8, !dbg !1911
  %cusan_bound5167 = add i64 %cusan_rawPtrInt5148, 8, !dbg !1911
  %cusan_sizeBound5168 = add i64 %cusan_alignedPtrInt5164, %cusan_exactSize5166, !dbg !1911
  %cusan_isInvalid5169 = icmp ugt i64 %cusan_bound5167, %cusan_sizeBound5168, !dbg !1911
  %cusan_accessOff5170 = sub i64 %cusan_rawPtrInt5148, %cusan_alignedPtrInt5164, !dbg !1911
  %cusan_isInvalidLeft5171 = icmp slt i64 %cusan_accessOff5170, 8, !dbg !1911
  %cusan_isInvalid5172 = or i1 %cusan_isInvalid5169, %cusan_isInvalidLeft5171, !dbg !1911
  %cusan_isInvalidFinal5173 = or i1 %cusan_isInvalid5172, %cusan_isInvalidPtr5147, !dbg !1911
  %cusan_isInvalidOrEpoch5174 = or i1 %cusan_isInvalidFinal5173, %cusan_isEpochInvalidOrPtr5158, !dbg !1911
  br i1 %cusan_isInvalidOrEpoch5174, label %cusan_warn5175, label %mem.cont5176, !dbg !1911, !prof !1618

mem.cont5176:                                     ; preds = %cusan_warn5175, %mem.cont5145
  %472 = load ptr, ptr %cusan_rawPtr5149, align 8, !dbg !1911, !origUse0 !1646, !cusan_instrumented !1604
  %cusan_ptrInt5177 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1912
  %cusan_isInvalidPtr5178 = icmp uge i64 %cusan_ptrInt5177, -9223372036854775808, !dbg !1912
  %cusan_rawPtrInt5179 = and i64 %cusan_ptrInt5177, -1152640029630136321, !dbg !1912
  %cusan_rawPtr5180 = inttoptr i64 %cusan_rawPtrInt5179 to ptr, !dbg !1912
  %cusan_isLocalShifted5181 = lshr i64 %cusan_ptrInt5177, 48, !dbg !1912
  %cusan_isLocal5182 = and i64 %cusan_isLocalShifted5181, 1, !dbg !1912
  %cusan_dynOff5183 = mul i64 %cusan_isLocal5182, 8, !dbg !1912
  %cusan_dynOff5184 = add i64 %cusan_dynOff5183, 41, !dbg !1912
  %cusan_ptrEpoch5185 = lshr i64 %cusan_ptrInt5177, 54, !dbg !1912
  %cusan_ptrEpochCast5186 = trunc i64 %cusan_ptrEpoch5185 to i8, !dbg !1912
  %cusan_isEpochInvalid5187 = icmp ugt i8 %cusan_ptrEpochCast5186, %cusan_epochRem, !dbg !1912
  %cusan_isLocali15188 = trunc i64 %cusan_isLocal5182 to i1, !dbg !1912
  %cusan_isEpochInvalidOrPtr5189 = and i1 %cusan_isEpochInvalid5187, %cusan_isLocali15188, !dbg !1912
  %cusan_tagPart5190 = lshr i64 %cusan_ptrInt5177, %cusan_dynOff5184, !dbg !1912
  %cusan_tag5191 = and i64 %cusan_tagPart5190, 63, !dbg !1912
  %cusan_alignMask5192 = shl i64 8, %cusan_tag5191, !dbg !1912
  %cusan_alignMask5193 = sub i64 %cusan_alignMask5192, 1, !dbg !1912
  %cusan_alignMask5194 = xor i64 %cusan_alignMask5193, -1, !dbg !1912
  %cusan_alignedPtrInt5195 = and i64 %cusan_rawPtrInt5179, %cusan_alignMask5194, !dbg !1912
  %cusan_alignedPtr5196 = inttoptr i64 %cusan_alignedPtrInt5195 to ptr, !dbg !1912
  %cusan_exactSize5197 = load i64, ptr %cusan_alignedPtr5196, align 8, !dbg !1912
  %cusan_bound5198 = add i64 %cusan_rawPtrInt5179, 4, !dbg !1912
  %cusan_sizeBound5199 = add i64 %cusan_alignedPtrInt5195, %cusan_exactSize5197, !dbg !1912
  %cusan_isInvalid5200 = icmp ugt i64 %cusan_bound5198, %cusan_sizeBound5199, !dbg !1912
  %cusan_accessOff5201 = sub i64 %cusan_rawPtrInt5179, %cusan_alignedPtrInt5195, !dbg !1912
  %cusan_isInvalidLeft5202 = icmp slt i64 %cusan_accessOff5201, 8, !dbg !1912
  %cusan_isInvalid5203 = or i1 %cusan_isInvalid5200, %cusan_isInvalidLeft5202, !dbg !1912
  %cusan_isInvalidFinal5204 = or i1 %cusan_isInvalid5203, %cusan_isInvalidPtr5178, !dbg !1912
  %cusan_isInvalidOrEpoch5205 = or i1 %cusan_isInvalidFinal5204, %cusan_isEpochInvalidOrPtr5189, !dbg !1912
  br i1 %cusan_isInvalidOrEpoch5205, label %cusan_warn5206, label %mem.cont5207, !dbg !1912, !prof !1618

mem.cont5207:                                     ; preds = %cusan_warn5206, %mem.cont5176
  %473 = load i32, ptr %cusan_rawPtr5180, align 4, !dbg !1912, !origUse0 !1687, !cusan_instrumented !1604
  %474 = sext i32 %473 to i64, !dbg !1911
  %475 = getelementptr inbounds double, ptr %472, i64 %474, !dbg !1911
  %cusan_origPtrInt637 = ptrtoint ptr %472 to i64, !dbg !1911
  %cusan_gepPtrInt638 = ptrtoint ptr %475 to i64, !dbg !1911
  %cusan_isLocalShifted639 = lshr i64 %cusan_origPtrInt637, 48, !dbg !1911
  %cusan_isLocal640 = and i64 %cusan_isLocalShifted639, 1, !dbg !1911
  %cusan_dynOff641 = mul i64 %cusan_isLocal640, 8, !dbg !1911
  %cusan_dynOff642 = add i64 %cusan_dynOff641, 41, !dbg !1911
  %cusan_tagPart643 = lshr i64 %cusan_origPtrInt637, %cusan_dynOff642, !dbg !1911
  %cusan_tag644 = and i64 %cusan_tagPart643, 63, !dbg !1911
  %cusan_shiftBaseSize645 = add i64 %cusan_tag644, 3, !dbg !1911
  %cusan_leastBits646 = xor i64 %cusan_origPtrInt637, %cusan_gepPtrInt638, !dbg !1911
  %cusan_isInvalid647 = lshr i64 %cusan_leastBits646, %cusan_shiftBaseSize645, !dbg !1911
  %cusan_isInvalidCmp648 = icmp ugt i64 %cusan_isInvalid647, 0, !dbg !1911
  %cusan_isInvalidZExt649 = zext i1 %cusan_isInvalidCmp648 to i64, !dbg !1911
  %cusan_isInvalidShifted650 = shl i64 %cusan_isInvalidZExt649, 63, !dbg !1911
  %cusan_newGEPInt651 = or i64 %cusan_gepPtrInt638, %cusan_isInvalidShifted650, !dbg !1911
  %cusan_newGEP652 = inttoptr i64 %cusan_newGEPInt651 to ptr, !dbg !1911
  %cusan_ptrInt5208 = ptrtoint ptr %cusan_newGEP652 to i64, !dbg !1911
  %cusan_isInvalidPtr5209 = icmp uge i64 %cusan_ptrInt5208, -9223372036854775808, !dbg !1911
  %cusan_rawPtrInt5210 = and i64 %cusan_ptrInt5208, -1152640029630136321, !dbg !1911
  %cusan_rawPtr5211 = inttoptr i64 %cusan_rawPtrInt5210 to ptr, !dbg !1911
  %cusan_isLocalShifted5212 = lshr i64 %cusan_ptrInt5208, 48, !dbg !1911
  %cusan_isLocal5213 = and i64 %cusan_isLocalShifted5212, 1, !dbg !1911
  %cusan_dynOff5214 = mul i64 %cusan_isLocal5213, 8, !dbg !1911
  %cusan_dynOff5215 = add i64 %cusan_dynOff5214, 41, !dbg !1911
  %cusan_ptrEpoch5216 = lshr i64 %cusan_ptrInt5208, 54, !dbg !1911
  %cusan_ptrEpochCast5217 = trunc i64 %cusan_ptrEpoch5216 to i8, !dbg !1911
  %cusan_isEpochInvalid5218 = icmp ugt i8 %cusan_ptrEpochCast5217, %cusan_epochRem, !dbg !1911
  %cusan_isLocali15219 = trunc i64 %cusan_isLocal5213 to i1, !dbg !1911
  %cusan_isEpochInvalidOrPtr5220 = and i1 %cusan_isEpochInvalid5218, %cusan_isLocali15219, !dbg !1911
  %cusan_tagPart5221 = lshr i64 %cusan_ptrInt5208, %cusan_dynOff5215, !dbg !1911
  %cusan_tag5222 = and i64 %cusan_tagPart5221, 63, !dbg !1911
  %cusan_alignMask5223 = shl i64 8, %cusan_tag5222, !dbg !1911
  %cusan_alignMask5224 = sub i64 %cusan_alignMask5223, 1, !dbg !1911
  %cusan_alignMask5225 = xor i64 %cusan_alignMask5224, -1, !dbg !1911
  %cusan_alignedPtrInt5226 = and i64 %cusan_rawPtrInt5210, %cusan_alignMask5225, !dbg !1911
  %cusan_alignedPtr5227 = inttoptr i64 %cusan_alignedPtrInt5226 to ptr, !dbg !1911
  %cusan_exactSize5228 = load i64, ptr %cusan_alignedPtr5227, align 8, !dbg !1911
  %cusan_bound5229 = add i64 %cusan_rawPtrInt5210, 8, !dbg !1911
  %cusan_sizeBound5230 = add i64 %cusan_alignedPtrInt5226, %cusan_exactSize5228, !dbg !1911
  %cusan_isInvalid5231 = icmp ugt i64 %cusan_bound5229, %cusan_sizeBound5230, !dbg !1911
  %cusan_accessOff5232 = sub i64 %cusan_rawPtrInt5210, %cusan_alignedPtrInt5226, !dbg !1911
  %cusan_isInvalidLeft5233 = icmp slt i64 %cusan_accessOff5232, 8, !dbg !1911
  %cusan_isInvalid5234 = or i1 %cusan_isInvalid5231, %cusan_isInvalidLeft5233, !dbg !1911
  %cusan_isInvalidFinal5235 = or i1 %cusan_isInvalid5234, %cusan_isInvalidPtr5209, !dbg !1911
  %cusan_isInvalidOrEpoch5236 = or i1 %cusan_isInvalidFinal5235, %cusan_isEpochInvalidOrPtr5220, !dbg !1911
  br i1 %cusan_isInvalidOrEpoch5236, label %cusan_warn5237, label %mem.cont5238, !dbg !1911, !prof !1618

mem.cont5238:                                     ; preds = %cusan_warn5237, %mem.cont5207
  %476 = load double, ptr %cusan_rawPtr5211, align 8, !dbg !1911, !cusan_instrumented !1604
  %477 = fmul contract double %471, %476, !dbg !1913
  %cusan_ptrInt5239 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr183 to i64, !dbg !1914
  %cusan_isInvalidPtr5240 = icmp uge i64 %cusan_ptrInt5239, -9223372036854775808, !dbg !1914
  %cusan_rawPtrInt5241 = and i64 %cusan_ptrInt5239, -1152640029630136321, !dbg !1914
  %cusan_rawPtr5242 = inttoptr i64 %cusan_rawPtrInt5241 to ptr, !dbg !1914
  %cusan_isLocalShifted5243 = lshr i64 %cusan_ptrInt5239, 48, !dbg !1914
  %cusan_isLocal5244 = and i64 %cusan_isLocalShifted5243, 1, !dbg !1914
  %cusan_dynOff5245 = mul i64 %cusan_isLocal5244, 8, !dbg !1914
  %cusan_dynOff5246 = add i64 %cusan_dynOff5245, 41, !dbg !1914
  %cusan_ptrEpoch5247 = lshr i64 %cusan_ptrInt5239, 54, !dbg !1914
  %cusan_ptrEpochCast5248 = trunc i64 %cusan_ptrEpoch5247 to i8, !dbg !1914
  %cusan_isEpochInvalid5249 = icmp ugt i8 %cusan_ptrEpochCast5248, %cusan_epochRem, !dbg !1914
  %cusan_isLocali15250 = trunc i64 %cusan_isLocal5244 to i1, !dbg !1914
  %cusan_isEpochInvalidOrPtr5251 = and i1 %cusan_isEpochInvalid5249, %cusan_isLocali15250, !dbg !1914
  %cusan_tagPart5252 = lshr i64 %cusan_ptrInt5239, %cusan_dynOff5246, !dbg !1914
  %cusan_tag5253 = and i64 %cusan_tagPart5252, 63, !dbg !1914
  %cusan_alignMask5254 = shl i64 8, %cusan_tag5253, !dbg !1914
  %cusan_alignMask5255 = sub i64 %cusan_alignMask5254, 1, !dbg !1914
  %cusan_alignMask5256 = xor i64 %cusan_alignMask5255, -1, !dbg !1914
  %cusan_alignedPtrInt5257 = and i64 %cusan_rawPtrInt5241, %cusan_alignMask5256, !dbg !1914
  %cusan_alignedPtr5258 = inttoptr i64 %cusan_alignedPtrInt5257 to ptr, !dbg !1914
  %cusan_exactSize5259 = load i64, ptr %cusan_alignedPtr5258, align 8, !dbg !1914
  %cusan_bound5260 = add i64 %cusan_rawPtrInt5241, 8, !dbg !1914
  %cusan_sizeBound5261 = add i64 %cusan_alignedPtrInt5257, %cusan_exactSize5259, !dbg !1914
  %cusan_isInvalid5262 = icmp ugt i64 %cusan_bound5260, %cusan_sizeBound5261, !dbg !1914
  %cusan_accessOff5263 = sub i64 %cusan_rawPtrInt5241, %cusan_alignedPtrInt5257, !dbg !1914
  %cusan_isInvalidLeft5264 = icmp slt i64 %cusan_accessOff5263, 8, !dbg !1914
  %cusan_isInvalid5265 = or i1 %cusan_isInvalid5262, %cusan_isInvalidLeft5264, !dbg !1914
  %cusan_isInvalidFinal5266 = or i1 %cusan_isInvalid5265, %cusan_isInvalidPtr5240, !dbg !1914
  %cusan_isInvalidOrEpoch5267 = or i1 %cusan_isInvalidFinal5266, %cusan_isEpochInvalidOrPtr5251, !dbg !1914
  br i1 %cusan_isInvalidOrEpoch5267, label %cusan_warn5268, label %mem.cont5269, !dbg !1914, !prof !1618

mem.cont5269:                                     ; preds = %cusan_warn5268, %mem.cont5238
  %478 = load double, ptr %cusan_rawPtr5242, align 8, !dbg !1914, !origUse0 !1716, !cusan_instrumented !1604
  %479 = fadd contract double %477, %478, !dbg !1915
  %cusan_ptrInt5270 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr57 to i64, !dbg !1916
  %cusan_isInvalidPtr5271 = icmp uge i64 %cusan_ptrInt5270, -9223372036854775808, !dbg !1916
  %cusan_rawPtrInt5272 = and i64 %cusan_ptrInt5270, -1152640029630136321, !dbg !1916
  %cusan_rawPtr5273 = inttoptr i64 %cusan_rawPtrInt5272 to ptr, !dbg !1916
  %cusan_isLocalShifted5274 = lshr i64 %cusan_ptrInt5270, 48, !dbg !1916
  %cusan_isLocal5275 = and i64 %cusan_isLocalShifted5274, 1, !dbg !1916
  %cusan_dynOff5276 = mul i64 %cusan_isLocal5275, 8, !dbg !1916
  %cusan_dynOff5277 = add i64 %cusan_dynOff5276, 41, !dbg !1916
  %cusan_ptrEpoch5278 = lshr i64 %cusan_ptrInt5270, 54, !dbg !1916
  %cusan_ptrEpochCast5279 = trunc i64 %cusan_ptrEpoch5278 to i8, !dbg !1916
  %cusan_isEpochInvalid5280 = icmp ugt i8 %cusan_ptrEpochCast5279, %cusan_epochRem, !dbg !1916
  %cusan_isLocali15281 = trunc i64 %cusan_isLocal5275 to i1, !dbg !1916
  %cusan_isEpochInvalidOrPtr5282 = and i1 %cusan_isEpochInvalid5280, %cusan_isLocali15281, !dbg !1916
  %cusan_tagPart5283 = lshr i64 %cusan_ptrInt5270, %cusan_dynOff5277, !dbg !1916
  %cusan_tag5284 = and i64 %cusan_tagPart5283, 63, !dbg !1916
  %cusan_alignMask5285 = shl i64 8, %cusan_tag5284, !dbg !1916
  %cusan_alignMask5286 = sub i64 %cusan_alignMask5285, 1, !dbg !1916
  %cusan_alignMask5287 = xor i64 %cusan_alignMask5286, -1, !dbg !1916
  %cusan_alignedPtrInt5288 = and i64 %cusan_rawPtrInt5272, %cusan_alignMask5287, !dbg !1916
  %cusan_alignedPtr5289 = inttoptr i64 %cusan_alignedPtrInt5288 to ptr, !dbg !1916
  %cusan_exactSize5290 = load i64, ptr %cusan_alignedPtr5289, align 8, !dbg !1916
  %cusan_bound5291 = add i64 %cusan_rawPtrInt5272, 8, !dbg !1916
  %cusan_sizeBound5292 = add i64 %cusan_alignedPtrInt5288, %cusan_exactSize5290, !dbg !1916
  %cusan_isInvalid5293 = icmp ugt i64 %cusan_bound5291, %cusan_sizeBound5292, !dbg !1916
  %cusan_accessOff5294 = sub i64 %cusan_rawPtrInt5272, %cusan_alignedPtrInt5288, !dbg !1916
  %cusan_isInvalidLeft5295 = icmp slt i64 %cusan_accessOff5294, 8, !dbg !1916
  %cusan_isInvalid5296 = or i1 %cusan_isInvalid5293, %cusan_isInvalidLeft5295, !dbg !1916
  %cusan_isInvalidFinal5297 = or i1 %cusan_isInvalid5296, %cusan_isInvalidPtr5271, !dbg !1916
  %cusan_isInvalidOrEpoch5298 = or i1 %cusan_isInvalidFinal5297, %cusan_isEpochInvalidOrPtr5282, !dbg !1916
  br i1 %cusan_isInvalidOrEpoch5298, label %cusan_warn5299, label %mem.cont5300, !dbg !1916, !prof !1618

mem.cont5300:                                     ; preds = %cusan_warn5299, %mem.cont5269
  %480 = load ptr, ptr %cusan_rawPtr5273, align 8, !dbg !1916, !origUse0 !1652, !cusan_instrumented !1604
  %cusan_ptrInt5301 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1917
  %cusan_isInvalidPtr5302 = icmp uge i64 %cusan_ptrInt5301, -9223372036854775808, !dbg !1917
  %cusan_rawPtrInt5303 = and i64 %cusan_ptrInt5301, -1152640029630136321, !dbg !1917
  %cusan_rawPtr5304 = inttoptr i64 %cusan_rawPtrInt5303 to ptr, !dbg !1917
  %cusan_isLocalShifted5305 = lshr i64 %cusan_ptrInt5301, 48, !dbg !1917
  %cusan_isLocal5306 = and i64 %cusan_isLocalShifted5305, 1, !dbg !1917
  %cusan_dynOff5307 = mul i64 %cusan_isLocal5306, 8, !dbg !1917
  %cusan_dynOff5308 = add i64 %cusan_dynOff5307, 41, !dbg !1917
  %cusan_ptrEpoch5309 = lshr i64 %cusan_ptrInt5301, 54, !dbg !1917
  %cusan_ptrEpochCast5310 = trunc i64 %cusan_ptrEpoch5309 to i8, !dbg !1917
  %cusan_isEpochInvalid5311 = icmp ugt i8 %cusan_ptrEpochCast5310, %cusan_epochRem, !dbg !1917
  %cusan_isLocali15312 = trunc i64 %cusan_isLocal5306 to i1, !dbg !1917
  %cusan_isEpochInvalidOrPtr5313 = and i1 %cusan_isEpochInvalid5311, %cusan_isLocali15312, !dbg !1917
  %cusan_tagPart5314 = lshr i64 %cusan_ptrInt5301, %cusan_dynOff5308, !dbg !1917
  %cusan_tag5315 = and i64 %cusan_tagPart5314, 63, !dbg !1917
  %cusan_alignMask5316 = shl i64 8, %cusan_tag5315, !dbg !1917
  %cusan_alignMask5317 = sub i64 %cusan_alignMask5316, 1, !dbg !1917
  %cusan_alignMask5318 = xor i64 %cusan_alignMask5317, -1, !dbg !1917
  %cusan_alignedPtrInt5319 = and i64 %cusan_rawPtrInt5303, %cusan_alignMask5318, !dbg !1917
  %cusan_alignedPtr5320 = inttoptr i64 %cusan_alignedPtrInt5319 to ptr, !dbg !1917
  %cusan_exactSize5321 = load i64, ptr %cusan_alignedPtr5320, align 8, !dbg !1917
  %cusan_bound5322 = add i64 %cusan_rawPtrInt5303, 4, !dbg !1917
  %cusan_sizeBound5323 = add i64 %cusan_alignedPtrInt5319, %cusan_exactSize5321, !dbg !1917
  %cusan_isInvalid5324 = icmp ugt i64 %cusan_bound5322, %cusan_sizeBound5323, !dbg !1917
  %cusan_accessOff5325 = sub i64 %cusan_rawPtrInt5303, %cusan_alignedPtrInt5319, !dbg !1917
  %cusan_isInvalidLeft5326 = icmp slt i64 %cusan_accessOff5325, 8, !dbg !1917
  %cusan_isInvalid5327 = or i1 %cusan_isInvalid5324, %cusan_isInvalidLeft5326, !dbg !1917
  %cusan_isInvalidFinal5328 = or i1 %cusan_isInvalid5327, %cusan_isInvalidPtr5302, !dbg !1917
  %cusan_isInvalidOrEpoch5329 = or i1 %cusan_isInvalidFinal5328, %cusan_isEpochInvalidOrPtr5313, !dbg !1917
  br i1 %cusan_isInvalidOrEpoch5329, label %cusan_warn5330, label %mem.cont5331, !dbg !1917, !prof !1618

mem.cont5331:                                     ; preds = %cusan_warn5330, %mem.cont5300
  %481 = load i32, ptr %cusan_rawPtr5304, align 4, !dbg !1917, !origUse0 !1687, !cusan_instrumented !1604
  %482 = sext i32 %481 to i64, !dbg !1916
  %483 = getelementptr inbounds double, ptr %480, i64 %482, !dbg !1916
  %cusan_origPtrInt653 = ptrtoint ptr %480 to i64, !dbg !1916
  %cusan_gepPtrInt654 = ptrtoint ptr %483 to i64, !dbg !1916
  %cusan_isLocalShifted655 = lshr i64 %cusan_origPtrInt653, 48, !dbg !1916
  %cusan_isLocal656 = and i64 %cusan_isLocalShifted655, 1, !dbg !1916
  %cusan_dynOff657 = mul i64 %cusan_isLocal656, 8, !dbg !1916
  %cusan_dynOff658 = add i64 %cusan_dynOff657, 41, !dbg !1916
  %cusan_tagPart659 = lshr i64 %cusan_origPtrInt653, %cusan_dynOff658, !dbg !1916
  %cusan_tag660 = and i64 %cusan_tagPart659, 63, !dbg !1916
  %cusan_shiftBaseSize661 = add i64 %cusan_tag660, 3, !dbg !1916
  %cusan_leastBits662 = xor i64 %cusan_origPtrInt653, %cusan_gepPtrInt654, !dbg !1916
  %cusan_isInvalid663 = lshr i64 %cusan_leastBits662, %cusan_shiftBaseSize661, !dbg !1916
  %cusan_isInvalidCmp664 = icmp ugt i64 %cusan_isInvalid663, 0, !dbg !1916
  %cusan_isInvalidZExt665 = zext i1 %cusan_isInvalidCmp664 to i64, !dbg !1916
  %cusan_isInvalidShifted666 = shl i64 %cusan_isInvalidZExt665, 63, !dbg !1916
  %cusan_newGEPInt667 = or i64 %cusan_gepPtrInt654, %cusan_isInvalidShifted666, !dbg !1916
  %cusan_newGEP668 = inttoptr i64 %cusan_newGEPInt667 to ptr, !dbg !1916
  %cusan_ptrInt5332 = ptrtoint ptr %cusan_newGEP668 to i64, !dbg !1916
  %cusan_isInvalidPtr5333 = icmp uge i64 %cusan_ptrInt5332, -9223372036854775808, !dbg !1916
  %cusan_rawPtrInt5334 = and i64 %cusan_ptrInt5332, -1152640029630136321, !dbg !1916
  %cusan_rawPtr5335 = inttoptr i64 %cusan_rawPtrInt5334 to ptr, !dbg !1916
  %cusan_isLocalShifted5336 = lshr i64 %cusan_ptrInt5332, 48, !dbg !1916
  %cusan_isLocal5337 = and i64 %cusan_isLocalShifted5336, 1, !dbg !1916
  %cusan_dynOff5338 = mul i64 %cusan_isLocal5337, 8, !dbg !1916
  %cusan_dynOff5339 = add i64 %cusan_dynOff5338, 41, !dbg !1916
  %cusan_ptrEpoch5340 = lshr i64 %cusan_ptrInt5332, 54, !dbg !1916
  %cusan_ptrEpochCast5341 = trunc i64 %cusan_ptrEpoch5340 to i8, !dbg !1916
  %cusan_isEpochInvalid5342 = icmp ugt i8 %cusan_ptrEpochCast5341, %cusan_epochRem, !dbg !1916
  %cusan_isLocali15343 = trunc i64 %cusan_isLocal5337 to i1, !dbg !1916
  %cusan_isEpochInvalidOrPtr5344 = and i1 %cusan_isEpochInvalid5342, %cusan_isLocali15343, !dbg !1916
  %cusan_tagPart5345 = lshr i64 %cusan_ptrInt5332, %cusan_dynOff5339, !dbg !1916
  %cusan_tag5346 = and i64 %cusan_tagPart5345, 63, !dbg !1916
  %cusan_alignMask5347 = shl i64 8, %cusan_tag5346, !dbg !1916
  %cusan_alignMask5348 = sub i64 %cusan_alignMask5347, 1, !dbg !1916
  %cusan_alignMask5349 = xor i64 %cusan_alignMask5348, -1, !dbg !1916
  %cusan_alignedPtrInt5350 = and i64 %cusan_rawPtrInt5334, %cusan_alignMask5349, !dbg !1916
  %cusan_alignedPtr5351 = inttoptr i64 %cusan_alignedPtrInt5350 to ptr, !dbg !1916
  %cusan_exactSize5352 = load i64, ptr %cusan_alignedPtr5351, align 8, !dbg !1916
  %cusan_bound5353 = add i64 %cusan_rawPtrInt5334, 8, !dbg !1916
  %cusan_sizeBound5354 = add i64 %cusan_alignedPtrInt5350, %cusan_exactSize5352, !dbg !1916
  %cusan_isInvalid5355 = icmp ugt i64 %cusan_bound5353, %cusan_sizeBound5354, !dbg !1916
  %cusan_accessOff5356 = sub i64 %cusan_rawPtrInt5334, %cusan_alignedPtrInt5350, !dbg !1916
  %cusan_isInvalidLeft5357 = icmp slt i64 %cusan_accessOff5356, 8, !dbg !1916
  %cusan_isInvalid5358 = or i1 %cusan_isInvalid5355, %cusan_isInvalidLeft5357, !dbg !1916
  %cusan_isInvalidFinal5359 = or i1 %cusan_isInvalid5358, %cusan_isInvalidPtr5333, !dbg !1916
  %cusan_isInvalidOrEpoch5360 = or i1 %cusan_isInvalidFinal5359, %cusan_isEpochInvalidOrPtr5344, !dbg !1916
  br i1 %cusan_isInvalidOrEpoch5360, label %cusan_warn5361, label %mem.cont5362, !dbg !1916, !prof !1618

mem.cont5362:                                     ; preds = %cusan_warn5361, %mem.cont5331
  %484 = load double, ptr %cusan_rawPtr5335, align 8, !dbg !1916, !cusan_instrumented !1604
  %485 = fadd contract double %479, %484, !dbg !1918
  %486 = call contract noundef double @_Z12hard_sigmoidd(double noundef %485) #8, !dbg !1919
  %cusan_ptrInt5363 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr141 to i64, !dbg !1920
  %cusan_isInvalidPtr5364 = icmp uge i64 %cusan_ptrInt5363, -9223372036854775808, !dbg !1920
  %cusan_rawPtrInt5365 = and i64 %cusan_ptrInt5363, -1152640029630136321, !dbg !1920
  %cusan_rawPtr5366 = inttoptr i64 %cusan_rawPtrInt5365 to ptr, !dbg !1920
  %cusan_isLocalShifted5367 = lshr i64 %cusan_ptrInt5363, 48, !dbg !1920
  %cusan_isLocal5368 = and i64 %cusan_isLocalShifted5367, 1, !dbg !1920
  %cusan_dynOff5369 = mul i64 %cusan_isLocal5368, 8, !dbg !1920
  %cusan_dynOff5370 = add i64 %cusan_dynOff5369, 41, !dbg !1920
  %cusan_ptrEpoch5371 = lshr i64 %cusan_ptrInt5363, 54, !dbg !1920
  %cusan_ptrEpochCast5372 = trunc i64 %cusan_ptrEpoch5371 to i8, !dbg !1920
  %cusan_isEpochInvalid5373 = icmp ugt i8 %cusan_ptrEpochCast5372, %cusan_epochRem, !dbg !1920
  %cusan_isLocali15374 = trunc i64 %cusan_isLocal5368 to i1, !dbg !1920
  %cusan_isEpochInvalidOrPtr5375 = and i1 %cusan_isEpochInvalid5373, %cusan_isLocali15374, !dbg !1920
  %cusan_tagPart5376 = lshr i64 %cusan_ptrInt5363, %cusan_dynOff5370, !dbg !1920
  %cusan_tag5377 = and i64 %cusan_tagPart5376, 63, !dbg !1920
  %cusan_alignMask5378 = shl i64 8, %cusan_tag5377, !dbg !1920
  %cusan_alignMask5379 = sub i64 %cusan_alignMask5378, 1, !dbg !1920
  %cusan_alignMask5380 = xor i64 %cusan_alignMask5379, -1, !dbg !1920
  %cusan_alignedPtrInt5381 = and i64 %cusan_rawPtrInt5365, %cusan_alignMask5380, !dbg !1920
  %cusan_alignedPtr5382 = inttoptr i64 %cusan_alignedPtrInt5381 to ptr, !dbg !1920
  %cusan_exactSize5383 = load i64, ptr %cusan_alignedPtr5382, align 8, !dbg !1920
  %cusan_bound5384 = add i64 %cusan_rawPtrInt5365, 8, !dbg !1920
  %cusan_sizeBound5385 = add i64 %cusan_alignedPtrInt5381, %cusan_exactSize5383, !dbg !1920
  %cusan_isInvalid5386 = icmp ugt i64 %cusan_bound5384, %cusan_sizeBound5385, !dbg !1920
  %cusan_accessOff5387 = sub i64 %cusan_rawPtrInt5365, %cusan_alignedPtrInt5381, !dbg !1920
  %cusan_isInvalidLeft5388 = icmp slt i64 %cusan_accessOff5387, 8, !dbg !1920
  %cusan_isInvalid5389 = or i1 %cusan_isInvalid5386, %cusan_isInvalidLeft5388, !dbg !1920
  %cusan_isInvalidFinal5390 = or i1 %cusan_isInvalid5389, %cusan_isInvalidPtr5364, !dbg !1920
  %cusan_isInvalidOrEpoch5391 = or i1 %cusan_isInvalidFinal5390, %cusan_isEpochInvalidOrPtr5375, !dbg !1920
  br i1 %cusan_isInvalidOrEpoch5391, label %cusan_warn5392, label %mem.cont5393, !dbg !1920, !prof !1618

mem.cont5393:                                     ; preds = %cusan_warn5392, %mem.cont5362
  store double %486, ptr %cusan_rawPtr5366, align 8, !dbg !1920, !origUse1 !1760, !cusan_instrumented !1604
  %487 = getelementptr inbounds nuw [2 x double], ptr %cusan_allocaTaggedShiftedPtr165, i64 0, i64 1, !dbg !1921, !origUse0 !1721
  %cusan_origPtrInt669 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr165 to i64, !dbg !1921
  %cusan_gepPtrInt670 = ptrtoint ptr %487 to i64, !dbg !1921
  %cusan_isLocalShifted671 = lshr i64 %cusan_origPtrInt669, 48, !dbg !1921
  %cusan_isLocal672 = and i64 %cusan_isLocalShifted671, 1, !dbg !1921
  %cusan_dynOff673 = mul i64 %cusan_isLocal672, 8, !dbg !1921
  %cusan_dynOff674 = add i64 %cusan_dynOff673, 41, !dbg !1921
  %cusan_tagPart675 = lshr i64 %cusan_origPtrInt669, %cusan_dynOff674, !dbg !1921
  %cusan_tag676 = and i64 %cusan_tagPart675, 63, !dbg !1921
  %cusan_shiftBaseSize677 = add i64 %cusan_tag676, 3, !dbg !1921
  %cusan_leastBits678 = xor i64 %cusan_origPtrInt669, %cusan_gepPtrInt670, !dbg !1921
  %cusan_isInvalid679 = lshr i64 %cusan_leastBits678, %cusan_shiftBaseSize677, !dbg !1921
  %cusan_isInvalidCmp680 = icmp ugt i64 %cusan_isInvalid679, 0, !dbg !1921
  %cusan_isInvalidZExt681 = zext i1 %cusan_isInvalidCmp680 to i64, !dbg !1921
  %cusan_isInvalidShifted682 = shl i64 %cusan_isInvalidZExt681, 63, !dbg !1921
  %cusan_newGEPInt683 = or i64 %cusan_gepPtrInt670, %cusan_isInvalidShifted682, !dbg !1921
  %cusan_newGEP684 = inttoptr i64 %cusan_newGEPInt683 to ptr, !dbg !1921
  %cusan_ptrInt5394 = ptrtoint ptr %cusan_newGEP684 to i64, !dbg !1921
  %cusan_isInvalidPtr5395 = icmp uge i64 %cusan_ptrInt5394, -9223372036854775808, !dbg !1921
  %cusan_rawPtrInt5396 = and i64 %cusan_ptrInt5394, -1152640029630136321, !dbg !1921
  %cusan_rawPtr5397 = inttoptr i64 %cusan_rawPtrInt5396 to ptr, !dbg !1921
  %cusan_isLocalShifted5398 = lshr i64 %cusan_ptrInt5394, 48, !dbg !1921
  %cusan_isLocal5399 = and i64 %cusan_isLocalShifted5398, 1, !dbg !1921
  %cusan_dynOff5400 = mul i64 %cusan_isLocal5399, 8, !dbg !1921
  %cusan_dynOff5401 = add i64 %cusan_dynOff5400, 41, !dbg !1921
  %cusan_ptrEpoch5402 = lshr i64 %cusan_ptrInt5394, 54, !dbg !1921
  %cusan_ptrEpochCast5403 = trunc i64 %cusan_ptrEpoch5402 to i8, !dbg !1921
  %cusan_isEpochInvalid5404 = icmp ugt i8 %cusan_ptrEpochCast5403, %cusan_epochRem, !dbg !1921
  %cusan_isLocali15405 = trunc i64 %cusan_isLocal5399 to i1, !dbg !1921
  %cusan_isEpochInvalidOrPtr5406 = and i1 %cusan_isEpochInvalid5404, %cusan_isLocali15405, !dbg !1921
  %cusan_tagPart5407 = lshr i64 %cusan_ptrInt5394, %cusan_dynOff5401, !dbg !1921
  %cusan_tag5408 = and i64 %cusan_tagPart5407, 63, !dbg !1921
  %cusan_alignMask5409 = shl i64 8, %cusan_tag5408, !dbg !1921
  %cusan_alignMask5410 = sub i64 %cusan_alignMask5409, 1, !dbg !1921
  %cusan_alignMask5411 = xor i64 %cusan_alignMask5410, -1, !dbg !1921
  %cusan_alignedPtrInt5412 = and i64 %cusan_rawPtrInt5396, %cusan_alignMask5411, !dbg !1921
  %cusan_alignedPtr5413 = inttoptr i64 %cusan_alignedPtrInt5412 to ptr, !dbg !1921
  %cusan_exactSize5414 = load i64, ptr %cusan_alignedPtr5413, align 8, !dbg !1921
  %cusan_bound5415 = add i64 %cusan_rawPtrInt5396, 8, !dbg !1921
  %cusan_sizeBound5416 = add i64 %cusan_alignedPtrInt5412, %cusan_exactSize5414, !dbg !1921
  %cusan_isInvalid5417 = icmp ugt i64 %cusan_bound5415, %cusan_sizeBound5416, !dbg !1921
  %cusan_accessOff5418 = sub i64 %cusan_rawPtrInt5396, %cusan_alignedPtrInt5412, !dbg !1921
  %cusan_isInvalidLeft5419 = icmp slt i64 %cusan_accessOff5418, 8, !dbg !1921
  %cusan_isInvalid5420 = or i1 %cusan_isInvalid5417, %cusan_isInvalidLeft5419, !dbg !1921
  %cusan_isInvalidFinal5421 = or i1 %cusan_isInvalid5420, %cusan_isInvalidPtr5395, !dbg !1921
  %cusan_isInvalidOrEpoch5422 = or i1 %cusan_isInvalidFinal5421, %cusan_isEpochInvalidOrPtr5406, !dbg !1921
  br i1 %cusan_isInvalidOrEpoch5422, label %cusan_warn5423, label %mem.cont5424, !dbg !1921, !prof !1618

mem.cont5424:                                     ; preds = %cusan_warn5423, %mem.cont5393
  %488 = load double, ptr %cusan_rawPtr5397, align 8, !dbg !1921, !cusan_instrumented !1604
  %cusan_ptrInt5425 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr81 to i64, !dbg !1922
  %cusan_isInvalidPtr5426 = icmp uge i64 %cusan_ptrInt5425, -9223372036854775808, !dbg !1922
  %cusan_rawPtrInt5427 = and i64 %cusan_ptrInt5425, -1152640029630136321, !dbg !1922
  %cusan_rawPtr5428 = inttoptr i64 %cusan_rawPtrInt5427 to ptr, !dbg !1922
  %cusan_isLocalShifted5429 = lshr i64 %cusan_ptrInt5425, 48, !dbg !1922
  %cusan_isLocal5430 = and i64 %cusan_isLocalShifted5429, 1, !dbg !1922
  %cusan_dynOff5431 = mul i64 %cusan_isLocal5430, 8, !dbg !1922
  %cusan_dynOff5432 = add i64 %cusan_dynOff5431, 41, !dbg !1922
  %cusan_ptrEpoch5433 = lshr i64 %cusan_ptrInt5425, 54, !dbg !1922
  %cusan_ptrEpochCast5434 = trunc i64 %cusan_ptrEpoch5433 to i8, !dbg !1922
  %cusan_isEpochInvalid5435 = icmp ugt i8 %cusan_ptrEpochCast5434, %cusan_epochRem, !dbg !1922
  %cusan_isLocali15436 = trunc i64 %cusan_isLocal5430 to i1, !dbg !1922
  %cusan_isEpochInvalidOrPtr5437 = and i1 %cusan_isEpochInvalid5435, %cusan_isLocali15436, !dbg !1922
  %cusan_tagPart5438 = lshr i64 %cusan_ptrInt5425, %cusan_dynOff5432, !dbg !1922
  %cusan_tag5439 = and i64 %cusan_tagPart5438, 63, !dbg !1922
  %cusan_alignMask5440 = shl i64 8, %cusan_tag5439, !dbg !1922
  %cusan_alignMask5441 = sub i64 %cusan_alignMask5440, 1, !dbg !1922
  %cusan_alignMask5442 = xor i64 %cusan_alignMask5441, -1, !dbg !1922
  %cusan_alignedPtrInt5443 = and i64 %cusan_rawPtrInt5427, %cusan_alignMask5442, !dbg !1922
  %cusan_alignedPtr5444 = inttoptr i64 %cusan_alignedPtrInt5443 to ptr, !dbg !1922
  %cusan_exactSize5445 = load i64, ptr %cusan_alignedPtr5444, align 8, !dbg !1922
  %cusan_bound5446 = add i64 %cusan_rawPtrInt5427, 8, !dbg !1922
  %cusan_sizeBound5447 = add i64 %cusan_alignedPtrInt5443, %cusan_exactSize5445, !dbg !1922
  %cusan_isInvalid5448 = icmp ugt i64 %cusan_bound5446, %cusan_sizeBound5447, !dbg !1922
  %cusan_accessOff5449 = sub i64 %cusan_rawPtrInt5427, %cusan_alignedPtrInt5443, !dbg !1922
  %cusan_isInvalidLeft5450 = icmp slt i64 %cusan_accessOff5449, 8, !dbg !1922
  %cusan_isInvalid5451 = or i1 %cusan_isInvalid5448, %cusan_isInvalidLeft5450, !dbg !1922
  %cusan_isInvalidFinal5452 = or i1 %cusan_isInvalid5451, %cusan_isInvalidPtr5426, !dbg !1922
  %cusan_isInvalidOrEpoch5453 = or i1 %cusan_isInvalidFinal5452, %cusan_isEpochInvalidOrPtr5437, !dbg !1922
  br i1 %cusan_isInvalidOrEpoch5453, label %cusan_warn5454, label %mem.cont5455, !dbg !1922, !prof !1618

mem.cont5455:                                     ; preds = %cusan_warn5454, %mem.cont5424
  %489 = load ptr, ptr %cusan_rawPtr5428, align 8, !dbg !1922, !origUse0 !1664, !cusan_instrumented !1604
  %cusan_ptrInt5456 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1923
  %cusan_isInvalidPtr5457 = icmp uge i64 %cusan_ptrInt5456, -9223372036854775808, !dbg !1923
  %cusan_rawPtrInt5458 = and i64 %cusan_ptrInt5456, -1152640029630136321, !dbg !1923
  %cusan_rawPtr5459 = inttoptr i64 %cusan_rawPtrInt5458 to ptr, !dbg !1923
  %cusan_isLocalShifted5460 = lshr i64 %cusan_ptrInt5456, 48, !dbg !1923
  %cusan_isLocal5461 = and i64 %cusan_isLocalShifted5460, 1, !dbg !1923
  %cusan_dynOff5462 = mul i64 %cusan_isLocal5461, 8, !dbg !1923
  %cusan_dynOff5463 = add i64 %cusan_dynOff5462, 41, !dbg !1923
  %cusan_ptrEpoch5464 = lshr i64 %cusan_ptrInt5456, 54, !dbg !1923
  %cusan_ptrEpochCast5465 = trunc i64 %cusan_ptrEpoch5464 to i8, !dbg !1923
  %cusan_isEpochInvalid5466 = icmp ugt i8 %cusan_ptrEpochCast5465, %cusan_epochRem, !dbg !1923
  %cusan_isLocali15467 = trunc i64 %cusan_isLocal5461 to i1, !dbg !1923
  %cusan_isEpochInvalidOrPtr5468 = and i1 %cusan_isEpochInvalid5466, %cusan_isLocali15467, !dbg !1923
  %cusan_tagPart5469 = lshr i64 %cusan_ptrInt5456, %cusan_dynOff5463, !dbg !1923
  %cusan_tag5470 = and i64 %cusan_tagPart5469, 63, !dbg !1923
  %cusan_alignMask5471 = shl i64 8, %cusan_tag5470, !dbg !1923
  %cusan_alignMask5472 = sub i64 %cusan_alignMask5471, 1, !dbg !1923
  %cusan_alignMask5473 = xor i64 %cusan_alignMask5472, -1, !dbg !1923
  %cusan_alignedPtrInt5474 = and i64 %cusan_rawPtrInt5458, %cusan_alignMask5473, !dbg !1923
  %cusan_alignedPtr5475 = inttoptr i64 %cusan_alignedPtrInt5474 to ptr, !dbg !1923
  %cusan_exactSize5476 = load i64, ptr %cusan_alignedPtr5475, align 8, !dbg !1923
  %cusan_bound5477 = add i64 %cusan_rawPtrInt5458, 4, !dbg !1923
  %cusan_sizeBound5478 = add i64 %cusan_alignedPtrInt5474, %cusan_exactSize5476, !dbg !1923
  %cusan_isInvalid5479 = icmp ugt i64 %cusan_bound5477, %cusan_sizeBound5478, !dbg !1923
  %cusan_accessOff5480 = sub i64 %cusan_rawPtrInt5458, %cusan_alignedPtrInt5474, !dbg !1923
  %cusan_isInvalidLeft5481 = icmp slt i64 %cusan_accessOff5480, 8, !dbg !1923
  %cusan_isInvalid5482 = or i1 %cusan_isInvalid5479, %cusan_isInvalidLeft5481, !dbg !1923
  %cusan_isInvalidFinal5483 = or i1 %cusan_isInvalid5482, %cusan_isInvalidPtr5457, !dbg !1923
  %cusan_isInvalidOrEpoch5484 = or i1 %cusan_isInvalidFinal5483, %cusan_isEpochInvalidOrPtr5468, !dbg !1923
  br i1 %cusan_isInvalidOrEpoch5484, label %cusan_warn5485, label %mem.cont5486, !dbg !1923, !prof !1618

mem.cont5486:                                     ; preds = %cusan_warn5485, %mem.cont5455
  %490 = load i32, ptr %cusan_rawPtr5459, align 4, !dbg !1923, !origUse0 !1687, !cusan_instrumented !1604
  %491 = sext i32 %490 to i64, !dbg !1922
  %492 = getelementptr inbounds double, ptr %489, i64 %491, !dbg !1922
  %cusan_origPtrInt685 = ptrtoint ptr %489 to i64, !dbg !1922
  %cusan_gepPtrInt686 = ptrtoint ptr %492 to i64, !dbg !1922
  %cusan_isLocalShifted687 = lshr i64 %cusan_origPtrInt685, 48, !dbg !1922
  %cusan_isLocal688 = and i64 %cusan_isLocalShifted687, 1, !dbg !1922
  %cusan_dynOff689 = mul i64 %cusan_isLocal688, 8, !dbg !1922
  %cusan_dynOff690 = add i64 %cusan_dynOff689, 41, !dbg !1922
  %cusan_tagPart691 = lshr i64 %cusan_origPtrInt685, %cusan_dynOff690, !dbg !1922
  %cusan_tag692 = and i64 %cusan_tagPart691, 63, !dbg !1922
  %cusan_shiftBaseSize693 = add i64 %cusan_tag692, 3, !dbg !1922
  %cusan_leastBits694 = xor i64 %cusan_origPtrInt685, %cusan_gepPtrInt686, !dbg !1922
  %cusan_isInvalid695 = lshr i64 %cusan_leastBits694, %cusan_shiftBaseSize693, !dbg !1922
  %cusan_isInvalidCmp696 = icmp ugt i64 %cusan_isInvalid695, 0, !dbg !1922
  %cusan_isInvalidZExt697 = zext i1 %cusan_isInvalidCmp696 to i64, !dbg !1922
  %cusan_isInvalidShifted698 = shl i64 %cusan_isInvalidZExt697, 63, !dbg !1922
  %cusan_newGEPInt699 = or i64 %cusan_gepPtrInt686, %cusan_isInvalidShifted698, !dbg !1922
  %cusan_newGEP700 = inttoptr i64 %cusan_newGEPInt699 to ptr, !dbg !1922
  %cusan_ptrInt5487 = ptrtoint ptr %cusan_newGEP700 to i64, !dbg !1922
  %cusan_isInvalidPtr5488 = icmp uge i64 %cusan_ptrInt5487, -9223372036854775808, !dbg !1922
  %cusan_rawPtrInt5489 = and i64 %cusan_ptrInt5487, -1152640029630136321, !dbg !1922
  %cusan_rawPtr5490 = inttoptr i64 %cusan_rawPtrInt5489 to ptr, !dbg !1922
  %cusan_isLocalShifted5491 = lshr i64 %cusan_ptrInt5487, 48, !dbg !1922
  %cusan_isLocal5492 = and i64 %cusan_isLocalShifted5491, 1, !dbg !1922
  %cusan_dynOff5493 = mul i64 %cusan_isLocal5492, 8, !dbg !1922
  %cusan_dynOff5494 = add i64 %cusan_dynOff5493, 41, !dbg !1922
  %cusan_ptrEpoch5495 = lshr i64 %cusan_ptrInt5487, 54, !dbg !1922
  %cusan_ptrEpochCast5496 = trunc i64 %cusan_ptrEpoch5495 to i8, !dbg !1922
  %cusan_isEpochInvalid5497 = icmp ugt i8 %cusan_ptrEpochCast5496, %cusan_epochRem, !dbg !1922
  %cusan_isLocali15498 = trunc i64 %cusan_isLocal5492 to i1, !dbg !1922
  %cusan_isEpochInvalidOrPtr5499 = and i1 %cusan_isEpochInvalid5497, %cusan_isLocali15498, !dbg !1922
  %cusan_tagPart5500 = lshr i64 %cusan_ptrInt5487, %cusan_dynOff5494, !dbg !1922
  %cusan_tag5501 = and i64 %cusan_tagPart5500, 63, !dbg !1922
  %cusan_alignMask5502 = shl i64 8, %cusan_tag5501, !dbg !1922
  %cusan_alignMask5503 = sub i64 %cusan_alignMask5502, 1, !dbg !1922
  %cusan_alignMask5504 = xor i64 %cusan_alignMask5503, -1, !dbg !1922
  %cusan_alignedPtrInt5505 = and i64 %cusan_rawPtrInt5489, %cusan_alignMask5504, !dbg !1922
  %cusan_alignedPtr5506 = inttoptr i64 %cusan_alignedPtrInt5505 to ptr, !dbg !1922
  %cusan_exactSize5507 = load i64, ptr %cusan_alignedPtr5506, align 8, !dbg !1922
  %cusan_bound5508 = add i64 %cusan_rawPtrInt5489, 8, !dbg !1922
  %cusan_sizeBound5509 = add i64 %cusan_alignedPtrInt5505, %cusan_exactSize5507, !dbg !1922
  %cusan_isInvalid5510 = icmp ugt i64 %cusan_bound5508, %cusan_sizeBound5509, !dbg !1922
  %cusan_accessOff5511 = sub i64 %cusan_rawPtrInt5489, %cusan_alignedPtrInt5505, !dbg !1922
  %cusan_isInvalidLeft5512 = icmp slt i64 %cusan_accessOff5511, 8, !dbg !1922
  %cusan_isInvalid5513 = or i1 %cusan_isInvalid5510, %cusan_isInvalidLeft5512, !dbg !1922
  %cusan_isInvalidFinal5514 = or i1 %cusan_isInvalid5513, %cusan_isInvalidPtr5488, !dbg !1922
  %cusan_isInvalidOrEpoch5515 = or i1 %cusan_isInvalidFinal5514, %cusan_isEpochInvalidOrPtr5499, !dbg !1922
  br i1 %cusan_isInvalidOrEpoch5515, label %cusan_warn5516, label %mem.cont5517, !dbg !1922, !prof !1618

mem.cont5517:                                     ; preds = %cusan_warn5516, %mem.cont5486
  %493 = load double, ptr %cusan_rawPtr5490, align 8, !dbg !1922, !cusan_instrumented !1604
  %494 = fmul contract double %488, %493, !dbg !1924
  %cusan_ptrInt5518 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr189 to i64, !dbg !1925
  %cusan_isInvalidPtr5519 = icmp uge i64 %cusan_ptrInt5518, -9223372036854775808, !dbg !1925
  %cusan_rawPtrInt5520 = and i64 %cusan_ptrInt5518, -1152640029630136321, !dbg !1925
  %cusan_rawPtr5521 = inttoptr i64 %cusan_rawPtrInt5520 to ptr, !dbg !1925
  %cusan_isLocalShifted5522 = lshr i64 %cusan_ptrInt5518, 48, !dbg !1925
  %cusan_isLocal5523 = and i64 %cusan_isLocalShifted5522, 1, !dbg !1925
  %cusan_dynOff5524 = mul i64 %cusan_isLocal5523, 8, !dbg !1925
  %cusan_dynOff5525 = add i64 %cusan_dynOff5524, 41, !dbg !1925
  %cusan_ptrEpoch5526 = lshr i64 %cusan_ptrInt5518, 54, !dbg !1925
  %cusan_ptrEpochCast5527 = trunc i64 %cusan_ptrEpoch5526 to i8, !dbg !1925
  %cusan_isEpochInvalid5528 = icmp ugt i8 %cusan_ptrEpochCast5527, %cusan_epochRem, !dbg !1925
  %cusan_isLocali15529 = trunc i64 %cusan_isLocal5523 to i1, !dbg !1925
  %cusan_isEpochInvalidOrPtr5530 = and i1 %cusan_isEpochInvalid5528, %cusan_isLocali15529, !dbg !1925
  %cusan_tagPart5531 = lshr i64 %cusan_ptrInt5518, %cusan_dynOff5525, !dbg !1925
  %cusan_tag5532 = and i64 %cusan_tagPart5531, 63, !dbg !1925
  %cusan_alignMask5533 = shl i64 8, %cusan_tag5532, !dbg !1925
  %cusan_alignMask5534 = sub i64 %cusan_alignMask5533, 1, !dbg !1925
  %cusan_alignMask5535 = xor i64 %cusan_alignMask5534, -1, !dbg !1925
  %cusan_alignedPtrInt5536 = and i64 %cusan_rawPtrInt5520, %cusan_alignMask5535, !dbg !1925
  %cusan_alignedPtr5537 = inttoptr i64 %cusan_alignedPtrInt5536 to ptr, !dbg !1925
  %cusan_exactSize5538 = load i64, ptr %cusan_alignedPtr5537, align 8, !dbg !1925
  %cusan_bound5539 = add i64 %cusan_rawPtrInt5520, 8, !dbg !1925
  %cusan_sizeBound5540 = add i64 %cusan_alignedPtrInt5536, %cusan_exactSize5538, !dbg !1925
  %cusan_isInvalid5541 = icmp ugt i64 %cusan_bound5539, %cusan_sizeBound5540, !dbg !1925
  %cusan_accessOff5542 = sub i64 %cusan_rawPtrInt5520, %cusan_alignedPtrInt5536, !dbg !1925
  %cusan_isInvalidLeft5543 = icmp slt i64 %cusan_accessOff5542, 8, !dbg !1925
  %cusan_isInvalid5544 = or i1 %cusan_isInvalid5541, %cusan_isInvalidLeft5543, !dbg !1925
  %cusan_isInvalidFinal5545 = or i1 %cusan_isInvalid5544, %cusan_isInvalidPtr5519, !dbg !1925
  %cusan_isInvalidOrEpoch5546 = or i1 %cusan_isInvalidFinal5545, %cusan_isEpochInvalidOrPtr5530, !dbg !1925
  br i1 %cusan_isInvalidOrEpoch5546, label %cusan_warn5547, label %mem.cont5548, !dbg !1925, !prof !1618

mem.cont5548:                                     ; preds = %cusan_warn5547, %mem.cont5517
  %495 = load double, ptr %cusan_rawPtr5521, align 8, !dbg !1925, !origUse0 !1719, !cusan_instrumented !1604
  %496 = fadd contract double %494, %495, !dbg !1926
  %cusan_ptrInt5549 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr93 to i64, !dbg !1927
  %cusan_isInvalidPtr5550 = icmp uge i64 %cusan_ptrInt5549, -9223372036854775808, !dbg !1927
  %cusan_rawPtrInt5551 = and i64 %cusan_ptrInt5549, -1152640029630136321, !dbg !1927
  %cusan_rawPtr5552 = inttoptr i64 %cusan_rawPtrInt5551 to ptr, !dbg !1927
  %cusan_isLocalShifted5553 = lshr i64 %cusan_ptrInt5549, 48, !dbg !1927
  %cusan_isLocal5554 = and i64 %cusan_isLocalShifted5553, 1, !dbg !1927
  %cusan_dynOff5555 = mul i64 %cusan_isLocal5554, 8, !dbg !1927
  %cusan_dynOff5556 = add i64 %cusan_dynOff5555, 41, !dbg !1927
  %cusan_ptrEpoch5557 = lshr i64 %cusan_ptrInt5549, 54, !dbg !1927
  %cusan_ptrEpochCast5558 = trunc i64 %cusan_ptrEpoch5557 to i8, !dbg !1927
  %cusan_isEpochInvalid5559 = icmp ugt i8 %cusan_ptrEpochCast5558, %cusan_epochRem, !dbg !1927
  %cusan_isLocali15560 = trunc i64 %cusan_isLocal5554 to i1, !dbg !1927
  %cusan_isEpochInvalidOrPtr5561 = and i1 %cusan_isEpochInvalid5559, %cusan_isLocali15560, !dbg !1927
  %cusan_tagPart5562 = lshr i64 %cusan_ptrInt5549, %cusan_dynOff5556, !dbg !1927
  %cusan_tag5563 = and i64 %cusan_tagPart5562, 63, !dbg !1927
  %cusan_alignMask5564 = shl i64 8, %cusan_tag5563, !dbg !1927
  %cusan_alignMask5565 = sub i64 %cusan_alignMask5564, 1, !dbg !1927
  %cusan_alignMask5566 = xor i64 %cusan_alignMask5565, -1, !dbg !1927
  %cusan_alignedPtrInt5567 = and i64 %cusan_rawPtrInt5551, %cusan_alignMask5566, !dbg !1927
  %cusan_alignedPtr5568 = inttoptr i64 %cusan_alignedPtrInt5567 to ptr, !dbg !1927
  %cusan_exactSize5569 = load i64, ptr %cusan_alignedPtr5568, align 8, !dbg !1927
  %cusan_bound5570 = add i64 %cusan_rawPtrInt5551, 8, !dbg !1927
  %cusan_sizeBound5571 = add i64 %cusan_alignedPtrInt5567, %cusan_exactSize5569, !dbg !1927
  %cusan_isInvalid5572 = icmp ugt i64 %cusan_bound5570, %cusan_sizeBound5571, !dbg !1927
  %cusan_accessOff5573 = sub i64 %cusan_rawPtrInt5551, %cusan_alignedPtrInt5567, !dbg !1927
  %cusan_isInvalidLeft5574 = icmp slt i64 %cusan_accessOff5573, 8, !dbg !1927
  %cusan_isInvalid5575 = or i1 %cusan_isInvalid5572, %cusan_isInvalidLeft5574, !dbg !1927
  %cusan_isInvalidFinal5576 = or i1 %cusan_isInvalid5575, %cusan_isInvalidPtr5550, !dbg !1927
  %cusan_isInvalidOrEpoch5577 = or i1 %cusan_isInvalidFinal5576, %cusan_isEpochInvalidOrPtr5561, !dbg !1927
  br i1 %cusan_isInvalidOrEpoch5577, label %cusan_warn5578, label %mem.cont5579, !dbg !1927, !prof !1618

mem.cont5579:                                     ; preds = %cusan_warn5578, %mem.cont5548
  %497 = load ptr, ptr %cusan_rawPtr5552, align 8, !dbg !1927, !origUse0 !1670, !cusan_instrumented !1604
  %cusan_ptrInt5580 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1928
  %cusan_isInvalidPtr5581 = icmp uge i64 %cusan_ptrInt5580, -9223372036854775808, !dbg !1928
  %cusan_rawPtrInt5582 = and i64 %cusan_ptrInt5580, -1152640029630136321, !dbg !1928
  %cusan_rawPtr5583 = inttoptr i64 %cusan_rawPtrInt5582 to ptr, !dbg !1928
  %cusan_isLocalShifted5584 = lshr i64 %cusan_ptrInt5580, 48, !dbg !1928
  %cusan_isLocal5585 = and i64 %cusan_isLocalShifted5584, 1, !dbg !1928
  %cusan_dynOff5586 = mul i64 %cusan_isLocal5585, 8, !dbg !1928
  %cusan_dynOff5587 = add i64 %cusan_dynOff5586, 41, !dbg !1928
  %cusan_ptrEpoch5588 = lshr i64 %cusan_ptrInt5580, 54, !dbg !1928
  %cusan_ptrEpochCast5589 = trunc i64 %cusan_ptrEpoch5588 to i8, !dbg !1928
  %cusan_isEpochInvalid5590 = icmp ugt i8 %cusan_ptrEpochCast5589, %cusan_epochRem, !dbg !1928
  %cusan_isLocali15591 = trunc i64 %cusan_isLocal5585 to i1, !dbg !1928
  %cusan_isEpochInvalidOrPtr5592 = and i1 %cusan_isEpochInvalid5590, %cusan_isLocali15591, !dbg !1928
  %cusan_tagPart5593 = lshr i64 %cusan_ptrInt5580, %cusan_dynOff5587, !dbg !1928
  %cusan_tag5594 = and i64 %cusan_tagPart5593, 63, !dbg !1928
  %cusan_alignMask5595 = shl i64 8, %cusan_tag5594, !dbg !1928
  %cusan_alignMask5596 = sub i64 %cusan_alignMask5595, 1, !dbg !1928
  %cusan_alignMask5597 = xor i64 %cusan_alignMask5596, -1, !dbg !1928
  %cusan_alignedPtrInt5598 = and i64 %cusan_rawPtrInt5582, %cusan_alignMask5597, !dbg !1928
  %cusan_alignedPtr5599 = inttoptr i64 %cusan_alignedPtrInt5598 to ptr, !dbg !1928
  %cusan_exactSize5600 = load i64, ptr %cusan_alignedPtr5599, align 8, !dbg !1928
  %cusan_bound5601 = add i64 %cusan_rawPtrInt5582, 4, !dbg !1928
  %cusan_sizeBound5602 = add i64 %cusan_alignedPtrInt5598, %cusan_exactSize5600, !dbg !1928
  %cusan_isInvalid5603 = icmp ugt i64 %cusan_bound5601, %cusan_sizeBound5602, !dbg !1928
  %cusan_accessOff5604 = sub i64 %cusan_rawPtrInt5582, %cusan_alignedPtrInt5598, !dbg !1928
  %cusan_isInvalidLeft5605 = icmp slt i64 %cusan_accessOff5604, 8, !dbg !1928
  %cusan_isInvalid5606 = or i1 %cusan_isInvalid5603, %cusan_isInvalidLeft5605, !dbg !1928
  %cusan_isInvalidFinal5607 = or i1 %cusan_isInvalid5606, %cusan_isInvalidPtr5581, !dbg !1928
  %cusan_isInvalidOrEpoch5608 = or i1 %cusan_isInvalidFinal5607, %cusan_isEpochInvalidOrPtr5592, !dbg !1928
  br i1 %cusan_isInvalidOrEpoch5608, label %cusan_warn5609, label %mem.cont5610, !dbg !1928, !prof !1618

mem.cont5610:                                     ; preds = %cusan_warn5609, %mem.cont5579
  %498 = load i32, ptr %cusan_rawPtr5583, align 4, !dbg !1928, !origUse0 !1687, !cusan_instrumented !1604
  %499 = sext i32 %498 to i64, !dbg !1927
  %500 = getelementptr inbounds double, ptr %497, i64 %499, !dbg !1927
  %cusan_origPtrInt701 = ptrtoint ptr %497 to i64, !dbg !1927
  %cusan_gepPtrInt702 = ptrtoint ptr %500 to i64, !dbg !1927
  %cusan_isLocalShifted703 = lshr i64 %cusan_origPtrInt701, 48, !dbg !1927
  %cusan_isLocal704 = and i64 %cusan_isLocalShifted703, 1, !dbg !1927
  %cusan_dynOff705 = mul i64 %cusan_isLocal704, 8, !dbg !1927
  %cusan_dynOff706 = add i64 %cusan_dynOff705, 41, !dbg !1927
  %cusan_tagPart707 = lshr i64 %cusan_origPtrInt701, %cusan_dynOff706, !dbg !1927
  %cusan_tag708 = and i64 %cusan_tagPart707, 63, !dbg !1927
  %cusan_shiftBaseSize709 = add i64 %cusan_tag708, 3, !dbg !1927
  %cusan_leastBits710 = xor i64 %cusan_origPtrInt701, %cusan_gepPtrInt702, !dbg !1927
  %cusan_isInvalid711 = lshr i64 %cusan_leastBits710, %cusan_shiftBaseSize709, !dbg !1927
  %cusan_isInvalidCmp712 = icmp ugt i64 %cusan_isInvalid711, 0, !dbg !1927
  %cusan_isInvalidZExt713 = zext i1 %cusan_isInvalidCmp712 to i64, !dbg !1927
  %cusan_isInvalidShifted714 = shl i64 %cusan_isInvalidZExt713, 63, !dbg !1927
  %cusan_newGEPInt715 = or i64 %cusan_gepPtrInt702, %cusan_isInvalidShifted714, !dbg !1927
  %cusan_newGEP716 = inttoptr i64 %cusan_newGEPInt715 to ptr, !dbg !1927
  %cusan_ptrInt5611 = ptrtoint ptr %cusan_newGEP716 to i64, !dbg !1927
  %cusan_isInvalidPtr5612 = icmp uge i64 %cusan_ptrInt5611, -9223372036854775808, !dbg !1927
  %cusan_rawPtrInt5613 = and i64 %cusan_ptrInt5611, -1152640029630136321, !dbg !1927
  %cusan_rawPtr5614 = inttoptr i64 %cusan_rawPtrInt5613 to ptr, !dbg !1927
  %cusan_isLocalShifted5615 = lshr i64 %cusan_ptrInt5611, 48, !dbg !1927
  %cusan_isLocal5616 = and i64 %cusan_isLocalShifted5615, 1, !dbg !1927
  %cusan_dynOff5617 = mul i64 %cusan_isLocal5616, 8, !dbg !1927
  %cusan_dynOff5618 = add i64 %cusan_dynOff5617, 41, !dbg !1927
  %cusan_ptrEpoch5619 = lshr i64 %cusan_ptrInt5611, 54, !dbg !1927
  %cusan_ptrEpochCast5620 = trunc i64 %cusan_ptrEpoch5619 to i8, !dbg !1927
  %cusan_isEpochInvalid5621 = icmp ugt i8 %cusan_ptrEpochCast5620, %cusan_epochRem, !dbg !1927
  %cusan_isLocali15622 = trunc i64 %cusan_isLocal5616 to i1, !dbg !1927
  %cusan_isEpochInvalidOrPtr5623 = and i1 %cusan_isEpochInvalid5621, %cusan_isLocali15622, !dbg !1927
  %cusan_tagPart5624 = lshr i64 %cusan_ptrInt5611, %cusan_dynOff5618, !dbg !1927
  %cusan_tag5625 = and i64 %cusan_tagPart5624, 63, !dbg !1927
  %cusan_alignMask5626 = shl i64 8, %cusan_tag5625, !dbg !1927
  %cusan_alignMask5627 = sub i64 %cusan_alignMask5626, 1, !dbg !1927
  %cusan_alignMask5628 = xor i64 %cusan_alignMask5627, -1, !dbg !1927
  %cusan_alignedPtrInt5629 = and i64 %cusan_rawPtrInt5613, %cusan_alignMask5628, !dbg !1927
  %cusan_alignedPtr5630 = inttoptr i64 %cusan_alignedPtrInt5629 to ptr, !dbg !1927
  %cusan_exactSize5631 = load i64, ptr %cusan_alignedPtr5630, align 8, !dbg !1927
  %cusan_bound5632 = add i64 %cusan_rawPtrInt5613, 8, !dbg !1927
  %cusan_sizeBound5633 = add i64 %cusan_alignedPtrInt5629, %cusan_exactSize5631, !dbg !1927
  %cusan_isInvalid5634 = icmp ugt i64 %cusan_bound5632, %cusan_sizeBound5633, !dbg !1927
  %cusan_accessOff5635 = sub i64 %cusan_rawPtrInt5613, %cusan_alignedPtrInt5629, !dbg !1927
  %cusan_isInvalidLeft5636 = icmp slt i64 %cusan_accessOff5635, 8, !dbg !1927
  %cusan_isInvalid5637 = or i1 %cusan_isInvalid5634, %cusan_isInvalidLeft5636, !dbg !1927
  %cusan_isInvalidFinal5638 = or i1 %cusan_isInvalid5637, %cusan_isInvalidPtr5612, !dbg !1927
  %cusan_isInvalidOrEpoch5639 = or i1 %cusan_isInvalidFinal5638, %cusan_isEpochInvalidOrPtr5623, !dbg !1927
  br i1 %cusan_isInvalidOrEpoch5639, label %cusan_warn5640, label %mem.cont5641, !dbg !1927, !prof !1618

mem.cont5641:                                     ; preds = %cusan_warn5640, %mem.cont5610
  %501 = load double, ptr %cusan_rawPtr5614, align 8, !dbg !1927, !cusan_instrumented !1604
  %502 = fadd contract double %496, %501, !dbg !1929
  %503 = call contract noundef double @_Z12hard_sigmoidd(double noundef %502) #8, !dbg !1930
  %cusan_ptrInt5642 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr147 to i64, !dbg !1931
  %cusan_isInvalidPtr5643 = icmp uge i64 %cusan_ptrInt5642, -9223372036854775808, !dbg !1931
  %cusan_rawPtrInt5644 = and i64 %cusan_ptrInt5642, -1152640029630136321, !dbg !1931
  %cusan_rawPtr5645 = inttoptr i64 %cusan_rawPtrInt5644 to ptr, !dbg !1931
  %cusan_isLocalShifted5646 = lshr i64 %cusan_ptrInt5642, 48, !dbg !1931
  %cusan_isLocal5647 = and i64 %cusan_isLocalShifted5646, 1, !dbg !1931
  %cusan_dynOff5648 = mul i64 %cusan_isLocal5647, 8, !dbg !1931
  %cusan_dynOff5649 = add i64 %cusan_dynOff5648, 41, !dbg !1931
  %cusan_ptrEpoch5650 = lshr i64 %cusan_ptrInt5642, 54, !dbg !1931
  %cusan_ptrEpochCast5651 = trunc i64 %cusan_ptrEpoch5650 to i8, !dbg !1931
  %cusan_isEpochInvalid5652 = icmp ugt i8 %cusan_ptrEpochCast5651, %cusan_epochRem, !dbg !1931
  %cusan_isLocali15653 = trunc i64 %cusan_isLocal5647 to i1, !dbg !1931
  %cusan_isEpochInvalidOrPtr5654 = and i1 %cusan_isEpochInvalid5652, %cusan_isLocali15653, !dbg !1931
  %cusan_tagPart5655 = lshr i64 %cusan_ptrInt5642, %cusan_dynOff5649, !dbg !1931
  %cusan_tag5656 = and i64 %cusan_tagPart5655, 63, !dbg !1931
  %cusan_alignMask5657 = shl i64 8, %cusan_tag5656, !dbg !1931
  %cusan_alignMask5658 = sub i64 %cusan_alignMask5657, 1, !dbg !1931
  %cusan_alignMask5659 = xor i64 %cusan_alignMask5658, -1, !dbg !1931
  %cusan_alignedPtrInt5660 = and i64 %cusan_rawPtrInt5644, %cusan_alignMask5659, !dbg !1931
  %cusan_alignedPtr5661 = inttoptr i64 %cusan_alignedPtrInt5660 to ptr, !dbg !1931
  %cusan_exactSize5662 = load i64, ptr %cusan_alignedPtr5661, align 8, !dbg !1931
  %cusan_bound5663 = add i64 %cusan_rawPtrInt5644, 8, !dbg !1931
  %cusan_sizeBound5664 = add i64 %cusan_alignedPtrInt5660, %cusan_exactSize5662, !dbg !1931
  %cusan_isInvalid5665 = icmp ugt i64 %cusan_bound5663, %cusan_sizeBound5664, !dbg !1931
  %cusan_accessOff5666 = sub i64 %cusan_rawPtrInt5644, %cusan_alignedPtrInt5660, !dbg !1931
  %cusan_isInvalidLeft5667 = icmp slt i64 %cusan_accessOff5666, 8, !dbg !1931
  %cusan_isInvalid5668 = or i1 %cusan_isInvalid5665, %cusan_isInvalidLeft5667, !dbg !1931
  %cusan_isInvalidFinal5669 = or i1 %cusan_isInvalid5668, %cusan_isInvalidPtr5643, !dbg !1931
  %cusan_isInvalidOrEpoch5670 = or i1 %cusan_isInvalidFinal5669, %cusan_isEpochInvalidOrPtr5654, !dbg !1931
  br i1 %cusan_isInvalidOrEpoch5670, label %cusan_warn5671, label %mem.cont5672, !dbg !1931, !prof !1618

mem.cont5672:                                     ; preds = %cusan_warn5671, %mem.cont5641
  store double %503, ptr %cusan_rawPtr5645, align 8, !dbg !1931, !origUse1 !1770, !cusan_instrumented !1604
  %cusan_ptrInt5673 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr129 to i64, !dbg !1932
  %cusan_isInvalidPtr5674 = icmp uge i64 %cusan_ptrInt5673, -9223372036854775808, !dbg !1932
  %cusan_rawPtrInt5675 = and i64 %cusan_ptrInt5673, -1152640029630136321, !dbg !1932
  %cusan_rawPtr5676 = inttoptr i64 %cusan_rawPtrInt5675 to ptr, !dbg !1932
  %cusan_isLocalShifted5677 = lshr i64 %cusan_ptrInt5673, 48, !dbg !1932
  %cusan_isLocal5678 = and i64 %cusan_isLocalShifted5677, 1, !dbg !1932
  %cusan_dynOff5679 = mul i64 %cusan_isLocal5678, 8, !dbg !1932
  %cusan_dynOff5680 = add i64 %cusan_dynOff5679, 41, !dbg !1932
  %cusan_ptrEpoch5681 = lshr i64 %cusan_ptrInt5673, 54, !dbg !1932
  %cusan_ptrEpochCast5682 = trunc i64 %cusan_ptrEpoch5681 to i8, !dbg !1932
  %cusan_isEpochInvalid5683 = icmp ugt i8 %cusan_ptrEpochCast5682, %cusan_epochRem, !dbg !1932
  %cusan_isLocali15684 = trunc i64 %cusan_isLocal5678 to i1, !dbg !1932
  %cusan_isEpochInvalidOrPtr5685 = and i1 %cusan_isEpochInvalid5683, %cusan_isLocali15684, !dbg !1932
  %cusan_tagPart5686 = lshr i64 %cusan_ptrInt5673, %cusan_dynOff5680, !dbg !1932
  %cusan_tag5687 = and i64 %cusan_tagPart5686, 63, !dbg !1932
  %cusan_alignMask5688 = shl i64 8, %cusan_tag5687, !dbg !1932
  %cusan_alignMask5689 = sub i64 %cusan_alignMask5688, 1, !dbg !1932
  %cusan_alignMask5690 = xor i64 %cusan_alignMask5689, -1, !dbg !1932
  %cusan_alignedPtrInt5691 = and i64 %cusan_rawPtrInt5675, %cusan_alignMask5690, !dbg !1932
  %cusan_alignedPtr5692 = inttoptr i64 %cusan_alignedPtrInt5691 to ptr, !dbg !1932
  %cusan_exactSize5693 = load i64, ptr %cusan_alignedPtr5692, align 8, !dbg !1932
  %cusan_bound5694 = add i64 %cusan_rawPtrInt5675, 8, !dbg !1932
  %cusan_sizeBound5695 = add i64 %cusan_alignedPtrInt5691, %cusan_exactSize5693, !dbg !1932
  %cusan_isInvalid5696 = icmp ugt i64 %cusan_bound5694, %cusan_sizeBound5695, !dbg !1932
  %cusan_accessOff5697 = sub i64 %cusan_rawPtrInt5675, %cusan_alignedPtrInt5691, !dbg !1932
  %cusan_isInvalidLeft5698 = icmp slt i64 %cusan_accessOff5697, 8, !dbg !1932
  %cusan_isInvalid5699 = or i1 %cusan_isInvalid5696, %cusan_isInvalidLeft5698, !dbg !1932
  %cusan_isInvalidFinal5700 = or i1 %cusan_isInvalid5699, %cusan_isInvalidPtr5674, !dbg !1932
  %cusan_isInvalidOrEpoch5701 = or i1 %cusan_isInvalidFinal5700, %cusan_isEpochInvalidOrPtr5685, !dbg !1932
  br i1 %cusan_isInvalidOrEpoch5701, label %cusan_warn5702, label %mem.cont5703, !dbg !1932, !prof !1618

mem.cont5703:                                     ; preds = %cusan_warn5702, %mem.cont5672
  %504 = load double, ptr %cusan_rawPtr5676, align 8, !dbg !1932, !origUse0 !1740, !cusan_instrumented !1604
  %cusan_ptrInt5704 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr135 to i64, !dbg !1933
  %cusan_isInvalidPtr5705 = icmp uge i64 %cusan_ptrInt5704, -9223372036854775808, !dbg !1933
  %cusan_rawPtrInt5706 = and i64 %cusan_ptrInt5704, -1152640029630136321, !dbg !1933
  %cusan_rawPtr5707 = inttoptr i64 %cusan_rawPtrInt5706 to ptr, !dbg !1933
  %cusan_isLocalShifted5708 = lshr i64 %cusan_ptrInt5704, 48, !dbg !1933
  %cusan_isLocal5709 = and i64 %cusan_isLocalShifted5708, 1, !dbg !1933
  %cusan_dynOff5710 = mul i64 %cusan_isLocal5709, 8, !dbg !1933
  %cusan_dynOff5711 = add i64 %cusan_dynOff5710, 41, !dbg !1933
  %cusan_ptrEpoch5712 = lshr i64 %cusan_ptrInt5704, 54, !dbg !1933
  %cusan_ptrEpochCast5713 = trunc i64 %cusan_ptrEpoch5712 to i8, !dbg !1933
  %cusan_isEpochInvalid5714 = icmp ugt i8 %cusan_ptrEpochCast5713, %cusan_epochRem, !dbg !1933
  %cusan_isLocali15715 = trunc i64 %cusan_isLocal5709 to i1, !dbg !1933
  %cusan_isEpochInvalidOrPtr5716 = and i1 %cusan_isEpochInvalid5714, %cusan_isLocali15715, !dbg !1933
  %cusan_tagPart5717 = lshr i64 %cusan_ptrInt5704, %cusan_dynOff5711, !dbg !1933
  %cusan_tag5718 = and i64 %cusan_tagPart5717, 63, !dbg !1933
  %cusan_alignMask5719 = shl i64 8, %cusan_tag5718, !dbg !1933
  %cusan_alignMask5720 = sub i64 %cusan_alignMask5719, 1, !dbg !1933
  %cusan_alignMask5721 = xor i64 %cusan_alignMask5720, -1, !dbg !1933
  %cusan_alignedPtrInt5722 = and i64 %cusan_rawPtrInt5706, %cusan_alignMask5721, !dbg !1933
  %cusan_alignedPtr5723 = inttoptr i64 %cusan_alignedPtrInt5722 to ptr, !dbg !1933
  %cusan_exactSize5724 = load i64, ptr %cusan_alignedPtr5723, align 8, !dbg !1933
  %cusan_bound5725 = add i64 %cusan_rawPtrInt5706, 8, !dbg !1933
  %cusan_sizeBound5726 = add i64 %cusan_alignedPtrInt5722, %cusan_exactSize5724, !dbg !1933
  %cusan_isInvalid5727 = icmp ugt i64 %cusan_bound5725, %cusan_sizeBound5726, !dbg !1933
  %cusan_accessOff5728 = sub i64 %cusan_rawPtrInt5706, %cusan_alignedPtrInt5722, !dbg !1933
  %cusan_isInvalidLeft5729 = icmp slt i64 %cusan_accessOff5728, 8, !dbg !1933
  %cusan_isInvalid5730 = or i1 %cusan_isInvalid5727, %cusan_isInvalidLeft5729, !dbg !1933
  %cusan_isInvalidFinal5731 = or i1 %cusan_isInvalid5730, %cusan_isInvalidPtr5705, !dbg !1933
  %cusan_isInvalidOrEpoch5732 = or i1 %cusan_isInvalidFinal5731, %cusan_isEpochInvalidOrPtr5716, !dbg !1933
  br i1 %cusan_isInvalidOrEpoch5732, label %cusan_warn5733, label %mem.cont5734, !dbg !1933, !prof !1618

mem.cont5734:                                     ; preds = %cusan_warn5733, %mem.cont5703
  %505 = load double, ptr %cusan_rawPtr5707, align 8, !dbg !1933, !origUse0 !1750, !cusan_instrumented !1604
  %506 = fmul contract double %504, %505, !dbg !1934
  %cusan_ptrInt5735 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr141 to i64, !dbg !1935
  %cusan_isInvalidPtr5736 = icmp uge i64 %cusan_ptrInt5735, -9223372036854775808, !dbg !1935
  %cusan_rawPtrInt5737 = and i64 %cusan_ptrInt5735, -1152640029630136321, !dbg !1935
  %cusan_rawPtr5738 = inttoptr i64 %cusan_rawPtrInt5737 to ptr, !dbg !1935
  %cusan_isLocalShifted5739 = lshr i64 %cusan_ptrInt5735, 48, !dbg !1935
  %cusan_isLocal5740 = and i64 %cusan_isLocalShifted5739, 1, !dbg !1935
  %cusan_dynOff5741 = mul i64 %cusan_isLocal5740, 8, !dbg !1935
  %cusan_dynOff5742 = add i64 %cusan_dynOff5741, 41, !dbg !1935
  %cusan_ptrEpoch5743 = lshr i64 %cusan_ptrInt5735, 54, !dbg !1935
  %cusan_ptrEpochCast5744 = trunc i64 %cusan_ptrEpoch5743 to i8, !dbg !1935
  %cusan_isEpochInvalid5745 = icmp ugt i8 %cusan_ptrEpochCast5744, %cusan_epochRem, !dbg !1935
  %cusan_isLocali15746 = trunc i64 %cusan_isLocal5740 to i1, !dbg !1935
  %cusan_isEpochInvalidOrPtr5747 = and i1 %cusan_isEpochInvalid5745, %cusan_isLocali15746, !dbg !1935
  %cusan_tagPart5748 = lshr i64 %cusan_ptrInt5735, %cusan_dynOff5742, !dbg !1935
  %cusan_tag5749 = and i64 %cusan_tagPart5748, 63, !dbg !1935
  %cusan_alignMask5750 = shl i64 8, %cusan_tag5749, !dbg !1935
  %cusan_alignMask5751 = sub i64 %cusan_alignMask5750, 1, !dbg !1935
  %cusan_alignMask5752 = xor i64 %cusan_alignMask5751, -1, !dbg !1935
  %cusan_alignedPtrInt5753 = and i64 %cusan_rawPtrInt5737, %cusan_alignMask5752, !dbg !1935
  %cusan_alignedPtr5754 = inttoptr i64 %cusan_alignedPtrInt5753 to ptr, !dbg !1935
  %cusan_exactSize5755 = load i64, ptr %cusan_alignedPtr5754, align 8, !dbg !1935
  %cusan_bound5756 = add i64 %cusan_rawPtrInt5737, 8, !dbg !1935
  %cusan_sizeBound5757 = add i64 %cusan_alignedPtrInt5753, %cusan_exactSize5755, !dbg !1935
  %cusan_isInvalid5758 = icmp ugt i64 %cusan_bound5756, %cusan_sizeBound5757, !dbg !1935
  %cusan_accessOff5759 = sub i64 %cusan_rawPtrInt5737, %cusan_alignedPtrInt5753, !dbg !1935
  %cusan_isInvalidLeft5760 = icmp slt i64 %cusan_accessOff5759, 8, !dbg !1935
  %cusan_isInvalid5761 = or i1 %cusan_isInvalid5758, %cusan_isInvalidLeft5760, !dbg !1935
  %cusan_isInvalidFinal5762 = or i1 %cusan_isInvalid5761, %cusan_isInvalidPtr5736, !dbg !1935
  %cusan_isInvalidOrEpoch5763 = or i1 %cusan_isInvalidFinal5762, %cusan_isEpochInvalidOrPtr5747, !dbg !1935
  br i1 %cusan_isInvalidOrEpoch5763, label %cusan_warn5764, label %mem.cont5765, !dbg !1935, !prof !1618

mem.cont5765:                                     ; preds = %cusan_warn5764, %mem.cont5734
  %507 = load double, ptr %cusan_rawPtr5738, align 8, !dbg !1935, !origUse0 !1760, !cusan_instrumented !1604
  %cusan_ptrInt5766 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr123 to i64, !dbg !1936
  %cusan_isInvalidPtr5767 = icmp uge i64 %cusan_ptrInt5766, -9223372036854775808, !dbg !1936
  %cusan_rawPtrInt5768 = and i64 %cusan_ptrInt5766, -1152640029630136321, !dbg !1936
  %cusan_rawPtr5769 = inttoptr i64 %cusan_rawPtrInt5768 to ptr, !dbg !1936
  %cusan_isLocalShifted5770 = lshr i64 %cusan_ptrInt5766, 48, !dbg !1936
  %cusan_isLocal5771 = and i64 %cusan_isLocalShifted5770, 1, !dbg !1936
  %cusan_dynOff5772 = mul i64 %cusan_isLocal5771, 8, !dbg !1936
  %cusan_dynOff5773 = add i64 %cusan_dynOff5772, 41, !dbg !1936
  %cusan_ptrEpoch5774 = lshr i64 %cusan_ptrInt5766, 54, !dbg !1936
  %cusan_ptrEpochCast5775 = trunc i64 %cusan_ptrEpoch5774 to i8, !dbg !1936
  %cusan_isEpochInvalid5776 = icmp ugt i8 %cusan_ptrEpochCast5775, %cusan_epochRem, !dbg !1936
  %cusan_isLocali15777 = trunc i64 %cusan_isLocal5771 to i1, !dbg !1936
  %cusan_isEpochInvalidOrPtr5778 = and i1 %cusan_isEpochInvalid5776, %cusan_isLocali15777, !dbg !1936
  %cusan_tagPart5779 = lshr i64 %cusan_ptrInt5766, %cusan_dynOff5773, !dbg !1936
  %cusan_tag5780 = and i64 %cusan_tagPart5779, 63, !dbg !1936
  %cusan_alignMask5781 = shl i64 8, %cusan_tag5780, !dbg !1936
  %cusan_alignMask5782 = sub i64 %cusan_alignMask5781, 1, !dbg !1936
  %cusan_alignMask5783 = xor i64 %cusan_alignMask5782, -1, !dbg !1936
  %cusan_alignedPtrInt5784 = and i64 %cusan_rawPtrInt5768, %cusan_alignMask5783, !dbg !1936
  %cusan_alignedPtr5785 = inttoptr i64 %cusan_alignedPtrInt5784 to ptr, !dbg !1936
  %cusan_exactSize5786 = load i64, ptr %cusan_alignedPtr5785, align 8, !dbg !1936
  %cusan_bound5787 = add i64 %cusan_rawPtrInt5768, 8, !dbg !1936
  %cusan_sizeBound5788 = add i64 %cusan_alignedPtrInt5784, %cusan_exactSize5786, !dbg !1936
  %cusan_isInvalid5789 = icmp ugt i64 %cusan_bound5787, %cusan_sizeBound5788, !dbg !1936
  %cusan_accessOff5790 = sub i64 %cusan_rawPtrInt5768, %cusan_alignedPtrInt5784, !dbg !1936
  %cusan_isInvalidLeft5791 = icmp slt i64 %cusan_accessOff5790, 8, !dbg !1936
  %cusan_isInvalid5792 = or i1 %cusan_isInvalid5789, %cusan_isInvalidLeft5791, !dbg !1936
  %cusan_isInvalidFinal5793 = or i1 %cusan_isInvalid5792, %cusan_isInvalidPtr5767, !dbg !1936
  %cusan_isInvalidOrEpoch5794 = or i1 %cusan_isInvalidFinal5793, %cusan_isEpochInvalidOrPtr5778, !dbg !1936
  br i1 %cusan_isInvalidOrEpoch5794, label %cusan_warn5795, label %mem.cont5796, !dbg !1936, !prof !1618

mem.cont5796:                                     ; preds = %cusan_warn5795, %mem.cont5765
  %508 = load double, ptr %cusan_rawPtr5769, align 8, !dbg !1936, !origUse0 !1690, !cusan_instrumented !1604
  %509 = fmul contract double %507, %508, !dbg !1937
  %510 = fadd contract double %506, %509, !dbg !1938
  %cusan_ptrInt5797 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr153 to i64, !dbg !1939
  %cusan_isInvalidPtr5798 = icmp uge i64 %cusan_ptrInt5797, -9223372036854775808, !dbg !1939
  %cusan_rawPtrInt5799 = and i64 %cusan_ptrInt5797, -1152640029630136321, !dbg !1939
  %cusan_rawPtr5800 = inttoptr i64 %cusan_rawPtrInt5799 to ptr, !dbg !1939
  %cusan_isLocalShifted5801 = lshr i64 %cusan_ptrInt5797, 48, !dbg !1939
  %cusan_isLocal5802 = and i64 %cusan_isLocalShifted5801, 1, !dbg !1939
  %cusan_dynOff5803 = mul i64 %cusan_isLocal5802, 8, !dbg !1939
  %cusan_dynOff5804 = add i64 %cusan_dynOff5803, 41, !dbg !1939
  %cusan_ptrEpoch5805 = lshr i64 %cusan_ptrInt5797, 54, !dbg !1939
  %cusan_ptrEpochCast5806 = trunc i64 %cusan_ptrEpoch5805 to i8, !dbg !1939
  %cusan_isEpochInvalid5807 = icmp ugt i8 %cusan_ptrEpochCast5806, %cusan_epochRem, !dbg !1939
  %cusan_isLocali15808 = trunc i64 %cusan_isLocal5802 to i1, !dbg !1939
  %cusan_isEpochInvalidOrPtr5809 = and i1 %cusan_isEpochInvalid5807, %cusan_isLocali15808, !dbg !1939
  %cusan_tagPart5810 = lshr i64 %cusan_ptrInt5797, %cusan_dynOff5804, !dbg !1939
  %cusan_tag5811 = and i64 %cusan_tagPart5810, 63, !dbg !1939
  %cusan_alignMask5812 = shl i64 8, %cusan_tag5811, !dbg !1939
  %cusan_alignMask5813 = sub i64 %cusan_alignMask5812, 1, !dbg !1939
  %cusan_alignMask5814 = xor i64 %cusan_alignMask5813, -1, !dbg !1939
  %cusan_alignedPtrInt5815 = and i64 %cusan_rawPtrInt5799, %cusan_alignMask5814, !dbg !1939
  %cusan_alignedPtr5816 = inttoptr i64 %cusan_alignedPtrInt5815 to ptr, !dbg !1939
  %cusan_exactSize5817 = load i64, ptr %cusan_alignedPtr5816, align 8, !dbg !1939
  %cusan_bound5818 = add i64 %cusan_rawPtrInt5799, 8, !dbg !1939
  %cusan_sizeBound5819 = add i64 %cusan_alignedPtrInt5815, %cusan_exactSize5817, !dbg !1939
  %cusan_isInvalid5820 = icmp ugt i64 %cusan_bound5818, %cusan_sizeBound5819, !dbg !1939
  %cusan_accessOff5821 = sub i64 %cusan_rawPtrInt5799, %cusan_alignedPtrInt5815, !dbg !1939
  %cusan_isInvalidLeft5822 = icmp slt i64 %cusan_accessOff5821, 8, !dbg !1939
  %cusan_isInvalid5823 = or i1 %cusan_isInvalid5820, %cusan_isInvalidLeft5822, !dbg !1939
  %cusan_isInvalidFinal5824 = or i1 %cusan_isInvalid5823, %cusan_isInvalidPtr5798, !dbg !1939
  %cusan_isInvalidOrEpoch5825 = or i1 %cusan_isInvalidFinal5824, %cusan_isEpochInvalidOrPtr5809, !dbg !1939
  br i1 %cusan_isInvalidOrEpoch5825, label %cusan_warn5826, label %mem.cont5827, !dbg !1939, !prof !1618

mem.cont5827:                                     ; preds = %cusan_warn5826, %mem.cont5796
  store double %510, ptr %cusan_rawPtr5800, align 8, !dbg !1939, !origUse1 !1779, !cusan_instrumented !1604
  %cusan_ptrInt5828 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr147 to i64, !dbg !1940
  %cusan_isInvalidPtr5829 = icmp uge i64 %cusan_ptrInt5828, -9223372036854775808, !dbg !1940
  %cusan_rawPtrInt5830 = and i64 %cusan_ptrInt5828, -1152640029630136321, !dbg !1940
  %cusan_rawPtr5831 = inttoptr i64 %cusan_rawPtrInt5830 to ptr, !dbg !1940
  %cusan_isLocalShifted5832 = lshr i64 %cusan_ptrInt5828, 48, !dbg !1940
  %cusan_isLocal5833 = and i64 %cusan_isLocalShifted5832, 1, !dbg !1940
  %cusan_dynOff5834 = mul i64 %cusan_isLocal5833, 8, !dbg !1940
  %cusan_dynOff5835 = add i64 %cusan_dynOff5834, 41, !dbg !1940
  %cusan_ptrEpoch5836 = lshr i64 %cusan_ptrInt5828, 54, !dbg !1940
  %cusan_ptrEpochCast5837 = trunc i64 %cusan_ptrEpoch5836 to i8, !dbg !1940
  %cusan_isEpochInvalid5838 = icmp ugt i8 %cusan_ptrEpochCast5837, %cusan_epochRem, !dbg !1940
  %cusan_isLocali15839 = trunc i64 %cusan_isLocal5833 to i1, !dbg !1940
  %cusan_isEpochInvalidOrPtr5840 = and i1 %cusan_isEpochInvalid5838, %cusan_isLocali15839, !dbg !1940
  %cusan_tagPart5841 = lshr i64 %cusan_ptrInt5828, %cusan_dynOff5835, !dbg !1940
  %cusan_tag5842 = and i64 %cusan_tagPart5841, 63, !dbg !1940
  %cusan_alignMask5843 = shl i64 8, %cusan_tag5842, !dbg !1940
  %cusan_alignMask5844 = sub i64 %cusan_alignMask5843, 1, !dbg !1940
  %cusan_alignMask5845 = xor i64 %cusan_alignMask5844, -1, !dbg !1940
  %cusan_alignedPtrInt5846 = and i64 %cusan_rawPtrInt5830, %cusan_alignMask5845, !dbg !1940
  %cusan_alignedPtr5847 = inttoptr i64 %cusan_alignedPtrInt5846 to ptr, !dbg !1940
  %cusan_exactSize5848 = load i64, ptr %cusan_alignedPtr5847, align 8, !dbg !1940
  %cusan_bound5849 = add i64 %cusan_rawPtrInt5830, 8, !dbg !1940
  %cusan_sizeBound5850 = add i64 %cusan_alignedPtrInt5846, %cusan_exactSize5848, !dbg !1940
  %cusan_isInvalid5851 = icmp ugt i64 %cusan_bound5849, %cusan_sizeBound5850, !dbg !1940
  %cusan_accessOff5852 = sub i64 %cusan_rawPtrInt5830, %cusan_alignedPtrInt5846, !dbg !1940
  %cusan_isInvalidLeft5853 = icmp slt i64 %cusan_accessOff5852, 8, !dbg !1940
  %cusan_isInvalid5854 = or i1 %cusan_isInvalid5851, %cusan_isInvalidLeft5853, !dbg !1940
  %cusan_isInvalidFinal5855 = or i1 %cusan_isInvalid5854, %cusan_isInvalidPtr5829, !dbg !1940
  %cusan_isInvalidOrEpoch5856 = or i1 %cusan_isInvalidFinal5855, %cusan_isEpochInvalidOrPtr5840, !dbg !1940
  br i1 %cusan_isInvalidOrEpoch5856, label %cusan_warn5857, label %mem.cont5858, !dbg !1940, !prof !1618

mem.cont5858:                                     ; preds = %cusan_warn5857, %mem.cont5827
  %511 = load double, ptr %cusan_rawPtr5831, align 8, !dbg !1940, !origUse0 !1770, !cusan_instrumented !1604
  %cusan_ptrInt5859 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr153 to i64, !dbg !1941
  %cusan_isInvalidPtr5860 = icmp uge i64 %cusan_ptrInt5859, -9223372036854775808, !dbg !1941
  %cusan_rawPtrInt5861 = and i64 %cusan_ptrInt5859, -1152640029630136321, !dbg !1941
  %cusan_rawPtr5862 = inttoptr i64 %cusan_rawPtrInt5861 to ptr, !dbg !1941
  %cusan_isLocalShifted5863 = lshr i64 %cusan_ptrInt5859, 48, !dbg !1941
  %cusan_isLocal5864 = and i64 %cusan_isLocalShifted5863, 1, !dbg !1941
  %cusan_dynOff5865 = mul i64 %cusan_isLocal5864, 8, !dbg !1941
  %cusan_dynOff5866 = add i64 %cusan_dynOff5865, 41, !dbg !1941
  %cusan_ptrEpoch5867 = lshr i64 %cusan_ptrInt5859, 54, !dbg !1941
  %cusan_ptrEpochCast5868 = trunc i64 %cusan_ptrEpoch5867 to i8, !dbg !1941
  %cusan_isEpochInvalid5869 = icmp ugt i8 %cusan_ptrEpochCast5868, %cusan_epochRem, !dbg !1941
  %cusan_isLocali15870 = trunc i64 %cusan_isLocal5864 to i1, !dbg !1941
  %cusan_isEpochInvalidOrPtr5871 = and i1 %cusan_isEpochInvalid5869, %cusan_isLocali15870, !dbg !1941
  %cusan_tagPart5872 = lshr i64 %cusan_ptrInt5859, %cusan_dynOff5866, !dbg !1941
  %cusan_tag5873 = and i64 %cusan_tagPart5872, 63, !dbg !1941
  %cusan_alignMask5874 = shl i64 8, %cusan_tag5873, !dbg !1941
  %cusan_alignMask5875 = sub i64 %cusan_alignMask5874, 1, !dbg !1941
  %cusan_alignMask5876 = xor i64 %cusan_alignMask5875, -1, !dbg !1941
  %cusan_alignedPtrInt5877 = and i64 %cusan_rawPtrInt5861, %cusan_alignMask5876, !dbg !1941
  %cusan_alignedPtr5878 = inttoptr i64 %cusan_alignedPtrInt5877 to ptr, !dbg !1941
  %cusan_exactSize5879 = load i64, ptr %cusan_alignedPtr5878, align 8, !dbg !1941
  %cusan_bound5880 = add i64 %cusan_rawPtrInt5861, 8, !dbg !1941
  %cusan_sizeBound5881 = add i64 %cusan_alignedPtrInt5877, %cusan_exactSize5879, !dbg !1941
  %cusan_isInvalid5882 = icmp ugt i64 %cusan_bound5880, %cusan_sizeBound5881, !dbg !1941
  %cusan_accessOff5883 = sub i64 %cusan_rawPtrInt5861, %cusan_alignedPtrInt5877, !dbg !1941
  %cusan_isInvalidLeft5884 = icmp slt i64 %cusan_accessOff5883, 8, !dbg !1941
  %cusan_isInvalid5885 = or i1 %cusan_isInvalid5882, %cusan_isInvalidLeft5884, !dbg !1941
  %cusan_isInvalidFinal5886 = or i1 %cusan_isInvalid5885, %cusan_isInvalidPtr5860, !dbg !1941
  %cusan_isInvalidOrEpoch5887 = or i1 %cusan_isInvalidFinal5886, %cusan_isEpochInvalidOrPtr5871, !dbg !1941
  br i1 %cusan_isInvalidOrEpoch5887, label %cusan_warn5888, label %mem.cont5889, !dbg !1941, !prof !1618

mem.cont5889:                                     ; preds = %cusan_warn5888, %mem.cont5858
  %512 = load double, ptr %cusan_rawPtr5862, align 8, !dbg !1941, !origUse0 !1779, !cusan_instrumented !1604
  %cusan_ptrInt5890 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr21 to i64
  %cusan_isInvalidPtr5891 = icmp uge i64 %cusan_ptrInt5890, -9223372036854775808
  %cusan_rawPtrInt5892 = and i64 %cusan_ptrInt5890, -1152640029630136321
  %cusan_rawPtr5893 = inttoptr i64 %cusan_rawPtrInt5892 to ptr
  %cusan_isLocalShifted5894 = lshr i64 %cusan_ptrInt5890, 48
  %cusan_isLocal5895 = and i64 %cusan_isLocalShifted5894, 1
  %cusan_dynOff5896 = mul i64 %cusan_isLocal5895, 8
  %cusan_dynOff5897 = add i64 %cusan_dynOff5896, 41
  %cusan_ptrEpoch5898 = lshr i64 %cusan_ptrInt5890, 54
  %cusan_ptrEpochCast5899 = trunc i64 %cusan_ptrEpoch5898 to i8
  %cusan_isEpochInvalid5900 = icmp ugt i8 %cusan_ptrEpochCast5899, %cusan_epochRem
  %cusan_isLocali15901 = trunc i64 %cusan_isLocal5895 to i1
  %cusan_isEpochInvalidOrPtr5902 = and i1 %cusan_isEpochInvalid5900, %cusan_isLocali15901
  %cusan_tagPart5903 = lshr i64 %cusan_ptrInt5890, %cusan_dynOff5897
  %cusan_tag5904 = and i64 %cusan_tagPart5903, 63
  %cusan_alignMask5905 = shl i64 8, %cusan_tag5904
  %cusan_alignMask5906 = sub i64 %cusan_alignMask5905, 1
  %cusan_alignMask5907 = xor i64 %cusan_alignMask5906, -1
  %cusan_alignedPtrInt5908 = and i64 %cusan_rawPtrInt5892, %cusan_alignMask5907
  %cusan_alignedPtr5909 = inttoptr i64 %cusan_alignedPtrInt5908 to ptr
  %cusan_exactSize5910 = load i64, ptr %cusan_alignedPtr5909, align 8
  %cusan_bound5911 = add i64 %cusan_rawPtrInt5892, 8
  %cusan_sizeBound5912 = add i64 %cusan_alignedPtrInt5908, %cusan_exactSize5910
  %cusan_isInvalid5913 = icmp ugt i64 %cusan_bound5911, %cusan_sizeBound5912
  %cusan_accessOff5914 = sub i64 %cusan_rawPtrInt5892, %cusan_alignedPtrInt5908
  %cusan_isInvalidLeft5915 = icmp slt i64 %cusan_accessOff5914, 8
  %cusan_isInvalid5916 = or i1 %cusan_isInvalid5913, %cusan_isInvalidLeft5915
  %cusan_isInvalidFinal5917 = or i1 %cusan_isInvalid5916, %cusan_isInvalidPtr5891
  %cusan_isInvalidOrEpoch5918 = or i1 %cusan_isInvalidFinal5917, %cusan_isEpochInvalidOrPtr5902
  br i1 %cusan_isInvalidOrEpoch5918, label %cusan_warn5919, label %mem.cont5920, !prof !1618

mem.cont5920:                                     ; preds = %cusan_warn5919, %mem.cont5889
  store double %512, ptr %cusan_rawPtr5893, align 8, !origUse1 !1942, !cusan_instrumented !1604
    #dbg_declare(ptr %31, !1733, !DIExpression(), !1943)
  %cusan_ptrInt5921 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr21 to i64, !dbg !1945
  %cusan_isInvalidPtr5922 = icmp uge i64 %cusan_ptrInt5921, -9223372036854775808, !dbg !1945
  %cusan_rawPtrInt5923 = and i64 %cusan_ptrInt5921, -1152640029630136321, !dbg !1945
  %cusan_rawPtr5924 = inttoptr i64 %cusan_rawPtrInt5923 to ptr, !dbg !1945
  %cusan_isLocalShifted5925 = lshr i64 %cusan_ptrInt5921, 48, !dbg !1945
  %cusan_isLocal5926 = and i64 %cusan_isLocalShifted5925, 1, !dbg !1945
  %cusan_dynOff5927 = mul i64 %cusan_isLocal5926, 8, !dbg !1945
  %cusan_dynOff5928 = add i64 %cusan_dynOff5927, 41, !dbg !1945
  %cusan_ptrEpoch5929 = lshr i64 %cusan_ptrInt5921, 54, !dbg !1945
  %cusan_ptrEpochCast5930 = trunc i64 %cusan_ptrEpoch5929 to i8, !dbg !1945
  %cusan_isEpochInvalid5931 = icmp ugt i8 %cusan_ptrEpochCast5930, %cusan_epochRem, !dbg !1945
  %cusan_isLocali15932 = trunc i64 %cusan_isLocal5926 to i1, !dbg !1945
  %cusan_isEpochInvalidOrPtr5933 = and i1 %cusan_isEpochInvalid5931, %cusan_isLocali15932, !dbg !1945
  %cusan_tagPart5934 = lshr i64 %cusan_ptrInt5921, %cusan_dynOff5928, !dbg !1945
  %cusan_tag5935 = and i64 %cusan_tagPart5934, 63, !dbg !1945
  %cusan_alignMask5936 = shl i64 8, %cusan_tag5935, !dbg !1945
  %cusan_alignMask5937 = sub i64 %cusan_alignMask5936, 1, !dbg !1945
  %cusan_alignMask5938 = xor i64 %cusan_alignMask5937, -1, !dbg !1945
  %cusan_alignedPtrInt5939 = and i64 %cusan_rawPtrInt5923, %cusan_alignMask5938, !dbg !1945
  %cusan_alignedPtr5940 = inttoptr i64 %cusan_alignedPtrInt5939 to ptr, !dbg !1945
  %cusan_exactSize5941 = load i64, ptr %cusan_alignedPtr5940, align 8, !dbg !1945
  %cusan_bound5942 = add i64 %cusan_rawPtrInt5923, 8, !dbg !1945
  %cusan_sizeBound5943 = add i64 %cusan_alignedPtrInt5939, %cusan_exactSize5941, !dbg !1945
  %cusan_isInvalid5944 = icmp ugt i64 %cusan_bound5942, %cusan_sizeBound5943, !dbg !1945
  %cusan_accessOff5945 = sub i64 %cusan_rawPtrInt5923, %cusan_alignedPtrInt5939, !dbg !1945
  %cusan_isInvalidLeft5946 = icmp slt i64 %cusan_accessOff5945, 8, !dbg !1945
  %cusan_isInvalid5947 = or i1 %cusan_isInvalid5944, %cusan_isInvalidLeft5946, !dbg !1945
  %cusan_isInvalidFinal5948 = or i1 %cusan_isInvalid5947, %cusan_isInvalidPtr5922, !dbg !1945
  %cusan_isInvalidOrEpoch5949 = or i1 %cusan_isInvalidFinal5948, %cusan_isEpochInvalidOrPtr5933, !dbg !1945
  br i1 %cusan_isInvalidOrEpoch5949, label %cusan_warn5950, label %mem.cont5951, !dbg !1945, !prof !1618

mem.cont5951:                                     ; preds = %cusan_warn5950, %mem.cont5920
  %513 = load double, ptr %cusan_rawPtr5924, align 8, !dbg !1945, !origUse0 !1942, !cusan_instrumented !1604
  %514 = call i32 @llvm.nvvm.d2i.hi(double %513) #7, !dbg !1946
  %515 = and i32 %514, 2147483647, !dbg !1946
  %516 = call i32 @llvm.nvvm.d2i.lo(double %513) #7, !dbg !1946
  %517 = call double @llvm.nvvm.lohi.i2d(i32 %516, i32 %515) #7, !dbg !1946
  %518 = fcmp oge double %517, 0x3FE4F92224DD2F1A, !dbg !1946
  br i1 %518, label %519, label %561, !dbg !1946

519:                                              ; preds = %mem.cont5951
  %520 = fmul double 2.000000e+00, %517, !dbg !1946
  %521 = fptrunc double %520 to float, !dbg !1946
  %522 = fmul float %521, 0x3FF7154760000000, !dbg !1946
  %523 = call float @llvm.nvvm.round.f(float %522) #7, !dbg !1946
  %524 = fpext float %523 to double, !dbg !1946
  %525 = fsub double -0.000000e+00, %524, !dbg !1946
  %526 = call double @llvm.nvvm.fma.rn.d(double %525, double 0x3FE62E42FEFA39EF, double %520) #7, !dbg !1946
  %527 = call double @llvm.nvvm.fma.rn.d(double 0x3E5AE904A4741B81, double %526, double 0x3E928A27F89B6999) #7, !dbg !1946
  %528 = call double @llvm.nvvm.fma.rn.d(double %527, double %526, double 0x3EC71DE715FF7E07) #7, !dbg !1946
  %529 = call double @llvm.nvvm.fma.rn.d(double %528, double %526, double 0x3EFA019A6B0AC45A) #7, !dbg !1946
  %530 = call double @llvm.nvvm.fma.rn.d(double %529, double %526, double 0x3F2A01A017EED94F) #7, !dbg !1946
  %531 = call double @llvm.nvvm.fma.rn.d(double %530, double %526, double 0x3F56C16C17F2A71B) #7, !dbg !1946
  %532 = call double @llvm.nvvm.fma.rn.d(double %531, double %526, double 0x3F811111111173C4) #7, !dbg !1946
  %533 = call double @llvm.nvvm.fma.rn.d(double %532, double %526, double 0x3FA555555555211A) #7, !dbg !1946
  %534 = call double @llvm.nvvm.fma.rn.d(double %533, double %526, double 0x3FC5555555555540) #7, !dbg !1946
  %535 = call double @llvm.nvvm.fma.rn.d(double %534, double %526, double 0x3FE0000000000005) #7, !dbg !1946
  %536 = fmul double %535, %526, !dbg !1946
  %537 = call double @llvm.nvvm.fma.rn.d(double %536, double %526, double %526) #7, !dbg !1946
  %538 = call float @llvm.nvvm.ex2.approx.ftz.f(float %523) #7, !dbg !1946
  %539 = fpext float %538 to double, !dbg !1946
  %540 = fsub double 1.000000e+00, %539, !dbg !1946
  %541 = fsub double -0.000000e+00, %537, !dbg !1946
  %542 = call double @llvm.nvvm.fma.rn.d(double %541, double %539, double %540) #7, !dbg !1946
  %543 = fsub double 2.000000e+00, %542, !dbg !1946
  %544 = call double @llvm.nvvm.rcp.approx.ftz.d(double %543) #7, !dbg !1946
  %545 = fsub double -0.000000e+00, %543, !dbg !1946
  %546 = call double @llvm.nvvm.fma.rn.d(double %545, double %544, double 1.000000e+00) #7, !dbg !1946
  %547 = call double @llvm.nvvm.fma.rn.d(double %546, double %546, double %546) #7, !dbg !1946
  %548 = call double @llvm.nvvm.fma.rn.d(double %547, double %544, double %544) #7, !dbg !1946
  %549 = fsub double -0.000000e+00, %548, !dbg !1946
  %550 = call double @llvm.nvvm.fma.rn.d(double 2.000000e+00, double %549, double 1.000000e+00) #7, !dbg !1946
  %551 = icmp sge i32 %515, 1077088194, !dbg !1946
  br i1 %551, label %552, label %553, !dbg !1946

552:                                              ; preds = %519
  br label %553, !dbg !1946

553:                                              ; preds = %552, %519
  %554 = phi double [ 1.000000e+00, %552 ], [ %550, %519 ], !dbg !1946
  %555 = call i32 @llvm.nvvm.d2i.hi(double %513) #7, !dbg !1946
  %556 = call i32 @llvm.nvvm.d2i.lo(double %554) #7, !dbg !1946
  %557 = call i32 @llvm.nvvm.d2i.hi(double %554) #7, !dbg !1946
  %558 = and i32 %555, -2147483648, !dbg !1946
  %559 = or i32 %558, %557, !dbg !1946
  %560 = call double @llvm.nvvm.lohi.i2d(i32 %556, i32 %559) #7, !dbg !1946
  br label %575, !dbg !1946

561:                                              ; preds = %mem.cont5951
  %562 = fmul double %513, %513, !dbg !1946
  %563 = call double @llvm.nvvm.fma.rn.d(double 0xBEF0BC46E2F5E964, double %562, double 0x3F14359F420AFC3D) #7, !dbg !1946
  %564 = call double @llvm.nvvm.fma.rn.d(double %563, double %562, double 0xBF2DF9F0728C5D84) #7, !dbg !1946
  %565 = call double @llvm.nvvm.fma.rn.d(double %564, double %562, double 0x3F4337D1CEC4F033) #7, !dbg !1946
  %566 = call double @llvm.nvvm.fma.rn.d(double %565, double %562, double 0xBF57D6E9674335B3) #7, !dbg !1946
  %567 = call double @llvm.nvvm.fma.rn.d(double %566, double %562, double 0x3F6D6D000D7AAD3D) #7, !dbg !1946
  %568 = call double @llvm.nvvm.fma.rn.d(double %567, double %562, double 0xBF8226E1F3CF1EF5) #7, !dbg !1946
  %569 = call double @llvm.nvvm.fma.rn.d(double %568, double %562, double 0x3F9664F47EC0C8CF) #7, !dbg !1946
  %570 = call double @llvm.nvvm.fma.rn.d(double %569, double %562, double 0xBFABA1BA1B80AB40) #7, !dbg !1946
  %571 = call double @llvm.nvvm.fma.rn.d(double %570, double %562, double 0x3FC111111110FA4A) #7, !dbg !1946
  %572 = call double @llvm.nvvm.fma.rn.d(double %571, double %562, double 0xBFD5555555555550) #7, !dbg !1946
  %573 = call double @llvm.nvvm.fma.rn.d(double %572, double %562, double 0.000000e+00) #7, !dbg !1946
  %574 = call double @llvm.nvvm.fma.rn.d(double %573, double %513, double %513) #7, !dbg !1946
  br label %575, !dbg !1946

575:                                              ; preds = %561, %553
  %576 = phi double [ %560, %553 ], [ %574, %561 ], !dbg !1946
  %577 = fmul contract double %511, %576, !dbg !1947
  %cusan_ptrInt5952 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr159 to i64, !dbg !1948
  %cusan_isInvalidPtr5953 = icmp uge i64 %cusan_ptrInt5952, -9223372036854775808, !dbg !1948
  %cusan_rawPtrInt5954 = and i64 %cusan_ptrInt5952, -1152640029630136321, !dbg !1948
  %cusan_rawPtr5955 = inttoptr i64 %cusan_rawPtrInt5954 to ptr, !dbg !1948
  %cusan_isLocalShifted5956 = lshr i64 %cusan_ptrInt5952, 48, !dbg !1948
  %cusan_isLocal5957 = and i64 %cusan_isLocalShifted5956, 1, !dbg !1948
  %cusan_dynOff5958 = mul i64 %cusan_isLocal5957, 8, !dbg !1948
  %cusan_dynOff5959 = add i64 %cusan_dynOff5958, 41, !dbg !1948
  %cusan_ptrEpoch5960 = lshr i64 %cusan_ptrInt5952, 54, !dbg !1948
  %cusan_ptrEpochCast5961 = trunc i64 %cusan_ptrEpoch5960 to i8, !dbg !1948
  %cusan_isEpochInvalid5962 = icmp ugt i8 %cusan_ptrEpochCast5961, %cusan_epochRem, !dbg !1948
  %cusan_isLocali15963 = trunc i64 %cusan_isLocal5957 to i1, !dbg !1948
  %cusan_isEpochInvalidOrPtr5964 = and i1 %cusan_isEpochInvalid5962, %cusan_isLocali15963, !dbg !1948
  %cusan_tagPart5965 = lshr i64 %cusan_ptrInt5952, %cusan_dynOff5959, !dbg !1948
  %cusan_tag5966 = and i64 %cusan_tagPart5965, 63, !dbg !1948
  %cusan_alignMask5967 = shl i64 8, %cusan_tag5966, !dbg !1948
  %cusan_alignMask5968 = sub i64 %cusan_alignMask5967, 1, !dbg !1948
  %cusan_alignMask5969 = xor i64 %cusan_alignMask5968, -1, !dbg !1948
  %cusan_alignedPtrInt5970 = and i64 %cusan_rawPtrInt5954, %cusan_alignMask5969, !dbg !1948
  %cusan_alignedPtr5971 = inttoptr i64 %cusan_alignedPtrInt5970 to ptr, !dbg !1948
  %cusan_exactSize5972 = load i64, ptr %cusan_alignedPtr5971, align 8, !dbg !1948
  %cusan_bound5973 = add i64 %cusan_rawPtrInt5954, 8, !dbg !1948
  %cusan_sizeBound5974 = add i64 %cusan_alignedPtrInt5970, %cusan_exactSize5972, !dbg !1948
  %cusan_isInvalid5975 = icmp ugt i64 %cusan_bound5973, %cusan_sizeBound5974, !dbg !1948
  %cusan_accessOff5976 = sub i64 %cusan_rawPtrInt5954, %cusan_alignedPtrInt5970, !dbg !1948
  %cusan_isInvalidLeft5977 = icmp slt i64 %cusan_accessOff5976, 8, !dbg !1948
  %cusan_isInvalid5978 = or i1 %cusan_isInvalid5975, %cusan_isInvalidLeft5977, !dbg !1948
  %cusan_isInvalidFinal5979 = or i1 %cusan_isInvalid5978, %cusan_isInvalidPtr5953, !dbg !1948
  %cusan_isInvalidOrEpoch5980 = or i1 %cusan_isInvalidFinal5979, %cusan_isEpochInvalidOrPtr5964, !dbg !1948
  br i1 %cusan_isInvalidOrEpoch5980, label %cusan_warn5981, label %mem.cont5982, !dbg !1948, !prof !1618

mem.cont5982:                                     ; preds = %cusan_warn5981, %575
  store double %577, ptr %cusan_rawPtr5955, align 8, !dbg !1948, !origUse1 !1791, !cusan_instrumented !1604
  %cusan_ptrInt5983 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr159 to i64, !dbg !1949
  %cusan_isInvalidPtr5984 = icmp uge i64 %cusan_ptrInt5983, -9223372036854775808, !dbg !1949
  %cusan_rawPtrInt5985 = and i64 %cusan_ptrInt5983, -1152640029630136321, !dbg !1949
  %cusan_rawPtr5986 = inttoptr i64 %cusan_rawPtrInt5985 to ptr, !dbg !1949
  %cusan_isLocalShifted5987 = lshr i64 %cusan_ptrInt5983, 48, !dbg !1949
  %cusan_isLocal5988 = and i64 %cusan_isLocalShifted5987, 1, !dbg !1949
  %cusan_dynOff5989 = mul i64 %cusan_isLocal5988, 8, !dbg !1949
  %cusan_dynOff5990 = add i64 %cusan_dynOff5989, 41, !dbg !1949
  %cusan_ptrEpoch5991 = lshr i64 %cusan_ptrInt5983, 54, !dbg !1949
  %cusan_ptrEpochCast5992 = trunc i64 %cusan_ptrEpoch5991 to i8, !dbg !1949
  %cusan_isEpochInvalid5993 = icmp ugt i8 %cusan_ptrEpochCast5992, %cusan_epochRem, !dbg !1949
  %cusan_isLocali15994 = trunc i64 %cusan_isLocal5988 to i1, !dbg !1949
  %cusan_isEpochInvalidOrPtr5995 = and i1 %cusan_isEpochInvalid5993, %cusan_isLocali15994, !dbg !1949
  %cusan_tagPart5996 = lshr i64 %cusan_ptrInt5983, %cusan_dynOff5990, !dbg !1949
  %cusan_tag5997 = and i64 %cusan_tagPart5996, 63, !dbg !1949
  %cusan_alignMask5998 = shl i64 8, %cusan_tag5997, !dbg !1949
  %cusan_alignMask5999 = sub i64 %cusan_alignMask5998, 1, !dbg !1949
  %cusan_alignMask6000 = xor i64 %cusan_alignMask5999, -1, !dbg !1949
  %cusan_alignedPtrInt6001 = and i64 %cusan_rawPtrInt5985, %cusan_alignMask6000, !dbg !1949
  %cusan_alignedPtr6002 = inttoptr i64 %cusan_alignedPtrInt6001 to ptr, !dbg !1949
  %cusan_exactSize6003 = load i64, ptr %cusan_alignedPtr6002, align 8, !dbg !1949
  %cusan_bound6004 = add i64 %cusan_rawPtrInt5985, 8, !dbg !1949
  %cusan_sizeBound6005 = add i64 %cusan_alignedPtrInt6001, %cusan_exactSize6003, !dbg !1949
  %cusan_isInvalid6006 = icmp ugt i64 %cusan_bound6004, %cusan_sizeBound6005, !dbg !1949
  %cusan_accessOff6007 = sub i64 %cusan_rawPtrInt5985, %cusan_alignedPtrInt6001, !dbg !1949
  %cusan_isInvalidLeft6008 = icmp slt i64 %cusan_accessOff6007, 8, !dbg !1949
  %cusan_isInvalid6009 = or i1 %cusan_isInvalid6006, %cusan_isInvalidLeft6008, !dbg !1949
  %cusan_isInvalidFinal6010 = or i1 %cusan_isInvalid6009, %cusan_isInvalidPtr5984, !dbg !1949
  %cusan_isInvalidOrEpoch6011 = or i1 %cusan_isInvalidFinal6010, %cusan_isEpochInvalidOrPtr5995, !dbg !1949
  br i1 %cusan_isInvalidOrEpoch6011, label %cusan_warn6012, label %mem.cont6013, !dbg !1949, !prof !1618

mem.cont6013:                                     ; preds = %cusan_warn6012, %mem.cont5982
  %578 = load double, ptr %cusan_rawPtr5986, align 8, !dbg !1949, !origUse0 !1791, !cusan_instrumented !1604
  %cusan_ptrInt6014 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1950
  %cusan_isInvalidPtr6015 = icmp uge i64 %cusan_ptrInt6014, -9223372036854775808, !dbg !1950
  %cusan_rawPtrInt6016 = and i64 %cusan_ptrInt6014, -1152640029630136321, !dbg !1950
  %cusan_rawPtr6017 = inttoptr i64 %cusan_rawPtrInt6016 to ptr, !dbg !1950
  %cusan_isLocalShifted6018 = lshr i64 %cusan_ptrInt6014, 48, !dbg !1950
  %cusan_isLocal6019 = and i64 %cusan_isLocalShifted6018, 1, !dbg !1950
  %cusan_dynOff6020 = mul i64 %cusan_isLocal6019, 8, !dbg !1950
  %cusan_dynOff6021 = add i64 %cusan_dynOff6020, 41, !dbg !1950
  %cusan_ptrEpoch6022 = lshr i64 %cusan_ptrInt6014, 54, !dbg !1950
  %cusan_ptrEpochCast6023 = trunc i64 %cusan_ptrEpoch6022 to i8, !dbg !1950
  %cusan_isEpochInvalid6024 = icmp ugt i8 %cusan_ptrEpochCast6023, %cusan_epochRem, !dbg !1950
  %cusan_isLocali16025 = trunc i64 %cusan_isLocal6019 to i1, !dbg !1950
  %cusan_isEpochInvalidOrPtr6026 = and i1 %cusan_isEpochInvalid6024, %cusan_isLocali16025, !dbg !1950
  %cusan_tagPart6027 = lshr i64 %cusan_ptrInt6014, %cusan_dynOff6021, !dbg !1950
  %cusan_tag6028 = and i64 %cusan_tagPart6027, 63, !dbg !1950
  %cusan_alignMask6029 = shl i64 8, %cusan_tag6028, !dbg !1950
  %cusan_alignMask6030 = sub i64 %cusan_alignMask6029, 1, !dbg !1950
  %cusan_alignMask6031 = xor i64 %cusan_alignMask6030, -1, !dbg !1950
  %cusan_alignedPtrInt6032 = and i64 %cusan_rawPtrInt6016, %cusan_alignMask6031, !dbg !1950
  %cusan_alignedPtr6033 = inttoptr i64 %cusan_alignedPtrInt6032 to ptr, !dbg !1950
  %cusan_exactSize6034 = load i64, ptr %cusan_alignedPtr6033, align 8, !dbg !1950
  %cusan_bound6035 = add i64 %cusan_rawPtrInt6016, 4, !dbg !1950
  %cusan_sizeBound6036 = add i64 %cusan_alignedPtrInt6032, %cusan_exactSize6034, !dbg !1950
  %cusan_isInvalid6037 = icmp ugt i64 %cusan_bound6035, %cusan_sizeBound6036, !dbg !1950
  %cusan_accessOff6038 = sub i64 %cusan_rawPtrInt6016, %cusan_alignedPtrInt6032, !dbg !1950
  %cusan_isInvalidLeft6039 = icmp slt i64 %cusan_accessOff6038, 8, !dbg !1950
  %cusan_isInvalid6040 = or i1 %cusan_isInvalid6037, %cusan_isInvalidLeft6039, !dbg !1950
  %cusan_isInvalidFinal6041 = or i1 %cusan_isInvalid6040, %cusan_isInvalidPtr6015, !dbg !1950
  %cusan_isInvalidOrEpoch6042 = or i1 %cusan_isInvalidFinal6041, %cusan_isEpochInvalidOrPtr6026, !dbg !1950
  br i1 %cusan_isInvalidOrEpoch6042, label %cusan_warn6043, label %mem.cont6044, !dbg !1950, !prof !1618

mem.cont6044:                                     ; preds = %cusan_warn6043, %mem.cont6013
  %579 = load i32, ptr %cusan_rawPtr6017, align 4, !dbg !1950, !origUse0 !1687, !cusan_instrumented !1604
  %580 = sext i32 %579 to i64, !dbg !1951
  %581 = getelementptr inbounds [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr), i64 0, i64 %580, !dbg !1951
  %cusan_lowerV6045 = ptrtoint ptr %581 to i64, !dbg !1952
  %582 = add i64 %cusan_lowerV6045, 8, !dbg !1952
  %cusan_isInvalidRight6046 = icmp ugt i64 %582, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), i64 800), !dbg !1952
  %cusan_accessOff6047 = sub i64 %cusan_lowerV6045, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), !dbg !1952
  %cusan_isInvalidLeft6048 = icmp slt i64 %cusan_accessOff6047, 0, !dbg !1952
  %cusan_isInvalid6049 = or i1 %cusan_isInvalidRight6046, %cusan_isInvalidLeft6048, !dbg !1952
  br i1 %cusan_isInvalid6049, label %cusan_warn6050, label %mem.cont6051, !dbg !1952, !prof !1618

mem.cont6051:                                     ; preds = %cusan_warn6050, %mem.cont6044
  store double %578, ptr %581, align 8, !dbg !1952
  call void @llvm.nvvm.barrier0(), !dbg !1953
  %cusan_ptrInt6052 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr117 to i64, !dbg !1954
  %cusan_isInvalidPtr6053 = icmp uge i64 %cusan_ptrInt6052, -9223372036854775808, !dbg !1954
  %cusan_rawPtrInt6054 = and i64 %cusan_ptrInt6052, -1152640029630136321, !dbg !1954
  %cusan_rawPtr6055 = inttoptr i64 %cusan_rawPtrInt6054 to ptr, !dbg !1954
  %cusan_isLocalShifted6056 = lshr i64 %cusan_ptrInt6052, 48, !dbg !1954
  %cusan_isLocal6057 = and i64 %cusan_isLocalShifted6056, 1, !dbg !1954
  %cusan_dynOff6058 = mul i64 %cusan_isLocal6057, 8, !dbg !1954
  %cusan_dynOff6059 = add i64 %cusan_dynOff6058, 41, !dbg !1954
  %cusan_ptrEpoch6060 = lshr i64 %cusan_ptrInt6052, 54, !dbg !1954
  %cusan_ptrEpochCast6061 = trunc i64 %cusan_ptrEpoch6060 to i8, !dbg !1954
  %cusan_isEpochInvalid6062 = icmp ugt i8 %cusan_ptrEpochCast6061, %cusan_epochRem, !dbg !1954
  %cusan_isLocali16063 = trunc i64 %cusan_isLocal6057 to i1, !dbg !1954
  %cusan_isEpochInvalidOrPtr6064 = and i1 %cusan_isEpochInvalid6062, %cusan_isLocali16063, !dbg !1954
  %cusan_tagPart6065 = lshr i64 %cusan_ptrInt6052, %cusan_dynOff6059, !dbg !1954
  %cusan_tag6066 = and i64 %cusan_tagPart6065, 63, !dbg !1954
  %cusan_alignMask6067 = shl i64 8, %cusan_tag6066, !dbg !1954
  %cusan_alignMask6068 = sub i64 %cusan_alignMask6067, 1, !dbg !1954
  %cusan_alignMask6069 = xor i64 %cusan_alignMask6068, -1, !dbg !1954
  %cusan_alignedPtrInt6070 = and i64 %cusan_rawPtrInt6054, %cusan_alignMask6069, !dbg !1954
  %cusan_alignedPtr6071 = inttoptr i64 %cusan_alignedPtrInt6070 to ptr, !dbg !1954
  %cusan_exactSize6072 = load i64, ptr %cusan_alignedPtr6071, align 8, !dbg !1954
  %cusan_bound6073 = add i64 %cusan_rawPtrInt6054, 4, !dbg !1954
  %cusan_sizeBound6074 = add i64 %cusan_alignedPtrInt6070, %cusan_exactSize6072, !dbg !1954
  %cusan_isInvalid6075 = icmp ugt i64 %cusan_bound6073, %cusan_sizeBound6074, !dbg !1954
  %cusan_accessOff6076 = sub i64 %cusan_rawPtrInt6054, %cusan_alignedPtrInt6070, !dbg !1954
  %cusan_isInvalidLeft6077 = icmp slt i64 %cusan_accessOff6076, 8, !dbg !1954
  %cusan_isInvalid6078 = or i1 %cusan_isInvalid6075, %cusan_isInvalidLeft6077, !dbg !1954
  %cusan_isInvalidFinal6079 = or i1 %cusan_isInvalid6078, %cusan_isInvalidPtr6053, !dbg !1954
  %cusan_isInvalidOrEpoch6080 = or i1 %cusan_isInvalidFinal6079, %cusan_isEpochInvalidOrPtr6064, !dbg !1954
  br i1 %cusan_isInvalidOrEpoch6080, label %cusan_warn6081, label %mem.cont6082, !dbg !1954, !prof !1618

mem.cont6082:                                     ; preds = %cusan_warn6081, %mem.cont6051
  %583 = load i32, ptr %cusan_rawPtr6055, align 4, !dbg !1954, !origUse0 !1687, !cusan_instrumented !1604
  %584 = icmp eq i32 %583, 0, !dbg !1956
  br i1 %584, label %585, label %612, !dbg !1956

585:                                              ; preds = %mem.cont6082
    #dbg_declare(ptr %63, !1957, !DIExpression(), !1959)
  %cusan_ptrInt6083 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr105 to i64, !dbg !1960
  %cusan_isInvalidPtr6084 = icmp uge i64 %cusan_ptrInt6083, -9223372036854775808, !dbg !1960
  %cusan_rawPtrInt6085 = and i64 %cusan_ptrInt6083, -1152640029630136321, !dbg !1960
  %cusan_rawPtr6086 = inttoptr i64 %cusan_rawPtrInt6085 to ptr, !dbg !1960
  %cusan_isLocalShifted6087 = lshr i64 %cusan_ptrInt6083, 48, !dbg !1960
  %cusan_isLocal6088 = and i64 %cusan_isLocalShifted6087, 1, !dbg !1960
  %cusan_dynOff6089 = mul i64 %cusan_isLocal6088, 8, !dbg !1960
  %cusan_dynOff6090 = add i64 %cusan_dynOff6089, 41, !dbg !1960
  %cusan_ptrEpoch6091 = lshr i64 %cusan_ptrInt6083, 54, !dbg !1960
  %cusan_ptrEpochCast6092 = trunc i64 %cusan_ptrEpoch6091 to i8, !dbg !1960
  %cusan_isEpochInvalid6093 = icmp ugt i8 %cusan_ptrEpochCast6092, %cusan_epochRem, !dbg !1960
  %cusan_isLocali16094 = trunc i64 %cusan_isLocal6088 to i1, !dbg !1960
  %cusan_isEpochInvalidOrPtr6095 = and i1 %cusan_isEpochInvalid6093, %cusan_isLocali16094, !dbg !1960
  %cusan_tagPart6096 = lshr i64 %cusan_ptrInt6083, %cusan_dynOff6090, !dbg !1960
  %cusan_tag6097 = and i64 %cusan_tagPart6096, 63, !dbg !1960
  %cusan_alignMask6098 = shl i64 8, %cusan_tag6097, !dbg !1960
  %cusan_alignMask6099 = sub i64 %cusan_alignMask6098, 1, !dbg !1960
  %cusan_alignMask6100 = xor i64 %cusan_alignMask6099, -1, !dbg !1960
  %cusan_alignedPtrInt6101 = and i64 %cusan_rawPtrInt6085, %cusan_alignMask6100, !dbg !1960
  %cusan_alignedPtr6102 = inttoptr i64 %cusan_alignedPtrInt6101 to ptr, !dbg !1960
  %cusan_exactSize6103 = load i64, ptr %cusan_alignedPtr6102, align 8, !dbg !1960
  %cusan_bound6104 = add i64 %cusan_rawPtrInt6085, 8, !dbg !1960
  %cusan_sizeBound6105 = add i64 %cusan_alignedPtrInt6101, %cusan_exactSize6103, !dbg !1960
  %cusan_isInvalid6106 = icmp ugt i64 %cusan_bound6104, %cusan_sizeBound6105, !dbg !1960
  %cusan_accessOff6107 = sub i64 %cusan_rawPtrInt6085, %cusan_alignedPtrInt6101, !dbg !1960
  %cusan_isInvalidLeft6108 = icmp slt i64 %cusan_accessOff6107, 8, !dbg !1960
  %cusan_isInvalid6109 = or i1 %cusan_isInvalid6106, %cusan_isInvalidLeft6108, !dbg !1960
  %cusan_isInvalidFinal6110 = or i1 %cusan_isInvalid6109, %cusan_isInvalidPtr6084, !dbg !1960
  %cusan_isInvalidOrEpoch6111 = or i1 %cusan_isInvalidFinal6110, %cusan_isEpochInvalidOrPtr6095, !dbg !1960
  br i1 %cusan_isInvalidOrEpoch6111, label %cusan_warn6112, label %mem.cont6113, !dbg !1960, !prof !1618

mem.cont6113:                                     ; preds = %cusan_warn6112, %585
  %586 = load ptr, ptr %cusan_rawPtr6086, align 8, !dbg !1960, !origUse0 !1676, !cusan_instrumented !1604
  %cusan_ptrInt6114 = ptrtoint ptr %586 to i64, !dbg !1961
  %cusan_isInvalidPtr6115 = icmp uge i64 %cusan_ptrInt6114, -9223372036854775808, !dbg !1961
  %cusan_rawPtrInt6116 = and i64 %cusan_ptrInt6114, -1152640029630136321, !dbg !1961
  %cusan_rawPtr6117 = inttoptr i64 %cusan_rawPtrInt6116 to ptr, !dbg !1961
  %cusan_isLocalShifted6118 = lshr i64 %cusan_ptrInt6114, 48, !dbg !1961
  %cusan_isLocal6119 = and i64 %cusan_isLocalShifted6118, 1, !dbg !1961
  %cusan_dynOff6120 = mul i64 %cusan_isLocal6119, 8, !dbg !1961
  %cusan_dynOff6121 = add i64 %cusan_dynOff6120, 41, !dbg !1961
  %cusan_ptrEpoch6122 = lshr i64 %cusan_ptrInt6114, 54, !dbg !1961
  %cusan_ptrEpochCast6123 = trunc i64 %cusan_ptrEpoch6122 to i8, !dbg !1961
  %cusan_isEpochInvalid6124 = icmp ugt i8 %cusan_ptrEpochCast6123, %cusan_epochRem, !dbg !1961
  %cusan_isLocali16125 = trunc i64 %cusan_isLocal6119 to i1, !dbg !1961
  %cusan_isEpochInvalidOrPtr6126 = and i1 %cusan_isEpochInvalid6124, %cusan_isLocali16125, !dbg !1961
  %cusan_tagPart6127 = lshr i64 %cusan_ptrInt6114, %cusan_dynOff6121, !dbg !1961
  %cusan_tag6128 = and i64 %cusan_tagPart6127, 63, !dbg !1961
  %cusan_alignMask6129 = shl i64 8, %cusan_tag6128, !dbg !1961
  %cusan_alignMask6130 = sub i64 %cusan_alignMask6129, 1, !dbg !1961
  %cusan_alignMask6131 = xor i64 %cusan_alignMask6130, -1, !dbg !1961
  %cusan_alignedPtrInt6132 = and i64 %cusan_rawPtrInt6116, %cusan_alignMask6131, !dbg !1961
  %cusan_alignedPtr6133 = inttoptr i64 %cusan_alignedPtrInt6132 to ptr, !dbg !1961
  %cusan_exactSize6134 = load i64, ptr %cusan_alignedPtr6133, align 8, !dbg !1961
  %cusan_bound6135 = add i64 %cusan_rawPtrInt6116, 8, !dbg !1961
  %cusan_sizeBound6136 = add i64 %cusan_alignedPtrInt6132, %cusan_exactSize6134, !dbg !1961
  %cusan_isInvalid6137 = icmp ugt i64 %cusan_bound6135, %cusan_sizeBound6136, !dbg !1961
  %cusan_accessOff6138 = sub i64 %cusan_rawPtrInt6116, %cusan_alignedPtrInt6132, !dbg !1961
  %cusan_isInvalidLeft6139 = icmp slt i64 %cusan_accessOff6138, 8, !dbg !1961
  %cusan_isInvalid6140 = or i1 %cusan_isInvalid6137, %cusan_isInvalidLeft6139, !dbg !1961
  %cusan_isInvalidFinal6141 = or i1 %cusan_isInvalid6140, %cusan_isInvalidPtr6115, !dbg !1961
  %cusan_isInvalidOrEpoch6142 = or i1 %cusan_isInvalidFinal6141, %cusan_isEpochInvalidOrPtr6126, !dbg !1961
  br i1 %cusan_isInvalidOrEpoch6142, label %cusan_warn6143, label %mem.cont6144, !dbg !1961, !prof !1618

mem.cont6144:                                     ; preds = %cusan_warn6143, %mem.cont6113
  %587 = load double, ptr %cusan_rawPtr6117, align 8, !dbg !1961, !cusan_instrumented !1604
  %cusan_ptrInt6145 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr213 to i64, !dbg !1959
  %cusan_isInvalidPtr6146 = icmp uge i64 %cusan_ptrInt6145, -9223372036854775808, !dbg !1959
  %cusan_rawPtrInt6147 = and i64 %cusan_ptrInt6145, -1152640029630136321, !dbg !1959
  %cusan_rawPtr6148 = inttoptr i64 %cusan_rawPtrInt6147 to ptr, !dbg !1959
  %cusan_isLocalShifted6149 = lshr i64 %cusan_ptrInt6145, 48, !dbg !1959
  %cusan_isLocal6150 = and i64 %cusan_isLocalShifted6149, 1, !dbg !1959
  %cusan_dynOff6151 = mul i64 %cusan_isLocal6150, 8, !dbg !1959
  %cusan_dynOff6152 = add i64 %cusan_dynOff6151, 41, !dbg !1959
  %cusan_ptrEpoch6153 = lshr i64 %cusan_ptrInt6145, 54, !dbg !1959
  %cusan_ptrEpochCast6154 = trunc i64 %cusan_ptrEpoch6153 to i8, !dbg !1959
  %cusan_isEpochInvalid6155 = icmp ugt i8 %cusan_ptrEpochCast6154, %cusan_epochRem, !dbg !1959
  %cusan_isLocali16156 = trunc i64 %cusan_isLocal6150 to i1, !dbg !1959
  %cusan_isEpochInvalidOrPtr6157 = and i1 %cusan_isEpochInvalid6155, %cusan_isLocali16156, !dbg !1959
  %cusan_tagPart6158 = lshr i64 %cusan_ptrInt6145, %cusan_dynOff6152, !dbg !1959
  %cusan_tag6159 = and i64 %cusan_tagPart6158, 63, !dbg !1959
  %cusan_alignMask6160 = shl i64 8, %cusan_tag6159, !dbg !1959
  %cusan_alignMask6161 = sub i64 %cusan_alignMask6160, 1, !dbg !1959
  %cusan_alignMask6162 = xor i64 %cusan_alignMask6161, -1, !dbg !1959
  %cusan_alignedPtrInt6163 = and i64 %cusan_rawPtrInt6147, %cusan_alignMask6162, !dbg !1959
  %cusan_alignedPtr6164 = inttoptr i64 %cusan_alignedPtrInt6163 to ptr, !dbg !1959
  %cusan_exactSize6165 = load i64, ptr %cusan_alignedPtr6164, align 8, !dbg !1959
  %cusan_bound6166 = add i64 %cusan_rawPtrInt6147, 8, !dbg !1959
  %cusan_sizeBound6167 = add i64 %cusan_alignedPtrInt6163, %cusan_exactSize6165, !dbg !1959
  %cusan_isInvalid6168 = icmp ugt i64 %cusan_bound6166, %cusan_sizeBound6167, !dbg !1959
  %cusan_accessOff6169 = sub i64 %cusan_rawPtrInt6147, %cusan_alignedPtrInt6163, !dbg !1959
  %cusan_isInvalidLeft6170 = icmp slt i64 %cusan_accessOff6169, 8, !dbg !1959
  %cusan_isInvalid6171 = or i1 %cusan_isInvalid6168, %cusan_isInvalidLeft6170, !dbg !1959
  %cusan_isInvalidFinal6172 = or i1 %cusan_isInvalid6171, %cusan_isInvalidPtr6146, !dbg !1959
  %cusan_isInvalidOrEpoch6173 = or i1 %cusan_isInvalidFinal6172, %cusan_isEpochInvalidOrPtr6157, !dbg !1959
  br i1 %cusan_isInvalidOrEpoch6173, label %cusan_warn6174, label %mem.cont6175, !dbg !1959, !prof !1618

mem.cont6175:                                     ; preds = %cusan_warn6174, %mem.cont6144
  store double %587, ptr %cusan_rawPtr6148, align 8, !dbg !1959, !origUse1 !1962, !cusan_instrumented !1604
    #dbg_declare(ptr %64, !1963, !DIExpression(), !1965)
  %cusan_ptrInt6176 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr219 to i64, !dbg !1965
  %cusan_isInvalidPtr6177 = icmp uge i64 %cusan_ptrInt6176, -9223372036854775808, !dbg !1965
  %cusan_rawPtrInt6178 = and i64 %cusan_ptrInt6176, -1152640029630136321, !dbg !1965
  %cusan_rawPtr6179 = inttoptr i64 %cusan_rawPtrInt6178 to ptr, !dbg !1965
  %cusan_isLocalShifted6180 = lshr i64 %cusan_ptrInt6176, 48, !dbg !1965
  %cusan_isLocal6181 = and i64 %cusan_isLocalShifted6180, 1, !dbg !1965
  %cusan_dynOff6182 = mul i64 %cusan_isLocal6181, 8, !dbg !1965
  %cusan_dynOff6183 = add i64 %cusan_dynOff6182, 41, !dbg !1965
  %cusan_ptrEpoch6184 = lshr i64 %cusan_ptrInt6176, 54, !dbg !1965
  %cusan_ptrEpochCast6185 = trunc i64 %cusan_ptrEpoch6184 to i8, !dbg !1965
  %cusan_isEpochInvalid6186 = icmp ugt i8 %cusan_ptrEpochCast6185, %cusan_epochRem, !dbg !1965
  %cusan_isLocali16187 = trunc i64 %cusan_isLocal6181 to i1, !dbg !1965
  %cusan_isEpochInvalidOrPtr6188 = and i1 %cusan_isEpochInvalid6186, %cusan_isLocali16187, !dbg !1965
  %cusan_tagPart6189 = lshr i64 %cusan_ptrInt6176, %cusan_dynOff6183, !dbg !1965
  %cusan_tag6190 = and i64 %cusan_tagPart6189, 63, !dbg !1965
  %cusan_alignMask6191 = shl i64 8, %cusan_tag6190, !dbg !1965
  %cusan_alignMask6192 = sub i64 %cusan_alignMask6191, 1, !dbg !1965
  %cusan_alignMask6193 = xor i64 %cusan_alignMask6192, -1, !dbg !1965
  %cusan_alignedPtrInt6194 = and i64 %cusan_rawPtrInt6178, %cusan_alignMask6193, !dbg !1965
  %cusan_alignedPtr6195 = inttoptr i64 %cusan_alignedPtrInt6194 to ptr, !dbg !1965
  %cusan_exactSize6196 = load i64, ptr %cusan_alignedPtr6195, align 8, !dbg !1965
  %cusan_bound6197 = add i64 %cusan_rawPtrInt6178, 4, !dbg !1965
  %cusan_sizeBound6198 = add i64 %cusan_alignedPtrInt6194, %cusan_exactSize6196, !dbg !1965
  %cusan_isInvalid6199 = icmp ugt i64 %cusan_bound6197, %cusan_sizeBound6198, !dbg !1965
  %cusan_accessOff6200 = sub i64 %cusan_rawPtrInt6178, %cusan_alignedPtrInt6194, !dbg !1965
  %cusan_isInvalidLeft6201 = icmp slt i64 %cusan_accessOff6200, 8, !dbg !1965
  %cusan_isInvalid6202 = or i1 %cusan_isInvalid6199, %cusan_isInvalidLeft6201, !dbg !1965
  %cusan_isInvalidFinal6203 = or i1 %cusan_isInvalid6202, %cusan_isInvalidPtr6177, !dbg !1965
  %cusan_isInvalidOrEpoch6204 = or i1 %cusan_isInvalidFinal6203, %cusan_isEpochInvalidOrPtr6188, !dbg !1965
  br i1 %cusan_isInvalidOrEpoch6204, label %cusan_warn6205, label %mem.cont6206, !dbg !1965, !prof !1618

mem.cont6206:                                     ; preds = %cusan_warn6205, %mem.cont6175
  store i32 0, ptr %cusan_rawPtr6179, align 4, !dbg !1965, !origUse1 !1966, !cusan_instrumented !1604
  br label %588, !dbg !1967

588:                                              ; preds = %mem.cont6492, %mem.cont6206
  %cusan_ptrInt6207 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr219 to i64, !dbg !1968
  %cusan_isInvalidPtr6208 = icmp uge i64 %cusan_ptrInt6207, -9223372036854775808, !dbg !1968
  %cusan_rawPtrInt6209 = and i64 %cusan_ptrInt6207, -1152640029630136321, !dbg !1968
  %cusan_rawPtr6210 = inttoptr i64 %cusan_rawPtrInt6209 to ptr, !dbg !1968
  %cusan_isLocalShifted6211 = lshr i64 %cusan_ptrInt6207, 48, !dbg !1968
  %cusan_isLocal6212 = and i64 %cusan_isLocalShifted6211, 1, !dbg !1968
  %cusan_dynOff6213 = mul i64 %cusan_isLocal6212, 8, !dbg !1968
  %cusan_dynOff6214 = add i64 %cusan_dynOff6213, 41, !dbg !1968
  %cusan_ptrEpoch6215 = lshr i64 %cusan_ptrInt6207, 54, !dbg !1968
  %cusan_ptrEpochCast6216 = trunc i64 %cusan_ptrEpoch6215 to i8, !dbg !1968
  %cusan_isEpochInvalid6217 = icmp ugt i8 %cusan_ptrEpochCast6216, %cusan_epochRem, !dbg !1968
  %cusan_isLocali16218 = trunc i64 %cusan_isLocal6212 to i1, !dbg !1968
  %cusan_isEpochInvalidOrPtr6219 = and i1 %cusan_isEpochInvalid6217, %cusan_isLocali16218, !dbg !1968
  %cusan_tagPart6220 = lshr i64 %cusan_ptrInt6207, %cusan_dynOff6214, !dbg !1968
  %cusan_tag6221 = and i64 %cusan_tagPart6220, 63, !dbg !1968
  %cusan_alignMask6222 = shl i64 8, %cusan_tag6221, !dbg !1968
  %cusan_alignMask6223 = sub i64 %cusan_alignMask6222, 1, !dbg !1968
  %cusan_alignMask6224 = xor i64 %cusan_alignMask6223, -1, !dbg !1968
  %cusan_alignedPtrInt6225 = and i64 %cusan_rawPtrInt6209, %cusan_alignMask6224, !dbg !1968
  %cusan_alignedPtr6226 = inttoptr i64 %cusan_alignedPtrInt6225 to ptr, !dbg !1968
  %cusan_exactSize6227 = load i64, ptr %cusan_alignedPtr6226, align 8, !dbg !1968
  %cusan_bound6228 = add i64 %cusan_rawPtrInt6209, 4, !dbg !1968
  %cusan_sizeBound6229 = add i64 %cusan_alignedPtrInt6225, %cusan_exactSize6227, !dbg !1968
  %cusan_isInvalid6230 = icmp ugt i64 %cusan_bound6228, %cusan_sizeBound6229, !dbg !1968
  %cusan_accessOff6231 = sub i64 %cusan_rawPtrInt6209, %cusan_alignedPtrInt6225, !dbg !1968
  %cusan_isInvalidLeft6232 = icmp slt i64 %cusan_accessOff6231, 8, !dbg !1968
  %cusan_isInvalid6233 = or i1 %cusan_isInvalid6230, %cusan_isInvalidLeft6232, !dbg !1968
  %cusan_isInvalidFinal6234 = or i1 %cusan_isInvalid6233, %cusan_isInvalidPtr6208, !dbg !1968
  %cusan_isInvalidOrEpoch6235 = or i1 %cusan_isInvalidFinal6234, %cusan_isEpochInvalidOrPtr6219, !dbg !1968
  br i1 %cusan_isInvalidOrEpoch6235, label %cusan_warn6236, label %mem.cont6237, !dbg !1968, !prof !1618

mem.cont6237:                                     ; preds = %cusan_warn6236, %588
  %589 = load i32, ptr %cusan_rawPtr6210, align 4, !dbg !1968, !origUse0 !1966, !cusan_instrumented !1604
  %590 = icmp slt i32 %589, 100, !dbg !1970
  br i1 %590, label %591, label %608, !dbg !1971

591:                                              ; preds = %mem.cont6237
  %cusan_ptrInt6238 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr99 to i64, !dbg !1972
  %cusan_isInvalidPtr6239 = icmp uge i64 %cusan_ptrInt6238, -9223372036854775808, !dbg !1972
  %cusan_rawPtrInt6240 = and i64 %cusan_ptrInt6238, -1152640029630136321, !dbg !1972
  %cusan_rawPtr6241 = inttoptr i64 %cusan_rawPtrInt6240 to ptr, !dbg !1972
  %cusan_isLocalShifted6242 = lshr i64 %cusan_ptrInt6238, 48, !dbg !1972
  %cusan_isLocal6243 = and i64 %cusan_isLocalShifted6242, 1, !dbg !1972
  %cusan_dynOff6244 = mul i64 %cusan_isLocal6243, 8, !dbg !1972
  %cusan_dynOff6245 = add i64 %cusan_dynOff6244, 41, !dbg !1972
  %cusan_ptrEpoch6246 = lshr i64 %cusan_ptrInt6238, 54, !dbg !1972
  %cusan_ptrEpochCast6247 = trunc i64 %cusan_ptrEpoch6246 to i8, !dbg !1972
  %cusan_isEpochInvalid6248 = icmp ugt i8 %cusan_ptrEpochCast6247, %cusan_epochRem, !dbg !1972
  %cusan_isLocali16249 = trunc i64 %cusan_isLocal6243 to i1, !dbg !1972
  %cusan_isEpochInvalidOrPtr6250 = and i1 %cusan_isEpochInvalid6248, %cusan_isLocali16249, !dbg !1972
  %cusan_tagPart6251 = lshr i64 %cusan_ptrInt6238, %cusan_dynOff6245, !dbg !1972
  %cusan_tag6252 = and i64 %cusan_tagPart6251, 63, !dbg !1972
  %cusan_alignMask6253 = shl i64 8, %cusan_tag6252, !dbg !1972
  %cusan_alignMask6254 = sub i64 %cusan_alignMask6253, 1, !dbg !1972
  %cusan_alignMask6255 = xor i64 %cusan_alignMask6254, -1, !dbg !1972
  %cusan_alignedPtrInt6256 = and i64 %cusan_rawPtrInt6240, %cusan_alignMask6255, !dbg !1972
  %cusan_alignedPtr6257 = inttoptr i64 %cusan_alignedPtrInt6256 to ptr, !dbg !1972
  %cusan_exactSize6258 = load i64, ptr %cusan_alignedPtr6257, align 8, !dbg !1972
  %cusan_bound6259 = add i64 %cusan_rawPtrInt6240, 8, !dbg !1972
  %cusan_sizeBound6260 = add i64 %cusan_alignedPtrInt6256, %cusan_exactSize6258, !dbg !1972
  %cusan_isInvalid6261 = icmp ugt i64 %cusan_bound6259, %cusan_sizeBound6260, !dbg !1972
  %cusan_accessOff6262 = sub i64 %cusan_rawPtrInt6240, %cusan_alignedPtrInt6256, !dbg !1972
  %cusan_isInvalidLeft6263 = icmp slt i64 %cusan_accessOff6262, 8, !dbg !1972
  %cusan_isInvalid6264 = or i1 %cusan_isInvalid6261, %cusan_isInvalidLeft6263, !dbg !1972
  %cusan_isInvalidFinal6265 = or i1 %cusan_isInvalid6264, %cusan_isInvalidPtr6239, !dbg !1972
  %cusan_isInvalidOrEpoch6266 = or i1 %cusan_isInvalidFinal6265, %cusan_isEpochInvalidOrPtr6250, !dbg !1972
  br i1 %cusan_isInvalidOrEpoch6266, label %cusan_warn6267, label %mem.cont6268, !dbg !1972, !prof !1618

mem.cont6268:                                     ; preds = %cusan_warn6267, %591
  %592 = load ptr, ptr %cusan_rawPtr6241, align 8, !dbg !1972, !origUse0 !1673, !cusan_instrumented !1604
  %cusan_ptrInt6269 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr219 to i64, !dbg !1974
  %cusan_isInvalidPtr6270 = icmp uge i64 %cusan_ptrInt6269, -9223372036854775808, !dbg !1974
  %cusan_rawPtrInt6271 = and i64 %cusan_ptrInt6269, -1152640029630136321, !dbg !1974
  %cusan_rawPtr6272 = inttoptr i64 %cusan_rawPtrInt6271 to ptr, !dbg !1974
  %cusan_isLocalShifted6273 = lshr i64 %cusan_ptrInt6269, 48, !dbg !1974
  %cusan_isLocal6274 = and i64 %cusan_isLocalShifted6273, 1, !dbg !1974
  %cusan_dynOff6275 = mul i64 %cusan_isLocal6274, 8, !dbg !1974
  %cusan_dynOff6276 = add i64 %cusan_dynOff6275, 41, !dbg !1974
  %cusan_ptrEpoch6277 = lshr i64 %cusan_ptrInt6269, 54, !dbg !1974
  %cusan_ptrEpochCast6278 = trunc i64 %cusan_ptrEpoch6277 to i8, !dbg !1974
  %cusan_isEpochInvalid6279 = icmp ugt i8 %cusan_ptrEpochCast6278, %cusan_epochRem, !dbg !1974
  %cusan_isLocali16280 = trunc i64 %cusan_isLocal6274 to i1, !dbg !1974
  %cusan_isEpochInvalidOrPtr6281 = and i1 %cusan_isEpochInvalid6279, %cusan_isLocali16280, !dbg !1974
  %cusan_tagPart6282 = lshr i64 %cusan_ptrInt6269, %cusan_dynOff6276, !dbg !1974
  %cusan_tag6283 = and i64 %cusan_tagPart6282, 63, !dbg !1974
  %cusan_alignMask6284 = shl i64 8, %cusan_tag6283, !dbg !1974
  %cusan_alignMask6285 = sub i64 %cusan_alignMask6284, 1, !dbg !1974
  %cusan_alignMask6286 = xor i64 %cusan_alignMask6285, -1, !dbg !1974
  %cusan_alignedPtrInt6287 = and i64 %cusan_rawPtrInt6271, %cusan_alignMask6286, !dbg !1974
  %cusan_alignedPtr6288 = inttoptr i64 %cusan_alignedPtrInt6287 to ptr, !dbg !1974
  %cusan_exactSize6289 = load i64, ptr %cusan_alignedPtr6288, align 8, !dbg !1974
  %cusan_bound6290 = add i64 %cusan_rawPtrInt6271, 4, !dbg !1974
  %cusan_sizeBound6291 = add i64 %cusan_alignedPtrInt6287, %cusan_exactSize6289, !dbg !1974
  %cusan_isInvalid6292 = icmp ugt i64 %cusan_bound6290, %cusan_sizeBound6291, !dbg !1974
  %cusan_accessOff6293 = sub i64 %cusan_rawPtrInt6271, %cusan_alignedPtrInt6287, !dbg !1974
  %cusan_isInvalidLeft6294 = icmp slt i64 %cusan_accessOff6293, 8, !dbg !1974
  %cusan_isInvalid6295 = or i1 %cusan_isInvalid6292, %cusan_isInvalidLeft6294, !dbg !1974
  %cusan_isInvalidFinal6296 = or i1 %cusan_isInvalid6295, %cusan_isInvalidPtr6270, !dbg !1974
  %cusan_isInvalidOrEpoch6297 = or i1 %cusan_isInvalidFinal6296, %cusan_isEpochInvalidOrPtr6281, !dbg !1974
  br i1 %cusan_isInvalidOrEpoch6297, label %cusan_warn6298, label %mem.cont6299, !dbg !1974, !prof !1618

mem.cont6299:                                     ; preds = %cusan_warn6298, %mem.cont6268
  %593 = load i32, ptr %cusan_rawPtr6272, align 4, !dbg !1974, !origUse0 !1966, !cusan_instrumented !1604
  %594 = sext i32 %593 to i64, !dbg !1972
  %595 = getelementptr inbounds double, ptr %592, i64 %594, !dbg !1972
  %cusan_origPtrInt717 = ptrtoint ptr %592 to i64, !dbg !1972
  %cusan_gepPtrInt718 = ptrtoint ptr %595 to i64, !dbg !1972
  %cusan_isLocalShifted719 = lshr i64 %cusan_origPtrInt717, 48, !dbg !1972
  %cusan_isLocal720 = and i64 %cusan_isLocalShifted719, 1, !dbg !1972
  %cusan_dynOff721 = mul i64 %cusan_isLocal720, 8, !dbg !1972
  %cusan_dynOff722 = add i64 %cusan_dynOff721, 41, !dbg !1972
  %cusan_tagPart723 = lshr i64 %cusan_origPtrInt717, %cusan_dynOff722, !dbg !1972
  %cusan_tag724 = and i64 %cusan_tagPart723, 63, !dbg !1972
  %cusan_shiftBaseSize725 = add i64 %cusan_tag724, 3, !dbg !1972
  %cusan_leastBits726 = xor i64 %cusan_origPtrInt717, %cusan_gepPtrInt718, !dbg !1972
  %cusan_isInvalid727 = lshr i64 %cusan_leastBits726, %cusan_shiftBaseSize725, !dbg !1972
  %cusan_isInvalidCmp728 = icmp ugt i64 %cusan_isInvalid727, 0, !dbg !1972
  %cusan_isInvalidZExt729 = zext i1 %cusan_isInvalidCmp728 to i64, !dbg !1972
  %cusan_isInvalidShifted730 = shl i64 %cusan_isInvalidZExt729, 63, !dbg !1972
  %cusan_newGEPInt731 = or i64 %cusan_gepPtrInt718, %cusan_isInvalidShifted730, !dbg !1972
  %cusan_newGEP732 = inttoptr i64 %cusan_newGEPInt731 to ptr, !dbg !1972
  %cusan_ptrInt6300 = ptrtoint ptr %cusan_newGEP732 to i64, !dbg !1972
  %cusan_isInvalidPtr6301 = icmp uge i64 %cusan_ptrInt6300, -9223372036854775808, !dbg !1972
  %cusan_rawPtrInt6302 = and i64 %cusan_ptrInt6300, -1152640029630136321, !dbg !1972
  %cusan_rawPtr6303 = inttoptr i64 %cusan_rawPtrInt6302 to ptr, !dbg !1972
  %cusan_isLocalShifted6304 = lshr i64 %cusan_ptrInt6300, 48, !dbg !1972
  %cusan_isLocal6305 = and i64 %cusan_isLocalShifted6304, 1, !dbg !1972
  %cusan_dynOff6306 = mul i64 %cusan_isLocal6305, 8, !dbg !1972
  %cusan_dynOff6307 = add i64 %cusan_dynOff6306, 41, !dbg !1972
  %cusan_ptrEpoch6308 = lshr i64 %cusan_ptrInt6300, 54, !dbg !1972
  %cusan_ptrEpochCast6309 = trunc i64 %cusan_ptrEpoch6308 to i8, !dbg !1972
  %cusan_isEpochInvalid6310 = icmp ugt i8 %cusan_ptrEpochCast6309, %cusan_epochRem, !dbg !1972
  %cusan_isLocali16311 = trunc i64 %cusan_isLocal6305 to i1, !dbg !1972
  %cusan_isEpochInvalidOrPtr6312 = and i1 %cusan_isEpochInvalid6310, %cusan_isLocali16311, !dbg !1972
  %cusan_tagPart6313 = lshr i64 %cusan_ptrInt6300, %cusan_dynOff6307, !dbg !1972
  %cusan_tag6314 = and i64 %cusan_tagPart6313, 63, !dbg !1972
  %cusan_alignMask6315 = shl i64 8, %cusan_tag6314, !dbg !1972
  %cusan_alignMask6316 = sub i64 %cusan_alignMask6315, 1, !dbg !1972
  %cusan_alignMask6317 = xor i64 %cusan_alignMask6316, -1, !dbg !1972
  %cusan_alignedPtrInt6318 = and i64 %cusan_rawPtrInt6302, %cusan_alignMask6317, !dbg !1972
  %cusan_alignedPtr6319 = inttoptr i64 %cusan_alignedPtrInt6318 to ptr, !dbg !1972
  %cusan_exactSize6320 = load i64, ptr %cusan_alignedPtr6319, align 8, !dbg !1972
  %cusan_bound6321 = add i64 %cusan_rawPtrInt6302, 8, !dbg !1972
  %cusan_sizeBound6322 = add i64 %cusan_alignedPtrInt6318, %cusan_exactSize6320, !dbg !1972
  %cusan_isInvalid6323 = icmp ugt i64 %cusan_bound6321, %cusan_sizeBound6322, !dbg !1972
  %cusan_accessOff6324 = sub i64 %cusan_rawPtrInt6302, %cusan_alignedPtrInt6318, !dbg !1972
  %cusan_isInvalidLeft6325 = icmp slt i64 %cusan_accessOff6324, 8, !dbg !1972
  %cusan_isInvalid6326 = or i1 %cusan_isInvalid6323, %cusan_isInvalidLeft6325, !dbg !1972
  %cusan_isInvalidFinal6327 = or i1 %cusan_isInvalid6326, %cusan_isInvalidPtr6301, !dbg !1972
  %cusan_isInvalidOrEpoch6328 = or i1 %cusan_isInvalidFinal6327, %cusan_isEpochInvalidOrPtr6312, !dbg !1972
  br i1 %cusan_isInvalidOrEpoch6328, label %cusan_warn6329, label %mem.cont6330, !dbg !1972, !prof !1618

mem.cont6330:                                     ; preds = %cusan_warn6329, %mem.cont6299
  %596 = load double, ptr %cusan_rawPtr6303, align 8, !dbg !1972, !cusan_instrumented !1604
  %cusan_ptrInt6331 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr219 to i64, !dbg !1975
  %cusan_isInvalidPtr6332 = icmp uge i64 %cusan_ptrInt6331, -9223372036854775808, !dbg !1975
  %cusan_rawPtrInt6333 = and i64 %cusan_ptrInt6331, -1152640029630136321, !dbg !1975
  %cusan_rawPtr6334 = inttoptr i64 %cusan_rawPtrInt6333 to ptr, !dbg !1975
  %cusan_isLocalShifted6335 = lshr i64 %cusan_ptrInt6331, 48, !dbg !1975
  %cusan_isLocal6336 = and i64 %cusan_isLocalShifted6335, 1, !dbg !1975
  %cusan_dynOff6337 = mul i64 %cusan_isLocal6336, 8, !dbg !1975
  %cusan_dynOff6338 = add i64 %cusan_dynOff6337, 41, !dbg !1975
  %cusan_ptrEpoch6339 = lshr i64 %cusan_ptrInt6331, 54, !dbg !1975
  %cusan_ptrEpochCast6340 = trunc i64 %cusan_ptrEpoch6339 to i8, !dbg !1975
  %cusan_isEpochInvalid6341 = icmp ugt i8 %cusan_ptrEpochCast6340, %cusan_epochRem, !dbg !1975
  %cusan_isLocali16342 = trunc i64 %cusan_isLocal6336 to i1, !dbg !1975
  %cusan_isEpochInvalidOrPtr6343 = and i1 %cusan_isEpochInvalid6341, %cusan_isLocali16342, !dbg !1975
  %cusan_tagPart6344 = lshr i64 %cusan_ptrInt6331, %cusan_dynOff6338, !dbg !1975
  %cusan_tag6345 = and i64 %cusan_tagPart6344, 63, !dbg !1975
  %cusan_alignMask6346 = shl i64 8, %cusan_tag6345, !dbg !1975
  %cusan_alignMask6347 = sub i64 %cusan_alignMask6346, 1, !dbg !1975
  %cusan_alignMask6348 = xor i64 %cusan_alignMask6347, -1, !dbg !1975
  %cusan_alignedPtrInt6349 = and i64 %cusan_rawPtrInt6333, %cusan_alignMask6348, !dbg !1975
  %cusan_alignedPtr6350 = inttoptr i64 %cusan_alignedPtrInt6349 to ptr, !dbg !1975
  %cusan_exactSize6351 = load i64, ptr %cusan_alignedPtr6350, align 8, !dbg !1975
  %cusan_bound6352 = add i64 %cusan_rawPtrInt6333, 4, !dbg !1975
  %cusan_sizeBound6353 = add i64 %cusan_alignedPtrInt6349, %cusan_exactSize6351, !dbg !1975
  %cusan_isInvalid6354 = icmp ugt i64 %cusan_bound6352, %cusan_sizeBound6353, !dbg !1975
  %cusan_accessOff6355 = sub i64 %cusan_rawPtrInt6333, %cusan_alignedPtrInt6349, !dbg !1975
  %cusan_isInvalidLeft6356 = icmp slt i64 %cusan_accessOff6355, 8, !dbg !1975
  %cusan_isInvalid6357 = or i1 %cusan_isInvalid6354, %cusan_isInvalidLeft6356, !dbg !1975
  %cusan_isInvalidFinal6358 = or i1 %cusan_isInvalid6357, %cusan_isInvalidPtr6332, !dbg !1975
  %cusan_isInvalidOrEpoch6359 = or i1 %cusan_isInvalidFinal6358, %cusan_isEpochInvalidOrPtr6343, !dbg !1975
  br i1 %cusan_isInvalidOrEpoch6359, label %cusan_warn6360, label %mem.cont6361, !dbg !1975, !prof !1618

mem.cont6361:                                     ; preds = %cusan_warn6360, %mem.cont6330
  %597 = load i32, ptr %cusan_rawPtr6334, align 4, !dbg !1975, !origUse0 !1966, !cusan_instrumented !1604
  %598 = sext i32 %597 to i64, !dbg !1976
  %599 = getelementptr inbounds [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr), i64 0, i64 %598, !dbg !1976
  %cusan_lowerV6362 = ptrtoint ptr %599 to i64, !dbg !1976
  %600 = add i64 %cusan_lowerV6362, 8, !dbg !1976
  %cusan_isInvalidRight6363 = icmp ugt i64 %600, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), i64 800), !dbg !1976
  %cusan_accessOff6364 = sub i64 %cusan_lowerV6362, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_E1u to ptr) to i64), !dbg !1976
  %cusan_isInvalidLeft6365 = icmp slt i64 %cusan_accessOff6364, 0, !dbg !1976
  %cusan_isInvalid6366 = or i1 %cusan_isInvalidRight6363, %cusan_isInvalidLeft6365, !dbg !1976
  br i1 %cusan_isInvalid6366, label %cusan_warn6367, label %mem.cont6368, !dbg !1976, !prof !1618

mem.cont6368:                                     ; preds = %cusan_warn6367, %mem.cont6361
  %601 = load double, ptr %599, align 8, !dbg !1976
  %602 = fmul contract double %596, %601, !dbg !1977
  %cusan_ptrInt6369 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr213 to i64, !dbg !1978
  %cusan_isInvalidPtr6370 = icmp uge i64 %cusan_ptrInt6369, -9223372036854775808, !dbg !1978
  %cusan_rawPtrInt6371 = and i64 %cusan_ptrInt6369, -1152640029630136321, !dbg !1978
  %cusan_rawPtr6372 = inttoptr i64 %cusan_rawPtrInt6371 to ptr, !dbg !1978
  %cusan_isLocalShifted6373 = lshr i64 %cusan_ptrInt6369, 48, !dbg !1978
  %cusan_isLocal6374 = and i64 %cusan_isLocalShifted6373, 1, !dbg !1978
  %cusan_dynOff6375 = mul i64 %cusan_isLocal6374, 8, !dbg !1978
  %cusan_dynOff6376 = add i64 %cusan_dynOff6375, 41, !dbg !1978
  %cusan_ptrEpoch6377 = lshr i64 %cusan_ptrInt6369, 54, !dbg !1978
  %cusan_ptrEpochCast6378 = trunc i64 %cusan_ptrEpoch6377 to i8, !dbg !1978
  %cusan_isEpochInvalid6379 = icmp ugt i8 %cusan_ptrEpochCast6378, %cusan_epochRem, !dbg !1978
  %cusan_isLocali16380 = trunc i64 %cusan_isLocal6374 to i1, !dbg !1978
  %cusan_isEpochInvalidOrPtr6381 = and i1 %cusan_isEpochInvalid6379, %cusan_isLocali16380, !dbg !1978
  %cusan_tagPart6382 = lshr i64 %cusan_ptrInt6369, %cusan_dynOff6376, !dbg !1978
  %cusan_tag6383 = and i64 %cusan_tagPart6382, 63, !dbg !1978
  %cusan_alignMask6384 = shl i64 8, %cusan_tag6383, !dbg !1978
  %cusan_alignMask6385 = sub i64 %cusan_alignMask6384, 1, !dbg !1978
  %cusan_alignMask6386 = xor i64 %cusan_alignMask6385, -1, !dbg !1978
  %cusan_alignedPtrInt6387 = and i64 %cusan_rawPtrInt6371, %cusan_alignMask6386, !dbg !1978
  %cusan_alignedPtr6388 = inttoptr i64 %cusan_alignedPtrInt6387 to ptr, !dbg !1978
  %cusan_exactSize6389 = load i64, ptr %cusan_alignedPtr6388, align 8, !dbg !1978
  %cusan_bound6390 = add i64 %cusan_rawPtrInt6371, 8, !dbg !1978
  %cusan_sizeBound6391 = add i64 %cusan_alignedPtrInt6387, %cusan_exactSize6389, !dbg !1978
  %cusan_isInvalid6392 = icmp ugt i64 %cusan_bound6390, %cusan_sizeBound6391, !dbg !1978
  %cusan_accessOff6393 = sub i64 %cusan_rawPtrInt6371, %cusan_alignedPtrInt6387, !dbg !1978
  %cusan_isInvalidLeft6394 = icmp slt i64 %cusan_accessOff6393, 8, !dbg !1978
  %cusan_isInvalid6395 = or i1 %cusan_isInvalid6392, %cusan_isInvalidLeft6394, !dbg !1978
  %cusan_isInvalidFinal6396 = or i1 %cusan_isInvalid6395, %cusan_isInvalidPtr6370, !dbg !1978
  %cusan_isInvalidOrEpoch6397 = or i1 %cusan_isInvalidFinal6396, %cusan_isEpochInvalidOrPtr6381, !dbg !1978
  br i1 %cusan_isInvalidOrEpoch6397, label %cusan_warn6398, label %mem.cont6399, !dbg !1978, !prof !1618

mem.cont6399:                                     ; preds = %cusan_warn6398, %mem.cont6368
  %603 = load double, ptr %cusan_rawPtr6372, align 8, !dbg !1978, !origUse0 !1962, !cusan_instrumented !1604
  %604 = fadd contract double %603, %602, !dbg !1978
  %cusan_ptrInt6400 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr213 to i64, !dbg !1978
  %cusan_isInvalidPtr6401 = icmp uge i64 %cusan_ptrInt6400, -9223372036854775808, !dbg !1978
  %cusan_rawPtrInt6402 = and i64 %cusan_ptrInt6400, -1152640029630136321, !dbg !1978
  %cusan_rawPtr6403 = inttoptr i64 %cusan_rawPtrInt6402 to ptr, !dbg !1978
  %cusan_isLocalShifted6404 = lshr i64 %cusan_ptrInt6400, 48, !dbg !1978
  %cusan_isLocal6405 = and i64 %cusan_isLocalShifted6404, 1, !dbg !1978
  %cusan_dynOff6406 = mul i64 %cusan_isLocal6405, 8, !dbg !1978
  %cusan_dynOff6407 = add i64 %cusan_dynOff6406, 41, !dbg !1978
  %cusan_ptrEpoch6408 = lshr i64 %cusan_ptrInt6400, 54, !dbg !1978
  %cusan_ptrEpochCast6409 = trunc i64 %cusan_ptrEpoch6408 to i8, !dbg !1978
  %cusan_isEpochInvalid6410 = icmp ugt i8 %cusan_ptrEpochCast6409, %cusan_epochRem, !dbg !1978
  %cusan_isLocali16411 = trunc i64 %cusan_isLocal6405 to i1, !dbg !1978
  %cusan_isEpochInvalidOrPtr6412 = and i1 %cusan_isEpochInvalid6410, %cusan_isLocali16411, !dbg !1978
  %cusan_tagPart6413 = lshr i64 %cusan_ptrInt6400, %cusan_dynOff6407, !dbg !1978
  %cusan_tag6414 = and i64 %cusan_tagPart6413, 63, !dbg !1978
  %cusan_alignMask6415 = shl i64 8, %cusan_tag6414, !dbg !1978
  %cusan_alignMask6416 = sub i64 %cusan_alignMask6415, 1, !dbg !1978
  %cusan_alignMask6417 = xor i64 %cusan_alignMask6416, -1, !dbg !1978
  %cusan_alignedPtrInt6418 = and i64 %cusan_rawPtrInt6402, %cusan_alignMask6417, !dbg !1978
  %cusan_alignedPtr6419 = inttoptr i64 %cusan_alignedPtrInt6418 to ptr, !dbg !1978
  %cusan_exactSize6420 = load i64, ptr %cusan_alignedPtr6419, align 8, !dbg !1978
  %cusan_bound6421 = add i64 %cusan_rawPtrInt6402, 8, !dbg !1978
  %cusan_sizeBound6422 = add i64 %cusan_alignedPtrInt6418, %cusan_exactSize6420, !dbg !1978
  %cusan_isInvalid6423 = icmp ugt i64 %cusan_bound6421, %cusan_sizeBound6422, !dbg !1978
  %cusan_accessOff6424 = sub i64 %cusan_rawPtrInt6402, %cusan_alignedPtrInt6418, !dbg !1978
  %cusan_isInvalidLeft6425 = icmp slt i64 %cusan_accessOff6424, 8, !dbg !1978
  %cusan_isInvalid6426 = or i1 %cusan_isInvalid6423, %cusan_isInvalidLeft6425, !dbg !1978
  %cusan_isInvalidFinal6427 = or i1 %cusan_isInvalid6426, %cusan_isInvalidPtr6401, !dbg !1978
  %cusan_isInvalidOrEpoch6428 = or i1 %cusan_isInvalidFinal6427, %cusan_isEpochInvalidOrPtr6412, !dbg !1978
  br i1 %cusan_isInvalidOrEpoch6428, label %cusan_warn6429, label %mem.cont6430, !dbg !1978, !prof !1618

mem.cont6430:                                     ; preds = %cusan_warn6429, %mem.cont6399
  store double %604, ptr %cusan_rawPtr6403, align 8, !dbg !1978, !origUse1 !1962, !cusan_instrumented !1604
  br label %605, !dbg !1979

605:                                              ; preds = %mem.cont6430
  %cusan_ptrInt6431 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr219 to i64, !dbg !1980
  %cusan_isInvalidPtr6432 = icmp uge i64 %cusan_ptrInt6431, -9223372036854775808, !dbg !1980
  %cusan_rawPtrInt6433 = and i64 %cusan_ptrInt6431, -1152640029630136321, !dbg !1980
  %cusan_rawPtr6434 = inttoptr i64 %cusan_rawPtrInt6433 to ptr, !dbg !1980
  %cusan_isLocalShifted6435 = lshr i64 %cusan_ptrInt6431, 48, !dbg !1980
  %cusan_isLocal6436 = and i64 %cusan_isLocalShifted6435, 1, !dbg !1980
  %cusan_dynOff6437 = mul i64 %cusan_isLocal6436, 8, !dbg !1980
  %cusan_dynOff6438 = add i64 %cusan_dynOff6437, 41, !dbg !1980
  %cusan_ptrEpoch6439 = lshr i64 %cusan_ptrInt6431, 54, !dbg !1980
  %cusan_ptrEpochCast6440 = trunc i64 %cusan_ptrEpoch6439 to i8, !dbg !1980
  %cusan_isEpochInvalid6441 = icmp ugt i8 %cusan_ptrEpochCast6440, %cusan_epochRem, !dbg !1980
  %cusan_isLocali16442 = trunc i64 %cusan_isLocal6436 to i1, !dbg !1980
  %cusan_isEpochInvalidOrPtr6443 = and i1 %cusan_isEpochInvalid6441, %cusan_isLocali16442, !dbg !1980
  %cusan_tagPart6444 = lshr i64 %cusan_ptrInt6431, %cusan_dynOff6438, !dbg !1980
  %cusan_tag6445 = and i64 %cusan_tagPart6444, 63, !dbg !1980
  %cusan_alignMask6446 = shl i64 8, %cusan_tag6445, !dbg !1980
  %cusan_alignMask6447 = sub i64 %cusan_alignMask6446, 1, !dbg !1980
  %cusan_alignMask6448 = xor i64 %cusan_alignMask6447, -1, !dbg !1980
  %cusan_alignedPtrInt6449 = and i64 %cusan_rawPtrInt6433, %cusan_alignMask6448, !dbg !1980
  %cusan_alignedPtr6450 = inttoptr i64 %cusan_alignedPtrInt6449 to ptr, !dbg !1980
  %cusan_exactSize6451 = load i64, ptr %cusan_alignedPtr6450, align 8, !dbg !1980
  %cusan_bound6452 = add i64 %cusan_rawPtrInt6433, 4, !dbg !1980
  %cusan_sizeBound6453 = add i64 %cusan_alignedPtrInt6449, %cusan_exactSize6451, !dbg !1980
  %cusan_isInvalid6454 = icmp ugt i64 %cusan_bound6452, %cusan_sizeBound6453, !dbg !1980
  %cusan_accessOff6455 = sub i64 %cusan_rawPtrInt6433, %cusan_alignedPtrInt6449, !dbg !1980
  %cusan_isInvalidLeft6456 = icmp slt i64 %cusan_accessOff6455, 8, !dbg !1980
  %cusan_isInvalid6457 = or i1 %cusan_isInvalid6454, %cusan_isInvalidLeft6456, !dbg !1980
  %cusan_isInvalidFinal6458 = or i1 %cusan_isInvalid6457, %cusan_isInvalidPtr6432, !dbg !1980
  %cusan_isInvalidOrEpoch6459 = or i1 %cusan_isInvalidFinal6458, %cusan_isEpochInvalidOrPtr6443, !dbg !1980
  br i1 %cusan_isInvalidOrEpoch6459, label %cusan_warn6460, label %mem.cont6461, !dbg !1980, !prof !1618

mem.cont6461:                                     ; preds = %cusan_warn6460, %605
  %606 = load i32, ptr %cusan_rawPtr6434, align 4, !dbg !1980, !origUse0 !1966, !cusan_instrumented !1604
  %607 = add nsw i32 %606, 1, !dbg !1980
  %cusan_ptrInt6462 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr219 to i64, !dbg !1980
  %cusan_isInvalidPtr6463 = icmp uge i64 %cusan_ptrInt6462, -9223372036854775808, !dbg !1980
  %cusan_rawPtrInt6464 = and i64 %cusan_ptrInt6462, -1152640029630136321, !dbg !1980
  %cusan_rawPtr6465 = inttoptr i64 %cusan_rawPtrInt6464 to ptr, !dbg !1980
  %cusan_isLocalShifted6466 = lshr i64 %cusan_ptrInt6462, 48, !dbg !1980
  %cusan_isLocal6467 = and i64 %cusan_isLocalShifted6466, 1, !dbg !1980
  %cusan_dynOff6468 = mul i64 %cusan_isLocal6467, 8, !dbg !1980
  %cusan_dynOff6469 = add i64 %cusan_dynOff6468, 41, !dbg !1980
  %cusan_ptrEpoch6470 = lshr i64 %cusan_ptrInt6462, 54, !dbg !1980
  %cusan_ptrEpochCast6471 = trunc i64 %cusan_ptrEpoch6470 to i8, !dbg !1980
  %cusan_isEpochInvalid6472 = icmp ugt i8 %cusan_ptrEpochCast6471, %cusan_epochRem, !dbg !1980
  %cusan_isLocali16473 = trunc i64 %cusan_isLocal6467 to i1, !dbg !1980
  %cusan_isEpochInvalidOrPtr6474 = and i1 %cusan_isEpochInvalid6472, %cusan_isLocali16473, !dbg !1980
  %cusan_tagPart6475 = lshr i64 %cusan_ptrInt6462, %cusan_dynOff6469, !dbg !1980
  %cusan_tag6476 = and i64 %cusan_tagPart6475, 63, !dbg !1980
  %cusan_alignMask6477 = shl i64 8, %cusan_tag6476, !dbg !1980
  %cusan_alignMask6478 = sub i64 %cusan_alignMask6477, 1, !dbg !1980
  %cusan_alignMask6479 = xor i64 %cusan_alignMask6478, -1, !dbg !1980
  %cusan_alignedPtrInt6480 = and i64 %cusan_rawPtrInt6464, %cusan_alignMask6479, !dbg !1980
  %cusan_alignedPtr6481 = inttoptr i64 %cusan_alignedPtrInt6480 to ptr, !dbg !1980
  %cusan_exactSize6482 = load i64, ptr %cusan_alignedPtr6481, align 8, !dbg !1980
  %cusan_bound6483 = add i64 %cusan_rawPtrInt6464, 4, !dbg !1980
  %cusan_sizeBound6484 = add i64 %cusan_alignedPtrInt6480, %cusan_exactSize6482, !dbg !1980
  %cusan_isInvalid6485 = icmp ugt i64 %cusan_bound6483, %cusan_sizeBound6484, !dbg !1980
  %cusan_accessOff6486 = sub i64 %cusan_rawPtrInt6464, %cusan_alignedPtrInt6480, !dbg !1980
  %cusan_isInvalidLeft6487 = icmp slt i64 %cusan_accessOff6486, 8, !dbg !1980
  %cusan_isInvalid6488 = or i1 %cusan_isInvalid6485, %cusan_isInvalidLeft6487, !dbg !1980
  %cusan_isInvalidFinal6489 = or i1 %cusan_isInvalid6488, %cusan_isInvalidPtr6463, !dbg !1980
  %cusan_isInvalidOrEpoch6490 = or i1 %cusan_isInvalidFinal6489, %cusan_isEpochInvalidOrPtr6474, !dbg !1980
  br i1 %cusan_isInvalidOrEpoch6490, label %cusan_warn6491, label %mem.cont6492, !dbg !1980, !prof !1618

mem.cont6492:                                     ; preds = %cusan_warn6491, %mem.cont6461
  store i32 %607, ptr %cusan_rawPtr6465, align 4, !dbg !1980, !origUse1 !1966, !cusan_instrumented !1604
  br label %588, !dbg !1981, !llvm.loop !1982

608:                                              ; preds = %mem.cont6237
  %cusan_ptrInt6493 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr213 to i64, !dbg !1984
  %cusan_isInvalidPtr6494 = icmp uge i64 %cusan_ptrInt6493, -9223372036854775808, !dbg !1984
  %cusan_rawPtrInt6495 = and i64 %cusan_ptrInt6493, -1152640029630136321, !dbg !1984
  %cusan_rawPtr6496 = inttoptr i64 %cusan_rawPtrInt6495 to ptr, !dbg !1984
  %cusan_isLocalShifted6497 = lshr i64 %cusan_ptrInt6493, 48, !dbg !1984
  %cusan_isLocal6498 = and i64 %cusan_isLocalShifted6497, 1, !dbg !1984
  %cusan_dynOff6499 = mul i64 %cusan_isLocal6498, 8, !dbg !1984
  %cusan_dynOff6500 = add i64 %cusan_dynOff6499, 41, !dbg !1984
  %cusan_ptrEpoch6501 = lshr i64 %cusan_ptrInt6493, 54, !dbg !1984
  %cusan_ptrEpochCast6502 = trunc i64 %cusan_ptrEpoch6501 to i8, !dbg !1984
  %cusan_isEpochInvalid6503 = icmp ugt i8 %cusan_ptrEpochCast6502, %cusan_epochRem, !dbg !1984
  %cusan_isLocali16504 = trunc i64 %cusan_isLocal6498 to i1, !dbg !1984
  %cusan_isEpochInvalidOrPtr6505 = and i1 %cusan_isEpochInvalid6503, %cusan_isLocali16504, !dbg !1984
  %cusan_tagPart6506 = lshr i64 %cusan_ptrInt6493, %cusan_dynOff6500, !dbg !1984
  %cusan_tag6507 = and i64 %cusan_tagPart6506, 63, !dbg !1984
  %cusan_alignMask6508 = shl i64 8, %cusan_tag6507, !dbg !1984
  %cusan_alignMask6509 = sub i64 %cusan_alignMask6508, 1, !dbg !1984
  %cusan_alignMask6510 = xor i64 %cusan_alignMask6509, -1, !dbg !1984
  %cusan_alignedPtrInt6511 = and i64 %cusan_rawPtrInt6495, %cusan_alignMask6510, !dbg !1984
  %cusan_alignedPtr6512 = inttoptr i64 %cusan_alignedPtrInt6511 to ptr, !dbg !1984
  %cusan_exactSize6513 = load i64, ptr %cusan_alignedPtr6512, align 8, !dbg !1984
  %cusan_bound6514 = add i64 %cusan_rawPtrInt6495, 8, !dbg !1984
  %cusan_sizeBound6515 = add i64 %cusan_alignedPtrInt6511, %cusan_exactSize6513, !dbg !1984
  %cusan_isInvalid6516 = icmp ugt i64 %cusan_bound6514, %cusan_sizeBound6515, !dbg !1984
  %cusan_accessOff6517 = sub i64 %cusan_rawPtrInt6495, %cusan_alignedPtrInt6511, !dbg !1984
  %cusan_isInvalidLeft6518 = icmp slt i64 %cusan_accessOff6517, 8, !dbg !1984
  %cusan_isInvalid6519 = or i1 %cusan_isInvalid6516, %cusan_isInvalidLeft6518, !dbg !1984
  %cusan_isInvalidFinal6520 = or i1 %cusan_isInvalid6519, %cusan_isInvalidPtr6494, !dbg !1984
  %cusan_isInvalidOrEpoch6521 = or i1 %cusan_isInvalidFinal6520, %cusan_isEpochInvalidOrPtr6505, !dbg !1984
  br i1 %cusan_isInvalidOrEpoch6521, label %cusan_warn6522, label %mem.cont6523, !dbg !1984, !prof !1618

mem.cont6523:                                     ; preds = %cusan_warn6522, %608
  %609 = load double, ptr %cusan_rawPtr6496, align 8, !dbg !1984, !origUse0 !1962, !cusan_instrumented !1604
  %cusan_ptrInt6524 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr111 to i64, !dbg !1985
  %cusan_isInvalidPtr6525 = icmp uge i64 %cusan_ptrInt6524, -9223372036854775808, !dbg !1985
  %cusan_rawPtrInt6526 = and i64 %cusan_ptrInt6524, -1152640029630136321, !dbg !1985
  %cusan_rawPtr6527 = inttoptr i64 %cusan_rawPtrInt6526 to ptr, !dbg !1985
  %cusan_isLocalShifted6528 = lshr i64 %cusan_ptrInt6524, 48, !dbg !1985
  %cusan_isLocal6529 = and i64 %cusan_isLocalShifted6528, 1, !dbg !1985
  %cusan_dynOff6530 = mul i64 %cusan_isLocal6529, 8, !dbg !1985
  %cusan_dynOff6531 = add i64 %cusan_dynOff6530, 41, !dbg !1985
  %cusan_ptrEpoch6532 = lshr i64 %cusan_ptrInt6524, 54, !dbg !1985
  %cusan_ptrEpochCast6533 = trunc i64 %cusan_ptrEpoch6532 to i8, !dbg !1985
  %cusan_isEpochInvalid6534 = icmp ugt i8 %cusan_ptrEpochCast6533, %cusan_epochRem, !dbg !1985
  %cusan_isLocali16535 = trunc i64 %cusan_isLocal6529 to i1, !dbg !1985
  %cusan_isEpochInvalidOrPtr6536 = and i1 %cusan_isEpochInvalid6534, %cusan_isLocali16535, !dbg !1985
  %cusan_tagPart6537 = lshr i64 %cusan_ptrInt6524, %cusan_dynOff6531, !dbg !1985
  %cusan_tag6538 = and i64 %cusan_tagPart6537, 63, !dbg !1985
  %cusan_alignMask6539 = shl i64 8, %cusan_tag6538, !dbg !1985
  %cusan_alignMask6540 = sub i64 %cusan_alignMask6539, 1, !dbg !1985
  %cusan_alignMask6541 = xor i64 %cusan_alignMask6540, -1, !dbg !1985
  %cusan_alignedPtrInt6542 = and i64 %cusan_rawPtrInt6526, %cusan_alignMask6541, !dbg !1985
  %cusan_alignedPtr6543 = inttoptr i64 %cusan_alignedPtrInt6542 to ptr, !dbg !1985
  %cusan_exactSize6544 = load i64, ptr %cusan_alignedPtr6543, align 8, !dbg !1985
  %cusan_bound6545 = add i64 %cusan_rawPtrInt6526, 8, !dbg !1985
  %cusan_sizeBound6546 = add i64 %cusan_alignedPtrInt6542, %cusan_exactSize6544, !dbg !1985
  %cusan_isInvalid6547 = icmp ugt i64 %cusan_bound6545, %cusan_sizeBound6546, !dbg !1985
  %cusan_accessOff6548 = sub i64 %cusan_rawPtrInt6526, %cusan_alignedPtrInt6542, !dbg !1985
  %cusan_isInvalidLeft6549 = icmp slt i64 %cusan_accessOff6548, 8, !dbg !1985
  %cusan_isInvalid6550 = or i1 %cusan_isInvalid6547, %cusan_isInvalidLeft6549, !dbg !1985
  %cusan_isInvalidFinal6551 = or i1 %cusan_isInvalid6550, %cusan_isInvalidPtr6525, !dbg !1985
  %cusan_isInvalidOrEpoch6552 = or i1 %cusan_isInvalidFinal6551, %cusan_isEpochInvalidOrPtr6536, !dbg !1985
  br i1 %cusan_isInvalidOrEpoch6552, label %cusan_warn6553, label %mem.cont6554, !dbg !1985, !prof !1618

mem.cont6554:                                     ; preds = %cusan_warn6553, %mem.cont6523
  %610 = load ptr, ptr %cusan_rawPtr6527, align 8, !dbg !1985, !origUse0 !1679, !cusan_instrumented !1604
  %611 = getelementptr inbounds nuw double, ptr %610, i64 1, !dbg !1985
  %cusan_origPtrInt733 = ptrtoint ptr %610 to i64, !dbg !1986
  %cusan_gepPtrInt734 = ptrtoint ptr %611 to i64, !dbg !1986
  %cusan_isLocalShifted735 = lshr i64 %cusan_origPtrInt733, 48, !dbg !1986
  %cusan_isLocal736 = and i64 %cusan_isLocalShifted735, 1, !dbg !1986
  %cusan_dynOff737 = mul i64 %cusan_isLocal736, 8, !dbg !1986
  %cusan_dynOff738 = add i64 %cusan_dynOff737, 41, !dbg !1986
  %cusan_tagPart739 = lshr i64 %cusan_origPtrInt733, %cusan_dynOff738, !dbg !1986
  %cusan_tag740 = and i64 %cusan_tagPart739, 63, !dbg !1986
  %cusan_shiftBaseSize741 = add i64 %cusan_tag740, 3, !dbg !1986
  %cusan_leastBits742 = xor i64 %cusan_origPtrInt733, %cusan_gepPtrInt734, !dbg !1986
  %cusan_isInvalid743 = lshr i64 %cusan_leastBits742, %cusan_shiftBaseSize741, !dbg !1986
  %cusan_isInvalidCmp744 = icmp ugt i64 %cusan_isInvalid743, 0, !dbg !1986
  %cusan_isInvalidZExt745 = zext i1 %cusan_isInvalidCmp744 to i64, !dbg !1986
  %cusan_isInvalidShifted746 = shl i64 %cusan_isInvalidZExt745, 63, !dbg !1986
  %cusan_newGEPInt747 = or i64 %cusan_gepPtrInt734, %cusan_isInvalidShifted746, !dbg !1986
  %cusan_newGEP748 = inttoptr i64 %cusan_newGEPInt747 to ptr, !dbg !1986
  %cusan_ptrInt6555 = ptrtoint ptr %cusan_newGEP748 to i64, !dbg !1986
  %cusan_isInvalidPtr6556 = icmp uge i64 %cusan_ptrInt6555, -9223372036854775808, !dbg !1986
  %cusan_rawPtrInt6557 = and i64 %cusan_ptrInt6555, -1152640029630136321, !dbg !1986
  %cusan_rawPtr6558 = inttoptr i64 %cusan_rawPtrInt6557 to ptr, !dbg !1986
  %cusan_isLocalShifted6559 = lshr i64 %cusan_ptrInt6555, 48, !dbg !1986
  %cusan_isLocal6560 = and i64 %cusan_isLocalShifted6559, 1, !dbg !1986
  %cusan_dynOff6561 = mul i64 %cusan_isLocal6560, 8, !dbg !1986
  %cusan_dynOff6562 = add i64 %cusan_dynOff6561, 41, !dbg !1986
  %cusan_ptrEpoch6563 = lshr i64 %cusan_ptrInt6555, 54, !dbg !1986
  %cusan_ptrEpochCast6564 = trunc i64 %cusan_ptrEpoch6563 to i8, !dbg !1986
  %cusan_isEpochInvalid6565 = icmp ugt i8 %cusan_ptrEpochCast6564, %cusan_epochRem, !dbg !1986
  %cusan_isLocali16566 = trunc i64 %cusan_isLocal6560 to i1, !dbg !1986
  %cusan_isEpochInvalidOrPtr6567 = and i1 %cusan_isEpochInvalid6565, %cusan_isLocali16566, !dbg !1986
  %cusan_tagPart6568 = lshr i64 %cusan_ptrInt6555, %cusan_dynOff6562, !dbg !1986
  %cusan_tag6569 = and i64 %cusan_tagPart6568, 63, !dbg !1986
  %cusan_alignMask6570 = shl i64 8, %cusan_tag6569, !dbg !1986
  %cusan_alignMask6571 = sub i64 %cusan_alignMask6570, 1, !dbg !1986
  %cusan_alignMask6572 = xor i64 %cusan_alignMask6571, -1, !dbg !1986
  %cusan_alignedPtrInt6573 = and i64 %cusan_rawPtrInt6557, %cusan_alignMask6572, !dbg !1986
  %cusan_alignedPtr6574 = inttoptr i64 %cusan_alignedPtrInt6573 to ptr, !dbg !1986
  %cusan_exactSize6575 = load i64, ptr %cusan_alignedPtr6574, align 8, !dbg !1986
  %cusan_bound6576 = add i64 %cusan_rawPtrInt6557, 8, !dbg !1986
  %cusan_sizeBound6577 = add i64 %cusan_alignedPtrInt6573, %cusan_exactSize6575, !dbg !1986
  %cusan_isInvalid6578 = icmp ugt i64 %cusan_bound6576, %cusan_sizeBound6577, !dbg !1986
  %cusan_accessOff6579 = sub i64 %cusan_rawPtrInt6557, %cusan_alignedPtrInt6573, !dbg !1986
  %cusan_isInvalidLeft6580 = icmp slt i64 %cusan_accessOff6579, 8, !dbg !1986
  %cusan_isInvalid6581 = or i1 %cusan_isInvalid6578, %cusan_isInvalidLeft6580, !dbg !1986
  %cusan_isInvalidFinal6582 = or i1 %cusan_isInvalid6581, %cusan_isInvalidPtr6556, !dbg !1986
  %cusan_isInvalidOrEpoch6583 = or i1 %cusan_isInvalidFinal6582, %cusan_isEpochInvalidOrPtr6567, !dbg !1986
  br i1 %cusan_isInvalidOrEpoch6583, label %cusan_warn6584, label %mem.cont6585, !dbg !1986, !prof !1618

mem.cont6585:                                     ; preds = %cusan_warn6584, %mem.cont6554
  store double %609, ptr %cusan_rawPtr6558, align 8, !dbg !1986, !cusan_instrumented !1604
  br label %612, !dbg !1987

612:                                              ; preds = %mem.cont6585, %mem.cont6082
  ret void, !dbg !1988

cusan_warn:                                       ; preds = %15
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont

cusan_warn762:                                    ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont763

cusan_warn793:                                    ; preds = %mem.cont763
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont794

cusan_warn824:                                    ; preds = %mem.cont794
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont825

cusan_warn855:                                    ; preds = %mem.cont825
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont856

cusan_warn886:                                    ; preds = %mem.cont856
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont887

cusan_warn917:                                    ; preds = %mem.cont887
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont918

cusan_warn948:                                    ; preds = %mem.cont918
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont949

cusan_warn979:                                    ; preds = %mem.cont949
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont980

cusan_warn1010:                                   ; preds = %mem.cont980
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont1011

cusan_warn1041:                                   ; preds = %mem.cont1011
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont1042

cusan_warn1072:                                   ; preds = %mem.cont1042
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont1073

cusan_warn1103:                                   ; preds = %mem.cont1073
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont1104

cusan_warn1134:                                   ; preds = %mem.cont1104
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont1135

cusan_warn1165:                                   ; preds = %mem.cont1135
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont1166

cusan_warn1196:                                   ; preds = %mem.cont1166
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont1197

cusan_warn1227:                                   ; preds = %mem.cont1197
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1683, !cusan_instrumented !1604
  br label %mem.cont1228, !dbg !1683

cusan_warn1258:                                   ; preds = %mem.cont1228
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1689, !cusan_instrumented !1604
  br label %mem.cont1259, !dbg !1689

cusan_warn1289:                                   ; preds = %mem.cont1259
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1709, !cusan_instrumented !1604
  br label %mem.cont1290, !dbg !1709

cusan_warn1320:                                   ; preds = %mem.cont1290
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1712, !cusan_instrumented !1604
  br label %mem.cont1321, !dbg !1712

cusan_warn1351:                                   ; preds = %mem.cont1321
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1715, !cusan_instrumented !1604
  br label %mem.cont1352, !dbg !1715

cusan_warn1382:                                   ; preds = %mem.cont1352
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1718, !cusan_instrumented !1604
  br label %mem.cont1383, !dbg !1718

cusan_warn1413:                                   ; preds = %mem.cont1383
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1722, !cusan_instrumented !1604
  br label %mem.cont1414, !dbg !1722

cusan_warn1444:                                   ; preds = %mem.cont1414
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1724, !cusan_instrumented !1604
  br label %mem.cont1445, !dbg !1724

cusan_warn1475:                                   ; preds = %mem.cont1445
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1725, !cusan_instrumented !1604
  br label %mem.cont1476, !dbg !1725

cusan_warn1506:                                   ; preds = %mem.cont1476
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1726, !cusan_instrumented !1604
  br label %mem.cont1507, !dbg !1726

cusan_warn1537:                                   ; preds = %mem.cont1507
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1727, !cusan_instrumented !1604
  br label %mem.cont1538, !dbg !1727

cusan_warn1568:                                   ; preds = %mem.cont1538
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1726, !cusan_instrumented !1604
  br label %mem.cont1569, !dbg !1726

cusan_warn1599:                                   ; preds = %mem.cont1569
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1729, !cusan_instrumented !1604
  br label %mem.cont1600, !dbg !1729

cusan_warn1630:                                   ; preds = %mem.cont1600
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1730, !cusan_instrumented !1604
  br label %mem.cont1631, !dbg !1730

cusan_warn1661:                                   ; preds = %mem.cont1631
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1729, !cusan_instrumented !1604
  br label %mem.cont1662, !dbg !1729

cusan_warn1692:                                   ; preds = %mem.cont1662
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont1693

cusan_warn1723:                                   ; preds = %mem.cont1693
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1737, !cusan_instrumented !1604
  br label %mem.cont1724, !dbg !1737

cusan_warn1754:                                   ; preds = %144
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1739, !cusan_instrumented !1604
  br label %mem.cont1755, !dbg !1739

cusan_warn1785:                                   ; preds = %mem.cont1755
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1741, !cusan_instrumented !1604
  br label %mem.cont1786, !dbg !1741

cusan_warn1816:                                   ; preds = %mem.cont1786
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1742, !cusan_instrumented !1604
  br label %mem.cont1817, !dbg !1742

cusan_warn1847:                                   ; preds = %mem.cont1817
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1743, !cusan_instrumented !1604
  br label %mem.cont1848, !dbg !1743

cusan_warn1878:                                   ; preds = %mem.cont1848
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1742, !cusan_instrumented !1604
  br label %mem.cont1879, !dbg !1742

cusan_warn1909:                                   ; preds = %mem.cont1879
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1745, !cusan_instrumented !1604
  br label %mem.cont1910, !dbg !1745

cusan_warn1940:                                   ; preds = %mem.cont1910
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1746, !cusan_instrumented !1604
  br label %mem.cont1941, !dbg !1746

cusan_warn1971:                                   ; preds = %mem.cont1941
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1745, !cusan_instrumented !1604
  br label %mem.cont1972, !dbg !1745

cusan_warn2002:                                   ; preds = %mem.cont1972
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1749, !cusan_instrumented !1604
  br label %mem.cont2003, !dbg !1749

cusan_warn2033:                                   ; preds = %mem.cont2003
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1751, !cusan_instrumented !1604
  br label %mem.cont2034, !dbg !1751

cusan_warn2064:                                   ; preds = %mem.cont2034
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1752, !cusan_instrumented !1604
  br label %mem.cont2065, !dbg !1752

cusan_warn2095:                                   ; preds = %mem.cont2065
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1753, !cusan_instrumented !1604
  br label %mem.cont2096, !dbg !1753

cusan_warn2126:                                   ; preds = %mem.cont2096
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1752, !cusan_instrumented !1604
  br label %mem.cont2127, !dbg !1752

cusan_warn2157:                                   ; preds = %mem.cont2127
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1755, !cusan_instrumented !1604
  br label %mem.cont2158, !dbg !1755

cusan_warn2188:                                   ; preds = %mem.cont2158
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1756, !cusan_instrumented !1604
  br label %mem.cont2189, !dbg !1756

cusan_warn2219:                                   ; preds = %mem.cont2189
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1755, !cusan_instrumented !1604
  br label %mem.cont2220, !dbg !1755

cusan_warn2250:                                   ; preds = %mem.cont2220
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1759, !cusan_instrumented !1604
  br label %mem.cont2251, !dbg !1759

cusan_warn2281:                                   ; preds = %mem.cont2251
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1761, !cusan_instrumented !1604
  br label %mem.cont2282, !dbg !1761

cusan_warn2312:                                   ; preds = %mem.cont2282
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1762, !cusan_instrumented !1604
  br label %mem.cont2313, !dbg !1762

cusan_warn2343:                                   ; preds = %mem.cont2313
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1763, !cusan_instrumented !1604
  br label %mem.cont2344, !dbg !1763

cusan_warn2374:                                   ; preds = %mem.cont2344
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1762, !cusan_instrumented !1604
  br label %mem.cont2375, !dbg !1762

cusan_warn2405:                                   ; preds = %mem.cont2375
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1765, !cusan_instrumented !1604
  br label %mem.cont2406, !dbg !1765

cusan_warn2436:                                   ; preds = %mem.cont2406
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1766, !cusan_instrumented !1604
  br label %mem.cont2437, !dbg !1766

cusan_warn2467:                                   ; preds = %mem.cont2437
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1765, !cusan_instrumented !1604
  br label %mem.cont2468, !dbg !1765

cusan_warn2498:                                   ; preds = %mem.cont2468
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1769, !cusan_instrumented !1604
  br label %mem.cont2499, !dbg !1769

cusan_warn2529:                                   ; preds = %mem.cont2499
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1771, !cusan_instrumented !1604
  br label %mem.cont2530, !dbg !1771

cusan_warn2560:                                   ; preds = %mem.cont2530
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1772, !cusan_instrumented !1604
  br label %mem.cont2561, !dbg !1772

cusan_warn2591:                                   ; preds = %mem.cont2561
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1774, !cusan_instrumented !1604
  br label %mem.cont2592, !dbg !1774

cusan_warn2622:                                   ; preds = %mem.cont2592
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1775, !cusan_instrumented !1604
  br label %mem.cont2623, !dbg !1775

cusan_warn2653:                                   ; preds = %mem.cont2623
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1778, !cusan_instrumented !1604
  br label %mem.cont2654, !dbg !1778

cusan_warn2684:                                   ; preds = %mem.cont2654
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1780, !cusan_instrumented !1604
  br label %mem.cont2685, !dbg !1780

cusan_warn2715:                                   ; preds = %mem.cont2685
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1781, !cusan_instrumented !1604
  br label %mem.cont2716, !dbg !1781

cusan_warn2746:                                   ; preds = %mem.cont2716
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1782, !cusan_instrumented !1604
  br label %mem.cont2747, !dbg !1782

cusan_warn2777:                                   ; preds = %mem.cont2747
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1783, !cusan_instrumented !1604
  br label %mem.cont2778, !dbg !1783

cusan_warn2808:                                   ; preds = %mem.cont2778
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont2809

cusan_warn2839:                                   ; preds = %mem.cont2809
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1787, !cusan_instrumented !1604
  br label %mem.cont2840, !dbg !1787

cusan_warn2870:                                   ; preds = %263
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1790, !cusan_instrumented !1604
  br label %mem.cont2871, !dbg !1790

cusan_warn2901:                                   ; preds = %mem.cont2871
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1792, !cusan_instrumented !1604
  br label %mem.cont2902, !dbg !1792

cusan_warn2932:                                   ; preds = %mem.cont2902
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1793, !cusan_instrumented !1604
  br label %mem.cont2933, !dbg !1793

cusan_warn2939:                                   ; preds = %mem.cont2933
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1795, !cusan_instrumented !1604
  br label %mem.cont2940, !dbg !1795

cusan_warn2970:                                   ; preds = %mem.cont2940
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1797, !cusan_instrumented !1604
  br label %mem.cont2971, !dbg !1797

cusan_warn3001:                                   ; preds = %273
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1803, !cusan_instrumented !1604
  br label %mem.cont3002, !dbg !1803

cusan_warn3032:                                   ; preds = %mem.cont3002
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1804, !cusan_instrumented !1604
  br label %mem.cont3033, !dbg !1804

cusan_warn3063:                                   ; preds = %mem.cont3033
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1802, !cusan_instrumented !1604
  br label %mem.cont3064, !dbg !1802

cusan_warn3094:                                   ; preds = %mem.cont3064
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1808, !cusan_instrumented !1604
  br label %mem.cont3095, !dbg !1808

cusan_warn3125:                                   ; preds = %276
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1811, !cusan_instrumented !1604
  br label %mem.cont3126, !dbg !1811

cusan_warn3156:                                   ; preds = %279
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1815, !cusan_instrumented !1604
  br label %mem.cont3157, !dbg !1815

cusan_warn3187:                                   ; preds = %mem.cont3157
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1817, !cusan_instrumented !1604
  br label %mem.cont3188, !dbg !1817

cusan_warn3218:                                   ; preds = %mem.cont3188
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1815, !cusan_instrumented !1604
  br label %mem.cont3219, !dbg !1815

cusan_warn3249:                                   ; preds = %mem.cont3219
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1818, !cusan_instrumented !1604
  br label %mem.cont3250, !dbg !1818

cusan_warn3256:                                   ; preds = %mem.cont3250
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1819, !cusan_instrumented !1604
  br label %mem.cont3257, !dbg !1819

cusan_warn3287:                                   ; preds = %mem.cont3257
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1821, !cusan_instrumented !1604
  br label %mem.cont3288, !dbg !1821

cusan_warn3318:                                   ; preds = %mem.cont3288
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1821, !cusan_instrumented !1604
  br label %mem.cont3319, !dbg !1821

cusan_warn3349:                                   ; preds = %293
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1823, !cusan_instrumented !1604
  br label %mem.cont3350, !dbg !1823

cusan_warn3380:                                   ; preds = %mem.cont3350
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1823, !cusan_instrumented !1604
  br label %mem.cont3381, !dbg !1823

cusan_warn3411:                                   ; preds = %296
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1828, !cusan_instrumented !1604
  br label %mem.cont3412, !dbg !1828

cusan_warn3442:                                   ; preds = %mem.cont3412
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1829, !cusan_instrumented !1604
  br label %mem.cont3443, !dbg !1829

cusan_warn3473:                                   ; preds = %mem.cont3443
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1830, !cusan_instrumented !1604
  br label %mem.cont3474, !dbg !1830

cusan_warn3504:                                   ; preds = %300
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1835, !cusan_instrumented !1604
  br label %mem.cont3505, !dbg !1835

cusan_warn3535:                                   ; preds = %301
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1838, !cusan_instrumented !1604
  br label %mem.cont3536, !dbg !1838

cusan_warn3566:                                   ; preds = %304
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1842, !cusan_instrumented !1604
  br label %mem.cont3567, !dbg !1842

cusan_warn3573:                                   ; preds = %mem.cont3567
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1844, !cusan_instrumented !1604
  br label %mem.cont3574, !dbg !1844

cusan_warn3604:                                   ; preds = %mem.cont3574
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1845, !cusan_instrumented !1604
  br label %mem.cont3605, !dbg !1845

cusan_warn3635:                                   ; preds = %mem.cont3605
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1846, !cusan_instrumented !1604
  br label %mem.cont3636, !dbg !1846

cusan_warn3666:                                   ; preds = %mem.cont3636
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1848, !cusan_instrumented !1604
  br label %mem.cont3667, !dbg !1848

cusan_warn3697:                                   ; preds = %mem.cont3667
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1845, !cusan_instrumented !1604
  br label %mem.cont3698, !dbg !1845

cusan_warn3728:                                   ; preds = %mem.cont3698
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1851, !cusan_instrumented !1604
  br label %mem.cont3729, !dbg !1851

cusan_warn3759:                                   ; preds = %mem.cont3729
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1851, !cusan_instrumented !1604
  br label %mem.cont3760, !dbg !1851

cusan_warn3790:                                   ; preds = %mem.cont3760
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1852, !cusan_instrumented !1604
  br label %mem.cont3791, !dbg !1852

cusan_warn3797:                                   ; preds = %mem.cont3791
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1853, !cusan_instrumented !1604
  br label %mem.cont3798, !dbg !1853

cusan_warn3828:                                   ; preds = %mem.cont3798
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1854, !cusan_instrumented !1604
  br label %mem.cont3829, !dbg !1854

cusan_warn3859:                                   ; preds = %mem.cont3829
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1855, !cusan_instrumented !1604
  br label %mem.cont3860, !dbg !1855

cusan_warn3890:                                   ; preds = %mem.cont3860
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1857, !cusan_instrumented !1604
  br label %mem.cont3891, !dbg !1857

cusan_warn3921:                                   ; preds = %mem.cont3891
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1854, !cusan_instrumented !1604
  br label %mem.cont3922, !dbg !1854

cusan_warn3952:                                   ; preds = %mem.cont3922
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1860, !cusan_instrumented !1604
  br label %mem.cont3953, !dbg !1860

cusan_warn3983:                                   ; preds = %mem.cont3953
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1860, !cusan_instrumented !1604
  br label %mem.cont3984, !dbg !1860

cusan_warn4014:                                   ; preds = %mem.cont3984
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1861, !cusan_instrumented !1604
  br label %mem.cont4015, !dbg !1861

cusan_warn4021:                                   ; preds = %mem.cont4015
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1862, !cusan_instrumented !1604
  br label %mem.cont4022, !dbg !1862

cusan_warn4052:                                   ; preds = %mem.cont4022
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1863, !cusan_instrumented !1604
  br label %mem.cont4053, !dbg !1863

cusan_warn4083:                                   ; preds = %mem.cont4053
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1864, !cusan_instrumented !1604
  br label %mem.cont4084, !dbg !1864

cusan_warn4114:                                   ; preds = %mem.cont4084
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1866, !cusan_instrumented !1604
  br label %mem.cont4115, !dbg !1866

cusan_warn4145:                                   ; preds = %mem.cont4115
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1863, !cusan_instrumented !1604
  br label %mem.cont4146, !dbg !1863

cusan_warn4176:                                   ; preds = %mem.cont4146
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1869, !cusan_instrumented !1604
  br label %mem.cont4177, !dbg !1869

cusan_warn4207:                                   ; preds = %mem.cont4177
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1869, !cusan_instrumented !1604
  br label %mem.cont4208, !dbg !1869

cusan_warn4238:                                   ; preds = %mem.cont4208
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1870, !cusan_instrumented !1604
  br label %mem.cont4239, !dbg !1870

cusan_warn4245:                                   ; preds = %mem.cont4239
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1871, !cusan_instrumented !1604
  br label %mem.cont4246, !dbg !1871

cusan_warn4276:                                   ; preds = %mem.cont4246
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1872, !cusan_instrumented !1604
  br label %mem.cont4277, !dbg !1872

cusan_warn4307:                                   ; preds = %mem.cont4277
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1873, !cusan_instrumented !1604
  br label %mem.cont4308, !dbg !1873

cusan_warn4338:                                   ; preds = %mem.cont4308
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1875, !cusan_instrumented !1604
  br label %mem.cont4339, !dbg !1875

cusan_warn4369:                                   ; preds = %mem.cont4339
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1872, !cusan_instrumented !1604
  br label %mem.cont4370, !dbg !1872

cusan_warn4400:                                   ; preds = %mem.cont4370
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1878, !cusan_instrumented !1604
  br label %mem.cont4401, !dbg !1878

cusan_warn4431:                                   ; preds = %mem.cont4401
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1878, !cusan_instrumented !1604
  br label %mem.cont4432, !dbg !1878

cusan_warn4462:                                   ; preds = %369
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1880, !cusan_instrumented !1604
  br label %mem.cont4463, !dbg !1880

cusan_warn4493:                                   ; preds = %mem.cont4463
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1880, !cusan_instrumented !1604
  br label %mem.cont4494, !dbg !1880

cusan_warn4524:                                   ; preds = %372
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1884, !cusan_instrumented !1604
  br label %mem.cont4525, !dbg !1884

cusan_warn4555:                                   ; preds = %mem.cont4525
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1885, !cusan_instrumented !1604
  br label %mem.cont4556, !dbg !1885

cusan_warn4586:                                   ; preds = %mem.cont4556
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1886, !cusan_instrumented !1604
  br label %mem.cont4587, !dbg !1886

cusan_warn4617:                                   ; preds = %mem.cont4587
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1885, !cusan_instrumented !1604
  br label %mem.cont4618, !dbg !1885

cusan_warn4648:                                   ; preds = %mem.cont4618
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1888, !cusan_instrumented !1604
  br label %mem.cont4649, !dbg !1888

cusan_warn4679:                                   ; preds = %mem.cont4649
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1890, !cusan_instrumented !1604
  br label %mem.cont4680, !dbg !1890

cusan_warn4710:                                   ; preds = %mem.cont4680
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1891, !cusan_instrumented !1604
  br label %mem.cont4711, !dbg !1891

cusan_warn4741:                                   ; preds = %mem.cont4711
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1890, !cusan_instrumented !1604
  br label %mem.cont4742, !dbg !1890

cusan_warn4772:                                   ; preds = %mem.cont4742
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont4773

cusan_warn4803:                                   ; preds = %mem.cont4773
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1896, !cusan_instrumented !1604
  br label %mem.cont4804, !dbg !1896

cusan_warn4834:                                   ; preds = %451
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1898, !cusan_instrumented !1604
  br label %mem.cont4835, !dbg !1898

cusan_warn4865:                                   ; preds = %mem.cont4835
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1899, !cusan_instrumented !1604
  br label %mem.cont4866, !dbg !1899

cusan_warn4896:                                   ; preds = %mem.cont4866
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1900, !cusan_instrumented !1604
  br label %mem.cont4897, !dbg !1900

cusan_warn4927:                                   ; preds = %mem.cont4897
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1901, !cusan_instrumented !1604
  br label %mem.cont4928, !dbg !1901

cusan_warn4958:                                   ; preds = %mem.cont4928
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1900, !cusan_instrumented !1604
  br label %mem.cont4959, !dbg !1900

cusan_warn4989:                                   ; preds = %mem.cont4959
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1903, !cusan_instrumented !1604
  br label %mem.cont4990, !dbg !1903

cusan_warn5020:                                   ; preds = %mem.cont4990
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1905, !cusan_instrumented !1604
  br label %mem.cont5021, !dbg !1905

cusan_warn5051:                                   ; preds = %mem.cont5021
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1906, !cusan_instrumented !1604
  br label %mem.cont5052, !dbg !1906

cusan_warn5082:                                   ; preds = %mem.cont5052
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1905, !cusan_instrumented !1604
  br label %mem.cont5083, !dbg !1905

cusan_warn5113:                                   ; preds = %mem.cont5083
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1909, !cusan_instrumented !1604
  br label %mem.cont5114, !dbg !1909

cusan_warn5144:                                   ; preds = %mem.cont5114
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1910, !cusan_instrumented !1604
  br label %mem.cont5145, !dbg !1910

cusan_warn5175:                                   ; preds = %mem.cont5145
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1911, !cusan_instrumented !1604
  br label %mem.cont5176, !dbg !1911

cusan_warn5206:                                   ; preds = %mem.cont5176
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1912, !cusan_instrumented !1604
  br label %mem.cont5207, !dbg !1912

cusan_warn5237:                                   ; preds = %mem.cont5207
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1911, !cusan_instrumented !1604
  br label %mem.cont5238, !dbg !1911

cusan_warn5268:                                   ; preds = %mem.cont5238
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1914, !cusan_instrumented !1604
  br label %mem.cont5269, !dbg !1914

cusan_warn5299:                                   ; preds = %mem.cont5269
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1916, !cusan_instrumented !1604
  br label %mem.cont5300, !dbg !1916

cusan_warn5330:                                   ; preds = %mem.cont5300
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1917, !cusan_instrumented !1604
  br label %mem.cont5331, !dbg !1917

cusan_warn5361:                                   ; preds = %mem.cont5331
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1916, !cusan_instrumented !1604
  br label %mem.cont5362, !dbg !1916

cusan_warn5392:                                   ; preds = %mem.cont5362
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1920, !cusan_instrumented !1604
  br label %mem.cont5393, !dbg !1920

cusan_warn5423:                                   ; preds = %mem.cont5393
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1921, !cusan_instrumented !1604
  br label %mem.cont5424, !dbg !1921

cusan_warn5454:                                   ; preds = %mem.cont5424
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1922, !cusan_instrumented !1604
  br label %mem.cont5455, !dbg !1922

cusan_warn5485:                                   ; preds = %mem.cont5455
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1923, !cusan_instrumented !1604
  br label %mem.cont5486, !dbg !1923

cusan_warn5516:                                   ; preds = %mem.cont5486
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1922, !cusan_instrumented !1604
  br label %mem.cont5517, !dbg !1922

cusan_warn5547:                                   ; preds = %mem.cont5517
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1925, !cusan_instrumented !1604
  br label %mem.cont5548, !dbg !1925

cusan_warn5578:                                   ; preds = %mem.cont5548
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1927, !cusan_instrumented !1604
  br label %mem.cont5579, !dbg !1927

cusan_warn5609:                                   ; preds = %mem.cont5579
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1928, !cusan_instrumented !1604
  br label %mem.cont5610, !dbg !1928

cusan_warn5640:                                   ; preds = %mem.cont5610
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1927, !cusan_instrumented !1604
  br label %mem.cont5641, !dbg !1927

cusan_warn5671:                                   ; preds = %mem.cont5641
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1931, !cusan_instrumented !1604
  br label %mem.cont5672, !dbg !1931

cusan_warn5702:                                   ; preds = %mem.cont5672
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1932, !cusan_instrumented !1604
  br label %mem.cont5703, !dbg !1932

cusan_warn5733:                                   ; preds = %mem.cont5703
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1933, !cusan_instrumented !1604
  br label %mem.cont5734, !dbg !1933

cusan_warn5764:                                   ; preds = %mem.cont5734
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1935, !cusan_instrumented !1604
  br label %mem.cont5765, !dbg !1935

cusan_warn5795:                                   ; preds = %mem.cont5765
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1936, !cusan_instrumented !1604
  br label %mem.cont5796, !dbg !1936

cusan_warn5826:                                   ; preds = %mem.cont5796
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1939, !cusan_instrumented !1604
  br label %mem.cont5827, !dbg !1939

cusan_warn5857:                                   ; preds = %mem.cont5827
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1940, !cusan_instrumented !1604
  br label %mem.cont5858, !dbg !1940

cusan_warn5888:                                   ; preds = %mem.cont5858
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1941, !cusan_instrumented !1604
  br label %mem.cont5889, !dbg !1941

cusan_warn5919:                                   ; preds = %mem.cont5889
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !1604
  br label %mem.cont5920

cusan_warn5950:                                   ; preds = %mem.cont5920
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1945, !cusan_instrumented !1604
  br label %mem.cont5951, !dbg !1945

cusan_warn5981:                                   ; preds = %575
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1948, !cusan_instrumented !1604
  br label %mem.cont5982, !dbg !1948

cusan_warn6012:                                   ; preds = %mem.cont5982
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1949, !cusan_instrumented !1604
  br label %mem.cont6013, !dbg !1949

cusan_warn6043:                                   ; preds = %mem.cont6013
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1950, !cusan_instrumented !1604
  br label %mem.cont6044, !dbg !1950

cusan_warn6050:                                   ; preds = %mem.cont6044
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1952, !cusan_instrumented !1604
  br label %mem.cont6051, !dbg !1952

cusan_warn6081:                                   ; preds = %mem.cont6051
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1954, !cusan_instrumented !1604
  br label %mem.cont6082, !dbg !1954

cusan_warn6112:                                   ; preds = %585
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1960, !cusan_instrumented !1604
  br label %mem.cont6113, !dbg !1960

cusan_warn6143:                                   ; preds = %mem.cont6113
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1961, !cusan_instrumented !1604
  br label %mem.cont6144, !dbg !1961

cusan_warn6174:                                   ; preds = %mem.cont6144
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1959, !cusan_instrumented !1604
  br label %mem.cont6175, !dbg !1959

cusan_warn6205:                                   ; preds = %mem.cont6175
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1965, !cusan_instrumented !1604
  br label %mem.cont6206, !dbg !1965

cusan_warn6236:                                   ; preds = %588
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1968, !cusan_instrumented !1604
  br label %mem.cont6237, !dbg !1968

cusan_warn6267:                                   ; preds = %591
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1972, !cusan_instrumented !1604
  br label %mem.cont6268, !dbg !1972

cusan_warn6298:                                   ; preds = %mem.cont6268
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1974, !cusan_instrumented !1604
  br label %mem.cont6299, !dbg !1974

cusan_warn6329:                                   ; preds = %mem.cont6299
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1972, !cusan_instrumented !1604
  br label %mem.cont6330, !dbg !1972

cusan_warn6360:                                   ; preds = %mem.cont6330
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1975, !cusan_instrumented !1604
  br label %mem.cont6361, !dbg !1975

cusan_warn6367:                                   ; preds = %mem.cont6361
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1976, !cusan_instrumented !1604
  br label %mem.cont6368, !dbg !1976

cusan_warn6398:                                   ; preds = %mem.cont6368
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1978, !cusan_instrumented !1604
  br label %mem.cont6399, !dbg !1978

cusan_warn6429:                                   ; preds = %mem.cont6399
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1978, !cusan_instrumented !1604
  br label %mem.cont6430, !dbg !1978

cusan_warn6460:                                   ; preds = %605
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1980, !cusan_instrumented !1604
  br label %mem.cont6461, !dbg !1980

cusan_warn6491:                                   ; preds = %mem.cont6461
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1980, !cusan_instrumented !1604
  br label %mem.cont6492, !dbg !1980

cusan_warn6522:                                   ; preds = %608
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1984, !cusan_instrumented !1604
  br label %mem.cont6523, !dbg !1984

cusan_warn6553:                                   ; preds = %mem.cont6523
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1985, !cusan_instrumented !1604
  br label %mem.cont6554, !dbg !1985

cusan_warn6584:                                   ; preds = %mem.cont6554
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1986, !cusan_instrumented !1604
  br label %mem.cont6585, !dbg !1986
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.hi(double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.lo(double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.lohi.i2d(i32, i32) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.round.f(float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.fma.rn.d(double, double, double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare double @llvm.nvvm.rcp.approx.ftz.d(double) #4

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #5 {
cusan_exact_warning_bb:
  %7 = zext i1 %4 to i64
  %8 = zext i1 %5 to i64
  %9 = zext i1 %6 to i64
  %cusan_vaBuf = alloca [7 x i64], align 8
  store i64 %0, ptr %cusan_vaBuf, align 8, !cusan_inserted !1604
  %cusan_printf1 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 8
  store i64 %1, ptr %cusan_printf1, align 8, !cusan_inserted !1604
  %cusan_printf2 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 16
  store i64 %2, ptr %cusan_printf2, align 8, !cusan_inserted !1604
  %cusan_printf3 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 24
  store i64 %3, ptr %cusan_printf3, align 8, !cusan_inserted !1604
  %cusan_printf4 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 32
  store i64 %7, ptr %cusan_printf4, align 8, !cusan_inserted !1604
  %cusan_printf5 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 40
  store i64 %8, ptr %cusan_printf5, align 8, !cusan_inserted !1604
  %cusan_printf6 = getelementptr inbounds nuw i8, ptr %cusan_vaBuf, i64 48
  store i64 %9, ptr %cusan_printf6, align 8, !cusan_inserted !1604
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
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #6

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
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #6

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #6

attributes #0 = { convergent mustprogress noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { convergent noinline norecurse nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #5 = { alwaysinline }
attributes #6 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { nounwind }
attributes #8 = { convergent nounwind }

!llvm.module.flags = !{!1608, !1609, !1610, !1611, !1612, !1613}
!llvm.dbg.cu = !{!8}
!nvvm.annotations = !{}
!llvm.ident = !{!1614, !1615}
!nvvmir.version = !{!1616}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression(DW_OP_constu, 8, DW_OP_swap, DW_OP_xderef))
!1 = distinct !DIGlobalVariable(name: "u", scope: !2, file: !3, line: 480, type: !1605, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "ExecuteLSTM", linkageName: "_Z11ExecuteLSTMPdS_S_S_S_S_S_S_S_S_S_S_S_S_S_", scope: !3, file: !3, line: 474, type: !4, scopeLine: 478, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, retainedNodes: !1604)
!3 = !DIFile(filename: "lstm.cu", directory: "/home/john/nvidia/Tango/GPU/LSTM")
!4 = !DISubroutineType(types: !5)
!5 = !{null, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!8 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !3, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !9, retainedTypes: !34, globals: !98, imports: !99, splitDebugInlining: false, nameTableKind: None)
!9 = !{!10}
!10 = distinct !DICompositeType(tag: DW_TAG_enumeration_type, name: "sm_selector", scope: !12, file: !11, line: 84, baseType: !15, size: 64, flags: DIFlagEnumClass, elements: !17, identifier: "_ZTSN2nv6target6detail11sm_selectorE")
!11 = !DIFile(filename: "/opt/cuda/include/nv/target", directory: "")
!12 = !DINamespace(name: "detail", scope: !13)
!13 = !DINamespace(name: "target", scope: !14)
!14 = !DINamespace(name: "nv", scope: null)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "base_int_t", scope: !12, file: !11, line: 47, baseType: !16)
!16 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!17 = !{!18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33}
!18 = !DIEnumerator(name: "sm_35", value: 35, isUnsigned: true)
!19 = !DIEnumerator(name: "sm_37", value: 37, isUnsigned: true)
!20 = !DIEnumerator(name: "sm_50", value: 50, isUnsigned: true)
!21 = !DIEnumerator(name: "sm_52", value: 52, isUnsigned: true)
!22 = !DIEnumerator(name: "sm_53", value: 53, isUnsigned: true)
!23 = !DIEnumerator(name: "sm_60", value: 60, isUnsigned: true)
!24 = !DIEnumerator(name: "sm_61", value: 61, isUnsigned: true)
!25 = !DIEnumerator(name: "sm_62", value: 62, isUnsigned: true)
!26 = !DIEnumerator(name: "sm_70", value: 70, isUnsigned: true)
!27 = !DIEnumerator(name: "sm_72", value: 72, isUnsigned: true)
!28 = !DIEnumerator(name: "sm_75", value: 75, isUnsigned: true)
!29 = !DIEnumerator(name: "sm_80", value: 80, isUnsigned: true)
!30 = !DIEnumerator(name: "sm_86", value: 86, isUnsigned: true)
!31 = !DIEnumerator(name: "sm_87", value: 87, isUnsigned: true)
!32 = !DIEnumerator(name: "sm_89", value: 89, isUnsigned: true)
!33 = !DIEnumerator(name: "sm_90", value: 90, isUnsigned: true)
!34 = !{!35, !42, !67}
!35 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "target_description", scope: !12, file: !11, line: 74, size: 64, flags: DIFlagTypePassByValue | DIFlagNonTrivial, elements: !36, identifier: "_ZTSN2nv6target6detail18target_descriptionE")
!36 = !{!37, !38}
!37 = !DIDerivedType(tag: DW_TAG_member, name: "targets", scope: !35, file: !11, line: 76, baseType: !15, size: 64)
!38 = !DISubprogram(name: "target_description", scope: !35, file: !11, line: 78, type: !39, scopeLine: 78, flags: DIFlagPrototyped, spFlags: 0)
!39 = !DISubroutineType(types: !40)
!40 = !{null, !41, !15}
!41 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!42 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dim3", file: !43, line: 426, size: 96, flags: DIFlagTypePassByValue | DIFlagNonTrivial, elements: !44, identifier: "_ZTS4dim3")
!43 = !DIFile(filename: "/opt/cuda/include/vector_types.h", directory: "")
!44 = !{!45, !47, !48, !49, !53, !62}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !42, file: !43, line: 428, baseType: !46, size: 32)
!46 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!47 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !42, file: !43, line: 428, baseType: !46, size: 32, offset: 32)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !42, file: !43, line: 428, baseType: !46, size: 32, offset: 64)
!49 = !DISubprogram(name: "dim3", scope: !42, file: !43, line: 431, type: !50, scopeLine: 431, flags: DIFlagPrototyped, spFlags: 0)
!50 = !DISubroutineType(types: !51)
!51 = !{null, !52, !46, !46, !46}
!52 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!53 = !DISubprogram(name: "dim3", scope: !42, file: !43, line: 432, type: !54, scopeLine: 432, flags: DIFlagPrototyped, spFlags: 0)
!54 = !DISubroutineType(types: !55)
!55 = !{null, !52, !56}
!56 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint3", file: !43, line: 388, baseType: !57)
!57 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "uint3", file: !43, line: 196, size: 96, flags: DIFlagTypePassByValue, elements: !58, identifier: "_ZTS5uint3")
!58 = !{!59, !60, !61}
!59 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !57, file: !43, line: 198, baseType: !46, size: 32)
!60 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !57, file: !43, line: 198, baseType: !46, size: 32, offset: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !57, file: !43, line: 198, baseType: !46, size: 32, offset: 64)
!62 = !DISubprogram(name: "operator uint3", linkageName: "_ZNK4dim3cv5uint3Ev", scope: !42, file: !43, line: 433, type: !63, scopeLine: 433, flags: DIFlagPrototyped, spFlags: 0)
!63 = !DISubroutineType(types: !64)
!64 = !{!56, !65}
!65 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !66, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!66 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !42)
!67 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__cuda_builtin_threadIdx_t", file: !68, line: 52, size: 8, flags: DIFlagTypePassByReference, elements: !69, identifier: "_ZTS26__cuda_builtin_threadIdx_t")
!68 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!69 = !{!70, !73, !74, !75, !80, !83, !87, !91, !94}
!70 = !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_xEv", scope: !67, file: !68, line: 53, type: !71, scopeLine: 53, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!71 = !DISubroutineType(types: !72)
!72 = !{!46}
!73 = !DISubprogram(name: "__fetch_builtin_y", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_yEv", scope: !67, file: !68, line: 54, type: !71, scopeLine: 54, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!74 = !DISubprogram(name: "__fetch_builtin_z", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_zEv", scope: !67, file: !68, line: 55, type: !71, scopeLine: 55, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!75 = !DISubprogram(name: "operator dim3", linkageName: "_ZNK26__cuda_builtin_threadIdx_tcv4dim3Ev", scope: !67, file: !68, line: 58, type: !76, scopeLine: 58, flags: DIFlagPrototyped, spFlags: 0)
!76 = !DISubroutineType(types: !77)
!77 = !{!42, !78}
!78 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !79, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!79 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !67)
!80 = !DISubprogram(name: "operator uint3", linkageName: "_ZNK26__cuda_builtin_threadIdx_tcv5uint3Ev", scope: !67, file: !68, line: 59, type: !81, scopeLine: 59, flags: DIFlagPrototyped, spFlags: 0)
!81 = !DISubroutineType(types: !82)
!82 = !{!57, !78}
!83 = !DISubprogram(name: "__cuda_builtin_threadIdx_t", scope: !67, file: !68, line: 62, type: !84, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!84 = !DISubroutineType(types: !85)
!85 = !{null, !86}
!86 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!87 = !DISubprogram(name: "__cuda_builtin_threadIdx_t", scope: !67, file: !68, line: 62, type: !88, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!88 = !DISubroutineType(types: !89)
!89 = !{null, !86, !90}
!90 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !79, size: 64)
!91 = !DISubprogram(name: "operator=", linkageName: "_ZNK26__cuda_builtin_threadIdx_taSERKS_", scope: !67, file: !68, line: 62, type: !92, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!92 = !DISubroutineType(types: !93)
!93 = !{null, !78, !90}
!94 = !DISubprogram(name: "operator&", linkageName: "_ZNK26__cuda_builtin_threadIdx_tadEv", scope: !67, file: !68, line: 62, type: !95, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!95 = !DISubroutineType(types: !96)
!96 = !{!97, !78}
!97 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64)
!98 = !{!0}
!99 = !{!100, !107, !112, !114, !116, !118, !120, !124, !126, !128, !130, !132, !134, !136, !138, !140, !142, !144, !146, !148, !150, !152, !156, !158, !160, !162, !166, !171, !173, !175, !180, !184, !186, !188, !190, !192, !194, !196, !198, !200, !205, !209, !211, !216, !220, !222, !224, !226, !228, !230, !234, !236, !238, !243, !250, !254, !256, !258, !260, !262, !266, !268, !270, !274, !276, !278, !280, !282, !284, !286, !288, !290, !292, !296, !302, !304, !306, !310, !312, !314, !316, !318, !320, !322, !324, !328, !332, !334, !336, !340, !342, !344, !346, !348, !350, !352, !354, !359, !361, !363, !365, !367, !369, !373, !375, !377, !379, !381, !383, !385, !387, !389, !391, !393, !395, !397, !399, !401, !403, !407, !409, !413, !415, !417, !419, !421, !423, !428, !430, !432, !434, !436, !438, !440, !442, !444, !446, !448, !450, !452, !455, !457, !459, !461, !463, !465, !467, !469, !471, !473, !475, !477, !479, !481, !483, !485, !487, !489, !491, !493, !495, !497, !499, !501, !503, !505, !507, !509, !511, !513, !515, !517, !521, !523, !527, !529, !531, !533, !535, !537, !539, !541, !543, !545, !549, !551, !555, !557, !559, !561, !565, !567, !571, !573, !575, !577, !579, !581, !583, !585, !587, !589, !591, !593, !595, !599, !601, !605, !607, !609, !611, !613, !615, !619, !621, !623, !625, !627, !629, !631, !635, !639, !641, !643, !645, !647, !651, !653, !657, !659, !661, !663, !665, !667, !669, !673, !675, !679, !681, !683, !685, !687, !689, !691, !693, !695, !697, !701, !705, !711, !715, !723, !728, !730, !732, !736, !740, !750, !752, !756, !760, !764, !769, !771, !775, !779, !783, !791, !795, !799, !801, !805, !809, !813, !819, !823, !827, !829, !837, !841, !848, !850, !852, !856, !860, !864, !868, !872, !876, !877, !878, !879, !881, !882, !883, !884, !885, !886, !887, !889, !890, !891, !892, !893, !894, !895, !896, !901, !902, !903, !904, !905, !906, !907, !908, !909, !910, !911, !912, !913, !914, !915, !916, !917, !918, !919, !920, !921, !922, !923, !924, !925, !929, !931, !933, !935, !937, !939, !941, !943, !945, !947, !949, !951, !953, !955, !957, !959, !961, !963, !965, !967, !969, !971, !973, !975, !977, !979, !981, !983, !985, !987, !989, !991, !993, !995, !997, !999, !1001, !1003, !1005, !1007, !1009, !1011, !1013, !1015, !1017, !1019, !1021, !1023, !1025, !1027, !1029, !1031, !1033, !1035, !1037, !1038, !1039, !1043, !1045, !1062, !1065, !1070, !1078, !1083, !1087, !1091, !1095, !1099, !1101, !1103, !1107, !1113, !1117, !1123, !1129, !1131, !1135, !1139, !1143, !1147, !1154, !1156, !1160, !1164, !1168, !1170, !1174, !1178, !1182, !1184, !1186, !1190, !1198, !1202, !1206, !1210, !1212, !1218, !1220, !1226, !1230, !1234, !1238, !1242, !1246, !1250, !1252, !1254, !1258, !1262, !1266, !1268, !1272, !1276, !1278, !1280, !1284, !1288, !1292, !1296, !1297, !1298, !1299, !1300, !1301, !1302, !1303, !1304, !1305, !1306, !1310, !1314, !1319, !1323, !1327, !1332, !1336, !1338, !1340, !1342, !1344, !1346, !1348, !1350, !1352, !1354, !1356, !1358, !1360, !1362, !1366, !1372, !1377, !1381, !1383, !1385, !1387, !1389, !1396, !1400, !1404, !1408, !1412, !1416, !1421, !1425, !1427, !1431, !1437, !1441, !1446, !1448, !1450, !1454, !1458, !1460, !1462, !1464, !1466, !1470, !1472, !1474, !1478, !1482, !1486, !1490, !1494, !1498, !1500, !1504, !1508, !1512, !1516, !1518, !1520, !1524, !1528, !1529, !1530, !1531, !1532, !1533, !1541, !1549, !1552, !1553, !1555, !1557, !1559, !1561, !1565, !1567, !1569, !1571, !1573, !1575, !1577, !1579, !1581, !1585, !1589, !1591, !1595, !1599, !1601, !1603}
!100 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !102, file: !103, line: 200)
!101 = !DINamespace(name: "std", scope: null)
!102 = !DISubprogram(name: "abs", linkageName: "_ZL3absi", scope: !103, file: !103, line: 30, type: !104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!103 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math_forward_declares.h", directory: "/home/john")
!104 = !DISubroutineType(types: !105)
!105 = !{!106, !106}
!106 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!107 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !108, file: !103, line: 201)
!108 = !DISubprogram(name: "acos", linkageName: "_ZL4acosf", scope: !103, file: !103, line: 32, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!109 = !DISubroutineType(types: !110)
!110 = !{!111, !111}
!111 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!112 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !113, file: !103, line: 202)
!113 = !DISubprogram(name: "acosh", linkageName: "_ZL5acoshf", scope: !103, file: !103, line: 34, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!114 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !115, file: !103, line: 203)
!115 = !DISubprogram(name: "asin", linkageName: "_ZL4asinf", scope: !103, file: !103, line: 36, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!116 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !117, file: !103, line: 204)
!117 = !DISubprogram(name: "asinh", linkageName: "_ZL5asinhf", scope: !103, file: !103, line: 38, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!118 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !119, file: !103, line: 205)
!119 = !DISubprogram(name: "atan", linkageName: "_ZL4atanf", scope: !103, file: !103, line: 42, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!120 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !121, file: !103, line: 206)
!121 = !DISubprogram(name: "atan2", linkageName: "_ZL5atan2ff", scope: !103, file: !103, line: 40, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!122 = !DISubroutineType(types: !123)
!123 = !{!111, !111, !111}
!124 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !125, file: !103, line: 207)
!125 = !DISubprogram(name: "atanh", linkageName: "_ZL5atanhf", scope: !103, file: !103, line: 44, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!126 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !127, file: !103, line: 208)
!127 = !DISubprogram(name: "cbrt", linkageName: "_ZL4cbrtf", scope: !103, file: !103, line: 46, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!128 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !129, file: !103, line: 209)
!129 = !DISubprogram(name: "ceil", linkageName: "_ZL4ceilf", scope: !103, file: !103, line: 48, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!130 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !131, file: !103, line: 210)
!131 = !DISubprogram(name: "copysign", linkageName: "_ZL8copysignff", scope: !103, file: !103, line: 50, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!132 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !133, file: !103, line: 211)
!133 = !DISubprogram(name: "cos", linkageName: "_ZL3cosf", scope: !103, file: !103, line: 52, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!134 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !135, file: !103, line: 212)
!135 = !DISubprogram(name: "cosh", linkageName: "_ZL4coshf", scope: !103, file: !103, line: 54, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!136 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !137, file: !103, line: 213)
!137 = !DISubprogram(name: "erf", linkageName: "_ZL3erff", scope: !103, file: !103, line: 58, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!138 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !139, file: !103, line: 214)
!139 = !DISubprogram(name: "erfc", linkageName: "_ZL4erfcf", scope: !103, file: !103, line: 56, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!140 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !141, file: !103, line: 215)
!141 = !DISubprogram(name: "exp", linkageName: "_ZL3expf", scope: !103, file: !103, line: 62, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!142 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !143, file: !103, line: 216)
!143 = !DISubprogram(name: "exp2", linkageName: "_ZL4exp2f", scope: !103, file: !103, line: 60, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!144 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !145, file: !103, line: 217)
!145 = !DISubprogram(name: "expm1", linkageName: "_ZL5expm1f", scope: !103, file: !103, line: 64, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!146 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !147, file: !103, line: 218)
!147 = !DISubprogram(name: "fabs", linkageName: "_ZL4fabsf", scope: !103, file: !103, line: 66, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!148 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !149, file: !103, line: 219)
!149 = !DISubprogram(name: "fdim", linkageName: "_ZL4fdimff", scope: !103, file: !103, line: 68, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!150 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !151, file: !103, line: 220)
!151 = !DISubprogram(name: "floor", linkageName: "_ZL5floorf", scope: !103, file: !103, line: 70, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!152 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !153, file: !103, line: 221)
!153 = !DISubprogram(name: "fma", linkageName: "_ZL3fmafff", scope: !103, file: !103, line: 72, type: !154, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!154 = !DISubroutineType(types: !155)
!155 = !{!111, !111, !111, !111}
!156 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !157, file: !103, line: 222)
!157 = !DISubprogram(name: "fmax", linkageName: "_ZL4fmaxff", scope: !103, file: !103, line: 74, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!158 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !159, file: !103, line: 223)
!159 = !DISubprogram(name: "fmin", linkageName: "_ZL4fminff", scope: !103, file: !103, line: 76, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!160 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !161, file: !103, line: 224)
!161 = !DISubprogram(name: "fmod", linkageName: "_ZL4fmodff", scope: !103, file: !103, line: 78, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!162 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !163, file: !103, line: 225)
!163 = !DISubprogram(name: "fpclassify", linkageName: "_ZL10fpclassifyf", scope: !103, file: !103, line: 80, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!164 = !DISubroutineType(types: !165)
!165 = !{!106, !111}
!166 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !167, file: !103, line: 226)
!167 = !DISubprogram(name: "frexp", linkageName: "_ZL5frexpfPi", scope: !103, file: !103, line: 82, type: !168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!168 = !DISubroutineType(types: !169)
!169 = !{!111, !111, !170}
!170 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !106, size: 64)
!171 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !172, file: !103, line: 227)
!172 = !DISubprogram(name: "hypot", linkageName: "_ZL5hypotff", scope: !103, file: !103, line: 84, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!173 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !174, file: !103, line: 228)
!174 = !DISubprogram(name: "ilogb", linkageName: "_ZL5ilogbf", scope: !103, file: !103, line: 86, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!175 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !176, file: !103, line: 229)
!176 = !DISubprogram(name: "isfinite", linkageName: "_ZL8isfinitef", scope: !103, file: !103, line: 91, type: !177, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!177 = !DISubroutineType(types: !178)
!178 = !{!179, !111}
!179 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!180 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !181, file: !103, line: 230)
!181 = !DISubprogram(name: "isgreater", linkageName: "_ZL9isgreaterff", scope: !103, file: !103, line: 95, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!182 = !DISubroutineType(types: !183)
!183 = !{!179, !111, !111}
!184 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !185, file: !103, line: 231)
!185 = !DISubprogram(name: "isgreaterequal", linkageName: "_ZL14isgreaterequalff", scope: !103, file: !103, line: 94, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!186 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !187, file: !103, line: 232)
!187 = !DISubprogram(name: "isinf", linkageName: "_ZL5isinff", scope: !103, file: !103, line: 100, type: !177, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!188 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !189, file: !103, line: 233)
!189 = !DISubprogram(name: "isless", linkageName: "_ZL6islessff", scope: !103, file: !103, line: 104, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!190 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !191, file: !103, line: 234)
!191 = !DISubprogram(name: "islessequal", linkageName: "_ZL11islessequalff", scope: !103, file: !103, line: 103, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!192 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !193, file: !103, line: 235)
!193 = !DISubprogram(name: "islessgreater", linkageName: "_ZL13islessgreaterff", scope: !103, file: !103, line: 106, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!194 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !195, file: !103, line: 236)
!195 = !DISubprogram(name: "isnan", linkageName: "_ZL5isnanf", scope: !103, file: !103, line: 111, type: !177, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!196 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !197, file: !103, line: 237)
!197 = !DISubprogram(name: "isnormal", linkageName: "_ZL8isnormalf", scope: !103, file: !103, line: 113, type: !177, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!198 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !199, file: !103, line: 238)
!199 = !DISubprogram(name: "isunordered", linkageName: "_ZL11isunorderedff", scope: !103, file: !103, line: 115, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!200 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !201, file: !103, line: 239)
!201 = !DISubprogram(name: "labs", linkageName: "_ZL4labsl", scope: !103, file: !103, line: 116, type: !202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!202 = !DISubroutineType(types: !203)
!203 = !{!204, !204}
!204 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!205 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !206, file: !103, line: 240)
!206 = !DISubprogram(name: "ldexp", linkageName: "_ZL5ldexpfi", scope: !103, file: !103, line: 118, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!207 = !DISubroutineType(types: !208)
!208 = !{!111, !111, !106}
!209 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !210, file: !103, line: 241)
!210 = !DISubprogram(name: "lgamma", linkageName: "_ZL6lgammaf", scope: !103, file: !103, line: 120, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!211 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !212, file: !103, line: 242)
!212 = !DISubprogram(name: "llabs", linkageName: "_ZL5llabsx", scope: !103, file: !103, line: 121, type: !213, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!213 = !DISubroutineType(types: !214)
!214 = !{!215, !215}
!215 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!216 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !217, file: !103, line: 243)
!217 = !DISubprogram(name: "llrint", linkageName: "_ZL6llrintf", scope: !103, file: !103, line: 123, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!218 = !DISubroutineType(types: !219)
!219 = !{!215, !111}
!220 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !221, file: !103, line: 244)
!221 = !DISubprogram(name: "log", linkageName: "_ZL3logf", scope: !103, file: !103, line: 133, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!222 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !223, file: !103, line: 245)
!223 = !DISubprogram(name: "log10", linkageName: "_ZL5log10f", scope: !103, file: !103, line: 125, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!224 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !225, file: !103, line: 246)
!225 = !DISubprogram(name: "log1p", linkageName: "_ZL5log1pf", scope: !103, file: !103, line: 127, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!226 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !227, file: !103, line: 247)
!227 = !DISubprogram(name: "log2", linkageName: "_ZL4log2f", scope: !103, file: !103, line: 129, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!228 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !229, file: !103, line: 248)
!229 = !DISubprogram(name: "logb", linkageName: "_ZL4logbf", scope: !103, file: !103, line: 131, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!230 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !231, file: !103, line: 249)
!231 = !DISubprogram(name: "lrint", linkageName: "_ZL5lrintf", scope: !103, file: !103, line: 135, type: !232, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!232 = !DISubroutineType(types: !233)
!233 = !{!204, !111}
!234 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !235, file: !103, line: 250)
!235 = !DISubprogram(name: "lround", linkageName: "_ZL6lroundf", scope: !103, file: !103, line: 137, type: !232, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!236 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !237, file: !103, line: 251)
!237 = !DISubprogram(name: "llround", linkageName: "_ZL7llroundf", scope: !103, file: !103, line: 138, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!238 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !239, file: !103, line: 252)
!239 = !DISubprogram(name: "modf", linkageName: "_ZL4modffPf", scope: !103, file: !103, line: 140, type: !240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!240 = !DISubroutineType(types: !241)
!241 = !{!111, !111, !242}
!242 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !111, size: 64)
!243 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !244, file: !103, line: 253)
!244 = !DISubprogram(name: "nan", linkageName: "_ZL3nanPKc", scope: !103, file: !103, line: 141, type: !245, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!245 = !DISubroutineType(types: !246)
!246 = !{!7, !247}
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !248, size: 64)
!248 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !249)
!249 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!250 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !251, file: !103, line: 254)
!251 = !DISubprogram(name: "nanf", linkageName: "_ZL4nanfPKc", scope: !103, file: !103, line: 142, type: !252, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!252 = !DISubroutineType(types: !253)
!253 = !{!111, !247}
!254 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !255, file: !103, line: 255)
!255 = !DISubprogram(name: "nearbyint", linkageName: "_ZL9nearbyintf", scope: !103, file: !103, line: 144, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!256 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !257, file: !103, line: 256)
!257 = !DISubprogram(name: "nextafter", linkageName: "_ZL9nextafterff", scope: !103, file: !103, line: 146, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!258 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !259, file: !103, line: 257)
!259 = !DISubprogram(name: "pow", linkageName: "_ZL3powfi", scope: !103, file: !103, line: 150, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!260 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !261, file: !103, line: 258)
!261 = !DISubprogram(name: "remainder", linkageName: "_ZL9remainderff", scope: !103, file: !103, line: 152, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!262 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !263, file: !103, line: 259)
!263 = !DISubprogram(name: "remquo", linkageName: "_ZL6remquoffPi", scope: !103, file: !103, line: 154, type: !264, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!264 = !DISubroutineType(types: !265)
!265 = !{!111, !111, !111, !170}
!266 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !267, file: !103, line: 260)
!267 = !DISubprogram(name: "rint", linkageName: "_ZL4rintf", scope: !103, file: !103, line: 156, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!268 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !269, file: !103, line: 261)
!269 = !DISubprogram(name: "round", linkageName: "_ZL5roundf", scope: !103, file: !103, line: 158, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!270 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !271, file: !103, line: 262)
!271 = !DISubprogram(name: "scalbln", linkageName: "_ZL7scalblnfl", scope: !103, file: !103, line: 160, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!272 = !DISubroutineType(types: !273)
!273 = !{!111, !111, !204}
!274 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !275, file: !103, line: 263)
!275 = !DISubprogram(name: "scalbn", linkageName: "_ZL6scalbnfi", scope: !103, file: !103, line: 162, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!276 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !277, file: !103, line: 264)
!277 = !DISubprogram(name: "signbit", linkageName: "_ZL7signbitf", scope: !103, file: !103, line: 167, type: !177, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!278 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !279, file: !103, line: 265)
!279 = !DISubprogram(name: "sin", linkageName: "_ZL3sinf", scope: !103, file: !103, line: 169, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!280 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !281, file: !103, line: 266)
!281 = !DISubprogram(name: "sinh", linkageName: "_ZL4sinhf", scope: !103, file: !103, line: 171, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!282 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !283, file: !103, line: 267)
!283 = !DISubprogram(name: "sqrt", linkageName: "_ZL4sqrtf", scope: !103, file: !103, line: 173, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!284 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !285, file: !103, line: 268)
!285 = !DISubprogram(name: "tan", linkageName: "_ZL3tanf", scope: !103, file: !103, line: 175, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!286 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !287, file: !103, line: 269)
!287 = !DISubprogram(name: "tanh", linkageName: "_ZL4tanhf", scope: !103, file: !103, line: 177, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!288 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !289, file: !103, line: 270)
!289 = !DISubprogram(name: "tgamma", linkageName: "_ZL6tgammaf", scope: !103, file: !103, line: 179, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!290 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !291, file: !103, line: 271)
!291 = !DISubprogram(name: "trunc", linkageName: "_ZL5truncf", scope: !103, file: !103, line: 181, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!292 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !293, file: !295, line: 52)
!293 = !DISubprogram(name: "abs", scope: !294, file: !294, line: 980, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!294 = !DIFile(filename: "/usr/include/stdlib.h", directory: "")
!295 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/bits/std_abs.h", directory: "")
!296 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !297, file: !301, line: 89)
!297 = !DISubprogram(name: "acos", scope: !298, file: !298, line: 53, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!298 = !DIFile(filename: "/usr/include/bits/mathcalls.h", directory: "")
!299 = !DISubroutineType(types: !300)
!300 = !{!7, !7}
!301 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cmath", directory: "")
!302 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !303, file: !301, line: 108)
!303 = !DISubprogram(name: "asin", scope: !298, file: !298, line: 55, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!304 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !305, file: !301, line: 127)
!305 = !DISubprogram(name: "atan", scope: !298, file: !298, line: 57, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!306 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !307, file: !301, line: 146)
!307 = !DISubprogram(name: "atan2", scope: !298, file: !298, line: 59, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!308 = !DISubroutineType(types: !309)
!309 = !{!7, !7, !7}
!310 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !311, file: !301, line: 158)
!311 = !DISubprogram(name: "ceil", scope: !298, file: !298, line: 174, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!312 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !313, file: !301, line: 177)
!313 = !DISubprogram(name: "cos", scope: !298, file: !298, line: 62, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!314 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !315, file: !301, line: 196)
!315 = !DISubprogram(name: "cosh", scope: !298, file: !298, line: 71, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!316 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !317, file: !301, line: 215)
!317 = !DISubprogram(name: "exp", scope: !298, file: !298, line: 95, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!318 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !319, file: !301, line: 234)
!319 = !DISubprogram(name: "fabs", scope: !298, file: !298, line: 177, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!320 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !321, file: !301, line: 253)
!321 = !DISubprogram(name: "floor", scope: !298, file: !298, line: 180, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!322 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !323, file: !301, line: 272)
!323 = !DISubprogram(name: "fmod", scope: !298, file: !298, line: 183, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!324 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !325, file: !301, line: 284)
!325 = !DISubprogram(name: "frexp", scope: !298, file: !298, line: 98, type: !326, flags: DIFlagPrototyped, spFlags: 0)
!326 = !DISubroutineType(types: !327)
!327 = !{!7, !7, !170}
!328 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !329, file: !301, line: 303)
!329 = !DISubprogram(name: "ldexp", scope: !298, file: !298, line: 101, type: !330, flags: DIFlagPrototyped, spFlags: 0)
!330 = !DISubroutineType(types: !331)
!331 = !{!7, !7, !106}
!332 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !333, file: !301, line: 322)
!333 = !DISubprogram(name: "log", scope: !298, file: !298, line: 104, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!334 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !335, file: !301, line: 341)
!335 = !DISubprogram(name: "log10", scope: !298, file: !298, line: 107, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!336 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !337, file: !301, line: 360)
!337 = !DISubprogram(name: "modf", scope: !298, file: !298, line: 110, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!338 = !DISubroutineType(types: !339)
!339 = !{!7, !7, !6}
!340 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !341, file: !301, line: 372)
!341 = !DISubprogram(name: "pow", scope: !298, file: !298, line: 155, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!342 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !343, file: !301, line: 400)
!343 = !DISubprogram(name: "sin", scope: !298, file: !298, line: 64, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!344 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !345, file: !301, line: 419)
!345 = !DISubprogram(name: "sinh", scope: !298, file: !298, line: 73, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!346 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !347, file: !301, line: 438)
!347 = !DISubprogram(name: "sqrt", scope: !298, file: !298, line: 158, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!348 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !349, file: !301, line: 457)
!349 = !DISubprogram(name: "tan", scope: !298, file: !298, line: 66, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!350 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !351, file: !301, line: 476)
!351 = !DISubprogram(name: "tanh", scope: !298, file: !298, line: 75, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!352 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !353, file: !301, line: 1820)
!353 = !DISubprogram(name: "acosf", scope: !298, file: !298, line: 53, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!354 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !355, file: !301, line: 1823)
!355 = !DISubprogram(name: "acosl", scope: !298, file: !298, line: 53, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!356 = !DISubroutineType(types: !357)
!357 = !{!358, !358}
!358 = !DIBasicType(name: "long double", size: 64, encoding: DW_ATE_float)
!359 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !360, file: !301, line: 1827)
!360 = !DISubprogram(name: "asinf", scope: !298, file: !298, line: 55, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!361 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !362, file: !301, line: 1830)
!362 = !DISubprogram(name: "asinl", scope: !298, file: !298, line: 55, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!363 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !364, file: !301, line: 1834)
!364 = !DISubprogram(name: "atanf", scope: !298, file: !298, line: 57, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!365 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !366, file: !301, line: 1837)
!366 = !DISubprogram(name: "atanl", scope: !298, file: !298, line: 57, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!367 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !368, file: !301, line: 1841)
!368 = !DISubprogram(name: "atan2f", scope: !298, file: !298, line: 59, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!369 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !370, file: !301, line: 1844)
!370 = !DISubprogram(name: "atan2l", scope: !298, file: !298, line: 59, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!371 = !DISubroutineType(types: !372)
!372 = !{!358, !358, !358}
!373 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !374, file: !301, line: 1848)
!374 = !DISubprogram(name: "ceilf", scope: !298, file: !298, line: 174, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!375 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !376, file: !301, line: 1851)
!376 = !DISubprogram(name: "ceill", scope: !298, file: !298, line: 174, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!377 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !378, file: !301, line: 1855)
!378 = !DISubprogram(name: "cosf", scope: !298, file: !298, line: 62, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!379 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !380, file: !301, line: 1858)
!380 = !DISubprogram(name: "cosl", scope: !298, file: !298, line: 62, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!381 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !382, file: !301, line: 1862)
!382 = !DISubprogram(name: "coshf", scope: !298, file: !298, line: 71, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!383 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !384, file: !301, line: 1865)
!384 = !DISubprogram(name: "coshl", scope: !298, file: !298, line: 71, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!385 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !386, file: !301, line: 1869)
!386 = !DISubprogram(name: "expf", scope: !298, file: !298, line: 95, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!387 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !388, file: !301, line: 1872)
!388 = !DISubprogram(name: "expl", scope: !298, file: !298, line: 95, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!389 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !390, file: !301, line: 1876)
!390 = !DISubprogram(name: "fabsf", scope: !298, file: !298, line: 177, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!391 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !392, file: !301, line: 1879)
!392 = !DISubprogram(name: "fabsl", scope: !298, file: !298, line: 177, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!393 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !394, file: !301, line: 1883)
!394 = !DISubprogram(name: "floorf", scope: !298, file: !298, line: 180, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!395 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !396, file: !301, line: 1886)
!396 = !DISubprogram(name: "floorl", scope: !298, file: !298, line: 180, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!397 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !398, file: !301, line: 1890)
!398 = !DISubprogram(name: "fmodf", scope: !298, file: !298, line: 183, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!399 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !400, file: !301, line: 1893)
!400 = !DISubprogram(name: "fmodl", scope: !298, file: !298, line: 183, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!401 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !402, file: !301, line: 1897)
!402 = !DISubprogram(name: "frexpf", scope: !298, file: !298, line: 98, type: !168, flags: DIFlagPrototyped, spFlags: 0)
!403 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !404, file: !301, line: 1900)
!404 = !DISubprogram(name: "frexpl", scope: !298, file: !298, line: 98, type: !405, flags: DIFlagPrototyped, spFlags: 0)
!405 = !DISubroutineType(types: !406)
!406 = !{!358, !358, !170}
!407 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !408, file: !301, line: 1904)
!408 = !DISubprogram(name: "ldexpf", scope: !298, file: !298, line: 101, type: !207, flags: DIFlagPrototyped, spFlags: 0)
!409 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !410, file: !301, line: 1907)
!410 = !DISubprogram(name: "ldexpl", scope: !298, file: !298, line: 101, type: !411, flags: DIFlagPrototyped, spFlags: 0)
!411 = !DISubroutineType(types: !412)
!412 = !{!358, !358, !106}
!413 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !414, file: !301, line: 1911)
!414 = !DISubprogram(name: "logf", scope: !298, file: !298, line: 104, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!415 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !416, file: !301, line: 1914)
!416 = !DISubprogram(name: "logl", scope: !298, file: !298, line: 104, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!417 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !418, file: !301, line: 1918)
!418 = !DISubprogram(name: "log10f", scope: !298, file: !298, line: 107, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!419 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !420, file: !301, line: 1921)
!420 = !DISubprogram(name: "log10l", scope: !298, file: !298, line: 107, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!421 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !422, file: !301, line: 1925)
!422 = !DISubprogram(name: "modff", scope: !298, file: !298, line: 110, type: !240, flags: DIFlagPrototyped, spFlags: 0)
!423 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !424, file: !301, line: 1928)
!424 = !DISubprogram(name: "modfl", scope: !298, file: !298, line: 110, type: !425, flags: DIFlagPrototyped, spFlags: 0)
!425 = !DISubroutineType(types: !426)
!426 = !{!358, !358, !427}
!427 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !358, size: 64)
!428 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !429, file: !301, line: 1932)
!429 = !DISubprogram(name: "powf", scope: !298, file: !298, line: 155, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!430 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !431, file: !301, line: 1935)
!431 = !DISubprogram(name: "powl", scope: !298, file: !298, line: 155, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!432 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !433, file: !301, line: 1939)
!433 = !DISubprogram(name: "sinf", scope: !298, file: !298, line: 64, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!434 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !435, file: !301, line: 1942)
!435 = !DISubprogram(name: "sinl", scope: !298, file: !298, line: 64, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!436 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !437, file: !301, line: 1946)
!437 = !DISubprogram(name: "sinhf", scope: !298, file: !298, line: 73, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!438 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !439, file: !301, line: 1949)
!439 = !DISubprogram(name: "sinhl", scope: !298, file: !298, line: 73, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!440 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !441, file: !301, line: 1953)
!441 = !DISubprogram(name: "sqrtf", scope: !298, file: !298, line: 158, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!442 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !443, file: !301, line: 1956)
!443 = !DISubprogram(name: "sqrtl", scope: !298, file: !298, line: 158, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!444 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !445, file: !301, line: 1960)
!445 = !DISubprogram(name: "tanf", scope: !298, file: !298, line: 66, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!446 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !447, file: !301, line: 1963)
!447 = !DISubprogram(name: "tanl", scope: !298, file: !298, line: 66, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!448 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !449, file: !301, line: 1967)
!449 = !DISubprogram(name: "tanhf", scope: !298, file: !298, line: 75, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!450 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !451, file: !301, line: 1970)
!451 = !DISubprogram(name: "tanhl", scope: !298, file: !298, line: 75, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!452 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !453, file: !301, line: 2085)
!453 = !DIDerivedType(tag: DW_TAG_typedef, name: "double_t", file: !454, line: 164, baseType: !7)
!454 = !DIFile(filename: "/usr/include/math.h", directory: "")
!455 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !456, file: !301, line: 2086)
!456 = !DIDerivedType(tag: DW_TAG_typedef, name: "float_t", file: !454, line: 163, baseType: !111)
!457 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !458, file: !301, line: 2090)
!458 = !DISubprogram(name: "acosh", scope: !298, file: !298, line: 85, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!459 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !460, file: !301, line: 2091)
!460 = !DISubprogram(name: "acoshf", scope: !298, file: !298, line: 85, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!461 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !462, file: !301, line: 2092)
!462 = !DISubprogram(name: "acoshl", scope: !298, file: !298, line: 85, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!463 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !464, file: !301, line: 2094)
!464 = !DISubprogram(name: "asinh", scope: !298, file: !298, line: 87, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!465 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !466, file: !301, line: 2095)
!466 = !DISubprogram(name: "asinhf", scope: !298, file: !298, line: 87, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!467 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !468, file: !301, line: 2096)
!468 = !DISubprogram(name: "asinhl", scope: !298, file: !298, line: 87, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!469 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !470, file: !301, line: 2098)
!470 = !DISubprogram(name: "atanh", scope: !298, file: !298, line: 89, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!471 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !472, file: !301, line: 2099)
!472 = !DISubprogram(name: "atanhf", scope: !298, file: !298, line: 89, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!473 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !474, file: !301, line: 2100)
!474 = !DISubprogram(name: "atanhl", scope: !298, file: !298, line: 89, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!475 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !476, file: !301, line: 2102)
!476 = !DISubprogram(name: "cbrt", scope: !298, file: !298, line: 167, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!477 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !478, file: !301, line: 2103)
!478 = !DISubprogram(name: "cbrtf", scope: !298, file: !298, line: 167, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!479 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !480, file: !301, line: 2104)
!480 = !DISubprogram(name: "cbrtl", scope: !298, file: !298, line: 167, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!481 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !482, file: !301, line: 2106)
!482 = !DISubprogram(name: "copysign", scope: !298, file: !298, line: 213, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!483 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !484, file: !301, line: 2107)
!484 = !DISubprogram(name: "copysignf", scope: !298, file: !298, line: 213, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!485 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !486, file: !301, line: 2108)
!486 = !DISubprogram(name: "copysignl", scope: !298, file: !298, line: 213, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!487 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !488, file: !301, line: 2110)
!488 = !DISubprogram(name: "erf", scope: !298, file: !298, line: 246, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!489 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !490, file: !301, line: 2111)
!490 = !DISubprogram(name: "erff", scope: !298, file: !298, line: 246, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!491 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !492, file: !301, line: 2112)
!492 = !DISubprogram(name: "erfl", scope: !298, file: !298, line: 246, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!493 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !494, file: !301, line: 2114)
!494 = !DISubprogram(name: "erfc", scope: !298, file: !298, line: 247, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!495 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !496, file: !301, line: 2115)
!496 = !DISubprogram(name: "erfcf", scope: !298, file: !298, line: 247, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!497 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !498, file: !301, line: 2116)
!498 = !DISubprogram(name: "erfcl", scope: !298, file: !298, line: 247, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!499 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !500, file: !301, line: 2118)
!500 = !DISubprogram(name: "exp2", scope: !298, file: !298, line: 145, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!501 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !502, file: !301, line: 2119)
!502 = !DISubprogram(name: "exp2f", scope: !298, file: !298, line: 145, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!503 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !504, file: !301, line: 2120)
!504 = !DISubprogram(name: "exp2l", scope: !298, file: !298, line: 145, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!505 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !506, file: !301, line: 2122)
!506 = !DISubprogram(name: "expm1", scope: !298, file: !298, line: 134, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!507 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !508, file: !301, line: 2123)
!508 = !DISubprogram(name: "expm1f", scope: !298, file: !298, line: 134, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!509 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !510, file: !301, line: 2124)
!510 = !DISubprogram(name: "expm1l", scope: !298, file: !298, line: 134, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!511 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !512, file: !301, line: 2126)
!512 = !DISubprogram(name: "fdim", scope: !298, file: !298, line: 344, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!513 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !514, file: !301, line: 2127)
!514 = !DISubprogram(name: "fdimf", scope: !298, file: !298, line: 344, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!515 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !516, file: !301, line: 2128)
!516 = !DISubprogram(name: "fdiml", scope: !298, file: !298, line: 344, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!517 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !518, file: !301, line: 2130)
!518 = !DISubprogram(name: "fma", scope: !298, file: !298, line: 355, type: !519, flags: DIFlagPrototyped, spFlags: 0)
!519 = !DISubroutineType(types: !520)
!520 = !{!7, !7, !7, !7}
!521 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !522, file: !301, line: 2131)
!522 = !DISubprogram(name: "fmaf", scope: !298, file: !298, line: 355, type: !154, flags: DIFlagPrototyped, spFlags: 0)
!523 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !524, file: !301, line: 2132)
!524 = !DISubprogram(name: "fmal", scope: !298, file: !298, line: 355, type: !525, flags: DIFlagPrototyped, spFlags: 0)
!525 = !DISubroutineType(types: !526)
!526 = !{!358, !358, !358, !358}
!527 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !528, file: !301, line: 2134)
!528 = !DISubprogram(name: "fmax", scope: !298, file: !298, line: 348, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!529 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !530, file: !301, line: 2135)
!530 = !DISubprogram(name: "fmaxf", scope: !298, file: !298, line: 348, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!531 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !532, file: !301, line: 2136)
!532 = !DISubprogram(name: "fmaxl", scope: !298, file: !298, line: 348, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!533 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !534, file: !301, line: 2138)
!534 = !DISubprogram(name: "fmin", scope: !298, file: !298, line: 351, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!535 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !536, file: !301, line: 2139)
!536 = !DISubprogram(name: "fminf", scope: !298, file: !298, line: 351, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!537 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !538, file: !301, line: 2140)
!538 = !DISubprogram(name: "fminl", scope: !298, file: !298, line: 351, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!539 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !540, file: !301, line: 2142)
!540 = !DISubprogram(name: "hypot", scope: !298, file: !298, line: 162, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!541 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !542, file: !301, line: 2143)
!542 = !DISubprogram(name: "hypotf", scope: !298, file: !298, line: 162, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!543 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !544, file: !301, line: 2144)
!544 = !DISubprogram(name: "hypotl", scope: !298, file: !298, line: 162, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!545 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !546, file: !301, line: 2146)
!546 = !DISubprogram(name: "ilogb", scope: !298, file: !298, line: 298, type: !547, flags: DIFlagPrototyped, spFlags: 0)
!547 = !DISubroutineType(types: !548)
!548 = !{!106, !7}
!549 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !550, file: !301, line: 2147)
!550 = !DISubprogram(name: "ilogbf", scope: !298, file: !298, line: 298, type: !164, flags: DIFlagPrototyped, spFlags: 0)
!551 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !552, file: !301, line: 2148)
!552 = !DISubprogram(name: "ilogbl", scope: !298, file: !298, line: 298, type: !553, flags: DIFlagPrototyped, spFlags: 0)
!553 = !DISubroutineType(types: !554)
!554 = !{!106, !358}
!555 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !556, file: !301, line: 2150)
!556 = !DISubprogram(name: "lgamma", scope: !298, file: !298, line: 248, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!557 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !558, file: !301, line: 2151)
!558 = !DISubprogram(name: "lgammaf", scope: !298, file: !298, line: 248, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!559 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !560, file: !301, line: 2152)
!560 = !DISubprogram(name: "lgammal", scope: !298, file: !298, line: 248, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!561 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !562, file: !301, line: 2155)
!562 = !DISubprogram(name: "llrint", scope: !298, file: !298, line: 334, type: !563, flags: DIFlagPrototyped, spFlags: 0)
!563 = !DISubroutineType(types: !564)
!564 = !{!215, !7}
!565 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !566, file: !301, line: 2156)
!566 = !DISubprogram(name: "llrintf", scope: !298, file: !298, line: 334, type: !218, flags: DIFlagPrototyped, spFlags: 0)
!567 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !568, file: !301, line: 2157)
!568 = !DISubprogram(name: "llrintl", scope: !298, file: !298, line: 334, type: !569, flags: DIFlagPrototyped, spFlags: 0)
!569 = !DISubroutineType(types: !570)
!570 = !{!215, !358}
!571 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !572, file: !301, line: 2159)
!572 = !DISubprogram(name: "llround", scope: !298, file: !298, line: 340, type: !563, flags: DIFlagPrototyped, spFlags: 0)
!573 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !574, file: !301, line: 2160)
!574 = !DISubprogram(name: "llroundf", scope: !298, file: !298, line: 340, type: !218, flags: DIFlagPrototyped, spFlags: 0)
!575 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !576, file: !301, line: 2161)
!576 = !DISubprogram(name: "llroundl", scope: !298, file: !298, line: 340, type: !569, flags: DIFlagPrototyped, spFlags: 0)
!577 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !578, file: !301, line: 2164)
!578 = !DISubprogram(name: "log1p", scope: !298, file: !298, line: 137, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!579 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !580, file: !301, line: 2165)
!580 = !DISubprogram(name: "log1pf", scope: !298, file: !298, line: 137, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!581 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !582, file: !301, line: 2166)
!582 = !DISubprogram(name: "log1pl", scope: !298, file: !298, line: 137, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!583 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !584, file: !301, line: 2168)
!584 = !DISubprogram(name: "log2", scope: !298, file: !298, line: 148, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!585 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !586, file: !301, line: 2169)
!586 = !DISubprogram(name: "log2f", scope: !298, file: !298, line: 148, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!587 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !588, file: !301, line: 2170)
!588 = !DISubprogram(name: "log2l", scope: !298, file: !298, line: 148, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!589 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !590, file: !301, line: 2172)
!590 = !DISubprogram(name: "logb", scope: !298, file: !298, line: 140, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!591 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !592, file: !301, line: 2173)
!592 = !DISubprogram(name: "logbf", scope: !298, file: !298, line: 140, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!593 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !594, file: !301, line: 2174)
!594 = !DISubprogram(name: "logbl", scope: !298, file: !298, line: 140, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!595 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !596, file: !301, line: 2176)
!596 = !DISubprogram(name: "lrint", scope: !298, file: !298, line: 332, type: !597, flags: DIFlagPrototyped, spFlags: 0)
!597 = !DISubroutineType(types: !598)
!598 = !{!204, !7}
!599 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !600, file: !301, line: 2177)
!600 = !DISubprogram(name: "lrintf", scope: !298, file: !298, line: 332, type: !232, flags: DIFlagPrototyped, spFlags: 0)
!601 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !602, file: !301, line: 2178)
!602 = !DISubprogram(name: "lrintl", scope: !298, file: !298, line: 332, type: !603, flags: DIFlagPrototyped, spFlags: 0)
!603 = !DISubroutineType(types: !604)
!604 = !{!204, !358}
!605 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !606, file: !301, line: 2180)
!606 = !DISubprogram(name: "lround", scope: !298, file: !298, line: 338, type: !597, flags: DIFlagPrototyped, spFlags: 0)
!607 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !608, file: !301, line: 2181)
!608 = !DISubprogram(name: "lroundf", scope: !298, file: !298, line: 338, type: !232, flags: DIFlagPrototyped, spFlags: 0)
!609 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !610, file: !301, line: 2182)
!610 = !DISubprogram(name: "lroundl", scope: !298, file: !298, line: 338, type: !603, flags: DIFlagPrototyped, spFlags: 0)
!611 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !612, file: !301, line: 2184)
!612 = !DISubprogram(name: "nan", scope: !298, file: !298, line: 218, type: !245, flags: DIFlagPrototyped, spFlags: 0)
!613 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !614, file: !301, line: 2185)
!614 = !DISubprogram(name: "nanf", scope: !298, file: !298, line: 218, type: !252, flags: DIFlagPrototyped, spFlags: 0)
!615 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !616, file: !301, line: 2186)
!616 = !DISubprogram(name: "nanl", scope: !298, file: !298, line: 218, type: !617, flags: DIFlagPrototyped, spFlags: 0)
!617 = !DISubroutineType(types: !618)
!618 = !{!358, !247}
!619 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !620, file: !301, line: 2188)
!620 = !DISubprogram(name: "nearbyint", scope: !298, file: !298, line: 312, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!621 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !622, file: !301, line: 2189)
!622 = !DISubprogram(name: "nearbyintf", scope: !298, file: !298, line: 312, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!623 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !624, file: !301, line: 2190)
!624 = !DISubprogram(name: "nearbyintl", scope: !298, file: !298, line: 312, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!625 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !626, file: !301, line: 2192)
!626 = !DISubprogram(name: "nextafter", scope: !298, file: !298, line: 277, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!627 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !628, file: !301, line: 2193)
!628 = !DISubprogram(name: "nextafterf", scope: !298, file: !298, line: 277, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!629 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !630, file: !301, line: 2194)
!630 = !DISubprogram(name: "nextafterl", scope: !298, file: !298, line: 277, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!631 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !632, file: !301, line: 2196)
!632 = !DISubprogram(name: "nexttoward", scope: !298, file: !298, line: 279, type: !633, flags: DIFlagPrototyped, spFlags: 0)
!633 = !DISubroutineType(types: !634)
!634 = !{!7, !7, !358}
!635 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !636, file: !301, line: 2197)
!636 = !DISubprogram(name: "nexttowardf", scope: !298, file: !298, line: 279, type: !637, flags: DIFlagPrototyped, spFlags: 0)
!637 = !DISubroutineType(types: !638)
!638 = !{!111, !111, !358}
!639 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !640, file: !301, line: 2198)
!640 = !DISubprogram(name: "nexttowardl", scope: !298, file: !298, line: 279, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!641 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !642, file: !301, line: 2200)
!642 = !DISubprogram(name: "remainder", scope: !298, file: !298, line: 290, type: !308, flags: DIFlagPrototyped, spFlags: 0)
!643 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !644, file: !301, line: 2201)
!644 = !DISubprogram(name: "remainderf", scope: !298, file: !298, line: 290, type: !122, flags: DIFlagPrototyped, spFlags: 0)
!645 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !646, file: !301, line: 2202)
!646 = !DISubprogram(name: "remainderl", scope: !298, file: !298, line: 290, type: !371, flags: DIFlagPrototyped, spFlags: 0)
!647 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !648, file: !301, line: 2204)
!648 = !DISubprogram(name: "remquo", scope: !298, file: !298, line: 325, type: !649, flags: DIFlagPrototyped, spFlags: 0)
!649 = !DISubroutineType(types: !650)
!650 = !{!7, !7, !7, !170}
!651 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !652, file: !301, line: 2205)
!652 = !DISubprogram(name: "remquof", scope: !298, file: !298, line: 325, type: !264, flags: DIFlagPrototyped, spFlags: 0)
!653 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !654, file: !301, line: 2206)
!654 = !DISubprogram(name: "remquol", scope: !298, file: !298, line: 325, type: !655, flags: DIFlagPrototyped, spFlags: 0)
!655 = !DISubroutineType(types: !656)
!656 = !{!358, !358, !358, !170}
!657 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !658, file: !301, line: 2208)
!658 = !DISubprogram(name: "rint", scope: !298, file: !298, line: 274, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!659 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !660, file: !301, line: 2209)
!660 = !DISubprogram(name: "rintf", scope: !298, file: !298, line: 274, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!661 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !662, file: !301, line: 2210)
!662 = !DISubprogram(name: "rintl", scope: !298, file: !298, line: 274, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!663 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !664, file: !301, line: 2212)
!664 = !DISubprogram(name: "round", scope: !298, file: !298, line: 316, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!665 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !666, file: !301, line: 2213)
!666 = !DISubprogram(name: "roundf", scope: !298, file: !298, line: 316, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!667 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !668, file: !301, line: 2214)
!668 = !DISubprogram(name: "roundl", scope: !298, file: !298, line: 316, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!669 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !670, file: !301, line: 2216)
!670 = !DISubprogram(name: "scalbln", scope: !298, file: !298, line: 308, type: !671, flags: DIFlagPrototyped, spFlags: 0)
!671 = !DISubroutineType(types: !672)
!672 = !{!7, !7, !204}
!673 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !674, file: !301, line: 2217)
!674 = !DISubprogram(name: "scalblnf", scope: !298, file: !298, line: 308, type: !272, flags: DIFlagPrototyped, spFlags: 0)
!675 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !676, file: !301, line: 2218)
!676 = !DISubprogram(name: "scalblnl", scope: !298, file: !298, line: 308, type: !677, flags: DIFlagPrototyped, spFlags: 0)
!677 = !DISubroutineType(types: !678)
!678 = !{!358, !358, !204}
!679 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !680, file: !301, line: 2220)
!680 = !DISubprogram(name: "scalbn", scope: !298, file: !298, line: 294, type: !330, flags: DIFlagPrototyped, spFlags: 0)
!681 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !682, file: !301, line: 2221)
!682 = !DISubprogram(name: "scalbnf", scope: !298, file: !298, line: 294, type: !207, flags: DIFlagPrototyped, spFlags: 0)
!683 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !684, file: !301, line: 2222)
!684 = !DISubprogram(name: "scalbnl", scope: !298, file: !298, line: 294, type: !411, flags: DIFlagPrototyped, spFlags: 0)
!685 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !686, file: !301, line: 2224)
!686 = !DISubprogram(name: "tgamma", scope: !298, file: !298, line: 253, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!687 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !688, file: !301, line: 2225)
!688 = !DISubprogram(name: "tgammaf", scope: !298, file: !298, line: 253, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!689 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !690, file: !301, line: 2226)
!690 = !DISubprogram(name: "tgammal", scope: !298, file: !298, line: 253, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!691 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !692, file: !301, line: 2228)
!692 = !DISubprogram(name: "trunc", scope: !298, file: !298, line: 320, type: !299, flags: DIFlagPrototyped, spFlags: 0)
!693 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !694, file: !301, line: 2229)
!694 = !DISubprogram(name: "truncf", scope: !298, file: !298, line: 320, type: !109, flags: DIFlagPrototyped, spFlags: 0)
!695 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !696, file: !301, line: 2230)
!696 = !DISubprogram(name: "truncl", scope: !298, file: !298, line: 320, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!697 = !DIImportedEntity(tag: DW_TAG_imported_module, scope: !698, entity: !699, file: !700, line: 58)
!698 = !DINamespace(name: "__gnu_debug", scope: null)
!699 = !DINamespace(name: "__debug", scope: !101)
!700 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/debug/debug.h", directory: "")
!701 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !702, file: !704, line: 131)
!702 = !DIDerivedType(tag: DW_TAG_typedef, name: "div_t", file: !294, line: 63, baseType: !703)
!703 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !294, line: 59, size: 64, flags: DIFlagFwdDecl, identifier: "_ZTS5div_t")
!704 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cstdlib", directory: "")
!705 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !706, file: !704, line: 132)
!706 = !DIDerivedType(tag: DW_TAG_typedef, name: "ldiv_t", file: !294, line: 71, baseType: !707)
!707 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !294, line: 67, size: 128, flags: DIFlagTypePassByValue, elements: !708, identifier: "_ZTS6ldiv_t")
!708 = !{!709, !710}
!709 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !707, file: !294, line: 69, baseType: !204, size: 64)
!710 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !707, file: !294, line: 70, baseType: !204, size: 64, offset: 64)
!711 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !712, file: !704, line: 134)
!712 = !DISubprogram(name: "abort", scope: !294, file: !294, line: 730, type: !713, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!713 = !DISubroutineType(types: !714)
!714 = !{null}
!715 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !716, file: !704, line: 136)
!716 = !DISubprogram(name: "aligned_alloc", scope: !294, file: !294, line: 724, type: !717, flags: DIFlagPrototyped, spFlags: 0)
!717 = !DISubroutineType(types: !718)
!718 = !{!719, !720, !720}
!719 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!720 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !721, line: 18, baseType: !722)
!721 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__stddef_size_t.h", directory: "/home/john")
!722 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!723 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !724, file: !704, line: 138)
!724 = !DISubprogram(name: "atexit", scope: !294, file: !294, line: 734, type: !725, flags: DIFlagPrototyped, spFlags: 0)
!725 = !DISubroutineType(types: !726)
!726 = !{!106, !727}
!727 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !713, size: 64)
!728 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !729, file: !704, line: 141)
!729 = !DISubprogram(name: "at_quick_exit", scope: !294, file: !294, line: 739, type: !725, flags: DIFlagPrototyped, spFlags: 0)
!730 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !731, file: !704, line: 144)
!731 = !DISubprogram(name: "atof", scope: !294, file: !294, line: 102, type: !245, flags: DIFlagPrototyped, spFlags: 0)
!732 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !733, file: !704, line: 145)
!733 = !DISubprogram(name: "atoi", scope: !294, file: !294, line: 105, type: !734, flags: DIFlagPrototyped, spFlags: 0)
!734 = !DISubroutineType(types: !735)
!735 = !{!106, !247}
!736 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !737, file: !704, line: 146)
!737 = !DISubprogram(name: "atol", scope: !294, file: !294, line: 108, type: !738, flags: DIFlagPrototyped, spFlags: 0)
!738 = !DISubroutineType(types: !739)
!739 = !{!204, !247}
!740 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !741, file: !704, line: 147)
!741 = !DISubprogram(name: "bsearch", scope: !294, file: !294, line: 960, type: !742, flags: DIFlagPrototyped, spFlags: 0)
!742 = !DISubroutineType(types: !743)
!743 = !{!719, !744, !744, !720, !720, !746}
!744 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !745, size: 64)
!745 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!746 = !DIDerivedType(tag: DW_TAG_typedef, name: "__compar_fn_t", file: !294, line: 948, baseType: !747)
!747 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !748, size: 64)
!748 = !DISubroutineType(types: !749)
!749 = !{!106, !744, !744}
!750 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !751, file: !704, line: 148)
!751 = !DISubprogram(name: "calloc", scope: !294, file: !294, line: 675, type: !717, flags: DIFlagPrototyped, spFlags: 0)
!752 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !753, file: !704, line: 149)
!753 = !DISubprogram(name: "div", scope: !294, file: !294, line: 992, type: !754, flags: DIFlagPrototyped, spFlags: 0)
!754 = !DISubroutineType(types: !755)
!755 = !{!702, !106, !106}
!756 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !757, file: !704, line: 150)
!757 = !DISubprogram(name: "exit", scope: !294, file: !294, line: 756, type: !758, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!758 = !DISubroutineType(types: !759)
!759 = !{null, !106}
!760 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !761, file: !704, line: 151)
!761 = !DISubprogram(name: "free", scope: !294, file: !294, line: 687, type: !762, flags: DIFlagPrototyped, spFlags: 0)
!762 = !DISubroutineType(types: !763)
!763 = !{null, !719}
!764 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !765, file: !704, line: 152)
!765 = !DISubprogram(name: "getenv", scope: !294, file: !294, line: 773, type: !766, flags: DIFlagPrototyped, spFlags: 0)
!766 = !DISubroutineType(types: !767)
!767 = !{!768, !247}
!768 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !249, size: 64)
!769 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !770, file: !704, line: 153)
!770 = !DISubprogram(name: "labs", scope: !294, file: !294, line: 981, type: !202, flags: DIFlagPrototyped, spFlags: 0)
!771 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !772, file: !704, line: 154)
!772 = !DISubprogram(name: "ldiv", scope: !294, file: !294, line: 994, type: !773, flags: DIFlagPrototyped, spFlags: 0)
!773 = !DISubroutineType(types: !774)
!774 = !{!706, !204, !204}
!775 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !776, file: !704, line: 155)
!776 = !DISubprogram(name: "malloc", scope: !294, file: !294, line: 672, type: !777, flags: DIFlagPrototyped, spFlags: 0)
!777 = !DISubroutineType(types: !778)
!778 = !{!719, !720}
!779 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !780, file: !704, line: 157)
!780 = !DISubprogram(name: "mblen", scope: !294, file: !294, line: 1062, type: !781, flags: DIFlagPrototyped, spFlags: 0)
!781 = !DISubroutineType(types: !782)
!782 = !{!106, !247, !720}
!783 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !784, file: !704, line: 158)
!784 = !DISubprogram(name: "mbstowcs", scope: !294, file: !294, line: 1073, type: !785, flags: DIFlagPrototyped, spFlags: 0)
!785 = !DISubroutineType(types: !786)
!786 = !{!720, !787, !790, !720}
!787 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !788)
!788 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !789, size: 64)
!789 = !DIBasicType(name: "wchar_t", size: 32, encoding: DW_ATE_signed)
!790 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !247)
!791 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !792, file: !704, line: 159)
!792 = !DISubprogram(name: "mbtowc", scope: !294, file: !294, line: 1065, type: !793, flags: DIFlagPrototyped, spFlags: 0)
!793 = !DISubroutineType(types: !794)
!794 = !{!106, !787, !790, !720}
!795 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !796, file: !704, line: 161)
!796 = !DISubprogram(name: "qsort", scope: !294, file: !294, line: 970, type: !797, flags: DIFlagPrototyped, spFlags: 0)
!797 = !DISubroutineType(types: !798)
!798 = !{null, !719, !720, !720, !746}
!799 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !800, file: !704, line: 164)
!800 = !DISubprogram(name: "quick_exit", scope: !294, file: !294, line: 762, type: !758, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!801 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !802, file: !704, line: 167)
!802 = !DISubprogram(name: "rand", scope: !294, file: !294, line: 573, type: !803, flags: DIFlagPrototyped, spFlags: 0)
!803 = !DISubroutineType(types: !804)
!804 = !{!106}
!805 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !806, file: !704, line: 168)
!806 = !DISubprogram(name: "realloc", scope: !294, file: !294, line: 683, type: !807, flags: DIFlagPrototyped, spFlags: 0)
!807 = !DISubroutineType(types: !808)
!808 = !{!719, !719, !720}
!809 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !810, file: !704, line: 169)
!810 = !DISubprogram(name: "srand", scope: !294, file: !294, line: 575, type: !811, flags: DIFlagPrototyped, spFlags: 0)
!811 = !DISubroutineType(types: !812)
!812 = !{null, !46}
!813 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !814, file: !704, line: 170)
!814 = !DISubprogram(name: "strtod", scope: !294, file: !294, line: 118, type: !815, flags: DIFlagPrototyped, spFlags: 0)
!815 = !DISubroutineType(types: !816)
!816 = !{!7, !790, !817}
!817 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !818)
!818 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !768, size: 64)
!819 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !820, file: !704, line: 171)
!820 = !DISubprogram(name: "strtol", linkageName: "__isoc23_strtol", scope: !294, file: !294, line: 215, type: !821, flags: DIFlagPrototyped, spFlags: 0)
!821 = !DISubroutineType(types: !822)
!822 = !{!204, !790, !817, !106}
!823 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !824, file: !704, line: 172)
!824 = !DISubprogram(name: "strtoul", linkageName: "__isoc23_strtoul", scope: !294, file: !294, line: 219, type: !825, flags: DIFlagPrototyped, spFlags: 0)
!825 = !DISubroutineType(types: !826)
!826 = !{!722, !790, !817, !106}
!827 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !828, file: !704, line: 173)
!828 = !DISubprogram(name: "system", scope: !294, file: !294, line: 923, type: !734, flags: DIFlagPrototyped, spFlags: 0)
!829 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !830, file: !704, line: 175)
!830 = !DISubprogram(name: "wcstombs", scope: !294, file: !294, line: 1077, type: !831, flags: DIFlagPrototyped, spFlags: 0)
!831 = !DISubroutineType(types: !832)
!832 = !{!720, !833, !834, !720}
!833 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !768)
!834 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !835)
!835 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !836, size: 64)
!836 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !789)
!837 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !838, file: !704, line: 176)
!838 = !DISubprogram(name: "wctomb", scope: !294, file: !294, line: 1069, type: !839, flags: DIFlagPrototyped, spFlags: 0)
!839 = !DISubroutineType(types: !840)
!840 = !{!106, !768, !789}
!841 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !843, file: !704, line: 204)
!842 = !DINamespace(name: "__gnu_cxx", scope: null)
!843 = !DIDerivedType(tag: DW_TAG_typedef, name: "lldiv_t", file: !294, line: 81, baseType: !844)
!844 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !294, line: 77, size: 128, flags: DIFlagTypePassByValue, elements: !845, identifier: "_ZTS7lldiv_t")
!845 = !{!846, !847}
!846 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !844, file: !294, line: 79, baseType: !215, size: 64)
!847 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !844, file: !294, line: 80, baseType: !215, size: 64, offset: 64)
!848 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !849, file: !704, line: 210)
!849 = !DISubprogram(name: "_Exit", scope: !294, file: !294, line: 768, type: !758, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!850 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !851, file: !704, line: 214)
!851 = !DISubprogram(name: "llabs", scope: !294, file: !294, line: 984, type: !213, flags: DIFlagPrototyped, spFlags: 0)
!852 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !853, file: !704, line: 220)
!853 = !DISubprogram(name: "lldiv", scope: !294, file: !294, line: 998, type: !854, flags: DIFlagPrototyped, spFlags: 0)
!854 = !DISubroutineType(types: !855)
!855 = !{!843, !215, !215}
!856 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !857, file: !704, line: 231)
!857 = !DISubprogram(name: "atoll", scope: !294, file: !294, line: 113, type: !858, flags: DIFlagPrototyped, spFlags: 0)
!858 = !DISubroutineType(types: !859)
!859 = !{!215, !247}
!860 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !861, file: !704, line: 232)
!861 = !DISubprogram(name: "strtoll", linkageName: "__isoc23_strtoll", scope: !294, file: !294, line: 238, type: !862, flags: DIFlagPrototyped, spFlags: 0)
!862 = !DISubroutineType(types: !863)
!863 = !{!215, !790, !817, !106}
!864 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !865, file: !704, line: 233)
!865 = !DISubprogram(name: "strtoull", linkageName: "__isoc23_strtoull", scope: !294, file: !294, line: 243, type: !866, flags: DIFlagPrototyped, spFlags: 0)
!866 = !DISubroutineType(types: !867)
!867 = !{!16, !790, !817, !106}
!868 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !869, file: !704, line: 235)
!869 = !DISubprogram(name: "strtof", scope: !294, file: !294, line: 124, type: !870, flags: DIFlagPrototyped, spFlags: 0)
!870 = !DISubroutineType(types: !871)
!871 = !{!111, !790, !817}
!872 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !873, file: !704, line: 236)
!873 = !DISubprogram(name: "strtold", scope: !294, file: !294, line: 127, type: !874, flags: DIFlagPrototyped, spFlags: 0)
!874 = !DISubroutineType(types: !875)
!875 = !{!358, !790, !817}
!876 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !843, file: !704, line: 244)
!877 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !849, file: !704, line: 246)
!878 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !851, file: !704, line: 248)
!879 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !880, file: !704, line: 249)
!880 = !DISubprogram(name: "div", linkageName: "_ZN9__gnu_cxx3divExx", scope: !842, file: !704, line: 217, type: !854, flags: DIFlagPrototyped, spFlags: 0)
!881 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !853, file: !704, line: 250)
!882 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !857, file: !704, line: 252)
!883 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !869, file: !704, line: 253)
!884 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !861, file: !704, line: 254)
!885 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !865, file: !704, line: 255)
!886 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !873, file: !704, line: 256)
!887 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !712, file: !888, line: 38)
!888 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/stdlib.h", directory: "")
!889 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !724, file: !888, line: 39)
!890 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !757, file: !888, line: 40)
!891 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !729, file: !888, line: 43)
!892 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !800, file: !888, line: 46)
!893 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !849, file: !888, line: 49)
!894 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !702, file: !888, line: 54)
!895 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !706, file: !888, line: 55)
!896 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !897, file: !888, line: 57)
!897 = !DISubprogram(name: "abs", linkageName: "_ZSt3absg", scope: !101, file: !295, line: 137, type: !898, flags: DIFlagPrototyped, spFlags: 0)
!898 = !DISubroutineType(types: !899)
!899 = !{!900, !900}
!900 = !DIBasicType(name: "__float128", size: 128, encoding: DW_ATE_float)
!901 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !731, file: !888, line: 58)
!902 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !733, file: !888, line: 59)
!903 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !737, file: !888, line: 60)
!904 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !741, file: !888, line: 61)
!905 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !751, file: !888, line: 62)
!906 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !880, file: !888, line: 63)
!907 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !761, file: !888, line: 64)
!908 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !765, file: !888, line: 65)
!909 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !770, file: !888, line: 66)
!910 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !772, file: !888, line: 67)
!911 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !776, file: !888, line: 68)
!912 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !780, file: !888, line: 70)
!913 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !784, file: !888, line: 71)
!914 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !792, file: !888, line: 72)
!915 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !796, file: !888, line: 74)
!916 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !802, file: !888, line: 75)
!917 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !806, file: !888, line: 76)
!918 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !810, file: !888, line: 77)
!919 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !814, file: !888, line: 78)
!920 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !820, file: !888, line: 79)
!921 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !824, file: !888, line: 80)
!922 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !828, file: !888, line: 81)
!923 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !830, file: !888, line: 83)
!924 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !838, file: !888, line: 84)
!925 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !926, file: !928, line: 443)
!926 = !DISubprogram(name: "acosf", linkageName: "_ZL5acosff", scope: !927, file: !927, line: 63, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!927 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!928 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!929 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !930, file: !928, line: 444)
!930 = !DISubprogram(name: "acoshf", linkageName: "_ZL6acoshff", scope: !927, file: !927, line: 65, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!931 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !932, file: !928, line: 445)
!932 = !DISubprogram(name: "asinf", linkageName: "_ZL5asinff", scope: !927, file: !927, line: 67, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!933 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !934, file: !928, line: 446)
!934 = !DISubprogram(name: "asinhf", linkageName: "_ZL6asinhff", scope: !927, file: !927, line: 69, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!935 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !936, file: !928, line: 447)
!936 = !DISubprogram(name: "atan2f", linkageName: "_ZL6atan2fff", scope: !927, file: !927, line: 72, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!937 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !938, file: !928, line: 448)
!938 = !DISubprogram(name: "atanf", linkageName: "_ZL5atanff", scope: !927, file: !927, line: 73, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!939 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !940, file: !928, line: 449)
!940 = !DISubprogram(name: "atanhf", linkageName: "_ZL6atanhff", scope: !927, file: !927, line: 75, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!941 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !942, file: !928, line: 450)
!942 = !DISubprogram(name: "cbrtf", linkageName: "_ZL5cbrtff", scope: !927, file: !927, line: 77, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!943 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !944, file: !928, line: 451)
!944 = !DISubprogram(name: "ceilf", linkageName: "_ZL5ceilff", scope: !927, file: !927, line: 79, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!945 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !946, file: !928, line: 452)
!946 = !DISubprogram(name: "copysignf", linkageName: "_ZL9copysignfff", scope: !927, file: !927, line: 83, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!947 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !948, file: !928, line: 453)
!948 = !DISubprogram(name: "cosf", linkageName: "_ZL4cosff", scope: !927, file: !927, line: 87, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!949 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !950, file: !928, line: 454)
!950 = !DISubprogram(name: "coshf", linkageName: "_ZL5coshff", scope: !927, file: !927, line: 91, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!951 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !952, file: !928, line: 455)
!952 = !DISubprogram(name: "erfcf", linkageName: "_ZL5erfcff", scope: !927, file: !927, line: 100, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!953 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !954, file: !928, line: 456)
!954 = !DISubprogram(name: "erff", linkageName: "_ZL4erfff", scope: !927, file: !927, line: 105, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!955 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !956, file: !928, line: 457)
!956 = !DISubprogram(name: "exp2f", linkageName: "_ZL5exp2ff", scope: !927, file: !927, line: 112, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!957 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !958, file: !928, line: 458)
!958 = !DISubprogram(name: "expf", linkageName: "_ZL4expff", scope: !927, file: !927, line: 113, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!959 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !960, file: !928, line: 459)
!960 = !DISubprogram(name: "expm1f", linkageName: "_ZL6expm1ff", scope: !927, file: !927, line: 115, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!961 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !962, file: !928, line: 460)
!962 = !DISubprogram(name: "fabsf", linkageName: "_ZL5fabsff", scope: !927, file: !927, line: 116, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!963 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !964, file: !928, line: 461)
!964 = !DISubprogram(name: "fdimf", linkageName: "_ZL5fdimfff", scope: !927, file: !927, line: 118, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!965 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !966, file: !928, line: 462)
!966 = !DISubprogram(name: "floorf", linkageName: "_ZL6floorff", scope: !927, file: !927, line: 128, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!967 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !968, file: !928, line: 463)
!968 = !DISubprogram(name: "fmaf", linkageName: "_ZL4fmaffff", scope: !927, file: !927, line: 132, type: !154, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!969 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !970, file: !928, line: 464)
!970 = !DISubprogram(name: "fmaxf", linkageName: "_ZL5fmaxfff", scope: !927, file: !927, line: 136, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!971 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !972, file: !928, line: 465)
!972 = !DISubprogram(name: "fminf", linkageName: "_ZL5fminfff", scope: !927, file: !927, line: 138, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!973 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !974, file: !928, line: 466)
!974 = !DISubprogram(name: "fmodf", linkageName: "_ZL5fmodfff", scope: !927, file: !927, line: 140, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!975 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !976, file: !928, line: 467)
!976 = !DISubprogram(name: "frexpf", linkageName: "_ZL6frexpffPi", scope: !927, file: !927, line: 142, type: !168, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!977 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !978, file: !928, line: 468)
!978 = !DISubprogram(name: "hypotf", linkageName: "_ZL6hypotfff", scope: !927, file: !927, line: 144, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!979 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !980, file: !928, line: 469)
!980 = !DISubprogram(name: "ilogbf", linkageName: "_ZL6ilogbff", scope: !927, file: !927, line: 146, type: !164, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!981 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !982, file: !928, line: 470)
!982 = !DISubprogram(name: "ldexpf", linkageName: "_ZL6ldexpffi", scope: !927, file: !927, line: 159, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!983 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !984, file: !928, line: 471)
!984 = !DISubprogram(name: "lgammaf", linkageName: "_ZL7lgammaff", scope: !927, file: !927, line: 161, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!985 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !986, file: !928, line: 472)
!986 = !DISubprogram(name: "llrintf", linkageName: "_ZL7llrintff", scope: !927, file: !927, line: 170, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!987 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !988, file: !928, line: 473)
!988 = !DISubprogram(name: "llroundf", linkageName: "_ZL8llroundff", scope: !927, file: !927, line: 172, type: !218, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!989 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !990, file: !928, line: 474)
!990 = !DISubprogram(name: "log10f", linkageName: "_ZL6log10ff", scope: !927, file: !927, line: 177, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!991 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !992, file: !928, line: 475)
!992 = !DISubprogram(name: "log1pf", linkageName: "_ZL6log1pff", scope: !927, file: !927, line: 179, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!993 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !994, file: !928, line: 476)
!994 = !DISubprogram(name: "log2f", linkageName: "_ZL5log2ff", scope: !927, file: !927, line: 181, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!995 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !996, file: !928, line: 477)
!996 = !DISubprogram(name: "logbf", linkageName: "_ZL5logbff", scope: !927, file: !927, line: 185, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!997 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !998, file: !928, line: 478)
!998 = !DISubprogram(name: "logf", linkageName: "_ZL4logff", scope: !927, file: !927, line: 186, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!999 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1000, file: !928, line: 479)
!1000 = !DISubprogram(name: "lrintf", linkageName: "_ZL6lrintff", scope: !927, file: !927, line: 191, type: !232, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1001 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1002, file: !928, line: 480)
!1002 = !DISubprogram(name: "lroundf", linkageName: "_ZL7lroundff", scope: !927, file: !927, line: 193, type: !232, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1003 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1004, file: !928, line: 481)
!1004 = !DISubprogram(name: "modff", linkageName: "_ZL5modfffPf", scope: !927, file: !927, line: 203, type: !240, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1005 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1006, file: !928, line: 482)
!1006 = !DISubprogram(name: "nearbyintf", linkageName: "_ZL10nearbyintff", scope: !927, file: !927, line: 205, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1007 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1008, file: !928, line: 483)
!1008 = !DISubprogram(name: "nextafterf", linkageName: "_ZL10nextafterfff", scope: !927, file: !927, line: 209, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1009 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1010, file: !928, line: 484)
!1010 = !DISubprogram(name: "powf", linkageName: "_ZL4powfff", scope: !927, file: !927, line: 235, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1011 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1012, file: !928, line: 485)
!1012 = !DISubprogram(name: "remainderf", linkageName: "_ZL10remainderfff", scope: !927, file: !927, line: 243, type: !122, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1013 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1014, file: !928, line: 486)
!1014 = !DISubprogram(name: "remquof", linkageName: "_ZL7remquofffPi", scope: !927, file: !927, line: 249, type: !264, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1015 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1016, file: !928, line: 487)
!1016 = !DISubprogram(name: "rintf", linkageName: "_ZL5rintff", scope: !927, file: !927, line: 260, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1017 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1018, file: !928, line: 488)
!1018 = !DISubprogram(name: "roundf", linkageName: "_ZL6roundff", scope: !927, file: !927, line: 174, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1019 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1020, file: !928, line: 489)
!1020 = !DISubprogram(name: "scalblnf", linkageName: "_ZL8scalblnffl", scope: !927, file: !927, line: 290, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1021 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1022, file: !928, line: 490)
!1022 = !DISubprogram(name: "scalbnf", linkageName: "_ZL7scalbnffi", scope: !927, file: !927, line: 282, type: !207, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1023 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1024, file: !928, line: 491)
!1024 = !DISubprogram(name: "sinf", linkageName: "_ZL4sinff", scope: !927, file: !927, line: 310, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1025 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1026, file: !928, line: 492)
!1026 = !DISubprogram(name: "sinhf", linkageName: "_ZL5sinhff", scope: !927, file: !927, line: 314, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1027 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1028, file: !928, line: 493)
!1028 = !DISubprogram(name: "sqrtf", linkageName: "_ZL5sqrtff", scope: !927, file: !927, line: 318, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1029 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1030, file: !928, line: 494)
!1030 = !DISubprogram(name: "tanf", linkageName: "_ZL4tanff", scope: !927, file: !927, line: 320, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1031 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1032, file: !928, line: 495)
!1032 = !DISubprogram(name: "tanhf", linkageName: "_ZL5tanhff", scope: !927, file: !927, line: 322, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1033 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1034, file: !928, line: 496)
!1034 = !DISubprogram(name: "tgammaf", linkageName: "_ZL7tgammaff", scope: !927, file: !927, line: 324, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1035 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1036, file: !928, line: 497)
!1036 = !DISubprogram(name: "truncf", linkageName: "_ZL6truncff", scope: !927, file: !927, line: 326, type: !109, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1037 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !13, entity: !10, file: !11, line: 181)
!1038 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !13, entity: !35, file: !11, line: 182)
!1039 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !13, entity: !1040, file: !11, line: 208)
!1040 = !DISubprogram(name: "is_exactly", linkageName: "_ZN2nv6target6detail10is_exactlyENS1_11sm_selectorE", scope: !12, file: !11, line: 153, type: !1041, flags: DIFlagPrototyped, spFlags: 0)
!1041 = !DISubroutineType(types: !1042)
!1042 = !{!35, !10}
!1043 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !13, entity: !1044, file: !11, line: 209)
!1044 = !DISubprogram(name: "provides", linkageName: "_ZN2nv6target6detail8providesENS1_11sm_selectorE", scope: !12, file: !11, line: 158, type: !1041, flags: DIFlagPrototyped, spFlags: 0)
!1045 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1046, file: !1061, line: 64)
!1046 = !DIDerivedType(tag: DW_TAG_typedef, name: "mbstate_t", file: !1047, line: 6, baseType: !1048)
!1047 = !DIFile(filename: "/usr/include/bits/types/mbstate_t.h", directory: "")
!1048 = !DIDerivedType(tag: DW_TAG_typedef, name: "__mbstate_t", file: !1049, line: 21, baseType: !1050)
!1049 = !DIFile(filename: "/usr/include/bits/types/__mbstate_t.h", directory: "")
!1050 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1049, line: 13, size: 64, flags: DIFlagTypePassByValue, elements: !1051, identifier: "_ZTS11__mbstate_t")
!1051 = !{!1052, !1053}
!1052 = !DIDerivedType(tag: DW_TAG_member, name: "__count", scope: !1050, file: !1049, line: 15, baseType: !106, size: 32)
!1053 = !DIDerivedType(tag: DW_TAG_member, name: "__value", scope: !1050, file: !1049, line: 20, baseType: !1054, size: 32, offset: 32)
!1054 = distinct !DICompositeType(tag: DW_TAG_union_type, scope: !1050, file: !1049, line: 16, size: 32, flags: DIFlagTypePassByValue, elements: !1055, identifier: "_ZTSN11__mbstate_tUt_E")
!1055 = !{!1056, !1057}
!1056 = !DIDerivedType(tag: DW_TAG_member, name: "__wch", scope: !1054, file: !1049, line: 18, baseType: !46, size: 32)
!1057 = !DIDerivedType(tag: DW_TAG_member, name: "__wchb", scope: !1054, file: !1049, line: 19, baseType: !1058, size: 32)
!1058 = !DICompositeType(tag: DW_TAG_array_type, baseType: !249, size: 32, elements: !1059)
!1059 = !{!1060}
!1060 = !DISubrange(count: 4)
!1061 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cwchar", directory: "")
!1062 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1063, file: !1061, line: 141)
!1063 = !DIDerivedType(tag: DW_TAG_typedef, name: "wint_t", file: !1064, line: 20, baseType: !46)
!1064 = !DIFile(filename: "/usr/include/bits/types/wint_t.h", directory: "")
!1065 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1066, file: !1061, line: 143)
!1066 = !DISubprogram(name: "btowc", scope: !1067, file: !1067, line: 309, type: !1068, flags: DIFlagPrototyped, spFlags: 0)
!1067 = !DIFile(filename: "/usr/include/wchar.h", directory: "")
!1068 = !DISubroutineType(types: !1069)
!1069 = !{!1063, !106}
!1070 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1071, file: !1061, line: 144)
!1071 = !DISubprogram(name: "fgetwc", scope: !1067, file: !1067, line: 935, type: !1072, flags: DIFlagPrototyped, spFlags: 0)
!1072 = !DISubroutineType(types: !1073)
!1073 = !{!1063, !1074}
!1074 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1075, size: 64)
!1075 = !DIDerivedType(tag: DW_TAG_typedef, name: "__FILE", file: !1076, line: 5, baseType: !1077)
!1076 = !DIFile(filename: "/usr/include/bits/types/__FILE.h", directory: "")
!1077 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_IO_FILE", file: !1076, line: 4, flags: DIFlagFwdDecl | DIFlagNonTrivial, identifier: "_ZTS8_IO_FILE")
!1078 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1079, file: !1061, line: 145)
!1079 = !DISubprogram(name: "fgetws", scope: !1067, file: !1067, line: 964, type: !1080, flags: DIFlagPrototyped, spFlags: 0)
!1080 = !DISubroutineType(types: !1081)
!1081 = !{!788, !787, !106, !1082}
!1082 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1074)
!1083 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1084, file: !1061, line: 146)
!1084 = !DISubprogram(name: "fputwc", scope: !1067, file: !1067, line: 949, type: !1085, flags: DIFlagPrototyped, spFlags: 0)
!1085 = !DISubroutineType(types: !1086)
!1086 = !{!1063, !789, !1074}
!1087 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1088, file: !1061, line: 147)
!1088 = !DISubprogram(name: "fputws", scope: !1067, file: !1067, line: 971, type: !1089, flags: DIFlagPrototyped, spFlags: 0)
!1089 = !DISubroutineType(types: !1090)
!1090 = !{!106, !834, !1082}
!1091 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1092, file: !1061, line: 148)
!1092 = !DISubprogram(name: "fwide", scope: !1067, file: !1067, line: 725, type: !1093, flags: DIFlagPrototyped, spFlags: 0)
!1093 = !DISubroutineType(types: !1094)
!1094 = !{!106, !1074, !106}
!1095 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1096, file: !1061, line: 149)
!1096 = !DISubprogram(name: "fwprintf", scope: !1067, file: !1067, line: 732, type: !1097, flags: DIFlagPrototyped, spFlags: 0)
!1097 = !DISubroutineType(types: !1098)
!1098 = !{!106, !1082, !834, null}
!1099 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1100, file: !1061, line: 150)
!1100 = !DISubprogram(name: "fwscanf", linkageName: "__isoc23_fwscanf", scope: !1067, file: !1067, line: 795, type: !1097, flags: DIFlagPrototyped, spFlags: 0)
!1101 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1102, file: !1061, line: 151)
!1102 = !DISubprogram(name: "getwc", scope: !1067, file: !1067, line: 936, type: !1072, flags: DIFlagPrototyped, spFlags: 0)
!1103 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1104, file: !1061, line: 152)
!1104 = !DISubprogram(name: "getwchar", scope: !1067, file: !1067, line: 942, type: !1105, flags: DIFlagPrototyped, spFlags: 0)
!1105 = !DISubroutineType(types: !1106)
!1106 = !{!1063}
!1107 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1108, file: !1061, line: 153)
!1108 = !DISubprogram(name: "mbrlen", scope: !1067, file: !1067, line: 332, type: !1109, flags: DIFlagPrototyped, spFlags: 0)
!1109 = !DISubroutineType(types: !1110)
!1110 = !{!720, !790, !720, !1111}
!1111 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1112)
!1112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1046, size: 64)
!1113 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1114, file: !1061, line: 154)
!1114 = !DISubprogram(name: "mbrtowc", scope: !1067, file: !1067, line: 321, type: !1115, flags: DIFlagPrototyped, spFlags: 0)
!1115 = !DISubroutineType(types: !1116)
!1116 = !{!720, !787, !790, !720, !1111}
!1117 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1118, file: !1061, line: 155)
!1118 = !DISubprogram(name: "mbsinit", scope: !1067, file: !1067, line: 317, type: !1119, flags: DIFlagPrototyped, spFlags: 0)
!1119 = !DISubroutineType(types: !1120)
!1120 = !{!106, !1121}
!1121 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1122, size: 64)
!1122 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1046)
!1123 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1124, file: !1061, line: 156)
!1124 = !DISubprogram(name: "mbsrtowcs", scope: !1067, file: !1067, line: 362, type: !1125, flags: DIFlagPrototyped, spFlags: 0)
!1125 = !DISubroutineType(types: !1126)
!1126 = !{!720, !787, !1127, !720, !1111}
!1127 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1128)
!1128 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !247, size: 64)
!1129 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1130, file: !1061, line: 157)
!1130 = !DISubprogram(name: "putwc", scope: !1067, file: !1067, line: 950, type: !1085, flags: DIFlagPrototyped, spFlags: 0)
!1131 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1132, file: !1061, line: 158)
!1132 = !DISubprogram(name: "putwchar", scope: !1067, file: !1067, line: 956, type: !1133, flags: DIFlagPrototyped, spFlags: 0)
!1133 = !DISubroutineType(types: !1134)
!1134 = !{!1063, !789}
!1135 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1136, file: !1061, line: 160)
!1136 = !DISubprogram(name: "swprintf", scope: !1067, file: !1067, line: 742, type: !1137, flags: DIFlagPrototyped, spFlags: 0)
!1137 = !DISubroutineType(types: !1138)
!1138 = !{!106, !787, !720, !834, null}
!1139 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1140, file: !1061, line: 162)
!1140 = !DISubprogram(name: "swscanf", linkageName: "__isoc23_swscanf", scope: !1067, file: !1067, line: 802, type: !1141, flags: DIFlagPrototyped, spFlags: 0)
!1141 = !DISubroutineType(types: !1142)
!1142 = !{!106, !834, !834, null}
!1143 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1144, file: !1061, line: 163)
!1144 = !DISubprogram(name: "ungetwc", scope: !1067, file: !1067, line: 979, type: !1145, flags: DIFlagPrototyped, spFlags: 0)
!1145 = !DISubroutineType(types: !1146)
!1146 = !{!1063, !1063, !1074}
!1147 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1148, file: !1061, line: 164)
!1148 = !DISubprogram(name: "vfwprintf", scope: !1067, file: !1067, line: 750, type: !1149, flags: DIFlagPrototyped, spFlags: 0)
!1149 = !DISubroutineType(types: !1150)
!1150 = !{!106, !1082, !834, !1151}
!1151 = !DIDerivedType(tag: DW_TAG_typedef, name: "__gnuc_va_list", file: !1152, line: 12, baseType: !1153)
!1152 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__stdarg___gnuc_va_list.h", directory: "/home/john")
!1153 = !DIDerivedType(tag: DW_TAG_typedef, name: "__builtin_va_list", file: !3, baseType: !768)
!1154 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1155, file: !1061, line: 166)
!1155 = !DISubprogram(name: "vfwscanf", linkageName: "__isoc23_vfwscanf", scope: !1067, file: !1067, line: 875, type: !1149, flags: DIFlagPrototyped, spFlags: 0)
!1156 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1157, file: !1061, line: 169)
!1157 = !DISubprogram(name: "vswprintf", scope: !1067, file: !1067, line: 763, type: !1158, flags: DIFlagPrototyped, spFlags: 0)
!1158 = !DISubroutineType(types: !1159)
!1159 = !{!106, !787, !720, !834, !1151}
!1160 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1161, file: !1061, line: 172)
!1161 = !DISubprogram(name: "vswscanf", linkageName: "__isoc23_vswscanf", scope: !1067, file: !1067, line: 882, type: !1162, flags: DIFlagPrototyped, spFlags: 0)
!1162 = !DISubroutineType(types: !1163)
!1163 = !{!106, !834, !834, !1151}
!1164 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1165, file: !1061, line: 174)
!1165 = !DISubprogram(name: "vwprintf", scope: !1067, file: !1067, line: 758, type: !1166, flags: DIFlagPrototyped, spFlags: 0)
!1166 = !DISubroutineType(types: !1167)
!1167 = !{!106, !834, !1151}
!1168 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1169, file: !1061, line: 176)
!1169 = !DISubprogram(name: "vwscanf", linkageName: "__isoc23_vwscanf", scope: !1067, file: !1067, line: 879, type: !1166, flags: DIFlagPrototyped, spFlags: 0)
!1170 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1171, file: !1061, line: 178)
!1171 = !DISubprogram(name: "wcrtomb", scope: !1067, file: !1067, line: 326, type: !1172, flags: DIFlagPrototyped, spFlags: 0)
!1172 = !DISubroutineType(types: !1173)
!1173 = !{!720, !833, !789, !1111}
!1174 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1175, file: !1061, line: 179)
!1175 = !DISubprogram(name: "wcscat", scope: !1067, file: !1067, line: 121, type: !1176, flags: DIFlagPrototyped, spFlags: 0)
!1176 = !DISubroutineType(types: !1177)
!1177 = !{!788, !787, !834}
!1178 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1179, file: !1061, line: 180)
!1179 = !DISubprogram(name: "wcscmp", scope: !1067, file: !1067, line: 130, type: !1180, flags: DIFlagPrototyped, spFlags: 0)
!1180 = !DISubroutineType(types: !1181)
!1181 = !{!106, !835, !835}
!1182 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1183, file: !1061, line: 181)
!1183 = !DISubprogram(name: "wcscoll", scope: !1067, file: !1067, line: 155, type: !1180, flags: DIFlagPrototyped, spFlags: 0)
!1184 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1185, file: !1061, line: 182)
!1185 = !DISubprogram(name: "wcscpy", scope: !1067, file: !1067, line: 98, type: !1176, flags: DIFlagPrototyped, spFlags: 0)
!1186 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1187, file: !1061, line: 183)
!1187 = !DISubprogram(name: "wcscspn", scope: !1067, file: !1067, line: 212, type: !1188, flags: DIFlagPrototyped, spFlags: 0)
!1188 = !DISubroutineType(types: !1189)
!1189 = !{!720, !835, !835}
!1190 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1191, file: !1061, line: 184)
!1191 = !DISubprogram(name: "wcsftime", scope: !1067, file: !1067, line: 1043, type: !1192, flags: DIFlagPrototyped, spFlags: 0)
!1192 = !DISubroutineType(types: !1193)
!1193 = !{!720, !787, !720, !834, !1194}
!1194 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1195)
!1195 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1196, size: 64)
!1196 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1197)
!1197 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "tm", file: !1067, line: 94, flags: DIFlagFwdDecl | DIFlagNonTrivial, identifier: "_ZTS2tm")
!1198 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1199, file: !1061, line: 185)
!1199 = !DISubprogram(name: "wcslen", scope: !1067, file: !1067, line: 247, type: !1200, flags: DIFlagPrototyped, spFlags: 0)
!1200 = !DISubroutineType(types: !1201)
!1201 = !{!720, !835}
!1202 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1203, file: !1061, line: 186)
!1203 = !DISubprogram(name: "wcsncat", scope: !1067, file: !1067, line: 125, type: !1204, flags: DIFlagPrototyped, spFlags: 0)
!1204 = !DISubroutineType(types: !1205)
!1205 = !{!788, !787, !834, !720}
!1206 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1207, file: !1061, line: 187)
!1207 = !DISubprogram(name: "wcsncmp", scope: !1067, file: !1067, line: 133, type: !1208, flags: DIFlagPrototyped, spFlags: 0)
!1208 = !DISubroutineType(types: !1209)
!1209 = !{!106, !835, !835, !720}
!1210 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1211, file: !1061, line: 188)
!1211 = !DISubprogram(name: "wcsncpy", scope: !1067, file: !1067, line: 103, type: !1204, flags: DIFlagPrototyped, spFlags: 0)
!1212 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1213, file: !1061, line: 189)
!1213 = !DISubprogram(name: "wcsrtombs", scope: !1067, file: !1067, line: 368, type: !1214, flags: DIFlagPrototyped, spFlags: 0)
!1214 = !DISubroutineType(types: !1215)
!1215 = !{!720, !833, !1216, !720, !1111}
!1216 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1217)
!1217 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !835, size: 64)
!1218 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1219, file: !1061, line: 190)
!1219 = !DISubprogram(name: "wcsspn", scope: !1067, file: !1067, line: 216, type: !1188, flags: DIFlagPrototyped, spFlags: 0)
!1220 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1221, file: !1061, line: 191)
!1221 = !DISubprogram(name: "wcstod", scope: !1067, file: !1067, line: 402, type: !1222, flags: DIFlagPrototyped, spFlags: 0)
!1222 = !DISubroutineType(types: !1223)
!1223 = !{!7, !834, !1224}
!1224 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1225)
!1225 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !788, size: 64)
!1226 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1227, file: !1061, line: 193)
!1227 = !DISubprogram(name: "wcstof", scope: !1067, file: !1067, line: 407, type: !1228, flags: DIFlagPrototyped, spFlags: 0)
!1228 = !DISubroutineType(types: !1229)
!1229 = !{!111, !834, !1224}
!1230 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1231, file: !1061, line: 195)
!1231 = !DISubprogram(name: "wcstok", scope: !1067, file: !1067, line: 242, type: !1232, flags: DIFlagPrototyped, spFlags: 0)
!1232 = !DISubroutineType(types: !1233)
!1233 = !{!788, !787, !834, !1224}
!1234 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1235, file: !1061, line: 196)
!1235 = !DISubprogram(name: "wcstol", linkageName: "__isoc23_wcstol", scope: !1067, file: !1067, line: 500, type: !1236, flags: DIFlagPrototyped, spFlags: 0)
!1236 = !DISubroutineType(types: !1237)
!1237 = !{!204, !834, !1224, !106}
!1238 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1239, file: !1061, line: 197)
!1239 = !DISubprogram(name: "wcstoul", linkageName: "__isoc23_wcstoul", scope: !1067, file: !1067, line: 503, type: !1240, flags: DIFlagPrototyped, spFlags: 0)
!1240 = !DISubroutineType(types: !1241)
!1241 = !{!722, !834, !1224, !106}
!1242 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1243, file: !1061, line: 198)
!1243 = !DISubprogram(name: "wcsxfrm", scope: !1067, file: !1067, line: 159, type: !1244, flags: DIFlagPrototyped, spFlags: 0)
!1244 = !DISubroutineType(types: !1245)
!1245 = !{!720, !787, !834, !720}
!1246 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1247, file: !1061, line: 199)
!1247 = !DISubprogram(name: "wctob", scope: !1067, file: !1067, line: 313, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1248 = !DISubroutineType(types: !1249)
!1249 = !{!106, !1063}
!1250 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1251, file: !1061, line: 200)
!1251 = !DISubprogram(name: "wmemcmp", scope: !1067, file: !1067, line: 283, type: !1208, flags: DIFlagPrototyped, spFlags: 0)
!1252 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1253, file: !1061, line: 201)
!1253 = !DISubprogram(name: "wmemcpy", scope: !1067, file: !1067, line: 287, type: !1204, flags: DIFlagPrototyped, spFlags: 0)
!1254 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1255, file: !1061, line: 202)
!1255 = !DISubprogram(name: "wmemmove", scope: !1067, file: !1067, line: 292, type: !1256, flags: DIFlagPrototyped, spFlags: 0)
!1256 = !DISubroutineType(types: !1257)
!1257 = !{!788, !788, !835, !720}
!1258 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1259, file: !1061, line: 203)
!1259 = !DISubprogram(name: "wmemset", scope: !1067, file: !1067, line: 296, type: !1260, flags: DIFlagPrototyped, spFlags: 0)
!1260 = !DISubroutineType(types: !1261)
!1261 = !{!788, !788, !789, !720}
!1262 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1263, file: !1061, line: 204)
!1263 = !DISubprogram(name: "wprintf", scope: !1067, file: !1067, line: 739, type: !1264, flags: DIFlagPrototyped, spFlags: 0)
!1264 = !DISubroutineType(types: !1265)
!1265 = !{!106, !834, null}
!1266 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1267, file: !1061, line: 205)
!1267 = !DISubprogram(name: "wscanf", linkageName: "__isoc23_wscanf", scope: !1067, file: !1067, line: 799, type: !1264, flags: DIFlagPrototyped, spFlags: 0)
!1268 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1269, file: !1061, line: 206)
!1269 = !DISubprogram(name: "wcschr", scope: !1067, file: !1067, line: 189, type: !1270, flags: DIFlagPrototyped, spFlags: 0)
!1270 = !DISubroutineType(types: !1271)
!1271 = !{!788, !835, !789}
!1272 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1273, file: !1061, line: 207)
!1273 = !DISubprogram(name: "wcspbrk", scope: !1067, file: !1067, line: 226, type: !1274, flags: DIFlagPrototyped, spFlags: 0)
!1274 = !DISubroutineType(types: !1275)
!1275 = !{!788, !835, !835}
!1276 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1277, file: !1061, line: 208)
!1277 = !DISubprogram(name: "wcsrchr", scope: !1067, file: !1067, line: 199, type: !1270, flags: DIFlagPrototyped, spFlags: 0)
!1278 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1279, file: !1061, line: 209)
!1279 = !DISubprogram(name: "wcsstr", scope: !1067, file: !1067, line: 237, type: !1274, flags: DIFlagPrototyped, spFlags: 0)
!1280 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1281, file: !1061, line: 210)
!1281 = !DISubprogram(name: "wmemchr", scope: !1067, file: !1067, line: 278, type: !1282, flags: DIFlagPrototyped, spFlags: 0)
!1282 = !DISubroutineType(types: !1283)
!1283 = !{!788, !835, !789, !720}
!1284 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !1285, file: !1061, line: 251)
!1285 = !DISubprogram(name: "wcstold", scope: !1067, file: !1067, line: 409, type: !1286, flags: DIFlagPrototyped, spFlags: 0)
!1286 = !DISubroutineType(types: !1287)
!1287 = !{!358, !834, !1224}
!1288 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !1289, file: !1061, line: 260)
!1289 = !DISubprogram(name: "wcstoll", linkageName: "__isoc23_wcstoll", scope: !1067, file: !1067, line: 508, type: !1290, flags: DIFlagPrototyped, spFlags: 0)
!1290 = !DISubroutineType(types: !1291)
!1291 = !{!215, !834, !1224, !106}
!1292 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !1293, file: !1061, line: 261)
!1293 = !DISubprogram(name: "wcstoull", linkageName: "__isoc23_wcstoull", scope: !1067, file: !1067, line: 513, type: !1294, flags: DIFlagPrototyped, spFlags: 0)
!1294 = !DISubroutineType(types: !1295)
!1295 = !{!16, !834, !1224, !106}
!1296 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1285, file: !1061, line: 267)
!1297 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1289, file: !1061, line: 268)
!1298 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1293, file: !1061, line: 269)
!1299 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1227, file: !1061, line: 283)
!1300 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1155, file: !1061, line: 286)
!1301 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1161, file: !1061, line: 289)
!1302 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1169, file: !1061, line: 292)
!1303 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1285, file: !1061, line: 296)
!1304 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1289, file: !1061, line: 297)
!1305 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1293, file: !1061, line: 298)
!1306 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1307, file: !1308, line: 66)
!1307 = distinct !DICompositeType(tag: DW_TAG_class_type, name: "exception_ptr", scope: !1309, file: !1308, line: 97, size: 64, flags: DIFlagFwdDecl | DIFlagNonTrivial, identifier: "_ZTSNSt15__exception_ptr13exception_ptrE")
!1308 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/bits/exception_ptr.h", directory: "")
!1309 = !DINamespace(name: "__exception_ptr", scope: !101)
!1310 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !1309, entity: !1311, file: !1308, line: 85)
!1311 = !DISubprogram(name: "rethrow_exception", linkageName: "_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE", scope: !101, file: !1308, line: 81, type: !1312, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!1312 = !DISubroutineType(types: !1313)
!1313 = !{null, !1307}
!1314 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1315, file: !1308, line: 242)
!1315 = !DISubprogram(name: "swap", linkageName: "_ZNSt15__exception_ptr4swapERNS_13exception_ptrES1_", scope: !1309, file: !1308, line: 229, type: !1316, flags: DIFlagPrototyped, spFlags: 0)
!1316 = !DISubroutineType(types: !1317)
!1317 = !{null, !1318, !1318}
!1318 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !1307, size: 64)
!1319 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1320, file: !1322, line: 53)
!1320 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "lconv", file: !1321, line: 51, size: 768, flags: DIFlagFwdDecl, identifier: "_ZTS5lconv")
!1321 = !DIFile(filename: "/usr/include/locale.h", directory: "")
!1322 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/clocale", directory: "")
!1323 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1324, file: !1322, line: 54)
!1324 = !DISubprogram(name: "setlocale", scope: !1321, file: !1321, line: 122, type: !1325, flags: DIFlagPrototyped, spFlags: 0)
!1325 = !DISubroutineType(types: !1326)
!1326 = !{!768, !106, !247}
!1327 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1328, file: !1322, line: 55)
!1328 = !DISubprogram(name: "localeconv", scope: !1321, file: !1321, line: 125, type: !1329, flags: DIFlagPrototyped, spFlags: 0)
!1329 = !DISubroutineType(types: !1330)
!1330 = !{!1331}
!1331 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1320, size: 64)
!1332 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1333, file: !1335, line: 64)
!1333 = !DISubprogram(name: "isalnum", scope: !1334, file: !1334, line: 108, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1334 = !DIFile(filename: "/usr/include/ctype.h", directory: "")
!1335 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cctype", directory: "")
!1336 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1337, file: !1335, line: 65)
!1337 = !DISubprogram(name: "isalpha", scope: !1334, file: !1334, line: 109, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1338 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1339, file: !1335, line: 66)
!1339 = !DISubprogram(name: "iscntrl", scope: !1334, file: !1334, line: 110, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1340 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1341, file: !1335, line: 67)
!1341 = !DISubprogram(name: "isdigit", scope: !1334, file: !1334, line: 111, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1342 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1343, file: !1335, line: 68)
!1343 = !DISubprogram(name: "isgraph", scope: !1334, file: !1334, line: 113, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1344 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1345, file: !1335, line: 69)
!1345 = !DISubprogram(name: "islower", scope: !1334, file: !1334, line: 112, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1346 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1347, file: !1335, line: 70)
!1347 = !DISubprogram(name: "isprint", scope: !1334, file: !1334, line: 114, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1348 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1349, file: !1335, line: 71)
!1349 = !DISubprogram(name: "ispunct", scope: !1334, file: !1334, line: 115, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1350 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1351, file: !1335, line: 72)
!1351 = !DISubprogram(name: "isspace", scope: !1334, file: !1334, line: 116, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1352 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1353, file: !1335, line: 73)
!1353 = !DISubprogram(name: "isupper", scope: !1334, file: !1334, line: 117, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1354 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1355, file: !1335, line: 74)
!1355 = !DISubprogram(name: "isxdigit", scope: !1334, file: !1334, line: 118, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1356 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1357, file: !1335, line: 75)
!1357 = !DISubprogram(name: "tolower", scope: !1334, file: !1334, line: 122, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1358 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1359, file: !1335, line: 76)
!1359 = !DISubprogram(name: "toupper", scope: !1334, file: !1334, line: 125, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1360 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1361, file: !1335, line: 87)
!1361 = !DISubprogram(name: "isblank", scope: !1334, file: !1334, line: 130, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1362 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1363, file: !1365, line: 98)
!1363 = !DIDerivedType(tag: DW_TAG_typedef, name: "FILE", file: !1364, line: 7, baseType: !1077)
!1364 = !DIFile(filename: "/usr/include/bits/types/FILE.h", directory: "")
!1365 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cstdio", directory: "")
!1366 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1367, file: !1365, line: 99)
!1367 = !DIDerivedType(tag: DW_TAG_typedef, name: "fpos_t", file: !1368, line: 85, baseType: !1369)
!1368 = !DIFile(filename: "/usr/include/stdio.h", directory: "")
!1369 = !DIDerivedType(tag: DW_TAG_typedef, name: "__fpos_t", file: !1370, line: 14, baseType: !1371)
!1370 = !DIFile(filename: "/usr/include/bits/types/__fpos_t.h", directory: "")
!1371 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_G_fpos_t", file: !1370, line: 10, size: 128, flags: DIFlagFwdDecl, identifier: "_ZTS9_G_fpos_t")
!1372 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1373, file: !1365, line: 101)
!1373 = !DISubprogram(name: "clearerr", scope: !1368, file: !1368, line: 850, type: !1374, flags: DIFlagPrototyped, spFlags: 0)
!1374 = !DISubroutineType(types: !1375)
!1375 = !{null, !1376}
!1376 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1363, size: 64)
!1377 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1378, file: !1365, line: 102)
!1378 = !DISubprogram(name: "fclose", scope: !1368, file: !1368, line: 184, type: !1379, flags: DIFlagPrototyped, spFlags: 0)
!1379 = !DISubroutineType(types: !1380)
!1380 = !{!106, !1376}
!1381 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1382, file: !1365, line: 103)
!1382 = !DISubprogram(name: "feof", scope: !1368, file: !1368, line: 852, type: !1379, flags: DIFlagPrototyped, spFlags: 0)
!1383 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1384, file: !1365, line: 104)
!1384 = !DISubprogram(name: "ferror", scope: !1368, file: !1368, line: 854, type: !1379, flags: DIFlagPrototyped, spFlags: 0)
!1385 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1386, file: !1365, line: 105)
!1386 = !DISubprogram(name: "fflush", scope: !1368, file: !1368, line: 236, type: !1379, flags: DIFlagPrototyped, spFlags: 0)
!1387 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1388, file: !1365, line: 106)
!1388 = !DISubprogram(name: "fgetc", scope: !1368, file: !1368, line: 575, type: !1379, flags: DIFlagPrototyped, spFlags: 0)
!1389 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1390, file: !1365, line: 107)
!1390 = !DISubprogram(name: "fgetpos", scope: !1368, file: !1368, line: 819, type: !1391, flags: DIFlagPrototyped, spFlags: 0)
!1391 = !DISubroutineType(types: !1392)
!1392 = !{!106, !1393, !1394}
!1393 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1376)
!1394 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !1395)
!1395 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1367, size: 64)
!1396 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1397, file: !1365, line: 108)
!1397 = !DISubprogram(name: "fgets", scope: !1368, file: !1368, line: 654, type: !1398, flags: DIFlagPrototyped, spFlags: 0)
!1398 = !DISubroutineType(types: !1399)
!1399 = !{!768, !833, !106, !1393}
!1400 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1401, file: !1365, line: 109)
!1401 = !DISubprogram(name: "fopen", scope: !1368, file: !1368, line: 264, type: !1402, flags: DIFlagPrototyped, spFlags: 0)
!1402 = !DISubroutineType(types: !1403)
!1403 = !{!1376, !790, !790}
!1404 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1405, file: !1365, line: 110)
!1405 = !DISubprogram(name: "fprintf", scope: !1368, file: !1368, line: 357, type: !1406, flags: DIFlagPrototyped, spFlags: 0)
!1406 = !DISubroutineType(types: !1407)
!1407 = !{!106, !1393, !790, null}
!1408 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1409, file: !1365, line: 111)
!1409 = !DISubprogram(name: "fputc", scope: !1368, file: !1368, line: 611, type: !1410, flags: DIFlagPrototyped, spFlags: 0)
!1410 = !DISubroutineType(types: !1411)
!1411 = !{!106, !106, !1376}
!1412 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1413, file: !1365, line: 112)
!1413 = !DISubprogram(name: "fputs", scope: !1368, file: !1368, line: 707, type: !1414, flags: DIFlagPrototyped, spFlags: 0)
!1414 = !DISubroutineType(types: !1415)
!1415 = !{!106, !790, !1393}
!1416 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1417, file: !1365, line: 113)
!1417 = !DISubprogram(name: "fread", scope: !1368, file: !1368, line: 728, type: !1418, flags: DIFlagPrototyped, spFlags: 0)
!1418 = !DISubroutineType(types: !1419)
!1419 = !{!720, !1420, !720, !720, !1393}
!1420 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !719)
!1421 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1422, file: !1365, line: 114)
!1422 = !DISubprogram(name: "freopen", scope: !1368, file: !1368, line: 271, type: !1423, flags: DIFlagPrototyped, spFlags: 0)
!1423 = !DISubroutineType(types: !1424)
!1424 = !{!1376, !790, !790, !1393}
!1425 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1426, file: !1365, line: 115)
!1426 = !DISubprogram(name: "fscanf", linkageName: "__isoc23_fscanf", scope: !1368, file: !1368, line: 442, type: !1406, flags: DIFlagPrototyped, spFlags: 0)
!1427 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1428, file: !1365, line: 116)
!1428 = !DISubprogram(name: "fseek", scope: !1368, file: !1368, line: 769, type: !1429, flags: DIFlagPrototyped, spFlags: 0)
!1429 = !DISubroutineType(types: !1430)
!1430 = !{!106, !1376, !204, !106}
!1431 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1432, file: !1365, line: 117)
!1432 = !DISubprogram(name: "fsetpos", scope: !1368, file: !1368, line: 825, type: !1433, flags: DIFlagPrototyped, spFlags: 0)
!1433 = !DISubroutineType(types: !1434)
!1434 = !{!106, !1376, !1435}
!1435 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1436, size: 64)
!1436 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1367)
!1437 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1438, file: !1365, line: 118)
!1438 = !DISubprogram(name: "ftell", scope: !1368, file: !1368, line: 775, type: !1439, flags: DIFlagPrototyped, spFlags: 0)
!1439 = !DISubroutineType(types: !1440)
!1440 = !{!204, !1376}
!1441 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1442, file: !1365, line: 119)
!1442 = !DISubprogram(name: "fwrite", scope: !1368, file: !1368, line: 735, type: !1443, flags: DIFlagPrototyped, spFlags: 0)
!1443 = !DISubroutineType(types: !1444)
!1444 = !{!720, !1445, !720, !720, !1393}
!1445 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !744)
!1446 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1447, file: !1365, line: 120)
!1447 = !DISubprogram(name: "getc", scope: !1368, file: !1368, line: 576, type: !1379, flags: DIFlagPrototyped, spFlags: 0)
!1448 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1449, file: !1365, line: 121)
!1449 = !DISubprogram(name: "getchar", scope: !1368, file: !1368, line: 582, type: !803, flags: DIFlagPrototyped, spFlags: 0)
!1450 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1451, file: !1365, line: 126)
!1451 = !DISubprogram(name: "perror", scope: !1368, file: !1368, line: 868, type: !1452, flags: DIFlagPrototyped, spFlags: 0)
!1452 = !DISubroutineType(types: !1453)
!1453 = !{null, !247}
!1454 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1455, file: !1365, line: 127)
!1455 = !DISubprogram(name: "printf", scope: !1368, file: !1368, line: 363, type: !1456, flags: DIFlagPrototyped, spFlags: 0)
!1456 = !DISubroutineType(types: !1457)
!1457 = !{!106, !790, null}
!1458 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1459, file: !1365, line: 128)
!1459 = !DISubprogram(name: "putc", scope: !1368, file: !1368, line: 612, type: !1410, flags: DIFlagPrototyped, spFlags: 0)
!1460 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1461, file: !1365, line: 129)
!1461 = !DISubprogram(name: "putchar", scope: !1368, file: !1368, line: 618, type: !104, flags: DIFlagPrototyped, spFlags: 0)
!1462 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1463, file: !1365, line: 130)
!1463 = !DISubprogram(name: "puts", scope: !1368, file: !1368, line: 714, type: !734, flags: DIFlagPrototyped, spFlags: 0)
!1464 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1465, file: !1365, line: 131)
!1465 = !DISubprogram(name: "remove", scope: !1368, file: !1368, line: 158, type: !734, flags: DIFlagPrototyped, spFlags: 0)
!1466 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1467, file: !1365, line: 132)
!1467 = !DISubprogram(name: "rename", scope: !1368, file: !1368, line: 160, type: !1468, flags: DIFlagPrototyped, spFlags: 0)
!1468 = !DISubroutineType(types: !1469)
!1469 = !{!106, !247, !247}
!1470 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1471, file: !1365, line: 133)
!1471 = !DISubprogram(name: "rewind", scope: !1368, file: !1368, line: 780, type: !1374, flags: DIFlagPrototyped, spFlags: 0)
!1472 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1473, file: !1365, line: 134)
!1473 = !DISubprogram(name: "scanf", linkageName: "__isoc23_scanf", scope: !1368, file: !1368, line: 445, type: !1456, flags: DIFlagPrototyped, spFlags: 0)
!1474 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1475, file: !1365, line: 135)
!1475 = !DISubprogram(name: "setbuf", scope: !1368, file: !1368, line: 334, type: !1476, flags: DIFlagPrototyped, spFlags: 0)
!1476 = !DISubroutineType(types: !1477)
!1477 = !{null, !1393, !833}
!1478 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1479, file: !1365, line: 136)
!1479 = !DISubprogram(name: "setvbuf", scope: !1368, file: !1368, line: 339, type: !1480, flags: DIFlagPrototyped, spFlags: 0)
!1480 = !DISubroutineType(types: !1481)
!1481 = !{!106, !1393, !833, !106, !720}
!1482 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1483, file: !1365, line: 137)
!1483 = !DISubprogram(name: "sprintf", scope: !1368, file: !1368, line: 365, type: !1484, flags: DIFlagPrototyped, spFlags: 0)
!1484 = !DISubroutineType(types: !1485)
!1485 = !{!106, !833, !790, null}
!1486 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1487, file: !1365, line: 138)
!1487 = !DISubprogram(name: "sscanf", linkageName: "__isoc23_sscanf", scope: !1368, file: !1368, line: 447, type: !1488, flags: DIFlagPrototyped, spFlags: 0)
!1488 = !DISubroutineType(types: !1489)
!1489 = !{!106, !790, !790, null}
!1490 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1491, file: !1365, line: 139)
!1491 = !DISubprogram(name: "tmpfile", scope: !1368, file: !1368, line: 194, type: !1492, flags: DIFlagPrototyped, spFlags: 0)
!1492 = !DISubroutineType(types: !1493)
!1493 = !{!1376}
!1494 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1495, file: !1365, line: 141)
!1495 = !DISubprogram(name: "tmpnam", scope: !1368, file: !1368, line: 211, type: !1496, flags: DIFlagPrototyped, spFlags: 0)
!1496 = !DISubroutineType(types: !1497)
!1497 = !{!768, !768}
!1498 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1499, file: !1365, line: 143)
!1499 = !DISubprogram(name: "ungetc", scope: !1368, file: !1368, line: 721, type: !1410, flags: DIFlagPrototyped, spFlags: 0)
!1500 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1501, file: !1365, line: 144)
!1501 = !DISubprogram(name: "vfprintf", scope: !1368, file: !1368, line: 372, type: !1502, flags: DIFlagPrototyped, spFlags: 0)
!1502 = !DISubroutineType(types: !1503)
!1503 = !{!106, !1393, !790, !1151}
!1504 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1505, file: !1365, line: 145)
!1505 = !DISubprogram(name: "vprintf", scope: !1368, file: !1368, line: 378, type: !1506, flags: DIFlagPrototyped, spFlags: 0)
!1506 = !DISubroutineType(types: !1507)
!1507 = !{!106, !790, !1151}
!1508 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1509, file: !1365, line: 146)
!1509 = !DISubprogram(name: "vsprintf", scope: !1368, file: !1368, line: 380, type: !1510, flags: DIFlagPrototyped, spFlags: 0)
!1510 = !DISubroutineType(types: !1511)
!1511 = !{!106, !833, !790, !1151}
!1512 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !1513, file: !1365, line: 175)
!1513 = !DISubprogram(name: "snprintf", scope: !1368, file: !1368, line: 385, type: !1514, flags: DIFlagPrototyped, spFlags: 0)
!1514 = !DISubroutineType(types: !1515)
!1515 = !{!106, !833, !720, !790, null}
!1516 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !1517, file: !1365, line: 176)
!1517 = !DISubprogram(name: "vfscanf", linkageName: "__isoc23_vfscanf", scope: !1368, file: !1368, line: 511, type: !1502, flags: DIFlagPrototyped, spFlags: 0)
!1518 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !1519, file: !1365, line: 177)
!1519 = !DISubprogram(name: "vscanf", linkageName: "__isoc23_vscanf", scope: !1368, file: !1368, line: 516, type: !1506, flags: DIFlagPrototyped, spFlags: 0)
!1520 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !1521, file: !1365, line: 178)
!1521 = !DISubprogram(name: "vsnprintf", scope: !1368, file: !1368, line: 389, type: !1522, flags: DIFlagPrototyped, spFlags: 0)
!1522 = !DISubroutineType(types: !1523)
!1523 = !{!106, !833, !720, !790, !1151}
!1524 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !842, entity: !1525, file: !1365, line: 179)
!1525 = !DISubprogram(name: "vsscanf", linkageName: "__isoc23_vsscanf", scope: !1368, file: !1368, line: 519, type: !1526, flags: DIFlagPrototyped, spFlags: 0)
!1526 = !DISubroutineType(types: !1527)
!1527 = !{!106, !790, !790, !1151}
!1528 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1513, file: !1365, line: 185)
!1529 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1517, file: !1365, line: 186)
!1530 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1519, file: !1365, line: 187)
!1531 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1521, file: !1365, line: 188)
!1532 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1525, file: !1365, line: 189)
!1533 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1534, file: !1540, line: 61)
!1534 = !DIDerivedType(tag: DW_TAG_typedef, name: "max_align_t", file: !1535, line: 24, baseType: !1536)
!1535 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__stddef_max_align_t.h", directory: "/home/john")
!1536 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !1535, line: 19, size: 128, flags: DIFlagTypePassByValue, elements: !1537, identifier: "_ZTS11max_align_t")
!1537 = !{!1538, !1539}
!1538 = !DIDerivedType(tag: DW_TAG_member, name: "__clang_max_align_nonce1", scope: !1536, file: !1535, line: 20, baseType: !215, size: 64, align: 64)
!1539 = !DIDerivedType(tag: DW_TAG_member, name: "__clang_max_align_nonce2", scope: !1536, file: !1535, line: 22, baseType: !358, size: 64, align: 64, offset: 64)
!1540 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cstddef", directory: "")
!1541 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1542, file: !1548, line: 82)
!1542 = !DIDerivedType(tag: DW_TAG_typedef, name: "wctrans_t", file: !1543, line: 48, baseType: !1544)
!1543 = !DIFile(filename: "/usr/include/wctype.h", directory: "")
!1544 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !1545, size: 64)
!1545 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !1546)
!1546 = !DIDerivedType(tag: DW_TAG_typedef, name: "__int32_t", file: !1547, line: 41, baseType: !106)
!1547 = !DIFile(filename: "/usr/include/bits/types.h", directory: "")
!1548 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cwctype", directory: "")
!1549 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1550, file: !1548, line: 83)
!1550 = !DIDerivedType(tag: DW_TAG_typedef, name: "wctype_t", file: !1551, line: 38, baseType: !722)
!1551 = !DIFile(filename: "/usr/include/bits/wctype-wchar.h", directory: "")
!1552 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1063, file: !1548, line: 84)
!1553 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1554, file: !1548, line: 86)
!1554 = !DISubprogram(name: "iswalnum", scope: !1551, file: !1551, line: 95, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1555 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1556, file: !1548, line: 87)
!1556 = !DISubprogram(name: "iswalpha", scope: !1551, file: !1551, line: 101, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1557 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1558, file: !1548, line: 89)
!1558 = !DISubprogram(name: "iswblank", scope: !1551, file: !1551, line: 146, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1559 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1560, file: !1548, line: 91)
!1560 = !DISubprogram(name: "iswcntrl", scope: !1551, file: !1551, line: 104, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1561 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1562, file: !1548, line: 92)
!1562 = !DISubprogram(name: "iswctype", scope: !1551, file: !1551, line: 159, type: !1563, flags: DIFlagPrototyped, spFlags: 0)
!1563 = !DISubroutineType(types: !1564)
!1564 = !{!106, !1063, !1550}
!1565 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1566, file: !1548, line: 93)
!1566 = !DISubprogram(name: "iswdigit", scope: !1551, file: !1551, line: 108, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1567 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1568, file: !1548, line: 94)
!1568 = !DISubprogram(name: "iswgraph", scope: !1551, file: !1551, line: 112, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1569 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1570, file: !1548, line: 95)
!1570 = !DISubprogram(name: "iswlower", scope: !1551, file: !1551, line: 117, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1571 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1572, file: !1548, line: 96)
!1572 = !DISubprogram(name: "iswprint", scope: !1551, file: !1551, line: 120, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1573 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1574, file: !1548, line: 97)
!1574 = !DISubprogram(name: "iswpunct", scope: !1551, file: !1551, line: 125, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1575 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1576, file: !1548, line: 98)
!1576 = !DISubprogram(name: "iswspace", scope: !1551, file: !1551, line: 130, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1577 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1578, file: !1548, line: 99)
!1578 = !DISubprogram(name: "iswupper", scope: !1551, file: !1551, line: 135, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1579 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1580, file: !1548, line: 100)
!1580 = !DISubprogram(name: "iswxdigit", scope: !1551, file: !1551, line: 140, type: !1248, flags: DIFlagPrototyped, spFlags: 0)
!1581 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1582, file: !1548, line: 101)
!1582 = !DISubprogram(name: "towctrans", scope: !1543, file: !1543, line: 55, type: !1583, flags: DIFlagPrototyped, spFlags: 0)
!1583 = !DISubroutineType(types: !1584)
!1584 = !{!1063, !1063, !1542}
!1585 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1586, file: !1548, line: 102)
!1586 = !DISubprogram(name: "towlower", scope: !1551, file: !1551, line: 166, type: !1587, flags: DIFlagPrototyped, spFlags: 0)
!1587 = !DISubroutineType(types: !1588)
!1588 = !{!1063, !1063}
!1589 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1590, file: !1548, line: 103)
!1590 = !DISubprogram(name: "towupper", scope: !1551, file: !1551, line: 169, type: !1587, flags: DIFlagPrototyped, spFlags: 0)
!1591 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1592, file: !1548, line: 104)
!1592 = !DISubprogram(name: "wctrans", scope: !1543, file: !1543, line: 52, type: !1593, flags: DIFlagPrototyped, spFlags: 0)
!1593 = !DISubroutineType(types: !1594)
!1594 = !{!1542, !247}
!1595 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !101, entity: !1596, file: !1548, line: 105)
!1596 = !DISubprogram(name: "wctype", scope: !1551, file: !1551, line: 155, type: !1597, flags: DIFlagPrototyped, spFlags: 0)
!1597 = !DISubroutineType(types: !1598)
!1598 = !{!1550, !247}
!1599 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !897, file: !1600, line: 38)
!1600 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/math.h", directory: "")
!1601 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !1602, file: !1600, line: 54)
!1602 = !DISubprogram(name: "modf", linkageName: "_ZSt4modfePe", scope: !101, file: !301, line: 368, type: !425, flags: DIFlagPrototyped, spFlags: 0)
!1603 = !DIImportedEntity(tag: DW_TAG_imported_module, scope: !8, entity: !101, file: !3, line: 23)
!1604 = !{}
!1605 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 6400, elements: !1606)
!1606 = !{!1607}
!1607 = !DISubrange(count: 100)
!1608 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1609 = !{i32 7, !"Dwarf Version", i32 2}
!1610 = !{i32 2, !"Debug Info Version", i32 3}
!1611 = !{i32 1, !"wchar_size", i32 4}
!1612 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!1613 = !{i32 7, !"frame-pointer", i32 2}
!1614 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!1615 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!1616 = !{i32 2, i32 0}
!1617 = distinct !DISubprogram(name: "hard_sigmoid", linkageName: "_Z12hard_sigmoidd", scope: !3, file: !3, line: 463, type: !299, scopeLine: 463, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, retainedNodes: !1604)
!1618 = !{!"branch_weights", i32 0, i32 1}
!1619 = !{i64 94644613083216}
!1620 = !DILocalVariable(name: "x", arg: 1, scope: !1617, file: !3, line: 463, type: !7)
!1621 = !DILocation(line: 463, column: 39, scope: !1617)
!1622 = !DILocation(line: 464, column: 7, scope: !1623)
!1623 = distinct !DILexicalBlock(scope: !1617, file: !3, line: 464, column: 7)
!1624 = !DILocation(line: 464, column: 9, scope: !1623)
!1625 = !DILocation(line: 465, column: 5, scope: !1623)
!1626 = !{i64 94644613082048}
!1627 = !DILocation(line: 467, column: 9, scope: !1628)
!1628 = distinct !DILexicalBlock(scope: !1629, file: !3, line: 467, column: 9)
!1629 = distinct !DILexicalBlock(scope: !1623, file: !3, line: 466, column: 8)
!1630 = !DILocation(line: 467, column: 11, scope: !1628)
!1631 = !DILocation(line: 468, column: 7, scope: !1628)
!1632 = !DILocation(line: 470, column: 21, scope: !1628)
!1633 = !DILocation(line: 470, column: 19, scope: !1628)
!1634 = !DILocation(line: 470, column: 23, scope: !1628)
!1635 = !DILocation(line: 470, column: 7, scope: !1628)
!1636 = !DILocation(line: 472, column: 1, scope: !1617)
!1637 = !{i64 94644613108384}
!1638 = !DILocalVariable(name: "w_i", arg: 1, scope: !2, file: !3, line: 474, type: !6)
!1639 = !DILocation(line: 474, column: 37, scope: !2)
!1640 = !{i64 94644613108512}
!1641 = !DILocalVariable(name: "u_i", arg: 2, scope: !2, file: !3, line: 474, type: !6)
!1642 = !DILocation(line: 474, column: 50, scope: !2)
!1643 = !{i64 94644613108640}
!1644 = !DILocalVariable(name: "b_i", arg: 3, scope: !2, file: !3, line: 474, type: !6)
!1645 = !DILocation(line: 474, column: 63, scope: !2)
!1646 = !{i64 94644613108768}
!1647 = !DILocalVariable(name: "w_f", arg: 4, scope: !2, file: !3, line: 474, type: !6)
!1648 = !DILocation(line: 474, column: 76, scope: !2)
!1649 = !{i64 94644613108896}
!1650 = !DILocalVariable(name: "u_f", arg: 5, scope: !2, file: !3, line: 475, type: !6)
!1651 = !DILocation(line: 475, column: 37, scope: !2)
!1652 = !{i64 94644613109024}
!1653 = !DILocalVariable(name: "b_f", arg: 6, scope: !2, file: !3, line: 475, type: !6)
!1654 = !DILocation(line: 475, column: 50, scope: !2)
!1655 = !{i64 94644613109152}
!1656 = !DILocalVariable(name: "w_c", arg: 7, scope: !2, file: !3, line: 475, type: !6)
!1657 = !DILocation(line: 475, column: 63, scope: !2)
!1658 = !{i64 94644613109280}
!1659 = !DILocalVariable(name: "u_c", arg: 8, scope: !2, file: !3, line: 475, type: !6)
!1660 = !DILocation(line: 475, column: 76, scope: !2)
!1661 = !{i64 94644613109408}
!1662 = !DILocalVariable(name: "b_c", arg: 9, scope: !2, file: !3, line: 476, type: !6)
!1663 = !DILocation(line: 476, column: 37, scope: !2)
!1664 = !{i64 94644613109536}
!1665 = !DILocalVariable(name: "w_o", arg: 10, scope: !2, file: !3, line: 476, type: !6)
!1666 = !DILocation(line: 476, column: 50, scope: !2)
!1667 = !{i64 94644613109664}
!1668 = !DILocalVariable(name: "u_o", arg: 11, scope: !2, file: !3, line: 476, type: !6)
!1669 = !DILocation(line: 476, column: 63, scope: !2)
!1670 = !{i64 94644613109792}
!1671 = !DILocalVariable(name: "b_o", arg: 12, scope: !2, file: !3, line: 476, type: !6)
!1672 = !DILocation(line: 476, column: 76, scope: !2)
!1673 = !{i64 94644613109920}
!1674 = !DILocalVariable(name: "weight", arg: 13, scope: !2, file: !3, line: 477, type: !6)
!1675 = !DILocation(line: 477, column: 37, scope: !2)
!1676 = !{i64 94644613110048}
!1677 = !DILocalVariable(name: "bias", arg: 14, scope: !2, file: !3, line: 477, type: !6)
!1678 = !DILocation(line: 477, column: 53, scope: !2)
!1679 = !{i64 94644613110176}
!1680 = !DILocalVariable(name: "LSTM_results", arg: 15, scope: !2, file: !3, line: 478, type: !6)
!1681 = !DILocation(line: 478, column: 37, scope: !2)
!1682 = !DILocalVariable(name: "x", scope: !2, file: !3, line: 479, type: !106)
!1683 = !DILocation(line: 479, column: 7, scope: !2)
!1684 = !DILocation(line: 53, column: 3, scope: !1685, inlinedAt: !1686)
!1685 = distinct !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_xEv", scope: !67, file: !68, line: 53, type: !71, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, declaration: !70)
!1686 = distinct !DILocation(line: 479, column: 11, scope: !2)
!1687 = !{i64 94644613110304}
!1688 = !DILocalVariable(name: "c", scope: !2, file: !3, line: 481, type: !7)
!1689 = !DILocation(line: 481, column: 10, scope: !2)
!1690 = !{i64 94644613110432}
!1691 = !DILocalVariable(name: "at", scope: !2, file: !3, line: 482, type: !7)
!1692 = !DILocation(line: 482, column: 10, scope: !2)
!1693 = !DILocalVariable(name: "it", scope: !2, file: !3, line: 482, type: !7)
!1694 = !DILocation(line: 482, column: 14, scope: !2)
!1695 = !DILocalVariable(name: "ft", scope: !2, file: !3, line: 482, type: !7)
!1696 = !DILocation(line: 482, column: 18, scope: !2)
!1697 = !DILocalVariable(name: "ot", scope: !2, file: !3, line: 482, type: !7)
!1698 = !DILocation(line: 482, column: 22, scope: !2)
!1699 = !DILocalVariable(name: "statet", scope: !2, file: !3, line: 482, type: !7)
!1700 = !DILocation(line: 482, column: 26, scope: !2)
!1701 = !DILocalVariable(name: "output_state", scope: !2, file: !3, line: 482, type: !7)
!1702 = !DILocation(line: 482, column: 34, scope: !2)
!1703 = !DILocalVariable(name: "i", scope: !2, file: !3, line: 483, type: !1704)
!1704 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 128, elements: !1705)
!1705 = !{!1706}
!1706 = !DISubrange(count: 2)
!1707 = !DILocation(line: 483, column: 10, scope: !2)
!1708 = !DILocalVariable(name: "temp_ua", scope: !2, file: !3, line: 484, type: !7)
!1709 = !DILocation(line: 484, column: 10, scope: !2)
!1710 = !{i64 94644613111456}
!1711 = !DILocalVariable(name: "temp_ui", scope: !2, file: !3, line: 484, type: !7)
!1712 = !DILocation(line: 484, column: 23, scope: !2)
!1713 = !{i64 94644613111584}
!1714 = !DILocalVariable(name: "temp_uf", scope: !2, file: !3, line: 484, type: !7)
!1715 = !DILocation(line: 484, column: 36, scope: !2)
!1716 = !{i64 94644613111712}
!1717 = !DILocalVariable(name: "temp_uo", scope: !2, file: !3, line: 484, type: !7)
!1718 = !DILocation(line: 484, column: 49, scope: !2)
!1719 = !{i64 94644613111840}
!1720 = !DILocation(line: 486, column: 3, scope: !2)
!1721 = !{i64 94644613111328}
!1722 = !DILocation(line: 486, column: 8, scope: !2)
!1723 = !DILocation(line: 487, column: 3, scope: !2)
!1724 = !DILocation(line: 487, column: 8, scope: !2)
!1725 = !DILocation(line: 488, column: 14, scope: !2)
!1726 = !DILocation(line: 488, column: 21, scope: !2)
!1727 = !DILocation(line: 488, column: 25, scope: !2)
!1728 = !DILocation(line: 488, column: 19, scope: !2)
!1729 = !DILocation(line: 488, column: 31, scope: !2)
!1730 = !DILocation(line: 488, column: 35, scope: !2)
!1731 = !DILocation(line: 488, column: 29, scope: !2)
!1732 = !{i64 94644613107872}
!1733 = !DILocalVariable(name: "__a", arg: 1, scope: !1734, file: !927, line: 321, type: !7)
!1734 = distinct !DISubprogram(name: "tanh", linkageName: "_ZL4tanhd", scope: !927, file: !927, line: 321, type: !299, scopeLine: 321, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !8, retainedNodes: !1604)
!1735 = !DILocation(line: 321, column: 31, scope: !1734, inlinedAt: !1736)
!1736 = distinct !DILocation(line: 488, column: 8, scope: !2)
!1737 = !DILocation(line: 321, column: 55, scope: !1734, inlinedAt: !1736)
!1738 = !DILocation(line: 321, column: 45, scope: !1734, inlinedAt: !1736)
!1739 = !DILocation(line: 488, column: 6, scope: !2)
!1740 = !{i64 94644613110560}
!1741 = !DILocation(line: 489, column: 22, scope: !2)
!1742 = !DILocation(line: 489, column: 29, scope: !2)
!1743 = !DILocation(line: 489, column: 33, scope: !2)
!1744 = !DILocation(line: 489, column: 27, scope: !2)
!1745 = !DILocation(line: 489, column: 39, scope: !2)
!1746 = !DILocation(line: 489, column: 43, scope: !2)
!1747 = !DILocation(line: 489, column: 37, scope: !2)
!1748 = !DILocation(line: 489, column: 8, scope: !2)
!1749 = !DILocation(line: 489, column: 6, scope: !2)
!1750 = !{i64 94644613110688}
!1751 = !DILocation(line: 490, column: 22, scope: !2)
!1752 = !DILocation(line: 490, column: 29, scope: !2)
!1753 = !DILocation(line: 490, column: 33, scope: !2)
!1754 = !DILocation(line: 490, column: 27, scope: !2)
!1755 = !DILocation(line: 490, column: 39, scope: !2)
!1756 = !DILocation(line: 490, column: 43, scope: !2)
!1757 = !DILocation(line: 490, column: 37, scope: !2)
!1758 = !DILocation(line: 490, column: 8, scope: !2)
!1759 = !DILocation(line: 490, column: 6, scope: !2)
!1760 = !{i64 94644613110816}
!1761 = !DILocation(line: 491, column: 22, scope: !2)
!1762 = !DILocation(line: 491, column: 29, scope: !2)
!1763 = !DILocation(line: 491, column: 33, scope: !2)
!1764 = !DILocation(line: 491, column: 27, scope: !2)
!1765 = !DILocation(line: 491, column: 39, scope: !2)
!1766 = !DILocation(line: 491, column: 43, scope: !2)
!1767 = !DILocation(line: 491, column: 37, scope: !2)
!1768 = !DILocation(line: 491, column: 8, scope: !2)
!1769 = !DILocation(line: 491, column: 6, scope: !2)
!1770 = !{i64 94644613110944}
!1771 = !DILocation(line: 492, column: 12, scope: !2)
!1772 = !DILocation(line: 492, column: 17, scope: !2)
!1773 = !DILocation(line: 492, column: 15, scope: !2)
!1774 = !DILocation(line: 492, column: 22, scope: !2)
!1775 = !DILocation(line: 492, column: 27, scope: !2)
!1776 = !DILocation(line: 492, column: 25, scope: !2)
!1777 = !DILocation(line: 492, column: 20, scope: !2)
!1778 = !DILocation(line: 492, column: 10, scope: !2)
!1779 = !{i64 94644613111072}
!1780 = !DILocation(line: 493, column: 7, scope: !2)
!1781 = !DILocation(line: 493, column: 5, scope: !2)
!1782 = !DILocation(line: 494, column: 18, scope: !2)
!1783 = !DILocation(line: 494, column: 28, scope: !2)
!1784 = !{i64 94644613108000}
!1785 = !DILocation(line: 321, column: 31, scope: !1734, inlinedAt: !1786)
!1786 = distinct !DILocation(line: 494, column: 23, scope: !2)
!1787 = !DILocation(line: 321, column: 55, scope: !1734, inlinedAt: !1786)
!1788 = !DILocation(line: 321, column: 45, scope: !1734, inlinedAt: !1786)
!1789 = !DILocation(line: 494, column: 21, scope: !2)
!1790 = !DILocation(line: 494, column: 16, scope: !2)
!1791 = !{i64 94644613111200}
!1792 = !DILocation(line: 495, column: 10, scope: !2)
!1793 = !DILocation(line: 495, column: 5, scope: !2)
!1794 = !DILocation(line: 495, column: 3, scope: !2)
!1795 = !DILocation(line: 495, column: 8, scope: !2)
!1796 = !DILocation(line: 496, column: 3, scope: !2)
!1797 = !DILocation(line: 497, column: 7, scope: !1798)
!1798 = distinct !DILexicalBlock(scope: !2, file: !3, line: 497, column: 7)
!1799 = !DILocation(line: 497, column: 9, scope: !1798)
!1800 = !DILocalVariable(name: "result", scope: !1801, file: !3, line: 498, type: !7)
!1801 = distinct !DILexicalBlock(scope: !1798, file: !3, line: 497, column: 15)
!1802 = !DILocation(line: 498, column: 12, scope: !1801)
!1803 = !DILocation(line: 498, column: 22, scope: !1801)
!1804 = !DILocation(line: 498, column: 21, scope: !1801)
!1805 = !{i64 94644613114032}
!1806 = !DILocalVariable(name: "i", scope: !1807, file: !3, line: 499, type: !106)
!1807 = distinct !DILexicalBlock(scope: !1801, file: !3, line: 499, column: 5)
!1808 = !DILocation(line: 499, column: 14, scope: !1807)
!1809 = !{i64 94644613114160}
!1810 = !DILocation(line: 499, column: 10, scope: !1807)
!1811 = !DILocation(line: 499, column: 21, scope: !1812)
!1812 = distinct !DILexicalBlock(scope: !1807, file: !3, line: 499, column: 5)
!1813 = !DILocation(line: 499, column: 23, scope: !1812)
!1814 = !DILocation(line: 499, column: 5, scope: !1807)
!1815 = !DILocation(line: 500, column: 17, scope: !1816)
!1816 = distinct !DILexicalBlock(scope: !1812, file: !3, line: 499, column: 35)
!1817 = !DILocation(line: 500, column: 24, scope: !1816)
!1818 = !DILocation(line: 500, column: 31, scope: !1816)
!1819 = !DILocation(line: 500, column: 29, scope: !1816)
!1820 = !DILocation(line: 500, column: 27, scope: !1816)
!1821 = !DILocation(line: 500, column: 14, scope: !1816)
!1822 = !DILocation(line: 501, column: 5, scope: !1816)
!1823 = !DILocation(line: 499, column: 31, scope: !1812)
!1824 = !DILocation(line: 499, column: 5, scope: !1812)
!1825 = distinct !{!1825, !1814, !1826, !1827}
!1826 = !DILocation(line: 501, column: 5, scope: !1807)
!1827 = !{!"llvm.loop.mustprogress"}
!1828 = !DILocation(line: 503, column: 23, scope: !1801)
!1829 = !DILocation(line: 503, column: 5, scope: !1801)
!1830 = !DILocation(line: 503, column: 21, scope: !1801)
!1831 = !DILocation(line: 504, column: 3, scope: !1801)
!1832 = !DILocation(line: 505, column: 3, scope: !2)
!1833 = !DILocalVariable(name: "i", scope: !1834, file: !3, line: 506, type: !106)
!1834 = distinct !DILexicalBlock(scope: !2, file: !3, line: 506, column: 3)
!1835 = !DILocation(line: 506, column: 12, scope: !1834)
!1836 = !{i64 94644613114288}
!1837 = !DILocation(line: 506, column: 8, scope: !1834)
!1838 = !DILocation(line: 506, column: 19, scope: !1839)
!1839 = distinct !DILexicalBlock(scope: !1834, file: !3, line: 506, column: 3)
!1840 = !DILocation(line: 506, column: 21, scope: !1839)
!1841 = !DILocation(line: 506, column: 3, scope: !1834)
!1842 = !DILocation(line: 507, column: 18, scope: !1843)
!1843 = distinct !DILexicalBlock(scope: !1839, file: !3, line: 506, column: 33)
!1844 = !DILocation(line: 507, column: 16, scope: !1843)
!1845 = !DILocation(line: 507, column: 23, scope: !1843)
!1846 = !DILocation(line: 507, column: 27, scope: !1843)
!1847 = !DILocation(line: 507, column: 29, scope: !1843)
!1848 = !DILocation(line: 507, column: 37, scope: !1843)
!1849 = !DILocation(line: 507, column: 35, scope: !1843)
!1850 = !DILocation(line: 507, column: 21, scope: !1843)
!1851 = !DILocation(line: 507, column: 13, scope: !1843)
!1852 = !DILocation(line: 508, column: 18, scope: !1843)
!1853 = !DILocation(line: 508, column: 16, scope: !1843)
!1854 = !DILocation(line: 508, column: 23, scope: !1843)
!1855 = !DILocation(line: 508, column: 27, scope: !1843)
!1856 = !DILocation(line: 508, column: 29, scope: !1843)
!1857 = !DILocation(line: 508, column: 37, scope: !1843)
!1858 = !DILocation(line: 508, column: 35, scope: !1843)
!1859 = !DILocation(line: 508, column: 21, scope: !1843)
!1860 = !DILocation(line: 508, column: 13, scope: !1843)
!1861 = !DILocation(line: 509, column: 18, scope: !1843)
!1862 = !DILocation(line: 509, column: 16, scope: !1843)
!1863 = !DILocation(line: 509, column: 23, scope: !1843)
!1864 = !DILocation(line: 509, column: 27, scope: !1843)
!1865 = !DILocation(line: 509, column: 29, scope: !1843)
!1866 = !DILocation(line: 509, column: 37, scope: !1843)
!1867 = !DILocation(line: 509, column: 35, scope: !1843)
!1868 = !DILocation(line: 509, column: 21, scope: !1843)
!1869 = !DILocation(line: 509, column: 13, scope: !1843)
!1870 = !DILocation(line: 510, column: 18, scope: !1843)
!1871 = !DILocation(line: 510, column: 16, scope: !1843)
!1872 = !DILocation(line: 510, column: 23, scope: !1843)
!1873 = !DILocation(line: 510, column: 27, scope: !1843)
!1874 = !DILocation(line: 510, column: 29, scope: !1843)
!1875 = !DILocation(line: 510, column: 37, scope: !1843)
!1876 = !DILocation(line: 510, column: 35, scope: !1843)
!1877 = !DILocation(line: 510, column: 21, scope: !1843)
!1878 = !DILocation(line: 510, column: 13, scope: !1843)
!1879 = !DILocation(line: 511, column: 3, scope: !1843)
!1880 = !DILocation(line: 506, column: 29, scope: !1839)
!1881 = !DILocation(line: 506, column: 3, scope: !1839)
!1882 = distinct !{!1882, !1841, !1883, !1827}
!1883 = !DILocation(line: 511, column: 3, scope: !1834)
!1884 = !DILocation(line: 512, column: 14, scope: !2)
!1885 = !DILocation(line: 512, column: 21, scope: !2)
!1886 = !DILocation(line: 512, column: 25, scope: !2)
!1887 = !DILocation(line: 512, column: 19, scope: !2)
!1888 = !DILocation(line: 512, column: 31, scope: !2)
!1889 = !DILocation(line: 512, column: 29, scope: !2)
!1890 = !DILocation(line: 512, column: 41, scope: !2)
!1891 = !DILocation(line: 512, column: 45, scope: !2)
!1892 = !DILocation(line: 512, column: 39, scope: !2)
!1893 = !{i64 94644613108128}
!1894 = !DILocation(line: 321, column: 31, scope: !1734, inlinedAt: !1895)
!1895 = distinct !DILocation(line: 512, column: 8, scope: !2)
!1896 = !DILocation(line: 321, column: 55, scope: !1734, inlinedAt: !1895)
!1897 = !DILocation(line: 321, column: 45, scope: !1734, inlinedAt: !1895)
!1898 = !DILocation(line: 512, column: 6, scope: !2)
!1899 = !DILocation(line: 513, column: 22, scope: !2)
!1900 = !DILocation(line: 513, column: 29, scope: !2)
!1901 = !DILocation(line: 513, column: 33, scope: !2)
!1902 = !DILocation(line: 513, column: 27, scope: !2)
!1903 = !DILocation(line: 513, column: 39, scope: !2)
!1904 = !DILocation(line: 513, column: 37, scope: !2)
!1905 = !DILocation(line: 513, column: 49, scope: !2)
!1906 = !DILocation(line: 513, column: 53, scope: !2)
!1907 = !DILocation(line: 513, column: 47, scope: !2)
!1908 = !DILocation(line: 513, column: 8, scope: !2)
!1909 = !DILocation(line: 513, column: 6, scope: !2)
!1910 = !DILocation(line: 514, column: 22, scope: !2)
!1911 = !DILocation(line: 514, column: 29, scope: !2)
!1912 = !DILocation(line: 514, column: 33, scope: !2)
!1913 = !DILocation(line: 514, column: 27, scope: !2)
!1914 = !DILocation(line: 514, column: 39, scope: !2)
!1915 = !DILocation(line: 514, column: 37, scope: !2)
!1916 = !DILocation(line: 514, column: 49, scope: !2)
!1917 = !DILocation(line: 514, column: 53, scope: !2)
!1918 = !DILocation(line: 514, column: 47, scope: !2)
!1919 = !DILocation(line: 514, column: 8, scope: !2)
!1920 = !DILocation(line: 514, column: 6, scope: !2)
!1921 = !DILocation(line: 515, column: 22, scope: !2)
!1922 = !DILocation(line: 515, column: 29, scope: !2)
!1923 = !DILocation(line: 515, column: 33, scope: !2)
!1924 = !DILocation(line: 515, column: 27, scope: !2)
!1925 = !DILocation(line: 515, column: 39, scope: !2)
!1926 = !DILocation(line: 515, column: 37, scope: !2)
!1927 = !DILocation(line: 515, column: 49, scope: !2)
!1928 = !DILocation(line: 515, column: 53, scope: !2)
!1929 = !DILocation(line: 515, column: 47, scope: !2)
!1930 = !DILocation(line: 515, column: 8, scope: !2)
!1931 = !DILocation(line: 515, column: 6, scope: !2)
!1932 = !DILocation(line: 516, column: 12, scope: !2)
!1933 = !DILocation(line: 516, column: 17, scope: !2)
!1934 = !DILocation(line: 516, column: 15, scope: !2)
!1935 = !DILocation(line: 516, column: 22, scope: !2)
!1936 = !DILocation(line: 516, column: 27, scope: !2)
!1937 = !DILocation(line: 516, column: 25, scope: !2)
!1938 = !DILocation(line: 516, column: 20, scope: !2)
!1939 = !DILocation(line: 516, column: 10, scope: !2)
!1940 = !DILocation(line: 517, column: 18, scope: !2)
!1941 = !DILocation(line: 517, column: 28, scope: !2)
!1942 = !{i64 94644613108256}
!1943 = !DILocation(line: 321, column: 31, scope: !1734, inlinedAt: !1944)
!1944 = distinct !DILocation(line: 517, column: 23, scope: !2)
!1945 = !DILocation(line: 321, column: 55, scope: !1734, inlinedAt: !1944)
!1946 = !DILocation(line: 321, column: 45, scope: !1734, inlinedAt: !1944)
!1947 = !DILocation(line: 517, column: 21, scope: !2)
!1948 = !DILocation(line: 517, column: 16, scope: !2)
!1949 = !DILocation(line: 518, column: 10, scope: !2)
!1950 = !DILocation(line: 518, column: 5, scope: !2)
!1951 = !DILocation(line: 518, column: 3, scope: !2)
!1952 = !DILocation(line: 518, column: 8, scope: !2)
!1953 = !DILocation(line: 519, column: 3, scope: !2)
!1954 = !DILocation(line: 520, column: 7, scope: !1955)
!1955 = distinct !DILexicalBlock(scope: !2, file: !3, line: 520, column: 7)
!1956 = !DILocation(line: 520, column: 9, scope: !1955)
!1957 = !DILocalVariable(name: "result", scope: !1958, file: !3, line: 521, type: !7)
!1958 = distinct !DILexicalBlock(scope: !1955, file: !3, line: 520, column: 15)
!1959 = !DILocation(line: 521, column: 12, scope: !1958)
!1960 = !DILocation(line: 521, column: 22, scope: !1958)
!1961 = !DILocation(line: 521, column: 21, scope: !1958)
!1962 = !{i64 94644613114416}
!1963 = !DILocalVariable(name: "i", scope: !1964, file: !3, line: 522, type: !106)
!1964 = distinct !DILexicalBlock(scope: !1958, file: !3, line: 522, column: 5)
!1965 = !DILocation(line: 522, column: 14, scope: !1964)
!1966 = !{i64 94644613114544}
!1967 = !DILocation(line: 522, column: 10, scope: !1964)
!1968 = !DILocation(line: 522, column: 21, scope: !1969)
!1969 = distinct !DILexicalBlock(scope: !1964, file: !3, line: 522, column: 5)
!1970 = !DILocation(line: 522, column: 23, scope: !1969)
!1971 = !DILocation(line: 522, column: 5, scope: !1964)
!1972 = !DILocation(line: 523, column: 17, scope: !1973)
!1973 = distinct !DILexicalBlock(scope: !1969, file: !3, line: 522, column: 35)
!1974 = !DILocation(line: 523, column: 24, scope: !1973)
!1975 = !DILocation(line: 523, column: 31, scope: !1973)
!1976 = !DILocation(line: 523, column: 29, scope: !1973)
!1977 = !DILocation(line: 523, column: 27, scope: !1973)
!1978 = !DILocation(line: 523, column: 14, scope: !1973)
!1979 = !DILocation(line: 524, column: 5, scope: !1973)
!1980 = !DILocation(line: 522, column: 31, scope: !1969)
!1981 = !DILocation(line: 522, column: 5, scope: !1969)
!1982 = distinct !{!1982, !1971, !1983, !1827}
!1983 = !DILocation(line: 524, column: 5, scope: !1964)
!1984 = !DILocation(line: 526, column: 23, scope: !1958)
!1985 = !DILocation(line: 526, column: 5, scope: !1958)
!1986 = !DILocation(line: 526, column: 21, scope: !1958)
!1987 = !DILocation(line: 527, column: 3, scope: !1958)
!1988 = !DILocation(line: 528, column: 1, scope: !2)
