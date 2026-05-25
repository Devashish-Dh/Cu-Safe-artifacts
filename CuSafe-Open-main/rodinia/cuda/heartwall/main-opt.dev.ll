; ModuleID = 'main.dev.ll'
source_filename = "main.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.params_common_change = type { ptr, i32 }
%struct.params_common = type { i32, i32, i32, float, i32, i32, i32, i32, i32, i32, i32, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i32, i32, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32, i32 }
%struct.params_unique = type { ptr, ptr, ptr, ptr, ptr, i32, i32, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr, ptr }

@d_common_change = dso_local addrspace(4) externally_initialized constant %struct.params_common_change zeroinitializer, align 8
@d_common = dso_local addrspace(4) externally_initialized constant %struct.params_common zeroinitializer, align 8
@d_unique = dso_local addrspace(4) externally_initialized constant [51 x %struct.params_unique] zeroinitializer, align 8
@_ZZ6kernelvE14in_partial_sum = internal unnamed_addr addrspace(3) global [51 x float] undef, align 4
@_ZZ6kernelvE18in_sqr_partial_sum = internal unnamed_addr addrspace(3) global [51 x float] undef, align 4
@_ZZ6kernelvE12in_final_sum = internal unnamed_addr addrspace(3) global float undef, align 4
@_ZZ6kernelvE16in_sqr_final_sum = internal unnamed_addr addrspace(3) global float undef, align 4
@_ZZ6kernelvE6denomT = internal unnamed_addr addrspace(3) global float undef, align 4
@_ZZ6kernelvE11par_max_val = internal unnamed_addr addrspace(3) global [131 x float] undef, align 4
@_ZZ6kernelvE11par_max_coo = internal unnamed_addr addrspace(3) global [131 x i32] undef, align 4
@_ZZ6kernelvE13d_in_mod_temp = internal unnamed_addr addrspace(3) global [2601 x float] undef, align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@llvm.compiler.used = appending global [3 x ptr] [ptr addrspacecast (ptr addrspace(4) @d_common to ptr), ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr), ptr addrspacecast (ptr addrspace(4) @d_unique to ptr)], section "llvm.metadata"
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z6kernelv() local_unnamed_addr #0 !dbg !11 {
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
  %1 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !15
  %2 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !15
  %3 = add i32 %2, %1, !dbg !15
  %4 = add i32 %cusan_tid_x, %3, !dbg !15
  %5 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !15
  %6 = mul i32 %cusan_blk_z, %5, !dbg !15
  %7 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !15
  %8 = add i32 %7, %6, !dbg !15
  %9 = add i32 %cusan_blk_x, %8, !dbg !15
  %10 = mul i32 %9, %blockSize, !dbg !15
  %11 = add i32 %4, %10, !dbg !15
  %cusan_epochIdx = urem i32 %11, 524288, !dbg !15
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !15
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !15
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !15
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !15
  %12 = add i64 %cusan_lowerV, 1, !dbg !15
  %cusan_isInvalidRight = icmp ugt i64 %12, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !15
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !15
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !15
  %cusan_isInvalid1642 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !15
  br i1 %cusan_isInvalid1642, label %cusan_warn, label %mem.cont, !dbg !15, !prof !19

mem.cont:                                         ; preds = %cusan_warn, %0
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !15
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !15
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !15
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !20
  %cusan_isInvalidRight1643 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr), i64 8) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 16), !dbg !23
  %cusan_isInvalidLeft1644 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr), i64 8) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64)), 0, !dbg !23
  %cusan_isInvalid1645 = or i1 %cusan_isInvalidRight1643, %cusan_isInvalidLeft1644, !dbg !23
  br i1 %cusan_isInvalid1645, label %cusan_warn1646, label %mem.cont1647, !dbg !23, !prof !19

mem.cont1647:                                     ; preds = %cusan_warn1646, %mem.cont
  %15 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr), i64 8), align 8, !dbg !23, !tbaa !24
  %16 = icmp eq i32 %15, 0, !dbg !31
  br i1 %16, label %17, label %.loopexit138, !dbg !31

17:                                               ; preds = %mem.cont1647
  %18 = zext nneg i32 %13 to i64, !dbg !32
  %19 = getelementptr inbounds nuw [51 x %struct.params_unique], ptr addrspacecast (ptr addrspace(4) @d_unique to ptr), i64 0, i64 %18, !dbg !32
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 32, !dbg !33
  %cusan_lowerV1648 = ptrtoint ptr %20 to i64, !dbg !33
  %21 = add i64 %cusan_lowerV1648, 8, !dbg !33
  %cusan_isInvalidRight1649 = icmp ugt i64 %21, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !33
  %cusan_accessOff1650 = sub i64 %cusan_lowerV1648, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !33
  %cusan_isInvalidLeft1651 = icmp slt i64 %cusan_accessOff1650, 0, !dbg !33
  %cusan_isInvalid1652 = or i1 %cusan_isInvalidRight1649, %cusan_isInvalidLeft1651, !dbg !33
  br i1 %cusan_isInvalid1652, label %cusan_warn1653, label %mem.cont1654, !dbg !33, !prof !19

mem.cont1654:                                     ; preds = %cusan_warn1653, %17
  %22 = load ptr, ptr %20, align 8, !dbg !33, !tbaa !34
  %23 = getelementptr inbounds nuw i8, ptr %19, i64 44, !dbg !37
  %cusan_lowerV1655 = ptrtoint ptr %23 to i64, !dbg !37
  %24 = add i64 %cusan_lowerV1655, 4, !dbg !37
  %cusan_isInvalidRight1656 = icmp ugt i64 %24, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !37
  %cusan_accessOff1657 = sub i64 %cusan_lowerV1655, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !37
  %cusan_isInvalidLeft1658 = icmp slt i64 %cusan_accessOff1657, 0, !dbg !37
  %cusan_isInvalid1659 = or i1 %cusan_isInvalidRight1656, %cusan_isInvalidLeft1658, !dbg !37
  br i1 %cusan_isInvalid1659, label %cusan_warn1660, label %mem.cont1661, !dbg !37, !prof !19

mem.cont1661:                                     ; preds = %cusan_warn1660, %mem.cont1654
  %25 = load i32, ptr %23, align 4, !dbg !37, !tbaa !38
  %26 = sext i32 %25 to i64, !dbg !32
  %27 = getelementptr inbounds float, ptr %22, i64 %26, !dbg !32
  %cusan_origPtrInt = ptrtoint ptr %22 to i64, !dbg !39
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !39
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !39
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !39
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !39
  %cusan_dynOff233 = add i64 %cusan_dynOff, 41, !dbg !39
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff233, !dbg !39
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !39
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !39
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !39
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !39
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !39
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !39
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !39
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !39
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !39
  %28 = icmp eq i32 %14, 0, !dbg !39
  br i1 %28, label %29, label %54, !dbg !39

29:                                               ; preds = %mem.cont1661
  %30 = getelementptr inbounds nuw i8, ptr %19, i64 40, !dbg !40
  %cusan_lowerV1662 = ptrtoint ptr %30 to i64, !dbg !40
  %31 = add i64 %cusan_lowerV1662, 4, !dbg !40
  %cusan_isInvalidRight1663 = icmp ugt i64 %31, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !40
  %cusan_accessOff1664 = sub i64 %cusan_lowerV1662, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !40
  %cusan_isInvalidLeft1665 = icmp slt i64 %cusan_accessOff1664, 0, !dbg !40
  %cusan_isInvalid1666 = or i1 %cusan_isInvalidRight1663, %cusan_isInvalidLeft1665, !dbg !40
  br i1 %cusan_isInvalid1666, label %cusan_warn1667, label %mem.cont1668, !dbg !40, !prof !19

mem.cont1668:                                     ; preds = %cusan_warn1667, %29
  %32 = load i32, ptr %30, align 8, !dbg !40, !tbaa !41
  %cusan_isInvalidRight1669 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520), !dbg !42
  %cusan_isInvalidLeft1670 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0, !dbg !42
  %cusan_isInvalid1671 = or i1 %cusan_isInvalidRight1669, %cusan_isInvalidLeft1670, !dbg !42
  br i1 %cusan_isInvalid1671, label %cusan_warn1672, label %mem.cont1673, !dbg !42, !prof !19

mem.cont1673:                                     ; preds = %cusan_warn1672, %mem.cont1668
  %33 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16), align 8, !dbg !42, !tbaa !43
  %34 = mul nsw i32 %33, %32, !dbg !46
  %cusan_lowerV1674 = ptrtoint ptr %19 to i64, !dbg !47
  %35 = add i64 %cusan_lowerV1674, 8, !dbg !47
  %cusan_isInvalidRight1675 = icmp ugt i64 %35, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !47
  %cusan_accessOff1676 = sub i64 %cusan_lowerV1674, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !47
  %cusan_isInvalidLeft1677 = icmp slt i64 %cusan_accessOff1676, 0, !dbg !47
  %cusan_isInvalid1678 = or i1 %cusan_isInvalidRight1675, %cusan_isInvalidLeft1677, !dbg !47
  br i1 %cusan_isInvalid1678, label %cusan_warn1679, label %mem.cont1680, !dbg !47, !prof !19

mem.cont1680:                                     ; preds = %cusan_warn1679, %mem.cont1673
  %36 = load ptr, ptr %19, align 8, !dbg !47, !tbaa !48
  %37 = sext i32 %32 to i64, !dbg !49
  %38 = getelementptr inbounds i32, ptr %36, i64 %37, !dbg !49
  %cusan_origPtrInt234 = ptrtoint ptr %36 to i64, !dbg !49
  %cusan_gepPtrInt235 = ptrtoint ptr %38 to i64, !dbg !49
  %cusan_isLocalShifted236 = lshr i64 %cusan_origPtrInt234, 48, !dbg !49
  %cusan_isLocal237 = and i64 %cusan_isLocalShifted236, 1, !dbg !49
  %cusan_dynOff238 = mul i64 %cusan_isLocal237, 8, !dbg !49
  %cusan_dynOff239 = add i64 %cusan_dynOff238, 41, !dbg !49
  %cusan_tagPart240 = lshr i64 %cusan_origPtrInt234, %cusan_dynOff239, !dbg !49
  %cusan_tag241 = and i64 %cusan_tagPart240, 63, !dbg !49
  %cusan_shiftBaseSize242 = add i64 %cusan_tag241, 3, !dbg !49
  %cusan_leastBits243 = xor i64 %cusan_origPtrInt234, %cusan_gepPtrInt235, !dbg !49
  %cusan_isInvalid244 = lshr i64 %cusan_leastBits243, %cusan_shiftBaseSize242, !dbg !49
  %cusan_isInvalidCmp245 = icmp ugt i64 %cusan_isInvalid244, 0, !dbg !49
  %cusan_isInvalidZExt246 = zext i1 %cusan_isInvalidCmp245 to i64, !dbg !49
  %cusan_isInvalidShifted247 = shl i64 %cusan_isInvalidZExt246, 63, !dbg !49
  %cusan_newGEPInt248 = or i64 %cusan_gepPtrInt235, %cusan_isInvalidShifted247, !dbg !49
  %cusan_newGEP249 = inttoptr i64 %cusan_newGEPInt248 to ptr, !dbg !49
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP249 to i64, !dbg !49
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !49
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !49
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !49
  %cusan_isLocalShifted1681 = lshr i64 %cusan_ptrInt, 48, !dbg !49
  %cusan_isLocal1682 = and i64 %cusan_isLocalShifted1681, 1, !dbg !49
  %cusan_dynOff1683 = mul i64 %cusan_isLocal1682, 8, !dbg !49
  %cusan_dynOff1684 = add i64 %cusan_dynOff1683, 41, !dbg !49
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !49
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !49
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !49
  %cusan_isLocali1 = trunc i64 %cusan_isLocal1682 to i1, !dbg !49
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !49
  %cusan_tagPart1685 = lshr i64 %cusan_ptrInt, %cusan_dynOff1684, !dbg !49
  %cusan_tag1686 = and i64 %cusan_tagPart1685, 63, !dbg !49
  %cusan_alignMask = shl i64 8, %cusan_tag1686, !dbg !49
  %cusan_alignMask1687 = sub i64 %cusan_alignMask, 1, !dbg !49
  %cusan_alignMask1688 = xor i64 %cusan_alignMask1687, -1, !dbg !49
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask1688, !dbg !49
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !49
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !49
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !49
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !49
  %cusan_isInvalid1689 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !49
  %cusan_accessOff1690 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !49
  %cusan_isInvalidLeft1691 = icmp slt i64 %cusan_accessOff1690, 8, !dbg !49
  %cusan_isInvalid1692 = or i1 %cusan_isInvalid1689, %cusan_isInvalidLeft1691, !dbg !49
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid1692, %cusan_isInvalidPtr, !dbg !49
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !49
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn1693, label %mem.cont1694, !dbg !49, !prof !19

mem.cont1694:                                     ; preds = %cusan_warn1693, %mem.cont1680
  %39 = load i32, ptr %cusan_rawPtr, align 4, !dbg !49, !tbaa !50, !cusan_instrumented !14
  %40 = getelementptr inbounds nuw i8, ptr %19, i64 16, !dbg !51
  %cusan_lowerV1695 = ptrtoint ptr %40 to i64, !dbg !51
  %41 = add i64 %cusan_lowerV1695, 8, !dbg !51
  %cusan_isInvalidRight1696 = icmp ugt i64 %41, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !51
  %cusan_accessOff1697 = sub i64 %cusan_lowerV1695, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !51
  %cusan_isInvalidLeft1698 = icmp slt i64 %cusan_accessOff1697, 0, !dbg !51
  %cusan_isInvalid1699 = or i1 %cusan_isInvalidRight1696, %cusan_isInvalidLeft1698, !dbg !51
  br i1 %cusan_isInvalid1699, label %cusan_warn1700, label %mem.cont1701, !dbg !51, !prof !19

mem.cont1701:                                     ; preds = %cusan_warn1700, %mem.cont1694
  %42 = load ptr, ptr %40, align 8, !dbg !51, !tbaa !52
  %43 = sext i32 %34 to i64, !dbg !53
  %44 = getelementptr inbounds i32, ptr %42, i64 %43, !dbg !53
  %cusan_origPtrInt250 = ptrtoint ptr %42 to i64, !dbg !54
  %cusan_gepPtrInt251 = ptrtoint ptr %44 to i64, !dbg !54
  %cusan_isLocalShifted252 = lshr i64 %cusan_origPtrInt250, 48, !dbg !54
  %cusan_isLocal253 = and i64 %cusan_isLocalShifted252, 1, !dbg !54
  %cusan_dynOff254 = mul i64 %cusan_isLocal253, 8, !dbg !54
  %cusan_dynOff255 = add i64 %cusan_dynOff254, 41, !dbg !54
  %cusan_tagPart256 = lshr i64 %cusan_origPtrInt250, %cusan_dynOff255, !dbg !54
  %cusan_tag257 = and i64 %cusan_tagPart256, 63, !dbg !54
  %cusan_shiftBaseSize258 = add i64 %cusan_tag257, 3, !dbg !54
  %cusan_leastBits259 = xor i64 %cusan_origPtrInt250, %cusan_gepPtrInt251, !dbg !54
  %cusan_isInvalid260 = lshr i64 %cusan_leastBits259, %cusan_shiftBaseSize258, !dbg !54
  %cusan_isInvalidCmp261 = icmp ugt i64 %cusan_isInvalid260, 0, !dbg !54
  %cusan_isInvalidZExt262 = zext i1 %cusan_isInvalidCmp261 to i64, !dbg !54
  %cusan_isInvalidShifted263 = shl i64 %cusan_isInvalidZExt262, 63, !dbg !54
  %cusan_newGEPInt264 = or i64 %cusan_gepPtrInt251, %cusan_isInvalidShifted263, !dbg !54
  %cusan_newGEP265 = inttoptr i64 %cusan_newGEPInt264 to ptr, !dbg !54
  %cusan_ptrInt1702 = ptrtoint ptr %cusan_newGEP265 to i64, !dbg !54
  %cusan_isInvalidPtr1703 = icmp uge i64 %cusan_ptrInt1702, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt1704 = and i64 %cusan_ptrInt1702, -1152640029630136321, !dbg !54
  %cusan_rawPtr1705 = inttoptr i64 %cusan_rawPtrInt1704 to ptr, !dbg !54
  %cusan_isLocalShifted1706 = lshr i64 %cusan_ptrInt1702, 48, !dbg !54
  %cusan_isLocal1707 = and i64 %cusan_isLocalShifted1706, 1, !dbg !54
  %cusan_dynOff1708 = mul i64 %cusan_isLocal1707, 8, !dbg !54
  %cusan_dynOff1709 = add i64 %cusan_dynOff1708, 41, !dbg !54
  %cusan_ptrEpoch1710 = lshr i64 %cusan_ptrInt1702, 54, !dbg !54
  %cusan_ptrEpochCast1711 = trunc i64 %cusan_ptrEpoch1710 to i8, !dbg !54
  %cusan_isEpochInvalid1712 = icmp ugt i8 %cusan_ptrEpochCast1711, %cusan_epochRem, !dbg !54
  %cusan_isLocali11713 = trunc i64 %cusan_isLocal1707 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr1714 = and i1 %cusan_isEpochInvalid1712, %cusan_isLocali11713, !dbg !54
  %cusan_tagPart1715 = lshr i64 %cusan_ptrInt1702, %cusan_dynOff1709, !dbg !54
  %cusan_tag1716 = and i64 %cusan_tagPart1715, 63, !dbg !54
  %cusan_alignMask1717 = shl i64 8, %cusan_tag1716, !dbg !54
  %cusan_alignMask1718 = sub i64 %cusan_alignMask1717, 1, !dbg !54
  %cusan_alignMask1719 = xor i64 %cusan_alignMask1718, -1, !dbg !54
  %cusan_alignedPtrInt1720 = and i64 %cusan_rawPtrInt1704, %cusan_alignMask1719, !dbg !54
  %cusan_alignedPtr1721 = inttoptr i64 %cusan_alignedPtrInt1720 to ptr, !dbg !54
  %cusan_exactSize1722 = load i64, ptr %cusan_alignedPtr1721, align 8, !dbg !54
  %cusan_bound1723 = add i64 %cusan_rawPtrInt1704, 4, !dbg !54
  %cusan_sizeBound1724 = add i64 %cusan_alignedPtrInt1720, %cusan_exactSize1722, !dbg !54
  %cusan_isInvalid1725 = icmp ugt i64 %cusan_bound1723, %cusan_sizeBound1724, !dbg !54
  %cusan_accessOff1726 = sub i64 %cusan_rawPtrInt1704, %cusan_alignedPtrInt1720, !dbg !54
  %cusan_isInvalidLeft1727 = icmp slt i64 %cusan_accessOff1726, 8, !dbg !54
  %cusan_isInvalid1728 = or i1 %cusan_isInvalid1725, %cusan_isInvalidLeft1727, !dbg !54
  %cusan_isInvalidFinal1729 = or i1 %cusan_isInvalid1728, %cusan_isInvalidPtr1703, !dbg !54
  %cusan_isInvalidOrEpoch1730 = or i1 %cusan_isInvalidFinal1729, %cusan_isEpochInvalidOrPtr1714, !dbg !54
  br i1 %cusan_isInvalidOrEpoch1730, label %cusan_warn1731, label %mem.cont1732, !dbg !54, !prof !19

mem.cont1732:                                     ; preds = %cusan_warn1731, %mem.cont1701
  store i32 %39, ptr %cusan_rawPtr1705, align 4, !dbg !54, !tbaa !50, !cusan_instrumented !14
  %45 = getelementptr inbounds nuw i8, ptr %19, i64 8, !dbg !55
  %cusan_lowerV1733 = ptrtoint ptr %45 to i64, !dbg !55
  %46 = add i64 %cusan_lowerV1733, 8, !dbg !55
  %cusan_isInvalidRight1734 = icmp ugt i64 %46, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !55
  %cusan_accessOff1735 = sub i64 %cusan_lowerV1733, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !55
  %cusan_isInvalidLeft1736 = icmp slt i64 %cusan_accessOff1735, 0, !dbg !55
  %cusan_isInvalid1737 = or i1 %cusan_isInvalidRight1734, %cusan_isInvalidLeft1736, !dbg !55
  br i1 %cusan_isInvalid1737, label %cusan_warn1738, label %mem.cont1739, !dbg !55, !prof !19

mem.cont1739:                                     ; preds = %cusan_warn1738, %mem.cont1732
  %47 = load ptr, ptr %45, align 8, !dbg !55, !tbaa !56
  %48 = getelementptr inbounds i32, ptr %47, i64 %37, !dbg !57
  %cusan_origPtrInt266 = ptrtoint ptr %47 to i64, !dbg !57
  %cusan_gepPtrInt267 = ptrtoint ptr %48 to i64, !dbg !57
  %cusan_isLocalShifted268 = lshr i64 %cusan_origPtrInt266, 48, !dbg !57
  %cusan_isLocal269 = and i64 %cusan_isLocalShifted268, 1, !dbg !57
  %cusan_dynOff270 = mul i64 %cusan_isLocal269, 8, !dbg !57
  %cusan_dynOff271 = add i64 %cusan_dynOff270, 41, !dbg !57
  %cusan_tagPart272 = lshr i64 %cusan_origPtrInt266, %cusan_dynOff271, !dbg !57
  %cusan_tag273 = and i64 %cusan_tagPart272, 63, !dbg !57
  %cusan_shiftBaseSize274 = add i64 %cusan_tag273, 3, !dbg !57
  %cusan_leastBits275 = xor i64 %cusan_origPtrInt266, %cusan_gepPtrInt267, !dbg !57
  %cusan_isInvalid276 = lshr i64 %cusan_leastBits275, %cusan_shiftBaseSize274, !dbg !57
  %cusan_isInvalidCmp277 = icmp ugt i64 %cusan_isInvalid276, 0, !dbg !57
  %cusan_isInvalidZExt278 = zext i1 %cusan_isInvalidCmp277 to i64, !dbg !57
  %cusan_isInvalidShifted279 = shl i64 %cusan_isInvalidZExt278, 63, !dbg !57
  %cusan_newGEPInt280 = or i64 %cusan_gepPtrInt267, %cusan_isInvalidShifted279, !dbg !57
  %cusan_newGEP281 = inttoptr i64 %cusan_newGEPInt280 to ptr, !dbg !57
  %cusan_ptrInt1740 = ptrtoint ptr %cusan_newGEP281 to i64, !dbg !57
  %cusan_isInvalidPtr1741 = icmp uge i64 %cusan_ptrInt1740, -9223372036854775808, !dbg !57
  %cusan_rawPtrInt1742 = and i64 %cusan_ptrInt1740, -1152640029630136321, !dbg !57
  %cusan_rawPtr1743 = inttoptr i64 %cusan_rawPtrInt1742 to ptr, !dbg !57
  %cusan_isLocalShifted1744 = lshr i64 %cusan_ptrInt1740, 48, !dbg !57
  %cusan_isLocal1745 = and i64 %cusan_isLocalShifted1744, 1, !dbg !57
  %cusan_dynOff1746 = mul i64 %cusan_isLocal1745, 8, !dbg !57
  %cusan_dynOff1747 = add i64 %cusan_dynOff1746, 41, !dbg !57
  %cusan_ptrEpoch1748 = lshr i64 %cusan_ptrInt1740, 54, !dbg !57
  %cusan_ptrEpochCast1749 = trunc i64 %cusan_ptrEpoch1748 to i8, !dbg !57
  %cusan_isEpochInvalid1750 = icmp ugt i8 %cusan_ptrEpochCast1749, %cusan_epochRem, !dbg !57
  %cusan_isLocali11751 = trunc i64 %cusan_isLocal1745 to i1, !dbg !57
  %cusan_isEpochInvalidOrPtr1752 = and i1 %cusan_isEpochInvalid1750, %cusan_isLocali11751, !dbg !57
  %cusan_tagPart1753 = lshr i64 %cusan_ptrInt1740, %cusan_dynOff1747, !dbg !57
  %cusan_tag1754 = and i64 %cusan_tagPart1753, 63, !dbg !57
  %cusan_alignMask1755 = shl i64 8, %cusan_tag1754, !dbg !57
  %cusan_alignMask1756 = sub i64 %cusan_alignMask1755, 1, !dbg !57
  %cusan_alignMask1757 = xor i64 %cusan_alignMask1756, -1, !dbg !57
  %cusan_alignedPtrInt1758 = and i64 %cusan_rawPtrInt1742, %cusan_alignMask1757, !dbg !57
  %cusan_alignedPtr1759 = inttoptr i64 %cusan_alignedPtrInt1758 to ptr, !dbg !57
  %cusan_exactSize1760 = load i64, ptr %cusan_alignedPtr1759, align 8, !dbg !57
  %cusan_bound1761 = add i64 %cusan_rawPtrInt1742, 4, !dbg !57
  %cusan_sizeBound1762 = add i64 %cusan_alignedPtrInt1758, %cusan_exactSize1760, !dbg !57
  %cusan_isInvalid1763 = icmp ugt i64 %cusan_bound1761, %cusan_sizeBound1762, !dbg !57
  %cusan_accessOff1764 = sub i64 %cusan_rawPtrInt1742, %cusan_alignedPtrInt1758, !dbg !57
  %cusan_isInvalidLeft1765 = icmp slt i64 %cusan_accessOff1764, 8, !dbg !57
  %cusan_isInvalid1766 = or i1 %cusan_isInvalid1763, %cusan_isInvalidLeft1765, !dbg !57
  %cusan_isInvalidFinal1767 = or i1 %cusan_isInvalid1766, %cusan_isInvalidPtr1741, !dbg !57
  %cusan_isInvalidOrEpoch1768 = or i1 %cusan_isInvalidFinal1767, %cusan_isEpochInvalidOrPtr1752, !dbg !57
  br i1 %cusan_isInvalidOrEpoch1768, label %cusan_warn1769, label %mem.cont1770, !dbg !57, !prof !19

mem.cont1770:                                     ; preds = %cusan_warn1769, %mem.cont1739
  %49 = load i32, ptr %cusan_rawPtr1743, align 4, !dbg !57, !tbaa !50, !cusan_instrumented !14
  %50 = getelementptr inbounds nuw i8, ptr %19, i64 24, !dbg !58
  %cusan_lowerV1771 = ptrtoint ptr %50 to i64, !dbg !58
  %51 = add i64 %cusan_lowerV1771, 8, !dbg !58
  %cusan_isInvalidRight1772 = icmp ugt i64 %51, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !58
  %cusan_accessOff1773 = sub i64 %cusan_lowerV1771, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !58
  %cusan_isInvalidLeft1774 = icmp slt i64 %cusan_accessOff1773, 0, !dbg !58
  %cusan_isInvalid1775 = or i1 %cusan_isInvalidRight1772, %cusan_isInvalidLeft1774, !dbg !58
  br i1 %cusan_isInvalid1775, label %cusan_warn1776, label %mem.cont1777, !dbg !58, !prof !19

mem.cont1777:                                     ; preds = %cusan_warn1776, %mem.cont1770
  %52 = load ptr, ptr %50, align 8, !dbg !58, !tbaa !59
  %53 = getelementptr inbounds i32, ptr %52, i64 %43, !dbg !60
  %cusan_origPtrInt282 = ptrtoint ptr %52 to i64, !dbg !61
  %cusan_gepPtrInt283 = ptrtoint ptr %53 to i64, !dbg !61
  %cusan_isLocalShifted284 = lshr i64 %cusan_origPtrInt282, 48, !dbg !61
  %cusan_isLocal285 = and i64 %cusan_isLocalShifted284, 1, !dbg !61
  %cusan_dynOff286 = mul i64 %cusan_isLocal285, 8, !dbg !61
  %cusan_dynOff287 = add i64 %cusan_dynOff286, 41, !dbg !61
  %cusan_tagPart288 = lshr i64 %cusan_origPtrInt282, %cusan_dynOff287, !dbg !61
  %cusan_tag289 = and i64 %cusan_tagPart288, 63, !dbg !61
  %cusan_shiftBaseSize290 = add i64 %cusan_tag289, 3, !dbg !61
  %cusan_leastBits291 = xor i64 %cusan_origPtrInt282, %cusan_gepPtrInt283, !dbg !61
  %cusan_isInvalid292 = lshr i64 %cusan_leastBits291, %cusan_shiftBaseSize290, !dbg !61
  %cusan_isInvalidCmp293 = icmp ugt i64 %cusan_isInvalid292, 0, !dbg !61
  %cusan_isInvalidZExt294 = zext i1 %cusan_isInvalidCmp293 to i64, !dbg !61
  %cusan_isInvalidShifted295 = shl i64 %cusan_isInvalidZExt294, 63, !dbg !61
  %cusan_newGEPInt296 = or i64 %cusan_gepPtrInt283, %cusan_isInvalidShifted295, !dbg !61
  %cusan_newGEP297 = inttoptr i64 %cusan_newGEPInt296 to ptr, !dbg !61
  %cusan_ptrInt1778 = ptrtoint ptr %cusan_newGEP297 to i64, !dbg !61
  %cusan_isInvalidPtr1779 = icmp uge i64 %cusan_ptrInt1778, -9223372036854775808, !dbg !61
  %cusan_rawPtrInt1780 = and i64 %cusan_ptrInt1778, -1152640029630136321, !dbg !61
  %cusan_rawPtr1781 = inttoptr i64 %cusan_rawPtrInt1780 to ptr, !dbg !61
  %cusan_isLocalShifted1782 = lshr i64 %cusan_ptrInt1778, 48, !dbg !61
  %cusan_isLocal1783 = and i64 %cusan_isLocalShifted1782, 1, !dbg !61
  %cusan_dynOff1784 = mul i64 %cusan_isLocal1783, 8, !dbg !61
  %cusan_dynOff1785 = add i64 %cusan_dynOff1784, 41, !dbg !61
  %cusan_ptrEpoch1786 = lshr i64 %cusan_ptrInt1778, 54, !dbg !61
  %cusan_ptrEpochCast1787 = trunc i64 %cusan_ptrEpoch1786 to i8, !dbg !61
  %cusan_isEpochInvalid1788 = icmp ugt i8 %cusan_ptrEpochCast1787, %cusan_epochRem, !dbg !61
  %cusan_isLocali11789 = trunc i64 %cusan_isLocal1783 to i1, !dbg !61
  %cusan_isEpochInvalidOrPtr1790 = and i1 %cusan_isEpochInvalid1788, %cusan_isLocali11789, !dbg !61
  %cusan_tagPart1791 = lshr i64 %cusan_ptrInt1778, %cusan_dynOff1785, !dbg !61
  %cusan_tag1792 = and i64 %cusan_tagPart1791, 63, !dbg !61
  %cusan_alignMask1793 = shl i64 8, %cusan_tag1792, !dbg !61
  %cusan_alignMask1794 = sub i64 %cusan_alignMask1793, 1, !dbg !61
  %cusan_alignMask1795 = xor i64 %cusan_alignMask1794, -1, !dbg !61
  %cusan_alignedPtrInt1796 = and i64 %cusan_rawPtrInt1780, %cusan_alignMask1795, !dbg !61
  %cusan_alignedPtr1797 = inttoptr i64 %cusan_alignedPtrInt1796 to ptr, !dbg !61
  %cusan_exactSize1798 = load i64, ptr %cusan_alignedPtr1797, align 8, !dbg !61
  %cusan_bound1799 = add i64 %cusan_rawPtrInt1780, 4, !dbg !61
  %cusan_sizeBound1800 = add i64 %cusan_alignedPtrInt1796, %cusan_exactSize1798, !dbg !61
  %cusan_isInvalid1801 = icmp ugt i64 %cusan_bound1799, %cusan_sizeBound1800, !dbg !61
  %cusan_accessOff1802 = sub i64 %cusan_rawPtrInt1780, %cusan_alignedPtrInt1796, !dbg !61
  %cusan_isInvalidLeft1803 = icmp slt i64 %cusan_accessOff1802, 8, !dbg !61
  %cusan_isInvalid1804 = or i1 %cusan_isInvalid1801, %cusan_isInvalidLeft1803, !dbg !61
  %cusan_isInvalidFinal1805 = or i1 %cusan_isInvalid1804, %cusan_isInvalidPtr1779, !dbg !61
  %cusan_isInvalidOrEpoch1806 = or i1 %cusan_isInvalidFinal1805, %cusan_isEpochInvalidOrPtr1790, !dbg !61
  br i1 %cusan_isInvalidOrEpoch1806, label %cusan_warn1807, label %mem.cont1808, !dbg !61, !prof !19

mem.cont1808:                                     ; preds = %cusan_warn1807, %mem.cont1777
  store i32 %49, ptr %cusan_rawPtr1781, align 4, !dbg !61, !tbaa !50, !cusan_instrumented !14
  br label %54, !dbg !62

54:                                               ; preds = %mem.cont1808, %mem.cont1661
  %cusan_isInvalidRight1809 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 212) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft1810 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 212) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid1811 = or i1 %cusan_isInvalidRight1809, %cusan_isInvalidLeft1810
  br i1 %cusan_isInvalid1811, label %cusan_warn1812, label %mem.cont1813, !prof !19

mem.cont1813:                                     ; preds = %cusan_warn1812, %54
  %55 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 212), align 4, !tbaa !63
  %56 = icmp slt i32 %14, %55, !dbg !64
  br i1 %56, label %57, label %.loopexit138, !dbg !65

57:                                               ; preds = %mem.cont1813
  %cusan_isInvalidRight1814 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft1815 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid1816 = or i1 %cusan_isInvalidRight1814, %cusan_isInvalidLeft1815
  br i1 %cusan_isInvalid1816, label %cusan_warn1817, label %mem.cont1818, !prof !19

mem.cont1818:                                     ; preds = %cusan_warn1817, %57
  %58 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204), align 4, !tbaa !66
  %59 = freeze i32 %58, !dbg !67
  %cusan_lowerV1819 = ptrtoint ptr %19 to i64
  %60 = add i64 %cusan_lowerV1819, 8
  %cusan_isInvalidRight1820 = icmp ugt i64 %60, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff1821 = sub i64 %cusan_lowerV1819, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft1822 = icmp slt i64 %cusan_accessOff1821, 0
  %cusan_isInvalid1823 = or i1 %cusan_isInvalidRight1820, %cusan_isInvalidLeft1822
  br i1 %cusan_isInvalid1823, label %cusan_warn1824, label %mem.cont1825, !prof !19

mem.cont1825:                                     ; preds = %cusan_warn1824, %mem.cont1818
  %61 = load ptr, ptr %19, align 8, !tbaa !48
  %62 = getelementptr inbounds nuw i8, ptr %19, i64 40
  %cusan_lowerV1826 = ptrtoint ptr %62 to i64
  %63 = add i64 %cusan_lowerV1826, 4
  %cusan_isInvalidRight1827 = icmp ugt i64 %63, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff1828 = sub i64 %cusan_lowerV1826, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft1829 = icmp slt i64 %cusan_accessOff1828, 0
  %cusan_isInvalid1830 = or i1 %cusan_isInvalidRight1827, %cusan_isInvalidLeft1829
  br i1 %cusan_isInvalid1830, label %cusan_warn1831, label %mem.cont1832, !prof !19

mem.cont1832:                                     ; preds = %cusan_warn1831, %mem.cont1825
  %64 = load i32, ptr %62, align 8, !tbaa !41
  %65 = sext i32 %64 to i64
  %66 = getelementptr inbounds i32, ptr %61, i64 %65
  %cusan_origPtrInt298 = ptrtoint ptr %61 to i64
  %cusan_gepPtrInt299 = ptrtoint ptr %66 to i64
  %cusan_isLocalShifted300 = lshr i64 %cusan_origPtrInt298, 48
  %cusan_isLocal301 = and i64 %cusan_isLocalShifted300, 1
  %cusan_dynOff302 = mul i64 %cusan_isLocal301, 8
  %cusan_dynOff303 = add i64 %cusan_dynOff302, 41
  %cusan_tagPart304 = lshr i64 %cusan_origPtrInt298, %cusan_dynOff303
  %cusan_tag305 = and i64 %cusan_tagPart304, 63
  %cusan_shiftBaseSize306 = add i64 %cusan_tag305, 3
  %cusan_leastBits307 = xor i64 %cusan_origPtrInt298, %cusan_gepPtrInt299
  %cusan_isInvalid308 = lshr i64 %cusan_leastBits307, %cusan_shiftBaseSize306
  %cusan_isInvalidCmp309 = icmp ugt i64 %cusan_isInvalid308, 0
  %cusan_isInvalidZExt310 = zext i1 %cusan_isInvalidCmp309 to i64
  %cusan_isInvalidShifted311 = shl i64 %cusan_isInvalidZExt310, 63
  %cusan_newGEPInt312 = or i64 %cusan_gepPtrInt299, %cusan_isInvalidShifted311
  %cusan_newGEP313 = inttoptr i64 %cusan_newGEPInt312 to ptr
  %cusan_ptrInt1833 = ptrtoint ptr %cusan_newGEP313 to i64
  %cusan_isInvalidPtr1834 = icmp uge i64 %cusan_ptrInt1833, -9223372036854775808
  %cusan_rawPtrInt1835 = and i64 %cusan_ptrInt1833, -1152640029630136321
  %cusan_rawPtr1836 = inttoptr i64 %cusan_rawPtrInt1835 to ptr
  %cusan_isLocalShifted1837 = lshr i64 %cusan_ptrInt1833, 48
  %cusan_isLocal1838 = and i64 %cusan_isLocalShifted1837, 1
  %cusan_dynOff1839 = mul i64 %cusan_isLocal1838, 8
  %cusan_dynOff1840 = add i64 %cusan_dynOff1839, 41
  %cusan_ptrEpoch1841 = lshr i64 %cusan_ptrInt1833, 54
  %cusan_ptrEpochCast1842 = trunc i64 %cusan_ptrEpoch1841 to i8
  %cusan_isEpochInvalid1843 = icmp ugt i8 %cusan_ptrEpochCast1842, %cusan_epochRem
  %cusan_isLocali11844 = trunc i64 %cusan_isLocal1838 to i1
  %cusan_isEpochInvalidOrPtr1845 = and i1 %cusan_isEpochInvalid1843, %cusan_isLocali11844
  %cusan_tagPart1846 = lshr i64 %cusan_ptrInt1833, %cusan_dynOff1840
  %cusan_tag1847 = and i64 %cusan_tagPart1846, 63
  %cusan_alignMask1848 = shl i64 8, %cusan_tag1847
  %cusan_alignMask1849 = sub i64 %cusan_alignMask1848, 1
  %cusan_alignMask1850 = xor i64 %cusan_alignMask1849, -1
  %cusan_alignedPtrInt1851 = and i64 %cusan_rawPtrInt1835, %cusan_alignMask1850
  %cusan_alignedPtr1852 = inttoptr i64 %cusan_alignedPtrInt1851 to ptr
  %cusan_exactSize1853 = load i64, ptr %cusan_alignedPtr1852, align 8
  %cusan_bound1854 = add i64 %cusan_rawPtrInt1835, 4
  %cusan_sizeBound1855 = add i64 %cusan_alignedPtrInt1851, %cusan_exactSize1853
  %cusan_isInvalid1856 = icmp ugt i64 %cusan_bound1854, %cusan_sizeBound1855
  %cusan_accessOff1857 = sub i64 %cusan_rawPtrInt1835, %cusan_alignedPtrInt1851
  %cusan_isInvalidLeft1858 = icmp slt i64 %cusan_accessOff1857, 8
  %cusan_isInvalid1859 = or i1 %cusan_isInvalid1856, %cusan_isInvalidLeft1858
  %cusan_isInvalidFinal1860 = or i1 %cusan_isInvalid1859, %cusan_isInvalidPtr1834
  %cusan_isInvalidOrEpoch1861 = or i1 %cusan_isInvalidFinal1860, %cusan_isEpochInvalidOrPtr1845
  br i1 %cusan_isInvalidOrEpoch1861, label %cusan_warn1862, label %mem.cont1863, !prof !19

mem.cont1863:                                     ; preds = %cusan_warn1862, %mem.cont1832
  %67 = load i32, ptr %cusan_rawPtr1836, align 4, !tbaa !50, !cusan_instrumented !14
  %68 = getelementptr inbounds nuw i8, ptr %19, i64 8
  %cusan_lowerV1864 = ptrtoint ptr %68 to i64
  %69 = add i64 %cusan_lowerV1864, 8
  %cusan_isInvalidRight1865 = icmp ugt i64 %69, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff1866 = sub i64 %cusan_lowerV1864, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft1867 = icmp slt i64 %cusan_accessOff1866, 0
  %cusan_isInvalid1868 = or i1 %cusan_isInvalidRight1865, %cusan_isInvalidLeft1867
  br i1 %cusan_isInvalid1868, label %cusan_warn1869, label %mem.cont1870, !prof !19

mem.cont1870:                                     ; preds = %cusan_warn1869, %mem.cont1863
  %70 = load ptr, ptr %68, align 8, !tbaa !56
  %71 = getelementptr inbounds i32, ptr %70, i64 %65
  %cusan_origPtrInt314 = ptrtoint ptr %70 to i64
  %cusan_gepPtrInt315 = ptrtoint ptr %71 to i64
  %cusan_isLocalShifted316 = lshr i64 %cusan_origPtrInt314, 48
  %cusan_isLocal317 = and i64 %cusan_isLocalShifted316, 1
  %cusan_dynOff318 = mul i64 %cusan_isLocal317, 8
  %cusan_dynOff319 = add i64 %cusan_dynOff318, 41
  %cusan_tagPart320 = lshr i64 %cusan_origPtrInt314, %cusan_dynOff319
  %cusan_tag321 = and i64 %cusan_tagPart320, 63
  %cusan_shiftBaseSize322 = add i64 %cusan_tag321, 3
  %cusan_leastBits323 = xor i64 %cusan_origPtrInt314, %cusan_gepPtrInt315
  %cusan_isInvalid324 = lshr i64 %cusan_leastBits323, %cusan_shiftBaseSize322
  %cusan_isInvalidCmp325 = icmp ugt i64 %cusan_isInvalid324, 0
  %cusan_isInvalidZExt326 = zext i1 %cusan_isInvalidCmp325 to i64
  %cusan_isInvalidShifted327 = shl i64 %cusan_isInvalidZExt326, 63
  %cusan_newGEPInt328 = or i64 %cusan_gepPtrInt315, %cusan_isInvalidShifted327
  %cusan_newGEP329 = inttoptr i64 %cusan_newGEPInt328 to ptr
  %cusan_ptrInt1871 = ptrtoint ptr %cusan_newGEP329 to i64
  %cusan_isInvalidPtr1872 = icmp uge i64 %cusan_ptrInt1871, -9223372036854775808
  %cusan_rawPtrInt1873 = and i64 %cusan_ptrInt1871, -1152640029630136321
  %cusan_rawPtr1874 = inttoptr i64 %cusan_rawPtrInt1873 to ptr
  %cusan_isLocalShifted1875 = lshr i64 %cusan_ptrInt1871, 48
  %cusan_isLocal1876 = and i64 %cusan_isLocalShifted1875, 1
  %cusan_dynOff1877 = mul i64 %cusan_isLocal1876, 8
  %cusan_dynOff1878 = add i64 %cusan_dynOff1877, 41
  %cusan_ptrEpoch1879 = lshr i64 %cusan_ptrInt1871, 54
  %cusan_ptrEpochCast1880 = trunc i64 %cusan_ptrEpoch1879 to i8
  %cusan_isEpochInvalid1881 = icmp ugt i8 %cusan_ptrEpochCast1880, %cusan_epochRem
  %cusan_isLocali11882 = trunc i64 %cusan_isLocal1876 to i1
  %cusan_isEpochInvalidOrPtr1883 = and i1 %cusan_isEpochInvalid1881, %cusan_isLocali11882
  %cusan_tagPart1884 = lshr i64 %cusan_ptrInt1871, %cusan_dynOff1878
  %cusan_tag1885 = and i64 %cusan_tagPart1884, 63
  %cusan_alignMask1886 = shl i64 8, %cusan_tag1885
  %cusan_alignMask1887 = sub i64 %cusan_alignMask1886, 1
  %cusan_alignMask1888 = xor i64 %cusan_alignMask1887, -1
  %cusan_alignedPtrInt1889 = and i64 %cusan_rawPtrInt1873, %cusan_alignMask1888
  %cusan_alignedPtr1890 = inttoptr i64 %cusan_alignedPtrInt1889 to ptr
  %cusan_exactSize1891 = load i64, ptr %cusan_alignedPtr1890, align 8
  %cusan_bound1892 = add i64 %cusan_rawPtrInt1873, 4
  %cusan_sizeBound1893 = add i64 %cusan_alignedPtrInt1889, %cusan_exactSize1891
  %cusan_isInvalid1894 = icmp ugt i64 %cusan_bound1892, %cusan_sizeBound1893
  %cusan_accessOff1895 = sub i64 %cusan_rawPtrInt1873, %cusan_alignedPtrInt1889
  %cusan_isInvalidLeft1896 = icmp slt i64 %cusan_accessOff1895, 8
  %cusan_isInvalid1897 = or i1 %cusan_isInvalid1894, %cusan_isInvalidLeft1896
  %cusan_isInvalidFinal1898 = or i1 %cusan_isInvalid1897, %cusan_isInvalidPtr1872
  %cusan_isInvalidOrEpoch1899 = or i1 %cusan_isInvalidFinal1898, %cusan_isEpochInvalidOrPtr1883
  br i1 %cusan_isInvalidOrEpoch1899, label %cusan_warn1900, label %mem.cont1901, !prof !19

mem.cont1901:                                     ; preds = %cusan_warn1900, %mem.cont1870
  %72 = load i32, ptr %cusan_rawPtr1874, align 4, !tbaa !50, !cusan_instrumented !14
  %73 = add i32 %72, -26, !dbg !65
  %cusan_isInvalidRight1902 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 20) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft1903 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 20) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid1904 = or i1 %cusan_isInvalidRight1902, %cusan_isInvalidLeft1903
  br i1 %cusan_isInvalid1904, label %cusan_warn1905, label %mem.cont1906, !prof !19

mem.cont1906:                                     ; preds = %cusan_warn1905, %mem.cont1901
  %74 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 20), align 4, !tbaa !68
  %75 = add i32 %67, -27, !dbg !65
  %cusan_isInvalidRight1907 = icmp ugt i64 add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 8), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 16)
  %cusan_isInvalidLeft1908 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64)), 0
  %cusan_isInvalid1909 = or i1 %cusan_isInvalidRight1907, %cusan_isInvalidLeft1908
  br i1 %cusan_isInvalid1909, label %cusan_warn1910, label %mem.cont1911, !prof !19

mem.cont1911:                                     ; preds = %cusan_warn1910, %mem.cont1906
  %76 = load ptr, ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr), align 8, !tbaa !69
  br label %77, !dbg !65

77:                                               ; preds = %mem.cont1973, %mem.cont1911
  %78 = phi i32 [ %14, %mem.cont1911 ], [ %99, %mem.cont1973 ]
  %79 = add nuw nsw i32 %78, 1, !dbg !70
  %80 = sdiv i32 %79, %59, !dbg !67
  %81 = mul i32 %80, %59, !dbg !71
  %82 = sub i32 %79, %81, !dbg !71
  %83 = icmp eq i32 %79, %81, !dbg !72
  %84 = select i1 %83, i32 %59, i32 %82, !dbg !72
  %85 = sext i1 %83 to i32, !dbg !72
  %86 = add nsw i32 %80, %85, !dbg !72
  %87 = add nsw i32 %84, -1, !dbg !73
  %88 = add i32 %73, %86
  %89 = mul nsw i32 %88, %74, !dbg !74
  %90 = add i32 %75, %84
  %91 = add nsw i32 %90, %89, !dbg !75
  %92 = sext i32 %91 to i64, !dbg !76
  %93 = getelementptr inbounds float, ptr %76, i64 %92, !dbg !76
  %cusan_origPtrInt330 = ptrtoint ptr %76 to i64, !dbg !76
  %cusan_gepPtrInt331 = ptrtoint ptr %93 to i64, !dbg !76
  %cusan_isLocalShifted332 = lshr i64 %cusan_origPtrInt330, 48, !dbg !76
  %cusan_isLocal333 = and i64 %cusan_isLocalShifted332, 1, !dbg !76
  %cusan_dynOff334 = mul i64 %cusan_isLocal333, 8, !dbg !76
  %cusan_dynOff335 = add i64 %cusan_dynOff334, 41, !dbg !76
  %cusan_tagPart336 = lshr i64 %cusan_origPtrInt330, %cusan_dynOff335, !dbg !76
  %cusan_tag337 = and i64 %cusan_tagPart336, 63, !dbg !76
  %cusan_shiftBaseSize338 = add i64 %cusan_tag337, 3, !dbg !76
  %cusan_leastBits339 = xor i64 %cusan_origPtrInt330, %cusan_gepPtrInt331, !dbg !76
  %cusan_isInvalid340 = lshr i64 %cusan_leastBits339, %cusan_shiftBaseSize338, !dbg !76
  %cusan_isInvalidCmp341 = icmp ugt i64 %cusan_isInvalid340, 0, !dbg !76
  %cusan_isInvalidZExt342 = zext i1 %cusan_isInvalidCmp341 to i64, !dbg !76
  %cusan_isInvalidShifted343 = shl i64 %cusan_isInvalidZExt342, 63, !dbg !76
  %cusan_newGEPInt344 = or i64 %cusan_gepPtrInt331, %cusan_isInvalidShifted343, !dbg !76
  %cusan_newGEP345 = inttoptr i64 %cusan_newGEPInt344 to ptr, !dbg !76
  %cusan_ptrInt1912 = ptrtoint ptr %cusan_newGEP345 to i64, !dbg !76
  %cusan_isInvalidPtr1913 = icmp uge i64 %cusan_ptrInt1912, -9223372036854775808, !dbg !76
  %cusan_rawPtrInt1914 = and i64 %cusan_ptrInt1912, -1152640029630136321, !dbg !76
  %cusan_rawPtr1915 = inttoptr i64 %cusan_rawPtrInt1914 to ptr, !dbg !76
  %cusan_isLocalShifted1916 = lshr i64 %cusan_ptrInt1912, 48, !dbg !76
  %cusan_isLocal1917 = and i64 %cusan_isLocalShifted1916, 1, !dbg !76
  %cusan_dynOff1918 = mul i64 %cusan_isLocal1917, 8, !dbg !76
  %cusan_dynOff1919 = add i64 %cusan_dynOff1918, 41, !dbg !76
  %cusan_ptrEpoch1920 = lshr i64 %cusan_ptrInt1912, 54, !dbg !76
  %cusan_ptrEpochCast1921 = trunc i64 %cusan_ptrEpoch1920 to i8, !dbg !76
  %cusan_isEpochInvalid1922 = icmp ugt i8 %cusan_ptrEpochCast1921, %cusan_epochRem, !dbg !76
  %cusan_isLocali11923 = trunc i64 %cusan_isLocal1917 to i1, !dbg !76
  %cusan_isEpochInvalidOrPtr1924 = and i1 %cusan_isEpochInvalid1922, %cusan_isLocali11923, !dbg !76
  %cusan_tagPart1925 = lshr i64 %cusan_ptrInt1912, %cusan_dynOff1919, !dbg !76
  %cusan_tag1926 = and i64 %cusan_tagPart1925, 63, !dbg !76
  %cusan_alignMask1927 = shl i64 8, %cusan_tag1926, !dbg !76
  %cusan_alignMask1928 = sub i64 %cusan_alignMask1927, 1, !dbg !76
  %cusan_alignMask1929 = xor i64 %cusan_alignMask1928, -1, !dbg !76
  %cusan_alignedPtrInt1930 = and i64 %cusan_rawPtrInt1914, %cusan_alignMask1929, !dbg !76
  %cusan_alignedPtr1931 = inttoptr i64 %cusan_alignedPtrInt1930 to ptr, !dbg !76
  %cusan_exactSize1932 = load i64, ptr %cusan_alignedPtr1931, align 8, !dbg !76
  %cusan_bound1933 = add i64 %cusan_rawPtrInt1914, 4, !dbg !76
  %cusan_sizeBound1934 = add i64 %cusan_alignedPtrInt1930, %cusan_exactSize1932, !dbg !76
  %cusan_isInvalid1935 = icmp ugt i64 %cusan_bound1933, %cusan_sizeBound1934, !dbg !76
  %cusan_accessOff1936 = sub i64 %cusan_rawPtrInt1914, %cusan_alignedPtrInt1930, !dbg !76
  %cusan_isInvalidLeft1937 = icmp slt i64 %cusan_accessOff1936, 8, !dbg !76
  %cusan_isInvalid1938 = or i1 %cusan_isInvalid1935, %cusan_isInvalidLeft1937, !dbg !76
  %cusan_isInvalidFinal1939 = or i1 %cusan_isInvalid1938, %cusan_isInvalidPtr1913, !dbg !76
  %cusan_isInvalidOrEpoch1940 = or i1 %cusan_isInvalidFinal1939, %cusan_isEpochInvalidOrPtr1924, !dbg !76
  br i1 %cusan_isInvalidOrEpoch1940, label %cusan_warn1941, label %mem.cont1942, !dbg !76, !prof !19

mem.cont1942:                                     ; preds = %cusan_warn1941, %77
  %94 = load float, ptr %cusan_rawPtr1915, align 4, !dbg !76, !tbaa !77, !cusan_instrumented !14
  %95 = mul nsw i32 %86, %59, !dbg !78
  %96 = add nsw i32 %87, %95, !dbg !79
  %97 = sext i32 %96 to i64, !dbg !80
  %98 = getelementptr inbounds float, ptr %27, i64 %97, !dbg !80
  %cusan_origPtrInt346 = ptrtoint ptr %27 to i64, !dbg !81
  %cusan_gepPtrInt347 = ptrtoint ptr %98 to i64, !dbg !81
  %cusan_isLocalShifted348 = lshr i64 %cusan_origPtrInt346, 48, !dbg !81
  %cusan_isLocal349 = and i64 %cusan_isLocalShifted348, 1, !dbg !81
  %cusan_dynOff350 = mul i64 %cusan_isLocal349, 8, !dbg !81
  %cusan_dynOff351 = add i64 %cusan_dynOff350, 41, !dbg !81
  %cusan_tagPart352 = lshr i64 %cusan_origPtrInt346, %cusan_dynOff351, !dbg !81
  %cusan_tag353 = and i64 %cusan_tagPart352, 63, !dbg !81
  %cusan_shiftBaseSize354 = add i64 %cusan_tag353, 3, !dbg !81
  %cusan_leastBits355 = xor i64 %cusan_origPtrInt346, %cusan_gepPtrInt347, !dbg !81
  %cusan_isInvalid356 = lshr i64 %cusan_leastBits355, %cusan_shiftBaseSize354, !dbg !81
  %cusan_isInvalidCmp357 = icmp ugt i64 %cusan_isInvalid356, 0, !dbg !81
  %cusan_isInvalidZExt358 = zext i1 %cusan_isInvalidCmp357 to i64, !dbg !81
  %cusan_isInvalidShifted359 = shl i64 %cusan_isInvalidZExt358, 63, !dbg !81
  %cusan_newGEPInt360 = or i64 %cusan_gepPtrInt347, %cusan_isInvalidShifted359, !dbg !81
  %cusan_newGEP361 = inttoptr i64 %cusan_newGEPInt360 to ptr, !dbg !81
  %cusan_ptrInt1943 = ptrtoint ptr %cusan_newGEP361 to i64, !dbg !81
  %cusan_isInvalidPtr1944 = icmp uge i64 %cusan_ptrInt1943, -9223372036854775808, !dbg !81
  %cusan_rawPtrInt1945 = and i64 %cusan_ptrInt1943, -1152640029630136321, !dbg !81
  %cusan_rawPtr1946 = inttoptr i64 %cusan_rawPtrInt1945 to ptr, !dbg !81
  %cusan_isLocalShifted1947 = lshr i64 %cusan_ptrInt1943, 48, !dbg !81
  %cusan_isLocal1948 = and i64 %cusan_isLocalShifted1947, 1, !dbg !81
  %cusan_dynOff1949 = mul i64 %cusan_isLocal1948, 8, !dbg !81
  %cusan_dynOff1950 = add i64 %cusan_dynOff1949, 41, !dbg !81
  %cusan_ptrEpoch1951 = lshr i64 %cusan_ptrInt1943, 54, !dbg !81
  %cusan_ptrEpochCast1952 = trunc i64 %cusan_ptrEpoch1951 to i8, !dbg !81
  %cusan_isEpochInvalid1953 = icmp ugt i8 %cusan_ptrEpochCast1952, %cusan_epochRem, !dbg !81
  %cusan_isLocali11954 = trunc i64 %cusan_isLocal1948 to i1, !dbg !81
  %cusan_isEpochInvalidOrPtr1955 = and i1 %cusan_isEpochInvalid1953, %cusan_isLocali11954, !dbg !81
  %cusan_tagPart1956 = lshr i64 %cusan_ptrInt1943, %cusan_dynOff1950, !dbg !81
  %cusan_tag1957 = and i64 %cusan_tagPart1956, 63, !dbg !81
  %cusan_alignMask1958 = shl i64 8, %cusan_tag1957, !dbg !81
  %cusan_alignMask1959 = sub i64 %cusan_alignMask1958, 1, !dbg !81
  %cusan_alignMask1960 = xor i64 %cusan_alignMask1959, -1, !dbg !81
  %cusan_alignedPtrInt1961 = and i64 %cusan_rawPtrInt1945, %cusan_alignMask1960, !dbg !81
  %cusan_alignedPtr1962 = inttoptr i64 %cusan_alignedPtrInt1961 to ptr, !dbg !81
  %cusan_exactSize1963 = load i64, ptr %cusan_alignedPtr1962, align 8, !dbg !81
  %cusan_bound1964 = add i64 %cusan_rawPtrInt1945, 4, !dbg !81
  %cusan_sizeBound1965 = add i64 %cusan_alignedPtrInt1961, %cusan_exactSize1963, !dbg !81
  %cusan_isInvalid1966 = icmp ugt i64 %cusan_bound1964, %cusan_sizeBound1965, !dbg !81
  %cusan_accessOff1967 = sub i64 %cusan_rawPtrInt1945, %cusan_alignedPtrInt1961, !dbg !81
  %cusan_isInvalidLeft1968 = icmp slt i64 %cusan_accessOff1967, 8, !dbg !81
  %cusan_isInvalid1969 = or i1 %cusan_isInvalid1966, %cusan_isInvalidLeft1968, !dbg !81
  %cusan_isInvalidFinal1970 = or i1 %cusan_isInvalid1969, %cusan_isInvalidPtr1944, !dbg !81
  %cusan_isInvalidOrEpoch1971 = or i1 %cusan_isInvalidFinal1970, %cusan_isEpochInvalidOrPtr1955, !dbg !81
  br i1 %cusan_isInvalidOrEpoch1971, label %cusan_warn1972, label %mem.cont1973, !dbg !81, !prof !19

mem.cont1973:                                     ; preds = %cusan_warn1972, %mem.cont1942
  store float %94, ptr %cusan_rawPtr1946, align 4, !dbg !81, !tbaa !77, !cusan_instrumented !14
  %99 = add nuw nsw i32 %78, 256, !dbg !82
  %100 = icmp slt i32 %99, %55, !dbg !64
  br i1 %100, label %77, label %.loopexit138.loopexit, !dbg !65, !llvm.loop !83

.loopexit138.loopexit:                            ; preds = %mem.cont1973
  br label %.loopexit138, !dbg !86

.loopexit138:                                     ; preds = %.loopexit138.loopexit, %mem.cont1813, %mem.cont1647
  %101 = phi ptr [ undef, %mem.cont1647 ], [ %cusan_newGEP, %mem.cont1813 ], [ %cusan_newGEP, %.loopexit138.loopexit ]
  br i1 %16, label %1425, label %102, !dbg !86

102:                                              ; preds = %.loopexit138
  %103 = zext nneg i32 %13 to i64, !dbg !87
  %104 = getelementptr inbounds nuw [51 x %struct.params_unique], ptr addrspacecast (ptr addrspace(4) @d_unique to ptr), i64 0, i64 %103, !dbg !87
  %cusan_lowerV1974 = ptrtoint ptr %104 to i64, !dbg !88
  %105 = add i64 %cusan_lowerV1974, 8, !dbg !88
  %cusan_isInvalidRight1975 = icmp ugt i64 %105, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !88
  %cusan_accessOff1976 = sub i64 %cusan_lowerV1974, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !88
  %cusan_isInvalidLeft1977 = icmp slt i64 %cusan_accessOff1976, 0, !dbg !88
  %cusan_isInvalid1978 = or i1 %cusan_isInvalidRight1975, %cusan_isInvalidLeft1977, !dbg !88
  br i1 %cusan_isInvalid1978, label %cusan_warn1979, label %mem.cont1980, !dbg !88, !prof !19

mem.cont1980:                                     ; preds = %cusan_warn1979, %102
  %106 = load ptr, ptr %104, align 8, !dbg !88, !tbaa !48
  %107 = getelementptr inbounds nuw i8, ptr %104, i64 40, !dbg !89
  %cusan_lowerV1981 = ptrtoint ptr %107 to i64, !dbg !89
  %108 = add i64 %cusan_lowerV1981, 4, !dbg !89
  %cusan_isInvalidRight1982 = icmp ugt i64 %108, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !89
  %cusan_accessOff1983 = sub i64 %cusan_lowerV1981, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !89
  %cusan_isInvalidLeft1984 = icmp slt i64 %cusan_accessOff1983, 0, !dbg !89
  %cusan_isInvalid1985 = or i1 %cusan_isInvalidRight1982, %cusan_isInvalidLeft1984, !dbg !89
  br i1 %cusan_isInvalid1985, label %cusan_warn1986, label %mem.cont1987, !dbg !89, !prof !19

mem.cont1987:                                     ; preds = %cusan_warn1986, %mem.cont1980
  %109 = load i32, ptr %107, align 8, !dbg !89, !tbaa !41
  %110 = sext i32 %109 to i64, !dbg !87
  %111 = getelementptr inbounds i32, ptr %106, i64 %110, !dbg !87
  %cusan_origPtrInt362 = ptrtoint ptr %106 to i64, !dbg !90
  %cusan_gepPtrInt363 = ptrtoint ptr %111 to i64, !dbg !90
  %cusan_isLocalShifted364 = lshr i64 %cusan_origPtrInt362, 48, !dbg !90
  %cusan_isLocal365 = and i64 %cusan_isLocalShifted364, 1, !dbg !90
  %cusan_dynOff366 = mul i64 %cusan_isLocal365, 8, !dbg !90
  %cusan_dynOff367 = add i64 %cusan_dynOff366, 41, !dbg !90
  %cusan_tagPart368 = lshr i64 %cusan_origPtrInt362, %cusan_dynOff367, !dbg !90
  %cusan_tag369 = and i64 %cusan_tagPart368, 63, !dbg !90
  %cusan_shiftBaseSize370 = add i64 %cusan_tag369, 3, !dbg !90
  %cusan_leastBits371 = xor i64 %cusan_origPtrInt362, %cusan_gepPtrInt363, !dbg !90
  %cusan_isInvalid372 = lshr i64 %cusan_leastBits371, %cusan_shiftBaseSize370, !dbg !90
  %cusan_isInvalidCmp373 = icmp ugt i64 %cusan_isInvalid372, 0, !dbg !90
  %cusan_isInvalidZExt374 = zext i1 %cusan_isInvalidCmp373 to i64, !dbg !90
  %cusan_isInvalidShifted375 = shl i64 %cusan_isInvalidZExt374, 63, !dbg !90
  %cusan_newGEPInt376 = or i64 %cusan_gepPtrInt363, %cusan_isInvalidShifted375, !dbg !90
  %cusan_newGEP377 = inttoptr i64 %cusan_newGEPInt376 to ptr, !dbg !90
  %cusan_isInvalidRight1988 = icmp ugt i64 add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520), !dbg !90
  %cusan_isInvalidLeft1989 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0, !dbg !90
  %cusan_isInvalid1990 = or i1 %cusan_isInvalidRight1988, %cusan_isInvalidLeft1989, !dbg !90
  br i1 %cusan_isInvalid1990, label %cusan_warn1991, label %mem.cont1992, !dbg !90, !prof !19

mem.cont1992:                                     ; preds = %cusan_warn1991, %mem.cont1987
  %112 = load i32, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), align 8, !dbg !90, !tbaa !91
  %113 = getelementptr inbounds nuw i8, ptr %104, i64 8, !dbg !92
  %cusan_lowerV1993 = ptrtoint ptr %113 to i64, !dbg !92
  %114 = add i64 %cusan_lowerV1993, 8, !dbg !92
  %cusan_isInvalidRight1994 = icmp ugt i64 %114, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !92
  %cusan_accessOff1995 = sub i64 %cusan_lowerV1993, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !92
  %cusan_isInvalidLeft1996 = icmp slt i64 %cusan_accessOff1995, 0, !dbg !92
  %cusan_isInvalid1997 = or i1 %cusan_isInvalidRight1994, %cusan_isInvalidLeft1996, !dbg !92
  br i1 %cusan_isInvalid1997, label %cusan_warn1998, label %mem.cont1999, !dbg !92, !prof !19

mem.cont1999:                                     ; preds = %cusan_warn1998, %mem.cont1992
  %115 = load ptr, ptr %113, align 8, !dbg !92, !tbaa !56
  %116 = getelementptr inbounds i32, ptr %115, i64 %110, !dbg !93
  %cusan_origPtrInt378 = ptrtoint ptr %115 to i64
  %cusan_gepPtrInt379 = ptrtoint ptr %116 to i64
  %cusan_isLocalShifted380 = lshr i64 %cusan_origPtrInt378, 48
  %cusan_isLocal381 = and i64 %cusan_isLocalShifted380, 1
  %cusan_dynOff382 = mul i64 %cusan_isLocal381, 8
  %cusan_dynOff383 = add i64 %cusan_dynOff382, 41
  %cusan_tagPart384 = lshr i64 %cusan_origPtrInt378, %cusan_dynOff383
  %cusan_tag385 = and i64 %cusan_tagPart384, 63
  %cusan_shiftBaseSize386 = add i64 %cusan_tag385, 3
  %cusan_leastBits387 = xor i64 %cusan_origPtrInt378, %cusan_gepPtrInt379
  %cusan_isInvalid388 = lshr i64 %cusan_leastBits387, %cusan_shiftBaseSize386
  %cusan_isInvalidCmp389 = icmp ugt i64 %cusan_isInvalid388, 0
  %cusan_isInvalidZExt390 = zext i1 %cusan_isInvalidCmp389 to i64
  %cusan_isInvalidShifted391 = shl i64 %cusan_isInvalidZExt390, 63
  %cusan_newGEPInt392 = or i64 %cusan_gepPtrInt379, %cusan_isInvalidShifted391
  %cusan_newGEP393 = inttoptr i64 %cusan_newGEPInt392 to ptr
  %cusan_isInvalidRight2000 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 228) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2001 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 228) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2002 = or i1 %cusan_isInvalidRight2000, %cusan_isInvalidLeft2001
  br i1 %cusan_isInvalid2002, label %cusan_warn2003, label %mem.cont2004, !prof !19

mem.cont2004:                                     ; preds = %cusan_warn2003, %mem.cont1999
  %117 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 228), align 4, !tbaa !94
  %118 = icmp slt i32 %14, %117, !dbg !95
  br i1 %118, label %119, label %.loopexit137, !dbg !96

119:                                              ; preds = %mem.cont2004
  %cusan_ptrInt2005 = ptrtoint ptr %116 to i64, !dbg !93
  %cusan_isInvalidPtr2006 = icmp uge i64 %cusan_ptrInt2005, -9223372036854775808, !dbg !93
  %cusan_rawPtrInt2007 = and i64 %cusan_ptrInt2005, -1152640029630136321, !dbg !93
  %cusan_rawPtr2008 = inttoptr i64 %cusan_rawPtrInt2007 to ptr, !dbg !93
  %cusan_isLocalShifted2009 = lshr i64 %cusan_ptrInt2005, 48, !dbg !93
  %cusan_isLocal2010 = and i64 %cusan_isLocalShifted2009, 1, !dbg !93
  %cusan_dynOff2011 = mul i64 %cusan_isLocal2010, 8, !dbg !93
  %cusan_dynOff2012 = add i64 %cusan_dynOff2011, 41, !dbg !93
  %cusan_ptrEpoch2013 = lshr i64 %cusan_ptrInt2005, 54, !dbg !93
  %cusan_ptrEpochCast2014 = trunc i64 %cusan_ptrEpoch2013 to i8, !dbg !93
  %cusan_isEpochInvalid2015 = icmp ugt i8 %cusan_ptrEpochCast2014, %cusan_epochRem, !dbg !93
  %cusan_isLocali12016 = trunc i64 %cusan_isLocal2010 to i1, !dbg !93
  %cusan_isEpochInvalidOrPtr2017 = and i1 %cusan_isEpochInvalid2015, %cusan_isLocali12016, !dbg !93
  %cusan_tagPart2018 = lshr i64 %cusan_ptrInt2005, %cusan_dynOff2012, !dbg !93
  %cusan_tag2019 = and i64 %cusan_tagPart2018, 63, !dbg !93
  %cusan_alignMask2020 = shl i64 8, %cusan_tag2019, !dbg !93
  %cusan_alignMask2021 = sub i64 %cusan_alignMask2020, 1, !dbg !93
  %cusan_alignMask2022 = xor i64 %cusan_alignMask2021, -1, !dbg !93
  %cusan_alignedPtrInt2023 = and i64 %cusan_rawPtrInt2007, %cusan_alignMask2022, !dbg !93
  %cusan_alignedPtr2024 = inttoptr i64 %cusan_alignedPtrInt2023 to ptr, !dbg !93
  %cusan_exactSize2025 = load i64, ptr %cusan_alignedPtr2024, align 8, !dbg !93
  %cusan_bound2026 = add i64 %cusan_rawPtrInt2007, 4, !dbg !93
  %cusan_sizeBound2027 = add i64 %cusan_alignedPtrInt2023, %cusan_exactSize2025, !dbg !93
  %cusan_isInvalid2028 = icmp ugt i64 %cusan_bound2026, %cusan_sizeBound2027, !dbg !93
  %cusan_accessOff2029 = sub i64 %cusan_rawPtrInt2007, %cusan_alignedPtrInt2023, !dbg !93
  %cusan_isInvalidLeft2030 = icmp slt i64 %cusan_accessOff2029, 8, !dbg !93
  %cusan_isInvalid2031 = or i1 %cusan_isInvalid2028, %cusan_isInvalidLeft2030, !dbg !93
  %cusan_isInvalidFinal2032 = or i1 %cusan_isInvalid2031, %cusan_isInvalidPtr2006, !dbg !93
  %cusan_isInvalidOrEpoch2033 = or i1 %cusan_isInvalidFinal2032, %cusan_isEpochInvalidOrPtr2017, !dbg !93
  br i1 %cusan_isInvalidOrEpoch2033, label %cusan_warn2034, label %mem.cont2035, !dbg !93, !prof !19

mem.cont2035:                                     ; preds = %cusan_warn2034, %119
  %120 = load i32, ptr %cusan_rawPtr2008, align 4, !dbg !93, !tbaa !50, !cusan_instrumented !14
  %cusan_ptrInt2036 = ptrtoint ptr %111 to i64, !dbg !87
  %cusan_isInvalidPtr2037 = icmp uge i64 %cusan_ptrInt2036, -9223372036854775808, !dbg !87
  %cusan_rawPtrInt2038 = and i64 %cusan_ptrInt2036, -1152640029630136321, !dbg !87
  %cusan_rawPtr2039 = inttoptr i64 %cusan_rawPtrInt2038 to ptr, !dbg !87
  %cusan_isLocalShifted2040 = lshr i64 %cusan_ptrInt2036, 48, !dbg !87
  %cusan_isLocal2041 = and i64 %cusan_isLocalShifted2040, 1, !dbg !87
  %cusan_dynOff2042 = mul i64 %cusan_isLocal2041, 8, !dbg !87
  %cusan_dynOff2043 = add i64 %cusan_dynOff2042, 41, !dbg !87
  %cusan_ptrEpoch2044 = lshr i64 %cusan_ptrInt2036, 54, !dbg !87
  %cusan_ptrEpochCast2045 = trunc i64 %cusan_ptrEpoch2044 to i8, !dbg !87
  %cusan_isEpochInvalid2046 = icmp ugt i8 %cusan_ptrEpochCast2045, %cusan_epochRem, !dbg !87
  %cusan_isLocali12047 = trunc i64 %cusan_isLocal2041 to i1, !dbg !87
  %cusan_isEpochInvalidOrPtr2048 = and i1 %cusan_isEpochInvalid2046, %cusan_isLocali12047, !dbg !87
  %cusan_tagPart2049 = lshr i64 %cusan_ptrInt2036, %cusan_dynOff2043, !dbg !87
  %cusan_tag2050 = and i64 %cusan_tagPart2049, 63, !dbg !87
  %cusan_alignMask2051 = shl i64 8, %cusan_tag2050, !dbg !87
  %cusan_alignMask2052 = sub i64 %cusan_alignMask2051, 1, !dbg !87
  %cusan_alignMask2053 = xor i64 %cusan_alignMask2052, -1, !dbg !87
  %cusan_alignedPtrInt2054 = and i64 %cusan_rawPtrInt2038, %cusan_alignMask2053, !dbg !87
  %cusan_alignedPtr2055 = inttoptr i64 %cusan_alignedPtrInt2054 to ptr, !dbg !87
  %cusan_exactSize2056 = load i64, ptr %cusan_alignedPtr2055, align 8, !dbg !87
  %cusan_bound2057 = add i64 %cusan_rawPtrInt2038, 4, !dbg !87
  %cusan_sizeBound2058 = add i64 %cusan_alignedPtrInt2054, %cusan_exactSize2056, !dbg !87
  %cusan_isInvalid2059 = icmp ugt i64 %cusan_bound2057, %cusan_sizeBound2058, !dbg !87
  %cusan_accessOff2060 = sub i64 %cusan_rawPtrInt2038, %cusan_alignedPtrInt2054, !dbg !87
  %cusan_isInvalidLeft2061 = icmp slt i64 %cusan_accessOff2060, 8, !dbg !87
  %cusan_isInvalid2062 = or i1 %cusan_isInvalid2059, %cusan_isInvalidLeft2061, !dbg !87
  %cusan_isInvalidFinal2063 = or i1 %cusan_isInvalid2062, %cusan_isInvalidPtr2037, !dbg !87
  %cusan_isInvalidOrEpoch2064 = or i1 %cusan_isInvalidFinal2063, %cusan_isEpochInvalidOrPtr2048, !dbg !87
  br i1 %cusan_isInvalidOrEpoch2064, label %cusan_warn2065, label %mem.cont2066, !dbg !87, !prof !19

mem.cont2066:                                     ; preds = %cusan_warn2065, %mem.cont2035
  %121 = load i32, ptr %cusan_rawPtr2039, align 4, !dbg !87, !tbaa !50, !cusan_instrumented !14
  %cusan_isInvalidRight2067 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 220) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2068 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 220) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2069 = or i1 %cusan_isInvalidRight2067, %cusan_isInvalidLeft2068
  br i1 %cusan_isInvalid2069, label %cusan_warn2070, label %mem.cont2071, !prof !19

mem.cont2071:                                     ; preds = %cusan_warn2070, %mem.cont2066
  %122 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 220), align 4, !tbaa !97
  %123 = freeze i32 %122, !dbg !98
  %124 = xor i32 %112, -1
  %125 = add i32 %120, %124
  %cusan_isInvalidRight2072 = icmp ugt i64 add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 8), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 16)
  %cusan_isInvalidLeft2073 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64)), 0
  %cusan_isInvalid2074 = or i1 %cusan_isInvalidRight2072, %cusan_isInvalidLeft2073
  br i1 %cusan_isInvalid2074, label %cusan_warn2075, label %mem.cont2076, !prof !19

mem.cont2076:                                     ; preds = %cusan_warn2075, %mem.cont2071
  %126 = load ptr, ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr), align 8, !tbaa !69
  %cusan_isInvalidRight2077 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 20) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2078 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 20) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2079 = or i1 %cusan_isInvalidRight2077, %cusan_isInvalidLeft2078
  br i1 %cusan_isInvalid2079, label %cusan_warn2080, label %mem.cont2081, !prof !19

mem.cont2081:                                     ; preds = %cusan_warn2080, %mem.cont2076
  %127 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 20), align 4, !tbaa !68
  %128 = getelementptr inbounds nuw i8, ptr %104, i64 48
  %cusan_lowerV2082 = ptrtoint ptr %128 to i64
  %129 = add i64 %cusan_lowerV2082, 8
  %cusan_isInvalidRight2083 = icmp ugt i64 %129, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2084 = sub i64 %cusan_lowerV2082, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2085 = icmp slt i64 %cusan_accessOff2084, 0
  %cusan_isInvalid2086 = or i1 %cusan_isInvalidRight2083, %cusan_isInvalidLeft2085
  br i1 %cusan_isInvalid2086, label %cusan_warn2087, label %mem.cont2088, !prof !19

mem.cont2088:                                     ; preds = %cusan_warn2087, %mem.cont2081
  %130 = load ptr, ptr %128, align 8, !tbaa !99
  %reass.sub = sub i32 %121, %112
  %131 = add i32 %reass.sub, -2
  br label %132, !dbg !96

132:                                              ; preds = %mem.cont2150, %mem.cont2088
  %133 = phi i32 [ %14, %mem.cont2088 ], [ %151, %mem.cont2150 ]
  %134 = add nuw nsw i32 %133, 1, !dbg !100
  %135 = sdiv i32 %134, %123, !dbg !98
  %136 = mul i32 %135, %123, !dbg !101
  %137 = sub i32 %134, %136, !dbg !101
  %138 = icmp eq i32 %134, %136, !dbg !102
  %139 = select i1 %138, i32 %123, i32 %137, !dbg !102
  %140 = sext i1 %138 to i32, !dbg !102
  %141 = add i32 %125, %135, !dbg !103
  %142 = add i32 %141, %140, !dbg !104
  %143 = mul nsw i32 %142, %127, !dbg !105
  %144 = add i32 %131, %139, !dbg !106
  %145 = add nsw i32 %144, %143, !dbg !107
  %146 = sext i32 %145 to i64, !dbg !108
  %147 = getelementptr inbounds float, ptr %126, i64 %146, !dbg !108
  %cusan_origPtrInt394 = ptrtoint ptr %126 to i64, !dbg !108
  %cusan_gepPtrInt395 = ptrtoint ptr %147 to i64, !dbg !108
  %cusan_isLocalShifted396 = lshr i64 %cusan_origPtrInt394, 48, !dbg !108
  %cusan_isLocal397 = and i64 %cusan_isLocalShifted396, 1, !dbg !108
  %cusan_dynOff398 = mul i64 %cusan_isLocal397, 8, !dbg !108
  %cusan_dynOff399 = add i64 %cusan_dynOff398, 41, !dbg !108
  %cusan_tagPart400 = lshr i64 %cusan_origPtrInt394, %cusan_dynOff399, !dbg !108
  %cusan_tag401 = and i64 %cusan_tagPart400, 63, !dbg !108
  %cusan_shiftBaseSize402 = add i64 %cusan_tag401, 3, !dbg !108
  %cusan_leastBits403 = xor i64 %cusan_origPtrInt394, %cusan_gepPtrInt395, !dbg !108
  %cusan_isInvalid404 = lshr i64 %cusan_leastBits403, %cusan_shiftBaseSize402, !dbg !108
  %cusan_isInvalidCmp405 = icmp ugt i64 %cusan_isInvalid404, 0, !dbg !108
  %cusan_isInvalidZExt406 = zext i1 %cusan_isInvalidCmp405 to i64, !dbg !108
  %cusan_isInvalidShifted407 = shl i64 %cusan_isInvalidZExt406, 63, !dbg !108
  %cusan_newGEPInt408 = or i64 %cusan_gepPtrInt395, %cusan_isInvalidShifted407, !dbg !108
  %cusan_newGEP409 = inttoptr i64 %cusan_newGEPInt408 to ptr, !dbg !108
  %cusan_ptrInt2089 = ptrtoint ptr %cusan_newGEP409 to i64, !dbg !108
  %cusan_isInvalidPtr2090 = icmp uge i64 %cusan_ptrInt2089, -9223372036854775808, !dbg !108
  %cusan_rawPtrInt2091 = and i64 %cusan_ptrInt2089, -1152640029630136321, !dbg !108
  %cusan_rawPtr2092 = inttoptr i64 %cusan_rawPtrInt2091 to ptr, !dbg !108
  %cusan_isLocalShifted2093 = lshr i64 %cusan_ptrInt2089, 48, !dbg !108
  %cusan_isLocal2094 = and i64 %cusan_isLocalShifted2093, 1, !dbg !108
  %cusan_dynOff2095 = mul i64 %cusan_isLocal2094, 8, !dbg !108
  %cusan_dynOff2096 = add i64 %cusan_dynOff2095, 41, !dbg !108
  %cusan_ptrEpoch2097 = lshr i64 %cusan_ptrInt2089, 54, !dbg !108
  %cusan_ptrEpochCast2098 = trunc i64 %cusan_ptrEpoch2097 to i8, !dbg !108
  %cusan_isEpochInvalid2099 = icmp ugt i8 %cusan_ptrEpochCast2098, %cusan_epochRem, !dbg !108
  %cusan_isLocali12100 = trunc i64 %cusan_isLocal2094 to i1, !dbg !108
  %cusan_isEpochInvalidOrPtr2101 = and i1 %cusan_isEpochInvalid2099, %cusan_isLocali12100, !dbg !108
  %cusan_tagPart2102 = lshr i64 %cusan_ptrInt2089, %cusan_dynOff2096, !dbg !108
  %cusan_tag2103 = and i64 %cusan_tagPart2102, 63, !dbg !108
  %cusan_alignMask2104 = shl i64 8, %cusan_tag2103, !dbg !108
  %cusan_alignMask2105 = sub i64 %cusan_alignMask2104, 1, !dbg !108
  %cusan_alignMask2106 = xor i64 %cusan_alignMask2105, -1, !dbg !108
  %cusan_alignedPtrInt2107 = and i64 %cusan_rawPtrInt2091, %cusan_alignMask2106, !dbg !108
  %cusan_alignedPtr2108 = inttoptr i64 %cusan_alignedPtrInt2107 to ptr, !dbg !108
  %cusan_exactSize2109 = load i64, ptr %cusan_alignedPtr2108, align 8, !dbg !108
  %cusan_bound2110 = add i64 %cusan_rawPtrInt2091, 4, !dbg !108
  %cusan_sizeBound2111 = add i64 %cusan_alignedPtrInt2107, %cusan_exactSize2109, !dbg !108
  %cusan_isInvalid2112 = icmp ugt i64 %cusan_bound2110, %cusan_sizeBound2111, !dbg !108
  %cusan_accessOff2113 = sub i64 %cusan_rawPtrInt2091, %cusan_alignedPtrInt2107, !dbg !108
  %cusan_isInvalidLeft2114 = icmp slt i64 %cusan_accessOff2113, 8, !dbg !108
  %cusan_isInvalid2115 = or i1 %cusan_isInvalid2112, %cusan_isInvalidLeft2114, !dbg !108
  %cusan_isInvalidFinal2116 = or i1 %cusan_isInvalid2115, %cusan_isInvalidPtr2090, !dbg !108
  %cusan_isInvalidOrEpoch2117 = or i1 %cusan_isInvalidFinal2116, %cusan_isEpochInvalidOrPtr2101, !dbg !108
  br i1 %cusan_isInvalidOrEpoch2117, label %cusan_warn2118, label %mem.cont2119, !dbg !108, !prof !19

mem.cont2119:                                     ; preds = %cusan_warn2118, %132
  %148 = load float, ptr %cusan_rawPtr2092, align 4, !dbg !108, !tbaa !77, !cusan_instrumented !14
  %149 = zext nneg i32 %133 to i64, !dbg !109
  %150 = getelementptr inbounds nuw float, ptr %130, i64 %149, !dbg !109
  %cusan_origPtrInt410 = ptrtoint ptr %130 to i64, !dbg !110
  %cusan_gepPtrInt411 = ptrtoint ptr %150 to i64, !dbg !110
  %cusan_isLocalShifted412 = lshr i64 %cusan_origPtrInt410, 48, !dbg !110
  %cusan_isLocal413 = and i64 %cusan_isLocalShifted412, 1, !dbg !110
  %cusan_dynOff414 = mul i64 %cusan_isLocal413, 8, !dbg !110
  %cusan_dynOff415 = add i64 %cusan_dynOff414, 41, !dbg !110
  %cusan_tagPart416 = lshr i64 %cusan_origPtrInt410, %cusan_dynOff415, !dbg !110
  %cusan_tag417 = and i64 %cusan_tagPart416, 63, !dbg !110
  %cusan_shiftBaseSize418 = add i64 %cusan_tag417, 3, !dbg !110
  %cusan_leastBits419 = xor i64 %cusan_origPtrInt410, %cusan_gepPtrInt411, !dbg !110
  %cusan_isInvalid420 = lshr i64 %cusan_leastBits419, %cusan_shiftBaseSize418, !dbg !110
  %cusan_isInvalidCmp421 = icmp ugt i64 %cusan_isInvalid420, 0, !dbg !110
  %cusan_isInvalidZExt422 = zext i1 %cusan_isInvalidCmp421 to i64, !dbg !110
  %cusan_isInvalidShifted423 = shl i64 %cusan_isInvalidZExt422, 63, !dbg !110
  %cusan_newGEPInt424 = or i64 %cusan_gepPtrInt411, %cusan_isInvalidShifted423, !dbg !110
  %cusan_newGEP425 = inttoptr i64 %cusan_newGEPInt424 to ptr, !dbg !110
  %cusan_ptrInt2120 = ptrtoint ptr %cusan_newGEP425 to i64, !dbg !110
  %cusan_isInvalidPtr2121 = icmp uge i64 %cusan_ptrInt2120, -9223372036854775808, !dbg !110
  %cusan_rawPtrInt2122 = and i64 %cusan_ptrInt2120, -1152640029630136321, !dbg !110
  %cusan_rawPtr2123 = inttoptr i64 %cusan_rawPtrInt2122 to ptr, !dbg !110
  %cusan_isLocalShifted2124 = lshr i64 %cusan_ptrInt2120, 48, !dbg !110
  %cusan_isLocal2125 = and i64 %cusan_isLocalShifted2124, 1, !dbg !110
  %cusan_dynOff2126 = mul i64 %cusan_isLocal2125, 8, !dbg !110
  %cusan_dynOff2127 = add i64 %cusan_dynOff2126, 41, !dbg !110
  %cusan_ptrEpoch2128 = lshr i64 %cusan_ptrInt2120, 54, !dbg !110
  %cusan_ptrEpochCast2129 = trunc i64 %cusan_ptrEpoch2128 to i8, !dbg !110
  %cusan_isEpochInvalid2130 = icmp ugt i8 %cusan_ptrEpochCast2129, %cusan_epochRem, !dbg !110
  %cusan_isLocali12131 = trunc i64 %cusan_isLocal2125 to i1, !dbg !110
  %cusan_isEpochInvalidOrPtr2132 = and i1 %cusan_isEpochInvalid2130, %cusan_isLocali12131, !dbg !110
  %cusan_tagPart2133 = lshr i64 %cusan_ptrInt2120, %cusan_dynOff2127, !dbg !110
  %cusan_tag2134 = and i64 %cusan_tagPart2133, 63, !dbg !110
  %cusan_alignMask2135 = shl i64 8, %cusan_tag2134, !dbg !110
  %cusan_alignMask2136 = sub i64 %cusan_alignMask2135, 1, !dbg !110
  %cusan_alignMask2137 = xor i64 %cusan_alignMask2136, -1, !dbg !110
  %cusan_alignedPtrInt2138 = and i64 %cusan_rawPtrInt2122, %cusan_alignMask2137, !dbg !110
  %cusan_alignedPtr2139 = inttoptr i64 %cusan_alignedPtrInt2138 to ptr, !dbg !110
  %cusan_exactSize2140 = load i64, ptr %cusan_alignedPtr2139, align 8, !dbg !110
  %cusan_bound2141 = add i64 %cusan_rawPtrInt2122, 4, !dbg !110
  %cusan_sizeBound2142 = add i64 %cusan_alignedPtrInt2138, %cusan_exactSize2140, !dbg !110
  %cusan_isInvalid2143 = icmp ugt i64 %cusan_bound2141, %cusan_sizeBound2142, !dbg !110
  %cusan_accessOff2144 = sub i64 %cusan_rawPtrInt2122, %cusan_alignedPtrInt2138, !dbg !110
  %cusan_isInvalidLeft2145 = icmp slt i64 %cusan_accessOff2144, 8, !dbg !110
  %cusan_isInvalid2146 = or i1 %cusan_isInvalid2143, %cusan_isInvalidLeft2145, !dbg !110
  %cusan_isInvalidFinal2147 = or i1 %cusan_isInvalid2146, %cusan_isInvalidPtr2121, !dbg !110
  %cusan_isInvalidOrEpoch2148 = or i1 %cusan_isInvalidFinal2147, %cusan_isEpochInvalidOrPtr2132, !dbg !110
  br i1 %cusan_isInvalidOrEpoch2148, label %cusan_warn2149, label %mem.cont2150, !dbg !110, !prof !19

mem.cont2150:                                     ; preds = %cusan_warn2149, %mem.cont2119
  store float %148, ptr %cusan_rawPtr2123, align 4, !dbg !110, !tbaa !77, !cusan_instrumented !14
  %151 = add nuw nsw i32 %133, 256, !dbg !111
  %152 = icmp slt i32 %151, %117, !dbg !95
  br i1 %152, label %132, label %.loopexit137.loopexit, !dbg !96, !llvm.loop !112

.loopexit137.loopexit:                            ; preds = %mem.cont2150
  br label %.loopexit137, !dbg !114

.loopexit137:                                     ; preds = %.loopexit137.loopexit, %mem.cont2004
  tail call void @llvm.nvvm.barrier0(), !dbg !114
  %153 = getelementptr inbounds nuw i8, ptr %104, i64 32, !dbg !115
  %cusan_lowerV2151 = ptrtoint ptr %153 to i64, !dbg !115
  %154 = add i64 %cusan_lowerV2151, 8, !dbg !115
  %cusan_isInvalidRight2152 = icmp ugt i64 %154, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !115
  %cusan_accessOff2153 = sub i64 %cusan_lowerV2151, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !115
  %cusan_isInvalidLeft2154 = icmp slt i64 %cusan_accessOff2153, 0, !dbg !115
  %cusan_isInvalid2155 = or i1 %cusan_isInvalidRight2152, %cusan_isInvalidLeft2154, !dbg !115
  br i1 %cusan_isInvalid2155, label %cusan_warn2156, label %mem.cont2157, !dbg !115, !prof !19

mem.cont2157:                                     ; preds = %cusan_warn2156, %.loopexit137
  %155 = load ptr, ptr %153, align 8, !dbg !115, !tbaa !34
  %156 = getelementptr inbounds nuw i8, ptr %104, i64 44, !dbg !116
  %cusan_lowerV2158 = ptrtoint ptr %156 to i64, !dbg !116
  %157 = add i64 %cusan_lowerV2158, 4, !dbg !116
  %cusan_isInvalidRight2159 = icmp ugt i64 %157, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !116
  %cusan_accessOff2160 = sub i64 %cusan_lowerV2158, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !116
  %cusan_isInvalidLeft2161 = icmp slt i64 %cusan_accessOff2160, 0, !dbg !116
  %cusan_isInvalid2162 = or i1 %cusan_isInvalidRight2159, %cusan_isInvalidLeft2161, !dbg !116
  br i1 %cusan_isInvalid2162, label %cusan_warn2163, label %mem.cont2164, !dbg !116, !prof !19

mem.cont2164:                                     ; preds = %cusan_warn2163, %mem.cont2157
  %158 = load i32, ptr %156, align 4, !dbg !116, !tbaa !38
  %159 = sext i32 %158 to i64, !dbg !117
  %160 = getelementptr inbounds float, ptr %155, i64 %159, !dbg !117
  %cusan_origPtrInt426 = ptrtoint ptr %155 to i64
  %cusan_gepPtrInt427 = ptrtoint ptr %160 to i64
  %cusan_isLocalShifted428 = lshr i64 %cusan_origPtrInt426, 48
  %cusan_isLocal429 = and i64 %cusan_isLocalShifted428, 1
  %cusan_dynOff430 = mul i64 %cusan_isLocal429, 8
  %cusan_dynOff431 = add i64 %cusan_dynOff430, 41
  %cusan_tagPart432 = lshr i64 %cusan_origPtrInt426, %cusan_dynOff431
  %cusan_tag433 = and i64 %cusan_tagPart432, 63
  %cusan_shiftBaseSize434 = add i64 %cusan_tag433, 3
  %cusan_leastBits435 = xor i64 %cusan_origPtrInt426, %cusan_gepPtrInt427
  %cusan_isInvalid436 = lshr i64 %cusan_leastBits435, %cusan_shiftBaseSize434
  %cusan_isInvalidCmp437 = icmp ugt i64 %cusan_isInvalid436, 0
  %cusan_isInvalidZExt438 = zext i1 %cusan_isInvalidCmp437 to i64
  %cusan_isInvalidShifted439 = shl i64 %cusan_isInvalidZExt438, 63
  %cusan_newGEPInt440 = or i64 %cusan_gepPtrInt427, %cusan_isInvalidShifted439
  %cusan_newGEP441 = inttoptr i64 %cusan_newGEPInt440 to ptr
  %cusan_isInvalidRight2165 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 212) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2166 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 212) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2167 = or i1 %cusan_isInvalidRight2165, %cusan_isInvalidLeft2166
  br i1 %cusan_isInvalid2167, label %cusan_warn2168, label %mem.cont2169, !prof !19

mem.cont2169:                                     ; preds = %cusan_warn2168, %mem.cont2164
  %161 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 212), align 4, !tbaa !63
  %162 = icmp slt i32 %14, %161, !dbg !118
  br i1 %162, label %163, label %.loopexit136, !dbg !119

163:                                              ; preds = %mem.cont2169
  %cusan_isInvalidRight2170 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2171 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2172 = or i1 %cusan_isInvalidRight2170, %cusan_isInvalidLeft2171
  br i1 %cusan_isInvalid2172, label %cusan_warn2173, label %mem.cont2174, !prof !19

mem.cont2174:                                     ; preds = %cusan_warn2173, %163
  %164 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204), align 4, !tbaa !66
  %165 = freeze i32 %164, !dbg !120
  br label %166, !dbg !119

166:                                              ; preds = %mem.cont2212, %mem.cont2174
  %167 = phi i32 [ %14, %mem.cont2174 ], [ %186, %mem.cont2212 ]
  %168 = add nuw nsw i32 %167, 1, !dbg !121
  %169 = sdiv i32 %168, %165, !dbg !120
  %170 = mul i32 %169, %165, !dbg !122
  %.neg76 = xor i32 %167, -1, !dbg !122
  %171 = icmp eq i32 %168, %170, !dbg !123
  %172 = sext i1 %171 to i32, !dbg !123
  %173 = add nsw i32 %169, %172, !dbg !123
  %.neg = add i32 %165, %.neg76, !dbg !122
  %174 = add i32 %.neg, %170, !dbg !124
  %175 = select i1 %171, i32 0, i32 %174, !dbg !123
  %176 = xor i32 %173, -1, !dbg !125
  %177 = add i32 %165, %176, !dbg !125
  %178 = mul nsw i32 %177, %165, !dbg !126
  %179 = add nsw i32 %178, %175, !dbg !127
  %180 = sext i32 %179 to i64, !dbg !128
  %181 = getelementptr inbounds float, ptr %160, i64 %180, !dbg !128
  %cusan_origPtrInt442 = ptrtoint ptr %160 to i64, !dbg !128
  %cusan_gepPtrInt443 = ptrtoint ptr %181 to i64, !dbg !128
  %cusan_isLocalShifted444 = lshr i64 %cusan_origPtrInt442, 48, !dbg !128
  %cusan_isLocal445 = and i64 %cusan_isLocalShifted444, 1, !dbg !128
  %cusan_dynOff446 = mul i64 %cusan_isLocal445, 8, !dbg !128
  %cusan_dynOff447 = add i64 %cusan_dynOff446, 41, !dbg !128
  %cusan_tagPart448 = lshr i64 %cusan_origPtrInt442, %cusan_dynOff447, !dbg !128
  %cusan_tag449 = and i64 %cusan_tagPart448, 63, !dbg !128
  %cusan_shiftBaseSize450 = add i64 %cusan_tag449, 3, !dbg !128
  %cusan_leastBits451 = xor i64 %cusan_origPtrInt442, %cusan_gepPtrInt443, !dbg !128
  %cusan_isInvalid452 = lshr i64 %cusan_leastBits451, %cusan_shiftBaseSize450, !dbg !128
  %cusan_isInvalidCmp453 = icmp ugt i64 %cusan_isInvalid452, 0, !dbg !128
  %cusan_isInvalidZExt454 = zext i1 %cusan_isInvalidCmp453 to i64, !dbg !128
  %cusan_isInvalidShifted455 = shl i64 %cusan_isInvalidZExt454, 63, !dbg !128
  %cusan_newGEPInt456 = or i64 %cusan_gepPtrInt443, %cusan_isInvalidShifted455, !dbg !128
  %cusan_newGEP457 = inttoptr i64 %cusan_newGEPInt456 to ptr, !dbg !128
  %cusan_ptrInt2175 = ptrtoint ptr %cusan_newGEP457 to i64, !dbg !128
  %cusan_isInvalidPtr2176 = icmp uge i64 %cusan_ptrInt2175, -9223372036854775808, !dbg !128
  %cusan_rawPtrInt2177 = and i64 %cusan_ptrInt2175, -1152640029630136321, !dbg !128
  %cusan_rawPtr2178 = inttoptr i64 %cusan_rawPtrInt2177 to ptr, !dbg !128
  %cusan_isLocalShifted2179 = lshr i64 %cusan_ptrInt2175, 48, !dbg !128
  %cusan_isLocal2180 = and i64 %cusan_isLocalShifted2179, 1, !dbg !128
  %cusan_dynOff2181 = mul i64 %cusan_isLocal2180, 8, !dbg !128
  %cusan_dynOff2182 = add i64 %cusan_dynOff2181, 41, !dbg !128
  %cusan_ptrEpoch2183 = lshr i64 %cusan_ptrInt2175, 54, !dbg !128
  %cusan_ptrEpochCast2184 = trunc i64 %cusan_ptrEpoch2183 to i8, !dbg !128
  %cusan_isEpochInvalid2185 = icmp ugt i8 %cusan_ptrEpochCast2184, %cusan_epochRem, !dbg !128
  %cusan_isLocali12186 = trunc i64 %cusan_isLocal2180 to i1, !dbg !128
  %cusan_isEpochInvalidOrPtr2187 = and i1 %cusan_isEpochInvalid2185, %cusan_isLocali12186, !dbg !128
  %cusan_tagPart2188 = lshr i64 %cusan_ptrInt2175, %cusan_dynOff2182, !dbg !128
  %cusan_tag2189 = and i64 %cusan_tagPart2188, 63, !dbg !128
  %cusan_alignMask2190 = shl i64 8, %cusan_tag2189, !dbg !128
  %cusan_alignMask2191 = sub i64 %cusan_alignMask2190, 1, !dbg !128
  %cusan_alignMask2192 = xor i64 %cusan_alignMask2191, -1, !dbg !128
  %cusan_alignedPtrInt2193 = and i64 %cusan_rawPtrInt2177, %cusan_alignMask2192, !dbg !128
  %cusan_alignedPtr2194 = inttoptr i64 %cusan_alignedPtrInt2193 to ptr, !dbg !128
  %cusan_exactSize2195 = load i64, ptr %cusan_alignedPtr2194, align 8, !dbg !128
  %cusan_bound2196 = add i64 %cusan_rawPtrInt2177, 4, !dbg !128
  %cusan_sizeBound2197 = add i64 %cusan_alignedPtrInt2193, %cusan_exactSize2195, !dbg !128
  %cusan_isInvalid2198 = icmp ugt i64 %cusan_bound2196, %cusan_sizeBound2197, !dbg !128
  %cusan_accessOff2199 = sub i64 %cusan_rawPtrInt2177, %cusan_alignedPtrInt2193, !dbg !128
  %cusan_isInvalidLeft2200 = icmp slt i64 %cusan_accessOff2199, 8, !dbg !128
  %cusan_isInvalid2201 = or i1 %cusan_isInvalid2198, %cusan_isInvalidLeft2200, !dbg !128
  %cusan_isInvalidFinal2202 = or i1 %cusan_isInvalid2201, %cusan_isInvalidPtr2176, !dbg !128
  %cusan_isInvalidOrEpoch2203 = or i1 %cusan_isInvalidFinal2202, %cusan_isEpochInvalidOrPtr2187, !dbg !128
  br i1 %cusan_isInvalidOrEpoch2203, label %cusan_warn2204, label %mem.cont2205, !dbg !128, !prof !19

mem.cont2205:                                     ; preds = %cusan_warn2204, %166
  %182 = load float, ptr %cusan_rawPtr2178, align 4, !dbg !128, !tbaa !77, !cusan_instrumented !14
  %183 = zext nneg i32 %167 to i64, !dbg !129
  %184 = getelementptr inbounds nuw [2601 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE13d_in_mod_temp to ptr), i64 0, i64 %183, !dbg !129
  %cusan_lowerV2206 = ptrtoint ptr %184 to i64, !dbg !130
  %185 = add i64 %cusan_lowerV2206, 4, !dbg !130
  %cusan_isInvalidRight2207 = icmp ugt i64 %185, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE13d_in_mod_temp to ptr) to i64), i64 10404), !dbg !130
  %cusan_accessOff2208 = sub i64 %cusan_lowerV2206, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE13d_in_mod_temp to ptr) to i64), !dbg !130
  %cusan_isInvalidLeft2209 = icmp slt i64 %cusan_accessOff2208, 0, !dbg !130
  %cusan_isInvalid2210 = or i1 %cusan_isInvalidRight2207, %cusan_isInvalidLeft2209, !dbg !130
  br i1 %cusan_isInvalid2210, label %cusan_warn2211, label %mem.cont2212, !dbg !130, !prof !19

mem.cont2212:                                     ; preds = %cusan_warn2211, %mem.cont2205
  store float %182, ptr %184, align 4, !dbg !130, !tbaa !77
  %186 = add nuw nsw i32 %167, 256, !dbg !131
  %187 = icmp slt i32 %186, %161, !dbg !118
  br i1 %187, label %166, label %.loopexit136.loopexit, !dbg !119, !llvm.loop !132

.loopexit136.loopexit:                            ; preds = %mem.cont2212
  br label %.loopexit136, !dbg !134

.loopexit136:                                     ; preds = %.loopexit136.loopexit, %mem.cont2169
  tail call void @llvm.nvvm.barrier0(), !dbg !134
  %cusan_isInvalidRight2213 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 244) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2214 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 244) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2215 = or i1 %cusan_isInvalidRight2213, %cusan_isInvalidLeft2214
  br i1 %cusan_isInvalid2215, label %cusan_warn2216, label %mem.cont2217, !prof !19

mem.cont2217:                                     ; preds = %cusan_warn2216, %.loopexit136
  %188 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 244), align 4, !tbaa !135
  %189 = icmp slt i32 %14, %188, !dbg !136
  br i1 %189, label %190, label %.loopexit135, !dbg !137

190:                                              ; preds = %mem.cont2217
  %cusan_isInvalidRight2218 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 236) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2219 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 236) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2220 = or i1 %cusan_isInvalidRight2218, %cusan_isInvalidLeft2219
  br i1 %cusan_isInvalid2220, label %cusan_warn2221, label %mem.cont2222, !prof !19

mem.cont2222:                                     ; preds = %cusan_warn2221, %190
  %191 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 236), align 4, !tbaa !138
  %192 = freeze i32 %191, !dbg !139
  %cusan_isInvalidRight2223 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 256) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2224 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 256) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2225 = or i1 %cusan_isInvalidRight2223, %cusan_isInvalidLeft2224
  br i1 %cusan_isInvalid2225, label %cusan_warn2226, label %mem.cont2227, !prof !19

mem.cont2227:                                     ; preds = %cusan_warn2226, %mem.cont2222
  %193 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 256), align 8, !tbaa !140
  %cusan_isInvalidRight2228 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 224) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2229 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 224) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2230 = or i1 %cusan_isInvalidRight2228, %cusan_isInvalidLeft2229
  br i1 %cusan_isInvalid2230, label %cusan_warn2231, label %mem.cont2232, !prof !19

mem.cont2232:                                     ; preds = %cusan_warn2231, %mem.cont2227
  %194 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 224), align 8, !tbaa !141
  %cusan_isInvalidRight2233 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 208) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2234 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 208) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2235 = or i1 %cusan_isInvalidRight2233, %cusan_isInvalidLeft2234
  br i1 %cusan_isInvalid2235, label %cusan_warn2236, label %mem.cont2237, !prof !19

mem.cont2237:                                     ; preds = %cusan_warn2236, %mem.cont2232
  %195 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 208), align 8, !tbaa !142
  %cusan_isInvalidRight2238 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 252) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2239 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 252) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2240 = or i1 %cusan_isInvalidRight2238, %cusan_isInvalidLeft2239
  br i1 %cusan_isInvalid2240, label %cusan_warn2241, label %mem.cont2242, !prof !19

mem.cont2242:                                     ; preds = %cusan_warn2241, %mem.cont2237
  %196 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 252), align 4, !tbaa !143
  %cusan_isInvalidRight2243 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 220) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2244 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 220) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2245 = or i1 %cusan_isInvalidRight2243, %cusan_isInvalidLeft2244
  br i1 %cusan_isInvalid2245, label %cusan_warn2246, label %mem.cont2247, !prof !19

mem.cont2247:                                     ; preds = %cusan_warn2246, %mem.cont2242
  %197 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 220), align 4, !tbaa !97
  %cusan_isInvalidRight2248 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2249 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2250 = or i1 %cusan_isInvalidRight2248, %cusan_isInvalidLeft2249
  br i1 %cusan_isInvalid2250, label %cusan_warn2251, label %mem.cont2252, !prof !19

mem.cont2252:                                     ; preds = %cusan_warn2251, %mem.cont2247
  %198 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204), align 4, !tbaa !66
  %199 = getelementptr inbounds nuw i8, ptr %104, i64 48
  %200 = getelementptr inbounds nuw i8, ptr %104, i64 56
  %cusan_lowerV2253 = ptrtoint ptr %200 to i64
  %201 = add i64 %cusan_lowerV2253, 8
  %cusan_isInvalidRight2254 = icmp ugt i64 %201, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2255 = sub i64 %cusan_lowerV2253, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2256 = icmp slt i64 %cusan_accessOff2255, 0
  %cusan_isInvalid2257 = or i1 %cusan_isInvalidRight2254, %cusan_isInvalidLeft2256
  br i1 %cusan_isInvalid2257, label %cusan_warn2258, label %mem.cont2259, !prof !19

mem.cont2259:                                     ; preds = %cusan_warn2258, %mem.cont2252
  %202 = load ptr, ptr %200, align 8, !tbaa !144
  br label %203, !dbg !137

203:                                              ; preds = %mem.cont2335, %mem.cont2259
  %204 = phi i32 [ %14, %mem.cont2259 ], [ %262, %mem.cont2335 ]
  %205 = add nuw nsw i32 %204, 1, !dbg !145
  %206 = sdiv i32 %205, %192, !dbg !139
  %207 = mul i32 %206, %192, !dbg !146
  %208 = sub i32 %205, %207, !dbg !146
  %209 = icmp ne i32 %205, %207, !dbg !147
  %210 = zext i1 %209 to i32, !dbg !147
  %211 = select i1 %209, i32 %208, i32 %192, !dbg !147
  %212 = add i32 %206, %193, !dbg !147
  %213 = add i32 %212, %210, !dbg !148
  %214 = icmp sgt i32 %194, %213, !dbg !149
  %reass.sub160 = sub i32 %213, %194, !dbg !149
  %215 = add i32 %reass.sub160, 1, !dbg !149
  %216 = select i1 %214, i32 1, i32 %215, !dbg !149
  %217 = tail call i32 @llvm.smin.i32(i32 %195, i32 %213), !dbg !150
  %218 = add nsw i32 %211, %196, !dbg !151
  %219 = add nsw i32 %218, 1, !dbg !152
  %220 = icmp sgt i32 %197, %218, !dbg !153
  %221 = sub nsw i32 %219, %197, !dbg !153
  %222 = select i1 %220, i32 1, i32 %221, !dbg !153
  %223 = tail call i32 @llvm.smin.i32(i32 %198, i32 %218), !dbg !154
  %224 = icmp sgt i32 %216, %217, !dbg !155
  br i1 %224, label %.loopexit134, label %225, !dbg !156

225:                                              ; preds = %203
  %226 = icmp sgt i32 %222, %223
  br label %227, !dbg !156

227:                                              ; preds = %.loopexit133, %225
  %228 = phi i32 [ %216, %225 ], [ %257, %.loopexit133 ]
  %229 = phi float [ 0.000000e+00, %225 ], [ %256, %.loopexit133 ]
  br i1 %226, label %.loopexit133, label %230, !dbg !157

230:                                              ; preds = %227
  %231 = add nsw i32 %228, -1
  %232 = mul nsw i32 %231, %198
  %233 = add i32 %232, -1
  %cusan_lowerV2260 = ptrtoint ptr %199 to i64
  %234 = add i64 %cusan_lowerV2260, 8
  %cusan_isInvalidRight2261 = icmp ugt i64 %234, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2262 = sub i64 %cusan_lowerV2260, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2263 = icmp slt i64 %cusan_accessOff2262, 0
  %cusan_isInvalid2264 = or i1 %cusan_isInvalidRight2261, %cusan_isInvalidLeft2263
  br i1 %cusan_isInvalid2264, label %cusan_warn2265, label %mem.cont2266, !prof !19

mem.cont2266:                                     ; preds = %cusan_warn2265, %230
  %235 = load ptr, ptr %199, align 8, !tbaa !99
  %236 = sub i32 %213, %228
  %237 = mul nsw i32 %236, %197
  %238 = add i32 %237, %219
  %239 = getelementptr i8, ptr %235, i64 -4, !dbg !157
  %cusan_origPtrInt458 = ptrtoint ptr %235 to i64, !dbg !157
  %cusan_gepPtrInt459 = ptrtoint ptr %239 to i64, !dbg !157
  %cusan_isLocalShifted460 = lshr i64 %cusan_origPtrInt458, 48, !dbg !157
  %cusan_isLocal461 = and i64 %cusan_isLocalShifted460, 1, !dbg !157
  %cusan_dynOff462 = mul i64 %cusan_isLocal461, 8, !dbg !157
  %cusan_dynOff463 = add i64 %cusan_dynOff462, 41, !dbg !157
  %cusan_tagPart464 = lshr i64 %cusan_origPtrInt458, %cusan_dynOff463, !dbg !157
  %cusan_tag465 = and i64 %cusan_tagPart464, 63, !dbg !157
  %cusan_shiftBaseSize466 = add i64 %cusan_tag465, 3, !dbg !157
  %cusan_leastBits467 = xor i64 %cusan_origPtrInt458, %cusan_gepPtrInt459, !dbg !157
  %cusan_isInvalid468 = lshr i64 %cusan_leastBits467, %cusan_shiftBaseSize466, !dbg !157
  %cusan_isInvalidCmp469 = icmp ugt i64 %cusan_isInvalid468, 0, !dbg !157
  %cusan_isInvalidZExt470 = zext i1 %cusan_isInvalidCmp469 to i64, !dbg !157
  %cusan_isInvalidShifted471 = shl i64 %cusan_isInvalidZExt470, 63, !dbg !157
  %cusan_newGEPInt472 = or i64 %cusan_gepPtrInt459, %cusan_isInvalidShifted471, !dbg !157
  %cusan_newGEP473 = inttoptr i64 %cusan_newGEPInt472 to ptr, !dbg !157
  br label %240, !dbg !157

240:                                              ; preds = %mem.cont2304, %mem.cont2266
  %241 = phi float [ %229, %mem.cont2266 ], [ %253, %mem.cont2304 ]
  %242 = phi i32 [ %222, %mem.cont2266 ], [ %254, %mem.cont2304 ]
  %243 = add i32 %233, %242, !dbg !158
  %244 = sext i32 %243 to i64, !dbg !159
  %245 = getelementptr inbounds [2601 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE13d_in_mod_temp to ptr), i64 0, i64 %244, !dbg !159
  %cusan_lowerV2267 = ptrtoint ptr %245 to i64, !dbg !159
  %246 = add i64 %cusan_lowerV2267, 4, !dbg !159
  %cusan_isInvalidRight2268 = icmp ugt i64 %246, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE13d_in_mod_temp to ptr) to i64), i64 10404), !dbg !159
  %cusan_accessOff2269 = sub i64 %cusan_lowerV2267, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE13d_in_mod_temp to ptr) to i64), !dbg !159
  %cusan_isInvalidLeft2270 = icmp slt i64 %cusan_accessOff2269, 0, !dbg !159
  %cusan_isInvalid2271 = or i1 %cusan_isInvalidRight2268, %cusan_isInvalidLeft2270, !dbg !159
  br i1 %cusan_isInvalid2271, label %cusan_warn2272, label %mem.cont2273, !dbg !159, !prof !19

mem.cont2273:                                     ; preds = %cusan_warn2272, %240
  %247 = load float, ptr %245, align 4, !dbg !159, !tbaa !77
  %248 = sub i32 %238, %242, !dbg !160
  %249 = sext i32 %248 to i64, !dbg !161
  %250 = getelementptr float, ptr %cusan_newGEP473, i64 %249, !dbg !161
  %cusan_origPtrInt474 = ptrtoint ptr %cusan_newGEP473 to i64, !dbg !161
  %cusan_gepPtrInt475 = ptrtoint ptr %250 to i64, !dbg !161
  %cusan_isLocalShifted476 = lshr i64 %cusan_origPtrInt474, 48, !dbg !161
  %cusan_isLocal477 = and i64 %cusan_isLocalShifted476, 1, !dbg !161
  %cusan_dynOff478 = mul i64 %cusan_isLocal477, 8, !dbg !161
  %cusan_dynOff479 = add i64 %cusan_dynOff478, 41, !dbg !161
  %cusan_tagPart480 = lshr i64 %cusan_origPtrInt474, %cusan_dynOff479, !dbg !161
  %cusan_tag481 = and i64 %cusan_tagPart480, 63, !dbg !161
  %cusan_shiftBaseSize482 = add i64 %cusan_tag481, 3, !dbg !161
  %cusan_leastBits483 = xor i64 %cusan_origPtrInt474, %cusan_gepPtrInt475, !dbg !161
  %cusan_isInvalid484 = lshr i64 %cusan_leastBits483, %cusan_shiftBaseSize482, !dbg !161
  %cusan_isInvalidCmp485 = icmp ugt i64 %cusan_isInvalid484, 0, !dbg !161
  %cusan_isInvalidZExt486 = zext i1 %cusan_isInvalidCmp485 to i64, !dbg !161
  %cusan_isInvalidShifted487 = shl i64 %cusan_isInvalidZExt486, 63, !dbg !161
  %cusan_newGEPInt488 = or i64 %cusan_gepPtrInt475, %cusan_isInvalidShifted487, !dbg !161
  %cusan_newGEP489 = inttoptr i64 %cusan_newGEPInt488 to ptr, !dbg !161
  %cusan_ptrInt2274 = ptrtoint ptr %cusan_newGEP489 to i64, !dbg !161
  %cusan_isInvalidPtr2275 = icmp uge i64 %cusan_ptrInt2274, -9223372036854775808, !dbg !161
  %cusan_rawPtrInt2276 = and i64 %cusan_ptrInt2274, -1152640029630136321, !dbg !161
  %cusan_rawPtr2277 = inttoptr i64 %cusan_rawPtrInt2276 to ptr, !dbg !161
  %cusan_isLocalShifted2278 = lshr i64 %cusan_ptrInt2274, 48, !dbg !161
  %cusan_isLocal2279 = and i64 %cusan_isLocalShifted2278, 1, !dbg !161
  %cusan_dynOff2280 = mul i64 %cusan_isLocal2279, 8, !dbg !161
  %cusan_dynOff2281 = add i64 %cusan_dynOff2280, 41, !dbg !161
  %cusan_ptrEpoch2282 = lshr i64 %cusan_ptrInt2274, 54, !dbg !161
  %cusan_ptrEpochCast2283 = trunc i64 %cusan_ptrEpoch2282 to i8, !dbg !161
  %cusan_isEpochInvalid2284 = icmp ugt i8 %cusan_ptrEpochCast2283, %cusan_epochRem, !dbg !161
  %cusan_isLocali12285 = trunc i64 %cusan_isLocal2279 to i1, !dbg !161
  %cusan_isEpochInvalidOrPtr2286 = and i1 %cusan_isEpochInvalid2284, %cusan_isLocali12285, !dbg !161
  %cusan_tagPart2287 = lshr i64 %cusan_ptrInt2274, %cusan_dynOff2281, !dbg !161
  %cusan_tag2288 = and i64 %cusan_tagPart2287, 63, !dbg !161
  %cusan_alignMask2289 = shl i64 8, %cusan_tag2288, !dbg !161
  %cusan_alignMask2290 = sub i64 %cusan_alignMask2289, 1, !dbg !161
  %cusan_alignMask2291 = xor i64 %cusan_alignMask2290, -1, !dbg !161
  %cusan_alignedPtrInt2292 = and i64 %cusan_rawPtrInt2276, %cusan_alignMask2291, !dbg !161
  %cusan_alignedPtr2293 = inttoptr i64 %cusan_alignedPtrInt2292 to ptr, !dbg !161
  %cusan_exactSize2294 = load i64, ptr %cusan_alignedPtr2293, align 8, !dbg !161
  %cusan_bound2295 = add i64 %cusan_rawPtrInt2276, 4, !dbg !161
  %cusan_sizeBound2296 = add i64 %cusan_alignedPtrInt2292, %cusan_exactSize2294, !dbg !161
  %cusan_isInvalid2297 = icmp ugt i64 %cusan_bound2295, %cusan_sizeBound2296, !dbg !161
  %cusan_accessOff2298 = sub i64 %cusan_rawPtrInt2276, %cusan_alignedPtrInt2292, !dbg !161
  %cusan_isInvalidLeft2299 = icmp slt i64 %cusan_accessOff2298, 8, !dbg !161
  %cusan_isInvalid2300 = or i1 %cusan_isInvalid2297, %cusan_isInvalidLeft2299, !dbg !161
  %cusan_isInvalidFinal2301 = or i1 %cusan_isInvalid2300, %cusan_isInvalidPtr2275, !dbg !161
  %cusan_isInvalidOrEpoch2302 = or i1 %cusan_isInvalidFinal2301, %cusan_isEpochInvalidOrPtr2286, !dbg !161
  br i1 %cusan_isInvalidOrEpoch2302, label %cusan_warn2303, label %mem.cont2304, !dbg !161, !prof !19

mem.cont2304:                                     ; preds = %cusan_warn2303, %mem.cont2273
  %251 = load float, ptr %cusan_rawPtr2277, align 4, !dbg !161, !tbaa !77, !cusan_instrumented !14
  %252 = fmul contract float %247, %251, !dbg !162
  %253 = fadd contract float %241, %252, !dbg !163
  %254 = add nsw i32 %242, 1, !dbg !164
  %255 = icmp slt i32 %242, %223, !dbg !165
  br i1 %255, label %240, label %.loopexit133.loopexit, !dbg !157, !llvm.loop !166

.loopexit133.loopexit:                            ; preds = %mem.cont2304
  br label %.loopexit133, !dbg !168

.loopexit133:                                     ; preds = %.loopexit133.loopexit, %227
  %256 = phi float [ %229, %227 ], [ %253, %.loopexit133.loopexit ], !dbg !73
  %257 = add nsw i32 %228, 1, !dbg !168
  %258 = icmp slt i32 %228, %217, !dbg !155
  br i1 %258, label %227, label %.loopexit134.loopexit, !dbg !156, !llvm.loop !169

.loopexit134.loopexit:                            ; preds = %.loopexit133
  br label %.loopexit134, !dbg !171

.loopexit134:                                     ; preds = %.loopexit134.loopexit, %203
  %259 = phi float [ 0.000000e+00, %203 ], [ %256, %.loopexit134.loopexit ], !dbg !172
  %260 = zext nneg i32 %204 to i64, !dbg !171
  %261 = getelementptr inbounds nuw float, ptr %202, i64 %260, !dbg !171
  %cusan_origPtrInt490 = ptrtoint ptr %202 to i64, !dbg !173
  %cusan_gepPtrInt491 = ptrtoint ptr %261 to i64, !dbg !173
  %cusan_isLocalShifted492 = lshr i64 %cusan_origPtrInt490, 48, !dbg !173
  %cusan_isLocal493 = and i64 %cusan_isLocalShifted492, 1, !dbg !173
  %cusan_dynOff494 = mul i64 %cusan_isLocal493, 8, !dbg !173
  %cusan_dynOff495 = add i64 %cusan_dynOff494, 41, !dbg !173
  %cusan_tagPart496 = lshr i64 %cusan_origPtrInt490, %cusan_dynOff495, !dbg !173
  %cusan_tag497 = and i64 %cusan_tagPart496, 63, !dbg !173
  %cusan_shiftBaseSize498 = add i64 %cusan_tag497, 3, !dbg !173
  %cusan_leastBits499 = xor i64 %cusan_origPtrInt490, %cusan_gepPtrInt491, !dbg !173
  %cusan_isInvalid500 = lshr i64 %cusan_leastBits499, %cusan_shiftBaseSize498, !dbg !173
  %cusan_isInvalidCmp501 = icmp ugt i64 %cusan_isInvalid500, 0, !dbg !173
  %cusan_isInvalidZExt502 = zext i1 %cusan_isInvalidCmp501 to i64, !dbg !173
  %cusan_isInvalidShifted503 = shl i64 %cusan_isInvalidZExt502, 63, !dbg !173
  %cusan_newGEPInt504 = or i64 %cusan_gepPtrInt491, %cusan_isInvalidShifted503, !dbg !173
  %cusan_newGEP505 = inttoptr i64 %cusan_newGEPInt504 to ptr, !dbg !173
  %cusan_ptrInt2305 = ptrtoint ptr %cusan_newGEP505 to i64, !dbg !173
  %cusan_isInvalidPtr2306 = icmp uge i64 %cusan_ptrInt2305, -9223372036854775808, !dbg !173
  %cusan_rawPtrInt2307 = and i64 %cusan_ptrInt2305, -1152640029630136321, !dbg !173
  %cusan_rawPtr2308 = inttoptr i64 %cusan_rawPtrInt2307 to ptr, !dbg !173
  %cusan_isLocalShifted2309 = lshr i64 %cusan_ptrInt2305, 48, !dbg !173
  %cusan_isLocal2310 = and i64 %cusan_isLocalShifted2309, 1, !dbg !173
  %cusan_dynOff2311 = mul i64 %cusan_isLocal2310, 8, !dbg !173
  %cusan_dynOff2312 = add i64 %cusan_dynOff2311, 41, !dbg !173
  %cusan_ptrEpoch2313 = lshr i64 %cusan_ptrInt2305, 54, !dbg !173
  %cusan_ptrEpochCast2314 = trunc i64 %cusan_ptrEpoch2313 to i8, !dbg !173
  %cusan_isEpochInvalid2315 = icmp ugt i8 %cusan_ptrEpochCast2314, %cusan_epochRem, !dbg !173
  %cusan_isLocali12316 = trunc i64 %cusan_isLocal2310 to i1, !dbg !173
  %cusan_isEpochInvalidOrPtr2317 = and i1 %cusan_isEpochInvalid2315, %cusan_isLocali12316, !dbg !173
  %cusan_tagPart2318 = lshr i64 %cusan_ptrInt2305, %cusan_dynOff2312, !dbg !173
  %cusan_tag2319 = and i64 %cusan_tagPart2318, 63, !dbg !173
  %cusan_alignMask2320 = shl i64 8, %cusan_tag2319, !dbg !173
  %cusan_alignMask2321 = sub i64 %cusan_alignMask2320, 1, !dbg !173
  %cusan_alignMask2322 = xor i64 %cusan_alignMask2321, -1, !dbg !173
  %cusan_alignedPtrInt2323 = and i64 %cusan_rawPtrInt2307, %cusan_alignMask2322, !dbg !173
  %cusan_alignedPtr2324 = inttoptr i64 %cusan_alignedPtrInt2323 to ptr, !dbg !173
  %cusan_exactSize2325 = load i64, ptr %cusan_alignedPtr2324, align 8, !dbg !173
  %cusan_bound2326 = add i64 %cusan_rawPtrInt2307, 4, !dbg !173
  %cusan_sizeBound2327 = add i64 %cusan_alignedPtrInt2323, %cusan_exactSize2325, !dbg !173
  %cusan_isInvalid2328 = icmp ugt i64 %cusan_bound2326, %cusan_sizeBound2327, !dbg !173
  %cusan_accessOff2329 = sub i64 %cusan_rawPtrInt2307, %cusan_alignedPtrInt2323, !dbg !173
  %cusan_isInvalidLeft2330 = icmp slt i64 %cusan_accessOff2329, 8, !dbg !173
  %cusan_isInvalid2331 = or i1 %cusan_isInvalid2328, %cusan_isInvalidLeft2330, !dbg !173
  %cusan_isInvalidFinal2332 = or i1 %cusan_isInvalid2331, %cusan_isInvalidPtr2306, !dbg !173
  %cusan_isInvalidOrEpoch2333 = or i1 %cusan_isInvalidFinal2332, %cusan_isEpochInvalidOrPtr2317, !dbg !173
  br i1 %cusan_isInvalidOrEpoch2333, label %cusan_warn2334, label %mem.cont2335, !dbg !173, !prof !19

mem.cont2335:                                     ; preds = %cusan_warn2334, %.loopexit134
  store float %259, ptr %cusan_rawPtr2308, align 4, !dbg !173, !tbaa !77, !cusan_instrumented !14
  %262 = add nuw nsw i32 %204, 256, !dbg !174
  %263 = icmp slt i32 %262, %188, !dbg !136
  br i1 %263, label %203, label %.loopexit135.loopexit, !dbg !137, !llvm.loop !175

.loopexit135.loopexit:                            ; preds = %mem.cont2335
  br label %.loopexit135, !dbg !177

.loopexit135:                                     ; preds = %.loopexit135.loopexit, %mem.cont2217
  tail call void @llvm.nvvm.barrier0(), !dbg !177
  %cusan_isInvalidRight2336 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 276) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2337 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 276) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2338 = or i1 %cusan_isInvalidRight2336, %cusan_isInvalidLeft2337
  br i1 %cusan_isInvalid2338, label %cusan_warn2339, label %mem.cont2340, !prof !19

mem.cont2340:                                     ; preds = %cusan_warn2339, %.loopexit135
  %264 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 276), align 4, !tbaa !178
  %265 = icmp slt i32 %14, %264, !dbg !179
  br i1 %265, label %266, label %.loopexit132, !dbg !180

266:                                              ; preds = %mem.cont2340
  %cusan_isInvalidRight2341 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2342 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2343 = or i1 %cusan_isInvalidRight2341, %cusan_isInvalidLeft2342
  br i1 %cusan_isInvalid2343, label %cusan_warn2344, label %mem.cont2345, !prof !19

mem.cont2345:                                     ; preds = %cusan_warn2344, %266
  %267 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268), align 4, !tbaa !181
  %268 = freeze i32 %267, !dbg !182
  %cusan_isInvalidRight2346 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 260) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2347 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 260) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2348 = or i1 %cusan_isInvalidRight2346, %cusan_isInvalidLeft2347
  br i1 %cusan_isInvalid2348, label %cusan_warn2349, label %mem.cont2350, !prof !19

mem.cont2350:                                     ; preds = %cusan_warn2349, %mem.cont2345
  %269 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 260), align 4, !tbaa !183
  %cusan_isInvalidRight2351 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 220) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2352 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 220) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2353 = or i1 %cusan_isInvalidRight2351, %cusan_isInvalidLeft2352
  br i1 %cusan_isInvalid2353, label %cusan_warn2354, label %mem.cont2355, !prof !19

mem.cont2355:                                     ; preds = %cusan_warn2354, %mem.cont2350
  %270 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 220), align 4
  %271 = add nsw i32 %270, %269
  %cusan_isInvalidRight2356 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 264) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2357 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 264) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2358 = or i1 %cusan_isInvalidRight2356, %cusan_isInvalidLeft2357
  br i1 %cusan_isInvalid2358, label %cusan_warn2359, label %mem.cont2360, !prof !19

mem.cont2360:                                     ; preds = %cusan_warn2359, %mem.cont2355
  %272 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 264), align 8
  %cusan_isInvalidRight2361 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 224) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2362 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 224) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2363 = or i1 %cusan_isInvalidRight2361, %cusan_isInvalidLeft2362
  br i1 %cusan_isInvalid2363, label %cusan_warn2364, label %mem.cont2365, !prof !19

mem.cont2365:                                     ; preds = %cusan_warn2364, %mem.cont2360
  %273 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 224), align 8
  %274 = add nsw i32 %273, %272
  %275 = xor i32 %269, -1
  %276 = getelementptr inbounds nuw i8, ptr %104, i64 48
  %277 = getelementptr inbounds nuw i8, ptr %104, i64 72
  %cusan_lowerV2366 = ptrtoint ptr %277 to i64
  %278 = add i64 %cusan_lowerV2366, 8
  %cusan_isInvalidRight2367 = icmp ugt i64 %278, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2368 = sub i64 %cusan_lowerV2366, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2369 = icmp slt i64 %cusan_accessOff2368, 0
  %cusan_isInvalid2370 = or i1 %cusan_isInvalidRight2367, %cusan_isInvalidLeft2369
  br i1 %cusan_isInvalid2370, label %cusan_warn2371, label %mem.cont2372, !prof !19

mem.cont2372:                                     ; preds = %cusan_warn2371, %mem.cont2365
  %279 = load ptr, ptr %277, align 8, !tbaa !184
  br label %280, !dbg !180

280:                                              ; preds = %mem.cont2441, %mem.cont2372
  %281 = phi i32 [ %14, %mem.cont2372 ], [ %311, %mem.cont2441 ]
  %282 = add nuw nsw i32 %281, 1, !dbg !185
  %283 = sdiv i32 %282, %268, !dbg !182
  %284 = mul i32 %283, %268, !dbg !186
  %285 = sub i32 %282, %284, !dbg !186
  %286 = icmp eq i32 %282, %284, !dbg !187
  %287 = select i1 %286, i32 %268, i32 %285, !dbg !187
  %288 = sext i1 %286 to i32, !dbg !187
  %289 = add nsw i32 %283, %288, !dbg !187
  %290 = icmp sgt i32 %287, %269, !dbg !188
  %291 = icmp sle i32 %287, %271
  %292 = select i1 %290, i1 %291, i1 false
  %293 = icmp sge i32 %289, %272
  %294 = select i1 %292, i1 %293, i1 false, !dbg !189
  %295 = icmp slt i32 %289, %274
  %296 = select i1 %294, i1 %295, i1 false, !dbg !189
  br i1 %296, label %297, label %307, !dbg !189

297:                                              ; preds = %280
  %298 = add i32 %287, %275, !dbg !190
  %299 = sub nsw i32 %289, %272, !dbg !191
  %cusan_lowerV2373 = ptrtoint ptr %276 to i64, !dbg !192
  %300 = add i64 %cusan_lowerV2373, 8, !dbg !192
  %cusan_isInvalidRight2374 = icmp ugt i64 %300, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !192
  %cusan_accessOff2375 = sub i64 %cusan_lowerV2373, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !192
  %cusan_isInvalidLeft2376 = icmp slt i64 %cusan_accessOff2375, 0, !dbg !192
  %cusan_isInvalid2377 = or i1 %cusan_isInvalidRight2374, %cusan_isInvalidLeft2376, !dbg !192
  br i1 %cusan_isInvalid2377, label %cusan_warn2378, label %mem.cont2379, !dbg !192, !prof !19

mem.cont2379:                                     ; preds = %cusan_warn2378, %297
  %301 = load ptr, ptr %276, align 8, !dbg !192, !tbaa !99
  %302 = mul nsw i32 %299, %270, !dbg !193
  %303 = add nsw i32 %298, %302, !dbg !194
  %304 = sext i32 %303 to i64, !dbg !195
  %305 = getelementptr inbounds float, ptr %301, i64 %304, !dbg !195
  %cusan_origPtrInt506 = ptrtoint ptr %301 to i64, !dbg !195
  %cusan_gepPtrInt507 = ptrtoint ptr %305 to i64, !dbg !195
  %cusan_isLocalShifted508 = lshr i64 %cusan_origPtrInt506, 48, !dbg !195
  %cusan_isLocal509 = and i64 %cusan_isLocalShifted508, 1, !dbg !195
  %cusan_dynOff510 = mul i64 %cusan_isLocal509, 8, !dbg !195
  %cusan_dynOff511 = add i64 %cusan_dynOff510, 41, !dbg !195
  %cusan_tagPart512 = lshr i64 %cusan_origPtrInt506, %cusan_dynOff511, !dbg !195
  %cusan_tag513 = and i64 %cusan_tagPart512, 63, !dbg !195
  %cusan_shiftBaseSize514 = add i64 %cusan_tag513, 3, !dbg !195
  %cusan_leastBits515 = xor i64 %cusan_origPtrInt506, %cusan_gepPtrInt507, !dbg !195
  %cusan_isInvalid516 = lshr i64 %cusan_leastBits515, %cusan_shiftBaseSize514, !dbg !195
  %cusan_isInvalidCmp517 = icmp ugt i64 %cusan_isInvalid516, 0, !dbg !195
  %cusan_isInvalidZExt518 = zext i1 %cusan_isInvalidCmp517 to i64, !dbg !195
  %cusan_isInvalidShifted519 = shl i64 %cusan_isInvalidZExt518, 63, !dbg !195
  %cusan_newGEPInt520 = or i64 %cusan_gepPtrInt507, %cusan_isInvalidShifted519, !dbg !195
  %cusan_newGEP521 = inttoptr i64 %cusan_newGEPInt520 to ptr, !dbg !195
  %cusan_ptrInt2380 = ptrtoint ptr %cusan_newGEP521 to i64, !dbg !195
  %cusan_isInvalidPtr2381 = icmp uge i64 %cusan_ptrInt2380, -9223372036854775808, !dbg !195
  %cusan_rawPtrInt2382 = and i64 %cusan_ptrInt2380, -1152640029630136321, !dbg !195
  %cusan_rawPtr2383 = inttoptr i64 %cusan_rawPtrInt2382 to ptr, !dbg !195
  %cusan_isLocalShifted2384 = lshr i64 %cusan_ptrInt2380, 48, !dbg !195
  %cusan_isLocal2385 = and i64 %cusan_isLocalShifted2384, 1, !dbg !195
  %cusan_dynOff2386 = mul i64 %cusan_isLocal2385, 8, !dbg !195
  %cusan_dynOff2387 = add i64 %cusan_dynOff2386, 41, !dbg !195
  %cusan_ptrEpoch2388 = lshr i64 %cusan_ptrInt2380, 54, !dbg !195
  %cusan_ptrEpochCast2389 = trunc i64 %cusan_ptrEpoch2388 to i8, !dbg !195
  %cusan_isEpochInvalid2390 = icmp ugt i8 %cusan_ptrEpochCast2389, %cusan_epochRem, !dbg !195
  %cusan_isLocali12391 = trunc i64 %cusan_isLocal2385 to i1, !dbg !195
  %cusan_isEpochInvalidOrPtr2392 = and i1 %cusan_isEpochInvalid2390, %cusan_isLocali12391, !dbg !195
  %cusan_tagPart2393 = lshr i64 %cusan_ptrInt2380, %cusan_dynOff2387, !dbg !195
  %cusan_tag2394 = and i64 %cusan_tagPart2393, 63, !dbg !195
  %cusan_alignMask2395 = shl i64 8, %cusan_tag2394, !dbg !195
  %cusan_alignMask2396 = sub i64 %cusan_alignMask2395, 1, !dbg !195
  %cusan_alignMask2397 = xor i64 %cusan_alignMask2396, -1, !dbg !195
  %cusan_alignedPtrInt2398 = and i64 %cusan_rawPtrInt2382, %cusan_alignMask2397, !dbg !195
  %cusan_alignedPtr2399 = inttoptr i64 %cusan_alignedPtrInt2398 to ptr, !dbg !195
  %cusan_exactSize2400 = load i64, ptr %cusan_alignedPtr2399, align 8, !dbg !195
  %cusan_bound2401 = add i64 %cusan_rawPtrInt2382, 4, !dbg !195
  %cusan_sizeBound2402 = add i64 %cusan_alignedPtrInt2398, %cusan_exactSize2400, !dbg !195
  %cusan_isInvalid2403 = icmp ugt i64 %cusan_bound2401, %cusan_sizeBound2402, !dbg !195
  %cusan_accessOff2404 = sub i64 %cusan_rawPtrInt2382, %cusan_alignedPtrInt2398, !dbg !195
  %cusan_isInvalidLeft2405 = icmp slt i64 %cusan_accessOff2404, 8, !dbg !195
  %cusan_isInvalid2406 = or i1 %cusan_isInvalid2403, %cusan_isInvalidLeft2405, !dbg !195
  %cusan_isInvalidFinal2407 = or i1 %cusan_isInvalid2406, %cusan_isInvalidPtr2381, !dbg !195
  %cusan_isInvalidOrEpoch2408 = or i1 %cusan_isInvalidFinal2407, %cusan_isEpochInvalidOrPtr2392, !dbg !195
  br i1 %cusan_isInvalidOrEpoch2408, label %cusan_warn2409, label %mem.cont2410, !dbg !195, !prof !19

mem.cont2410:                                     ; preds = %cusan_warn2409, %mem.cont2379
  %306 = load float, ptr %cusan_rawPtr2383, align 4, !dbg !195, !tbaa !77, !cusan_instrumented !14
  br label %307, !dbg !196

307:                                              ; preds = %mem.cont2410, %280
  %308 = phi float [ %306, %mem.cont2410 ], [ 0.000000e+00, %280 ]
  %309 = zext nneg i32 %281 to i64, !dbg !73
  %310 = getelementptr inbounds nuw float, ptr %279, i64 %309, !dbg !73
  %cusan_origPtrInt522 = ptrtoint ptr %279 to i64, !dbg !73
  %cusan_gepPtrInt523 = ptrtoint ptr %310 to i64, !dbg !73
  %cusan_isLocalShifted524 = lshr i64 %cusan_origPtrInt522, 48, !dbg !73
  %cusan_isLocal525 = and i64 %cusan_isLocalShifted524, 1, !dbg !73
  %cusan_dynOff526 = mul i64 %cusan_isLocal525, 8, !dbg !73
  %cusan_dynOff527 = add i64 %cusan_dynOff526, 41, !dbg !73
  %cusan_tagPart528 = lshr i64 %cusan_origPtrInt522, %cusan_dynOff527, !dbg !73
  %cusan_tag529 = and i64 %cusan_tagPart528, 63, !dbg !73
  %cusan_shiftBaseSize530 = add i64 %cusan_tag529, 3, !dbg !73
  %cusan_leastBits531 = xor i64 %cusan_origPtrInt522, %cusan_gepPtrInt523, !dbg !73
  %cusan_isInvalid532 = lshr i64 %cusan_leastBits531, %cusan_shiftBaseSize530, !dbg !73
  %cusan_isInvalidCmp533 = icmp ugt i64 %cusan_isInvalid532, 0, !dbg !73
  %cusan_isInvalidZExt534 = zext i1 %cusan_isInvalidCmp533 to i64, !dbg !73
  %cusan_isInvalidShifted535 = shl i64 %cusan_isInvalidZExt534, 63, !dbg !73
  %cusan_newGEPInt536 = or i64 %cusan_gepPtrInt523, %cusan_isInvalidShifted535, !dbg !73
  %cusan_newGEP537 = inttoptr i64 %cusan_newGEPInt536 to ptr, !dbg !73
  %cusan_ptrInt2411 = ptrtoint ptr %cusan_newGEP537 to i64, !dbg !73
  %cusan_isInvalidPtr2412 = icmp uge i64 %cusan_ptrInt2411, -9223372036854775808, !dbg !73
  %cusan_rawPtrInt2413 = and i64 %cusan_ptrInt2411, -1152640029630136321, !dbg !73
  %cusan_rawPtr2414 = inttoptr i64 %cusan_rawPtrInt2413 to ptr, !dbg !73
  %cusan_isLocalShifted2415 = lshr i64 %cusan_ptrInt2411, 48, !dbg !73
  %cusan_isLocal2416 = and i64 %cusan_isLocalShifted2415, 1, !dbg !73
  %cusan_dynOff2417 = mul i64 %cusan_isLocal2416, 8, !dbg !73
  %cusan_dynOff2418 = add i64 %cusan_dynOff2417, 41, !dbg !73
  %cusan_ptrEpoch2419 = lshr i64 %cusan_ptrInt2411, 54, !dbg !73
  %cusan_ptrEpochCast2420 = trunc i64 %cusan_ptrEpoch2419 to i8, !dbg !73
  %cusan_isEpochInvalid2421 = icmp ugt i8 %cusan_ptrEpochCast2420, %cusan_epochRem, !dbg !73
  %cusan_isLocali12422 = trunc i64 %cusan_isLocal2416 to i1, !dbg !73
  %cusan_isEpochInvalidOrPtr2423 = and i1 %cusan_isEpochInvalid2421, %cusan_isLocali12422, !dbg !73
  %cusan_tagPart2424 = lshr i64 %cusan_ptrInt2411, %cusan_dynOff2418, !dbg !73
  %cusan_tag2425 = and i64 %cusan_tagPart2424, 63, !dbg !73
  %cusan_alignMask2426 = shl i64 8, %cusan_tag2425, !dbg !73
  %cusan_alignMask2427 = sub i64 %cusan_alignMask2426, 1, !dbg !73
  %cusan_alignMask2428 = xor i64 %cusan_alignMask2427, -1, !dbg !73
  %cusan_alignedPtrInt2429 = and i64 %cusan_rawPtrInt2413, %cusan_alignMask2428, !dbg !73
  %cusan_alignedPtr2430 = inttoptr i64 %cusan_alignedPtrInt2429 to ptr, !dbg !73
  %cusan_exactSize2431 = load i64, ptr %cusan_alignedPtr2430, align 8, !dbg !73
  %cusan_bound2432 = add i64 %cusan_rawPtrInt2413, 4, !dbg !73
  %cusan_sizeBound2433 = add i64 %cusan_alignedPtrInt2429, %cusan_exactSize2431, !dbg !73
  %cusan_isInvalid2434 = icmp ugt i64 %cusan_bound2432, %cusan_sizeBound2433, !dbg !73
  %cusan_accessOff2435 = sub i64 %cusan_rawPtrInt2413, %cusan_alignedPtrInt2429, !dbg !73
  %cusan_isInvalidLeft2436 = icmp slt i64 %cusan_accessOff2435, 8, !dbg !73
  %cusan_isInvalid2437 = or i1 %cusan_isInvalid2434, %cusan_isInvalidLeft2436, !dbg !73
  %cusan_isInvalidFinal2438 = or i1 %cusan_isInvalid2437, %cusan_isInvalidPtr2412, !dbg !73
  %cusan_isInvalidOrEpoch2439 = or i1 %cusan_isInvalidFinal2438, %cusan_isEpochInvalidOrPtr2423, !dbg !73
  br i1 %cusan_isInvalidOrEpoch2439, label %cusan_warn2440, label %mem.cont2441, !dbg !73, !prof !19

mem.cont2441:                                     ; preds = %cusan_warn2440, %307
  store float %308, ptr %cusan_rawPtr2414, align 4, !dbg !73, !tbaa !77, !cusan_instrumented !14
  %311 = add nuw nsw i32 %281, 256, !dbg !197
  %312 = icmp slt i32 %311, %264, !dbg !179
  br i1 %312, label %280, label %.loopexit132.loopexit, !dbg !180, !llvm.loop !198

.loopexit132.loopexit:                            ; preds = %mem.cont2441
  br label %.loopexit132, !dbg !200

.loopexit132:                                     ; preds = %.loopexit132.loopexit, %mem.cont2340
  tail call void @llvm.nvvm.barrier0(), !dbg !200
  %cusan_isInvalidRight2442 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 272) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2443 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 272) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2444 = or i1 %cusan_isInvalidRight2442, %cusan_isInvalidLeft2443
  br i1 %cusan_isInvalid2444, label %cusan_warn2445, label %mem.cont2446, !prof !19

mem.cont2446:                                     ; preds = %cusan_warn2445, %.loopexit132
  %313 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 272), align 8, !tbaa !201
  %314 = icmp slt i32 %14, %313, !dbg !202
  br i1 %314, label %315, label %.loopexit131, !dbg !203

315:                                              ; preds = %mem.cont2446
  %cusan_isInvalidRight2447 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2448 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2449 = or i1 %cusan_isInvalidRight2447, %cusan_isInvalidLeft2448
  br i1 %cusan_isInvalid2449, label %cusan_warn2450, label %mem.cont2451, !prof !19

mem.cont2451:                                     ; preds = %cusan_warn2450, %315
  %316 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268), align 4, !tbaa !181
  %317 = getelementptr inbounds nuw i8, ptr %104, i64 72
  %318 = icmp sgt i32 %316, 0
  br label %319, !dbg !203

319:                                              ; preds = %.loopexit130, %mem.cont2451
  %320 = phi i32 [ %14, %mem.cont2451 ], [ %335, %.loopexit130 ]
  %321 = mul nsw i32 %320, %316, !dbg !204
  %322 = add nsw i32 %321, %316
  br i1 %318, label %323, label %.loopexit130, !dbg !205

323:                                              ; preds = %319
  %cusan_lowerV2452 = ptrtoint ptr %317 to i64
  %324 = add i64 %cusan_lowerV2452, 8
  %cusan_isInvalidRight2453 = icmp ugt i64 %324, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2454 = sub i64 %cusan_lowerV2452, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2455 = icmp slt i64 %cusan_accessOff2454, 0
  %cusan_isInvalid2456 = or i1 %cusan_isInvalidRight2453, %cusan_isInvalidLeft2455
  br i1 %cusan_isInvalid2456, label %cusan_warn2457, label %mem.cont2458, !prof !19

mem.cont2458:                                     ; preds = %cusan_warn2457, %323
  %325 = load ptr, ptr %317, align 8, !tbaa !184
  br label %326, !dbg !205

326:                                              ; preds = %mem.cont2520, %mem.cont2458
  %327 = phi float [ 0.000000e+00, %mem.cont2458 ], [ %332, %mem.cont2520 ]
  %328 = phi i32 [ %321, %mem.cont2458 ], [ %333, %mem.cont2520 ]
  %329 = zext nneg i32 %328 to i64, !dbg !206
  %330 = getelementptr inbounds nuw float, ptr %325, i64 %329, !dbg !206
  %cusan_origPtrInt538 = ptrtoint ptr %325 to i64, !dbg !206
  %cusan_gepPtrInt539 = ptrtoint ptr %330 to i64, !dbg !206
  %cusan_isLocalShifted540 = lshr i64 %cusan_origPtrInt538, 48, !dbg !206
  %cusan_isLocal541 = and i64 %cusan_isLocalShifted540, 1, !dbg !206
  %cusan_dynOff542 = mul i64 %cusan_isLocal541, 8, !dbg !206
  %cusan_dynOff543 = add i64 %cusan_dynOff542, 41, !dbg !206
  %cusan_tagPart544 = lshr i64 %cusan_origPtrInt538, %cusan_dynOff543, !dbg !206
  %cusan_tag545 = and i64 %cusan_tagPart544, 63, !dbg !206
  %cusan_shiftBaseSize546 = add i64 %cusan_tag545, 3, !dbg !206
  %cusan_leastBits547 = xor i64 %cusan_origPtrInt538, %cusan_gepPtrInt539, !dbg !206
  %cusan_isInvalid548 = lshr i64 %cusan_leastBits547, %cusan_shiftBaseSize546, !dbg !206
  %cusan_isInvalidCmp549 = icmp ugt i64 %cusan_isInvalid548, 0, !dbg !206
  %cusan_isInvalidZExt550 = zext i1 %cusan_isInvalidCmp549 to i64, !dbg !206
  %cusan_isInvalidShifted551 = shl i64 %cusan_isInvalidZExt550, 63, !dbg !206
  %cusan_newGEPInt552 = or i64 %cusan_gepPtrInt539, %cusan_isInvalidShifted551, !dbg !206
  %cusan_newGEP553 = inttoptr i64 %cusan_newGEPInt552 to ptr, !dbg !206
  %cusan_ptrInt2459 = ptrtoint ptr %330 to i64, !dbg !206
  %cusan_isInvalidPtr2460 = icmp uge i64 %cusan_ptrInt2459, -9223372036854775808, !dbg !206
  %cusan_rawPtrInt2461 = and i64 %cusan_ptrInt2459, -1152640029630136321, !dbg !206
  %cusan_rawPtr2462 = inttoptr i64 %cusan_rawPtrInt2461 to ptr, !dbg !206
  %cusan_isLocalShifted2463 = lshr i64 %cusan_ptrInt2459, 48, !dbg !206
  %cusan_isLocal2464 = and i64 %cusan_isLocalShifted2463, 1, !dbg !206
  %cusan_dynOff2465 = mul i64 %cusan_isLocal2464, 8, !dbg !206
  %cusan_dynOff2466 = add i64 %cusan_dynOff2465, 41, !dbg !206
  %cusan_ptrEpoch2467 = lshr i64 %cusan_ptrInt2459, 54, !dbg !206
  %cusan_ptrEpochCast2468 = trunc i64 %cusan_ptrEpoch2467 to i8, !dbg !206
  %cusan_isEpochInvalid2469 = icmp ugt i8 %cusan_ptrEpochCast2468, %cusan_epochRem, !dbg !206
  %cusan_isLocali12470 = trunc i64 %cusan_isLocal2464 to i1, !dbg !206
  %cusan_isEpochInvalidOrPtr2471 = and i1 %cusan_isEpochInvalid2469, %cusan_isLocali12470, !dbg !206
  %cusan_tagPart2472 = lshr i64 %cusan_ptrInt2459, %cusan_dynOff2466, !dbg !206
  %cusan_tag2473 = and i64 %cusan_tagPart2472, 63, !dbg !206
  %cusan_alignMask2474 = shl i64 8, %cusan_tag2473, !dbg !206
  %cusan_alignMask2475 = sub i64 %cusan_alignMask2474, 1, !dbg !206
  %cusan_alignMask2476 = xor i64 %cusan_alignMask2475, -1, !dbg !206
  %cusan_alignedPtrInt2477 = and i64 %cusan_rawPtrInt2461, %cusan_alignMask2476, !dbg !206
  %cusan_alignedPtr2478 = inttoptr i64 %cusan_alignedPtrInt2477 to ptr, !dbg !206
  %cusan_exactSize2479 = load i64, ptr %cusan_alignedPtr2478, align 8, !dbg !206
  %cusan_bound2480 = add i64 %cusan_rawPtrInt2461, 4, !dbg !206
  %cusan_sizeBound2481 = add i64 %cusan_alignedPtrInt2477, %cusan_exactSize2479, !dbg !206
  %cusan_isInvalid2482 = icmp ugt i64 %cusan_bound2480, %cusan_sizeBound2481, !dbg !206
  %cusan_accessOff2483 = sub i64 %cusan_rawPtrInt2461, %cusan_alignedPtrInt2477, !dbg !206
  %cusan_isInvalidLeft2484 = icmp slt i64 %cusan_accessOff2483, 8, !dbg !206
  %cusan_isInvalid2485 = or i1 %cusan_isInvalid2482, %cusan_isInvalidLeft2484, !dbg !206
  %cusan_isInvalidFinal2486 = or i1 %cusan_isInvalid2485, %cusan_isInvalidPtr2460, !dbg !206
  %cusan_isInvalidOrEpoch2487 = or i1 %cusan_isInvalidFinal2486, %cusan_isEpochInvalidOrPtr2471, !dbg !206
  br i1 %cusan_isInvalidOrEpoch2487, label %cusan_warn2488, label %mem.cont2489, !dbg !206, !prof !19

mem.cont2489:                                     ; preds = %cusan_warn2488, %326
  %331 = load float, ptr %cusan_rawPtr2462, align 4, !dbg !206, !tbaa !77, !cusan_instrumented !14
  %332 = fadd contract float %327, %331, !dbg !207
  %cusan_ptrInt2490 = ptrtoint ptr %cusan_newGEP553 to i64, !dbg !208
  %cusan_isInvalidPtr2491 = icmp uge i64 %cusan_ptrInt2490, -9223372036854775808, !dbg !208
  %cusan_rawPtrInt2492 = and i64 %cusan_ptrInt2490, -1152640029630136321, !dbg !208
  %cusan_rawPtr2493 = inttoptr i64 %cusan_rawPtrInt2492 to ptr, !dbg !208
  %cusan_isLocalShifted2494 = lshr i64 %cusan_ptrInt2490, 48, !dbg !208
  %cusan_isLocal2495 = and i64 %cusan_isLocalShifted2494, 1, !dbg !208
  %cusan_dynOff2496 = mul i64 %cusan_isLocal2495, 8, !dbg !208
  %cusan_dynOff2497 = add i64 %cusan_dynOff2496, 41, !dbg !208
  %cusan_ptrEpoch2498 = lshr i64 %cusan_ptrInt2490, 54, !dbg !208
  %cusan_ptrEpochCast2499 = trunc i64 %cusan_ptrEpoch2498 to i8, !dbg !208
  %cusan_isEpochInvalid2500 = icmp ugt i8 %cusan_ptrEpochCast2499, %cusan_epochRem, !dbg !208
  %cusan_isLocali12501 = trunc i64 %cusan_isLocal2495 to i1, !dbg !208
  %cusan_isEpochInvalidOrPtr2502 = and i1 %cusan_isEpochInvalid2500, %cusan_isLocali12501, !dbg !208
  %cusan_tagPart2503 = lshr i64 %cusan_ptrInt2490, %cusan_dynOff2497, !dbg !208
  %cusan_tag2504 = and i64 %cusan_tagPart2503, 63, !dbg !208
  %cusan_alignMask2505 = shl i64 8, %cusan_tag2504, !dbg !208
  %cusan_alignMask2506 = sub i64 %cusan_alignMask2505, 1, !dbg !208
  %cusan_alignMask2507 = xor i64 %cusan_alignMask2506, -1, !dbg !208
  %cusan_alignedPtrInt2508 = and i64 %cusan_rawPtrInt2492, %cusan_alignMask2507, !dbg !208
  %cusan_alignedPtr2509 = inttoptr i64 %cusan_alignedPtrInt2508 to ptr, !dbg !208
  %cusan_exactSize2510 = load i64, ptr %cusan_alignedPtr2509, align 8, !dbg !208
  %cusan_bound2511 = add i64 %cusan_rawPtrInt2492, 4, !dbg !208
  %cusan_sizeBound2512 = add i64 %cusan_alignedPtrInt2508, %cusan_exactSize2510, !dbg !208
  %cusan_isInvalid2513 = icmp ugt i64 %cusan_bound2511, %cusan_sizeBound2512, !dbg !208
  %cusan_accessOff2514 = sub i64 %cusan_rawPtrInt2492, %cusan_alignedPtrInt2508, !dbg !208
  %cusan_isInvalidLeft2515 = icmp slt i64 %cusan_accessOff2514, 8, !dbg !208
  %cusan_isInvalid2516 = or i1 %cusan_isInvalid2513, %cusan_isInvalidLeft2515, !dbg !208
  %cusan_isInvalidFinal2517 = or i1 %cusan_isInvalid2516, %cusan_isInvalidPtr2491, !dbg !208
  %cusan_isInvalidOrEpoch2518 = or i1 %cusan_isInvalidFinal2517, %cusan_isEpochInvalidOrPtr2502, !dbg !208
  br i1 %cusan_isInvalidOrEpoch2518, label %cusan_warn2519, label %mem.cont2520, !dbg !208, !prof !19

mem.cont2520:                                     ; preds = %cusan_warn2519, %mem.cont2489
  store float %332, ptr %cusan_rawPtr2493, align 4, !dbg !208, !tbaa !77, !cusan_instrumented !14
  %333 = add nuw nsw i32 %328, 1, !dbg !209
  %334 = icmp slt i32 %333, %322, !dbg !210
  br i1 %334, label %326, label %.loopexit130.loopexit, !dbg !205, !llvm.loop !211

.loopexit130.loopexit:                            ; preds = %mem.cont2520
  br label %.loopexit130, !dbg !213

.loopexit130:                                     ; preds = %.loopexit130.loopexit, %319
  %335 = add nuw nsw i32 %320, 256, !dbg !213
  %336 = icmp slt i32 %335, %313, !dbg !202
  br i1 %336, label %319, label %.loopexit131.loopexit, !dbg !203, !llvm.loop !214

.loopexit131.loopexit:                            ; preds = %.loopexit130
  br label %.loopexit131, !dbg !216

.loopexit131:                                     ; preds = %.loopexit131.loopexit, %mem.cont2446
  tail call void @llvm.nvvm.barrier0(), !dbg !216
  %cusan_isInvalidRight2521 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 292) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2522 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 292) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2523 = or i1 %cusan_isInvalidRight2521, %cusan_isInvalidLeft2522
  br i1 %cusan_isInvalid2523, label %cusan_warn2524, label %mem.cont2525, !prof !19

mem.cont2525:                                     ; preds = %cusan_warn2524, %.loopexit131
  %337 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 292), align 4, !tbaa !217
  %338 = icmp slt i32 %14, %337, !dbg !218
  br i1 %338, label %339, label %.loopexit129, !dbg !219

339:                                              ; preds = %mem.cont2525
  %cusan_isInvalidRight2526 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 284) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2527 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 284) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2528 = or i1 %cusan_isInvalidRight2526, %cusan_isInvalidLeft2527
  br i1 %cusan_isInvalid2528, label %cusan_warn2529, label %mem.cont2530, !prof !19

mem.cont2530:                                     ; preds = %cusan_warn2529, %339
  %340 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 284), align 4, !tbaa !220
  %341 = freeze i32 %340, !dbg !221
  %cusan_isInvalidRight2531 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 300) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2532 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 300) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2533 = or i1 %cusan_isInvalidRight2531, %cusan_isInvalidLeft2532
  br i1 %cusan_isInvalid2533, label %cusan_warn2534, label %mem.cont2535, !prof !19

mem.cont2535:                                     ; preds = %cusan_warn2534, %mem.cont2530
  %342 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 300), align 4, !tbaa !222
  %cusan_isInvalidRight2536 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 308) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2537 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 308) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2538 = or i1 %cusan_isInvalidRight2536, %cusan_isInvalidLeft2537
  br i1 %cusan_isInvalid2538, label %cusan_warn2539, label %mem.cont2540, !prof !19

mem.cont2540:                                     ; preds = %cusan_warn2539, %mem.cont2535
  %343 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 308), align 4, !tbaa !223
  %344 = getelementptr inbounds nuw i8, ptr %104, i64 72
  %cusan_lowerV2541 = ptrtoint ptr %344 to i64
  %345 = add i64 %cusan_lowerV2541, 8
  %cusan_isInvalidRight2542 = icmp ugt i64 %345, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2543 = sub i64 %cusan_lowerV2541, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2544 = icmp slt i64 %cusan_accessOff2543, 0
  %cusan_isInvalid2545 = or i1 %cusan_isInvalidRight2542, %cusan_isInvalidLeft2544
  br i1 %cusan_isInvalid2545, label %cusan_warn2546, label %mem.cont2547, !prof !19

mem.cont2547:                                     ; preds = %cusan_warn2546, %mem.cont2540
  %346 = load ptr, ptr %344, align 8, !tbaa !184
  %cusan_isInvalidRight2548 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2549 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2550 = or i1 %cusan_isInvalidRight2548, %cusan_isInvalidLeft2549
  br i1 %cusan_isInvalid2550, label %cusan_warn2551, label %mem.cont2552, !prof !19

mem.cont2552:                                     ; preds = %cusan_warn2551, %mem.cont2547
  %347 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268), align 4, !tbaa !181
  %348 = add i32 %342, -2, !dbg !219
  %349 = getelementptr inbounds nuw i8, ptr %104, i64 80
  %cusan_lowerV2553 = ptrtoint ptr %349 to i64
  %350 = add i64 %cusan_lowerV2553, 8
  %cusan_isInvalidRight2554 = icmp ugt i64 %350, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2555 = sub i64 %cusan_lowerV2553, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2556 = icmp slt i64 %cusan_accessOff2555, 0
  %cusan_isInvalid2557 = or i1 %cusan_isInvalidRight2554, %cusan_isInvalidLeft2556
  br i1 %cusan_isInvalid2557, label %cusan_warn2558, label %mem.cont2559, !prof !19

mem.cont2559:                                     ; preds = %cusan_warn2558, %mem.cont2552
  %351 = load ptr, ptr %349, align 8, !tbaa !224
  %352 = add i32 %343, -1
  br label %353, !dbg !219

353:                                              ; preds = %mem.cont2621, %mem.cont2559
  %354 = phi i32 [ %14, %mem.cont2559 ], [ %372, %mem.cont2621 ]
  %355 = add nuw nsw i32 %354, 1, !dbg !225
  %356 = sdiv i32 %355, %341, !dbg !221
  %357 = mul i32 %356, %341, !dbg !226
  %358 = sub i32 %355, %357, !dbg !226
  %359 = icmp eq i32 %355, %357, !dbg !227
  %360 = select i1 %359, i32 %341, i32 %358, !dbg !227
  %361 = sext i1 %359 to i32, !dbg !227
  %362 = add i32 %352, %356, !dbg !228
  %363 = add i32 %362, %361, !dbg !229
  %364 = mul nsw i32 %363, %347, !dbg !230
  %365 = add i32 %348, %360
  %366 = add nsw i32 %365, %364, !dbg !231
  %367 = sext i32 %366 to i64, !dbg !232
  %368 = getelementptr inbounds float, ptr %346, i64 %367, !dbg !232
  %cusan_origPtrInt554 = ptrtoint ptr %346 to i64, !dbg !232
  %cusan_gepPtrInt555 = ptrtoint ptr %368 to i64, !dbg !232
  %cusan_isLocalShifted556 = lshr i64 %cusan_origPtrInt554, 48, !dbg !232
  %cusan_isLocal557 = and i64 %cusan_isLocalShifted556, 1, !dbg !232
  %cusan_dynOff558 = mul i64 %cusan_isLocal557, 8, !dbg !232
  %cusan_dynOff559 = add i64 %cusan_dynOff558, 41, !dbg !232
  %cusan_tagPart560 = lshr i64 %cusan_origPtrInt554, %cusan_dynOff559, !dbg !232
  %cusan_tag561 = and i64 %cusan_tagPart560, 63, !dbg !232
  %cusan_shiftBaseSize562 = add i64 %cusan_tag561, 3, !dbg !232
  %cusan_leastBits563 = xor i64 %cusan_origPtrInt554, %cusan_gepPtrInt555, !dbg !232
  %cusan_isInvalid564 = lshr i64 %cusan_leastBits563, %cusan_shiftBaseSize562, !dbg !232
  %cusan_isInvalidCmp565 = icmp ugt i64 %cusan_isInvalid564, 0, !dbg !232
  %cusan_isInvalidZExt566 = zext i1 %cusan_isInvalidCmp565 to i64, !dbg !232
  %cusan_isInvalidShifted567 = shl i64 %cusan_isInvalidZExt566, 63, !dbg !232
  %cusan_newGEPInt568 = or i64 %cusan_gepPtrInt555, %cusan_isInvalidShifted567, !dbg !232
  %cusan_newGEP569 = inttoptr i64 %cusan_newGEPInt568 to ptr, !dbg !232
  %cusan_ptrInt2560 = ptrtoint ptr %cusan_newGEP569 to i64, !dbg !232
  %cusan_isInvalidPtr2561 = icmp uge i64 %cusan_ptrInt2560, -9223372036854775808, !dbg !232
  %cusan_rawPtrInt2562 = and i64 %cusan_ptrInt2560, -1152640029630136321, !dbg !232
  %cusan_rawPtr2563 = inttoptr i64 %cusan_rawPtrInt2562 to ptr, !dbg !232
  %cusan_isLocalShifted2564 = lshr i64 %cusan_ptrInt2560, 48, !dbg !232
  %cusan_isLocal2565 = and i64 %cusan_isLocalShifted2564, 1, !dbg !232
  %cusan_dynOff2566 = mul i64 %cusan_isLocal2565, 8, !dbg !232
  %cusan_dynOff2567 = add i64 %cusan_dynOff2566, 41, !dbg !232
  %cusan_ptrEpoch2568 = lshr i64 %cusan_ptrInt2560, 54, !dbg !232
  %cusan_ptrEpochCast2569 = trunc i64 %cusan_ptrEpoch2568 to i8, !dbg !232
  %cusan_isEpochInvalid2570 = icmp ugt i8 %cusan_ptrEpochCast2569, %cusan_epochRem, !dbg !232
  %cusan_isLocali12571 = trunc i64 %cusan_isLocal2565 to i1, !dbg !232
  %cusan_isEpochInvalidOrPtr2572 = and i1 %cusan_isEpochInvalid2570, %cusan_isLocali12571, !dbg !232
  %cusan_tagPart2573 = lshr i64 %cusan_ptrInt2560, %cusan_dynOff2567, !dbg !232
  %cusan_tag2574 = and i64 %cusan_tagPart2573, 63, !dbg !232
  %cusan_alignMask2575 = shl i64 8, %cusan_tag2574, !dbg !232
  %cusan_alignMask2576 = sub i64 %cusan_alignMask2575, 1, !dbg !232
  %cusan_alignMask2577 = xor i64 %cusan_alignMask2576, -1, !dbg !232
  %cusan_alignedPtrInt2578 = and i64 %cusan_rawPtrInt2562, %cusan_alignMask2577, !dbg !232
  %cusan_alignedPtr2579 = inttoptr i64 %cusan_alignedPtrInt2578 to ptr, !dbg !232
  %cusan_exactSize2580 = load i64, ptr %cusan_alignedPtr2579, align 8, !dbg !232
  %cusan_bound2581 = add i64 %cusan_rawPtrInt2562, 4, !dbg !232
  %cusan_sizeBound2582 = add i64 %cusan_alignedPtrInt2578, %cusan_exactSize2580, !dbg !232
  %cusan_isInvalid2583 = icmp ugt i64 %cusan_bound2581, %cusan_sizeBound2582, !dbg !232
  %cusan_accessOff2584 = sub i64 %cusan_rawPtrInt2562, %cusan_alignedPtrInt2578, !dbg !232
  %cusan_isInvalidLeft2585 = icmp slt i64 %cusan_accessOff2584, 8, !dbg !232
  %cusan_isInvalid2586 = or i1 %cusan_isInvalid2583, %cusan_isInvalidLeft2585, !dbg !232
  %cusan_isInvalidFinal2587 = or i1 %cusan_isInvalid2586, %cusan_isInvalidPtr2561, !dbg !232
  %cusan_isInvalidOrEpoch2588 = or i1 %cusan_isInvalidFinal2587, %cusan_isEpochInvalidOrPtr2572, !dbg !232
  br i1 %cusan_isInvalidOrEpoch2588, label %cusan_warn2589, label %mem.cont2590, !dbg !232, !prof !19

mem.cont2590:                                     ; preds = %cusan_warn2589, %353
  %369 = load float, ptr %cusan_rawPtr2563, align 4, !dbg !232, !tbaa !77, !cusan_instrumented !14
  %370 = zext nneg i32 %354 to i64, !dbg !233
  %371 = getelementptr inbounds nuw float, ptr %351, i64 %370, !dbg !233
  %cusan_origPtrInt570 = ptrtoint ptr %351 to i64, !dbg !234
  %cusan_gepPtrInt571 = ptrtoint ptr %371 to i64, !dbg !234
  %cusan_isLocalShifted572 = lshr i64 %cusan_origPtrInt570, 48, !dbg !234
  %cusan_isLocal573 = and i64 %cusan_isLocalShifted572, 1, !dbg !234
  %cusan_dynOff574 = mul i64 %cusan_isLocal573, 8, !dbg !234
  %cusan_dynOff575 = add i64 %cusan_dynOff574, 41, !dbg !234
  %cusan_tagPart576 = lshr i64 %cusan_origPtrInt570, %cusan_dynOff575, !dbg !234
  %cusan_tag577 = and i64 %cusan_tagPart576, 63, !dbg !234
  %cusan_shiftBaseSize578 = add i64 %cusan_tag577, 3, !dbg !234
  %cusan_leastBits579 = xor i64 %cusan_origPtrInt570, %cusan_gepPtrInt571, !dbg !234
  %cusan_isInvalid580 = lshr i64 %cusan_leastBits579, %cusan_shiftBaseSize578, !dbg !234
  %cusan_isInvalidCmp581 = icmp ugt i64 %cusan_isInvalid580, 0, !dbg !234
  %cusan_isInvalidZExt582 = zext i1 %cusan_isInvalidCmp581 to i64, !dbg !234
  %cusan_isInvalidShifted583 = shl i64 %cusan_isInvalidZExt582, 63, !dbg !234
  %cusan_newGEPInt584 = or i64 %cusan_gepPtrInt571, %cusan_isInvalidShifted583, !dbg !234
  %cusan_newGEP585 = inttoptr i64 %cusan_newGEPInt584 to ptr, !dbg !234
  %cusan_ptrInt2591 = ptrtoint ptr %cusan_newGEP585 to i64, !dbg !234
  %cusan_isInvalidPtr2592 = icmp uge i64 %cusan_ptrInt2591, -9223372036854775808, !dbg !234
  %cusan_rawPtrInt2593 = and i64 %cusan_ptrInt2591, -1152640029630136321, !dbg !234
  %cusan_rawPtr2594 = inttoptr i64 %cusan_rawPtrInt2593 to ptr, !dbg !234
  %cusan_isLocalShifted2595 = lshr i64 %cusan_ptrInt2591, 48, !dbg !234
  %cusan_isLocal2596 = and i64 %cusan_isLocalShifted2595, 1, !dbg !234
  %cusan_dynOff2597 = mul i64 %cusan_isLocal2596, 8, !dbg !234
  %cusan_dynOff2598 = add i64 %cusan_dynOff2597, 41, !dbg !234
  %cusan_ptrEpoch2599 = lshr i64 %cusan_ptrInt2591, 54, !dbg !234
  %cusan_ptrEpochCast2600 = trunc i64 %cusan_ptrEpoch2599 to i8, !dbg !234
  %cusan_isEpochInvalid2601 = icmp ugt i8 %cusan_ptrEpochCast2600, %cusan_epochRem, !dbg !234
  %cusan_isLocali12602 = trunc i64 %cusan_isLocal2596 to i1, !dbg !234
  %cusan_isEpochInvalidOrPtr2603 = and i1 %cusan_isEpochInvalid2601, %cusan_isLocali12602, !dbg !234
  %cusan_tagPart2604 = lshr i64 %cusan_ptrInt2591, %cusan_dynOff2598, !dbg !234
  %cusan_tag2605 = and i64 %cusan_tagPart2604, 63, !dbg !234
  %cusan_alignMask2606 = shl i64 8, %cusan_tag2605, !dbg !234
  %cusan_alignMask2607 = sub i64 %cusan_alignMask2606, 1, !dbg !234
  %cusan_alignMask2608 = xor i64 %cusan_alignMask2607, -1, !dbg !234
  %cusan_alignedPtrInt2609 = and i64 %cusan_rawPtrInt2593, %cusan_alignMask2608, !dbg !234
  %cusan_alignedPtr2610 = inttoptr i64 %cusan_alignedPtrInt2609 to ptr, !dbg !234
  %cusan_exactSize2611 = load i64, ptr %cusan_alignedPtr2610, align 8, !dbg !234
  %cusan_bound2612 = add i64 %cusan_rawPtrInt2593, 4, !dbg !234
  %cusan_sizeBound2613 = add i64 %cusan_alignedPtrInt2609, %cusan_exactSize2611, !dbg !234
  %cusan_isInvalid2614 = icmp ugt i64 %cusan_bound2612, %cusan_sizeBound2613, !dbg !234
  %cusan_accessOff2615 = sub i64 %cusan_rawPtrInt2593, %cusan_alignedPtrInt2609, !dbg !234
  %cusan_isInvalidLeft2616 = icmp slt i64 %cusan_accessOff2615, 8, !dbg !234
  %cusan_isInvalid2617 = or i1 %cusan_isInvalid2614, %cusan_isInvalidLeft2616, !dbg !234
  %cusan_isInvalidFinal2618 = or i1 %cusan_isInvalid2617, %cusan_isInvalidPtr2592, !dbg !234
  %cusan_isInvalidOrEpoch2619 = or i1 %cusan_isInvalidFinal2618, %cusan_isEpochInvalidOrPtr2603, !dbg !234
  br i1 %cusan_isInvalidOrEpoch2619, label %cusan_warn2620, label %mem.cont2621, !dbg !234, !prof !19

mem.cont2621:                                     ; preds = %cusan_warn2620, %mem.cont2590
  store float %369, ptr %cusan_rawPtr2594, align 4, !dbg !234, !tbaa !77, !cusan_instrumented !14
  %372 = add nuw nsw i32 %354, 256, !dbg !235
  %373 = icmp slt i32 %372, %337, !dbg !218
  br i1 %373, label %353, label %.loopexit129.loopexit, !dbg !219, !llvm.loop !236

.loopexit129.loopexit:                            ; preds = %mem.cont2621
  br label %.loopexit129, !dbg !238

.loopexit129:                                     ; preds = %.loopexit129.loopexit, %mem.cont2525
  tail call void @llvm.nvvm.barrier0(), !dbg !238
  %cusan_isInvalidRight2622 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 340) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2623 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 340) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2624 = or i1 %cusan_isInvalidRight2622, %cusan_isInvalidLeft2623
  br i1 %cusan_isInvalid2624, label %cusan_warn2625, label %mem.cont2626, !prof !19

mem.cont2626:                                     ; preds = %cusan_warn2625, %.loopexit129
  %374 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 340), align 4, !tbaa !239
  %375 = icmp slt i32 %14, %374, !dbg !240
  br i1 %375, label %376, label %.loopexit128, !dbg !241

376:                                              ; preds = %mem.cont2626
  %cusan_isInvalidRight2627 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 332) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2628 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 332) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2629 = or i1 %cusan_isInvalidRight2627, %cusan_isInvalidLeft2628
  br i1 %cusan_isInvalid2629, label %cusan_warn2630, label %mem.cont2631, !prof !19

mem.cont2631:                                     ; preds = %cusan_warn2630, %376
  %377 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 332), align 4, !tbaa !242
  %378 = freeze i32 %377, !dbg !243
  %cusan_isInvalidRight2632 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 316) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2633 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 316) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2634 = or i1 %cusan_isInvalidRight2632, %cusan_isInvalidLeft2633
  br i1 %cusan_isInvalid2634, label %cusan_warn2635, label %mem.cont2636, !prof !19

mem.cont2636:                                     ; preds = %cusan_warn2635, %mem.cont2631
  %379 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 316), align 4, !tbaa !244
  %cusan_isInvalidRight2637 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 324) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2638 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 324) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2639 = or i1 %cusan_isInvalidRight2637, %cusan_isInvalidLeft2638
  br i1 %cusan_isInvalid2639, label %cusan_warn2640, label %mem.cont2641, !prof !19

mem.cont2641:                                     ; preds = %cusan_warn2640, %mem.cont2636
  %380 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 324), align 4, !tbaa !245
  %381 = getelementptr inbounds nuw i8, ptr %104, i64 72
  %cusan_lowerV2642 = ptrtoint ptr %381 to i64
  %382 = add i64 %cusan_lowerV2642, 8
  %cusan_isInvalidRight2643 = icmp ugt i64 %382, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2644 = sub i64 %cusan_lowerV2642, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2645 = icmp slt i64 %cusan_accessOff2644, 0
  %cusan_isInvalid2646 = or i1 %cusan_isInvalidRight2643, %cusan_isInvalidLeft2645
  br i1 %cusan_isInvalid2646, label %cusan_warn2647, label %mem.cont2648, !prof !19

mem.cont2648:                                     ; preds = %cusan_warn2647, %mem.cont2641
  %383 = load ptr, ptr %381, align 8, !tbaa !184
  %cusan_isInvalidRight2649 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2650 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2651 = or i1 %cusan_isInvalidRight2649, %cusan_isInvalidLeft2650
  br i1 %cusan_isInvalid2651, label %cusan_warn2652, label %mem.cont2653, !prof !19

mem.cont2653:                                     ; preds = %cusan_warn2652, %mem.cont2648
  %384 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268), align 4, !tbaa !181
  %385 = add i32 %379, -2, !dbg !241
  %386 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %cusan_lowerV2654 = ptrtoint ptr %386 to i64
  %387 = add i64 %cusan_lowerV2654, 8
  %cusan_isInvalidRight2655 = icmp ugt i64 %387, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2656 = sub i64 %cusan_lowerV2654, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2657 = icmp slt i64 %cusan_accessOff2656, 0
  %cusan_isInvalid2658 = or i1 %cusan_isInvalidRight2655, %cusan_isInvalidLeft2657
  br i1 %cusan_isInvalid2658, label %cusan_warn2659, label %mem.cont2660, !prof !19

mem.cont2660:                                     ; preds = %cusan_warn2659, %mem.cont2653
  %388 = load ptr, ptr %386, align 8, !tbaa !246
  %389 = add i32 %380, -1
  br label %390, !dbg !241

390:                                              ; preds = %mem.cont2722, %mem.cont2660
  %391 = phi i32 [ %14, %mem.cont2660 ], [ %409, %mem.cont2722 ]
  %392 = add nuw nsw i32 %391, 1, !dbg !247
  %393 = sdiv i32 %392, %378, !dbg !243
  %394 = mul i32 %393, %378, !dbg !248
  %395 = sub i32 %392, %394, !dbg !248
  %396 = icmp eq i32 %392, %394, !dbg !249
  %397 = select i1 %396, i32 %378, i32 %395, !dbg !249
  %398 = sext i1 %396 to i32, !dbg !249
  %399 = add i32 %389, %393, !dbg !250
  %400 = add i32 %399, %398, !dbg !251
  %401 = mul nsw i32 %400, %384, !dbg !252
  %402 = add i32 %385, %397
  %403 = add nsw i32 %402, %401, !dbg !253
  %404 = sext i32 %403 to i64, !dbg !254
  %405 = getelementptr inbounds float, ptr %383, i64 %404, !dbg !254
  %cusan_origPtrInt586 = ptrtoint ptr %383 to i64, !dbg !254
  %cusan_gepPtrInt587 = ptrtoint ptr %405 to i64, !dbg !254
  %cusan_isLocalShifted588 = lshr i64 %cusan_origPtrInt586, 48, !dbg !254
  %cusan_isLocal589 = and i64 %cusan_isLocalShifted588, 1, !dbg !254
  %cusan_dynOff590 = mul i64 %cusan_isLocal589, 8, !dbg !254
  %cusan_dynOff591 = add i64 %cusan_dynOff590, 41, !dbg !254
  %cusan_tagPart592 = lshr i64 %cusan_origPtrInt586, %cusan_dynOff591, !dbg !254
  %cusan_tag593 = and i64 %cusan_tagPart592, 63, !dbg !254
  %cusan_shiftBaseSize594 = add i64 %cusan_tag593, 3, !dbg !254
  %cusan_leastBits595 = xor i64 %cusan_origPtrInt586, %cusan_gepPtrInt587, !dbg !254
  %cusan_isInvalid596 = lshr i64 %cusan_leastBits595, %cusan_shiftBaseSize594, !dbg !254
  %cusan_isInvalidCmp597 = icmp ugt i64 %cusan_isInvalid596, 0, !dbg !254
  %cusan_isInvalidZExt598 = zext i1 %cusan_isInvalidCmp597 to i64, !dbg !254
  %cusan_isInvalidShifted599 = shl i64 %cusan_isInvalidZExt598, 63, !dbg !254
  %cusan_newGEPInt600 = or i64 %cusan_gepPtrInt587, %cusan_isInvalidShifted599, !dbg !254
  %cusan_newGEP601 = inttoptr i64 %cusan_newGEPInt600 to ptr, !dbg !254
  %cusan_ptrInt2661 = ptrtoint ptr %cusan_newGEP601 to i64, !dbg !254
  %cusan_isInvalidPtr2662 = icmp uge i64 %cusan_ptrInt2661, -9223372036854775808, !dbg !254
  %cusan_rawPtrInt2663 = and i64 %cusan_ptrInt2661, -1152640029630136321, !dbg !254
  %cusan_rawPtr2664 = inttoptr i64 %cusan_rawPtrInt2663 to ptr, !dbg !254
  %cusan_isLocalShifted2665 = lshr i64 %cusan_ptrInt2661, 48, !dbg !254
  %cusan_isLocal2666 = and i64 %cusan_isLocalShifted2665, 1, !dbg !254
  %cusan_dynOff2667 = mul i64 %cusan_isLocal2666, 8, !dbg !254
  %cusan_dynOff2668 = add i64 %cusan_dynOff2667, 41, !dbg !254
  %cusan_ptrEpoch2669 = lshr i64 %cusan_ptrInt2661, 54, !dbg !254
  %cusan_ptrEpochCast2670 = trunc i64 %cusan_ptrEpoch2669 to i8, !dbg !254
  %cusan_isEpochInvalid2671 = icmp ugt i8 %cusan_ptrEpochCast2670, %cusan_epochRem, !dbg !254
  %cusan_isLocali12672 = trunc i64 %cusan_isLocal2666 to i1, !dbg !254
  %cusan_isEpochInvalidOrPtr2673 = and i1 %cusan_isEpochInvalid2671, %cusan_isLocali12672, !dbg !254
  %cusan_tagPart2674 = lshr i64 %cusan_ptrInt2661, %cusan_dynOff2668, !dbg !254
  %cusan_tag2675 = and i64 %cusan_tagPart2674, 63, !dbg !254
  %cusan_alignMask2676 = shl i64 8, %cusan_tag2675, !dbg !254
  %cusan_alignMask2677 = sub i64 %cusan_alignMask2676, 1, !dbg !254
  %cusan_alignMask2678 = xor i64 %cusan_alignMask2677, -1, !dbg !254
  %cusan_alignedPtrInt2679 = and i64 %cusan_rawPtrInt2663, %cusan_alignMask2678, !dbg !254
  %cusan_alignedPtr2680 = inttoptr i64 %cusan_alignedPtrInt2679 to ptr, !dbg !254
  %cusan_exactSize2681 = load i64, ptr %cusan_alignedPtr2680, align 8, !dbg !254
  %cusan_bound2682 = add i64 %cusan_rawPtrInt2663, 4, !dbg !254
  %cusan_sizeBound2683 = add i64 %cusan_alignedPtrInt2679, %cusan_exactSize2681, !dbg !254
  %cusan_isInvalid2684 = icmp ugt i64 %cusan_bound2682, %cusan_sizeBound2683, !dbg !254
  %cusan_accessOff2685 = sub i64 %cusan_rawPtrInt2663, %cusan_alignedPtrInt2679, !dbg !254
  %cusan_isInvalidLeft2686 = icmp slt i64 %cusan_accessOff2685, 8, !dbg !254
  %cusan_isInvalid2687 = or i1 %cusan_isInvalid2684, %cusan_isInvalidLeft2686, !dbg !254
  %cusan_isInvalidFinal2688 = or i1 %cusan_isInvalid2687, %cusan_isInvalidPtr2662, !dbg !254
  %cusan_isInvalidOrEpoch2689 = or i1 %cusan_isInvalidFinal2688, %cusan_isEpochInvalidOrPtr2673, !dbg !254
  br i1 %cusan_isInvalidOrEpoch2689, label %cusan_warn2690, label %mem.cont2691, !dbg !254, !prof !19

mem.cont2691:                                     ; preds = %cusan_warn2690, %390
  %406 = load float, ptr %cusan_rawPtr2664, align 4, !dbg !254, !tbaa !77, !cusan_instrumented !14
  %407 = zext nneg i32 %391 to i64, !dbg !255
  %408 = getelementptr inbounds nuw float, ptr %388, i64 %407, !dbg !255
  %cusan_origPtrInt602 = ptrtoint ptr %388 to i64, !dbg !256
  %cusan_gepPtrInt603 = ptrtoint ptr %408 to i64, !dbg !256
  %cusan_isLocalShifted604 = lshr i64 %cusan_origPtrInt602, 48, !dbg !256
  %cusan_isLocal605 = and i64 %cusan_isLocalShifted604, 1, !dbg !256
  %cusan_dynOff606 = mul i64 %cusan_isLocal605, 8, !dbg !256
  %cusan_dynOff607 = add i64 %cusan_dynOff606, 41, !dbg !256
  %cusan_tagPart608 = lshr i64 %cusan_origPtrInt602, %cusan_dynOff607, !dbg !256
  %cusan_tag609 = and i64 %cusan_tagPart608, 63, !dbg !256
  %cusan_shiftBaseSize610 = add i64 %cusan_tag609, 3, !dbg !256
  %cusan_leastBits611 = xor i64 %cusan_origPtrInt602, %cusan_gepPtrInt603, !dbg !256
  %cusan_isInvalid612 = lshr i64 %cusan_leastBits611, %cusan_shiftBaseSize610, !dbg !256
  %cusan_isInvalidCmp613 = icmp ugt i64 %cusan_isInvalid612, 0, !dbg !256
  %cusan_isInvalidZExt614 = zext i1 %cusan_isInvalidCmp613 to i64, !dbg !256
  %cusan_isInvalidShifted615 = shl i64 %cusan_isInvalidZExt614, 63, !dbg !256
  %cusan_newGEPInt616 = or i64 %cusan_gepPtrInt603, %cusan_isInvalidShifted615, !dbg !256
  %cusan_newGEP617 = inttoptr i64 %cusan_newGEPInt616 to ptr, !dbg !256
  %cusan_ptrInt2692 = ptrtoint ptr %cusan_newGEP617 to i64, !dbg !256
  %cusan_isInvalidPtr2693 = icmp uge i64 %cusan_ptrInt2692, -9223372036854775808, !dbg !256
  %cusan_rawPtrInt2694 = and i64 %cusan_ptrInt2692, -1152640029630136321, !dbg !256
  %cusan_rawPtr2695 = inttoptr i64 %cusan_rawPtrInt2694 to ptr, !dbg !256
  %cusan_isLocalShifted2696 = lshr i64 %cusan_ptrInt2692, 48, !dbg !256
  %cusan_isLocal2697 = and i64 %cusan_isLocalShifted2696, 1, !dbg !256
  %cusan_dynOff2698 = mul i64 %cusan_isLocal2697, 8, !dbg !256
  %cusan_dynOff2699 = add i64 %cusan_dynOff2698, 41, !dbg !256
  %cusan_ptrEpoch2700 = lshr i64 %cusan_ptrInt2692, 54, !dbg !256
  %cusan_ptrEpochCast2701 = trunc i64 %cusan_ptrEpoch2700 to i8, !dbg !256
  %cusan_isEpochInvalid2702 = icmp ugt i8 %cusan_ptrEpochCast2701, %cusan_epochRem, !dbg !256
  %cusan_isLocali12703 = trunc i64 %cusan_isLocal2697 to i1, !dbg !256
  %cusan_isEpochInvalidOrPtr2704 = and i1 %cusan_isEpochInvalid2702, %cusan_isLocali12703, !dbg !256
  %cusan_tagPart2705 = lshr i64 %cusan_ptrInt2692, %cusan_dynOff2699, !dbg !256
  %cusan_tag2706 = and i64 %cusan_tagPart2705, 63, !dbg !256
  %cusan_alignMask2707 = shl i64 8, %cusan_tag2706, !dbg !256
  %cusan_alignMask2708 = sub i64 %cusan_alignMask2707, 1, !dbg !256
  %cusan_alignMask2709 = xor i64 %cusan_alignMask2708, -1, !dbg !256
  %cusan_alignedPtrInt2710 = and i64 %cusan_rawPtrInt2694, %cusan_alignMask2709, !dbg !256
  %cusan_alignedPtr2711 = inttoptr i64 %cusan_alignedPtrInt2710 to ptr, !dbg !256
  %cusan_exactSize2712 = load i64, ptr %cusan_alignedPtr2711, align 8, !dbg !256
  %cusan_bound2713 = add i64 %cusan_rawPtrInt2694, 4, !dbg !256
  %cusan_sizeBound2714 = add i64 %cusan_alignedPtrInt2710, %cusan_exactSize2712, !dbg !256
  %cusan_isInvalid2715 = icmp ugt i64 %cusan_bound2713, %cusan_sizeBound2714, !dbg !256
  %cusan_accessOff2716 = sub i64 %cusan_rawPtrInt2694, %cusan_alignedPtrInt2710, !dbg !256
  %cusan_isInvalidLeft2717 = icmp slt i64 %cusan_accessOff2716, 8, !dbg !256
  %cusan_isInvalid2718 = or i1 %cusan_isInvalid2715, %cusan_isInvalidLeft2717, !dbg !256
  %cusan_isInvalidFinal2719 = or i1 %cusan_isInvalid2718, %cusan_isInvalidPtr2693, !dbg !256
  %cusan_isInvalidOrEpoch2720 = or i1 %cusan_isInvalidFinal2719, %cusan_isEpochInvalidOrPtr2704, !dbg !256
  br i1 %cusan_isInvalidOrEpoch2720, label %cusan_warn2721, label %mem.cont2722, !dbg !256, !prof !19

mem.cont2722:                                     ; preds = %cusan_warn2721, %mem.cont2691
  store float %406, ptr %cusan_rawPtr2695, align 4, !dbg !256, !tbaa !77, !cusan_instrumented !14
  %409 = add nuw nsw i32 %391, 256, !dbg !257
  %410 = icmp slt i32 %409, %374, !dbg !240
  br i1 %410, label %390, label %.loopexit128.loopexit, !dbg !241, !llvm.loop !258

.loopexit128.loopexit:                            ; preds = %mem.cont2722
  br label %.loopexit128, !dbg !260

.loopexit128:                                     ; preds = %.loopexit128.loopexit, %mem.cont2626
  tail call void @llvm.nvvm.barrier0(), !dbg !260
  br i1 %375, label %411, label %.loopexit127, !dbg !261

411:                                              ; preds = %.loopexit128
  %412 = getelementptr inbounds nuw i8, ptr %104, i64 80
  %cusan_lowerV2723 = ptrtoint ptr %412 to i64
  %413 = add i64 %cusan_lowerV2723, 8
  %cusan_isInvalidRight2724 = icmp ugt i64 %413, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2725 = sub i64 %cusan_lowerV2723, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2726 = icmp slt i64 %cusan_accessOff2725, 0
  %cusan_isInvalid2727 = or i1 %cusan_isInvalidRight2724, %cusan_isInvalidLeft2726
  br i1 %cusan_isInvalid2727, label %cusan_warn2728, label %mem.cont2729, !prof !19

mem.cont2729:                                     ; preds = %cusan_warn2728, %411
  %414 = load ptr, ptr %412, align 8, !tbaa !224
  %415 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %cusan_lowerV2730 = ptrtoint ptr %415 to i64
  %416 = add i64 %cusan_lowerV2730, 8
  %cusan_isInvalidRight2731 = icmp ugt i64 %416, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2732 = sub i64 %cusan_lowerV2730, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2733 = icmp slt i64 %cusan_accessOff2732, 0
  %cusan_isInvalid2734 = or i1 %cusan_isInvalidRight2731, %cusan_isInvalidLeft2733
  br i1 %cusan_isInvalid2734, label %cusan_warn2735, label %mem.cont2736, !prof !19

mem.cont2736:                                     ; preds = %cusan_warn2735, %mem.cont2729
  %417 = load ptr, ptr %415, align 8, !tbaa !246
  br label %418, !dbg !261

418:                                              ; preds = %mem.cont2829, %mem.cont2736
  %419 = phi i32 [ %14, %mem.cont2736 ], [ %426, %mem.cont2829 ]
  %420 = zext nneg i32 %419 to i64, !dbg !262
  %421 = getelementptr inbounds nuw float, ptr %414, i64 %420, !dbg !262
  %cusan_origPtrInt618 = ptrtoint ptr %414 to i64, !dbg !262
  %cusan_gepPtrInt619 = ptrtoint ptr %421 to i64, !dbg !262
  %cusan_isLocalShifted620 = lshr i64 %cusan_origPtrInt618, 48, !dbg !262
  %cusan_isLocal621 = and i64 %cusan_isLocalShifted620, 1, !dbg !262
  %cusan_dynOff622 = mul i64 %cusan_isLocal621, 8, !dbg !262
  %cusan_dynOff623 = add i64 %cusan_dynOff622, 41, !dbg !262
  %cusan_tagPart624 = lshr i64 %cusan_origPtrInt618, %cusan_dynOff623, !dbg !262
  %cusan_tag625 = and i64 %cusan_tagPart624, 63, !dbg !262
  %cusan_shiftBaseSize626 = add i64 %cusan_tag625, 3, !dbg !262
  %cusan_leastBits627 = xor i64 %cusan_origPtrInt618, %cusan_gepPtrInt619, !dbg !262
  %cusan_isInvalid628 = lshr i64 %cusan_leastBits627, %cusan_shiftBaseSize626, !dbg !262
  %cusan_isInvalidCmp629 = icmp ugt i64 %cusan_isInvalid628, 0, !dbg !262
  %cusan_isInvalidZExt630 = zext i1 %cusan_isInvalidCmp629 to i64, !dbg !262
  %cusan_isInvalidShifted631 = shl i64 %cusan_isInvalidZExt630, 63, !dbg !262
  %cusan_newGEPInt632 = or i64 %cusan_gepPtrInt619, %cusan_isInvalidShifted631, !dbg !262
  %cusan_newGEP633 = inttoptr i64 %cusan_newGEPInt632 to ptr, !dbg !262
  %cusan_ptrInt2737 = ptrtoint ptr %cusan_newGEP633 to i64, !dbg !262
  %cusan_isInvalidPtr2738 = icmp uge i64 %cusan_ptrInt2737, -9223372036854775808, !dbg !262
  %cusan_rawPtrInt2739 = and i64 %cusan_ptrInt2737, -1152640029630136321, !dbg !262
  %cusan_rawPtr2740 = inttoptr i64 %cusan_rawPtrInt2739 to ptr, !dbg !262
  %cusan_isLocalShifted2741 = lshr i64 %cusan_ptrInt2737, 48, !dbg !262
  %cusan_isLocal2742 = and i64 %cusan_isLocalShifted2741, 1, !dbg !262
  %cusan_dynOff2743 = mul i64 %cusan_isLocal2742, 8, !dbg !262
  %cusan_dynOff2744 = add i64 %cusan_dynOff2743, 41, !dbg !262
  %cusan_ptrEpoch2745 = lshr i64 %cusan_ptrInt2737, 54, !dbg !262
  %cusan_ptrEpochCast2746 = trunc i64 %cusan_ptrEpoch2745 to i8, !dbg !262
  %cusan_isEpochInvalid2747 = icmp ugt i8 %cusan_ptrEpochCast2746, %cusan_epochRem, !dbg !262
  %cusan_isLocali12748 = trunc i64 %cusan_isLocal2742 to i1, !dbg !262
  %cusan_isEpochInvalidOrPtr2749 = and i1 %cusan_isEpochInvalid2747, %cusan_isLocali12748, !dbg !262
  %cusan_tagPart2750 = lshr i64 %cusan_ptrInt2737, %cusan_dynOff2744, !dbg !262
  %cusan_tag2751 = and i64 %cusan_tagPart2750, 63, !dbg !262
  %cusan_alignMask2752 = shl i64 8, %cusan_tag2751, !dbg !262
  %cusan_alignMask2753 = sub i64 %cusan_alignMask2752, 1, !dbg !262
  %cusan_alignMask2754 = xor i64 %cusan_alignMask2753, -1, !dbg !262
  %cusan_alignedPtrInt2755 = and i64 %cusan_rawPtrInt2739, %cusan_alignMask2754, !dbg !262
  %cusan_alignedPtr2756 = inttoptr i64 %cusan_alignedPtrInt2755 to ptr, !dbg !262
  %cusan_exactSize2757 = load i64, ptr %cusan_alignedPtr2756, align 8, !dbg !262
  %cusan_bound2758 = add i64 %cusan_rawPtrInt2739, 4, !dbg !262
  %cusan_sizeBound2759 = add i64 %cusan_alignedPtrInt2755, %cusan_exactSize2757, !dbg !262
  %cusan_isInvalid2760 = icmp ugt i64 %cusan_bound2758, %cusan_sizeBound2759, !dbg !262
  %cusan_accessOff2761 = sub i64 %cusan_rawPtrInt2739, %cusan_alignedPtrInt2755, !dbg !262
  %cusan_isInvalidLeft2762 = icmp slt i64 %cusan_accessOff2761, 8, !dbg !262
  %cusan_isInvalid2763 = or i1 %cusan_isInvalid2760, %cusan_isInvalidLeft2762, !dbg !262
  %cusan_isInvalidFinal2764 = or i1 %cusan_isInvalid2763, %cusan_isInvalidPtr2738, !dbg !262
  %cusan_isInvalidOrEpoch2765 = or i1 %cusan_isInvalidFinal2764, %cusan_isEpochInvalidOrPtr2749, !dbg !262
  br i1 %cusan_isInvalidOrEpoch2765, label %cusan_warn2766, label %mem.cont2767, !dbg !262, !prof !19

mem.cont2767:                                     ; preds = %cusan_warn2766, %418
  %422 = load float, ptr %cusan_rawPtr2740, align 4, !dbg !262, !tbaa !77, !cusan_instrumented !14
  %423 = getelementptr inbounds nuw float, ptr %417, i64 %420, !dbg !263
  %cusan_origPtrInt634 = ptrtoint ptr %417 to i64, !dbg !263
  %cusan_gepPtrInt635 = ptrtoint ptr %423 to i64, !dbg !263
  %cusan_isLocalShifted636 = lshr i64 %cusan_origPtrInt634, 48, !dbg !263
  %cusan_isLocal637 = and i64 %cusan_isLocalShifted636, 1, !dbg !263
  %cusan_dynOff638 = mul i64 %cusan_isLocal637, 8, !dbg !263
  %cusan_dynOff639 = add i64 %cusan_dynOff638, 41, !dbg !263
  %cusan_tagPart640 = lshr i64 %cusan_origPtrInt634, %cusan_dynOff639, !dbg !263
  %cusan_tag641 = and i64 %cusan_tagPart640, 63, !dbg !263
  %cusan_shiftBaseSize642 = add i64 %cusan_tag641, 3, !dbg !263
  %cusan_leastBits643 = xor i64 %cusan_origPtrInt634, %cusan_gepPtrInt635, !dbg !263
  %cusan_isInvalid644 = lshr i64 %cusan_leastBits643, %cusan_shiftBaseSize642, !dbg !263
  %cusan_isInvalidCmp645 = icmp ugt i64 %cusan_isInvalid644, 0, !dbg !263
  %cusan_isInvalidZExt646 = zext i1 %cusan_isInvalidCmp645 to i64, !dbg !263
  %cusan_isInvalidShifted647 = shl i64 %cusan_isInvalidZExt646, 63, !dbg !263
  %cusan_newGEPInt648 = or i64 %cusan_gepPtrInt635, %cusan_isInvalidShifted647, !dbg !263
  %cusan_newGEP649 = inttoptr i64 %cusan_newGEPInt648 to ptr, !dbg !263
  %cusan_ptrInt2768 = ptrtoint ptr %423 to i64, !dbg !263
  %cusan_isInvalidPtr2769 = icmp uge i64 %cusan_ptrInt2768, -9223372036854775808, !dbg !263
  %cusan_rawPtrInt2770 = and i64 %cusan_ptrInt2768, -1152640029630136321, !dbg !263
  %cusan_rawPtr2771 = inttoptr i64 %cusan_rawPtrInt2770 to ptr, !dbg !263
  %cusan_isLocalShifted2772 = lshr i64 %cusan_ptrInt2768, 48, !dbg !263
  %cusan_isLocal2773 = and i64 %cusan_isLocalShifted2772, 1, !dbg !263
  %cusan_dynOff2774 = mul i64 %cusan_isLocal2773, 8, !dbg !263
  %cusan_dynOff2775 = add i64 %cusan_dynOff2774, 41, !dbg !263
  %cusan_ptrEpoch2776 = lshr i64 %cusan_ptrInt2768, 54, !dbg !263
  %cusan_ptrEpochCast2777 = trunc i64 %cusan_ptrEpoch2776 to i8, !dbg !263
  %cusan_isEpochInvalid2778 = icmp ugt i8 %cusan_ptrEpochCast2777, %cusan_epochRem, !dbg !263
  %cusan_isLocali12779 = trunc i64 %cusan_isLocal2773 to i1, !dbg !263
  %cusan_isEpochInvalidOrPtr2780 = and i1 %cusan_isEpochInvalid2778, %cusan_isLocali12779, !dbg !263
  %cusan_tagPart2781 = lshr i64 %cusan_ptrInt2768, %cusan_dynOff2775, !dbg !263
  %cusan_tag2782 = and i64 %cusan_tagPart2781, 63, !dbg !263
  %cusan_alignMask2783 = shl i64 8, %cusan_tag2782, !dbg !263
  %cusan_alignMask2784 = sub i64 %cusan_alignMask2783, 1, !dbg !263
  %cusan_alignMask2785 = xor i64 %cusan_alignMask2784, -1, !dbg !263
  %cusan_alignedPtrInt2786 = and i64 %cusan_rawPtrInt2770, %cusan_alignMask2785, !dbg !263
  %cusan_alignedPtr2787 = inttoptr i64 %cusan_alignedPtrInt2786 to ptr, !dbg !263
  %cusan_exactSize2788 = load i64, ptr %cusan_alignedPtr2787, align 8, !dbg !263
  %cusan_bound2789 = add i64 %cusan_rawPtrInt2770, 4, !dbg !263
  %cusan_sizeBound2790 = add i64 %cusan_alignedPtrInt2786, %cusan_exactSize2788, !dbg !263
  %cusan_isInvalid2791 = icmp ugt i64 %cusan_bound2789, %cusan_sizeBound2790, !dbg !263
  %cusan_accessOff2792 = sub i64 %cusan_rawPtrInt2770, %cusan_alignedPtrInt2786, !dbg !263
  %cusan_isInvalidLeft2793 = icmp slt i64 %cusan_accessOff2792, 8, !dbg !263
  %cusan_isInvalid2794 = or i1 %cusan_isInvalid2791, %cusan_isInvalidLeft2793, !dbg !263
  %cusan_isInvalidFinal2795 = or i1 %cusan_isInvalid2794, %cusan_isInvalidPtr2769, !dbg !263
  %cusan_isInvalidOrEpoch2796 = or i1 %cusan_isInvalidFinal2795, %cusan_isEpochInvalidOrPtr2780, !dbg !263
  br i1 %cusan_isInvalidOrEpoch2796, label %cusan_warn2797, label %mem.cont2798, !dbg !263, !prof !19

mem.cont2798:                                     ; preds = %cusan_warn2797, %mem.cont2767
  %424 = load float, ptr %cusan_rawPtr2771, align 4, !dbg !263, !tbaa !77, !cusan_instrumented !14
  %425 = fsub contract float %422, %424, !dbg !264
  %cusan_ptrInt2799 = ptrtoint ptr %cusan_newGEP649 to i64, !dbg !265
  %cusan_isInvalidPtr2800 = icmp uge i64 %cusan_ptrInt2799, -9223372036854775808, !dbg !265
  %cusan_rawPtrInt2801 = and i64 %cusan_ptrInt2799, -1152640029630136321, !dbg !265
  %cusan_rawPtr2802 = inttoptr i64 %cusan_rawPtrInt2801 to ptr, !dbg !265
  %cusan_isLocalShifted2803 = lshr i64 %cusan_ptrInt2799, 48, !dbg !265
  %cusan_isLocal2804 = and i64 %cusan_isLocalShifted2803, 1, !dbg !265
  %cusan_dynOff2805 = mul i64 %cusan_isLocal2804, 8, !dbg !265
  %cusan_dynOff2806 = add i64 %cusan_dynOff2805, 41, !dbg !265
  %cusan_ptrEpoch2807 = lshr i64 %cusan_ptrInt2799, 54, !dbg !265
  %cusan_ptrEpochCast2808 = trunc i64 %cusan_ptrEpoch2807 to i8, !dbg !265
  %cusan_isEpochInvalid2809 = icmp ugt i8 %cusan_ptrEpochCast2808, %cusan_epochRem, !dbg !265
  %cusan_isLocali12810 = trunc i64 %cusan_isLocal2804 to i1, !dbg !265
  %cusan_isEpochInvalidOrPtr2811 = and i1 %cusan_isEpochInvalid2809, %cusan_isLocali12810, !dbg !265
  %cusan_tagPart2812 = lshr i64 %cusan_ptrInt2799, %cusan_dynOff2806, !dbg !265
  %cusan_tag2813 = and i64 %cusan_tagPart2812, 63, !dbg !265
  %cusan_alignMask2814 = shl i64 8, %cusan_tag2813, !dbg !265
  %cusan_alignMask2815 = sub i64 %cusan_alignMask2814, 1, !dbg !265
  %cusan_alignMask2816 = xor i64 %cusan_alignMask2815, -1, !dbg !265
  %cusan_alignedPtrInt2817 = and i64 %cusan_rawPtrInt2801, %cusan_alignMask2816, !dbg !265
  %cusan_alignedPtr2818 = inttoptr i64 %cusan_alignedPtrInt2817 to ptr, !dbg !265
  %cusan_exactSize2819 = load i64, ptr %cusan_alignedPtr2818, align 8, !dbg !265
  %cusan_bound2820 = add i64 %cusan_rawPtrInt2801, 4, !dbg !265
  %cusan_sizeBound2821 = add i64 %cusan_alignedPtrInt2817, %cusan_exactSize2819, !dbg !265
  %cusan_isInvalid2822 = icmp ugt i64 %cusan_bound2820, %cusan_sizeBound2821, !dbg !265
  %cusan_accessOff2823 = sub i64 %cusan_rawPtrInt2801, %cusan_alignedPtrInt2817, !dbg !265
  %cusan_isInvalidLeft2824 = icmp slt i64 %cusan_accessOff2823, 8, !dbg !265
  %cusan_isInvalid2825 = or i1 %cusan_isInvalid2822, %cusan_isInvalidLeft2824, !dbg !265
  %cusan_isInvalidFinal2826 = or i1 %cusan_isInvalid2825, %cusan_isInvalidPtr2800, !dbg !265
  %cusan_isInvalidOrEpoch2827 = or i1 %cusan_isInvalidFinal2826, %cusan_isEpochInvalidOrPtr2811, !dbg !265
  br i1 %cusan_isInvalidOrEpoch2827, label %cusan_warn2828, label %mem.cont2829, !dbg !265, !prof !19

mem.cont2829:                                     ; preds = %cusan_warn2828, %mem.cont2798
  store float %425, ptr %cusan_rawPtr2802, align 4, !dbg !265, !tbaa !77, !cusan_instrumented !14
  %426 = add nuw nsw i32 %419, 256, !dbg !266
  %427 = icmp slt i32 %426, %374, !dbg !267
  br i1 %427, label %418, label %.loopexit127.loopexit, !dbg !261, !llvm.loop !268

.loopexit127.loopexit:                            ; preds = %mem.cont2829
  br label %.loopexit127, !dbg !270

.loopexit127:                                     ; preds = %.loopexit127.loopexit, %.loopexit128
  tail call void @llvm.nvvm.barrier0(), !dbg !270
  %cusan_isInvalidRight2830 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 332) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2831 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 332) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2832 = or i1 %cusan_isInvalidRight2830, %cusan_isInvalidLeft2831
  br i1 %cusan_isInvalid2832, label %cusan_warn2833, label %mem.cont2834, !prof !19

mem.cont2834:                                     ; preds = %cusan_warn2833, %.loopexit127
  %428 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 332), align 4, !tbaa !242
  %429 = freeze i32 %428, !dbg !271
  %430 = icmp slt i32 %14, %429, !dbg !272
  br i1 %430, label %431, label %.loopexit126, !dbg !273

431:                                              ; preds = %mem.cont2834
  %432 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %433 = icmp sgt i32 %374, 0
  br label %434, !dbg !273

434:                                              ; preds = %.loopexit125, %431
  %435 = phi i32 [ %14, %431 ], [ %449, %.loopexit125 ]
  %436 = add nsw i32 %435, %374
  br i1 %433, label %437, label %.loopexit125, !dbg !274

437:                                              ; preds = %434
  %cusan_lowerV2835 = ptrtoint ptr %432 to i64
  %438 = add i64 %cusan_lowerV2835, 8
  %cusan_isInvalidRight2836 = icmp ugt i64 %438, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2837 = sub i64 %cusan_lowerV2835, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2838 = icmp slt i64 %cusan_accessOff2837, 0
  %cusan_isInvalid2839 = or i1 %cusan_isInvalidRight2836, %cusan_isInvalidLeft2838
  br i1 %cusan_isInvalid2839, label %cusan_warn2840, label %mem.cont2841, !prof !19

mem.cont2841:                                     ; preds = %cusan_warn2840, %437
  %439 = load ptr, ptr %432, align 8, !tbaa !246
  br label %440, !dbg !274

440:                                              ; preds = %mem.cont2903, %mem.cont2841
  %441 = phi float [ 0.000000e+00, %mem.cont2841 ], [ %446, %mem.cont2903 ]
  %442 = phi i32 [ %435, %mem.cont2841 ], [ %447, %mem.cont2903 ]
  %443 = sext i32 %442 to i64, !dbg !275
  %444 = getelementptr inbounds float, ptr %439, i64 %443, !dbg !275
  %cusan_origPtrInt650 = ptrtoint ptr %439 to i64, !dbg !275
  %cusan_gepPtrInt651 = ptrtoint ptr %444 to i64, !dbg !275
  %cusan_isLocalShifted652 = lshr i64 %cusan_origPtrInt650, 48, !dbg !275
  %cusan_isLocal653 = and i64 %cusan_isLocalShifted652, 1, !dbg !275
  %cusan_dynOff654 = mul i64 %cusan_isLocal653, 8, !dbg !275
  %cusan_dynOff655 = add i64 %cusan_dynOff654, 41, !dbg !275
  %cusan_tagPart656 = lshr i64 %cusan_origPtrInt650, %cusan_dynOff655, !dbg !275
  %cusan_tag657 = and i64 %cusan_tagPart656, 63, !dbg !275
  %cusan_shiftBaseSize658 = add i64 %cusan_tag657, 3, !dbg !275
  %cusan_leastBits659 = xor i64 %cusan_origPtrInt650, %cusan_gepPtrInt651, !dbg !275
  %cusan_isInvalid660 = lshr i64 %cusan_leastBits659, %cusan_shiftBaseSize658, !dbg !275
  %cusan_isInvalidCmp661 = icmp ugt i64 %cusan_isInvalid660, 0, !dbg !275
  %cusan_isInvalidZExt662 = zext i1 %cusan_isInvalidCmp661 to i64, !dbg !275
  %cusan_isInvalidShifted663 = shl i64 %cusan_isInvalidZExt662, 63, !dbg !275
  %cusan_newGEPInt664 = or i64 %cusan_gepPtrInt651, %cusan_isInvalidShifted663, !dbg !275
  %cusan_newGEP665 = inttoptr i64 %cusan_newGEPInt664 to ptr, !dbg !275
  %cusan_ptrInt2842 = ptrtoint ptr %444 to i64, !dbg !275
  %cusan_isInvalidPtr2843 = icmp uge i64 %cusan_ptrInt2842, -9223372036854775808, !dbg !275
  %cusan_rawPtrInt2844 = and i64 %cusan_ptrInt2842, -1152640029630136321, !dbg !275
  %cusan_rawPtr2845 = inttoptr i64 %cusan_rawPtrInt2844 to ptr, !dbg !275
  %cusan_isLocalShifted2846 = lshr i64 %cusan_ptrInt2842, 48, !dbg !275
  %cusan_isLocal2847 = and i64 %cusan_isLocalShifted2846, 1, !dbg !275
  %cusan_dynOff2848 = mul i64 %cusan_isLocal2847, 8, !dbg !275
  %cusan_dynOff2849 = add i64 %cusan_dynOff2848, 41, !dbg !275
  %cusan_ptrEpoch2850 = lshr i64 %cusan_ptrInt2842, 54, !dbg !275
  %cusan_ptrEpochCast2851 = trunc i64 %cusan_ptrEpoch2850 to i8, !dbg !275
  %cusan_isEpochInvalid2852 = icmp ugt i8 %cusan_ptrEpochCast2851, %cusan_epochRem, !dbg !275
  %cusan_isLocali12853 = trunc i64 %cusan_isLocal2847 to i1, !dbg !275
  %cusan_isEpochInvalidOrPtr2854 = and i1 %cusan_isEpochInvalid2852, %cusan_isLocali12853, !dbg !275
  %cusan_tagPart2855 = lshr i64 %cusan_ptrInt2842, %cusan_dynOff2849, !dbg !275
  %cusan_tag2856 = and i64 %cusan_tagPart2855, 63, !dbg !275
  %cusan_alignMask2857 = shl i64 8, %cusan_tag2856, !dbg !275
  %cusan_alignMask2858 = sub i64 %cusan_alignMask2857, 1, !dbg !275
  %cusan_alignMask2859 = xor i64 %cusan_alignMask2858, -1, !dbg !275
  %cusan_alignedPtrInt2860 = and i64 %cusan_rawPtrInt2844, %cusan_alignMask2859, !dbg !275
  %cusan_alignedPtr2861 = inttoptr i64 %cusan_alignedPtrInt2860 to ptr, !dbg !275
  %cusan_exactSize2862 = load i64, ptr %cusan_alignedPtr2861, align 8, !dbg !275
  %cusan_bound2863 = add i64 %cusan_rawPtrInt2844, 4, !dbg !275
  %cusan_sizeBound2864 = add i64 %cusan_alignedPtrInt2860, %cusan_exactSize2862, !dbg !275
  %cusan_isInvalid2865 = icmp ugt i64 %cusan_bound2863, %cusan_sizeBound2864, !dbg !275
  %cusan_accessOff2866 = sub i64 %cusan_rawPtrInt2844, %cusan_alignedPtrInt2860, !dbg !275
  %cusan_isInvalidLeft2867 = icmp slt i64 %cusan_accessOff2866, 8, !dbg !275
  %cusan_isInvalid2868 = or i1 %cusan_isInvalid2865, %cusan_isInvalidLeft2867, !dbg !275
  %cusan_isInvalidFinal2869 = or i1 %cusan_isInvalid2868, %cusan_isInvalidPtr2843, !dbg !275
  %cusan_isInvalidOrEpoch2870 = or i1 %cusan_isInvalidFinal2869, %cusan_isEpochInvalidOrPtr2854, !dbg !275
  br i1 %cusan_isInvalidOrEpoch2870, label %cusan_warn2871, label %mem.cont2872, !dbg !275, !prof !19

mem.cont2872:                                     ; preds = %cusan_warn2871, %440
  %445 = load float, ptr %cusan_rawPtr2845, align 4, !dbg !275, !tbaa !77, !cusan_instrumented !14
  %446 = fadd contract float %441, %445, !dbg !276
  %cusan_ptrInt2873 = ptrtoint ptr %cusan_newGEP665 to i64, !dbg !277
  %cusan_isInvalidPtr2874 = icmp uge i64 %cusan_ptrInt2873, -9223372036854775808, !dbg !277
  %cusan_rawPtrInt2875 = and i64 %cusan_ptrInt2873, -1152640029630136321, !dbg !277
  %cusan_rawPtr2876 = inttoptr i64 %cusan_rawPtrInt2875 to ptr, !dbg !277
  %cusan_isLocalShifted2877 = lshr i64 %cusan_ptrInt2873, 48, !dbg !277
  %cusan_isLocal2878 = and i64 %cusan_isLocalShifted2877, 1, !dbg !277
  %cusan_dynOff2879 = mul i64 %cusan_isLocal2878, 8, !dbg !277
  %cusan_dynOff2880 = add i64 %cusan_dynOff2879, 41, !dbg !277
  %cusan_ptrEpoch2881 = lshr i64 %cusan_ptrInt2873, 54, !dbg !277
  %cusan_ptrEpochCast2882 = trunc i64 %cusan_ptrEpoch2881 to i8, !dbg !277
  %cusan_isEpochInvalid2883 = icmp ugt i8 %cusan_ptrEpochCast2882, %cusan_epochRem, !dbg !277
  %cusan_isLocali12884 = trunc i64 %cusan_isLocal2878 to i1, !dbg !277
  %cusan_isEpochInvalidOrPtr2885 = and i1 %cusan_isEpochInvalid2883, %cusan_isLocali12884, !dbg !277
  %cusan_tagPart2886 = lshr i64 %cusan_ptrInt2873, %cusan_dynOff2880, !dbg !277
  %cusan_tag2887 = and i64 %cusan_tagPart2886, 63, !dbg !277
  %cusan_alignMask2888 = shl i64 8, %cusan_tag2887, !dbg !277
  %cusan_alignMask2889 = sub i64 %cusan_alignMask2888, 1, !dbg !277
  %cusan_alignMask2890 = xor i64 %cusan_alignMask2889, -1, !dbg !277
  %cusan_alignedPtrInt2891 = and i64 %cusan_rawPtrInt2875, %cusan_alignMask2890, !dbg !277
  %cusan_alignedPtr2892 = inttoptr i64 %cusan_alignedPtrInt2891 to ptr, !dbg !277
  %cusan_exactSize2893 = load i64, ptr %cusan_alignedPtr2892, align 8, !dbg !277
  %cusan_bound2894 = add i64 %cusan_rawPtrInt2875, 4, !dbg !277
  %cusan_sizeBound2895 = add i64 %cusan_alignedPtrInt2891, %cusan_exactSize2893, !dbg !277
  %cusan_isInvalid2896 = icmp ugt i64 %cusan_bound2894, %cusan_sizeBound2895, !dbg !277
  %cusan_accessOff2897 = sub i64 %cusan_rawPtrInt2875, %cusan_alignedPtrInt2891, !dbg !277
  %cusan_isInvalidLeft2898 = icmp slt i64 %cusan_accessOff2897, 8, !dbg !277
  %cusan_isInvalid2899 = or i1 %cusan_isInvalid2896, %cusan_isInvalidLeft2898, !dbg !277
  %cusan_isInvalidFinal2900 = or i1 %cusan_isInvalid2899, %cusan_isInvalidPtr2874, !dbg !277
  %cusan_isInvalidOrEpoch2901 = or i1 %cusan_isInvalidFinal2900, %cusan_isEpochInvalidOrPtr2885, !dbg !277
  br i1 %cusan_isInvalidOrEpoch2901, label %cusan_warn2902, label %mem.cont2903, !dbg !277, !prof !19

mem.cont2903:                                     ; preds = %cusan_warn2902, %mem.cont2872
  store float %446, ptr %cusan_rawPtr2876, align 4, !dbg !277, !tbaa !77, !cusan_instrumented !14
  %447 = add nsw i32 %442, %429, !dbg !278
  %448 = icmp slt i32 %447, %436, !dbg !279
  br i1 %448, label %440, label %.loopexit125.loopexit, !dbg !274, !llvm.loop !280

.loopexit125.loopexit:                            ; preds = %mem.cont2903
  br label %.loopexit125, !dbg !282

.loopexit125:                                     ; preds = %.loopexit125.loopexit, %434
  %449 = add nuw nsw i32 %435, 256, !dbg !282
  %450 = icmp slt i32 %449, %429, !dbg !272
  br i1 %450, label %434, label %.loopexit126.loopexit, !dbg !273, !llvm.loop !283

.loopexit126.loopexit:                            ; preds = %.loopexit125
  br label %.loopexit126, !dbg !285

.loopexit126:                                     ; preds = %.loopexit126.loopexit, %mem.cont2834
  tail call void @llvm.nvvm.barrier0(), !dbg !285
  %cusan_isInvalidRight2904 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 356) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2905 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 356) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2906 = or i1 %cusan_isInvalidRight2904, %cusan_isInvalidLeft2905
  br i1 %cusan_isInvalid2906, label %cusan_warn2907, label %mem.cont2908, !prof !19

mem.cont2908:                                     ; preds = %cusan_warn2907, %.loopexit126
  %451 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 356), align 4, !tbaa !286
  %452 = icmp slt i32 %14, %451, !dbg !287
  br i1 %452, label %453, label %.loopexit124, !dbg !288

453:                                              ; preds = %mem.cont2908
  %cusan_isInvalidRight2909 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 348) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2910 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 348) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2911 = or i1 %cusan_isInvalidRight2909, %cusan_isInvalidLeft2910
  br i1 %cusan_isInvalid2911, label %cusan_warn2912, label %mem.cont2913, !prof !19

mem.cont2913:                                     ; preds = %cusan_warn2912, %453
  %454 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 348), align 4, !tbaa !289
  %455 = freeze i32 %454, !dbg !290
  %cusan_isInvalidRight2914 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 364) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2915 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 364) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2916 = or i1 %cusan_isInvalidRight2914, %cusan_isInvalidLeft2915
  br i1 %cusan_isInvalid2916, label %cusan_warn2917, label %mem.cont2918, !prof !19

mem.cont2918:                                     ; preds = %cusan_warn2917, %mem.cont2913
  %456 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 364), align 4, !tbaa !291
  %cusan_isInvalidRight2919 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 372) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft2920 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 372) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid2921 = or i1 %cusan_isInvalidRight2919, %cusan_isInvalidLeft2920
  br i1 %cusan_isInvalid2921, label %cusan_warn2922, label %mem.cont2923, !prof !19

mem.cont2923:                                     ; preds = %cusan_warn2922, %mem.cont2918
  %457 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 372), align 4, !tbaa !292
  %458 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %cusan_lowerV2924 = ptrtoint ptr %458 to i64
  %459 = add i64 %cusan_lowerV2924, 8
  %cusan_isInvalidRight2925 = icmp ugt i64 %459, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2926 = sub i64 %cusan_lowerV2924, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2927 = icmp slt i64 %cusan_accessOff2926, 0
  %cusan_isInvalid2928 = or i1 %cusan_isInvalidRight2925, %cusan_isInvalidLeft2927
  br i1 %cusan_isInvalid2928, label %cusan_warn2929, label %mem.cont2930, !prof !19

mem.cont2930:                                     ; preds = %cusan_warn2929, %mem.cont2923
  %460 = load ptr, ptr %458, align 8, !tbaa !246
  %461 = add i32 %456, -2, !dbg !288
  %462 = getelementptr inbounds nuw i8, ptr %104, i64 96
  %cusan_lowerV2931 = ptrtoint ptr %462 to i64
  %463 = add i64 %cusan_lowerV2931, 8
  %cusan_isInvalidRight2932 = icmp ugt i64 %463, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff2933 = sub i64 %cusan_lowerV2931, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft2934 = icmp slt i64 %cusan_accessOff2933, 0
  %cusan_isInvalid2935 = or i1 %cusan_isInvalidRight2932, %cusan_isInvalidLeft2934
  br i1 %cusan_isInvalid2935, label %cusan_warn2936, label %mem.cont2937, !prof !19

mem.cont2937:                                     ; preds = %cusan_warn2936, %mem.cont2930
  %464 = load ptr, ptr %462, align 8, !tbaa !293
  %465 = add i32 %457, -1
  br label %466, !dbg !288

466:                                              ; preds = %mem.cont2999, %mem.cont2937
  %467 = phi i32 [ %14, %mem.cont2937 ], [ %485, %mem.cont2999 ]
  %468 = add nuw nsw i32 %467, 1, !dbg !294
  %469 = sdiv i32 %468, %455, !dbg !290
  %470 = mul i32 %469, %455, !dbg !295
  %471 = sub i32 %468, %470, !dbg !295
  %472 = icmp eq i32 %468, %470, !dbg !296
  %473 = select i1 %472, i32 %455, i32 %471, !dbg !296
  %474 = sext i1 %472 to i32, !dbg !296
  %475 = add i32 %465, %469, !dbg !297
  %476 = add i32 %475, %474, !dbg !298
  %477 = mul nsw i32 %476, %429, !dbg !299
  %478 = add i32 %461, %473
  %479 = add nsw i32 %478, %477, !dbg !300
  %480 = sext i32 %479 to i64, !dbg !301
  %481 = getelementptr inbounds float, ptr %460, i64 %480, !dbg !301
  %cusan_origPtrInt666 = ptrtoint ptr %460 to i64, !dbg !301
  %cusan_gepPtrInt667 = ptrtoint ptr %481 to i64, !dbg !301
  %cusan_isLocalShifted668 = lshr i64 %cusan_origPtrInt666, 48, !dbg !301
  %cusan_isLocal669 = and i64 %cusan_isLocalShifted668, 1, !dbg !301
  %cusan_dynOff670 = mul i64 %cusan_isLocal669, 8, !dbg !301
  %cusan_dynOff671 = add i64 %cusan_dynOff670, 41, !dbg !301
  %cusan_tagPart672 = lshr i64 %cusan_origPtrInt666, %cusan_dynOff671, !dbg !301
  %cusan_tag673 = and i64 %cusan_tagPart672, 63, !dbg !301
  %cusan_shiftBaseSize674 = add i64 %cusan_tag673, 3, !dbg !301
  %cusan_leastBits675 = xor i64 %cusan_origPtrInt666, %cusan_gepPtrInt667, !dbg !301
  %cusan_isInvalid676 = lshr i64 %cusan_leastBits675, %cusan_shiftBaseSize674, !dbg !301
  %cusan_isInvalidCmp677 = icmp ugt i64 %cusan_isInvalid676, 0, !dbg !301
  %cusan_isInvalidZExt678 = zext i1 %cusan_isInvalidCmp677 to i64, !dbg !301
  %cusan_isInvalidShifted679 = shl i64 %cusan_isInvalidZExt678, 63, !dbg !301
  %cusan_newGEPInt680 = or i64 %cusan_gepPtrInt667, %cusan_isInvalidShifted679, !dbg !301
  %cusan_newGEP681 = inttoptr i64 %cusan_newGEPInt680 to ptr, !dbg !301
  %cusan_ptrInt2938 = ptrtoint ptr %cusan_newGEP681 to i64, !dbg !301
  %cusan_isInvalidPtr2939 = icmp uge i64 %cusan_ptrInt2938, -9223372036854775808, !dbg !301
  %cusan_rawPtrInt2940 = and i64 %cusan_ptrInt2938, -1152640029630136321, !dbg !301
  %cusan_rawPtr2941 = inttoptr i64 %cusan_rawPtrInt2940 to ptr, !dbg !301
  %cusan_isLocalShifted2942 = lshr i64 %cusan_ptrInt2938, 48, !dbg !301
  %cusan_isLocal2943 = and i64 %cusan_isLocalShifted2942, 1, !dbg !301
  %cusan_dynOff2944 = mul i64 %cusan_isLocal2943, 8, !dbg !301
  %cusan_dynOff2945 = add i64 %cusan_dynOff2944, 41, !dbg !301
  %cusan_ptrEpoch2946 = lshr i64 %cusan_ptrInt2938, 54, !dbg !301
  %cusan_ptrEpochCast2947 = trunc i64 %cusan_ptrEpoch2946 to i8, !dbg !301
  %cusan_isEpochInvalid2948 = icmp ugt i8 %cusan_ptrEpochCast2947, %cusan_epochRem, !dbg !301
  %cusan_isLocali12949 = trunc i64 %cusan_isLocal2943 to i1, !dbg !301
  %cusan_isEpochInvalidOrPtr2950 = and i1 %cusan_isEpochInvalid2948, %cusan_isLocali12949, !dbg !301
  %cusan_tagPart2951 = lshr i64 %cusan_ptrInt2938, %cusan_dynOff2945, !dbg !301
  %cusan_tag2952 = and i64 %cusan_tagPart2951, 63, !dbg !301
  %cusan_alignMask2953 = shl i64 8, %cusan_tag2952, !dbg !301
  %cusan_alignMask2954 = sub i64 %cusan_alignMask2953, 1, !dbg !301
  %cusan_alignMask2955 = xor i64 %cusan_alignMask2954, -1, !dbg !301
  %cusan_alignedPtrInt2956 = and i64 %cusan_rawPtrInt2940, %cusan_alignMask2955, !dbg !301
  %cusan_alignedPtr2957 = inttoptr i64 %cusan_alignedPtrInt2956 to ptr, !dbg !301
  %cusan_exactSize2958 = load i64, ptr %cusan_alignedPtr2957, align 8, !dbg !301
  %cusan_bound2959 = add i64 %cusan_rawPtrInt2940, 4, !dbg !301
  %cusan_sizeBound2960 = add i64 %cusan_alignedPtrInt2956, %cusan_exactSize2958, !dbg !301
  %cusan_isInvalid2961 = icmp ugt i64 %cusan_bound2959, %cusan_sizeBound2960, !dbg !301
  %cusan_accessOff2962 = sub i64 %cusan_rawPtrInt2940, %cusan_alignedPtrInt2956, !dbg !301
  %cusan_isInvalidLeft2963 = icmp slt i64 %cusan_accessOff2962, 8, !dbg !301
  %cusan_isInvalid2964 = or i1 %cusan_isInvalid2961, %cusan_isInvalidLeft2963, !dbg !301
  %cusan_isInvalidFinal2965 = or i1 %cusan_isInvalid2964, %cusan_isInvalidPtr2939, !dbg !301
  %cusan_isInvalidOrEpoch2966 = or i1 %cusan_isInvalidFinal2965, %cusan_isEpochInvalidOrPtr2950, !dbg !301
  br i1 %cusan_isInvalidOrEpoch2966, label %cusan_warn2967, label %mem.cont2968, !dbg !301, !prof !19

mem.cont2968:                                     ; preds = %cusan_warn2967, %466
  %482 = load float, ptr %cusan_rawPtr2941, align 4, !dbg !301, !tbaa !77, !cusan_instrumented !14
  %483 = zext nneg i32 %467 to i64, !dbg !302
  %484 = getelementptr inbounds nuw float, ptr %464, i64 %483, !dbg !302
  %cusan_origPtrInt682 = ptrtoint ptr %464 to i64, !dbg !303
  %cusan_gepPtrInt683 = ptrtoint ptr %484 to i64, !dbg !303
  %cusan_isLocalShifted684 = lshr i64 %cusan_origPtrInt682, 48, !dbg !303
  %cusan_isLocal685 = and i64 %cusan_isLocalShifted684, 1, !dbg !303
  %cusan_dynOff686 = mul i64 %cusan_isLocal685, 8, !dbg !303
  %cusan_dynOff687 = add i64 %cusan_dynOff686, 41, !dbg !303
  %cusan_tagPart688 = lshr i64 %cusan_origPtrInt682, %cusan_dynOff687, !dbg !303
  %cusan_tag689 = and i64 %cusan_tagPart688, 63, !dbg !303
  %cusan_shiftBaseSize690 = add i64 %cusan_tag689, 3, !dbg !303
  %cusan_leastBits691 = xor i64 %cusan_origPtrInt682, %cusan_gepPtrInt683, !dbg !303
  %cusan_isInvalid692 = lshr i64 %cusan_leastBits691, %cusan_shiftBaseSize690, !dbg !303
  %cusan_isInvalidCmp693 = icmp ugt i64 %cusan_isInvalid692, 0, !dbg !303
  %cusan_isInvalidZExt694 = zext i1 %cusan_isInvalidCmp693 to i64, !dbg !303
  %cusan_isInvalidShifted695 = shl i64 %cusan_isInvalidZExt694, 63, !dbg !303
  %cusan_newGEPInt696 = or i64 %cusan_gepPtrInt683, %cusan_isInvalidShifted695, !dbg !303
  %cusan_newGEP697 = inttoptr i64 %cusan_newGEPInt696 to ptr, !dbg !303
  %cusan_ptrInt2969 = ptrtoint ptr %cusan_newGEP697 to i64, !dbg !303
  %cusan_isInvalidPtr2970 = icmp uge i64 %cusan_ptrInt2969, -9223372036854775808, !dbg !303
  %cusan_rawPtrInt2971 = and i64 %cusan_ptrInt2969, -1152640029630136321, !dbg !303
  %cusan_rawPtr2972 = inttoptr i64 %cusan_rawPtrInt2971 to ptr, !dbg !303
  %cusan_isLocalShifted2973 = lshr i64 %cusan_ptrInt2969, 48, !dbg !303
  %cusan_isLocal2974 = and i64 %cusan_isLocalShifted2973, 1, !dbg !303
  %cusan_dynOff2975 = mul i64 %cusan_isLocal2974, 8, !dbg !303
  %cusan_dynOff2976 = add i64 %cusan_dynOff2975, 41, !dbg !303
  %cusan_ptrEpoch2977 = lshr i64 %cusan_ptrInt2969, 54, !dbg !303
  %cusan_ptrEpochCast2978 = trunc i64 %cusan_ptrEpoch2977 to i8, !dbg !303
  %cusan_isEpochInvalid2979 = icmp ugt i8 %cusan_ptrEpochCast2978, %cusan_epochRem, !dbg !303
  %cusan_isLocali12980 = trunc i64 %cusan_isLocal2974 to i1, !dbg !303
  %cusan_isEpochInvalidOrPtr2981 = and i1 %cusan_isEpochInvalid2979, %cusan_isLocali12980, !dbg !303
  %cusan_tagPart2982 = lshr i64 %cusan_ptrInt2969, %cusan_dynOff2976, !dbg !303
  %cusan_tag2983 = and i64 %cusan_tagPart2982, 63, !dbg !303
  %cusan_alignMask2984 = shl i64 8, %cusan_tag2983, !dbg !303
  %cusan_alignMask2985 = sub i64 %cusan_alignMask2984, 1, !dbg !303
  %cusan_alignMask2986 = xor i64 %cusan_alignMask2985, -1, !dbg !303
  %cusan_alignedPtrInt2987 = and i64 %cusan_rawPtrInt2971, %cusan_alignMask2986, !dbg !303
  %cusan_alignedPtr2988 = inttoptr i64 %cusan_alignedPtrInt2987 to ptr, !dbg !303
  %cusan_exactSize2989 = load i64, ptr %cusan_alignedPtr2988, align 8, !dbg !303
  %cusan_bound2990 = add i64 %cusan_rawPtrInt2971, 4, !dbg !303
  %cusan_sizeBound2991 = add i64 %cusan_alignedPtrInt2987, %cusan_exactSize2989, !dbg !303
  %cusan_isInvalid2992 = icmp ugt i64 %cusan_bound2990, %cusan_sizeBound2991, !dbg !303
  %cusan_accessOff2993 = sub i64 %cusan_rawPtrInt2971, %cusan_alignedPtrInt2987, !dbg !303
  %cusan_isInvalidLeft2994 = icmp slt i64 %cusan_accessOff2993, 8, !dbg !303
  %cusan_isInvalid2995 = or i1 %cusan_isInvalid2992, %cusan_isInvalidLeft2994, !dbg !303
  %cusan_isInvalidFinal2996 = or i1 %cusan_isInvalid2995, %cusan_isInvalidPtr2970, !dbg !303
  %cusan_isInvalidOrEpoch2997 = or i1 %cusan_isInvalidFinal2996, %cusan_isEpochInvalidOrPtr2981, !dbg !303
  br i1 %cusan_isInvalidOrEpoch2997, label %cusan_warn2998, label %mem.cont2999, !dbg !303, !prof !19

mem.cont2999:                                     ; preds = %cusan_warn2998, %mem.cont2968
  store float %482, ptr %cusan_rawPtr2972, align 4, !dbg !303, !tbaa !77, !cusan_instrumented !14
  %485 = add nuw nsw i32 %467, 256, !dbg !304
  %486 = icmp slt i32 %485, %451, !dbg !287
  br i1 %486, label %466, label %.loopexit124.loopexit, !dbg !288, !llvm.loop !305

.loopexit124.loopexit:                            ; preds = %mem.cont2999
  br label %.loopexit124, !dbg !307

.loopexit124:                                     ; preds = %.loopexit124.loopexit, %mem.cont2908
  tail call void @llvm.nvvm.barrier0(), !dbg !307
  %cusan_isInvalidRight3000 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 404) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3001 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 404) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3002 = or i1 %cusan_isInvalidRight3000, %cusan_isInvalidLeft3001
  br i1 %cusan_isInvalid3002, label %cusan_warn3003, label %mem.cont3004, !prof !19

mem.cont3004:                                     ; preds = %cusan_warn3003, %.loopexit124
  %487 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 404), align 4, !tbaa !308
  %488 = icmp slt i32 %14, %487, !dbg !309
  br i1 %488, label %489, label %.loopexit123, !dbg !310

489:                                              ; preds = %mem.cont3004
  %cusan_isInvalidRight3005 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 396) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3006 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 396) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3007 = or i1 %cusan_isInvalidRight3005, %cusan_isInvalidLeft3006
  br i1 %cusan_isInvalid3007, label %cusan_warn3008, label %mem.cont3009, !prof !19

mem.cont3009:                                     ; preds = %cusan_warn3008, %489
  %490 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 396), align 4, !tbaa !311
  %491 = freeze i32 %490, !dbg !312
  %cusan_isInvalidRight3010 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 380) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3011 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 380) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3012 = or i1 %cusan_isInvalidRight3010, %cusan_isInvalidLeft3011
  br i1 %cusan_isInvalid3012, label %cusan_warn3013, label %mem.cont3014, !prof !19

mem.cont3014:                                     ; preds = %cusan_warn3013, %mem.cont3009
  %492 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 380), align 4, !tbaa !313
  %cusan_isInvalidRight3015 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 388) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3016 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 388) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3017 = or i1 %cusan_isInvalidRight3015, %cusan_isInvalidLeft3016
  br i1 %cusan_isInvalid3017, label %cusan_warn3018, label %mem.cont3019, !prof !19

mem.cont3019:                                     ; preds = %cusan_warn3018, %mem.cont3014
  %493 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 388), align 4, !tbaa !314
  %494 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %cusan_lowerV3020 = ptrtoint ptr %494 to i64
  %495 = add i64 %cusan_lowerV3020, 8
  %cusan_isInvalidRight3021 = icmp ugt i64 %495, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3022 = sub i64 %cusan_lowerV3020, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3023 = icmp slt i64 %cusan_accessOff3022, 0
  %cusan_isInvalid3024 = or i1 %cusan_isInvalidRight3021, %cusan_isInvalidLeft3023
  br i1 %cusan_isInvalid3024, label %cusan_warn3025, label %mem.cont3026, !prof !19

mem.cont3026:                                     ; preds = %cusan_warn3025, %mem.cont3019
  %496 = load ptr, ptr %494, align 8, !tbaa !246
  %497 = add i32 %492, -2, !dbg !310
  %498 = getelementptr inbounds nuw i8, ptr %104, i64 104
  %cusan_lowerV3027 = ptrtoint ptr %498 to i64
  %499 = add i64 %cusan_lowerV3027, 8
  %cusan_isInvalidRight3028 = icmp ugt i64 %499, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3029 = sub i64 %cusan_lowerV3027, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3030 = icmp slt i64 %cusan_accessOff3029, 0
  %cusan_isInvalid3031 = or i1 %cusan_isInvalidRight3028, %cusan_isInvalidLeft3030
  br i1 %cusan_isInvalid3031, label %cusan_warn3032, label %mem.cont3033, !prof !19

mem.cont3033:                                     ; preds = %cusan_warn3032, %mem.cont3026
  %500 = load ptr, ptr %498, align 8, !tbaa !315
  %501 = add i32 %493, -1
  br label %502, !dbg !310

502:                                              ; preds = %mem.cont3095, %mem.cont3033
  %503 = phi i32 [ %14, %mem.cont3033 ], [ %521, %mem.cont3095 ]
  %504 = add nuw nsw i32 %503, 1, !dbg !316
  %505 = sdiv i32 %504, %491, !dbg !312
  %506 = mul i32 %505, %491, !dbg !317
  %507 = sub i32 %504, %506, !dbg !317
  %508 = icmp eq i32 %504, %506, !dbg !318
  %509 = select i1 %508, i32 %491, i32 %507, !dbg !318
  %510 = sext i1 %508 to i32, !dbg !318
  %511 = add i32 %501, %505, !dbg !319
  %512 = add i32 %511, %510, !dbg !320
  %513 = mul nsw i32 %512, %429, !dbg !321
  %514 = add i32 %497, %509
  %515 = add nsw i32 %514, %513, !dbg !322
  %516 = sext i32 %515 to i64, !dbg !323
  %517 = getelementptr inbounds float, ptr %496, i64 %516, !dbg !323
  %cusan_origPtrInt698 = ptrtoint ptr %496 to i64, !dbg !323
  %cusan_gepPtrInt699 = ptrtoint ptr %517 to i64, !dbg !323
  %cusan_isLocalShifted700 = lshr i64 %cusan_origPtrInt698, 48, !dbg !323
  %cusan_isLocal701 = and i64 %cusan_isLocalShifted700, 1, !dbg !323
  %cusan_dynOff702 = mul i64 %cusan_isLocal701, 8, !dbg !323
  %cusan_dynOff703 = add i64 %cusan_dynOff702, 41, !dbg !323
  %cusan_tagPart704 = lshr i64 %cusan_origPtrInt698, %cusan_dynOff703, !dbg !323
  %cusan_tag705 = and i64 %cusan_tagPart704, 63, !dbg !323
  %cusan_shiftBaseSize706 = add i64 %cusan_tag705, 3, !dbg !323
  %cusan_leastBits707 = xor i64 %cusan_origPtrInt698, %cusan_gepPtrInt699, !dbg !323
  %cusan_isInvalid708 = lshr i64 %cusan_leastBits707, %cusan_shiftBaseSize706, !dbg !323
  %cusan_isInvalidCmp709 = icmp ugt i64 %cusan_isInvalid708, 0, !dbg !323
  %cusan_isInvalidZExt710 = zext i1 %cusan_isInvalidCmp709 to i64, !dbg !323
  %cusan_isInvalidShifted711 = shl i64 %cusan_isInvalidZExt710, 63, !dbg !323
  %cusan_newGEPInt712 = or i64 %cusan_gepPtrInt699, %cusan_isInvalidShifted711, !dbg !323
  %cusan_newGEP713 = inttoptr i64 %cusan_newGEPInt712 to ptr, !dbg !323
  %cusan_ptrInt3034 = ptrtoint ptr %cusan_newGEP713 to i64, !dbg !323
  %cusan_isInvalidPtr3035 = icmp uge i64 %cusan_ptrInt3034, -9223372036854775808, !dbg !323
  %cusan_rawPtrInt3036 = and i64 %cusan_ptrInt3034, -1152640029630136321, !dbg !323
  %cusan_rawPtr3037 = inttoptr i64 %cusan_rawPtrInt3036 to ptr, !dbg !323
  %cusan_isLocalShifted3038 = lshr i64 %cusan_ptrInt3034, 48, !dbg !323
  %cusan_isLocal3039 = and i64 %cusan_isLocalShifted3038, 1, !dbg !323
  %cusan_dynOff3040 = mul i64 %cusan_isLocal3039, 8, !dbg !323
  %cusan_dynOff3041 = add i64 %cusan_dynOff3040, 41, !dbg !323
  %cusan_ptrEpoch3042 = lshr i64 %cusan_ptrInt3034, 54, !dbg !323
  %cusan_ptrEpochCast3043 = trunc i64 %cusan_ptrEpoch3042 to i8, !dbg !323
  %cusan_isEpochInvalid3044 = icmp ugt i8 %cusan_ptrEpochCast3043, %cusan_epochRem, !dbg !323
  %cusan_isLocali13045 = trunc i64 %cusan_isLocal3039 to i1, !dbg !323
  %cusan_isEpochInvalidOrPtr3046 = and i1 %cusan_isEpochInvalid3044, %cusan_isLocali13045, !dbg !323
  %cusan_tagPart3047 = lshr i64 %cusan_ptrInt3034, %cusan_dynOff3041, !dbg !323
  %cusan_tag3048 = and i64 %cusan_tagPart3047, 63, !dbg !323
  %cusan_alignMask3049 = shl i64 8, %cusan_tag3048, !dbg !323
  %cusan_alignMask3050 = sub i64 %cusan_alignMask3049, 1, !dbg !323
  %cusan_alignMask3051 = xor i64 %cusan_alignMask3050, -1, !dbg !323
  %cusan_alignedPtrInt3052 = and i64 %cusan_rawPtrInt3036, %cusan_alignMask3051, !dbg !323
  %cusan_alignedPtr3053 = inttoptr i64 %cusan_alignedPtrInt3052 to ptr, !dbg !323
  %cusan_exactSize3054 = load i64, ptr %cusan_alignedPtr3053, align 8, !dbg !323
  %cusan_bound3055 = add i64 %cusan_rawPtrInt3036, 4, !dbg !323
  %cusan_sizeBound3056 = add i64 %cusan_alignedPtrInt3052, %cusan_exactSize3054, !dbg !323
  %cusan_isInvalid3057 = icmp ugt i64 %cusan_bound3055, %cusan_sizeBound3056, !dbg !323
  %cusan_accessOff3058 = sub i64 %cusan_rawPtrInt3036, %cusan_alignedPtrInt3052, !dbg !323
  %cusan_isInvalidLeft3059 = icmp slt i64 %cusan_accessOff3058, 8, !dbg !323
  %cusan_isInvalid3060 = or i1 %cusan_isInvalid3057, %cusan_isInvalidLeft3059, !dbg !323
  %cusan_isInvalidFinal3061 = or i1 %cusan_isInvalid3060, %cusan_isInvalidPtr3035, !dbg !323
  %cusan_isInvalidOrEpoch3062 = or i1 %cusan_isInvalidFinal3061, %cusan_isEpochInvalidOrPtr3046, !dbg !323
  br i1 %cusan_isInvalidOrEpoch3062, label %cusan_warn3063, label %mem.cont3064, !dbg !323, !prof !19

mem.cont3064:                                     ; preds = %cusan_warn3063, %502
  %518 = load float, ptr %cusan_rawPtr3037, align 4, !dbg !323, !tbaa !77, !cusan_instrumented !14
  %519 = zext nneg i32 %503 to i64, !dbg !324
  %520 = getelementptr inbounds nuw float, ptr %500, i64 %519, !dbg !324
  %cusan_origPtrInt714 = ptrtoint ptr %500 to i64, !dbg !325
  %cusan_gepPtrInt715 = ptrtoint ptr %520 to i64, !dbg !325
  %cusan_isLocalShifted716 = lshr i64 %cusan_origPtrInt714, 48, !dbg !325
  %cusan_isLocal717 = and i64 %cusan_isLocalShifted716, 1, !dbg !325
  %cusan_dynOff718 = mul i64 %cusan_isLocal717, 8, !dbg !325
  %cusan_dynOff719 = add i64 %cusan_dynOff718, 41, !dbg !325
  %cusan_tagPart720 = lshr i64 %cusan_origPtrInt714, %cusan_dynOff719, !dbg !325
  %cusan_tag721 = and i64 %cusan_tagPart720, 63, !dbg !325
  %cusan_shiftBaseSize722 = add i64 %cusan_tag721, 3, !dbg !325
  %cusan_leastBits723 = xor i64 %cusan_origPtrInt714, %cusan_gepPtrInt715, !dbg !325
  %cusan_isInvalid724 = lshr i64 %cusan_leastBits723, %cusan_shiftBaseSize722, !dbg !325
  %cusan_isInvalidCmp725 = icmp ugt i64 %cusan_isInvalid724, 0, !dbg !325
  %cusan_isInvalidZExt726 = zext i1 %cusan_isInvalidCmp725 to i64, !dbg !325
  %cusan_isInvalidShifted727 = shl i64 %cusan_isInvalidZExt726, 63, !dbg !325
  %cusan_newGEPInt728 = or i64 %cusan_gepPtrInt715, %cusan_isInvalidShifted727, !dbg !325
  %cusan_newGEP729 = inttoptr i64 %cusan_newGEPInt728 to ptr, !dbg !325
  %cusan_ptrInt3065 = ptrtoint ptr %cusan_newGEP729 to i64, !dbg !325
  %cusan_isInvalidPtr3066 = icmp uge i64 %cusan_ptrInt3065, -9223372036854775808, !dbg !325
  %cusan_rawPtrInt3067 = and i64 %cusan_ptrInt3065, -1152640029630136321, !dbg !325
  %cusan_rawPtr3068 = inttoptr i64 %cusan_rawPtrInt3067 to ptr, !dbg !325
  %cusan_isLocalShifted3069 = lshr i64 %cusan_ptrInt3065, 48, !dbg !325
  %cusan_isLocal3070 = and i64 %cusan_isLocalShifted3069, 1, !dbg !325
  %cusan_dynOff3071 = mul i64 %cusan_isLocal3070, 8, !dbg !325
  %cusan_dynOff3072 = add i64 %cusan_dynOff3071, 41, !dbg !325
  %cusan_ptrEpoch3073 = lshr i64 %cusan_ptrInt3065, 54, !dbg !325
  %cusan_ptrEpochCast3074 = trunc i64 %cusan_ptrEpoch3073 to i8, !dbg !325
  %cusan_isEpochInvalid3075 = icmp ugt i8 %cusan_ptrEpochCast3074, %cusan_epochRem, !dbg !325
  %cusan_isLocali13076 = trunc i64 %cusan_isLocal3070 to i1, !dbg !325
  %cusan_isEpochInvalidOrPtr3077 = and i1 %cusan_isEpochInvalid3075, %cusan_isLocali13076, !dbg !325
  %cusan_tagPart3078 = lshr i64 %cusan_ptrInt3065, %cusan_dynOff3072, !dbg !325
  %cusan_tag3079 = and i64 %cusan_tagPart3078, 63, !dbg !325
  %cusan_alignMask3080 = shl i64 8, %cusan_tag3079, !dbg !325
  %cusan_alignMask3081 = sub i64 %cusan_alignMask3080, 1, !dbg !325
  %cusan_alignMask3082 = xor i64 %cusan_alignMask3081, -1, !dbg !325
  %cusan_alignedPtrInt3083 = and i64 %cusan_rawPtrInt3067, %cusan_alignMask3082, !dbg !325
  %cusan_alignedPtr3084 = inttoptr i64 %cusan_alignedPtrInt3083 to ptr, !dbg !325
  %cusan_exactSize3085 = load i64, ptr %cusan_alignedPtr3084, align 8, !dbg !325
  %cusan_bound3086 = add i64 %cusan_rawPtrInt3067, 4, !dbg !325
  %cusan_sizeBound3087 = add i64 %cusan_alignedPtrInt3083, %cusan_exactSize3085, !dbg !325
  %cusan_isInvalid3088 = icmp ugt i64 %cusan_bound3086, %cusan_sizeBound3087, !dbg !325
  %cusan_accessOff3089 = sub i64 %cusan_rawPtrInt3067, %cusan_alignedPtrInt3083, !dbg !325
  %cusan_isInvalidLeft3090 = icmp slt i64 %cusan_accessOff3089, 8, !dbg !325
  %cusan_isInvalid3091 = or i1 %cusan_isInvalid3088, %cusan_isInvalidLeft3090, !dbg !325
  %cusan_isInvalidFinal3092 = or i1 %cusan_isInvalid3091, %cusan_isInvalidPtr3066, !dbg !325
  %cusan_isInvalidOrEpoch3093 = or i1 %cusan_isInvalidFinal3092, %cusan_isEpochInvalidOrPtr3077, !dbg !325
  br i1 %cusan_isInvalidOrEpoch3093, label %cusan_warn3094, label %mem.cont3095, !dbg !325, !prof !19

mem.cont3095:                                     ; preds = %cusan_warn3094, %mem.cont3064
  store float %518, ptr %cusan_rawPtr3068, align 4, !dbg !325, !tbaa !77, !cusan_instrumented !14
  %521 = add nuw nsw i32 %503, 256, !dbg !326
  %522 = icmp slt i32 %521, %487, !dbg !309
  br i1 %522, label %502, label %.loopexit123.loopexit, !dbg !310, !llvm.loop !327

.loopexit123.loopexit:                            ; preds = %mem.cont3095
  br label %.loopexit123, !dbg !329

.loopexit123:                                     ; preds = %.loopexit123.loopexit, %mem.cont3004
  tail call void @llvm.nvvm.barrier0(), !dbg !329
  br i1 %488, label %523, label %.loopexit122, !dbg !330

523:                                              ; preds = %.loopexit123
  %524 = getelementptr inbounds nuw i8, ptr %104, i64 96
  %cusan_lowerV3096 = ptrtoint ptr %524 to i64
  %525 = add i64 %cusan_lowerV3096, 8
  %cusan_isInvalidRight3097 = icmp ugt i64 %525, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3098 = sub i64 %cusan_lowerV3096, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3099 = icmp slt i64 %cusan_accessOff3098, 0
  %cusan_isInvalid3100 = or i1 %cusan_isInvalidRight3097, %cusan_isInvalidLeft3099
  br i1 %cusan_isInvalid3100, label %cusan_warn3101, label %mem.cont3102, !prof !19

mem.cont3102:                                     ; preds = %cusan_warn3101, %523
  %526 = load ptr, ptr %524, align 8, !tbaa !293
  %527 = getelementptr inbounds nuw i8, ptr %104, i64 104
  %cusan_lowerV3103 = ptrtoint ptr %527 to i64
  %528 = add i64 %cusan_lowerV3103, 8
  %cusan_isInvalidRight3104 = icmp ugt i64 %528, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3105 = sub i64 %cusan_lowerV3103, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3106 = icmp slt i64 %cusan_accessOff3105, 0
  %cusan_isInvalid3107 = or i1 %cusan_isInvalidRight3104, %cusan_isInvalidLeft3106
  br i1 %cusan_isInvalid3107, label %cusan_warn3108, label %mem.cont3109, !prof !19

mem.cont3109:                                     ; preds = %cusan_warn3108, %mem.cont3102
  %529 = load ptr, ptr %527, align 8, !tbaa !315
  br label %530, !dbg !330

530:                                              ; preds = %mem.cont3202, %mem.cont3109
  %531 = phi i32 [ %14, %mem.cont3109 ], [ %538, %mem.cont3202 ]
  %532 = zext nneg i32 %531 to i64, !dbg !331
  %533 = getelementptr inbounds nuw float, ptr %526, i64 %532, !dbg !331
  %cusan_origPtrInt730 = ptrtoint ptr %526 to i64, !dbg !331
  %cusan_gepPtrInt731 = ptrtoint ptr %533 to i64, !dbg !331
  %cusan_isLocalShifted732 = lshr i64 %cusan_origPtrInt730, 48, !dbg !331
  %cusan_isLocal733 = and i64 %cusan_isLocalShifted732, 1, !dbg !331
  %cusan_dynOff734 = mul i64 %cusan_isLocal733, 8, !dbg !331
  %cusan_dynOff735 = add i64 %cusan_dynOff734, 41, !dbg !331
  %cusan_tagPart736 = lshr i64 %cusan_origPtrInt730, %cusan_dynOff735, !dbg !331
  %cusan_tag737 = and i64 %cusan_tagPart736, 63, !dbg !331
  %cusan_shiftBaseSize738 = add i64 %cusan_tag737, 3, !dbg !331
  %cusan_leastBits739 = xor i64 %cusan_origPtrInt730, %cusan_gepPtrInt731, !dbg !331
  %cusan_isInvalid740 = lshr i64 %cusan_leastBits739, %cusan_shiftBaseSize738, !dbg !331
  %cusan_isInvalidCmp741 = icmp ugt i64 %cusan_isInvalid740, 0, !dbg !331
  %cusan_isInvalidZExt742 = zext i1 %cusan_isInvalidCmp741 to i64, !dbg !331
  %cusan_isInvalidShifted743 = shl i64 %cusan_isInvalidZExt742, 63, !dbg !331
  %cusan_newGEPInt744 = or i64 %cusan_gepPtrInt731, %cusan_isInvalidShifted743, !dbg !331
  %cusan_newGEP745 = inttoptr i64 %cusan_newGEPInt744 to ptr, !dbg !331
  %cusan_ptrInt3110 = ptrtoint ptr %cusan_newGEP745 to i64, !dbg !331
  %cusan_isInvalidPtr3111 = icmp uge i64 %cusan_ptrInt3110, -9223372036854775808, !dbg !331
  %cusan_rawPtrInt3112 = and i64 %cusan_ptrInt3110, -1152640029630136321, !dbg !331
  %cusan_rawPtr3113 = inttoptr i64 %cusan_rawPtrInt3112 to ptr, !dbg !331
  %cusan_isLocalShifted3114 = lshr i64 %cusan_ptrInt3110, 48, !dbg !331
  %cusan_isLocal3115 = and i64 %cusan_isLocalShifted3114, 1, !dbg !331
  %cusan_dynOff3116 = mul i64 %cusan_isLocal3115, 8, !dbg !331
  %cusan_dynOff3117 = add i64 %cusan_dynOff3116, 41, !dbg !331
  %cusan_ptrEpoch3118 = lshr i64 %cusan_ptrInt3110, 54, !dbg !331
  %cusan_ptrEpochCast3119 = trunc i64 %cusan_ptrEpoch3118 to i8, !dbg !331
  %cusan_isEpochInvalid3120 = icmp ugt i8 %cusan_ptrEpochCast3119, %cusan_epochRem, !dbg !331
  %cusan_isLocali13121 = trunc i64 %cusan_isLocal3115 to i1, !dbg !331
  %cusan_isEpochInvalidOrPtr3122 = and i1 %cusan_isEpochInvalid3120, %cusan_isLocali13121, !dbg !331
  %cusan_tagPart3123 = lshr i64 %cusan_ptrInt3110, %cusan_dynOff3117, !dbg !331
  %cusan_tag3124 = and i64 %cusan_tagPart3123, 63, !dbg !331
  %cusan_alignMask3125 = shl i64 8, %cusan_tag3124, !dbg !331
  %cusan_alignMask3126 = sub i64 %cusan_alignMask3125, 1, !dbg !331
  %cusan_alignMask3127 = xor i64 %cusan_alignMask3126, -1, !dbg !331
  %cusan_alignedPtrInt3128 = and i64 %cusan_rawPtrInt3112, %cusan_alignMask3127, !dbg !331
  %cusan_alignedPtr3129 = inttoptr i64 %cusan_alignedPtrInt3128 to ptr, !dbg !331
  %cusan_exactSize3130 = load i64, ptr %cusan_alignedPtr3129, align 8, !dbg !331
  %cusan_bound3131 = add i64 %cusan_rawPtrInt3112, 4, !dbg !331
  %cusan_sizeBound3132 = add i64 %cusan_alignedPtrInt3128, %cusan_exactSize3130, !dbg !331
  %cusan_isInvalid3133 = icmp ugt i64 %cusan_bound3131, %cusan_sizeBound3132, !dbg !331
  %cusan_accessOff3134 = sub i64 %cusan_rawPtrInt3112, %cusan_alignedPtrInt3128, !dbg !331
  %cusan_isInvalidLeft3135 = icmp slt i64 %cusan_accessOff3134, 8, !dbg !331
  %cusan_isInvalid3136 = or i1 %cusan_isInvalid3133, %cusan_isInvalidLeft3135, !dbg !331
  %cusan_isInvalidFinal3137 = or i1 %cusan_isInvalid3136, %cusan_isInvalidPtr3111, !dbg !331
  %cusan_isInvalidOrEpoch3138 = or i1 %cusan_isInvalidFinal3137, %cusan_isEpochInvalidOrPtr3122, !dbg !331
  br i1 %cusan_isInvalidOrEpoch3138, label %cusan_warn3139, label %mem.cont3140, !dbg !331, !prof !19

mem.cont3140:                                     ; preds = %cusan_warn3139, %530
  %534 = load float, ptr %cusan_rawPtr3113, align 4, !dbg !331, !tbaa !77, !cusan_instrumented !14
  %535 = getelementptr inbounds nuw float, ptr %529, i64 %532, !dbg !332
  %cusan_origPtrInt746 = ptrtoint ptr %529 to i64, !dbg !332
  %cusan_gepPtrInt747 = ptrtoint ptr %535 to i64, !dbg !332
  %cusan_isLocalShifted748 = lshr i64 %cusan_origPtrInt746, 48, !dbg !332
  %cusan_isLocal749 = and i64 %cusan_isLocalShifted748, 1, !dbg !332
  %cusan_dynOff750 = mul i64 %cusan_isLocal749, 8, !dbg !332
  %cusan_dynOff751 = add i64 %cusan_dynOff750, 41, !dbg !332
  %cusan_tagPart752 = lshr i64 %cusan_origPtrInt746, %cusan_dynOff751, !dbg !332
  %cusan_tag753 = and i64 %cusan_tagPart752, 63, !dbg !332
  %cusan_shiftBaseSize754 = add i64 %cusan_tag753, 3, !dbg !332
  %cusan_leastBits755 = xor i64 %cusan_origPtrInt746, %cusan_gepPtrInt747, !dbg !332
  %cusan_isInvalid756 = lshr i64 %cusan_leastBits755, %cusan_shiftBaseSize754, !dbg !332
  %cusan_isInvalidCmp757 = icmp ugt i64 %cusan_isInvalid756, 0, !dbg !332
  %cusan_isInvalidZExt758 = zext i1 %cusan_isInvalidCmp757 to i64, !dbg !332
  %cusan_isInvalidShifted759 = shl i64 %cusan_isInvalidZExt758, 63, !dbg !332
  %cusan_newGEPInt760 = or i64 %cusan_gepPtrInt747, %cusan_isInvalidShifted759, !dbg !332
  %cusan_newGEP761 = inttoptr i64 %cusan_newGEPInt760 to ptr, !dbg !332
  %cusan_ptrInt3141 = ptrtoint ptr %535 to i64, !dbg !332
  %cusan_isInvalidPtr3142 = icmp uge i64 %cusan_ptrInt3141, -9223372036854775808, !dbg !332
  %cusan_rawPtrInt3143 = and i64 %cusan_ptrInt3141, -1152640029630136321, !dbg !332
  %cusan_rawPtr3144 = inttoptr i64 %cusan_rawPtrInt3143 to ptr, !dbg !332
  %cusan_isLocalShifted3145 = lshr i64 %cusan_ptrInt3141, 48, !dbg !332
  %cusan_isLocal3146 = and i64 %cusan_isLocalShifted3145, 1, !dbg !332
  %cusan_dynOff3147 = mul i64 %cusan_isLocal3146, 8, !dbg !332
  %cusan_dynOff3148 = add i64 %cusan_dynOff3147, 41, !dbg !332
  %cusan_ptrEpoch3149 = lshr i64 %cusan_ptrInt3141, 54, !dbg !332
  %cusan_ptrEpochCast3150 = trunc i64 %cusan_ptrEpoch3149 to i8, !dbg !332
  %cusan_isEpochInvalid3151 = icmp ugt i8 %cusan_ptrEpochCast3150, %cusan_epochRem, !dbg !332
  %cusan_isLocali13152 = trunc i64 %cusan_isLocal3146 to i1, !dbg !332
  %cusan_isEpochInvalidOrPtr3153 = and i1 %cusan_isEpochInvalid3151, %cusan_isLocali13152, !dbg !332
  %cusan_tagPart3154 = lshr i64 %cusan_ptrInt3141, %cusan_dynOff3148, !dbg !332
  %cusan_tag3155 = and i64 %cusan_tagPart3154, 63, !dbg !332
  %cusan_alignMask3156 = shl i64 8, %cusan_tag3155, !dbg !332
  %cusan_alignMask3157 = sub i64 %cusan_alignMask3156, 1, !dbg !332
  %cusan_alignMask3158 = xor i64 %cusan_alignMask3157, -1, !dbg !332
  %cusan_alignedPtrInt3159 = and i64 %cusan_rawPtrInt3143, %cusan_alignMask3158, !dbg !332
  %cusan_alignedPtr3160 = inttoptr i64 %cusan_alignedPtrInt3159 to ptr, !dbg !332
  %cusan_exactSize3161 = load i64, ptr %cusan_alignedPtr3160, align 8, !dbg !332
  %cusan_bound3162 = add i64 %cusan_rawPtrInt3143, 4, !dbg !332
  %cusan_sizeBound3163 = add i64 %cusan_alignedPtrInt3159, %cusan_exactSize3161, !dbg !332
  %cusan_isInvalid3164 = icmp ugt i64 %cusan_bound3162, %cusan_sizeBound3163, !dbg !332
  %cusan_accessOff3165 = sub i64 %cusan_rawPtrInt3143, %cusan_alignedPtrInt3159, !dbg !332
  %cusan_isInvalidLeft3166 = icmp slt i64 %cusan_accessOff3165, 8, !dbg !332
  %cusan_isInvalid3167 = or i1 %cusan_isInvalid3164, %cusan_isInvalidLeft3166, !dbg !332
  %cusan_isInvalidFinal3168 = or i1 %cusan_isInvalid3167, %cusan_isInvalidPtr3142, !dbg !332
  %cusan_isInvalidOrEpoch3169 = or i1 %cusan_isInvalidFinal3168, %cusan_isEpochInvalidOrPtr3153, !dbg !332
  br i1 %cusan_isInvalidOrEpoch3169, label %cusan_warn3170, label %mem.cont3171, !dbg !332, !prof !19

mem.cont3171:                                     ; preds = %cusan_warn3170, %mem.cont3140
  %536 = load float, ptr %cusan_rawPtr3144, align 4, !dbg !332, !tbaa !77, !cusan_instrumented !14
  %537 = fsub contract float %534, %536, !dbg !333
  %cusan_ptrInt3172 = ptrtoint ptr %cusan_newGEP761 to i64, !dbg !334
  %cusan_isInvalidPtr3173 = icmp uge i64 %cusan_ptrInt3172, -9223372036854775808, !dbg !334
  %cusan_rawPtrInt3174 = and i64 %cusan_ptrInt3172, -1152640029630136321, !dbg !334
  %cusan_rawPtr3175 = inttoptr i64 %cusan_rawPtrInt3174 to ptr, !dbg !334
  %cusan_isLocalShifted3176 = lshr i64 %cusan_ptrInt3172, 48, !dbg !334
  %cusan_isLocal3177 = and i64 %cusan_isLocalShifted3176, 1, !dbg !334
  %cusan_dynOff3178 = mul i64 %cusan_isLocal3177, 8, !dbg !334
  %cusan_dynOff3179 = add i64 %cusan_dynOff3178, 41, !dbg !334
  %cusan_ptrEpoch3180 = lshr i64 %cusan_ptrInt3172, 54, !dbg !334
  %cusan_ptrEpochCast3181 = trunc i64 %cusan_ptrEpoch3180 to i8, !dbg !334
  %cusan_isEpochInvalid3182 = icmp ugt i8 %cusan_ptrEpochCast3181, %cusan_epochRem, !dbg !334
  %cusan_isLocali13183 = trunc i64 %cusan_isLocal3177 to i1, !dbg !334
  %cusan_isEpochInvalidOrPtr3184 = and i1 %cusan_isEpochInvalid3182, %cusan_isLocali13183, !dbg !334
  %cusan_tagPart3185 = lshr i64 %cusan_ptrInt3172, %cusan_dynOff3179, !dbg !334
  %cusan_tag3186 = and i64 %cusan_tagPart3185, 63, !dbg !334
  %cusan_alignMask3187 = shl i64 8, %cusan_tag3186, !dbg !334
  %cusan_alignMask3188 = sub i64 %cusan_alignMask3187, 1, !dbg !334
  %cusan_alignMask3189 = xor i64 %cusan_alignMask3188, -1, !dbg !334
  %cusan_alignedPtrInt3190 = and i64 %cusan_rawPtrInt3174, %cusan_alignMask3189, !dbg !334
  %cusan_alignedPtr3191 = inttoptr i64 %cusan_alignedPtrInt3190 to ptr, !dbg !334
  %cusan_exactSize3192 = load i64, ptr %cusan_alignedPtr3191, align 8, !dbg !334
  %cusan_bound3193 = add i64 %cusan_rawPtrInt3174, 4, !dbg !334
  %cusan_sizeBound3194 = add i64 %cusan_alignedPtrInt3190, %cusan_exactSize3192, !dbg !334
  %cusan_isInvalid3195 = icmp ugt i64 %cusan_bound3193, %cusan_sizeBound3194, !dbg !334
  %cusan_accessOff3196 = sub i64 %cusan_rawPtrInt3174, %cusan_alignedPtrInt3190, !dbg !334
  %cusan_isInvalidLeft3197 = icmp slt i64 %cusan_accessOff3196, 8, !dbg !334
  %cusan_isInvalid3198 = or i1 %cusan_isInvalid3195, %cusan_isInvalidLeft3197, !dbg !334
  %cusan_isInvalidFinal3199 = or i1 %cusan_isInvalid3198, %cusan_isInvalidPtr3173, !dbg !334
  %cusan_isInvalidOrEpoch3200 = or i1 %cusan_isInvalidFinal3199, %cusan_isEpochInvalidOrPtr3184, !dbg !334
  br i1 %cusan_isInvalidOrEpoch3200, label %cusan_warn3201, label %mem.cont3202, !dbg !334, !prof !19

mem.cont3202:                                     ; preds = %cusan_warn3201, %mem.cont3171
  store float %537, ptr %cusan_rawPtr3175, align 4, !dbg !334, !tbaa !77, !cusan_instrumented !14
  %538 = add nuw nsw i32 %531, 256, !dbg !335
  %539 = icmp slt i32 %538, %487, !dbg !336
  br i1 %539, label %530, label %.loopexit122.loopexit, !dbg !330, !llvm.loop !337

.loopexit122.loopexit:                            ; preds = %mem.cont3202
  br label %.loopexit122, !dbg !339

.loopexit122:                                     ; preds = %.loopexit122.loopexit, %.loopexit123
  tail call void @llvm.nvvm.barrier0(), !dbg !339
  %cusan_isInvalidRight3203 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 420) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3204 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 420) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3205 = or i1 %cusan_isInvalidRight3203, %cusan_isInvalidLeft3204
  br i1 %cusan_isInvalid3205, label %cusan_warn3206, label %mem.cont3207, !prof !19

mem.cont3207:                                     ; preds = %cusan_warn3206, %.loopexit122
  %540 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 420), align 4, !tbaa !340
  %541 = icmp slt i32 %14, %540, !dbg !341
  br i1 %541, label %542, label %.loopexit121, !dbg !342

542:                                              ; preds = %mem.cont3207
  %543 = getelementptr inbounds nuw i8, ptr %104, i64 48
  %cusan_lowerV3208 = ptrtoint ptr %543 to i64
  %544 = add i64 %cusan_lowerV3208, 8
  %cusan_isInvalidRight3209 = icmp ugt i64 %544, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3210 = sub i64 %cusan_lowerV3208, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3211 = icmp slt i64 %cusan_accessOff3210, 0
  %cusan_isInvalid3212 = or i1 %cusan_isInvalidRight3209, %cusan_isInvalidLeft3211
  br i1 %cusan_isInvalid3212, label %cusan_warn3213, label %mem.cont3214, !prof !19

mem.cont3214:                                     ; preds = %cusan_warn3213, %542
  %545 = load ptr, ptr %543, align 8, !tbaa !99
  %546 = getelementptr inbounds nuw i8, ptr %104, i64 112
  %cusan_lowerV3215 = ptrtoint ptr %546 to i64
  %547 = add i64 %cusan_lowerV3215, 8
  %cusan_isInvalidRight3216 = icmp ugt i64 %547, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3217 = sub i64 %cusan_lowerV3215, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3218 = icmp slt i64 %cusan_accessOff3217, 0
  %cusan_isInvalid3219 = or i1 %cusan_isInvalidRight3216, %cusan_isInvalidLeft3218
  br i1 %cusan_isInvalid3219, label %cusan_warn3220, label %mem.cont3221, !prof !19

mem.cont3221:                                     ; preds = %cusan_warn3220, %mem.cont3214
  %548 = load ptr, ptr %546, align 8, !tbaa !343
  br label %549, !dbg !342

549:                                              ; preds = %mem.cont3283, %mem.cont3221
  %550 = phi i32 [ %14, %mem.cont3221 ], [ %556, %mem.cont3283 ]
  %551 = zext nneg i32 %550 to i64, !dbg !344
  %552 = getelementptr inbounds nuw float, ptr %545, i64 %551, !dbg !344
  %cusan_origPtrInt762 = ptrtoint ptr %545 to i64, !dbg !344
  %cusan_gepPtrInt763 = ptrtoint ptr %552 to i64, !dbg !344
  %cusan_isLocalShifted764 = lshr i64 %cusan_origPtrInt762, 48, !dbg !344
  %cusan_isLocal765 = and i64 %cusan_isLocalShifted764, 1, !dbg !344
  %cusan_dynOff766 = mul i64 %cusan_isLocal765, 8, !dbg !344
  %cusan_dynOff767 = add i64 %cusan_dynOff766, 41, !dbg !344
  %cusan_tagPart768 = lshr i64 %cusan_origPtrInt762, %cusan_dynOff767, !dbg !344
  %cusan_tag769 = and i64 %cusan_tagPart768, 63, !dbg !344
  %cusan_shiftBaseSize770 = add i64 %cusan_tag769, 3, !dbg !344
  %cusan_leastBits771 = xor i64 %cusan_origPtrInt762, %cusan_gepPtrInt763, !dbg !344
  %cusan_isInvalid772 = lshr i64 %cusan_leastBits771, %cusan_shiftBaseSize770, !dbg !344
  %cusan_isInvalidCmp773 = icmp ugt i64 %cusan_isInvalid772, 0, !dbg !344
  %cusan_isInvalidZExt774 = zext i1 %cusan_isInvalidCmp773 to i64, !dbg !344
  %cusan_isInvalidShifted775 = shl i64 %cusan_isInvalidZExt774, 63, !dbg !344
  %cusan_newGEPInt776 = or i64 %cusan_gepPtrInt763, %cusan_isInvalidShifted775, !dbg !344
  %cusan_newGEP777 = inttoptr i64 %cusan_newGEPInt776 to ptr, !dbg !344
  %cusan_ptrInt3222 = ptrtoint ptr %cusan_newGEP777 to i64, !dbg !344
  %cusan_isInvalidPtr3223 = icmp uge i64 %cusan_ptrInt3222, -9223372036854775808, !dbg !344
  %cusan_rawPtrInt3224 = and i64 %cusan_ptrInt3222, -1152640029630136321, !dbg !344
  %cusan_rawPtr3225 = inttoptr i64 %cusan_rawPtrInt3224 to ptr, !dbg !344
  %cusan_isLocalShifted3226 = lshr i64 %cusan_ptrInt3222, 48, !dbg !344
  %cusan_isLocal3227 = and i64 %cusan_isLocalShifted3226, 1, !dbg !344
  %cusan_dynOff3228 = mul i64 %cusan_isLocal3227, 8, !dbg !344
  %cusan_dynOff3229 = add i64 %cusan_dynOff3228, 41, !dbg !344
  %cusan_ptrEpoch3230 = lshr i64 %cusan_ptrInt3222, 54, !dbg !344
  %cusan_ptrEpochCast3231 = trunc i64 %cusan_ptrEpoch3230 to i8, !dbg !344
  %cusan_isEpochInvalid3232 = icmp ugt i8 %cusan_ptrEpochCast3231, %cusan_epochRem, !dbg !344
  %cusan_isLocali13233 = trunc i64 %cusan_isLocal3227 to i1, !dbg !344
  %cusan_isEpochInvalidOrPtr3234 = and i1 %cusan_isEpochInvalid3232, %cusan_isLocali13233, !dbg !344
  %cusan_tagPart3235 = lshr i64 %cusan_ptrInt3222, %cusan_dynOff3229, !dbg !344
  %cusan_tag3236 = and i64 %cusan_tagPart3235, 63, !dbg !344
  %cusan_alignMask3237 = shl i64 8, %cusan_tag3236, !dbg !344
  %cusan_alignMask3238 = sub i64 %cusan_alignMask3237, 1, !dbg !344
  %cusan_alignMask3239 = xor i64 %cusan_alignMask3238, -1, !dbg !344
  %cusan_alignedPtrInt3240 = and i64 %cusan_rawPtrInt3224, %cusan_alignMask3239, !dbg !344
  %cusan_alignedPtr3241 = inttoptr i64 %cusan_alignedPtrInt3240 to ptr, !dbg !344
  %cusan_exactSize3242 = load i64, ptr %cusan_alignedPtr3241, align 8, !dbg !344
  %cusan_bound3243 = add i64 %cusan_rawPtrInt3224, 4, !dbg !344
  %cusan_sizeBound3244 = add i64 %cusan_alignedPtrInt3240, %cusan_exactSize3242, !dbg !344
  %cusan_isInvalid3245 = icmp ugt i64 %cusan_bound3243, %cusan_sizeBound3244, !dbg !344
  %cusan_accessOff3246 = sub i64 %cusan_rawPtrInt3224, %cusan_alignedPtrInt3240, !dbg !344
  %cusan_isInvalidLeft3247 = icmp slt i64 %cusan_accessOff3246, 8, !dbg !344
  %cusan_isInvalid3248 = or i1 %cusan_isInvalid3245, %cusan_isInvalidLeft3247, !dbg !344
  %cusan_isInvalidFinal3249 = or i1 %cusan_isInvalid3248, %cusan_isInvalidPtr3223, !dbg !344
  %cusan_isInvalidOrEpoch3250 = or i1 %cusan_isInvalidFinal3249, %cusan_isEpochInvalidOrPtr3234, !dbg !344
  br i1 %cusan_isInvalidOrEpoch3250, label %cusan_warn3251, label %mem.cont3252, !dbg !344, !prof !19

mem.cont3252:                                     ; preds = %cusan_warn3251, %549
  %553 = load float, ptr %cusan_rawPtr3225, align 4, !dbg !344, !tbaa !77, !cusan_instrumented !14
  %554 = fmul contract float %553, %553, !dbg !345
  %555 = getelementptr inbounds nuw float, ptr %548, i64 %551, !dbg !346
  %cusan_origPtrInt778 = ptrtoint ptr %548 to i64, !dbg !347
  %cusan_gepPtrInt779 = ptrtoint ptr %555 to i64, !dbg !347
  %cusan_isLocalShifted780 = lshr i64 %cusan_origPtrInt778, 48, !dbg !347
  %cusan_isLocal781 = and i64 %cusan_isLocalShifted780, 1, !dbg !347
  %cusan_dynOff782 = mul i64 %cusan_isLocal781, 8, !dbg !347
  %cusan_dynOff783 = add i64 %cusan_dynOff782, 41, !dbg !347
  %cusan_tagPart784 = lshr i64 %cusan_origPtrInt778, %cusan_dynOff783, !dbg !347
  %cusan_tag785 = and i64 %cusan_tagPart784, 63, !dbg !347
  %cusan_shiftBaseSize786 = add i64 %cusan_tag785, 3, !dbg !347
  %cusan_leastBits787 = xor i64 %cusan_origPtrInt778, %cusan_gepPtrInt779, !dbg !347
  %cusan_isInvalid788 = lshr i64 %cusan_leastBits787, %cusan_shiftBaseSize786, !dbg !347
  %cusan_isInvalidCmp789 = icmp ugt i64 %cusan_isInvalid788, 0, !dbg !347
  %cusan_isInvalidZExt790 = zext i1 %cusan_isInvalidCmp789 to i64, !dbg !347
  %cusan_isInvalidShifted791 = shl i64 %cusan_isInvalidZExt790, 63, !dbg !347
  %cusan_newGEPInt792 = or i64 %cusan_gepPtrInt779, %cusan_isInvalidShifted791, !dbg !347
  %cusan_newGEP793 = inttoptr i64 %cusan_newGEPInt792 to ptr, !dbg !347
  %cusan_ptrInt3253 = ptrtoint ptr %cusan_newGEP793 to i64, !dbg !347
  %cusan_isInvalidPtr3254 = icmp uge i64 %cusan_ptrInt3253, -9223372036854775808, !dbg !347
  %cusan_rawPtrInt3255 = and i64 %cusan_ptrInt3253, -1152640029630136321, !dbg !347
  %cusan_rawPtr3256 = inttoptr i64 %cusan_rawPtrInt3255 to ptr, !dbg !347
  %cusan_isLocalShifted3257 = lshr i64 %cusan_ptrInt3253, 48, !dbg !347
  %cusan_isLocal3258 = and i64 %cusan_isLocalShifted3257, 1, !dbg !347
  %cusan_dynOff3259 = mul i64 %cusan_isLocal3258, 8, !dbg !347
  %cusan_dynOff3260 = add i64 %cusan_dynOff3259, 41, !dbg !347
  %cusan_ptrEpoch3261 = lshr i64 %cusan_ptrInt3253, 54, !dbg !347
  %cusan_ptrEpochCast3262 = trunc i64 %cusan_ptrEpoch3261 to i8, !dbg !347
  %cusan_isEpochInvalid3263 = icmp ugt i8 %cusan_ptrEpochCast3262, %cusan_epochRem, !dbg !347
  %cusan_isLocali13264 = trunc i64 %cusan_isLocal3258 to i1, !dbg !347
  %cusan_isEpochInvalidOrPtr3265 = and i1 %cusan_isEpochInvalid3263, %cusan_isLocali13264, !dbg !347
  %cusan_tagPart3266 = lshr i64 %cusan_ptrInt3253, %cusan_dynOff3260, !dbg !347
  %cusan_tag3267 = and i64 %cusan_tagPart3266, 63, !dbg !347
  %cusan_alignMask3268 = shl i64 8, %cusan_tag3267, !dbg !347
  %cusan_alignMask3269 = sub i64 %cusan_alignMask3268, 1, !dbg !347
  %cusan_alignMask3270 = xor i64 %cusan_alignMask3269, -1, !dbg !347
  %cusan_alignedPtrInt3271 = and i64 %cusan_rawPtrInt3255, %cusan_alignMask3270, !dbg !347
  %cusan_alignedPtr3272 = inttoptr i64 %cusan_alignedPtrInt3271 to ptr, !dbg !347
  %cusan_exactSize3273 = load i64, ptr %cusan_alignedPtr3272, align 8, !dbg !347
  %cusan_bound3274 = add i64 %cusan_rawPtrInt3255, 4, !dbg !347
  %cusan_sizeBound3275 = add i64 %cusan_alignedPtrInt3271, %cusan_exactSize3273, !dbg !347
  %cusan_isInvalid3276 = icmp ugt i64 %cusan_bound3274, %cusan_sizeBound3275, !dbg !347
  %cusan_accessOff3277 = sub i64 %cusan_rawPtrInt3255, %cusan_alignedPtrInt3271, !dbg !347
  %cusan_isInvalidLeft3278 = icmp slt i64 %cusan_accessOff3277, 8, !dbg !347
  %cusan_isInvalid3279 = or i1 %cusan_isInvalid3276, %cusan_isInvalidLeft3278, !dbg !347
  %cusan_isInvalidFinal3280 = or i1 %cusan_isInvalid3279, %cusan_isInvalidPtr3254, !dbg !347
  %cusan_isInvalidOrEpoch3281 = or i1 %cusan_isInvalidFinal3280, %cusan_isEpochInvalidOrPtr3265, !dbg !347
  br i1 %cusan_isInvalidOrEpoch3281, label %cusan_warn3282, label %mem.cont3283, !dbg !347, !prof !19

mem.cont3283:                                     ; preds = %cusan_warn3282, %mem.cont3252
  store float %554, ptr %cusan_rawPtr3256, align 4, !dbg !347, !tbaa !77, !cusan_instrumented !14
  %556 = add nuw nsw i32 %550, 256, !dbg !348
  %557 = icmp slt i32 %556, %540, !dbg !341
  br i1 %557, label %549, label %.loopexit121.loopexit, !dbg !342, !llvm.loop !349

.loopexit121.loopexit:                            ; preds = %mem.cont3283
  br label %.loopexit121, !dbg !351

.loopexit121:                                     ; preds = %.loopexit121.loopexit, %mem.cont3207
  tail call void @llvm.nvvm.barrier0(), !dbg !351
  br i1 %265, label %558, label %.loopexit120, !dbg !352

558:                                              ; preds = %.loopexit121
  %cusan_isInvalidRight3284 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3285 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3286 = or i1 %cusan_isInvalidRight3284, %cusan_isInvalidLeft3285
  br i1 %cusan_isInvalid3286, label %cusan_warn3287, label %mem.cont3288, !prof !19

mem.cont3288:                                     ; preds = %cusan_warn3287, %558
  %559 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268), align 4, !tbaa !181
  %560 = freeze i32 %559, !dbg !353
  %cusan_isInvalidRight3289 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 260) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3290 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 260) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3291 = or i1 %cusan_isInvalidRight3289, %cusan_isInvalidLeft3290
  br i1 %cusan_isInvalid3291, label %cusan_warn3292, label %mem.cont3293, !prof !19

mem.cont3293:                                     ; preds = %cusan_warn3292, %mem.cont3288
  %561 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 260), align 4, !tbaa !183
  %cusan_isInvalidRight3294 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 412) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3295 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 412) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3296 = or i1 %cusan_isInvalidRight3294, %cusan_isInvalidLeft3295
  br i1 %cusan_isInvalid3296, label %cusan_warn3297, label %mem.cont3298, !prof !19

mem.cont3298:                                     ; preds = %cusan_warn3297, %mem.cont3293
  %562 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 412), align 4
  %563 = add nsw i32 %562, %561
  %cusan_isInvalidRight3299 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 264) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3300 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 264) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3301 = or i1 %cusan_isInvalidRight3299, %cusan_isInvalidLeft3300
  br i1 %cusan_isInvalid3301, label %cusan_warn3302, label %mem.cont3303, !prof !19

mem.cont3303:                                     ; preds = %cusan_warn3302, %mem.cont3298
  %564 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 264), align 8
  %cusan_isInvalidRight3304 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 416) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3305 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 416) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3306 = or i1 %cusan_isInvalidRight3304, %cusan_isInvalidLeft3305
  br i1 %cusan_isInvalid3306, label %cusan_warn3307, label %mem.cont3308, !prof !19

mem.cont3308:                                     ; preds = %cusan_warn3307, %mem.cont3303
  %565 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 416), align 8
  %566 = add nsw i32 %565, %564
  %567 = xor i32 %561, -1
  %568 = getelementptr inbounds nuw i8, ptr %104, i64 112
  %569 = getelementptr inbounds nuw i8, ptr %104, i64 72
  %cusan_lowerV3309 = ptrtoint ptr %569 to i64
  %570 = add i64 %cusan_lowerV3309, 8
  %cusan_isInvalidRight3310 = icmp ugt i64 %570, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3311 = sub i64 %cusan_lowerV3309, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3312 = icmp slt i64 %cusan_accessOff3311, 0
  %cusan_isInvalid3313 = or i1 %cusan_isInvalidRight3310, %cusan_isInvalidLeft3312
  br i1 %cusan_isInvalid3313, label %cusan_warn3314, label %mem.cont3315, !prof !19

mem.cont3315:                                     ; preds = %cusan_warn3314, %mem.cont3308
  %571 = load ptr, ptr %569, align 8, !tbaa !184
  br label %572, !dbg !352

572:                                              ; preds = %mem.cont3384, %mem.cont3315
  %573 = phi i32 [ %14, %mem.cont3315 ], [ %603, %mem.cont3384 ]
  %574 = add nuw nsw i32 %573, 1, !dbg !354
  %575 = sdiv i32 %574, %560, !dbg !353
  %576 = mul i32 %575, %560, !dbg !355
  %577 = sub i32 %574, %576, !dbg !355
  %578 = icmp eq i32 %574, %576, !dbg !356
  %579 = select i1 %578, i32 %560, i32 %577, !dbg !356
  %580 = sext i1 %578 to i32, !dbg !356
  %581 = add nsw i32 %575, %580, !dbg !356
  %582 = icmp sgt i32 %579, %561, !dbg !357
  %583 = icmp sle i32 %579, %563
  %584 = select i1 %582, i1 %583, i1 false
  %585 = icmp sge i32 %581, %564
  %586 = select i1 %584, i1 %585, i1 false, !dbg !358
  %587 = icmp slt i32 %581, %566
  %588 = select i1 %586, i1 %587, i1 false, !dbg !358
  br i1 %588, label %589, label %599, !dbg !358

589:                                              ; preds = %572
  %590 = add i32 %579, %567, !dbg !359
  %591 = sub nsw i32 %581, %564, !dbg !360
  %cusan_lowerV3316 = ptrtoint ptr %568 to i64, !dbg !361
  %592 = add i64 %cusan_lowerV3316, 8, !dbg !361
  %cusan_isInvalidRight3317 = icmp ugt i64 %592, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !361
  %cusan_accessOff3318 = sub i64 %cusan_lowerV3316, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !361
  %cusan_isInvalidLeft3319 = icmp slt i64 %cusan_accessOff3318, 0, !dbg !361
  %cusan_isInvalid3320 = or i1 %cusan_isInvalidRight3317, %cusan_isInvalidLeft3319, !dbg !361
  br i1 %cusan_isInvalid3320, label %cusan_warn3321, label %mem.cont3322, !dbg !361, !prof !19

mem.cont3322:                                     ; preds = %cusan_warn3321, %589
  %593 = load ptr, ptr %568, align 8, !dbg !361, !tbaa !343
  %594 = mul nsw i32 %591, %562, !dbg !362
  %595 = add nsw i32 %590, %594, !dbg !363
  %596 = sext i32 %595 to i64, !dbg !364
  %597 = getelementptr inbounds float, ptr %593, i64 %596, !dbg !364
  %cusan_origPtrInt794 = ptrtoint ptr %593 to i64, !dbg !364
  %cusan_gepPtrInt795 = ptrtoint ptr %597 to i64, !dbg !364
  %cusan_isLocalShifted796 = lshr i64 %cusan_origPtrInt794, 48, !dbg !364
  %cusan_isLocal797 = and i64 %cusan_isLocalShifted796, 1, !dbg !364
  %cusan_dynOff798 = mul i64 %cusan_isLocal797, 8, !dbg !364
  %cusan_dynOff799 = add i64 %cusan_dynOff798, 41, !dbg !364
  %cusan_tagPart800 = lshr i64 %cusan_origPtrInt794, %cusan_dynOff799, !dbg !364
  %cusan_tag801 = and i64 %cusan_tagPart800, 63, !dbg !364
  %cusan_shiftBaseSize802 = add i64 %cusan_tag801, 3, !dbg !364
  %cusan_leastBits803 = xor i64 %cusan_origPtrInt794, %cusan_gepPtrInt795, !dbg !364
  %cusan_isInvalid804 = lshr i64 %cusan_leastBits803, %cusan_shiftBaseSize802, !dbg !364
  %cusan_isInvalidCmp805 = icmp ugt i64 %cusan_isInvalid804, 0, !dbg !364
  %cusan_isInvalidZExt806 = zext i1 %cusan_isInvalidCmp805 to i64, !dbg !364
  %cusan_isInvalidShifted807 = shl i64 %cusan_isInvalidZExt806, 63, !dbg !364
  %cusan_newGEPInt808 = or i64 %cusan_gepPtrInt795, %cusan_isInvalidShifted807, !dbg !364
  %cusan_newGEP809 = inttoptr i64 %cusan_newGEPInt808 to ptr, !dbg !364
  %cusan_ptrInt3323 = ptrtoint ptr %cusan_newGEP809 to i64, !dbg !364
  %cusan_isInvalidPtr3324 = icmp uge i64 %cusan_ptrInt3323, -9223372036854775808, !dbg !364
  %cusan_rawPtrInt3325 = and i64 %cusan_ptrInt3323, -1152640029630136321, !dbg !364
  %cusan_rawPtr3326 = inttoptr i64 %cusan_rawPtrInt3325 to ptr, !dbg !364
  %cusan_isLocalShifted3327 = lshr i64 %cusan_ptrInt3323, 48, !dbg !364
  %cusan_isLocal3328 = and i64 %cusan_isLocalShifted3327, 1, !dbg !364
  %cusan_dynOff3329 = mul i64 %cusan_isLocal3328, 8, !dbg !364
  %cusan_dynOff3330 = add i64 %cusan_dynOff3329, 41, !dbg !364
  %cusan_ptrEpoch3331 = lshr i64 %cusan_ptrInt3323, 54, !dbg !364
  %cusan_ptrEpochCast3332 = trunc i64 %cusan_ptrEpoch3331 to i8, !dbg !364
  %cusan_isEpochInvalid3333 = icmp ugt i8 %cusan_ptrEpochCast3332, %cusan_epochRem, !dbg !364
  %cusan_isLocali13334 = trunc i64 %cusan_isLocal3328 to i1, !dbg !364
  %cusan_isEpochInvalidOrPtr3335 = and i1 %cusan_isEpochInvalid3333, %cusan_isLocali13334, !dbg !364
  %cusan_tagPart3336 = lshr i64 %cusan_ptrInt3323, %cusan_dynOff3330, !dbg !364
  %cusan_tag3337 = and i64 %cusan_tagPart3336, 63, !dbg !364
  %cusan_alignMask3338 = shl i64 8, %cusan_tag3337, !dbg !364
  %cusan_alignMask3339 = sub i64 %cusan_alignMask3338, 1, !dbg !364
  %cusan_alignMask3340 = xor i64 %cusan_alignMask3339, -1, !dbg !364
  %cusan_alignedPtrInt3341 = and i64 %cusan_rawPtrInt3325, %cusan_alignMask3340, !dbg !364
  %cusan_alignedPtr3342 = inttoptr i64 %cusan_alignedPtrInt3341 to ptr, !dbg !364
  %cusan_exactSize3343 = load i64, ptr %cusan_alignedPtr3342, align 8, !dbg !364
  %cusan_bound3344 = add i64 %cusan_rawPtrInt3325, 4, !dbg !364
  %cusan_sizeBound3345 = add i64 %cusan_alignedPtrInt3341, %cusan_exactSize3343, !dbg !364
  %cusan_isInvalid3346 = icmp ugt i64 %cusan_bound3344, %cusan_sizeBound3345, !dbg !364
  %cusan_accessOff3347 = sub i64 %cusan_rawPtrInt3325, %cusan_alignedPtrInt3341, !dbg !364
  %cusan_isInvalidLeft3348 = icmp slt i64 %cusan_accessOff3347, 8, !dbg !364
  %cusan_isInvalid3349 = or i1 %cusan_isInvalid3346, %cusan_isInvalidLeft3348, !dbg !364
  %cusan_isInvalidFinal3350 = or i1 %cusan_isInvalid3349, %cusan_isInvalidPtr3324, !dbg !364
  %cusan_isInvalidOrEpoch3351 = or i1 %cusan_isInvalidFinal3350, %cusan_isEpochInvalidOrPtr3335, !dbg !364
  br i1 %cusan_isInvalidOrEpoch3351, label %cusan_warn3352, label %mem.cont3353, !dbg !364, !prof !19

mem.cont3353:                                     ; preds = %cusan_warn3352, %mem.cont3322
  %598 = load float, ptr %cusan_rawPtr3326, align 4, !dbg !364, !tbaa !77, !cusan_instrumented !14
  br label %599, !dbg !365

599:                                              ; preds = %mem.cont3353, %572
  %600 = phi float [ %598, %mem.cont3353 ], [ 0.000000e+00, %572 ]
  %601 = zext nneg i32 %573 to i64, !dbg !73
  %602 = getelementptr inbounds nuw float, ptr %571, i64 %601, !dbg !73
  %cusan_origPtrInt810 = ptrtoint ptr %571 to i64, !dbg !73
  %cusan_gepPtrInt811 = ptrtoint ptr %602 to i64, !dbg !73
  %cusan_isLocalShifted812 = lshr i64 %cusan_origPtrInt810, 48, !dbg !73
  %cusan_isLocal813 = and i64 %cusan_isLocalShifted812, 1, !dbg !73
  %cusan_dynOff814 = mul i64 %cusan_isLocal813, 8, !dbg !73
  %cusan_dynOff815 = add i64 %cusan_dynOff814, 41, !dbg !73
  %cusan_tagPart816 = lshr i64 %cusan_origPtrInt810, %cusan_dynOff815, !dbg !73
  %cusan_tag817 = and i64 %cusan_tagPart816, 63, !dbg !73
  %cusan_shiftBaseSize818 = add i64 %cusan_tag817, 3, !dbg !73
  %cusan_leastBits819 = xor i64 %cusan_origPtrInt810, %cusan_gepPtrInt811, !dbg !73
  %cusan_isInvalid820 = lshr i64 %cusan_leastBits819, %cusan_shiftBaseSize818, !dbg !73
  %cusan_isInvalidCmp821 = icmp ugt i64 %cusan_isInvalid820, 0, !dbg !73
  %cusan_isInvalidZExt822 = zext i1 %cusan_isInvalidCmp821 to i64, !dbg !73
  %cusan_isInvalidShifted823 = shl i64 %cusan_isInvalidZExt822, 63, !dbg !73
  %cusan_newGEPInt824 = or i64 %cusan_gepPtrInt811, %cusan_isInvalidShifted823, !dbg !73
  %cusan_newGEP825 = inttoptr i64 %cusan_newGEPInt824 to ptr, !dbg !73
  %cusan_ptrInt3354 = ptrtoint ptr %cusan_newGEP825 to i64, !dbg !73
  %cusan_isInvalidPtr3355 = icmp uge i64 %cusan_ptrInt3354, -9223372036854775808, !dbg !73
  %cusan_rawPtrInt3356 = and i64 %cusan_ptrInt3354, -1152640029630136321, !dbg !73
  %cusan_rawPtr3357 = inttoptr i64 %cusan_rawPtrInt3356 to ptr, !dbg !73
  %cusan_isLocalShifted3358 = lshr i64 %cusan_ptrInt3354, 48, !dbg !73
  %cusan_isLocal3359 = and i64 %cusan_isLocalShifted3358, 1, !dbg !73
  %cusan_dynOff3360 = mul i64 %cusan_isLocal3359, 8, !dbg !73
  %cusan_dynOff3361 = add i64 %cusan_dynOff3360, 41, !dbg !73
  %cusan_ptrEpoch3362 = lshr i64 %cusan_ptrInt3354, 54, !dbg !73
  %cusan_ptrEpochCast3363 = trunc i64 %cusan_ptrEpoch3362 to i8, !dbg !73
  %cusan_isEpochInvalid3364 = icmp ugt i8 %cusan_ptrEpochCast3363, %cusan_epochRem, !dbg !73
  %cusan_isLocali13365 = trunc i64 %cusan_isLocal3359 to i1, !dbg !73
  %cusan_isEpochInvalidOrPtr3366 = and i1 %cusan_isEpochInvalid3364, %cusan_isLocali13365, !dbg !73
  %cusan_tagPart3367 = lshr i64 %cusan_ptrInt3354, %cusan_dynOff3361, !dbg !73
  %cusan_tag3368 = and i64 %cusan_tagPart3367, 63, !dbg !73
  %cusan_alignMask3369 = shl i64 8, %cusan_tag3368, !dbg !73
  %cusan_alignMask3370 = sub i64 %cusan_alignMask3369, 1, !dbg !73
  %cusan_alignMask3371 = xor i64 %cusan_alignMask3370, -1, !dbg !73
  %cusan_alignedPtrInt3372 = and i64 %cusan_rawPtrInt3356, %cusan_alignMask3371, !dbg !73
  %cusan_alignedPtr3373 = inttoptr i64 %cusan_alignedPtrInt3372 to ptr, !dbg !73
  %cusan_exactSize3374 = load i64, ptr %cusan_alignedPtr3373, align 8, !dbg !73
  %cusan_bound3375 = add i64 %cusan_rawPtrInt3356, 4, !dbg !73
  %cusan_sizeBound3376 = add i64 %cusan_alignedPtrInt3372, %cusan_exactSize3374, !dbg !73
  %cusan_isInvalid3377 = icmp ugt i64 %cusan_bound3375, %cusan_sizeBound3376, !dbg !73
  %cusan_accessOff3378 = sub i64 %cusan_rawPtrInt3356, %cusan_alignedPtrInt3372, !dbg !73
  %cusan_isInvalidLeft3379 = icmp slt i64 %cusan_accessOff3378, 8, !dbg !73
  %cusan_isInvalid3380 = or i1 %cusan_isInvalid3377, %cusan_isInvalidLeft3379, !dbg !73
  %cusan_isInvalidFinal3381 = or i1 %cusan_isInvalid3380, %cusan_isInvalidPtr3355, !dbg !73
  %cusan_isInvalidOrEpoch3382 = or i1 %cusan_isInvalidFinal3381, %cusan_isEpochInvalidOrPtr3366, !dbg !73
  br i1 %cusan_isInvalidOrEpoch3382, label %cusan_warn3383, label %mem.cont3384, !dbg !73, !prof !19

mem.cont3384:                                     ; preds = %cusan_warn3383, %599
  store float %600, ptr %cusan_rawPtr3357, align 4, !dbg !73, !tbaa !77, !cusan_instrumented !14
  %603 = add nuw nsw i32 %573, 256, !dbg !366
  %604 = icmp slt i32 %603, %264, !dbg !367
  br i1 %604, label %572, label %.loopexit120.loopexit, !dbg !352, !llvm.loop !368

.loopexit120.loopexit:                            ; preds = %mem.cont3384
  br label %.loopexit120, !dbg !370

.loopexit120:                                     ; preds = %.loopexit120.loopexit, %.loopexit121
  tail call void @llvm.nvvm.barrier0(), !dbg !370
  br i1 %314, label %605, label %.loopexit119, !dbg !371

605:                                              ; preds = %.loopexit120
  %cusan_isInvalidRight3385 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3386 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3387 = or i1 %cusan_isInvalidRight3385, %cusan_isInvalidLeft3386
  br i1 %cusan_isInvalid3387, label %cusan_warn3388, label %mem.cont3389, !prof !19

mem.cont3389:                                     ; preds = %cusan_warn3388, %605
  %606 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268), align 4, !tbaa !181
  %607 = getelementptr inbounds nuw i8, ptr %104, i64 72
  %608 = icmp sgt i32 %606, 0
  br label %609, !dbg !371

609:                                              ; preds = %.loopexit118, %mem.cont3389
  %610 = phi i32 [ %14, %mem.cont3389 ], [ %625, %.loopexit118 ]
  %611 = mul nsw i32 %610, %606, !dbg !372
  %612 = add nsw i32 %611, %606
  br i1 %608, label %613, label %.loopexit118, !dbg !373

613:                                              ; preds = %609
  %cusan_lowerV3390 = ptrtoint ptr %607 to i64
  %614 = add i64 %cusan_lowerV3390, 8
  %cusan_isInvalidRight3391 = icmp ugt i64 %614, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3392 = sub i64 %cusan_lowerV3390, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3393 = icmp slt i64 %cusan_accessOff3392, 0
  %cusan_isInvalid3394 = or i1 %cusan_isInvalidRight3391, %cusan_isInvalidLeft3393
  br i1 %cusan_isInvalid3394, label %cusan_warn3395, label %mem.cont3396, !prof !19

mem.cont3396:                                     ; preds = %cusan_warn3395, %613
  %615 = load ptr, ptr %607, align 8, !tbaa !184
  br label %616, !dbg !373

616:                                              ; preds = %mem.cont3458, %mem.cont3396
  %617 = phi float [ 0.000000e+00, %mem.cont3396 ], [ %622, %mem.cont3458 ]
  %618 = phi i32 [ %611, %mem.cont3396 ], [ %623, %mem.cont3458 ]
  %619 = zext nneg i32 %618 to i64, !dbg !374
  %620 = getelementptr inbounds nuw float, ptr %615, i64 %619, !dbg !374
  %cusan_origPtrInt826 = ptrtoint ptr %615 to i64, !dbg !374
  %cusan_gepPtrInt827 = ptrtoint ptr %620 to i64, !dbg !374
  %cusan_isLocalShifted828 = lshr i64 %cusan_origPtrInt826, 48, !dbg !374
  %cusan_isLocal829 = and i64 %cusan_isLocalShifted828, 1, !dbg !374
  %cusan_dynOff830 = mul i64 %cusan_isLocal829, 8, !dbg !374
  %cusan_dynOff831 = add i64 %cusan_dynOff830, 41, !dbg !374
  %cusan_tagPart832 = lshr i64 %cusan_origPtrInt826, %cusan_dynOff831, !dbg !374
  %cusan_tag833 = and i64 %cusan_tagPart832, 63, !dbg !374
  %cusan_shiftBaseSize834 = add i64 %cusan_tag833, 3, !dbg !374
  %cusan_leastBits835 = xor i64 %cusan_origPtrInt826, %cusan_gepPtrInt827, !dbg !374
  %cusan_isInvalid836 = lshr i64 %cusan_leastBits835, %cusan_shiftBaseSize834, !dbg !374
  %cusan_isInvalidCmp837 = icmp ugt i64 %cusan_isInvalid836, 0, !dbg !374
  %cusan_isInvalidZExt838 = zext i1 %cusan_isInvalidCmp837 to i64, !dbg !374
  %cusan_isInvalidShifted839 = shl i64 %cusan_isInvalidZExt838, 63, !dbg !374
  %cusan_newGEPInt840 = or i64 %cusan_gepPtrInt827, %cusan_isInvalidShifted839, !dbg !374
  %cusan_newGEP841 = inttoptr i64 %cusan_newGEPInt840 to ptr, !dbg !374
  %cusan_ptrInt3397 = ptrtoint ptr %620 to i64, !dbg !374
  %cusan_isInvalidPtr3398 = icmp uge i64 %cusan_ptrInt3397, -9223372036854775808, !dbg !374
  %cusan_rawPtrInt3399 = and i64 %cusan_ptrInt3397, -1152640029630136321, !dbg !374
  %cusan_rawPtr3400 = inttoptr i64 %cusan_rawPtrInt3399 to ptr, !dbg !374
  %cusan_isLocalShifted3401 = lshr i64 %cusan_ptrInt3397, 48, !dbg !374
  %cusan_isLocal3402 = and i64 %cusan_isLocalShifted3401, 1, !dbg !374
  %cusan_dynOff3403 = mul i64 %cusan_isLocal3402, 8, !dbg !374
  %cusan_dynOff3404 = add i64 %cusan_dynOff3403, 41, !dbg !374
  %cusan_ptrEpoch3405 = lshr i64 %cusan_ptrInt3397, 54, !dbg !374
  %cusan_ptrEpochCast3406 = trunc i64 %cusan_ptrEpoch3405 to i8, !dbg !374
  %cusan_isEpochInvalid3407 = icmp ugt i8 %cusan_ptrEpochCast3406, %cusan_epochRem, !dbg !374
  %cusan_isLocali13408 = trunc i64 %cusan_isLocal3402 to i1, !dbg !374
  %cusan_isEpochInvalidOrPtr3409 = and i1 %cusan_isEpochInvalid3407, %cusan_isLocali13408, !dbg !374
  %cusan_tagPart3410 = lshr i64 %cusan_ptrInt3397, %cusan_dynOff3404, !dbg !374
  %cusan_tag3411 = and i64 %cusan_tagPart3410, 63, !dbg !374
  %cusan_alignMask3412 = shl i64 8, %cusan_tag3411, !dbg !374
  %cusan_alignMask3413 = sub i64 %cusan_alignMask3412, 1, !dbg !374
  %cusan_alignMask3414 = xor i64 %cusan_alignMask3413, -1, !dbg !374
  %cusan_alignedPtrInt3415 = and i64 %cusan_rawPtrInt3399, %cusan_alignMask3414, !dbg !374
  %cusan_alignedPtr3416 = inttoptr i64 %cusan_alignedPtrInt3415 to ptr, !dbg !374
  %cusan_exactSize3417 = load i64, ptr %cusan_alignedPtr3416, align 8, !dbg !374
  %cusan_bound3418 = add i64 %cusan_rawPtrInt3399, 4, !dbg !374
  %cusan_sizeBound3419 = add i64 %cusan_alignedPtrInt3415, %cusan_exactSize3417, !dbg !374
  %cusan_isInvalid3420 = icmp ugt i64 %cusan_bound3418, %cusan_sizeBound3419, !dbg !374
  %cusan_accessOff3421 = sub i64 %cusan_rawPtrInt3399, %cusan_alignedPtrInt3415, !dbg !374
  %cusan_isInvalidLeft3422 = icmp slt i64 %cusan_accessOff3421, 8, !dbg !374
  %cusan_isInvalid3423 = or i1 %cusan_isInvalid3420, %cusan_isInvalidLeft3422, !dbg !374
  %cusan_isInvalidFinal3424 = or i1 %cusan_isInvalid3423, %cusan_isInvalidPtr3398, !dbg !374
  %cusan_isInvalidOrEpoch3425 = or i1 %cusan_isInvalidFinal3424, %cusan_isEpochInvalidOrPtr3409, !dbg !374
  br i1 %cusan_isInvalidOrEpoch3425, label %cusan_warn3426, label %mem.cont3427, !dbg !374, !prof !19

mem.cont3427:                                     ; preds = %cusan_warn3426, %616
  %621 = load float, ptr %cusan_rawPtr3400, align 4, !dbg !374, !tbaa !77, !cusan_instrumented !14
  %622 = fadd contract float %617, %621, !dbg !375
  %cusan_ptrInt3428 = ptrtoint ptr %cusan_newGEP841 to i64, !dbg !376
  %cusan_isInvalidPtr3429 = icmp uge i64 %cusan_ptrInt3428, -9223372036854775808, !dbg !376
  %cusan_rawPtrInt3430 = and i64 %cusan_ptrInt3428, -1152640029630136321, !dbg !376
  %cusan_rawPtr3431 = inttoptr i64 %cusan_rawPtrInt3430 to ptr, !dbg !376
  %cusan_isLocalShifted3432 = lshr i64 %cusan_ptrInt3428, 48, !dbg !376
  %cusan_isLocal3433 = and i64 %cusan_isLocalShifted3432, 1, !dbg !376
  %cusan_dynOff3434 = mul i64 %cusan_isLocal3433, 8, !dbg !376
  %cusan_dynOff3435 = add i64 %cusan_dynOff3434, 41, !dbg !376
  %cusan_ptrEpoch3436 = lshr i64 %cusan_ptrInt3428, 54, !dbg !376
  %cusan_ptrEpochCast3437 = trunc i64 %cusan_ptrEpoch3436 to i8, !dbg !376
  %cusan_isEpochInvalid3438 = icmp ugt i8 %cusan_ptrEpochCast3437, %cusan_epochRem, !dbg !376
  %cusan_isLocali13439 = trunc i64 %cusan_isLocal3433 to i1, !dbg !376
  %cusan_isEpochInvalidOrPtr3440 = and i1 %cusan_isEpochInvalid3438, %cusan_isLocali13439, !dbg !376
  %cusan_tagPart3441 = lshr i64 %cusan_ptrInt3428, %cusan_dynOff3435, !dbg !376
  %cusan_tag3442 = and i64 %cusan_tagPart3441, 63, !dbg !376
  %cusan_alignMask3443 = shl i64 8, %cusan_tag3442, !dbg !376
  %cusan_alignMask3444 = sub i64 %cusan_alignMask3443, 1, !dbg !376
  %cusan_alignMask3445 = xor i64 %cusan_alignMask3444, -1, !dbg !376
  %cusan_alignedPtrInt3446 = and i64 %cusan_rawPtrInt3430, %cusan_alignMask3445, !dbg !376
  %cusan_alignedPtr3447 = inttoptr i64 %cusan_alignedPtrInt3446 to ptr, !dbg !376
  %cusan_exactSize3448 = load i64, ptr %cusan_alignedPtr3447, align 8, !dbg !376
  %cusan_bound3449 = add i64 %cusan_rawPtrInt3430, 4, !dbg !376
  %cusan_sizeBound3450 = add i64 %cusan_alignedPtrInt3446, %cusan_exactSize3448, !dbg !376
  %cusan_isInvalid3451 = icmp ugt i64 %cusan_bound3449, %cusan_sizeBound3450, !dbg !376
  %cusan_accessOff3452 = sub i64 %cusan_rawPtrInt3430, %cusan_alignedPtrInt3446, !dbg !376
  %cusan_isInvalidLeft3453 = icmp slt i64 %cusan_accessOff3452, 8, !dbg !376
  %cusan_isInvalid3454 = or i1 %cusan_isInvalid3451, %cusan_isInvalidLeft3453, !dbg !376
  %cusan_isInvalidFinal3455 = or i1 %cusan_isInvalid3454, %cusan_isInvalidPtr3429, !dbg !376
  %cusan_isInvalidOrEpoch3456 = or i1 %cusan_isInvalidFinal3455, %cusan_isEpochInvalidOrPtr3440, !dbg !376
  br i1 %cusan_isInvalidOrEpoch3456, label %cusan_warn3457, label %mem.cont3458, !dbg !376, !prof !19

mem.cont3458:                                     ; preds = %cusan_warn3457, %mem.cont3427
  store float %622, ptr %cusan_rawPtr3431, align 4, !dbg !376, !tbaa !77, !cusan_instrumented !14
  %623 = add nuw nsw i32 %618, 1, !dbg !377
  %624 = icmp slt i32 %623, %612, !dbg !378
  br i1 %624, label %616, label %.loopexit118.loopexit, !dbg !373, !llvm.loop !379

.loopexit118.loopexit:                            ; preds = %mem.cont3458
  br label %.loopexit118, !dbg !381

.loopexit118:                                     ; preds = %.loopexit118.loopexit, %609
  %625 = add nuw nsw i32 %610, 256, !dbg !381
  %626 = icmp slt i32 %625, %313, !dbg !382
  br i1 %626, label %609, label %.loopexit119.loopexit, !dbg !371, !llvm.loop !383

.loopexit119.loopexit:                            ; preds = %.loopexit118
  br label %.loopexit119, !dbg !385

.loopexit119:                                     ; preds = %.loopexit119.loopexit, %.loopexit120
  tail call void @llvm.nvvm.barrier0(), !dbg !385
  br i1 %338, label %627, label %.loopexit117, !dbg !386

627:                                              ; preds = %.loopexit119
  %cusan_isInvalidRight3459 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 284) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3460 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 284) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3461 = or i1 %cusan_isInvalidRight3459, %cusan_isInvalidLeft3460
  br i1 %cusan_isInvalid3461, label %cusan_warn3462, label %mem.cont3463, !prof !19

mem.cont3463:                                     ; preds = %cusan_warn3462, %627
  %628 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 284), align 4, !tbaa !220
  %629 = freeze i32 %628, !dbg !387
  %cusan_isInvalidRight3464 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 300) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3465 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 300) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3466 = or i1 %cusan_isInvalidRight3464, %cusan_isInvalidLeft3465
  br i1 %cusan_isInvalid3466, label %cusan_warn3467, label %mem.cont3468, !prof !19

mem.cont3468:                                     ; preds = %cusan_warn3467, %mem.cont3463
  %630 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 300), align 4, !tbaa !222
  %cusan_isInvalidRight3469 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 308) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3470 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 308) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3471 = or i1 %cusan_isInvalidRight3469, %cusan_isInvalidLeft3470
  br i1 %cusan_isInvalid3471, label %cusan_warn3472, label %mem.cont3473, !prof !19

mem.cont3473:                                     ; preds = %cusan_warn3472, %mem.cont3468
  %631 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 308), align 4, !tbaa !223
  %632 = getelementptr inbounds nuw i8, ptr %104, i64 72
  %cusan_lowerV3474 = ptrtoint ptr %632 to i64
  %633 = add i64 %cusan_lowerV3474, 8
  %cusan_isInvalidRight3475 = icmp ugt i64 %633, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3476 = sub i64 %cusan_lowerV3474, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3477 = icmp slt i64 %cusan_accessOff3476, 0
  %cusan_isInvalid3478 = or i1 %cusan_isInvalidRight3475, %cusan_isInvalidLeft3477
  br i1 %cusan_isInvalid3478, label %cusan_warn3479, label %mem.cont3480, !prof !19

mem.cont3480:                                     ; preds = %cusan_warn3479, %mem.cont3473
  %634 = load ptr, ptr %632, align 8, !tbaa !184
  %cusan_isInvalidRight3481 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3482 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3483 = or i1 %cusan_isInvalidRight3481, %cusan_isInvalidLeft3482
  br i1 %cusan_isInvalid3483, label %cusan_warn3484, label %mem.cont3485, !prof !19

mem.cont3485:                                     ; preds = %cusan_warn3484, %mem.cont3480
  %635 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268), align 4, !tbaa !181
  %636 = add i32 %630, -2, !dbg !386
  %637 = getelementptr inbounds nuw i8, ptr %104, i64 80
  %cusan_lowerV3486 = ptrtoint ptr %637 to i64
  %638 = add i64 %cusan_lowerV3486, 8
  %cusan_isInvalidRight3487 = icmp ugt i64 %638, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3488 = sub i64 %cusan_lowerV3486, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3489 = icmp slt i64 %cusan_accessOff3488, 0
  %cusan_isInvalid3490 = or i1 %cusan_isInvalidRight3487, %cusan_isInvalidLeft3489
  br i1 %cusan_isInvalid3490, label %cusan_warn3491, label %mem.cont3492, !prof !19

mem.cont3492:                                     ; preds = %cusan_warn3491, %mem.cont3485
  %639 = load ptr, ptr %637, align 8, !tbaa !224
  %640 = add i32 %631, -1
  br label %641, !dbg !386

641:                                              ; preds = %mem.cont3554, %mem.cont3492
  %642 = phi i32 [ %14, %mem.cont3492 ], [ %660, %mem.cont3554 ]
  %643 = add nuw nsw i32 %642, 1, !dbg !388
  %644 = sdiv i32 %643, %629, !dbg !387
  %645 = mul i32 %644, %629, !dbg !389
  %646 = sub i32 %643, %645, !dbg !389
  %647 = icmp eq i32 %643, %645, !dbg !390
  %648 = select i1 %647, i32 %629, i32 %646, !dbg !390
  %649 = sext i1 %647 to i32, !dbg !390
  %650 = add i32 %640, %644, !dbg !391
  %651 = add i32 %650, %649, !dbg !392
  %652 = mul nsw i32 %651, %635, !dbg !393
  %653 = add i32 %636, %648
  %654 = add nsw i32 %653, %652, !dbg !394
  %655 = sext i32 %654 to i64, !dbg !395
  %656 = getelementptr inbounds float, ptr %634, i64 %655, !dbg !395
  %cusan_origPtrInt842 = ptrtoint ptr %634 to i64, !dbg !395
  %cusan_gepPtrInt843 = ptrtoint ptr %656 to i64, !dbg !395
  %cusan_isLocalShifted844 = lshr i64 %cusan_origPtrInt842, 48, !dbg !395
  %cusan_isLocal845 = and i64 %cusan_isLocalShifted844, 1, !dbg !395
  %cusan_dynOff846 = mul i64 %cusan_isLocal845, 8, !dbg !395
  %cusan_dynOff847 = add i64 %cusan_dynOff846, 41, !dbg !395
  %cusan_tagPart848 = lshr i64 %cusan_origPtrInt842, %cusan_dynOff847, !dbg !395
  %cusan_tag849 = and i64 %cusan_tagPart848, 63, !dbg !395
  %cusan_shiftBaseSize850 = add i64 %cusan_tag849, 3, !dbg !395
  %cusan_leastBits851 = xor i64 %cusan_origPtrInt842, %cusan_gepPtrInt843, !dbg !395
  %cusan_isInvalid852 = lshr i64 %cusan_leastBits851, %cusan_shiftBaseSize850, !dbg !395
  %cusan_isInvalidCmp853 = icmp ugt i64 %cusan_isInvalid852, 0, !dbg !395
  %cusan_isInvalidZExt854 = zext i1 %cusan_isInvalidCmp853 to i64, !dbg !395
  %cusan_isInvalidShifted855 = shl i64 %cusan_isInvalidZExt854, 63, !dbg !395
  %cusan_newGEPInt856 = or i64 %cusan_gepPtrInt843, %cusan_isInvalidShifted855, !dbg !395
  %cusan_newGEP857 = inttoptr i64 %cusan_newGEPInt856 to ptr, !dbg !395
  %cusan_ptrInt3493 = ptrtoint ptr %cusan_newGEP857 to i64, !dbg !395
  %cusan_isInvalidPtr3494 = icmp uge i64 %cusan_ptrInt3493, -9223372036854775808, !dbg !395
  %cusan_rawPtrInt3495 = and i64 %cusan_ptrInt3493, -1152640029630136321, !dbg !395
  %cusan_rawPtr3496 = inttoptr i64 %cusan_rawPtrInt3495 to ptr, !dbg !395
  %cusan_isLocalShifted3497 = lshr i64 %cusan_ptrInt3493, 48, !dbg !395
  %cusan_isLocal3498 = and i64 %cusan_isLocalShifted3497, 1, !dbg !395
  %cusan_dynOff3499 = mul i64 %cusan_isLocal3498, 8, !dbg !395
  %cusan_dynOff3500 = add i64 %cusan_dynOff3499, 41, !dbg !395
  %cusan_ptrEpoch3501 = lshr i64 %cusan_ptrInt3493, 54, !dbg !395
  %cusan_ptrEpochCast3502 = trunc i64 %cusan_ptrEpoch3501 to i8, !dbg !395
  %cusan_isEpochInvalid3503 = icmp ugt i8 %cusan_ptrEpochCast3502, %cusan_epochRem, !dbg !395
  %cusan_isLocali13504 = trunc i64 %cusan_isLocal3498 to i1, !dbg !395
  %cusan_isEpochInvalidOrPtr3505 = and i1 %cusan_isEpochInvalid3503, %cusan_isLocali13504, !dbg !395
  %cusan_tagPart3506 = lshr i64 %cusan_ptrInt3493, %cusan_dynOff3500, !dbg !395
  %cusan_tag3507 = and i64 %cusan_tagPart3506, 63, !dbg !395
  %cusan_alignMask3508 = shl i64 8, %cusan_tag3507, !dbg !395
  %cusan_alignMask3509 = sub i64 %cusan_alignMask3508, 1, !dbg !395
  %cusan_alignMask3510 = xor i64 %cusan_alignMask3509, -1, !dbg !395
  %cusan_alignedPtrInt3511 = and i64 %cusan_rawPtrInt3495, %cusan_alignMask3510, !dbg !395
  %cusan_alignedPtr3512 = inttoptr i64 %cusan_alignedPtrInt3511 to ptr, !dbg !395
  %cusan_exactSize3513 = load i64, ptr %cusan_alignedPtr3512, align 8, !dbg !395
  %cusan_bound3514 = add i64 %cusan_rawPtrInt3495, 4, !dbg !395
  %cusan_sizeBound3515 = add i64 %cusan_alignedPtrInt3511, %cusan_exactSize3513, !dbg !395
  %cusan_isInvalid3516 = icmp ugt i64 %cusan_bound3514, %cusan_sizeBound3515, !dbg !395
  %cusan_accessOff3517 = sub i64 %cusan_rawPtrInt3495, %cusan_alignedPtrInt3511, !dbg !395
  %cusan_isInvalidLeft3518 = icmp slt i64 %cusan_accessOff3517, 8, !dbg !395
  %cusan_isInvalid3519 = or i1 %cusan_isInvalid3516, %cusan_isInvalidLeft3518, !dbg !395
  %cusan_isInvalidFinal3520 = or i1 %cusan_isInvalid3519, %cusan_isInvalidPtr3494, !dbg !395
  %cusan_isInvalidOrEpoch3521 = or i1 %cusan_isInvalidFinal3520, %cusan_isEpochInvalidOrPtr3505, !dbg !395
  br i1 %cusan_isInvalidOrEpoch3521, label %cusan_warn3522, label %mem.cont3523, !dbg !395, !prof !19

mem.cont3523:                                     ; preds = %cusan_warn3522, %641
  %657 = load float, ptr %cusan_rawPtr3496, align 4, !dbg !395, !tbaa !77, !cusan_instrumented !14
  %658 = zext nneg i32 %642 to i64, !dbg !396
  %659 = getelementptr inbounds nuw float, ptr %639, i64 %658, !dbg !396
  %cusan_origPtrInt858 = ptrtoint ptr %639 to i64, !dbg !397
  %cusan_gepPtrInt859 = ptrtoint ptr %659 to i64, !dbg !397
  %cusan_isLocalShifted860 = lshr i64 %cusan_origPtrInt858, 48, !dbg !397
  %cusan_isLocal861 = and i64 %cusan_isLocalShifted860, 1, !dbg !397
  %cusan_dynOff862 = mul i64 %cusan_isLocal861, 8, !dbg !397
  %cusan_dynOff863 = add i64 %cusan_dynOff862, 41, !dbg !397
  %cusan_tagPart864 = lshr i64 %cusan_origPtrInt858, %cusan_dynOff863, !dbg !397
  %cusan_tag865 = and i64 %cusan_tagPart864, 63, !dbg !397
  %cusan_shiftBaseSize866 = add i64 %cusan_tag865, 3, !dbg !397
  %cusan_leastBits867 = xor i64 %cusan_origPtrInt858, %cusan_gepPtrInt859, !dbg !397
  %cusan_isInvalid868 = lshr i64 %cusan_leastBits867, %cusan_shiftBaseSize866, !dbg !397
  %cusan_isInvalidCmp869 = icmp ugt i64 %cusan_isInvalid868, 0, !dbg !397
  %cusan_isInvalidZExt870 = zext i1 %cusan_isInvalidCmp869 to i64, !dbg !397
  %cusan_isInvalidShifted871 = shl i64 %cusan_isInvalidZExt870, 63, !dbg !397
  %cusan_newGEPInt872 = or i64 %cusan_gepPtrInt859, %cusan_isInvalidShifted871, !dbg !397
  %cusan_newGEP873 = inttoptr i64 %cusan_newGEPInt872 to ptr, !dbg !397
  %cusan_ptrInt3524 = ptrtoint ptr %cusan_newGEP873 to i64, !dbg !397
  %cusan_isInvalidPtr3525 = icmp uge i64 %cusan_ptrInt3524, -9223372036854775808, !dbg !397
  %cusan_rawPtrInt3526 = and i64 %cusan_ptrInt3524, -1152640029630136321, !dbg !397
  %cusan_rawPtr3527 = inttoptr i64 %cusan_rawPtrInt3526 to ptr, !dbg !397
  %cusan_isLocalShifted3528 = lshr i64 %cusan_ptrInt3524, 48, !dbg !397
  %cusan_isLocal3529 = and i64 %cusan_isLocalShifted3528, 1, !dbg !397
  %cusan_dynOff3530 = mul i64 %cusan_isLocal3529, 8, !dbg !397
  %cusan_dynOff3531 = add i64 %cusan_dynOff3530, 41, !dbg !397
  %cusan_ptrEpoch3532 = lshr i64 %cusan_ptrInt3524, 54, !dbg !397
  %cusan_ptrEpochCast3533 = trunc i64 %cusan_ptrEpoch3532 to i8, !dbg !397
  %cusan_isEpochInvalid3534 = icmp ugt i8 %cusan_ptrEpochCast3533, %cusan_epochRem, !dbg !397
  %cusan_isLocali13535 = trunc i64 %cusan_isLocal3529 to i1, !dbg !397
  %cusan_isEpochInvalidOrPtr3536 = and i1 %cusan_isEpochInvalid3534, %cusan_isLocali13535, !dbg !397
  %cusan_tagPart3537 = lshr i64 %cusan_ptrInt3524, %cusan_dynOff3531, !dbg !397
  %cusan_tag3538 = and i64 %cusan_tagPart3537, 63, !dbg !397
  %cusan_alignMask3539 = shl i64 8, %cusan_tag3538, !dbg !397
  %cusan_alignMask3540 = sub i64 %cusan_alignMask3539, 1, !dbg !397
  %cusan_alignMask3541 = xor i64 %cusan_alignMask3540, -1, !dbg !397
  %cusan_alignedPtrInt3542 = and i64 %cusan_rawPtrInt3526, %cusan_alignMask3541, !dbg !397
  %cusan_alignedPtr3543 = inttoptr i64 %cusan_alignedPtrInt3542 to ptr, !dbg !397
  %cusan_exactSize3544 = load i64, ptr %cusan_alignedPtr3543, align 8, !dbg !397
  %cusan_bound3545 = add i64 %cusan_rawPtrInt3526, 4, !dbg !397
  %cusan_sizeBound3546 = add i64 %cusan_alignedPtrInt3542, %cusan_exactSize3544, !dbg !397
  %cusan_isInvalid3547 = icmp ugt i64 %cusan_bound3545, %cusan_sizeBound3546, !dbg !397
  %cusan_accessOff3548 = sub i64 %cusan_rawPtrInt3526, %cusan_alignedPtrInt3542, !dbg !397
  %cusan_isInvalidLeft3549 = icmp slt i64 %cusan_accessOff3548, 8, !dbg !397
  %cusan_isInvalid3550 = or i1 %cusan_isInvalid3547, %cusan_isInvalidLeft3549, !dbg !397
  %cusan_isInvalidFinal3551 = or i1 %cusan_isInvalid3550, %cusan_isInvalidPtr3525, !dbg !397
  %cusan_isInvalidOrEpoch3552 = or i1 %cusan_isInvalidFinal3551, %cusan_isEpochInvalidOrPtr3536, !dbg !397
  br i1 %cusan_isInvalidOrEpoch3552, label %cusan_warn3553, label %mem.cont3554, !dbg !397, !prof !19

mem.cont3554:                                     ; preds = %cusan_warn3553, %mem.cont3523
  store float %657, ptr %cusan_rawPtr3527, align 4, !dbg !397, !tbaa !77, !cusan_instrumented !14
  %660 = add nuw nsw i32 %642, 256, !dbg !398
  %661 = icmp slt i32 %660, %337, !dbg !399
  br i1 %661, label %641, label %.loopexit117.loopexit, !dbg !386, !llvm.loop !400

.loopexit117.loopexit:                            ; preds = %mem.cont3554
  br label %.loopexit117, !dbg !402

.loopexit117:                                     ; preds = %.loopexit117.loopexit, %.loopexit119
  tail call void @llvm.nvvm.barrier0(), !dbg !402
  br i1 %375, label %662, label %.loopexit116, !dbg !403

662:                                              ; preds = %.loopexit117
  %cusan_isInvalidRight3555 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 316) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3556 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 316) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3557 = or i1 %cusan_isInvalidRight3555, %cusan_isInvalidLeft3556
  br i1 %cusan_isInvalid3557, label %cusan_warn3558, label %mem.cont3559, !prof !19

mem.cont3559:                                     ; preds = %cusan_warn3558, %662
  %663 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 316), align 4, !tbaa !244
  %cusan_isInvalidRight3560 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 324) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3561 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 324) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3562 = or i1 %cusan_isInvalidRight3560, %cusan_isInvalidLeft3561
  br i1 %cusan_isInvalid3562, label %cusan_warn3563, label %mem.cont3564, !prof !19

mem.cont3564:                                     ; preds = %cusan_warn3563, %mem.cont3559
  %664 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 324), align 4, !tbaa !245
  %665 = getelementptr inbounds nuw i8, ptr %104, i64 72
  %cusan_lowerV3565 = ptrtoint ptr %665 to i64
  %666 = add i64 %cusan_lowerV3565, 8
  %cusan_isInvalidRight3566 = icmp ugt i64 %666, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3567 = sub i64 %cusan_lowerV3565, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3568 = icmp slt i64 %cusan_accessOff3567, 0
  %cusan_isInvalid3569 = or i1 %cusan_isInvalidRight3566, %cusan_isInvalidLeft3568
  br i1 %cusan_isInvalid3569, label %cusan_warn3570, label %mem.cont3571, !prof !19

mem.cont3571:                                     ; preds = %cusan_warn3570, %mem.cont3564
  %667 = load ptr, ptr %665, align 8, !tbaa !184
  %cusan_isInvalidRight3572 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3573 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3574 = or i1 %cusan_isInvalidRight3572, %cusan_isInvalidLeft3573
  br i1 %cusan_isInvalid3574, label %cusan_warn3575, label %mem.cont3576, !prof !19

mem.cont3576:                                     ; preds = %cusan_warn3575, %mem.cont3571
  %668 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 268), align 4, !tbaa !181
  %669 = add i32 %663, -2, !dbg !403
  %670 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %cusan_lowerV3577 = ptrtoint ptr %670 to i64
  %671 = add i64 %cusan_lowerV3577, 8
  %cusan_isInvalidRight3578 = icmp ugt i64 %671, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3579 = sub i64 %cusan_lowerV3577, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3580 = icmp slt i64 %cusan_accessOff3579, 0
  %cusan_isInvalid3581 = or i1 %cusan_isInvalidRight3578, %cusan_isInvalidLeft3580
  br i1 %cusan_isInvalid3581, label %cusan_warn3582, label %mem.cont3583, !prof !19

mem.cont3583:                                     ; preds = %cusan_warn3582, %mem.cont3576
  %672 = load ptr, ptr %670, align 8, !tbaa !246
  %673 = add i32 %664, -1
  br label %674, !dbg !403

674:                                              ; preds = %mem.cont3645, %mem.cont3583
  %675 = phi i32 [ %14, %mem.cont3583 ], [ %693, %mem.cont3645 ]
  %676 = add nuw nsw i32 %675, 1, !dbg !404
  %677 = sdiv i32 %676, %429, !dbg !271
  %678 = mul i32 %677, %429, !dbg !405
  %679 = sub i32 %676, %678, !dbg !405
  %680 = icmp eq i32 %676, %678, !dbg !406
  %681 = select i1 %680, i32 %429, i32 %679, !dbg !406
  %682 = sext i1 %680 to i32, !dbg !406
  %683 = add i32 %673, %677, !dbg !407
  %684 = add i32 %683, %682, !dbg !408
  %685 = mul nsw i32 %684, %668, !dbg !409
  %686 = add i32 %669, %681
  %687 = add nsw i32 %686, %685, !dbg !410
  %688 = sext i32 %687 to i64, !dbg !411
  %689 = getelementptr inbounds float, ptr %667, i64 %688, !dbg !411
  %cusan_origPtrInt874 = ptrtoint ptr %667 to i64, !dbg !411
  %cusan_gepPtrInt875 = ptrtoint ptr %689 to i64, !dbg !411
  %cusan_isLocalShifted876 = lshr i64 %cusan_origPtrInt874, 48, !dbg !411
  %cusan_isLocal877 = and i64 %cusan_isLocalShifted876, 1, !dbg !411
  %cusan_dynOff878 = mul i64 %cusan_isLocal877, 8, !dbg !411
  %cusan_dynOff879 = add i64 %cusan_dynOff878, 41, !dbg !411
  %cusan_tagPart880 = lshr i64 %cusan_origPtrInt874, %cusan_dynOff879, !dbg !411
  %cusan_tag881 = and i64 %cusan_tagPart880, 63, !dbg !411
  %cusan_shiftBaseSize882 = add i64 %cusan_tag881, 3, !dbg !411
  %cusan_leastBits883 = xor i64 %cusan_origPtrInt874, %cusan_gepPtrInt875, !dbg !411
  %cusan_isInvalid884 = lshr i64 %cusan_leastBits883, %cusan_shiftBaseSize882, !dbg !411
  %cusan_isInvalidCmp885 = icmp ugt i64 %cusan_isInvalid884, 0, !dbg !411
  %cusan_isInvalidZExt886 = zext i1 %cusan_isInvalidCmp885 to i64, !dbg !411
  %cusan_isInvalidShifted887 = shl i64 %cusan_isInvalidZExt886, 63, !dbg !411
  %cusan_newGEPInt888 = or i64 %cusan_gepPtrInt875, %cusan_isInvalidShifted887, !dbg !411
  %cusan_newGEP889 = inttoptr i64 %cusan_newGEPInt888 to ptr, !dbg !411
  %cusan_ptrInt3584 = ptrtoint ptr %cusan_newGEP889 to i64, !dbg !411
  %cusan_isInvalidPtr3585 = icmp uge i64 %cusan_ptrInt3584, -9223372036854775808, !dbg !411
  %cusan_rawPtrInt3586 = and i64 %cusan_ptrInt3584, -1152640029630136321, !dbg !411
  %cusan_rawPtr3587 = inttoptr i64 %cusan_rawPtrInt3586 to ptr, !dbg !411
  %cusan_isLocalShifted3588 = lshr i64 %cusan_ptrInt3584, 48, !dbg !411
  %cusan_isLocal3589 = and i64 %cusan_isLocalShifted3588, 1, !dbg !411
  %cusan_dynOff3590 = mul i64 %cusan_isLocal3589, 8, !dbg !411
  %cusan_dynOff3591 = add i64 %cusan_dynOff3590, 41, !dbg !411
  %cusan_ptrEpoch3592 = lshr i64 %cusan_ptrInt3584, 54, !dbg !411
  %cusan_ptrEpochCast3593 = trunc i64 %cusan_ptrEpoch3592 to i8, !dbg !411
  %cusan_isEpochInvalid3594 = icmp ugt i8 %cusan_ptrEpochCast3593, %cusan_epochRem, !dbg !411
  %cusan_isLocali13595 = trunc i64 %cusan_isLocal3589 to i1, !dbg !411
  %cusan_isEpochInvalidOrPtr3596 = and i1 %cusan_isEpochInvalid3594, %cusan_isLocali13595, !dbg !411
  %cusan_tagPart3597 = lshr i64 %cusan_ptrInt3584, %cusan_dynOff3591, !dbg !411
  %cusan_tag3598 = and i64 %cusan_tagPart3597, 63, !dbg !411
  %cusan_alignMask3599 = shl i64 8, %cusan_tag3598, !dbg !411
  %cusan_alignMask3600 = sub i64 %cusan_alignMask3599, 1, !dbg !411
  %cusan_alignMask3601 = xor i64 %cusan_alignMask3600, -1, !dbg !411
  %cusan_alignedPtrInt3602 = and i64 %cusan_rawPtrInt3586, %cusan_alignMask3601, !dbg !411
  %cusan_alignedPtr3603 = inttoptr i64 %cusan_alignedPtrInt3602 to ptr, !dbg !411
  %cusan_exactSize3604 = load i64, ptr %cusan_alignedPtr3603, align 8, !dbg !411
  %cusan_bound3605 = add i64 %cusan_rawPtrInt3586, 4, !dbg !411
  %cusan_sizeBound3606 = add i64 %cusan_alignedPtrInt3602, %cusan_exactSize3604, !dbg !411
  %cusan_isInvalid3607 = icmp ugt i64 %cusan_bound3605, %cusan_sizeBound3606, !dbg !411
  %cusan_accessOff3608 = sub i64 %cusan_rawPtrInt3586, %cusan_alignedPtrInt3602, !dbg !411
  %cusan_isInvalidLeft3609 = icmp slt i64 %cusan_accessOff3608, 8, !dbg !411
  %cusan_isInvalid3610 = or i1 %cusan_isInvalid3607, %cusan_isInvalidLeft3609, !dbg !411
  %cusan_isInvalidFinal3611 = or i1 %cusan_isInvalid3610, %cusan_isInvalidPtr3585, !dbg !411
  %cusan_isInvalidOrEpoch3612 = or i1 %cusan_isInvalidFinal3611, %cusan_isEpochInvalidOrPtr3596, !dbg !411
  br i1 %cusan_isInvalidOrEpoch3612, label %cusan_warn3613, label %mem.cont3614, !dbg !411, !prof !19

mem.cont3614:                                     ; preds = %cusan_warn3613, %674
  %690 = load float, ptr %cusan_rawPtr3587, align 4, !dbg !411, !tbaa !77, !cusan_instrumented !14
  %691 = zext nneg i32 %675 to i64, !dbg !412
  %692 = getelementptr inbounds nuw float, ptr %672, i64 %691, !dbg !412
  %cusan_origPtrInt890 = ptrtoint ptr %672 to i64, !dbg !413
  %cusan_gepPtrInt891 = ptrtoint ptr %692 to i64, !dbg !413
  %cusan_isLocalShifted892 = lshr i64 %cusan_origPtrInt890, 48, !dbg !413
  %cusan_isLocal893 = and i64 %cusan_isLocalShifted892, 1, !dbg !413
  %cusan_dynOff894 = mul i64 %cusan_isLocal893, 8, !dbg !413
  %cusan_dynOff895 = add i64 %cusan_dynOff894, 41, !dbg !413
  %cusan_tagPart896 = lshr i64 %cusan_origPtrInt890, %cusan_dynOff895, !dbg !413
  %cusan_tag897 = and i64 %cusan_tagPart896, 63, !dbg !413
  %cusan_shiftBaseSize898 = add i64 %cusan_tag897, 3, !dbg !413
  %cusan_leastBits899 = xor i64 %cusan_origPtrInt890, %cusan_gepPtrInt891, !dbg !413
  %cusan_isInvalid900 = lshr i64 %cusan_leastBits899, %cusan_shiftBaseSize898, !dbg !413
  %cusan_isInvalidCmp901 = icmp ugt i64 %cusan_isInvalid900, 0, !dbg !413
  %cusan_isInvalidZExt902 = zext i1 %cusan_isInvalidCmp901 to i64, !dbg !413
  %cusan_isInvalidShifted903 = shl i64 %cusan_isInvalidZExt902, 63, !dbg !413
  %cusan_newGEPInt904 = or i64 %cusan_gepPtrInt891, %cusan_isInvalidShifted903, !dbg !413
  %cusan_newGEP905 = inttoptr i64 %cusan_newGEPInt904 to ptr, !dbg !413
  %cusan_ptrInt3615 = ptrtoint ptr %cusan_newGEP905 to i64, !dbg !413
  %cusan_isInvalidPtr3616 = icmp uge i64 %cusan_ptrInt3615, -9223372036854775808, !dbg !413
  %cusan_rawPtrInt3617 = and i64 %cusan_ptrInt3615, -1152640029630136321, !dbg !413
  %cusan_rawPtr3618 = inttoptr i64 %cusan_rawPtrInt3617 to ptr, !dbg !413
  %cusan_isLocalShifted3619 = lshr i64 %cusan_ptrInt3615, 48, !dbg !413
  %cusan_isLocal3620 = and i64 %cusan_isLocalShifted3619, 1, !dbg !413
  %cusan_dynOff3621 = mul i64 %cusan_isLocal3620, 8, !dbg !413
  %cusan_dynOff3622 = add i64 %cusan_dynOff3621, 41, !dbg !413
  %cusan_ptrEpoch3623 = lshr i64 %cusan_ptrInt3615, 54, !dbg !413
  %cusan_ptrEpochCast3624 = trunc i64 %cusan_ptrEpoch3623 to i8, !dbg !413
  %cusan_isEpochInvalid3625 = icmp ugt i8 %cusan_ptrEpochCast3624, %cusan_epochRem, !dbg !413
  %cusan_isLocali13626 = trunc i64 %cusan_isLocal3620 to i1, !dbg !413
  %cusan_isEpochInvalidOrPtr3627 = and i1 %cusan_isEpochInvalid3625, %cusan_isLocali13626, !dbg !413
  %cusan_tagPart3628 = lshr i64 %cusan_ptrInt3615, %cusan_dynOff3622, !dbg !413
  %cusan_tag3629 = and i64 %cusan_tagPart3628, 63, !dbg !413
  %cusan_alignMask3630 = shl i64 8, %cusan_tag3629, !dbg !413
  %cusan_alignMask3631 = sub i64 %cusan_alignMask3630, 1, !dbg !413
  %cusan_alignMask3632 = xor i64 %cusan_alignMask3631, -1, !dbg !413
  %cusan_alignedPtrInt3633 = and i64 %cusan_rawPtrInt3617, %cusan_alignMask3632, !dbg !413
  %cusan_alignedPtr3634 = inttoptr i64 %cusan_alignedPtrInt3633 to ptr, !dbg !413
  %cusan_exactSize3635 = load i64, ptr %cusan_alignedPtr3634, align 8, !dbg !413
  %cusan_bound3636 = add i64 %cusan_rawPtrInt3617, 4, !dbg !413
  %cusan_sizeBound3637 = add i64 %cusan_alignedPtrInt3633, %cusan_exactSize3635, !dbg !413
  %cusan_isInvalid3638 = icmp ugt i64 %cusan_bound3636, %cusan_sizeBound3637, !dbg !413
  %cusan_accessOff3639 = sub i64 %cusan_rawPtrInt3617, %cusan_alignedPtrInt3633, !dbg !413
  %cusan_isInvalidLeft3640 = icmp slt i64 %cusan_accessOff3639, 8, !dbg !413
  %cusan_isInvalid3641 = or i1 %cusan_isInvalid3638, %cusan_isInvalidLeft3640, !dbg !413
  %cusan_isInvalidFinal3642 = or i1 %cusan_isInvalid3641, %cusan_isInvalidPtr3616, !dbg !413
  %cusan_isInvalidOrEpoch3643 = or i1 %cusan_isInvalidFinal3642, %cusan_isEpochInvalidOrPtr3627, !dbg !413
  br i1 %cusan_isInvalidOrEpoch3643, label %cusan_warn3644, label %mem.cont3645, !dbg !413, !prof !19

mem.cont3645:                                     ; preds = %cusan_warn3644, %mem.cont3614
  store float %690, ptr %cusan_rawPtr3618, align 4, !dbg !413, !tbaa !77, !cusan_instrumented !14
  %693 = add nuw nsw i32 %675, 256, !dbg !414
  %694 = icmp slt i32 %693, %374, !dbg !415
  br i1 %694, label %674, label %.loopexit116.loopexit, !dbg !403, !llvm.loop !416

.loopexit116.loopexit:                            ; preds = %mem.cont3645
  br label %.loopexit116, !dbg !418

.loopexit116:                                     ; preds = %.loopexit116.loopexit, %.loopexit117
  tail call void @llvm.nvvm.barrier0(), !dbg !418
  br i1 %375, label %695, label %.loopexit115, !dbg !419

695:                                              ; preds = %.loopexit116
  %696 = getelementptr inbounds nuw i8, ptr %104, i64 80
  %cusan_lowerV3646 = ptrtoint ptr %696 to i64
  %697 = add i64 %cusan_lowerV3646, 8
  %cusan_isInvalidRight3647 = icmp ugt i64 %697, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3648 = sub i64 %cusan_lowerV3646, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3649 = icmp slt i64 %cusan_accessOff3648, 0
  %cusan_isInvalid3650 = or i1 %cusan_isInvalidRight3647, %cusan_isInvalidLeft3649
  br i1 %cusan_isInvalid3650, label %cusan_warn3651, label %mem.cont3652, !prof !19

mem.cont3652:                                     ; preds = %cusan_warn3651, %695
  %698 = load ptr, ptr %696, align 8, !tbaa !224
  %699 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %cusan_lowerV3653 = ptrtoint ptr %699 to i64
  %700 = add i64 %cusan_lowerV3653, 8
  %cusan_isInvalidRight3654 = icmp ugt i64 %700, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3655 = sub i64 %cusan_lowerV3653, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3656 = icmp slt i64 %cusan_accessOff3655, 0
  %cusan_isInvalid3657 = or i1 %cusan_isInvalidRight3654, %cusan_isInvalidLeft3656
  br i1 %cusan_isInvalid3657, label %cusan_warn3658, label %mem.cont3659, !prof !19

mem.cont3659:                                     ; preds = %cusan_warn3658, %mem.cont3652
  %701 = load ptr, ptr %699, align 8, !tbaa !246
  br label %705, !dbg !419

.loopexit115.loopexit:                            ; preds = %mem.cont3752
  br label %.loopexit115, !dbg !420

.loopexit115:                                     ; preds = %.loopexit115.loopexit, %.loopexit116
  br i1 %430, label %702, label %.loopexit114, !dbg !420

702:                                              ; preds = %.loopexit115
  %703 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %704 = icmp sgt i32 %374, 0
  br label %715, !dbg !420

705:                                              ; preds = %mem.cont3752, %mem.cont3659
  %706 = phi i32 [ %14, %mem.cont3659 ], [ %713, %mem.cont3752 ]
  %707 = zext nneg i32 %706 to i64, !dbg !421
  %708 = getelementptr inbounds nuw float, ptr %698, i64 %707, !dbg !421
  %cusan_origPtrInt906 = ptrtoint ptr %698 to i64, !dbg !421
  %cusan_gepPtrInt907 = ptrtoint ptr %708 to i64, !dbg !421
  %cusan_isLocalShifted908 = lshr i64 %cusan_origPtrInt906, 48, !dbg !421
  %cusan_isLocal909 = and i64 %cusan_isLocalShifted908, 1, !dbg !421
  %cusan_dynOff910 = mul i64 %cusan_isLocal909, 8, !dbg !421
  %cusan_dynOff911 = add i64 %cusan_dynOff910, 41, !dbg !421
  %cusan_tagPart912 = lshr i64 %cusan_origPtrInt906, %cusan_dynOff911, !dbg !421
  %cusan_tag913 = and i64 %cusan_tagPart912, 63, !dbg !421
  %cusan_shiftBaseSize914 = add i64 %cusan_tag913, 3, !dbg !421
  %cusan_leastBits915 = xor i64 %cusan_origPtrInt906, %cusan_gepPtrInt907, !dbg !421
  %cusan_isInvalid916 = lshr i64 %cusan_leastBits915, %cusan_shiftBaseSize914, !dbg !421
  %cusan_isInvalidCmp917 = icmp ugt i64 %cusan_isInvalid916, 0, !dbg !421
  %cusan_isInvalidZExt918 = zext i1 %cusan_isInvalidCmp917 to i64, !dbg !421
  %cusan_isInvalidShifted919 = shl i64 %cusan_isInvalidZExt918, 63, !dbg !421
  %cusan_newGEPInt920 = or i64 %cusan_gepPtrInt907, %cusan_isInvalidShifted919, !dbg !421
  %cusan_newGEP921 = inttoptr i64 %cusan_newGEPInt920 to ptr, !dbg !421
  %cusan_ptrInt3660 = ptrtoint ptr %cusan_newGEP921 to i64, !dbg !421
  %cusan_isInvalidPtr3661 = icmp uge i64 %cusan_ptrInt3660, -9223372036854775808, !dbg !421
  %cusan_rawPtrInt3662 = and i64 %cusan_ptrInt3660, -1152640029630136321, !dbg !421
  %cusan_rawPtr3663 = inttoptr i64 %cusan_rawPtrInt3662 to ptr, !dbg !421
  %cusan_isLocalShifted3664 = lshr i64 %cusan_ptrInt3660, 48, !dbg !421
  %cusan_isLocal3665 = and i64 %cusan_isLocalShifted3664, 1, !dbg !421
  %cusan_dynOff3666 = mul i64 %cusan_isLocal3665, 8, !dbg !421
  %cusan_dynOff3667 = add i64 %cusan_dynOff3666, 41, !dbg !421
  %cusan_ptrEpoch3668 = lshr i64 %cusan_ptrInt3660, 54, !dbg !421
  %cusan_ptrEpochCast3669 = trunc i64 %cusan_ptrEpoch3668 to i8, !dbg !421
  %cusan_isEpochInvalid3670 = icmp ugt i8 %cusan_ptrEpochCast3669, %cusan_epochRem, !dbg !421
  %cusan_isLocali13671 = trunc i64 %cusan_isLocal3665 to i1, !dbg !421
  %cusan_isEpochInvalidOrPtr3672 = and i1 %cusan_isEpochInvalid3670, %cusan_isLocali13671, !dbg !421
  %cusan_tagPart3673 = lshr i64 %cusan_ptrInt3660, %cusan_dynOff3667, !dbg !421
  %cusan_tag3674 = and i64 %cusan_tagPart3673, 63, !dbg !421
  %cusan_alignMask3675 = shl i64 8, %cusan_tag3674, !dbg !421
  %cusan_alignMask3676 = sub i64 %cusan_alignMask3675, 1, !dbg !421
  %cusan_alignMask3677 = xor i64 %cusan_alignMask3676, -1, !dbg !421
  %cusan_alignedPtrInt3678 = and i64 %cusan_rawPtrInt3662, %cusan_alignMask3677, !dbg !421
  %cusan_alignedPtr3679 = inttoptr i64 %cusan_alignedPtrInt3678 to ptr, !dbg !421
  %cusan_exactSize3680 = load i64, ptr %cusan_alignedPtr3679, align 8, !dbg !421
  %cusan_bound3681 = add i64 %cusan_rawPtrInt3662, 4, !dbg !421
  %cusan_sizeBound3682 = add i64 %cusan_alignedPtrInt3678, %cusan_exactSize3680, !dbg !421
  %cusan_isInvalid3683 = icmp ugt i64 %cusan_bound3681, %cusan_sizeBound3682, !dbg !421
  %cusan_accessOff3684 = sub i64 %cusan_rawPtrInt3662, %cusan_alignedPtrInt3678, !dbg !421
  %cusan_isInvalidLeft3685 = icmp slt i64 %cusan_accessOff3684, 8, !dbg !421
  %cusan_isInvalid3686 = or i1 %cusan_isInvalid3683, %cusan_isInvalidLeft3685, !dbg !421
  %cusan_isInvalidFinal3687 = or i1 %cusan_isInvalid3686, %cusan_isInvalidPtr3661, !dbg !421
  %cusan_isInvalidOrEpoch3688 = or i1 %cusan_isInvalidFinal3687, %cusan_isEpochInvalidOrPtr3672, !dbg !421
  br i1 %cusan_isInvalidOrEpoch3688, label %cusan_warn3689, label %mem.cont3690, !dbg !421, !prof !19

mem.cont3690:                                     ; preds = %cusan_warn3689, %705
  %709 = load float, ptr %cusan_rawPtr3663, align 4, !dbg !421, !tbaa !77, !cusan_instrumented !14
  %710 = getelementptr inbounds nuw float, ptr %701, i64 %707, !dbg !422
  %cusan_origPtrInt922 = ptrtoint ptr %701 to i64, !dbg !422
  %cusan_gepPtrInt923 = ptrtoint ptr %710 to i64, !dbg !422
  %cusan_isLocalShifted924 = lshr i64 %cusan_origPtrInt922, 48, !dbg !422
  %cusan_isLocal925 = and i64 %cusan_isLocalShifted924, 1, !dbg !422
  %cusan_dynOff926 = mul i64 %cusan_isLocal925, 8, !dbg !422
  %cusan_dynOff927 = add i64 %cusan_dynOff926, 41, !dbg !422
  %cusan_tagPart928 = lshr i64 %cusan_origPtrInt922, %cusan_dynOff927, !dbg !422
  %cusan_tag929 = and i64 %cusan_tagPart928, 63, !dbg !422
  %cusan_shiftBaseSize930 = add i64 %cusan_tag929, 3, !dbg !422
  %cusan_leastBits931 = xor i64 %cusan_origPtrInt922, %cusan_gepPtrInt923, !dbg !422
  %cusan_isInvalid932 = lshr i64 %cusan_leastBits931, %cusan_shiftBaseSize930, !dbg !422
  %cusan_isInvalidCmp933 = icmp ugt i64 %cusan_isInvalid932, 0, !dbg !422
  %cusan_isInvalidZExt934 = zext i1 %cusan_isInvalidCmp933 to i64, !dbg !422
  %cusan_isInvalidShifted935 = shl i64 %cusan_isInvalidZExt934, 63, !dbg !422
  %cusan_newGEPInt936 = or i64 %cusan_gepPtrInt923, %cusan_isInvalidShifted935, !dbg !422
  %cusan_newGEP937 = inttoptr i64 %cusan_newGEPInt936 to ptr, !dbg !422
  %cusan_ptrInt3691 = ptrtoint ptr %710 to i64, !dbg !422
  %cusan_isInvalidPtr3692 = icmp uge i64 %cusan_ptrInt3691, -9223372036854775808, !dbg !422
  %cusan_rawPtrInt3693 = and i64 %cusan_ptrInt3691, -1152640029630136321, !dbg !422
  %cusan_rawPtr3694 = inttoptr i64 %cusan_rawPtrInt3693 to ptr, !dbg !422
  %cusan_isLocalShifted3695 = lshr i64 %cusan_ptrInt3691, 48, !dbg !422
  %cusan_isLocal3696 = and i64 %cusan_isLocalShifted3695, 1, !dbg !422
  %cusan_dynOff3697 = mul i64 %cusan_isLocal3696, 8, !dbg !422
  %cusan_dynOff3698 = add i64 %cusan_dynOff3697, 41, !dbg !422
  %cusan_ptrEpoch3699 = lshr i64 %cusan_ptrInt3691, 54, !dbg !422
  %cusan_ptrEpochCast3700 = trunc i64 %cusan_ptrEpoch3699 to i8, !dbg !422
  %cusan_isEpochInvalid3701 = icmp ugt i8 %cusan_ptrEpochCast3700, %cusan_epochRem, !dbg !422
  %cusan_isLocali13702 = trunc i64 %cusan_isLocal3696 to i1, !dbg !422
  %cusan_isEpochInvalidOrPtr3703 = and i1 %cusan_isEpochInvalid3701, %cusan_isLocali13702, !dbg !422
  %cusan_tagPart3704 = lshr i64 %cusan_ptrInt3691, %cusan_dynOff3698, !dbg !422
  %cusan_tag3705 = and i64 %cusan_tagPart3704, 63, !dbg !422
  %cusan_alignMask3706 = shl i64 8, %cusan_tag3705, !dbg !422
  %cusan_alignMask3707 = sub i64 %cusan_alignMask3706, 1, !dbg !422
  %cusan_alignMask3708 = xor i64 %cusan_alignMask3707, -1, !dbg !422
  %cusan_alignedPtrInt3709 = and i64 %cusan_rawPtrInt3693, %cusan_alignMask3708, !dbg !422
  %cusan_alignedPtr3710 = inttoptr i64 %cusan_alignedPtrInt3709 to ptr, !dbg !422
  %cusan_exactSize3711 = load i64, ptr %cusan_alignedPtr3710, align 8, !dbg !422
  %cusan_bound3712 = add i64 %cusan_rawPtrInt3693, 4, !dbg !422
  %cusan_sizeBound3713 = add i64 %cusan_alignedPtrInt3709, %cusan_exactSize3711, !dbg !422
  %cusan_isInvalid3714 = icmp ugt i64 %cusan_bound3712, %cusan_sizeBound3713, !dbg !422
  %cusan_accessOff3715 = sub i64 %cusan_rawPtrInt3693, %cusan_alignedPtrInt3709, !dbg !422
  %cusan_isInvalidLeft3716 = icmp slt i64 %cusan_accessOff3715, 8, !dbg !422
  %cusan_isInvalid3717 = or i1 %cusan_isInvalid3714, %cusan_isInvalidLeft3716, !dbg !422
  %cusan_isInvalidFinal3718 = or i1 %cusan_isInvalid3717, %cusan_isInvalidPtr3692, !dbg !422
  %cusan_isInvalidOrEpoch3719 = or i1 %cusan_isInvalidFinal3718, %cusan_isEpochInvalidOrPtr3703, !dbg !422
  br i1 %cusan_isInvalidOrEpoch3719, label %cusan_warn3720, label %mem.cont3721, !dbg !422, !prof !19

mem.cont3721:                                     ; preds = %cusan_warn3720, %mem.cont3690
  %711 = load float, ptr %cusan_rawPtr3694, align 4, !dbg !422, !tbaa !77, !cusan_instrumented !14
  %712 = fsub contract float %709, %711, !dbg !423
  %cusan_ptrInt3722 = ptrtoint ptr %cusan_newGEP937 to i64, !dbg !424
  %cusan_isInvalidPtr3723 = icmp uge i64 %cusan_ptrInt3722, -9223372036854775808, !dbg !424
  %cusan_rawPtrInt3724 = and i64 %cusan_ptrInt3722, -1152640029630136321, !dbg !424
  %cusan_rawPtr3725 = inttoptr i64 %cusan_rawPtrInt3724 to ptr, !dbg !424
  %cusan_isLocalShifted3726 = lshr i64 %cusan_ptrInt3722, 48, !dbg !424
  %cusan_isLocal3727 = and i64 %cusan_isLocalShifted3726, 1, !dbg !424
  %cusan_dynOff3728 = mul i64 %cusan_isLocal3727, 8, !dbg !424
  %cusan_dynOff3729 = add i64 %cusan_dynOff3728, 41, !dbg !424
  %cusan_ptrEpoch3730 = lshr i64 %cusan_ptrInt3722, 54, !dbg !424
  %cusan_ptrEpochCast3731 = trunc i64 %cusan_ptrEpoch3730 to i8, !dbg !424
  %cusan_isEpochInvalid3732 = icmp ugt i8 %cusan_ptrEpochCast3731, %cusan_epochRem, !dbg !424
  %cusan_isLocali13733 = trunc i64 %cusan_isLocal3727 to i1, !dbg !424
  %cusan_isEpochInvalidOrPtr3734 = and i1 %cusan_isEpochInvalid3732, %cusan_isLocali13733, !dbg !424
  %cusan_tagPart3735 = lshr i64 %cusan_ptrInt3722, %cusan_dynOff3729, !dbg !424
  %cusan_tag3736 = and i64 %cusan_tagPart3735, 63, !dbg !424
  %cusan_alignMask3737 = shl i64 8, %cusan_tag3736, !dbg !424
  %cusan_alignMask3738 = sub i64 %cusan_alignMask3737, 1, !dbg !424
  %cusan_alignMask3739 = xor i64 %cusan_alignMask3738, -1, !dbg !424
  %cusan_alignedPtrInt3740 = and i64 %cusan_rawPtrInt3724, %cusan_alignMask3739, !dbg !424
  %cusan_alignedPtr3741 = inttoptr i64 %cusan_alignedPtrInt3740 to ptr, !dbg !424
  %cusan_exactSize3742 = load i64, ptr %cusan_alignedPtr3741, align 8, !dbg !424
  %cusan_bound3743 = add i64 %cusan_rawPtrInt3724, 4, !dbg !424
  %cusan_sizeBound3744 = add i64 %cusan_alignedPtrInt3740, %cusan_exactSize3742, !dbg !424
  %cusan_isInvalid3745 = icmp ugt i64 %cusan_bound3743, %cusan_sizeBound3744, !dbg !424
  %cusan_accessOff3746 = sub i64 %cusan_rawPtrInt3724, %cusan_alignedPtrInt3740, !dbg !424
  %cusan_isInvalidLeft3747 = icmp slt i64 %cusan_accessOff3746, 8, !dbg !424
  %cusan_isInvalid3748 = or i1 %cusan_isInvalid3745, %cusan_isInvalidLeft3747, !dbg !424
  %cusan_isInvalidFinal3749 = or i1 %cusan_isInvalid3748, %cusan_isInvalidPtr3723, !dbg !424
  %cusan_isInvalidOrEpoch3750 = or i1 %cusan_isInvalidFinal3749, %cusan_isEpochInvalidOrPtr3734, !dbg !424
  br i1 %cusan_isInvalidOrEpoch3750, label %cusan_warn3751, label %mem.cont3752, !dbg !424, !prof !19

mem.cont3752:                                     ; preds = %cusan_warn3751, %mem.cont3721
  store float %712, ptr %cusan_rawPtr3725, align 4, !dbg !424, !tbaa !77, !cusan_instrumented !14
  %713 = add nuw nsw i32 %706, 256, !dbg !425
  %714 = icmp slt i32 %713, %374, !dbg !426
  br i1 %714, label %705, label %.loopexit115.loopexit, !dbg !419, !llvm.loop !427

715:                                              ; preds = %.loopexit113, %702
  %716 = phi i32 [ %14, %702 ], [ %730, %.loopexit113 ]
  %717 = add nsw i32 %716, %374
  br i1 %704, label %718, label %.loopexit113, !dbg !429

718:                                              ; preds = %715
  %cusan_lowerV3753 = ptrtoint ptr %703 to i64
  %719 = add i64 %cusan_lowerV3753, 8
  %cusan_isInvalidRight3754 = icmp ugt i64 %719, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3755 = sub i64 %cusan_lowerV3753, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3756 = icmp slt i64 %cusan_accessOff3755, 0
  %cusan_isInvalid3757 = or i1 %cusan_isInvalidRight3754, %cusan_isInvalidLeft3756
  br i1 %cusan_isInvalid3757, label %cusan_warn3758, label %mem.cont3759, !prof !19

mem.cont3759:                                     ; preds = %cusan_warn3758, %718
  %720 = load ptr, ptr %703, align 8, !tbaa !246
  br label %721, !dbg !429

721:                                              ; preds = %mem.cont3821, %mem.cont3759
  %722 = phi float [ 0.000000e+00, %mem.cont3759 ], [ %727, %mem.cont3821 ]
  %723 = phi i32 [ %716, %mem.cont3759 ], [ %728, %mem.cont3821 ]
  %724 = sext i32 %723 to i64, !dbg !430
  %725 = getelementptr inbounds float, ptr %720, i64 %724, !dbg !430
  %cusan_origPtrInt938 = ptrtoint ptr %720 to i64, !dbg !430
  %cusan_gepPtrInt939 = ptrtoint ptr %725 to i64, !dbg !430
  %cusan_isLocalShifted940 = lshr i64 %cusan_origPtrInt938, 48, !dbg !430
  %cusan_isLocal941 = and i64 %cusan_isLocalShifted940, 1, !dbg !430
  %cusan_dynOff942 = mul i64 %cusan_isLocal941, 8, !dbg !430
  %cusan_dynOff943 = add i64 %cusan_dynOff942, 41, !dbg !430
  %cusan_tagPart944 = lshr i64 %cusan_origPtrInt938, %cusan_dynOff943, !dbg !430
  %cusan_tag945 = and i64 %cusan_tagPart944, 63, !dbg !430
  %cusan_shiftBaseSize946 = add i64 %cusan_tag945, 3, !dbg !430
  %cusan_leastBits947 = xor i64 %cusan_origPtrInt938, %cusan_gepPtrInt939, !dbg !430
  %cusan_isInvalid948 = lshr i64 %cusan_leastBits947, %cusan_shiftBaseSize946, !dbg !430
  %cusan_isInvalidCmp949 = icmp ugt i64 %cusan_isInvalid948, 0, !dbg !430
  %cusan_isInvalidZExt950 = zext i1 %cusan_isInvalidCmp949 to i64, !dbg !430
  %cusan_isInvalidShifted951 = shl i64 %cusan_isInvalidZExt950, 63, !dbg !430
  %cusan_newGEPInt952 = or i64 %cusan_gepPtrInt939, %cusan_isInvalidShifted951, !dbg !430
  %cusan_newGEP953 = inttoptr i64 %cusan_newGEPInt952 to ptr, !dbg !430
  %cusan_ptrInt3760 = ptrtoint ptr %725 to i64, !dbg !430
  %cusan_isInvalidPtr3761 = icmp uge i64 %cusan_ptrInt3760, -9223372036854775808, !dbg !430
  %cusan_rawPtrInt3762 = and i64 %cusan_ptrInt3760, -1152640029630136321, !dbg !430
  %cusan_rawPtr3763 = inttoptr i64 %cusan_rawPtrInt3762 to ptr, !dbg !430
  %cusan_isLocalShifted3764 = lshr i64 %cusan_ptrInt3760, 48, !dbg !430
  %cusan_isLocal3765 = and i64 %cusan_isLocalShifted3764, 1, !dbg !430
  %cusan_dynOff3766 = mul i64 %cusan_isLocal3765, 8, !dbg !430
  %cusan_dynOff3767 = add i64 %cusan_dynOff3766, 41, !dbg !430
  %cusan_ptrEpoch3768 = lshr i64 %cusan_ptrInt3760, 54, !dbg !430
  %cusan_ptrEpochCast3769 = trunc i64 %cusan_ptrEpoch3768 to i8, !dbg !430
  %cusan_isEpochInvalid3770 = icmp ugt i8 %cusan_ptrEpochCast3769, %cusan_epochRem, !dbg !430
  %cusan_isLocali13771 = trunc i64 %cusan_isLocal3765 to i1, !dbg !430
  %cusan_isEpochInvalidOrPtr3772 = and i1 %cusan_isEpochInvalid3770, %cusan_isLocali13771, !dbg !430
  %cusan_tagPart3773 = lshr i64 %cusan_ptrInt3760, %cusan_dynOff3767, !dbg !430
  %cusan_tag3774 = and i64 %cusan_tagPart3773, 63, !dbg !430
  %cusan_alignMask3775 = shl i64 8, %cusan_tag3774, !dbg !430
  %cusan_alignMask3776 = sub i64 %cusan_alignMask3775, 1, !dbg !430
  %cusan_alignMask3777 = xor i64 %cusan_alignMask3776, -1, !dbg !430
  %cusan_alignedPtrInt3778 = and i64 %cusan_rawPtrInt3762, %cusan_alignMask3777, !dbg !430
  %cusan_alignedPtr3779 = inttoptr i64 %cusan_alignedPtrInt3778 to ptr, !dbg !430
  %cusan_exactSize3780 = load i64, ptr %cusan_alignedPtr3779, align 8, !dbg !430
  %cusan_bound3781 = add i64 %cusan_rawPtrInt3762, 4, !dbg !430
  %cusan_sizeBound3782 = add i64 %cusan_alignedPtrInt3778, %cusan_exactSize3780, !dbg !430
  %cusan_isInvalid3783 = icmp ugt i64 %cusan_bound3781, %cusan_sizeBound3782, !dbg !430
  %cusan_accessOff3784 = sub i64 %cusan_rawPtrInt3762, %cusan_alignedPtrInt3778, !dbg !430
  %cusan_isInvalidLeft3785 = icmp slt i64 %cusan_accessOff3784, 8, !dbg !430
  %cusan_isInvalid3786 = or i1 %cusan_isInvalid3783, %cusan_isInvalidLeft3785, !dbg !430
  %cusan_isInvalidFinal3787 = or i1 %cusan_isInvalid3786, %cusan_isInvalidPtr3761, !dbg !430
  %cusan_isInvalidOrEpoch3788 = or i1 %cusan_isInvalidFinal3787, %cusan_isEpochInvalidOrPtr3772, !dbg !430
  br i1 %cusan_isInvalidOrEpoch3788, label %cusan_warn3789, label %mem.cont3790, !dbg !430, !prof !19

mem.cont3790:                                     ; preds = %cusan_warn3789, %721
  %726 = load float, ptr %cusan_rawPtr3763, align 4, !dbg !430, !tbaa !77, !cusan_instrumented !14
  %727 = fadd contract float %722, %726, !dbg !431
  %cusan_ptrInt3791 = ptrtoint ptr %cusan_newGEP953 to i64, !dbg !432
  %cusan_isInvalidPtr3792 = icmp uge i64 %cusan_ptrInt3791, -9223372036854775808, !dbg !432
  %cusan_rawPtrInt3793 = and i64 %cusan_ptrInt3791, -1152640029630136321, !dbg !432
  %cusan_rawPtr3794 = inttoptr i64 %cusan_rawPtrInt3793 to ptr, !dbg !432
  %cusan_isLocalShifted3795 = lshr i64 %cusan_ptrInt3791, 48, !dbg !432
  %cusan_isLocal3796 = and i64 %cusan_isLocalShifted3795, 1, !dbg !432
  %cusan_dynOff3797 = mul i64 %cusan_isLocal3796, 8, !dbg !432
  %cusan_dynOff3798 = add i64 %cusan_dynOff3797, 41, !dbg !432
  %cusan_ptrEpoch3799 = lshr i64 %cusan_ptrInt3791, 54, !dbg !432
  %cusan_ptrEpochCast3800 = trunc i64 %cusan_ptrEpoch3799 to i8, !dbg !432
  %cusan_isEpochInvalid3801 = icmp ugt i8 %cusan_ptrEpochCast3800, %cusan_epochRem, !dbg !432
  %cusan_isLocali13802 = trunc i64 %cusan_isLocal3796 to i1, !dbg !432
  %cusan_isEpochInvalidOrPtr3803 = and i1 %cusan_isEpochInvalid3801, %cusan_isLocali13802, !dbg !432
  %cusan_tagPart3804 = lshr i64 %cusan_ptrInt3791, %cusan_dynOff3798, !dbg !432
  %cusan_tag3805 = and i64 %cusan_tagPart3804, 63, !dbg !432
  %cusan_alignMask3806 = shl i64 8, %cusan_tag3805, !dbg !432
  %cusan_alignMask3807 = sub i64 %cusan_alignMask3806, 1, !dbg !432
  %cusan_alignMask3808 = xor i64 %cusan_alignMask3807, -1, !dbg !432
  %cusan_alignedPtrInt3809 = and i64 %cusan_rawPtrInt3793, %cusan_alignMask3808, !dbg !432
  %cusan_alignedPtr3810 = inttoptr i64 %cusan_alignedPtrInt3809 to ptr, !dbg !432
  %cusan_exactSize3811 = load i64, ptr %cusan_alignedPtr3810, align 8, !dbg !432
  %cusan_bound3812 = add i64 %cusan_rawPtrInt3793, 4, !dbg !432
  %cusan_sizeBound3813 = add i64 %cusan_alignedPtrInt3809, %cusan_exactSize3811, !dbg !432
  %cusan_isInvalid3814 = icmp ugt i64 %cusan_bound3812, %cusan_sizeBound3813, !dbg !432
  %cusan_accessOff3815 = sub i64 %cusan_rawPtrInt3793, %cusan_alignedPtrInt3809, !dbg !432
  %cusan_isInvalidLeft3816 = icmp slt i64 %cusan_accessOff3815, 8, !dbg !432
  %cusan_isInvalid3817 = or i1 %cusan_isInvalid3814, %cusan_isInvalidLeft3816, !dbg !432
  %cusan_isInvalidFinal3818 = or i1 %cusan_isInvalid3817, %cusan_isInvalidPtr3792, !dbg !432
  %cusan_isInvalidOrEpoch3819 = or i1 %cusan_isInvalidFinal3818, %cusan_isEpochInvalidOrPtr3803, !dbg !432
  br i1 %cusan_isInvalidOrEpoch3819, label %cusan_warn3820, label %mem.cont3821, !dbg !432, !prof !19

mem.cont3821:                                     ; preds = %cusan_warn3820, %mem.cont3790
  store float %727, ptr %cusan_rawPtr3794, align 4, !dbg !432, !tbaa !77, !cusan_instrumented !14
  %728 = add nsw i32 %723, %429, !dbg !433
  %729 = icmp slt i32 %728, %717, !dbg !434
  br i1 %729, label %721, label %.loopexit113.loopexit, !dbg !429, !llvm.loop !435

.loopexit113.loopexit:                            ; preds = %mem.cont3821
  br label %.loopexit113, !dbg !437

.loopexit113:                                     ; preds = %.loopexit113.loopexit, %715
  %730 = add nuw nsw i32 %716, 256, !dbg !437
  %731 = icmp slt i32 %730, %429, !dbg !438
  br i1 %731, label %715, label %.loopexit114.loopexit, !dbg !420, !llvm.loop !439

.loopexit114.loopexit:                            ; preds = %.loopexit113
  br label %.loopexit114, !dbg !441

.loopexit114:                                     ; preds = %.loopexit114.loopexit, %.loopexit115
  tail call void @llvm.nvvm.barrier0(), !dbg !441
  br i1 %452, label %732, label %.loopexit112, !dbg !442

732:                                              ; preds = %.loopexit114
  %cusan_isInvalidRight3822 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 348) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3823 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 348) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3824 = or i1 %cusan_isInvalidRight3822, %cusan_isInvalidLeft3823
  br i1 %cusan_isInvalid3824, label %cusan_warn3825, label %mem.cont3826, !prof !19

mem.cont3826:                                     ; preds = %cusan_warn3825, %732
  %733 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 348), align 4, !tbaa !289
  %734 = freeze i32 %733, !dbg !443
  %cusan_isInvalidRight3827 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 364) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3828 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 364) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3829 = or i1 %cusan_isInvalidRight3827, %cusan_isInvalidLeft3828
  br i1 %cusan_isInvalid3829, label %cusan_warn3830, label %mem.cont3831, !prof !19

mem.cont3831:                                     ; preds = %cusan_warn3830, %mem.cont3826
  %735 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 364), align 4, !tbaa !291
  %cusan_isInvalidRight3832 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 372) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3833 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 372) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3834 = or i1 %cusan_isInvalidRight3832, %cusan_isInvalidLeft3833
  br i1 %cusan_isInvalid3834, label %cusan_warn3835, label %mem.cont3836, !prof !19

mem.cont3836:                                     ; preds = %cusan_warn3835, %mem.cont3831
  %736 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 372), align 4, !tbaa !292
  %737 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %cusan_lowerV3837 = ptrtoint ptr %737 to i64
  %738 = add i64 %cusan_lowerV3837, 8
  %cusan_isInvalidRight3838 = icmp ugt i64 %738, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3839 = sub i64 %cusan_lowerV3837, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3840 = icmp slt i64 %cusan_accessOff3839, 0
  %cusan_isInvalid3841 = or i1 %cusan_isInvalidRight3838, %cusan_isInvalidLeft3840
  br i1 %cusan_isInvalid3841, label %cusan_warn3842, label %mem.cont3843, !prof !19

mem.cont3843:                                     ; preds = %cusan_warn3842, %mem.cont3836
  %739 = load ptr, ptr %737, align 8, !tbaa !246
  %740 = add i32 %735, -2, !dbg !442
  %741 = getelementptr inbounds nuw i8, ptr %104, i64 96
  %cusan_lowerV3844 = ptrtoint ptr %741 to i64
  %742 = add i64 %cusan_lowerV3844, 8
  %cusan_isInvalidRight3845 = icmp ugt i64 %742, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3846 = sub i64 %cusan_lowerV3844, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3847 = icmp slt i64 %cusan_accessOff3846, 0
  %cusan_isInvalid3848 = or i1 %cusan_isInvalidRight3845, %cusan_isInvalidLeft3847
  br i1 %cusan_isInvalid3848, label %cusan_warn3849, label %mem.cont3850, !prof !19

mem.cont3850:                                     ; preds = %cusan_warn3849, %mem.cont3843
  %743 = load ptr, ptr %741, align 8, !tbaa !293
  %744 = add i32 %736, -1
  br label %745, !dbg !442

745:                                              ; preds = %mem.cont3912, %mem.cont3850
  %746 = phi i32 [ %14, %mem.cont3850 ], [ %764, %mem.cont3912 ]
  %747 = add nuw nsw i32 %746, 1, !dbg !444
  %748 = sdiv i32 %747, %734, !dbg !443
  %749 = mul i32 %748, %734, !dbg !445
  %750 = sub i32 %747, %749, !dbg !445
  %751 = icmp eq i32 %747, %749, !dbg !446
  %752 = select i1 %751, i32 %734, i32 %750, !dbg !446
  %753 = sext i1 %751 to i32, !dbg !446
  %754 = add i32 %744, %748, !dbg !447
  %755 = add i32 %754, %753, !dbg !448
  %756 = mul nsw i32 %755, %429, !dbg !449
  %757 = add i32 %740, %752
  %758 = add nsw i32 %757, %756, !dbg !450
  %759 = sext i32 %758 to i64, !dbg !451
  %760 = getelementptr inbounds float, ptr %739, i64 %759, !dbg !451
  %cusan_origPtrInt954 = ptrtoint ptr %739 to i64, !dbg !451
  %cusan_gepPtrInt955 = ptrtoint ptr %760 to i64, !dbg !451
  %cusan_isLocalShifted956 = lshr i64 %cusan_origPtrInt954, 48, !dbg !451
  %cusan_isLocal957 = and i64 %cusan_isLocalShifted956, 1, !dbg !451
  %cusan_dynOff958 = mul i64 %cusan_isLocal957, 8, !dbg !451
  %cusan_dynOff959 = add i64 %cusan_dynOff958, 41, !dbg !451
  %cusan_tagPart960 = lshr i64 %cusan_origPtrInt954, %cusan_dynOff959, !dbg !451
  %cusan_tag961 = and i64 %cusan_tagPart960, 63, !dbg !451
  %cusan_shiftBaseSize962 = add i64 %cusan_tag961, 3, !dbg !451
  %cusan_leastBits963 = xor i64 %cusan_origPtrInt954, %cusan_gepPtrInt955, !dbg !451
  %cusan_isInvalid964 = lshr i64 %cusan_leastBits963, %cusan_shiftBaseSize962, !dbg !451
  %cusan_isInvalidCmp965 = icmp ugt i64 %cusan_isInvalid964, 0, !dbg !451
  %cusan_isInvalidZExt966 = zext i1 %cusan_isInvalidCmp965 to i64, !dbg !451
  %cusan_isInvalidShifted967 = shl i64 %cusan_isInvalidZExt966, 63, !dbg !451
  %cusan_newGEPInt968 = or i64 %cusan_gepPtrInt955, %cusan_isInvalidShifted967, !dbg !451
  %cusan_newGEP969 = inttoptr i64 %cusan_newGEPInt968 to ptr, !dbg !451
  %cusan_ptrInt3851 = ptrtoint ptr %cusan_newGEP969 to i64, !dbg !451
  %cusan_isInvalidPtr3852 = icmp uge i64 %cusan_ptrInt3851, -9223372036854775808, !dbg !451
  %cusan_rawPtrInt3853 = and i64 %cusan_ptrInt3851, -1152640029630136321, !dbg !451
  %cusan_rawPtr3854 = inttoptr i64 %cusan_rawPtrInt3853 to ptr, !dbg !451
  %cusan_isLocalShifted3855 = lshr i64 %cusan_ptrInt3851, 48, !dbg !451
  %cusan_isLocal3856 = and i64 %cusan_isLocalShifted3855, 1, !dbg !451
  %cusan_dynOff3857 = mul i64 %cusan_isLocal3856, 8, !dbg !451
  %cusan_dynOff3858 = add i64 %cusan_dynOff3857, 41, !dbg !451
  %cusan_ptrEpoch3859 = lshr i64 %cusan_ptrInt3851, 54, !dbg !451
  %cusan_ptrEpochCast3860 = trunc i64 %cusan_ptrEpoch3859 to i8, !dbg !451
  %cusan_isEpochInvalid3861 = icmp ugt i8 %cusan_ptrEpochCast3860, %cusan_epochRem, !dbg !451
  %cusan_isLocali13862 = trunc i64 %cusan_isLocal3856 to i1, !dbg !451
  %cusan_isEpochInvalidOrPtr3863 = and i1 %cusan_isEpochInvalid3861, %cusan_isLocali13862, !dbg !451
  %cusan_tagPart3864 = lshr i64 %cusan_ptrInt3851, %cusan_dynOff3858, !dbg !451
  %cusan_tag3865 = and i64 %cusan_tagPart3864, 63, !dbg !451
  %cusan_alignMask3866 = shl i64 8, %cusan_tag3865, !dbg !451
  %cusan_alignMask3867 = sub i64 %cusan_alignMask3866, 1, !dbg !451
  %cusan_alignMask3868 = xor i64 %cusan_alignMask3867, -1, !dbg !451
  %cusan_alignedPtrInt3869 = and i64 %cusan_rawPtrInt3853, %cusan_alignMask3868, !dbg !451
  %cusan_alignedPtr3870 = inttoptr i64 %cusan_alignedPtrInt3869 to ptr, !dbg !451
  %cusan_exactSize3871 = load i64, ptr %cusan_alignedPtr3870, align 8, !dbg !451
  %cusan_bound3872 = add i64 %cusan_rawPtrInt3853, 4, !dbg !451
  %cusan_sizeBound3873 = add i64 %cusan_alignedPtrInt3869, %cusan_exactSize3871, !dbg !451
  %cusan_isInvalid3874 = icmp ugt i64 %cusan_bound3872, %cusan_sizeBound3873, !dbg !451
  %cusan_accessOff3875 = sub i64 %cusan_rawPtrInt3853, %cusan_alignedPtrInt3869, !dbg !451
  %cusan_isInvalidLeft3876 = icmp slt i64 %cusan_accessOff3875, 8, !dbg !451
  %cusan_isInvalid3877 = or i1 %cusan_isInvalid3874, %cusan_isInvalidLeft3876, !dbg !451
  %cusan_isInvalidFinal3878 = or i1 %cusan_isInvalid3877, %cusan_isInvalidPtr3852, !dbg !451
  %cusan_isInvalidOrEpoch3879 = or i1 %cusan_isInvalidFinal3878, %cusan_isEpochInvalidOrPtr3863, !dbg !451
  br i1 %cusan_isInvalidOrEpoch3879, label %cusan_warn3880, label %mem.cont3881, !dbg !451, !prof !19

mem.cont3881:                                     ; preds = %cusan_warn3880, %745
  %761 = load float, ptr %cusan_rawPtr3854, align 4, !dbg !451, !tbaa !77, !cusan_instrumented !14
  %762 = zext nneg i32 %746 to i64, !dbg !452
  %763 = getelementptr inbounds nuw float, ptr %743, i64 %762, !dbg !452
  %cusan_origPtrInt970 = ptrtoint ptr %743 to i64, !dbg !453
  %cusan_gepPtrInt971 = ptrtoint ptr %763 to i64, !dbg !453
  %cusan_isLocalShifted972 = lshr i64 %cusan_origPtrInt970, 48, !dbg !453
  %cusan_isLocal973 = and i64 %cusan_isLocalShifted972, 1, !dbg !453
  %cusan_dynOff974 = mul i64 %cusan_isLocal973, 8, !dbg !453
  %cusan_dynOff975 = add i64 %cusan_dynOff974, 41, !dbg !453
  %cusan_tagPart976 = lshr i64 %cusan_origPtrInt970, %cusan_dynOff975, !dbg !453
  %cusan_tag977 = and i64 %cusan_tagPart976, 63, !dbg !453
  %cusan_shiftBaseSize978 = add i64 %cusan_tag977, 3, !dbg !453
  %cusan_leastBits979 = xor i64 %cusan_origPtrInt970, %cusan_gepPtrInt971, !dbg !453
  %cusan_isInvalid980 = lshr i64 %cusan_leastBits979, %cusan_shiftBaseSize978, !dbg !453
  %cusan_isInvalidCmp981 = icmp ugt i64 %cusan_isInvalid980, 0, !dbg !453
  %cusan_isInvalidZExt982 = zext i1 %cusan_isInvalidCmp981 to i64, !dbg !453
  %cusan_isInvalidShifted983 = shl i64 %cusan_isInvalidZExt982, 63, !dbg !453
  %cusan_newGEPInt984 = or i64 %cusan_gepPtrInt971, %cusan_isInvalidShifted983, !dbg !453
  %cusan_newGEP985 = inttoptr i64 %cusan_newGEPInt984 to ptr, !dbg !453
  %cusan_ptrInt3882 = ptrtoint ptr %cusan_newGEP985 to i64, !dbg !453
  %cusan_isInvalidPtr3883 = icmp uge i64 %cusan_ptrInt3882, -9223372036854775808, !dbg !453
  %cusan_rawPtrInt3884 = and i64 %cusan_ptrInt3882, -1152640029630136321, !dbg !453
  %cusan_rawPtr3885 = inttoptr i64 %cusan_rawPtrInt3884 to ptr, !dbg !453
  %cusan_isLocalShifted3886 = lshr i64 %cusan_ptrInt3882, 48, !dbg !453
  %cusan_isLocal3887 = and i64 %cusan_isLocalShifted3886, 1, !dbg !453
  %cusan_dynOff3888 = mul i64 %cusan_isLocal3887, 8, !dbg !453
  %cusan_dynOff3889 = add i64 %cusan_dynOff3888, 41, !dbg !453
  %cusan_ptrEpoch3890 = lshr i64 %cusan_ptrInt3882, 54, !dbg !453
  %cusan_ptrEpochCast3891 = trunc i64 %cusan_ptrEpoch3890 to i8, !dbg !453
  %cusan_isEpochInvalid3892 = icmp ugt i8 %cusan_ptrEpochCast3891, %cusan_epochRem, !dbg !453
  %cusan_isLocali13893 = trunc i64 %cusan_isLocal3887 to i1, !dbg !453
  %cusan_isEpochInvalidOrPtr3894 = and i1 %cusan_isEpochInvalid3892, %cusan_isLocali13893, !dbg !453
  %cusan_tagPart3895 = lshr i64 %cusan_ptrInt3882, %cusan_dynOff3889, !dbg !453
  %cusan_tag3896 = and i64 %cusan_tagPart3895, 63, !dbg !453
  %cusan_alignMask3897 = shl i64 8, %cusan_tag3896, !dbg !453
  %cusan_alignMask3898 = sub i64 %cusan_alignMask3897, 1, !dbg !453
  %cusan_alignMask3899 = xor i64 %cusan_alignMask3898, -1, !dbg !453
  %cusan_alignedPtrInt3900 = and i64 %cusan_rawPtrInt3884, %cusan_alignMask3899, !dbg !453
  %cusan_alignedPtr3901 = inttoptr i64 %cusan_alignedPtrInt3900 to ptr, !dbg !453
  %cusan_exactSize3902 = load i64, ptr %cusan_alignedPtr3901, align 8, !dbg !453
  %cusan_bound3903 = add i64 %cusan_rawPtrInt3884, 4, !dbg !453
  %cusan_sizeBound3904 = add i64 %cusan_alignedPtrInt3900, %cusan_exactSize3902, !dbg !453
  %cusan_isInvalid3905 = icmp ugt i64 %cusan_bound3903, %cusan_sizeBound3904, !dbg !453
  %cusan_accessOff3906 = sub i64 %cusan_rawPtrInt3884, %cusan_alignedPtrInt3900, !dbg !453
  %cusan_isInvalidLeft3907 = icmp slt i64 %cusan_accessOff3906, 8, !dbg !453
  %cusan_isInvalid3908 = or i1 %cusan_isInvalid3905, %cusan_isInvalidLeft3907, !dbg !453
  %cusan_isInvalidFinal3909 = or i1 %cusan_isInvalid3908, %cusan_isInvalidPtr3883, !dbg !453
  %cusan_isInvalidOrEpoch3910 = or i1 %cusan_isInvalidFinal3909, %cusan_isEpochInvalidOrPtr3894, !dbg !453
  br i1 %cusan_isInvalidOrEpoch3910, label %cusan_warn3911, label %mem.cont3912, !dbg !453, !prof !19

mem.cont3912:                                     ; preds = %cusan_warn3911, %mem.cont3881
  store float %761, ptr %cusan_rawPtr3885, align 4, !dbg !453, !tbaa !77, !cusan_instrumented !14
  %764 = add nuw nsw i32 %746, 256, !dbg !454
  %765 = icmp slt i32 %764, %451, !dbg !455
  br i1 %765, label %745, label %.loopexit112.loopexit, !dbg !442, !llvm.loop !456

.loopexit112.loopexit:                            ; preds = %mem.cont3912
  br label %.loopexit112, !dbg !458

.loopexit112:                                     ; preds = %.loopexit112.loopexit, %.loopexit114
  tail call void @llvm.nvvm.barrier0(), !dbg !458
  br i1 %488, label %766, label %.loopexit111, !dbg !459

766:                                              ; preds = %.loopexit112
  %cusan_isInvalidRight3913 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 396) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3914 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 396) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3915 = or i1 %cusan_isInvalidRight3913, %cusan_isInvalidLeft3914
  br i1 %cusan_isInvalid3915, label %cusan_warn3916, label %mem.cont3917, !prof !19

mem.cont3917:                                     ; preds = %cusan_warn3916, %766
  %767 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 396), align 4, !tbaa !311
  %768 = freeze i32 %767, !dbg !460
  %cusan_isInvalidRight3918 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 380) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3919 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 380) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3920 = or i1 %cusan_isInvalidRight3918, %cusan_isInvalidLeft3919
  br i1 %cusan_isInvalid3920, label %cusan_warn3921, label %mem.cont3922, !prof !19

mem.cont3922:                                     ; preds = %cusan_warn3921, %mem.cont3917
  %769 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 380), align 4, !tbaa !313
  %cusan_isInvalidRight3923 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 388) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft3924 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 388) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid3925 = or i1 %cusan_isInvalidRight3923, %cusan_isInvalidLeft3924
  br i1 %cusan_isInvalid3925, label %cusan_warn3926, label %mem.cont3927, !prof !19

mem.cont3927:                                     ; preds = %cusan_warn3926, %mem.cont3922
  %770 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 388), align 4, !tbaa !314
  %771 = getelementptr inbounds nuw i8, ptr %104, i64 88
  %cusan_lowerV3928 = ptrtoint ptr %771 to i64
  %772 = add i64 %cusan_lowerV3928, 8
  %cusan_isInvalidRight3929 = icmp ugt i64 %772, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3930 = sub i64 %cusan_lowerV3928, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3931 = icmp slt i64 %cusan_accessOff3930, 0
  %cusan_isInvalid3932 = or i1 %cusan_isInvalidRight3929, %cusan_isInvalidLeft3931
  br i1 %cusan_isInvalid3932, label %cusan_warn3933, label %mem.cont3934, !prof !19

mem.cont3934:                                     ; preds = %cusan_warn3933, %mem.cont3927
  %773 = load ptr, ptr %771, align 8, !tbaa !246
  %774 = add i32 %769, -2, !dbg !459
  %775 = getelementptr inbounds nuw i8, ptr %104, i64 120
  %cusan_lowerV3935 = ptrtoint ptr %775 to i64
  %776 = add i64 %cusan_lowerV3935, 8
  %cusan_isInvalidRight3936 = icmp ugt i64 %776, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff3937 = sub i64 %cusan_lowerV3935, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft3938 = icmp slt i64 %cusan_accessOff3937, 0
  %cusan_isInvalid3939 = or i1 %cusan_isInvalidRight3936, %cusan_isInvalidLeft3938
  br i1 %cusan_isInvalid3939, label %cusan_warn3940, label %mem.cont3941, !prof !19

mem.cont3941:                                     ; preds = %cusan_warn3940, %mem.cont3934
  %777 = load ptr, ptr %775, align 8, !tbaa !461
  %778 = add i32 %770, -1
  br label %779, !dbg !459

779:                                              ; preds = %mem.cont4003, %mem.cont3941
  %780 = phi i32 [ %14, %mem.cont3941 ], [ %798, %mem.cont4003 ]
  %781 = add nuw nsw i32 %780, 1, !dbg !462
  %782 = sdiv i32 %781, %768, !dbg !460
  %783 = mul i32 %782, %768, !dbg !463
  %784 = sub i32 %781, %783, !dbg !463
  %785 = icmp eq i32 %781, %783, !dbg !464
  %786 = select i1 %785, i32 %768, i32 %784, !dbg !464
  %787 = sext i1 %785 to i32, !dbg !464
  %788 = add i32 %778, %782, !dbg !465
  %789 = add i32 %788, %787, !dbg !466
  %790 = mul nsw i32 %789, %429, !dbg !467
  %791 = add i32 %774, %786
  %792 = add nsw i32 %791, %790, !dbg !468
  %793 = sext i32 %792 to i64, !dbg !469
  %794 = getelementptr inbounds float, ptr %773, i64 %793, !dbg !469
  %cusan_origPtrInt986 = ptrtoint ptr %773 to i64, !dbg !469
  %cusan_gepPtrInt987 = ptrtoint ptr %794 to i64, !dbg !469
  %cusan_isLocalShifted988 = lshr i64 %cusan_origPtrInt986, 48, !dbg !469
  %cusan_isLocal989 = and i64 %cusan_isLocalShifted988, 1, !dbg !469
  %cusan_dynOff990 = mul i64 %cusan_isLocal989, 8, !dbg !469
  %cusan_dynOff991 = add i64 %cusan_dynOff990, 41, !dbg !469
  %cusan_tagPart992 = lshr i64 %cusan_origPtrInt986, %cusan_dynOff991, !dbg !469
  %cusan_tag993 = and i64 %cusan_tagPart992, 63, !dbg !469
  %cusan_shiftBaseSize994 = add i64 %cusan_tag993, 3, !dbg !469
  %cusan_leastBits995 = xor i64 %cusan_origPtrInt986, %cusan_gepPtrInt987, !dbg !469
  %cusan_isInvalid996 = lshr i64 %cusan_leastBits995, %cusan_shiftBaseSize994, !dbg !469
  %cusan_isInvalidCmp997 = icmp ugt i64 %cusan_isInvalid996, 0, !dbg !469
  %cusan_isInvalidZExt998 = zext i1 %cusan_isInvalidCmp997 to i64, !dbg !469
  %cusan_isInvalidShifted999 = shl i64 %cusan_isInvalidZExt998, 63, !dbg !469
  %cusan_newGEPInt1000 = or i64 %cusan_gepPtrInt987, %cusan_isInvalidShifted999, !dbg !469
  %cusan_newGEP1001 = inttoptr i64 %cusan_newGEPInt1000 to ptr, !dbg !469
  %cusan_ptrInt3942 = ptrtoint ptr %cusan_newGEP1001 to i64, !dbg !469
  %cusan_isInvalidPtr3943 = icmp uge i64 %cusan_ptrInt3942, -9223372036854775808, !dbg !469
  %cusan_rawPtrInt3944 = and i64 %cusan_ptrInt3942, -1152640029630136321, !dbg !469
  %cusan_rawPtr3945 = inttoptr i64 %cusan_rawPtrInt3944 to ptr, !dbg !469
  %cusan_isLocalShifted3946 = lshr i64 %cusan_ptrInt3942, 48, !dbg !469
  %cusan_isLocal3947 = and i64 %cusan_isLocalShifted3946, 1, !dbg !469
  %cusan_dynOff3948 = mul i64 %cusan_isLocal3947, 8, !dbg !469
  %cusan_dynOff3949 = add i64 %cusan_dynOff3948, 41, !dbg !469
  %cusan_ptrEpoch3950 = lshr i64 %cusan_ptrInt3942, 54, !dbg !469
  %cusan_ptrEpochCast3951 = trunc i64 %cusan_ptrEpoch3950 to i8, !dbg !469
  %cusan_isEpochInvalid3952 = icmp ugt i8 %cusan_ptrEpochCast3951, %cusan_epochRem, !dbg !469
  %cusan_isLocali13953 = trunc i64 %cusan_isLocal3947 to i1, !dbg !469
  %cusan_isEpochInvalidOrPtr3954 = and i1 %cusan_isEpochInvalid3952, %cusan_isLocali13953, !dbg !469
  %cusan_tagPart3955 = lshr i64 %cusan_ptrInt3942, %cusan_dynOff3949, !dbg !469
  %cusan_tag3956 = and i64 %cusan_tagPart3955, 63, !dbg !469
  %cusan_alignMask3957 = shl i64 8, %cusan_tag3956, !dbg !469
  %cusan_alignMask3958 = sub i64 %cusan_alignMask3957, 1, !dbg !469
  %cusan_alignMask3959 = xor i64 %cusan_alignMask3958, -1, !dbg !469
  %cusan_alignedPtrInt3960 = and i64 %cusan_rawPtrInt3944, %cusan_alignMask3959, !dbg !469
  %cusan_alignedPtr3961 = inttoptr i64 %cusan_alignedPtrInt3960 to ptr, !dbg !469
  %cusan_exactSize3962 = load i64, ptr %cusan_alignedPtr3961, align 8, !dbg !469
  %cusan_bound3963 = add i64 %cusan_rawPtrInt3944, 4, !dbg !469
  %cusan_sizeBound3964 = add i64 %cusan_alignedPtrInt3960, %cusan_exactSize3962, !dbg !469
  %cusan_isInvalid3965 = icmp ugt i64 %cusan_bound3963, %cusan_sizeBound3964, !dbg !469
  %cusan_accessOff3966 = sub i64 %cusan_rawPtrInt3944, %cusan_alignedPtrInt3960, !dbg !469
  %cusan_isInvalidLeft3967 = icmp slt i64 %cusan_accessOff3966, 8, !dbg !469
  %cusan_isInvalid3968 = or i1 %cusan_isInvalid3965, %cusan_isInvalidLeft3967, !dbg !469
  %cusan_isInvalidFinal3969 = or i1 %cusan_isInvalid3968, %cusan_isInvalidPtr3943, !dbg !469
  %cusan_isInvalidOrEpoch3970 = or i1 %cusan_isInvalidFinal3969, %cusan_isEpochInvalidOrPtr3954, !dbg !469
  br i1 %cusan_isInvalidOrEpoch3970, label %cusan_warn3971, label %mem.cont3972, !dbg !469, !prof !19

mem.cont3972:                                     ; preds = %cusan_warn3971, %779
  %795 = load float, ptr %cusan_rawPtr3945, align 4, !dbg !469, !tbaa !77, !cusan_instrumented !14
  %796 = zext nneg i32 %780 to i64, !dbg !470
  %797 = getelementptr inbounds nuw float, ptr %777, i64 %796, !dbg !470
  %cusan_origPtrInt1002 = ptrtoint ptr %777 to i64, !dbg !471
  %cusan_gepPtrInt1003 = ptrtoint ptr %797 to i64, !dbg !471
  %cusan_isLocalShifted1004 = lshr i64 %cusan_origPtrInt1002, 48, !dbg !471
  %cusan_isLocal1005 = and i64 %cusan_isLocalShifted1004, 1, !dbg !471
  %cusan_dynOff1006 = mul i64 %cusan_isLocal1005, 8, !dbg !471
  %cusan_dynOff1007 = add i64 %cusan_dynOff1006, 41, !dbg !471
  %cusan_tagPart1008 = lshr i64 %cusan_origPtrInt1002, %cusan_dynOff1007, !dbg !471
  %cusan_tag1009 = and i64 %cusan_tagPart1008, 63, !dbg !471
  %cusan_shiftBaseSize1010 = add i64 %cusan_tag1009, 3, !dbg !471
  %cusan_leastBits1011 = xor i64 %cusan_origPtrInt1002, %cusan_gepPtrInt1003, !dbg !471
  %cusan_isInvalid1012 = lshr i64 %cusan_leastBits1011, %cusan_shiftBaseSize1010, !dbg !471
  %cusan_isInvalidCmp1013 = icmp ugt i64 %cusan_isInvalid1012, 0, !dbg !471
  %cusan_isInvalidZExt1014 = zext i1 %cusan_isInvalidCmp1013 to i64, !dbg !471
  %cusan_isInvalidShifted1015 = shl i64 %cusan_isInvalidZExt1014, 63, !dbg !471
  %cusan_newGEPInt1016 = or i64 %cusan_gepPtrInt1003, %cusan_isInvalidShifted1015, !dbg !471
  %cusan_newGEP1017 = inttoptr i64 %cusan_newGEPInt1016 to ptr, !dbg !471
  %cusan_ptrInt3973 = ptrtoint ptr %cusan_newGEP1017 to i64, !dbg !471
  %cusan_isInvalidPtr3974 = icmp uge i64 %cusan_ptrInt3973, -9223372036854775808, !dbg !471
  %cusan_rawPtrInt3975 = and i64 %cusan_ptrInt3973, -1152640029630136321, !dbg !471
  %cusan_rawPtr3976 = inttoptr i64 %cusan_rawPtrInt3975 to ptr, !dbg !471
  %cusan_isLocalShifted3977 = lshr i64 %cusan_ptrInt3973, 48, !dbg !471
  %cusan_isLocal3978 = and i64 %cusan_isLocalShifted3977, 1, !dbg !471
  %cusan_dynOff3979 = mul i64 %cusan_isLocal3978, 8, !dbg !471
  %cusan_dynOff3980 = add i64 %cusan_dynOff3979, 41, !dbg !471
  %cusan_ptrEpoch3981 = lshr i64 %cusan_ptrInt3973, 54, !dbg !471
  %cusan_ptrEpochCast3982 = trunc i64 %cusan_ptrEpoch3981 to i8, !dbg !471
  %cusan_isEpochInvalid3983 = icmp ugt i8 %cusan_ptrEpochCast3982, %cusan_epochRem, !dbg !471
  %cusan_isLocali13984 = trunc i64 %cusan_isLocal3978 to i1, !dbg !471
  %cusan_isEpochInvalidOrPtr3985 = and i1 %cusan_isEpochInvalid3983, %cusan_isLocali13984, !dbg !471
  %cusan_tagPart3986 = lshr i64 %cusan_ptrInt3973, %cusan_dynOff3980, !dbg !471
  %cusan_tag3987 = and i64 %cusan_tagPart3986, 63, !dbg !471
  %cusan_alignMask3988 = shl i64 8, %cusan_tag3987, !dbg !471
  %cusan_alignMask3989 = sub i64 %cusan_alignMask3988, 1, !dbg !471
  %cusan_alignMask3990 = xor i64 %cusan_alignMask3989, -1, !dbg !471
  %cusan_alignedPtrInt3991 = and i64 %cusan_rawPtrInt3975, %cusan_alignMask3990, !dbg !471
  %cusan_alignedPtr3992 = inttoptr i64 %cusan_alignedPtrInt3991 to ptr, !dbg !471
  %cusan_exactSize3993 = load i64, ptr %cusan_alignedPtr3992, align 8, !dbg !471
  %cusan_bound3994 = add i64 %cusan_rawPtrInt3975, 4, !dbg !471
  %cusan_sizeBound3995 = add i64 %cusan_alignedPtrInt3991, %cusan_exactSize3993, !dbg !471
  %cusan_isInvalid3996 = icmp ugt i64 %cusan_bound3994, %cusan_sizeBound3995, !dbg !471
  %cusan_accessOff3997 = sub i64 %cusan_rawPtrInt3975, %cusan_alignedPtrInt3991, !dbg !471
  %cusan_isInvalidLeft3998 = icmp slt i64 %cusan_accessOff3997, 8, !dbg !471
  %cusan_isInvalid3999 = or i1 %cusan_isInvalid3996, %cusan_isInvalidLeft3998, !dbg !471
  %cusan_isInvalidFinal4000 = or i1 %cusan_isInvalid3999, %cusan_isInvalidPtr3974, !dbg !471
  %cusan_isInvalidOrEpoch4001 = or i1 %cusan_isInvalidFinal4000, %cusan_isEpochInvalidOrPtr3985, !dbg !471
  br i1 %cusan_isInvalidOrEpoch4001, label %cusan_warn4002, label %mem.cont4003, !dbg !471, !prof !19

mem.cont4003:                                     ; preds = %cusan_warn4002, %mem.cont3972
  store float %795, ptr %cusan_rawPtr3976, align 4, !dbg !471, !tbaa !77, !cusan_instrumented !14
  %798 = add nuw nsw i32 %780, 256, !dbg !472
  %799 = icmp slt i32 %798, %487, !dbg !473
  br i1 %799, label %779, label %.loopexit111.loopexit, !dbg !459, !llvm.loop !474

.loopexit111.loopexit:                            ; preds = %mem.cont4003
  br label %.loopexit111, !dbg !476

.loopexit111:                                     ; preds = %.loopexit111.loopexit, %.loopexit112
  tail call void @llvm.nvvm.barrier0(), !dbg !476
  br i1 %488, label %800, label %.loopexit110, !dbg !477

800:                                              ; preds = %.loopexit111
  %801 = getelementptr inbounds nuw i8, ptr %104, i64 96
  %cusan_lowerV4004 = ptrtoint ptr %801 to i64
  %802 = add i64 %cusan_lowerV4004, 8
  %cusan_isInvalidRight4005 = icmp ugt i64 %802, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4006 = sub i64 %cusan_lowerV4004, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4007 = icmp slt i64 %cusan_accessOff4006, 0
  %cusan_isInvalid4008 = or i1 %cusan_isInvalidRight4005, %cusan_isInvalidLeft4007
  br i1 %cusan_isInvalid4008, label %cusan_warn4009, label %mem.cont4010, !prof !19

mem.cont4010:                                     ; preds = %cusan_warn4009, %800
  %803 = load ptr, ptr %801, align 8, !tbaa !293
  %804 = getelementptr inbounds nuw i8, ptr %104, i64 120
  %cusan_lowerV4011 = ptrtoint ptr %804 to i64
  %805 = add i64 %cusan_lowerV4011, 8
  %cusan_isInvalidRight4012 = icmp ugt i64 %805, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4013 = sub i64 %cusan_lowerV4011, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4014 = icmp slt i64 %cusan_accessOff4013, 0
  %cusan_isInvalid4015 = or i1 %cusan_isInvalidRight4012, %cusan_isInvalidLeft4014
  br i1 %cusan_isInvalid4015, label %cusan_warn4016, label %mem.cont4017, !prof !19

mem.cont4017:                                     ; preds = %cusan_warn4016, %mem.cont4010
  %806 = load ptr, ptr %804, align 8, !tbaa !461
  br label %807, !dbg !477

807:                                              ; preds = %mem.cont4110, %mem.cont4017
  %808 = phi i32 [ %14, %mem.cont4017 ], [ %815, %mem.cont4110 ]
  %809 = zext nneg i32 %808 to i64, !dbg !478
  %810 = getelementptr inbounds nuw float, ptr %803, i64 %809, !dbg !478
  %cusan_origPtrInt1018 = ptrtoint ptr %803 to i64, !dbg !478
  %cusan_gepPtrInt1019 = ptrtoint ptr %810 to i64, !dbg !478
  %cusan_isLocalShifted1020 = lshr i64 %cusan_origPtrInt1018, 48, !dbg !478
  %cusan_isLocal1021 = and i64 %cusan_isLocalShifted1020, 1, !dbg !478
  %cusan_dynOff1022 = mul i64 %cusan_isLocal1021, 8, !dbg !478
  %cusan_dynOff1023 = add i64 %cusan_dynOff1022, 41, !dbg !478
  %cusan_tagPart1024 = lshr i64 %cusan_origPtrInt1018, %cusan_dynOff1023, !dbg !478
  %cusan_tag1025 = and i64 %cusan_tagPart1024, 63, !dbg !478
  %cusan_shiftBaseSize1026 = add i64 %cusan_tag1025, 3, !dbg !478
  %cusan_leastBits1027 = xor i64 %cusan_origPtrInt1018, %cusan_gepPtrInt1019, !dbg !478
  %cusan_isInvalid1028 = lshr i64 %cusan_leastBits1027, %cusan_shiftBaseSize1026, !dbg !478
  %cusan_isInvalidCmp1029 = icmp ugt i64 %cusan_isInvalid1028, 0, !dbg !478
  %cusan_isInvalidZExt1030 = zext i1 %cusan_isInvalidCmp1029 to i64, !dbg !478
  %cusan_isInvalidShifted1031 = shl i64 %cusan_isInvalidZExt1030, 63, !dbg !478
  %cusan_newGEPInt1032 = or i64 %cusan_gepPtrInt1019, %cusan_isInvalidShifted1031, !dbg !478
  %cusan_newGEP1033 = inttoptr i64 %cusan_newGEPInt1032 to ptr, !dbg !478
  %cusan_ptrInt4018 = ptrtoint ptr %cusan_newGEP1033 to i64, !dbg !478
  %cusan_isInvalidPtr4019 = icmp uge i64 %cusan_ptrInt4018, -9223372036854775808, !dbg !478
  %cusan_rawPtrInt4020 = and i64 %cusan_ptrInt4018, -1152640029630136321, !dbg !478
  %cusan_rawPtr4021 = inttoptr i64 %cusan_rawPtrInt4020 to ptr, !dbg !478
  %cusan_isLocalShifted4022 = lshr i64 %cusan_ptrInt4018, 48, !dbg !478
  %cusan_isLocal4023 = and i64 %cusan_isLocalShifted4022, 1, !dbg !478
  %cusan_dynOff4024 = mul i64 %cusan_isLocal4023, 8, !dbg !478
  %cusan_dynOff4025 = add i64 %cusan_dynOff4024, 41, !dbg !478
  %cusan_ptrEpoch4026 = lshr i64 %cusan_ptrInt4018, 54, !dbg !478
  %cusan_ptrEpochCast4027 = trunc i64 %cusan_ptrEpoch4026 to i8, !dbg !478
  %cusan_isEpochInvalid4028 = icmp ugt i8 %cusan_ptrEpochCast4027, %cusan_epochRem, !dbg !478
  %cusan_isLocali14029 = trunc i64 %cusan_isLocal4023 to i1, !dbg !478
  %cusan_isEpochInvalidOrPtr4030 = and i1 %cusan_isEpochInvalid4028, %cusan_isLocali14029, !dbg !478
  %cusan_tagPart4031 = lshr i64 %cusan_ptrInt4018, %cusan_dynOff4025, !dbg !478
  %cusan_tag4032 = and i64 %cusan_tagPart4031, 63, !dbg !478
  %cusan_alignMask4033 = shl i64 8, %cusan_tag4032, !dbg !478
  %cusan_alignMask4034 = sub i64 %cusan_alignMask4033, 1, !dbg !478
  %cusan_alignMask4035 = xor i64 %cusan_alignMask4034, -1, !dbg !478
  %cusan_alignedPtrInt4036 = and i64 %cusan_rawPtrInt4020, %cusan_alignMask4035, !dbg !478
  %cusan_alignedPtr4037 = inttoptr i64 %cusan_alignedPtrInt4036 to ptr, !dbg !478
  %cusan_exactSize4038 = load i64, ptr %cusan_alignedPtr4037, align 8, !dbg !478
  %cusan_bound4039 = add i64 %cusan_rawPtrInt4020, 4, !dbg !478
  %cusan_sizeBound4040 = add i64 %cusan_alignedPtrInt4036, %cusan_exactSize4038, !dbg !478
  %cusan_isInvalid4041 = icmp ugt i64 %cusan_bound4039, %cusan_sizeBound4040, !dbg !478
  %cusan_accessOff4042 = sub i64 %cusan_rawPtrInt4020, %cusan_alignedPtrInt4036, !dbg !478
  %cusan_isInvalidLeft4043 = icmp slt i64 %cusan_accessOff4042, 8, !dbg !478
  %cusan_isInvalid4044 = or i1 %cusan_isInvalid4041, %cusan_isInvalidLeft4043, !dbg !478
  %cusan_isInvalidFinal4045 = or i1 %cusan_isInvalid4044, %cusan_isInvalidPtr4019, !dbg !478
  %cusan_isInvalidOrEpoch4046 = or i1 %cusan_isInvalidFinal4045, %cusan_isEpochInvalidOrPtr4030, !dbg !478
  br i1 %cusan_isInvalidOrEpoch4046, label %cusan_warn4047, label %mem.cont4048, !dbg !478, !prof !19

mem.cont4048:                                     ; preds = %cusan_warn4047, %807
  %811 = load float, ptr %cusan_rawPtr4021, align 4, !dbg !478, !tbaa !77, !cusan_instrumented !14
  %812 = getelementptr inbounds nuw float, ptr %806, i64 %809, !dbg !479
  %cusan_origPtrInt1034 = ptrtoint ptr %806 to i64, !dbg !479
  %cusan_gepPtrInt1035 = ptrtoint ptr %812 to i64, !dbg !479
  %cusan_isLocalShifted1036 = lshr i64 %cusan_origPtrInt1034, 48, !dbg !479
  %cusan_isLocal1037 = and i64 %cusan_isLocalShifted1036, 1, !dbg !479
  %cusan_dynOff1038 = mul i64 %cusan_isLocal1037, 8, !dbg !479
  %cusan_dynOff1039 = add i64 %cusan_dynOff1038, 41, !dbg !479
  %cusan_tagPart1040 = lshr i64 %cusan_origPtrInt1034, %cusan_dynOff1039, !dbg !479
  %cusan_tag1041 = and i64 %cusan_tagPart1040, 63, !dbg !479
  %cusan_shiftBaseSize1042 = add i64 %cusan_tag1041, 3, !dbg !479
  %cusan_leastBits1043 = xor i64 %cusan_origPtrInt1034, %cusan_gepPtrInt1035, !dbg !479
  %cusan_isInvalid1044 = lshr i64 %cusan_leastBits1043, %cusan_shiftBaseSize1042, !dbg !479
  %cusan_isInvalidCmp1045 = icmp ugt i64 %cusan_isInvalid1044, 0, !dbg !479
  %cusan_isInvalidZExt1046 = zext i1 %cusan_isInvalidCmp1045 to i64, !dbg !479
  %cusan_isInvalidShifted1047 = shl i64 %cusan_isInvalidZExt1046, 63, !dbg !479
  %cusan_newGEPInt1048 = or i64 %cusan_gepPtrInt1035, %cusan_isInvalidShifted1047, !dbg !479
  %cusan_newGEP1049 = inttoptr i64 %cusan_newGEPInt1048 to ptr, !dbg !479
  %cusan_ptrInt4049 = ptrtoint ptr %812 to i64, !dbg !479
  %cusan_isInvalidPtr4050 = icmp uge i64 %cusan_ptrInt4049, -9223372036854775808, !dbg !479
  %cusan_rawPtrInt4051 = and i64 %cusan_ptrInt4049, -1152640029630136321, !dbg !479
  %cusan_rawPtr4052 = inttoptr i64 %cusan_rawPtrInt4051 to ptr, !dbg !479
  %cusan_isLocalShifted4053 = lshr i64 %cusan_ptrInt4049, 48, !dbg !479
  %cusan_isLocal4054 = and i64 %cusan_isLocalShifted4053, 1, !dbg !479
  %cusan_dynOff4055 = mul i64 %cusan_isLocal4054, 8, !dbg !479
  %cusan_dynOff4056 = add i64 %cusan_dynOff4055, 41, !dbg !479
  %cusan_ptrEpoch4057 = lshr i64 %cusan_ptrInt4049, 54, !dbg !479
  %cusan_ptrEpochCast4058 = trunc i64 %cusan_ptrEpoch4057 to i8, !dbg !479
  %cusan_isEpochInvalid4059 = icmp ugt i8 %cusan_ptrEpochCast4058, %cusan_epochRem, !dbg !479
  %cusan_isLocali14060 = trunc i64 %cusan_isLocal4054 to i1, !dbg !479
  %cusan_isEpochInvalidOrPtr4061 = and i1 %cusan_isEpochInvalid4059, %cusan_isLocali14060, !dbg !479
  %cusan_tagPart4062 = lshr i64 %cusan_ptrInt4049, %cusan_dynOff4056, !dbg !479
  %cusan_tag4063 = and i64 %cusan_tagPart4062, 63, !dbg !479
  %cusan_alignMask4064 = shl i64 8, %cusan_tag4063, !dbg !479
  %cusan_alignMask4065 = sub i64 %cusan_alignMask4064, 1, !dbg !479
  %cusan_alignMask4066 = xor i64 %cusan_alignMask4065, -1, !dbg !479
  %cusan_alignedPtrInt4067 = and i64 %cusan_rawPtrInt4051, %cusan_alignMask4066, !dbg !479
  %cusan_alignedPtr4068 = inttoptr i64 %cusan_alignedPtrInt4067 to ptr, !dbg !479
  %cusan_exactSize4069 = load i64, ptr %cusan_alignedPtr4068, align 8, !dbg !479
  %cusan_bound4070 = add i64 %cusan_rawPtrInt4051, 4, !dbg !479
  %cusan_sizeBound4071 = add i64 %cusan_alignedPtrInt4067, %cusan_exactSize4069, !dbg !479
  %cusan_isInvalid4072 = icmp ugt i64 %cusan_bound4070, %cusan_sizeBound4071, !dbg !479
  %cusan_accessOff4073 = sub i64 %cusan_rawPtrInt4051, %cusan_alignedPtrInt4067, !dbg !479
  %cusan_isInvalidLeft4074 = icmp slt i64 %cusan_accessOff4073, 8, !dbg !479
  %cusan_isInvalid4075 = or i1 %cusan_isInvalid4072, %cusan_isInvalidLeft4074, !dbg !479
  %cusan_isInvalidFinal4076 = or i1 %cusan_isInvalid4075, %cusan_isInvalidPtr4050, !dbg !479
  %cusan_isInvalidOrEpoch4077 = or i1 %cusan_isInvalidFinal4076, %cusan_isEpochInvalidOrPtr4061, !dbg !479
  br i1 %cusan_isInvalidOrEpoch4077, label %cusan_warn4078, label %mem.cont4079, !dbg !479, !prof !19

mem.cont4079:                                     ; preds = %cusan_warn4078, %mem.cont4048
  %813 = load float, ptr %cusan_rawPtr4052, align 4, !dbg !479, !tbaa !77, !cusan_instrumented !14
  %814 = fsub contract float %811, %813, !dbg !480
  %cusan_ptrInt4080 = ptrtoint ptr %cusan_newGEP1049 to i64, !dbg !481
  %cusan_isInvalidPtr4081 = icmp uge i64 %cusan_ptrInt4080, -9223372036854775808, !dbg !481
  %cusan_rawPtrInt4082 = and i64 %cusan_ptrInt4080, -1152640029630136321, !dbg !481
  %cusan_rawPtr4083 = inttoptr i64 %cusan_rawPtrInt4082 to ptr, !dbg !481
  %cusan_isLocalShifted4084 = lshr i64 %cusan_ptrInt4080, 48, !dbg !481
  %cusan_isLocal4085 = and i64 %cusan_isLocalShifted4084, 1, !dbg !481
  %cusan_dynOff4086 = mul i64 %cusan_isLocal4085, 8, !dbg !481
  %cusan_dynOff4087 = add i64 %cusan_dynOff4086, 41, !dbg !481
  %cusan_ptrEpoch4088 = lshr i64 %cusan_ptrInt4080, 54, !dbg !481
  %cusan_ptrEpochCast4089 = trunc i64 %cusan_ptrEpoch4088 to i8, !dbg !481
  %cusan_isEpochInvalid4090 = icmp ugt i8 %cusan_ptrEpochCast4089, %cusan_epochRem, !dbg !481
  %cusan_isLocali14091 = trunc i64 %cusan_isLocal4085 to i1, !dbg !481
  %cusan_isEpochInvalidOrPtr4092 = and i1 %cusan_isEpochInvalid4090, %cusan_isLocali14091, !dbg !481
  %cusan_tagPart4093 = lshr i64 %cusan_ptrInt4080, %cusan_dynOff4087, !dbg !481
  %cusan_tag4094 = and i64 %cusan_tagPart4093, 63, !dbg !481
  %cusan_alignMask4095 = shl i64 8, %cusan_tag4094, !dbg !481
  %cusan_alignMask4096 = sub i64 %cusan_alignMask4095, 1, !dbg !481
  %cusan_alignMask4097 = xor i64 %cusan_alignMask4096, -1, !dbg !481
  %cusan_alignedPtrInt4098 = and i64 %cusan_rawPtrInt4082, %cusan_alignMask4097, !dbg !481
  %cusan_alignedPtr4099 = inttoptr i64 %cusan_alignedPtrInt4098 to ptr, !dbg !481
  %cusan_exactSize4100 = load i64, ptr %cusan_alignedPtr4099, align 8, !dbg !481
  %cusan_bound4101 = add i64 %cusan_rawPtrInt4082, 4, !dbg !481
  %cusan_sizeBound4102 = add i64 %cusan_alignedPtrInt4098, %cusan_exactSize4100, !dbg !481
  %cusan_isInvalid4103 = icmp ugt i64 %cusan_bound4101, %cusan_sizeBound4102, !dbg !481
  %cusan_accessOff4104 = sub i64 %cusan_rawPtrInt4082, %cusan_alignedPtrInt4098, !dbg !481
  %cusan_isInvalidLeft4105 = icmp slt i64 %cusan_accessOff4104, 8, !dbg !481
  %cusan_isInvalid4106 = or i1 %cusan_isInvalid4103, %cusan_isInvalidLeft4105, !dbg !481
  %cusan_isInvalidFinal4107 = or i1 %cusan_isInvalid4106, %cusan_isInvalidPtr4081, !dbg !481
  %cusan_isInvalidOrEpoch4108 = or i1 %cusan_isInvalidFinal4107, %cusan_isEpochInvalidOrPtr4092, !dbg !481
  br i1 %cusan_isInvalidOrEpoch4108, label %cusan_warn4109, label %mem.cont4110, !dbg !481, !prof !19

mem.cont4110:                                     ; preds = %cusan_warn4109, %mem.cont4079
  store float %814, ptr %cusan_rawPtr4083, align 4, !dbg !481, !tbaa !77, !cusan_instrumented !14
  %815 = add nuw nsw i32 %808, 256, !dbg !482
  %816 = icmp slt i32 %815, %487, !dbg !483
  br i1 %816, label %807, label %.loopexit110.loopexit, !dbg !477, !llvm.loop !484

.loopexit110.loopexit:                            ; preds = %mem.cont4110
  br label %.loopexit110, !dbg !486

.loopexit110:                                     ; preds = %.loopexit110.loopexit, %.loopexit111
  tail call void @llvm.nvvm.barrier0(), !dbg !486
  br i1 %488, label %817, label %.loopexit109, !dbg !487

817:                                              ; preds = %.loopexit110
  %818 = getelementptr inbounds nuw i8, ptr %104, i64 104
  %cusan_lowerV4111 = ptrtoint ptr %818 to i64
  %819 = add i64 %cusan_lowerV4111, 8
  %cusan_isInvalidRight4112 = icmp ugt i64 %819, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4113 = sub i64 %cusan_lowerV4111, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4114 = icmp slt i64 %cusan_accessOff4113, 0
  %cusan_isInvalid4115 = or i1 %cusan_isInvalidRight4112, %cusan_isInvalidLeft4114
  br i1 %cusan_isInvalid4115, label %cusan_warn4116, label %mem.cont4117, !prof !19

mem.cont4117:                                     ; preds = %cusan_warn4116, %817
  %820 = load ptr, ptr %818, align 8, !tbaa !315
  %821 = getelementptr inbounds nuw i8, ptr %104, i64 120
  %cusan_lowerV4118 = ptrtoint ptr %821 to i64
  %822 = add i64 %cusan_lowerV4118, 8
  %cusan_isInvalidRight4119 = icmp ugt i64 %822, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4120 = sub i64 %cusan_lowerV4118, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4121 = icmp slt i64 %cusan_accessOff4120, 0
  %cusan_isInvalid4122 = or i1 %cusan_isInvalidRight4119, %cusan_isInvalidLeft4121
  br i1 %cusan_isInvalid4122, label %cusan_warn4123, label %mem.cont4124, !prof !19

mem.cont4124:                                     ; preds = %cusan_warn4123, %mem.cont4117
  %823 = load ptr, ptr %821, align 8, !tbaa !461
  %824 = sitofp i32 %161 to float
  br label %825, !dbg !487

825:                                              ; preds = %mem.cont4217, %mem.cont4124
  %826 = phi i32 [ %14, %mem.cont4124 ], [ %838, %mem.cont4217 ]
  %827 = zext nneg i32 %826 to i64, !dbg !488
  %828 = getelementptr inbounds nuw float, ptr %820, i64 %827, !dbg !488
  %cusan_origPtrInt1050 = ptrtoint ptr %820 to i64, !dbg !488
  %cusan_gepPtrInt1051 = ptrtoint ptr %828 to i64, !dbg !488
  %cusan_isLocalShifted1052 = lshr i64 %cusan_origPtrInt1050, 48, !dbg !488
  %cusan_isLocal1053 = and i64 %cusan_isLocalShifted1052, 1, !dbg !488
  %cusan_dynOff1054 = mul i64 %cusan_isLocal1053, 8, !dbg !488
  %cusan_dynOff1055 = add i64 %cusan_dynOff1054, 41, !dbg !488
  %cusan_tagPart1056 = lshr i64 %cusan_origPtrInt1050, %cusan_dynOff1055, !dbg !488
  %cusan_tag1057 = and i64 %cusan_tagPart1056, 63, !dbg !488
  %cusan_shiftBaseSize1058 = add i64 %cusan_tag1057, 3, !dbg !488
  %cusan_leastBits1059 = xor i64 %cusan_origPtrInt1050, %cusan_gepPtrInt1051, !dbg !488
  %cusan_isInvalid1060 = lshr i64 %cusan_leastBits1059, %cusan_shiftBaseSize1058, !dbg !488
  %cusan_isInvalidCmp1061 = icmp ugt i64 %cusan_isInvalid1060, 0, !dbg !488
  %cusan_isInvalidZExt1062 = zext i1 %cusan_isInvalidCmp1061 to i64, !dbg !488
  %cusan_isInvalidShifted1063 = shl i64 %cusan_isInvalidZExt1062, 63, !dbg !488
  %cusan_newGEPInt1064 = or i64 %cusan_gepPtrInt1051, %cusan_isInvalidShifted1063, !dbg !488
  %cusan_newGEP1065 = inttoptr i64 %cusan_newGEPInt1064 to ptr, !dbg !488
  %cusan_ptrInt4125 = ptrtoint ptr %cusan_newGEP1065 to i64, !dbg !488
  %cusan_isInvalidPtr4126 = icmp uge i64 %cusan_ptrInt4125, -9223372036854775808, !dbg !488
  %cusan_rawPtrInt4127 = and i64 %cusan_ptrInt4125, -1152640029630136321, !dbg !488
  %cusan_rawPtr4128 = inttoptr i64 %cusan_rawPtrInt4127 to ptr, !dbg !488
  %cusan_isLocalShifted4129 = lshr i64 %cusan_ptrInt4125, 48, !dbg !488
  %cusan_isLocal4130 = and i64 %cusan_isLocalShifted4129, 1, !dbg !488
  %cusan_dynOff4131 = mul i64 %cusan_isLocal4130, 8, !dbg !488
  %cusan_dynOff4132 = add i64 %cusan_dynOff4131, 41, !dbg !488
  %cusan_ptrEpoch4133 = lshr i64 %cusan_ptrInt4125, 54, !dbg !488
  %cusan_ptrEpochCast4134 = trunc i64 %cusan_ptrEpoch4133 to i8, !dbg !488
  %cusan_isEpochInvalid4135 = icmp ugt i8 %cusan_ptrEpochCast4134, %cusan_epochRem, !dbg !488
  %cusan_isLocali14136 = trunc i64 %cusan_isLocal4130 to i1, !dbg !488
  %cusan_isEpochInvalidOrPtr4137 = and i1 %cusan_isEpochInvalid4135, %cusan_isLocali14136, !dbg !488
  %cusan_tagPart4138 = lshr i64 %cusan_ptrInt4125, %cusan_dynOff4132, !dbg !488
  %cusan_tag4139 = and i64 %cusan_tagPart4138, 63, !dbg !488
  %cusan_alignMask4140 = shl i64 8, %cusan_tag4139, !dbg !488
  %cusan_alignMask4141 = sub i64 %cusan_alignMask4140, 1, !dbg !488
  %cusan_alignMask4142 = xor i64 %cusan_alignMask4141, -1, !dbg !488
  %cusan_alignedPtrInt4143 = and i64 %cusan_rawPtrInt4127, %cusan_alignMask4142, !dbg !488
  %cusan_alignedPtr4144 = inttoptr i64 %cusan_alignedPtrInt4143 to ptr, !dbg !488
  %cusan_exactSize4145 = load i64, ptr %cusan_alignedPtr4144, align 8, !dbg !488
  %cusan_bound4146 = add i64 %cusan_rawPtrInt4127, 4, !dbg !488
  %cusan_sizeBound4147 = add i64 %cusan_alignedPtrInt4143, %cusan_exactSize4145, !dbg !488
  %cusan_isInvalid4148 = icmp ugt i64 %cusan_bound4146, %cusan_sizeBound4147, !dbg !488
  %cusan_accessOff4149 = sub i64 %cusan_rawPtrInt4127, %cusan_alignedPtrInt4143, !dbg !488
  %cusan_isInvalidLeft4150 = icmp slt i64 %cusan_accessOff4149, 8, !dbg !488
  %cusan_isInvalid4151 = or i1 %cusan_isInvalid4148, %cusan_isInvalidLeft4150, !dbg !488
  %cusan_isInvalidFinal4152 = or i1 %cusan_isInvalid4151, %cusan_isInvalidPtr4126, !dbg !488
  %cusan_isInvalidOrEpoch4153 = or i1 %cusan_isInvalidFinal4152, %cusan_isEpochInvalidOrPtr4137, !dbg !488
  br i1 %cusan_isInvalidOrEpoch4153, label %cusan_warn4154, label %mem.cont4155, !dbg !488, !prof !19

mem.cont4155:                                     ; preds = %cusan_warn4154, %825
  %829 = load float, ptr %cusan_rawPtr4128, align 4, !dbg !488, !tbaa !77, !cusan_instrumented !14
  %830 = getelementptr inbounds nuw float, ptr %823, i64 %827, !dbg !489
  %cusan_origPtrInt1066 = ptrtoint ptr %823 to i64, !dbg !489
  %cusan_gepPtrInt1067 = ptrtoint ptr %830 to i64, !dbg !489
  %cusan_isLocalShifted1068 = lshr i64 %cusan_origPtrInt1066, 48, !dbg !489
  %cusan_isLocal1069 = and i64 %cusan_isLocalShifted1068, 1, !dbg !489
  %cusan_dynOff1070 = mul i64 %cusan_isLocal1069, 8, !dbg !489
  %cusan_dynOff1071 = add i64 %cusan_dynOff1070, 41, !dbg !489
  %cusan_tagPart1072 = lshr i64 %cusan_origPtrInt1066, %cusan_dynOff1071, !dbg !489
  %cusan_tag1073 = and i64 %cusan_tagPart1072, 63, !dbg !489
  %cusan_shiftBaseSize1074 = add i64 %cusan_tag1073, 3, !dbg !489
  %cusan_leastBits1075 = xor i64 %cusan_origPtrInt1066, %cusan_gepPtrInt1067, !dbg !489
  %cusan_isInvalid1076 = lshr i64 %cusan_leastBits1075, %cusan_shiftBaseSize1074, !dbg !489
  %cusan_isInvalidCmp1077 = icmp ugt i64 %cusan_isInvalid1076, 0, !dbg !489
  %cusan_isInvalidZExt1078 = zext i1 %cusan_isInvalidCmp1077 to i64, !dbg !489
  %cusan_isInvalidShifted1079 = shl i64 %cusan_isInvalidZExt1078, 63, !dbg !489
  %cusan_newGEPInt1080 = or i64 %cusan_gepPtrInt1067, %cusan_isInvalidShifted1079, !dbg !489
  %cusan_newGEP1081 = inttoptr i64 %cusan_newGEPInt1080 to ptr, !dbg !489
  %cusan_ptrInt4156 = ptrtoint ptr %830 to i64, !dbg !489
  %cusan_isInvalidPtr4157 = icmp uge i64 %cusan_ptrInt4156, -9223372036854775808, !dbg !489
  %cusan_rawPtrInt4158 = and i64 %cusan_ptrInt4156, -1152640029630136321, !dbg !489
  %cusan_rawPtr4159 = inttoptr i64 %cusan_rawPtrInt4158 to ptr, !dbg !489
  %cusan_isLocalShifted4160 = lshr i64 %cusan_ptrInt4156, 48, !dbg !489
  %cusan_isLocal4161 = and i64 %cusan_isLocalShifted4160, 1, !dbg !489
  %cusan_dynOff4162 = mul i64 %cusan_isLocal4161, 8, !dbg !489
  %cusan_dynOff4163 = add i64 %cusan_dynOff4162, 41, !dbg !489
  %cusan_ptrEpoch4164 = lshr i64 %cusan_ptrInt4156, 54, !dbg !489
  %cusan_ptrEpochCast4165 = trunc i64 %cusan_ptrEpoch4164 to i8, !dbg !489
  %cusan_isEpochInvalid4166 = icmp ugt i8 %cusan_ptrEpochCast4165, %cusan_epochRem, !dbg !489
  %cusan_isLocali14167 = trunc i64 %cusan_isLocal4161 to i1, !dbg !489
  %cusan_isEpochInvalidOrPtr4168 = and i1 %cusan_isEpochInvalid4166, %cusan_isLocali14167, !dbg !489
  %cusan_tagPart4169 = lshr i64 %cusan_ptrInt4156, %cusan_dynOff4163, !dbg !489
  %cusan_tag4170 = and i64 %cusan_tagPart4169, 63, !dbg !489
  %cusan_alignMask4171 = shl i64 8, %cusan_tag4170, !dbg !489
  %cusan_alignMask4172 = sub i64 %cusan_alignMask4171, 1, !dbg !489
  %cusan_alignMask4173 = xor i64 %cusan_alignMask4172, -1, !dbg !489
  %cusan_alignedPtrInt4174 = and i64 %cusan_rawPtrInt4158, %cusan_alignMask4173, !dbg !489
  %cusan_alignedPtr4175 = inttoptr i64 %cusan_alignedPtrInt4174 to ptr, !dbg !489
  %cusan_exactSize4176 = load i64, ptr %cusan_alignedPtr4175, align 8, !dbg !489
  %cusan_bound4177 = add i64 %cusan_rawPtrInt4158, 4, !dbg !489
  %cusan_sizeBound4178 = add i64 %cusan_alignedPtrInt4174, %cusan_exactSize4176, !dbg !489
  %cusan_isInvalid4179 = icmp ugt i64 %cusan_bound4177, %cusan_sizeBound4178, !dbg !489
  %cusan_accessOff4180 = sub i64 %cusan_rawPtrInt4158, %cusan_alignedPtrInt4174, !dbg !489
  %cusan_isInvalidLeft4181 = icmp slt i64 %cusan_accessOff4180, 8, !dbg !489
  %cusan_isInvalid4182 = or i1 %cusan_isInvalid4179, %cusan_isInvalidLeft4181, !dbg !489
  %cusan_isInvalidFinal4183 = or i1 %cusan_isInvalid4182, %cusan_isInvalidPtr4157, !dbg !489
  %cusan_isInvalidOrEpoch4184 = or i1 %cusan_isInvalidFinal4183, %cusan_isEpochInvalidOrPtr4168, !dbg !489
  br i1 %cusan_isInvalidOrEpoch4184, label %cusan_warn4185, label %mem.cont4186, !dbg !489, !prof !19

mem.cont4186:                                     ; preds = %cusan_warn4185, %mem.cont4155
  %831 = load float, ptr %cusan_rawPtr4159, align 4, !dbg !489, !tbaa !77, !cusan_instrumented !14
  %832 = fmul contract float %829, %829, !dbg !490
  %833 = fdiv contract float %832, %824, !dbg !491
  %834 = fsub contract float %831, %833, !dbg !492
  %835 = fcmp contract olt float %834, 0.000000e+00, !dbg !493
  %836 = select i1 %835, float 0.000000e+00, float %834, !dbg !493
  %837 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %836) #6, !dbg !494
  %cusan_ptrInt4187 = ptrtoint ptr %cusan_newGEP1081 to i64, !dbg !501
  %cusan_isInvalidPtr4188 = icmp uge i64 %cusan_ptrInt4187, -9223372036854775808, !dbg !501
  %cusan_rawPtrInt4189 = and i64 %cusan_ptrInt4187, -1152640029630136321, !dbg !501
  %cusan_rawPtr4190 = inttoptr i64 %cusan_rawPtrInt4189 to ptr, !dbg !501
  %cusan_isLocalShifted4191 = lshr i64 %cusan_ptrInt4187, 48, !dbg !501
  %cusan_isLocal4192 = and i64 %cusan_isLocalShifted4191, 1, !dbg !501
  %cusan_dynOff4193 = mul i64 %cusan_isLocal4192, 8, !dbg !501
  %cusan_dynOff4194 = add i64 %cusan_dynOff4193, 41, !dbg !501
  %cusan_ptrEpoch4195 = lshr i64 %cusan_ptrInt4187, 54, !dbg !501
  %cusan_ptrEpochCast4196 = trunc i64 %cusan_ptrEpoch4195 to i8, !dbg !501
  %cusan_isEpochInvalid4197 = icmp ugt i8 %cusan_ptrEpochCast4196, %cusan_epochRem, !dbg !501
  %cusan_isLocali14198 = trunc i64 %cusan_isLocal4192 to i1, !dbg !501
  %cusan_isEpochInvalidOrPtr4199 = and i1 %cusan_isEpochInvalid4197, %cusan_isLocali14198, !dbg !501
  %cusan_tagPart4200 = lshr i64 %cusan_ptrInt4187, %cusan_dynOff4194, !dbg !501
  %cusan_tag4201 = and i64 %cusan_tagPart4200, 63, !dbg !501
  %cusan_alignMask4202 = shl i64 8, %cusan_tag4201, !dbg !501
  %cusan_alignMask4203 = sub i64 %cusan_alignMask4202, 1, !dbg !501
  %cusan_alignMask4204 = xor i64 %cusan_alignMask4203, -1, !dbg !501
  %cusan_alignedPtrInt4205 = and i64 %cusan_rawPtrInt4189, %cusan_alignMask4204, !dbg !501
  %cusan_alignedPtr4206 = inttoptr i64 %cusan_alignedPtrInt4205 to ptr, !dbg !501
  %cusan_exactSize4207 = load i64, ptr %cusan_alignedPtr4206, align 8, !dbg !501
  %cusan_bound4208 = add i64 %cusan_rawPtrInt4189, 4, !dbg !501
  %cusan_sizeBound4209 = add i64 %cusan_alignedPtrInt4205, %cusan_exactSize4207, !dbg !501
  %cusan_isInvalid4210 = icmp ugt i64 %cusan_bound4208, %cusan_sizeBound4209, !dbg !501
  %cusan_accessOff4211 = sub i64 %cusan_rawPtrInt4189, %cusan_alignedPtrInt4205, !dbg !501
  %cusan_isInvalidLeft4212 = icmp slt i64 %cusan_accessOff4211, 8, !dbg !501
  %cusan_isInvalid4213 = or i1 %cusan_isInvalid4210, %cusan_isInvalidLeft4212, !dbg !501
  %cusan_isInvalidFinal4214 = or i1 %cusan_isInvalid4213, %cusan_isInvalidPtr4188, !dbg !501
  %cusan_isInvalidOrEpoch4215 = or i1 %cusan_isInvalidFinal4214, %cusan_isEpochInvalidOrPtr4199, !dbg !501
  br i1 %cusan_isInvalidOrEpoch4215, label %cusan_warn4216, label %mem.cont4217, !dbg !501, !prof !19

mem.cont4217:                                     ; preds = %cusan_warn4216, %mem.cont4186
  store float %837, ptr %cusan_rawPtr4190, align 4, !dbg !501, !tbaa !77, !cusan_instrumented !14
  %838 = add nuw nsw i32 %826, 256, !dbg !502
  %839 = icmp slt i32 %838, %487, !dbg !503
  br i1 %839, label %825, label %.loopexit109.loopexit, !dbg !487, !llvm.loop !504

.loopexit109.loopexit:                            ; preds = %mem.cont4217
  br label %.loopexit109, !dbg !506

.loopexit109:                                     ; preds = %.loopexit109.loopexit, %.loopexit110
  tail call void @llvm.nvvm.barrier0(), !dbg !506
  %cusan_isInvalidRight4218 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 452) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft4219 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 452) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid4220 = or i1 %cusan_isInvalidRight4218, %cusan_isInvalidLeft4219
  br i1 %cusan_isInvalid4220, label %cusan_warn4221, label %mem.cont4222, !prof !19

mem.cont4222:                                     ; preds = %cusan_warn4221, %.loopexit109
  %840 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 452), align 4, !tbaa !507
  %841 = icmp slt i32 %14, %840, !dbg !508
  br i1 %841, label %842, label %.loopexit108, !dbg !509

842:                                              ; preds = %mem.cont4222
  %843 = getelementptr inbounds nuw i8, ptr %104, i64 128
  %cusan_lowerV4223 = ptrtoint ptr %843 to i64
  %844 = add i64 %cusan_lowerV4223, 8
  %cusan_isInvalidRight4224 = icmp ugt i64 %844, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4225 = sub i64 %cusan_lowerV4223, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4226 = icmp slt i64 %cusan_accessOff4225, 0
  %cusan_isInvalid4227 = or i1 %cusan_isInvalidRight4224, %cusan_isInvalidLeft4226
  br i1 %cusan_isInvalid4227, label %cusan_warn4228, label %mem.cont4229, !prof !19

mem.cont4229:                                     ; preds = %cusan_warn4228, %842
  %845 = load ptr, ptr %843, align 8, !tbaa !510
  br label %846, !dbg !509

846:                                              ; preds = %mem.cont4291, %mem.cont4229
  %847 = phi i32 [ %14, %mem.cont4229 ], [ %853, %mem.cont4291 ]
  %848 = zext nneg i32 %847 to i64, !dbg !511
  %849 = getelementptr inbounds nuw float, ptr %160, i64 %848, !dbg !511
  %cusan_origPtrInt1082 = ptrtoint ptr %160 to i64, !dbg !511
  %cusan_gepPtrInt1083 = ptrtoint ptr %849 to i64, !dbg !511
  %cusan_isLocalShifted1084 = lshr i64 %cusan_origPtrInt1082, 48, !dbg !511
  %cusan_isLocal1085 = and i64 %cusan_isLocalShifted1084, 1, !dbg !511
  %cusan_dynOff1086 = mul i64 %cusan_isLocal1085, 8, !dbg !511
  %cusan_dynOff1087 = add i64 %cusan_dynOff1086, 41, !dbg !511
  %cusan_tagPart1088 = lshr i64 %cusan_origPtrInt1082, %cusan_dynOff1087, !dbg !511
  %cusan_tag1089 = and i64 %cusan_tagPart1088, 63, !dbg !511
  %cusan_shiftBaseSize1090 = add i64 %cusan_tag1089, 3, !dbg !511
  %cusan_leastBits1091 = xor i64 %cusan_origPtrInt1082, %cusan_gepPtrInt1083, !dbg !511
  %cusan_isInvalid1092 = lshr i64 %cusan_leastBits1091, %cusan_shiftBaseSize1090, !dbg !511
  %cusan_isInvalidCmp1093 = icmp ugt i64 %cusan_isInvalid1092, 0, !dbg !511
  %cusan_isInvalidZExt1094 = zext i1 %cusan_isInvalidCmp1093 to i64, !dbg !511
  %cusan_isInvalidShifted1095 = shl i64 %cusan_isInvalidZExt1094, 63, !dbg !511
  %cusan_newGEPInt1096 = or i64 %cusan_gepPtrInt1083, %cusan_isInvalidShifted1095, !dbg !511
  %cusan_newGEP1097 = inttoptr i64 %cusan_newGEPInt1096 to ptr, !dbg !511
  %cusan_ptrInt4230 = ptrtoint ptr %cusan_newGEP1097 to i64, !dbg !511
  %cusan_isInvalidPtr4231 = icmp uge i64 %cusan_ptrInt4230, -9223372036854775808, !dbg !511
  %cusan_rawPtrInt4232 = and i64 %cusan_ptrInt4230, -1152640029630136321, !dbg !511
  %cusan_rawPtr4233 = inttoptr i64 %cusan_rawPtrInt4232 to ptr, !dbg !511
  %cusan_isLocalShifted4234 = lshr i64 %cusan_ptrInt4230, 48, !dbg !511
  %cusan_isLocal4235 = and i64 %cusan_isLocalShifted4234, 1, !dbg !511
  %cusan_dynOff4236 = mul i64 %cusan_isLocal4235, 8, !dbg !511
  %cusan_dynOff4237 = add i64 %cusan_dynOff4236, 41, !dbg !511
  %cusan_ptrEpoch4238 = lshr i64 %cusan_ptrInt4230, 54, !dbg !511
  %cusan_ptrEpochCast4239 = trunc i64 %cusan_ptrEpoch4238 to i8, !dbg !511
  %cusan_isEpochInvalid4240 = icmp ugt i8 %cusan_ptrEpochCast4239, %cusan_epochRem, !dbg !511
  %cusan_isLocali14241 = trunc i64 %cusan_isLocal4235 to i1, !dbg !511
  %cusan_isEpochInvalidOrPtr4242 = and i1 %cusan_isEpochInvalid4240, %cusan_isLocali14241, !dbg !511
  %cusan_tagPart4243 = lshr i64 %cusan_ptrInt4230, %cusan_dynOff4237, !dbg !511
  %cusan_tag4244 = and i64 %cusan_tagPart4243, 63, !dbg !511
  %cusan_alignMask4245 = shl i64 8, %cusan_tag4244, !dbg !511
  %cusan_alignMask4246 = sub i64 %cusan_alignMask4245, 1, !dbg !511
  %cusan_alignMask4247 = xor i64 %cusan_alignMask4246, -1, !dbg !511
  %cusan_alignedPtrInt4248 = and i64 %cusan_rawPtrInt4232, %cusan_alignMask4247, !dbg !511
  %cusan_alignedPtr4249 = inttoptr i64 %cusan_alignedPtrInt4248 to ptr, !dbg !511
  %cusan_exactSize4250 = load i64, ptr %cusan_alignedPtr4249, align 8, !dbg !511
  %cusan_bound4251 = add i64 %cusan_rawPtrInt4232, 4, !dbg !511
  %cusan_sizeBound4252 = add i64 %cusan_alignedPtrInt4248, %cusan_exactSize4250, !dbg !511
  %cusan_isInvalid4253 = icmp ugt i64 %cusan_bound4251, %cusan_sizeBound4252, !dbg !511
  %cusan_accessOff4254 = sub i64 %cusan_rawPtrInt4232, %cusan_alignedPtrInt4248, !dbg !511
  %cusan_isInvalidLeft4255 = icmp slt i64 %cusan_accessOff4254, 8, !dbg !511
  %cusan_isInvalid4256 = or i1 %cusan_isInvalid4253, %cusan_isInvalidLeft4255, !dbg !511
  %cusan_isInvalidFinal4257 = or i1 %cusan_isInvalid4256, %cusan_isInvalidPtr4231, !dbg !511
  %cusan_isInvalidOrEpoch4258 = or i1 %cusan_isInvalidFinal4257, %cusan_isEpochInvalidOrPtr4242, !dbg !511
  br i1 %cusan_isInvalidOrEpoch4258, label %cusan_warn4259, label %mem.cont4260, !dbg !511, !prof !19

mem.cont4260:                                     ; preds = %cusan_warn4259, %846
  %850 = load float, ptr %cusan_rawPtr4233, align 4, !dbg !511, !tbaa !77, !cusan_instrumented !14
  %851 = fmul contract float %850, %850, !dbg !512
  %852 = getelementptr inbounds nuw float, ptr %845, i64 %848, !dbg !513
  %cusan_origPtrInt1098 = ptrtoint ptr %845 to i64, !dbg !514
  %cusan_gepPtrInt1099 = ptrtoint ptr %852 to i64, !dbg !514
  %cusan_isLocalShifted1100 = lshr i64 %cusan_origPtrInt1098, 48, !dbg !514
  %cusan_isLocal1101 = and i64 %cusan_isLocalShifted1100, 1, !dbg !514
  %cusan_dynOff1102 = mul i64 %cusan_isLocal1101, 8, !dbg !514
  %cusan_dynOff1103 = add i64 %cusan_dynOff1102, 41, !dbg !514
  %cusan_tagPart1104 = lshr i64 %cusan_origPtrInt1098, %cusan_dynOff1103, !dbg !514
  %cusan_tag1105 = and i64 %cusan_tagPart1104, 63, !dbg !514
  %cusan_shiftBaseSize1106 = add i64 %cusan_tag1105, 3, !dbg !514
  %cusan_leastBits1107 = xor i64 %cusan_origPtrInt1098, %cusan_gepPtrInt1099, !dbg !514
  %cusan_isInvalid1108 = lshr i64 %cusan_leastBits1107, %cusan_shiftBaseSize1106, !dbg !514
  %cusan_isInvalidCmp1109 = icmp ugt i64 %cusan_isInvalid1108, 0, !dbg !514
  %cusan_isInvalidZExt1110 = zext i1 %cusan_isInvalidCmp1109 to i64, !dbg !514
  %cusan_isInvalidShifted1111 = shl i64 %cusan_isInvalidZExt1110, 63, !dbg !514
  %cusan_newGEPInt1112 = or i64 %cusan_gepPtrInt1099, %cusan_isInvalidShifted1111, !dbg !514
  %cusan_newGEP1113 = inttoptr i64 %cusan_newGEPInt1112 to ptr, !dbg !514
  %cusan_ptrInt4261 = ptrtoint ptr %cusan_newGEP1113 to i64, !dbg !514
  %cusan_isInvalidPtr4262 = icmp uge i64 %cusan_ptrInt4261, -9223372036854775808, !dbg !514
  %cusan_rawPtrInt4263 = and i64 %cusan_ptrInt4261, -1152640029630136321, !dbg !514
  %cusan_rawPtr4264 = inttoptr i64 %cusan_rawPtrInt4263 to ptr, !dbg !514
  %cusan_isLocalShifted4265 = lshr i64 %cusan_ptrInt4261, 48, !dbg !514
  %cusan_isLocal4266 = and i64 %cusan_isLocalShifted4265, 1, !dbg !514
  %cusan_dynOff4267 = mul i64 %cusan_isLocal4266, 8, !dbg !514
  %cusan_dynOff4268 = add i64 %cusan_dynOff4267, 41, !dbg !514
  %cusan_ptrEpoch4269 = lshr i64 %cusan_ptrInt4261, 54, !dbg !514
  %cusan_ptrEpochCast4270 = trunc i64 %cusan_ptrEpoch4269 to i8, !dbg !514
  %cusan_isEpochInvalid4271 = icmp ugt i8 %cusan_ptrEpochCast4270, %cusan_epochRem, !dbg !514
  %cusan_isLocali14272 = trunc i64 %cusan_isLocal4266 to i1, !dbg !514
  %cusan_isEpochInvalidOrPtr4273 = and i1 %cusan_isEpochInvalid4271, %cusan_isLocali14272, !dbg !514
  %cusan_tagPart4274 = lshr i64 %cusan_ptrInt4261, %cusan_dynOff4268, !dbg !514
  %cusan_tag4275 = and i64 %cusan_tagPart4274, 63, !dbg !514
  %cusan_alignMask4276 = shl i64 8, %cusan_tag4275, !dbg !514
  %cusan_alignMask4277 = sub i64 %cusan_alignMask4276, 1, !dbg !514
  %cusan_alignMask4278 = xor i64 %cusan_alignMask4277, -1, !dbg !514
  %cusan_alignedPtrInt4279 = and i64 %cusan_rawPtrInt4263, %cusan_alignMask4278, !dbg !514
  %cusan_alignedPtr4280 = inttoptr i64 %cusan_alignedPtrInt4279 to ptr, !dbg !514
  %cusan_exactSize4281 = load i64, ptr %cusan_alignedPtr4280, align 8, !dbg !514
  %cusan_bound4282 = add i64 %cusan_rawPtrInt4263, 4, !dbg !514
  %cusan_sizeBound4283 = add i64 %cusan_alignedPtrInt4279, %cusan_exactSize4281, !dbg !514
  %cusan_isInvalid4284 = icmp ugt i64 %cusan_bound4282, %cusan_sizeBound4283, !dbg !514
  %cusan_accessOff4285 = sub i64 %cusan_rawPtrInt4263, %cusan_alignedPtrInt4279, !dbg !514
  %cusan_isInvalidLeft4286 = icmp slt i64 %cusan_accessOff4285, 8, !dbg !514
  %cusan_isInvalid4287 = or i1 %cusan_isInvalid4284, %cusan_isInvalidLeft4286, !dbg !514
  %cusan_isInvalidFinal4288 = or i1 %cusan_isInvalid4287, %cusan_isInvalidPtr4262, !dbg !514
  %cusan_isInvalidOrEpoch4289 = or i1 %cusan_isInvalidFinal4288, %cusan_isEpochInvalidOrPtr4273, !dbg !514
  br i1 %cusan_isInvalidOrEpoch4289, label %cusan_warn4290, label %mem.cont4291, !dbg !514, !prof !19

mem.cont4291:                                     ; preds = %cusan_warn4290, %mem.cont4260
  store float %851, ptr %cusan_rawPtr4264, align 4, !dbg !514, !tbaa !77, !cusan_instrumented !14
  %853 = add nuw nsw i32 %847, 256, !dbg !515
  %854 = icmp slt i32 %853, %840, !dbg !508
  br i1 %854, label %846, label %.loopexit108.loopexit, !dbg !509, !llvm.loop !516

.loopexit108.loopexit:                            ; preds = %mem.cont4291
  br label %.loopexit108, !dbg !518

.loopexit108:                                     ; preds = %.loopexit108.loopexit, %mem.cont4222
  tail call void @llvm.nvvm.barrier0(), !dbg !518
  %cusan_isInvalidRight4292 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 208) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft4293 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 208) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid4294 = or i1 %cusan_isInvalidRight4292, %cusan_isInvalidLeft4293
  br i1 %cusan_isInvalid4294, label %cusan_warn4295, label %mem.cont4296, !prof !19

mem.cont4296:                                     ; preds = %cusan_warn4295, %.loopexit108
  %855 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 208), align 8, !tbaa !142
  %856 = icmp slt i32 %14, %855, !dbg !519
  br i1 %856, label %857, label %.loopexit107, !dbg !520

857:                                              ; preds = %mem.cont4296
  %cusan_isInvalidRight4297 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft4298 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid4299 = or i1 %cusan_isInvalidRight4297, %cusan_isInvalidLeft4298
  br i1 %cusan_isInvalid4299, label %cusan_warn4300, label %mem.cont4301, !prof !19

mem.cont4301:                                     ; preds = %cusan_warn4300, %857
  %858 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204), align 4, !tbaa !66
  %859 = icmp sgt i32 %858, 0
  %860 = and i32 %858, 3
  %861 = icmp ult i32 %858, 4
  %862 = and i32 %858, 2147483644
  %863 = icmp eq i32 %860, 0
  br label %864, !dbg !520

864:                                              ; preds = %mem.cont4463, %mem.cont4301
  %865 = phi i32 [ %14, %mem.cont4301 ], [ %914, %mem.cont4463 ]
  br i1 %859, label %866, label %.loopexit104, !dbg !521

866:                                              ; preds = %864
  %867 = mul nuw nsw i32 %865, %858
  br i1 %861, label %.loopexit106, label %.preheader105, !dbg !521

.preheader105:                                    ; preds = %866
  %868 = add nuw nsw i32 %867, 1
  %869 = add nuw nsw i32 %867, 2
  %870 = add nuw nsw i32 %867, 3
  br label %871, !dbg !521

871:                                              ; preds = %.preheader105, %mem.cont4425
  %872 = phi float [ %893, %mem.cont4425 ], [ 0.000000e+00, %.preheader105 ]
  %873 = phi i32 [ %894, %mem.cont4425 ], [ 0, %.preheader105 ]
  %874 = add nuw nsw i32 %873, %867, !dbg !522
  %875 = zext nneg i32 %874 to i64, !dbg !523
  %876 = getelementptr inbounds nuw float, ptr %160, i64 %875, !dbg !523
  %cusan_origPtrInt1114 = ptrtoint ptr %160 to i64, !dbg !523
  %cusan_gepPtrInt1115 = ptrtoint ptr %876 to i64, !dbg !523
  %cusan_isLocalShifted1116 = lshr i64 %cusan_origPtrInt1114, 48, !dbg !523
  %cusan_isLocal1117 = and i64 %cusan_isLocalShifted1116, 1, !dbg !523
  %cusan_dynOff1118 = mul i64 %cusan_isLocal1117, 8, !dbg !523
  %cusan_dynOff1119 = add i64 %cusan_dynOff1118, 41, !dbg !523
  %cusan_tagPart1120 = lshr i64 %cusan_origPtrInt1114, %cusan_dynOff1119, !dbg !523
  %cusan_tag1121 = and i64 %cusan_tagPart1120, 63, !dbg !523
  %cusan_shiftBaseSize1122 = add i64 %cusan_tag1121, 3, !dbg !523
  %cusan_leastBits1123 = xor i64 %cusan_origPtrInt1114, %cusan_gepPtrInt1115, !dbg !523
  %cusan_isInvalid1124 = lshr i64 %cusan_leastBits1123, %cusan_shiftBaseSize1122, !dbg !523
  %cusan_isInvalidCmp1125 = icmp ugt i64 %cusan_isInvalid1124, 0, !dbg !523
  %cusan_isInvalidZExt1126 = zext i1 %cusan_isInvalidCmp1125 to i64, !dbg !523
  %cusan_isInvalidShifted1127 = shl i64 %cusan_isInvalidZExt1126, 63, !dbg !523
  %cusan_newGEPInt1128 = or i64 %cusan_gepPtrInt1115, %cusan_isInvalidShifted1127, !dbg !523
  %cusan_newGEP1129 = inttoptr i64 %cusan_newGEPInt1128 to ptr, !dbg !523
  %cusan_ptrInt4302 = ptrtoint ptr %cusan_newGEP1129 to i64, !dbg !523
  %cusan_isInvalidPtr4303 = icmp uge i64 %cusan_ptrInt4302, -9223372036854775808, !dbg !523
  %cusan_rawPtrInt4304 = and i64 %cusan_ptrInt4302, -1152640029630136321, !dbg !523
  %cusan_rawPtr4305 = inttoptr i64 %cusan_rawPtrInt4304 to ptr, !dbg !523
  %cusan_isLocalShifted4306 = lshr i64 %cusan_ptrInt4302, 48, !dbg !523
  %cusan_isLocal4307 = and i64 %cusan_isLocalShifted4306, 1, !dbg !523
  %cusan_dynOff4308 = mul i64 %cusan_isLocal4307, 8, !dbg !523
  %cusan_dynOff4309 = add i64 %cusan_dynOff4308, 41, !dbg !523
  %cusan_ptrEpoch4310 = lshr i64 %cusan_ptrInt4302, 54, !dbg !523
  %cusan_ptrEpochCast4311 = trunc i64 %cusan_ptrEpoch4310 to i8, !dbg !523
  %cusan_isEpochInvalid4312 = icmp ugt i8 %cusan_ptrEpochCast4311, %cusan_epochRem, !dbg !523
  %cusan_isLocali14313 = trunc i64 %cusan_isLocal4307 to i1, !dbg !523
  %cusan_isEpochInvalidOrPtr4314 = and i1 %cusan_isEpochInvalid4312, %cusan_isLocali14313, !dbg !523
  %cusan_tagPart4315 = lshr i64 %cusan_ptrInt4302, %cusan_dynOff4309, !dbg !523
  %cusan_tag4316 = and i64 %cusan_tagPart4315, 63, !dbg !523
  %cusan_alignMask4317 = shl i64 8, %cusan_tag4316, !dbg !523
  %cusan_alignMask4318 = sub i64 %cusan_alignMask4317, 1, !dbg !523
  %cusan_alignMask4319 = xor i64 %cusan_alignMask4318, -1, !dbg !523
  %cusan_alignedPtrInt4320 = and i64 %cusan_rawPtrInt4304, %cusan_alignMask4319, !dbg !523
  %cusan_alignedPtr4321 = inttoptr i64 %cusan_alignedPtrInt4320 to ptr, !dbg !523
  %cusan_exactSize4322 = load i64, ptr %cusan_alignedPtr4321, align 8, !dbg !523
  %cusan_bound4323 = add i64 %cusan_rawPtrInt4304, 4, !dbg !523
  %cusan_sizeBound4324 = add i64 %cusan_alignedPtrInt4320, %cusan_exactSize4322, !dbg !523
  %cusan_isInvalid4325 = icmp ugt i64 %cusan_bound4323, %cusan_sizeBound4324, !dbg !523
  %cusan_accessOff4326 = sub i64 %cusan_rawPtrInt4304, %cusan_alignedPtrInt4320, !dbg !523
  %cusan_isInvalidLeft4327 = icmp slt i64 %cusan_accessOff4326, 8, !dbg !523
  %cusan_isInvalid4328 = or i1 %cusan_isInvalid4325, %cusan_isInvalidLeft4327, !dbg !523
  %cusan_isInvalidFinal4329 = or i1 %cusan_isInvalid4328, %cusan_isInvalidPtr4303, !dbg !523
  %cusan_isInvalidOrEpoch4330 = or i1 %cusan_isInvalidFinal4329, %cusan_isEpochInvalidOrPtr4314, !dbg !523
  br i1 %cusan_isInvalidOrEpoch4330, label %cusan_warn4331, label %mem.cont4332, !dbg !523, !prof !19

mem.cont4332:                                     ; preds = %cusan_warn4331, %871
  %877 = load float, ptr %cusan_rawPtr4305, align 4, !dbg !523, !tbaa !77, !cusan_instrumented !14
  %878 = fadd contract float %872, %877, !dbg !524
  %879 = add nuw nsw i32 %868, %873, !dbg !522
  %880 = zext nneg i32 %879 to i64, !dbg !523
  %881 = getelementptr inbounds nuw float, ptr %160, i64 %880, !dbg !523
  %cusan_origPtrInt1130 = ptrtoint ptr %160 to i64, !dbg !523
  %cusan_gepPtrInt1131 = ptrtoint ptr %881 to i64, !dbg !523
  %cusan_isLocalShifted1132 = lshr i64 %cusan_origPtrInt1130, 48, !dbg !523
  %cusan_isLocal1133 = and i64 %cusan_isLocalShifted1132, 1, !dbg !523
  %cusan_dynOff1134 = mul i64 %cusan_isLocal1133, 8, !dbg !523
  %cusan_dynOff1135 = add i64 %cusan_dynOff1134, 41, !dbg !523
  %cusan_tagPart1136 = lshr i64 %cusan_origPtrInt1130, %cusan_dynOff1135, !dbg !523
  %cusan_tag1137 = and i64 %cusan_tagPart1136, 63, !dbg !523
  %cusan_shiftBaseSize1138 = add i64 %cusan_tag1137, 3, !dbg !523
  %cusan_leastBits1139 = xor i64 %cusan_origPtrInt1130, %cusan_gepPtrInt1131, !dbg !523
  %cusan_isInvalid1140 = lshr i64 %cusan_leastBits1139, %cusan_shiftBaseSize1138, !dbg !523
  %cusan_isInvalidCmp1141 = icmp ugt i64 %cusan_isInvalid1140, 0, !dbg !523
  %cusan_isInvalidZExt1142 = zext i1 %cusan_isInvalidCmp1141 to i64, !dbg !523
  %cusan_isInvalidShifted1143 = shl i64 %cusan_isInvalidZExt1142, 63, !dbg !523
  %cusan_newGEPInt1144 = or i64 %cusan_gepPtrInt1131, %cusan_isInvalidShifted1143, !dbg !523
  %cusan_newGEP1145 = inttoptr i64 %cusan_newGEPInt1144 to ptr, !dbg !523
  %cusan_ptrInt4333 = ptrtoint ptr %cusan_newGEP1145 to i64, !dbg !523
  %cusan_isInvalidPtr4334 = icmp uge i64 %cusan_ptrInt4333, -9223372036854775808, !dbg !523
  %cusan_rawPtrInt4335 = and i64 %cusan_ptrInt4333, -1152640029630136321, !dbg !523
  %cusan_rawPtr4336 = inttoptr i64 %cusan_rawPtrInt4335 to ptr, !dbg !523
  %cusan_isLocalShifted4337 = lshr i64 %cusan_ptrInt4333, 48, !dbg !523
  %cusan_isLocal4338 = and i64 %cusan_isLocalShifted4337, 1, !dbg !523
  %cusan_dynOff4339 = mul i64 %cusan_isLocal4338, 8, !dbg !523
  %cusan_dynOff4340 = add i64 %cusan_dynOff4339, 41, !dbg !523
  %cusan_ptrEpoch4341 = lshr i64 %cusan_ptrInt4333, 54, !dbg !523
  %cusan_ptrEpochCast4342 = trunc i64 %cusan_ptrEpoch4341 to i8, !dbg !523
  %cusan_isEpochInvalid4343 = icmp ugt i8 %cusan_ptrEpochCast4342, %cusan_epochRem, !dbg !523
  %cusan_isLocali14344 = trunc i64 %cusan_isLocal4338 to i1, !dbg !523
  %cusan_isEpochInvalidOrPtr4345 = and i1 %cusan_isEpochInvalid4343, %cusan_isLocali14344, !dbg !523
  %cusan_tagPart4346 = lshr i64 %cusan_ptrInt4333, %cusan_dynOff4340, !dbg !523
  %cusan_tag4347 = and i64 %cusan_tagPart4346, 63, !dbg !523
  %cusan_alignMask4348 = shl i64 8, %cusan_tag4347, !dbg !523
  %cusan_alignMask4349 = sub i64 %cusan_alignMask4348, 1, !dbg !523
  %cusan_alignMask4350 = xor i64 %cusan_alignMask4349, -1, !dbg !523
  %cusan_alignedPtrInt4351 = and i64 %cusan_rawPtrInt4335, %cusan_alignMask4350, !dbg !523
  %cusan_alignedPtr4352 = inttoptr i64 %cusan_alignedPtrInt4351 to ptr, !dbg !523
  %cusan_exactSize4353 = load i64, ptr %cusan_alignedPtr4352, align 8, !dbg !523
  %cusan_bound4354 = add i64 %cusan_rawPtrInt4335, 4, !dbg !523
  %cusan_sizeBound4355 = add i64 %cusan_alignedPtrInt4351, %cusan_exactSize4353, !dbg !523
  %cusan_isInvalid4356 = icmp ugt i64 %cusan_bound4354, %cusan_sizeBound4355, !dbg !523
  %cusan_accessOff4357 = sub i64 %cusan_rawPtrInt4335, %cusan_alignedPtrInt4351, !dbg !523
  %cusan_isInvalidLeft4358 = icmp slt i64 %cusan_accessOff4357, 8, !dbg !523
  %cusan_isInvalid4359 = or i1 %cusan_isInvalid4356, %cusan_isInvalidLeft4358, !dbg !523
  %cusan_isInvalidFinal4360 = or i1 %cusan_isInvalid4359, %cusan_isInvalidPtr4334, !dbg !523
  %cusan_isInvalidOrEpoch4361 = or i1 %cusan_isInvalidFinal4360, %cusan_isEpochInvalidOrPtr4345, !dbg !523
  br i1 %cusan_isInvalidOrEpoch4361, label %cusan_warn4362, label %mem.cont4363, !dbg !523, !prof !19

mem.cont4363:                                     ; preds = %cusan_warn4362, %mem.cont4332
  %882 = load float, ptr %cusan_rawPtr4336, align 4, !dbg !523, !tbaa !77, !cusan_instrumented !14
  %883 = fadd contract float %878, %882, !dbg !524
  %884 = add nuw nsw i32 %869, %873, !dbg !522
  %885 = zext nneg i32 %884 to i64, !dbg !523
  %886 = getelementptr inbounds nuw float, ptr %160, i64 %885, !dbg !523
  %cusan_origPtrInt1146 = ptrtoint ptr %160 to i64, !dbg !523
  %cusan_gepPtrInt1147 = ptrtoint ptr %886 to i64, !dbg !523
  %cusan_isLocalShifted1148 = lshr i64 %cusan_origPtrInt1146, 48, !dbg !523
  %cusan_isLocal1149 = and i64 %cusan_isLocalShifted1148, 1, !dbg !523
  %cusan_dynOff1150 = mul i64 %cusan_isLocal1149, 8, !dbg !523
  %cusan_dynOff1151 = add i64 %cusan_dynOff1150, 41, !dbg !523
  %cusan_tagPart1152 = lshr i64 %cusan_origPtrInt1146, %cusan_dynOff1151, !dbg !523
  %cusan_tag1153 = and i64 %cusan_tagPart1152, 63, !dbg !523
  %cusan_shiftBaseSize1154 = add i64 %cusan_tag1153, 3, !dbg !523
  %cusan_leastBits1155 = xor i64 %cusan_origPtrInt1146, %cusan_gepPtrInt1147, !dbg !523
  %cusan_isInvalid1156 = lshr i64 %cusan_leastBits1155, %cusan_shiftBaseSize1154, !dbg !523
  %cusan_isInvalidCmp1157 = icmp ugt i64 %cusan_isInvalid1156, 0, !dbg !523
  %cusan_isInvalidZExt1158 = zext i1 %cusan_isInvalidCmp1157 to i64, !dbg !523
  %cusan_isInvalidShifted1159 = shl i64 %cusan_isInvalidZExt1158, 63, !dbg !523
  %cusan_newGEPInt1160 = or i64 %cusan_gepPtrInt1147, %cusan_isInvalidShifted1159, !dbg !523
  %cusan_newGEP1161 = inttoptr i64 %cusan_newGEPInt1160 to ptr, !dbg !523
  %cusan_ptrInt4364 = ptrtoint ptr %cusan_newGEP1161 to i64, !dbg !523
  %cusan_isInvalidPtr4365 = icmp uge i64 %cusan_ptrInt4364, -9223372036854775808, !dbg !523
  %cusan_rawPtrInt4366 = and i64 %cusan_ptrInt4364, -1152640029630136321, !dbg !523
  %cusan_rawPtr4367 = inttoptr i64 %cusan_rawPtrInt4366 to ptr, !dbg !523
  %cusan_isLocalShifted4368 = lshr i64 %cusan_ptrInt4364, 48, !dbg !523
  %cusan_isLocal4369 = and i64 %cusan_isLocalShifted4368, 1, !dbg !523
  %cusan_dynOff4370 = mul i64 %cusan_isLocal4369, 8, !dbg !523
  %cusan_dynOff4371 = add i64 %cusan_dynOff4370, 41, !dbg !523
  %cusan_ptrEpoch4372 = lshr i64 %cusan_ptrInt4364, 54, !dbg !523
  %cusan_ptrEpochCast4373 = trunc i64 %cusan_ptrEpoch4372 to i8, !dbg !523
  %cusan_isEpochInvalid4374 = icmp ugt i8 %cusan_ptrEpochCast4373, %cusan_epochRem, !dbg !523
  %cusan_isLocali14375 = trunc i64 %cusan_isLocal4369 to i1, !dbg !523
  %cusan_isEpochInvalidOrPtr4376 = and i1 %cusan_isEpochInvalid4374, %cusan_isLocali14375, !dbg !523
  %cusan_tagPart4377 = lshr i64 %cusan_ptrInt4364, %cusan_dynOff4371, !dbg !523
  %cusan_tag4378 = and i64 %cusan_tagPart4377, 63, !dbg !523
  %cusan_alignMask4379 = shl i64 8, %cusan_tag4378, !dbg !523
  %cusan_alignMask4380 = sub i64 %cusan_alignMask4379, 1, !dbg !523
  %cusan_alignMask4381 = xor i64 %cusan_alignMask4380, -1, !dbg !523
  %cusan_alignedPtrInt4382 = and i64 %cusan_rawPtrInt4366, %cusan_alignMask4381, !dbg !523
  %cusan_alignedPtr4383 = inttoptr i64 %cusan_alignedPtrInt4382 to ptr, !dbg !523
  %cusan_exactSize4384 = load i64, ptr %cusan_alignedPtr4383, align 8, !dbg !523
  %cusan_bound4385 = add i64 %cusan_rawPtrInt4366, 4, !dbg !523
  %cusan_sizeBound4386 = add i64 %cusan_alignedPtrInt4382, %cusan_exactSize4384, !dbg !523
  %cusan_isInvalid4387 = icmp ugt i64 %cusan_bound4385, %cusan_sizeBound4386, !dbg !523
  %cusan_accessOff4388 = sub i64 %cusan_rawPtrInt4366, %cusan_alignedPtrInt4382, !dbg !523
  %cusan_isInvalidLeft4389 = icmp slt i64 %cusan_accessOff4388, 8, !dbg !523
  %cusan_isInvalid4390 = or i1 %cusan_isInvalid4387, %cusan_isInvalidLeft4389, !dbg !523
  %cusan_isInvalidFinal4391 = or i1 %cusan_isInvalid4390, %cusan_isInvalidPtr4365, !dbg !523
  %cusan_isInvalidOrEpoch4392 = or i1 %cusan_isInvalidFinal4391, %cusan_isEpochInvalidOrPtr4376, !dbg !523
  br i1 %cusan_isInvalidOrEpoch4392, label %cusan_warn4393, label %mem.cont4394, !dbg !523, !prof !19

mem.cont4394:                                     ; preds = %cusan_warn4393, %mem.cont4363
  %887 = load float, ptr %cusan_rawPtr4367, align 4, !dbg !523, !tbaa !77, !cusan_instrumented !14
  %888 = fadd contract float %883, %887, !dbg !524
  %889 = add nuw nsw i32 %870, %873, !dbg !522
  %890 = zext nneg i32 %889 to i64, !dbg !523
  %891 = getelementptr inbounds nuw float, ptr %160, i64 %890, !dbg !523
  %cusan_origPtrInt1162 = ptrtoint ptr %160 to i64, !dbg !523
  %cusan_gepPtrInt1163 = ptrtoint ptr %891 to i64, !dbg !523
  %cusan_isLocalShifted1164 = lshr i64 %cusan_origPtrInt1162, 48, !dbg !523
  %cusan_isLocal1165 = and i64 %cusan_isLocalShifted1164, 1, !dbg !523
  %cusan_dynOff1166 = mul i64 %cusan_isLocal1165, 8, !dbg !523
  %cusan_dynOff1167 = add i64 %cusan_dynOff1166, 41, !dbg !523
  %cusan_tagPart1168 = lshr i64 %cusan_origPtrInt1162, %cusan_dynOff1167, !dbg !523
  %cusan_tag1169 = and i64 %cusan_tagPart1168, 63, !dbg !523
  %cusan_shiftBaseSize1170 = add i64 %cusan_tag1169, 3, !dbg !523
  %cusan_leastBits1171 = xor i64 %cusan_origPtrInt1162, %cusan_gepPtrInt1163, !dbg !523
  %cusan_isInvalid1172 = lshr i64 %cusan_leastBits1171, %cusan_shiftBaseSize1170, !dbg !523
  %cusan_isInvalidCmp1173 = icmp ugt i64 %cusan_isInvalid1172, 0, !dbg !523
  %cusan_isInvalidZExt1174 = zext i1 %cusan_isInvalidCmp1173 to i64, !dbg !523
  %cusan_isInvalidShifted1175 = shl i64 %cusan_isInvalidZExt1174, 63, !dbg !523
  %cusan_newGEPInt1176 = or i64 %cusan_gepPtrInt1163, %cusan_isInvalidShifted1175, !dbg !523
  %cusan_newGEP1177 = inttoptr i64 %cusan_newGEPInt1176 to ptr, !dbg !523
  %cusan_ptrInt4395 = ptrtoint ptr %cusan_newGEP1177 to i64, !dbg !523
  %cusan_isInvalidPtr4396 = icmp uge i64 %cusan_ptrInt4395, -9223372036854775808, !dbg !523
  %cusan_rawPtrInt4397 = and i64 %cusan_ptrInt4395, -1152640029630136321, !dbg !523
  %cusan_rawPtr4398 = inttoptr i64 %cusan_rawPtrInt4397 to ptr, !dbg !523
  %cusan_isLocalShifted4399 = lshr i64 %cusan_ptrInt4395, 48, !dbg !523
  %cusan_isLocal4400 = and i64 %cusan_isLocalShifted4399, 1, !dbg !523
  %cusan_dynOff4401 = mul i64 %cusan_isLocal4400, 8, !dbg !523
  %cusan_dynOff4402 = add i64 %cusan_dynOff4401, 41, !dbg !523
  %cusan_ptrEpoch4403 = lshr i64 %cusan_ptrInt4395, 54, !dbg !523
  %cusan_ptrEpochCast4404 = trunc i64 %cusan_ptrEpoch4403 to i8, !dbg !523
  %cusan_isEpochInvalid4405 = icmp ugt i8 %cusan_ptrEpochCast4404, %cusan_epochRem, !dbg !523
  %cusan_isLocali14406 = trunc i64 %cusan_isLocal4400 to i1, !dbg !523
  %cusan_isEpochInvalidOrPtr4407 = and i1 %cusan_isEpochInvalid4405, %cusan_isLocali14406, !dbg !523
  %cusan_tagPart4408 = lshr i64 %cusan_ptrInt4395, %cusan_dynOff4402, !dbg !523
  %cusan_tag4409 = and i64 %cusan_tagPart4408, 63, !dbg !523
  %cusan_alignMask4410 = shl i64 8, %cusan_tag4409, !dbg !523
  %cusan_alignMask4411 = sub i64 %cusan_alignMask4410, 1, !dbg !523
  %cusan_alignMask4412 = xor i64 %cusan_alignMask4411, -1, !dbg !523
  %cusan_alignedPtrInt4413 = and i64 %cusan_rawPtrInt4397, %cusan_alignMask4412, !dbg !523
  %cusan_alignedPtr4414 = inttoptr i64 %cusan_alignedPtrInt4413 to ptr, !dbg !523
  %cusan_exactSize4415 = load i64, ptr %cusan_alignedPtr4414, align 8, !dbg !523
  %cusan_bound4416 = add i64 %cusan_rawPtrInt4397, 4, !dbg !523
  %cusan_sizeBound4417 = add i64 %cusan_alignedPtrInt4413, %cusan_exactSize4415, !dbg !523
  %cusan_isInvalid4418 = icmp ugt i64 %cusan_bound4416, %cusan_sizeBound4417, !dbg !523
  %cusan_accessOff4419 = sub i64 %cusan_rawPtrInt4397, %cusan_alignedPtrInt4413, !dbg !523
  %cusan_isInvalidLeft4420 = icmp slt i64 %cusan_accessOff4419, 8, !dbg !523
  %cusan_isInvalid4421 = or i1 %cusan_isInvalid4418, %cusan_isInvalidLeft4420, !dbg !523
  %cusan_isInvalidFinal4422 = or i1 %cusan_isInvalid4421, %cusan_isInvalidPtr4396, !dbg !523
  %cusan_isInvalidOrEpoch4423 = or i1 %cusan_isInvalidFinal4422, %cusan_isEpochInvalidOrPtr4407, !dbg !523
  br i1 %cusan_isInvalidOrEpoch4423, label %cusan_warn4424, label %mem.cont4425, !dbg !523, !prof !19

mem.cont4425:                                     ; preds = %cusan_warn4424, %mem.cont4394
  %892 = load float, ptr %cusan_rawPtr4398, align 4, !dbg !523, !tbaa !77, !cusan_instrumented !14
  %893 = fadd contract float %888, %892, !dbg !524
  %894 = add nuw nsw i32 %873, 4, !dbg !525
  %895 = icmp eq i32 %894, %862, !dbg !521
  br i1 %895, label %.loopexit106.loopexit, label %871, !dbg !521, !llvm.loop !526

.loopexit106.loopexit:                            ; preds = %mem.cont4425
  br label %.loopexit106, !dbg !521

.loopexit106:                                     ; preds = %.loopexit106.loopexit, %866
  %896 = phi float [ poison, %866 ], [ %893, %.loopexit106.loopexit ]
  %897 = phi float [ 0.000000e+00, %866 ], [ %893, %.loopexit106.loopexit ]
  %898 = phi i32 [ 0, %866 ], [ %862, %.loopexit106.loopexit ]
  br i1 %863, label %.loopexit104, label %.preheader103.preheader, !dbg !521

.preheader103.preheader:                          ; preds = %.loopexit106
  br label %.preheader103, !dbg !521

.preheader103:                                    ; preds = %.preheader103.preheader, %mem.cont4456
  %899 = phi float [ %906, %mem.cont4456 ], [ %897, %.preheader103.preheader ]
  %900 = phi i32 [ %907, %mem.cont4456 ], [ %898, %.preheader103.preheader ]
  %901 = phi i32 [ %908, %mem.cont4456 ], [ 0, %.preheader103.preheader ]
  %902 = add nuw nsw i32 %900, %867, !dbg !522
  %903 = zext nneg i32 %902 to i64, !dbg !523
  %904 = getelementptr inbounds nuw float, ptr %160, i64 %903, !dbg !523
  %cusan_origPtrInt1178 = ptrtoint ptr %160 to i64, !dbg !523
  %cusan_gepPtrInt1179 = ptrtoint ptr %904 to i64, !dbg !523
  %cusan_isLocalShifted1180 = lshr i64 %cusan_origPtrInt1178, 48, !dbg !523
  %cusan_isLocal1181 = and i64 %cusan_isLocalShifted1180, 1, !dbg !523
  %cusan_dynOff1182 = mul i64 %cusan_isLocal1181, 8, !dbg !523
  %cusan_dynOff1183 = add i64 %cusan_dynOff1182, 41, !dbg !523
  %cusan_tagPart1184 = lshr i64 %cusan_origPtrInt1178, %cusan_dynOff1183, !dbg !523
  %cusan_tag1185 = and i64 %cusan_tagPart1184, 63, !dbg !523
  %cusan_shiftBaseSize1186 = add i64 %cusan_tag1185, 3, !dbg !523
  %cusan_leastBits1187 = xor i64 %cusan_origPtrInt1178, %cusan_gepPtrInt1179, !dbg !523
  %cusan_isInvalid1188 = lshr i64 %cusan_leastBits1187, %cusan_shiftBaseSize1186, !dbg !523
  %cusan_isInvalidCmp1189 = icmp ugt i64 %cusan_isInvalid1188, 0, !dbg !523
  %cusan_isInvalidZExt1190 = zext i1 %cusan_isInvalidCmp1189 to i64, !dbg !523
  %cusan_isInvalidShifted1191 = shl i64 %cusan_isInvalidZExt1190, 63, !dbg !523
  %cusan_newGEPInt1192 = or i64 %cusan_gepPtrInt1179, %cusan_isInvalidShifted1191, !dbg !523
  %cusan_newGEP1193 = inttoptr i64 %cusan_newGEPInt1192 to ptr, !dbg !523
  %cusan_ptrInt4426 = ptrtoint ptr %cusan_newGEP1193 to i64, !dbg !523
  %cusan_isInvalidPtr4427 = icmp uge i64 %cusan_ptrInt4426, -9223372036854775808, !dbg !523
  %cusan_rawPtrInt4428 = and i64 %cusan_ptrInt4426, -1152640029630136321, !dbg !523
  %cusan_rawPtr4429 = inttoptr i64 %cusan_rawPtrInt4428 to ptr, !dbg !523
  %cusan_isLocalShifted4430 = lshr i64 %cusan_ptrInt4426, 48, !dbg !523
  %cusan_isLocal4431 = and i64 %cusan_isLocalShifted4430, 1, !dbg !523
  %cusan_dynOff4432 = mul i64 %cusan_isLocal4431, 8, !dbg !523
  %cusan_dynOff4433 = add i64 %cusan_dynOff4432, 41, !dbg !523
  %cusan_ptrEpoch4434 = lshr i64 %cusan_ptrInt4426, 54, !dbg !523
  %cusan_ptrEpochCast4435 = trunc i64 %cusan_ptrEpoch4434 to i8, !dbg !523
  %cusan_isEpochInvalid4436 = icmp ugt i8 %cusan_ptrEpochCast4435, %cusan_epochRem, !dbg !523
  %cusan_isLocali14437 = trunc i64 %cusan_isLocal4431 to i1, !dbg !523
  %cusan_isEpochInvalidOrPtr4438 = and i1 %cusan_isEpochInvalid4436, %cusan_isLocali14437, !dbg !523
  %cusan_tagPart4439 = lshr i64 %cusan_ptrInt4426, %cusan_dynOff4433, !dbg !523
  %cusan_tag4440 = and i64 %cusan_tagPart4439, 63, !dbg !523
  %cusan_alignMask4441 = shl i64 8, %cusan_tag4440, !dbg !523
  %cusan_alignMask4442 = sub i64 %cusan_alignMask4441, 1, !dbg !523
  %cusan_alignMask4443 = xor i64 %cusan_alignMask4442, -1, !dbg !523
  %cusan_alignedPtrInt4444 = and i64 %cusan_rawPtrInt4428, %cusan_alignMask4443, !dbg !523
  %cusan_alignedPtr4445 = inttoptr i64 %cusan_alignedPtrInt4444 to ptr, !dbg !523
  %cusan_exactSize4446 = load i64, ptr %cusan_alignedPtr4445, align 8, !dbg !523
  %cusan_bound4447 = add i64 %cusan_rawPtrInt4428, 4, !dbg !523
  %cusan_sizeBound4448 = add i64 %cusan_alignedPtrInt4444, %cusan_exactSize4446, !dbg !523
  %cusan_isInvalid4449 = icmp ugt i64 %cusan_bound4447, %cusan_sizeBound4448, !dbg !523
  %cusan_accessOff4450 = sub i64 %cusan_rawPtrInt4428, %cusan_alignedPtrInt4444, !dbg !523
  %cusan_isInvalidLeft4451 = icmp slt i64 %cusan_accessOff4450, 8, !dbg !523
  %cusan_isInvalid4452 = or i1 %cusan_isInvalid4449, %cusan_isInvalidLeft4451, !dbg !523
  %cusan_isInvalidFinal4453 = or i1 %cusan_isInvalid4452, %cusan_isInvalidPtr4427, !dbg !523
  %cusan_isInvalidOrEpoch4454 = or i1 %cusan_isInvalidFinal4453, %cusan_isEpochInvalidOrPtr4438, !dbg !523
  br i1 %cusan_isInvalidOrEpoch4454, label %cusan_warn4455, label %mem.cont4456, !dbg !523, !prof !19

mem.cont4456:                                     ; preds = %cusan_warn4455, %.preheader103
  %905 = load float, ptr %cusan_rawPtr4429, align 4, !dbg !523, !tbaa !77, !cusan_instrumented !14
  %906 = fadd contract float %899, %905, !dbg !524
  %907 = add nuw nsw i32 %900, 1, !dbg !525
  %908 = add nuw nsw i32 %901, 1, !dbg !521
  %909 = icmp eq i32 %908, %860, !dbg !521
  br i1 %909, label %.loopexit104.loopexit, label %.preheader103, !dbg !521, !llvm.loop !528

.loopexit104.loopexit:                            ; preds = %mem.cont4456
  br label %.loopexit104, !dbg !530

.loopexit104:                                     ; preds = %.loopexit104.loopexit, %.loopexit106, %864
  %910 = phi float [ 0.000000e+00, %864 ], [ %896, %.loopexit106 ], [ %906, %.loopexit104.loopexit ], !dbg !73
  %911 = zext nneg i32 %865 to i64, !dbg !530
  %912 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr), i64 0, i64 %911, !dbg !530
  %cusan_lowerV4457 = ptrtoint ptr %912 to i64, !dbg !531
  %913 = add i64 %cusan_lowerV4457, 4, !dbg !531
  %cusan_isInvalidRight4458 = icmp ugt i64 %913, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), i64 204), !dbg !531
  %cusan_accessOff4459 = sub i64 %cusan_lowerV4457, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), !dbg !531
  %cusan_isInvalidLeft4460 = icmp slt i64 %cusan_accessOff4459, 0, !dbg !531
  %cusan_isInvalid4461 = or i1 %cusan_isInvalidRight4458, %cusan_isInvalidLeft4460, !dbg !531
  br i1 %cusan_isInvalid4461, label %cusan_warn4462, label %mem.cont4463, !dbg !531, !prof !19

mem.cont4463:                                     ; preds = %cusan_warn4462, %.loopexit104
  store float %910, ptr %912, align 4, !dbg !531, !tbaa !77
  %914 = add nuw nsw i32 %865, 256, !dbg !532
  %915 = icmp slt i32 %914, %855, !dbg !519
  br i1 %915, label %864, label %.loopexit107.loopexit, !dbg !520, !llvm.loop !533

.loopexit107.loopexit:                            ; preds = %mem.cont4463
  br label %.loopexit107, !dbg !535

.loopexit107:                                     ; preds = %.loopexit107.loopexit, %mem.cont4296
  tail call void @llvm.nvvm.barrier0(), !dbg !535
  %cusan_isInvalidRight4464 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 444) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft4465 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 444) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid4466 = or i1 %cusan_isInvalidRight4464, %cusan_isInvalidLeft4465
  br i1 %cusan_isInvalid4466, label %cusan_warn4467, label %mem.cont4468, !prof !19

mem.cont4468:                                     ; preds = %cusan_warn4467, %.loopexit107
  %916 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 444), align 4, !tbaa !536
  %917 = icmp slt i32 %14, %916, !dbg !537
  br i1 %917, label %918, label %.loopexit102, !dbg !538

918:                                              ; preds = %mem.cont4468
  %cusan_isInvalidRight4469 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 448) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft4470 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 448) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid4471 = or i1 %cusan_isInvalidRight4469, %cusan_isInvalidLeft4470
  br i1 %cusan_isInvalid4471, label %cusan_warn4472, label %mem.cont4473, !prof !19

mem.cont4473:                                     ; preds = %cusan_warn4472, %918
  %919 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 448), align 8, !tbaa !539
  %920 = icmp sgt i32 %919, 0
  %921 = getelementptr inbounds nuw i8, ptr %104, i64 128
  %922 = and i32 %919, 3
  %923 = icmp ult i32 %919, 4
  %924 = and i32 %919, 2147483644
  %925 = icmp eq i32 %922, 0
  br label %926, !dbg !538

926:                                              ; preds = %mem.cont4642, %mem.cont4473
  %927 = phi i32 [ %14, %mem.cont4473 ], [ %981, %mem.cont4642 ]
  br i1 %920, label %928, label %.loopexit99, !dbg !540

928:                                              ; preds = %926
  %cusan_lowerV4474 = ptrtoint ptr %921 to i64
  %929 = add i64 %cusan_lowerV4474, 8
  %cusan_isInvalidRight4475 = icmp ugt i64 %929, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4476 = sub i64 %cusan_lowerV4474, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4477 = icmp slt i64 %cusan_accessOff4476, 0
  %cusan_isInvalid4478 = or i1 %cusan_isInvalidRight4475, %cusan_isInvalidLeft4477
  br i1 %cusan_isInvalid4478, label %cusan_warn4479, label %mem.cont4480, !prof !19

mem.cont4480:                                     ; preds = %cusan_warn4479, %928
  %930 = load ptr, ptr %921, align 8, !tbaa !510
  br i1 %923, label %.loopexit101, label %.preheader100.preheader, !dbg !540

.preheader100.preheader:                          ; preds = %mem.cont4480
  br label %.preheader100, !dbg !540

.preheader100:                                    ; preds = %.preheader100.preheader, %mem.cont4604
  %931 = phi float [ %959, %mem.cont4604 ], [ 0.000000e+00, %.preheader100.preheader ]
  %932 = phi i32 [ %960, %mem.cont4604 ], [ 0, %.preheader100.preheader ]
  %933 = mul nsw i32 %932, %916, !dbg !541
  %934 = add nsw i32 %933, %927, !dbg !542
  %935 = sext i32 %934 to i64, !dbg !543
  %936 = getelementptr inbounds float, ptr %930, i64 %935, !dbg !543
  %cusan_origPtrInt1194 = ptrtoint ptr %930 to i64, !dbg !543
  %cusan_gepPtrInt1195 = ptrtoint ptr %936 to i64, !dbg !543
  %cusan_isLocalShifted1196 = lshr i64 %cusan_origPtrInt1194, 48, !dbg !543
  %cusan_isLocal1197 = and i64 %cusan_isLocalShifted1196, 1, !dbg !543
  %cusan_dynOff1198 = mul i64 %cusan_isLocal1197, 8, !dbg !543
  %cusan_dynOff1199 = add i64 %cusan_dynOff1198, 41, !dbg !543
  %cusan_tagPart1200 = lshr i64 %cusan_origPtrInt1194, %cusan_dynOff1199, !dbg !543
  %cusan_tag1201 = and i64 %cusan_tagPart1200, 63, !dbg !543
  %cusan_shiftBaseSize1202 = add i64 %cusan_tag1201, 3, !dbg !543
  %cusan_leastBits1203 = xor i64 %cusan_origPtrInt1194, %cusan_gepPtrInt1195, !dbg !543
  %cusan_isInvalid1204 = lshr i64 %cusan_leastBits1203, %cusan_shiftBaseSize1202, !dbg !543
  %cusan_isInvalidCmp1205 = icmp ugt i64 %cusan_isInvalid1204, 0, !dbg !543
  %cusan_isInvalidZExt1206 = zext i1 %cusan_isInvalidCmp1205 to i64, !dbg !543
  %cusan_isInvalidShifted1207 = shl i64 %cusan_isInvalidZExt1206, 63, !dbg !543
  %cusan_newGEPInt1208 = or i64 %cusan_gepPtrInt1195, %cusan_isInvalidShifted1207, !dbg !543
  %cusan_newGEP1209 = inttoptr i64 %cusan_newGEPInt1208 to ptr, !dbg !543
  %cusan_ptrInt4481 = ptrtoint ptr %cusan_newGEP1209 to i64, !dbg !543
  %cusan_isInvalidPtr4482 = icmp uge i64 %cusan_ptrInt4481, -9223372036854775808, !dbg !543
  %cusan_rawPtrInt4483 = and i64 %cusan_ptrInt4481, -1152640029630136321, !dbg !543
  %cusan_rawPtr4484 = inttoptr i64 %cusan_rawPtrInt4483 to ptr, !dbg !543
  %cusan_isLocalShifted4485 = lshr i64 %cusan_ptrInt4481, 48, !dbg !543
  %cusan_isLocal4486 = and i64 %cusan_isLocalShifted4485, 1, !dbg !543
  %cusan_dynOff4487 = mul i64 %cusan_isLocal4486, 8, !dbg !543
  %cusan_dynOff4488 = add i64 %cusan_dynOff4487, 41, !dbg !543
  %cusan_ptrEpoch4489 = lshr i64 %cusan_ptrInt4481, 54, !dbg !543
  %cusan_ptrEpochCast4490 = trunc i64 %cusan_ptrEpoch4489 to i8, !dbg !543
  %cusan_isEpochInvalid4491 = icmp ugt i8 %cusan_ptrEpochCast4490, %cusan_epochRem, !dbg !543
  %cusan_isLocali14492 = trunc i64 %cusan_isLocal4486 to i1, !dbg !543
  %cusan_isEpochInvalidOrPtr4493 = and i1 %cusan_isEpochInvalid4491, %cusan_isLocali14492, !dbg !543
  %cusan_tagPart4494 = lshr i64 %cusan_ptrInt4481, %cusan_dynOff4488, !dbg !543
  %cusan_tag4495 = and i64 %cusan_tagPart4494, 63, !dbg !543
  %cusan_alignMask4496 = shl i64 8, %cusan_tag4495, !dbg !543
  %cusan_alignMask4497 = sub i64 %cusan_alignMask4496, 1, !dbg !543
  %cusan_alignMask4498 = xor i64 %cusan_alignMask4497, -1, !dbg !543
  %cusan_alignedPtrInt4499 = and i64 %cusan_rawPtrInt4483, %cusan_alignMask4498, !dbg !543
  %cusan_alignedPtr4500 = inttoptr i64 %cusan_alignedPtrInt4499 to ptr, !dbg !543
  %cusan_exactSize4501 = load i64, ptr %cusan_alignedPtr4500, align 8, !dbg !543
  %cusan_bound4502 = add i64 %cusan_rawPtrInt4483, 4, !dbg !543
  %cusan_sizeBound4503 = add i64 %cusan_alignedPtrInt4499, %cusan_exactSize4501, !dbg !543
  %cusan_isInvalid4504 = icmp ugt i64 %cusan_bound4502, %cusan_sizeBound4503, !dbg !543
  %cusan_accessOff4505 = sub i64 %cusan_rawPtrInt4483, %cusan_alignedPtrInt4499, !dbg !543
  %cusan_isInvalidLeft4506 = icmp slt i64 %cusan_accessOff4505, 8, !dbg !543
  %cusan_isInvalid4507 = or i1 %cusan_isInvalid4504, %cusan_isInvalidLeft4506, !dbg !543
  %cusan_isInvalidFinal4508 = or i1 %cusan_isInvalid4507, %cusan_isInvalidPtr4482, !dbg !543
  %cusan_isInvalidOrEpoch4509 = or i1 %cusan_isInvalidFinal4508, %cusan_isEpochInvalidOrPtr4493, !dbg !543
  br i1 %cusan_isInvalidOrEpoch4509, label %cusan_warn4510, label %mem.cont4511, !dbg !543, !prof !19

mem.cont4511:                                     ; preds = %cusan_warn4510, %.preheader100
  %937 = load float, ptr %cusan_rawPtr4484, align 4, !dbg !543, !tbaa !77, !cusan_instrumented !14
  %938 = fadd contract float %931, %937, !dbg !544
  %939 = or disjoint i32 %932, 1, !dbg !545
  %940 = mul nsw i32 %939, %916, !dbg !541
  %941 = add nsw i32 %940, %927, !dbg !542
  %942 = sext i32 %941 to i64, !dbg !543
  %943 = getelementptr inbounds float, ptr %930, i64 %942, !dbg !543
  %cusan_origPtrInt1210 = ptrtoint ptr %930 to i64, !dbg !543
  %cusan_gepPtrInt1211 = ptrtoint ptr %943 to i64, !dbg !543
  %cusan_isLocalShifted1212 = lshr i64 %cusan_origPtrInt1210, 48, !dbg !543
  %cusan_isLocal1213 = and i64 %cusan_isLocalShifted1212, 1, !dbg !543
  %cusan_dynOff1214 = mul i64 %cusan_isLocal1213, 8, !dbg !543
  %cusan_dynOff1215 = add i64 %cusan_dynOff1214, 41, !dbg !543
  %cusan_tagPart1216 = lshr i64 %cusan_origPtrInt1210, %cusan_dynOff1215, !dbg !543
  %cusan_tag1217 = and i64 %cusan_tagPart1216, 63, !dbg !543
  %cusan_shiftBaseSize1218 = add i64 %cusan_tag1217, 3, !dbg !543
  %cusan_leastBits1219 = xor i64 %cusan_origPtrInt1210, %cusan_gepPtrInt1211, !dbg !543
  %cusan_isInvalid1220 = lshr i64 %cusan_leastBits1219, %cusan_shiftBaseSize1218, !dbg !543
  %cusan_isInvalidCmp1221 = icmp ugt i64 %cusan_isInvalid1220, 0, !dbg !543
  %cusan_isInvalidZExt1222 = zext i1 %cusan_isInvalidCmp1221 to i64, !dbg !543
  %cusan_isInvalidShifted1223 = shl i64 %cusan_isInvalidZExt1222, 63, !dbg !543
  %cusan_newGEPInt1224 = or i64 %cusan_gepPtrInt1211, %cusan_isInvalidShifted1223, !dbg !543
  %cusan_newGEP1225 = inttoptr i64 %cusan_newGEPInt1224 to ptr, !dbg !543
  %cusan_ptrInt4512 = ptrtoint ptr %cusan_newGEP1225 to i64, !dbg !543
  %cusan_isInvalidPtr4513 = icmp uge i64 %cusan_ptrInt4512, -9223372036854775808, !dbg !543
  %cusan_rawPtrInt4514 = and i64 %cusan_ptrInt4512, -1152640029630136321, !dbg !543
  %cusan_rawPtr4515 = inttoptr i64 %cusan_rawPtrInt4514 to ptr, !dbg !543
  %cusan_isLocalShifted4516 = lshr i64 %cusan_ptrInt4512, 48, !dbg !543
  %cusan_isLocal4517 = and i64 %cusan_isLocalShifted4516, 1, !dbg !543
  %cusan_dynOff4518 = mul i64 %cusan_isLocal4517, 8, !dbg !543
  %cusan_dynOff4519 = add i64 %cusan_dynOff4518, 41, !dbg !543
  %cusan_ptrEpoch4520 = lshr i64 %cusan_ptrInt4512, 54, !dbg !543
  %cusan_ptrEpochCast4521 = trunc i64 %cusan_ptrEpoch4520 to i8, !dbg !543
  %cusan_isEpochInvalid4522 = icmp ugt i8 %cusan_ptrEpochCast4521, %cusan_epochRem, !dbg !543
  %cusan_isLocali14523 = trunc i64 %cusan_isLocal4517 to i1, !dbg !543
  %cusan_isEpochInvalidOrPtr4524 = and i1 %cusan_isEpochInvalid4522, %cusan_isLocali14523, !dbg !543
  %cusan_tagPart4525 = lshr i64 %cusan_ptrInt4512, %cusan_dynOff4519, !dbg !543
  %cusan_tag4526 = and i64 %cusan_tagPart4525, 63, !dbg !543
  %cusan_alignMask4527 = shl i64 8, %cusan_tag4526, !dbg !543
  %cusan_alignMask4528 = sub i64 %cusan_alignMask4527, 1, !dbg !543
  %cusan_alignMask4529 = xor i64 %cusan_alignMask4528, -1, !dbg !543
  %cusan_alignedPtrInt4530 = and i64 %cusan_rawPtrInt4514, %cusan_alignMask4529, !dbg !543
  %cusan_alignedPtr4531 = inttoptr i64 %cusan_alignedPtrInt4530 to ptr, !dbg !543
  %cusan_exactSize4532 = load i64, ptr %cusan_alignedPtr4531, align 8, !dbg !543
  %cusan_bound4533 = add i64 %cusan_rawPtrInt4514, 4, !dbg !543
  %cusan_sizeBound4534 = add i64 %cusan_alignedPtrInt4530, %cusan_exactSize4532, !dbg !543
  %cusan_isInvalid4535 = icmp ugt i64 %cusan_bound4533, %cusan_sizeBound4534, !dbg !543
  %cusan_accessOff4536 = sub i64 %cusan_rawPtrInt4514, %cusan_alignedPtrInt4530, !dbg !543
  %cusan_isInvalidLeft4537 = icmp slt i64 %cusan_accessOff4536, 8, !dbg !543
  %cusan_isInvalid4538 = or i1 %cusan_isInvalid4535, %cusan_isInvalidLeft4537, !dbg !543
  %cusan_isInvalidFinal4539 = or i1 %cusan_isInvalid4538, %cusan_isInvalidPtr4513, !dbg !543
  %cusan_isInvalidOrEpoch4540 = or i1 %cusan_isInvalidFinal4539, %cusan_isEpochInvalidOrPtr4524, !dbg !543
  br i1 %cusan_isInvalidOrEpoch4540, label %cusan_warn4541, label %mem.cont4542, !dbg !543, !prof !19

mem.cont4542:                                     ; preds = %cusan_warn4541, %mem.cont4511
  %944 = load float, ptr %cusan_rawPtr4515, align 4, !dbg !543, !tbaa !77, !cusan_instrumented !14
  %945 = fadd contract float %938, %944, !dbg !544
  %946 = or disjoint i32 %932, 2, !dbg !545
  %947 = mul nsw i32 %946, %916, !dbg !541
  %948 = add nsw i32 %947, %927, !dbg !542
  %949 = sext i32 %948 to i64, !dbg !543
  %950 = getelementptr inbounds float, ptr %930, i64 %949, !dbg !543
  %cusan_origPtrInt1226 = ptrtoint ptr %930 to i64, !dbg !543
  %cusan_gepPtrInt1227 = ptrtoint ptr %950 to i64, !dbg !543
  %cusan_isLocalShifted1228 = lshr i64 %cusan_origPtrInt1226, 48, !dbg !543
  %cusan_isLocal1229 = and i64 %cusan_isLocalShifted1228, 1, !dbg !543
  %cusan_dynOff1230 = mul i64 %cusan_isLocal1229, 8, !dbg !543
  %cusan_dynOff1231 = add i64 %cusan_dynOff1230, 41, !dbg !543
  %cusan_tagPart1232 = lshr i64 %cusan_origPtrInt1226, %cusan_dynOff1231, !dbg !543
  %cusan_tag1233 = and i64 %cusan_tagPart1232, 63, !dbg !543
  %cusan_shiftBaseSize1234 = add i64 %cusan_tag1233, 3, !dbg !543
  %cusan_leastBits1235 = xor i64 %cusan_origPtrInt1226, %cusan_gepPtrInt1227, !dbg !543
  %cusan_isInvalid1236 = lshr i64 %cusan_leastBits1235, %cusan_shiftBaseSize1234, !dbg !543
  %cusan_isInvalidCmp1237 = icmp ugt i64 %cusan_isInvalid1236, 0, !dbg !543
  %cusan_isInvalidZExt1238 = zext i1 %cusan_isInvalidCmp1237 to i64, !dbg !543
  %cusan_isInvalidShifted1239 = shl i64 %cusan_isInvalidZExt1238, 63, !dbg !543
  %cusan_newGEPInt1240 = or i64 %cusan_gepPtrInt1227, %cusan_isInvalidShifted1239, !dbg !543
  %cusan_newGEP1241 = inttoptr i64 %cusan_newGEPInt1240 to ptr, !dbg !543
  %cusan_ptrInt4543 = ptrtoint ptr %cusan_newGEP1241 to i64, !dbg !543
  %cusan_isInvalidPtr4544 = icmp uge i64 %cusan_ptrInt4543, -9223372036854775808, !dbg !543
  %cusan_rawPtrInt4545 = and i64 %cusan_ptrInt4543, -1152640029630136321, !dbg !543
  %cusan_rawPtr4546 = inttoptr i64 %cusan_rawPtrInt4545 to ptr, !dbg !543
  %cusan_isLocalShifted4547 = lshr i64 %cusan_ptrInt4543, 48, !dbg !543
  %cusan_isLocal4548 = and i64 %cusan_isLocalShifted4547, 1, !dbg !543
  %cusan_dynOff4549 = mul i64 %cusan_isLocal4548, 8, !dbg !543
  %cusan_dynOff4550 = add i64 %cusan_dynOff4549, 41, !dbg !543
  %cusan_ptrEpoch4551 = lshr i64 %cusan_ptrInt4543, 54, !dbg !543
  %cusan_ptrEpochCast4552 = trunc i64 %cusan_ptrEpoch4551 to i8, !dbg !543
  %cusan_isEpochInvalid4553 = icmp ugt i8 %cusan_ptrEpochCast4552, %cusan_epochRem, !dbg !543
  %cusan_isLocali14554 = trunc i64 %cusan_isLocal4548 to i1, !dbg !543
  %cusan_isEpochInvalidOrPtr4555 = and i1 %cusan_isEpochInvalid4553, %cusan_isLocali14554, !dbg !543
  %cusan_tagPart4556 = lshr i64 %cusan_ptrInt4543, %cusan_dynOff4550, !dbg !543
  %cusan_tag4557 = and i64 %cusan_tagPart4556, 63, !dbg !543
  %cusan_alignMask4558 = shl i64 8, %cusan_tag4557, !dbg !543
  %cusan_alignMask4559 = sub i64 %cusan_alignMask4558, 1, !dbg !543
  %cusan_alignMask4560 = xor i64 %cusan_alignMask4559, -1, !dbg !543
  %cusan_alignedPtrInt4561 = and i64 %cusan_rawPtrInt4545, %cusan_alignMask4560, !dbg !543
  %cusan_alignedPtr4562 = inttoptr i64 %cusan_alignedPtrInt4561 to ptr, !dbg !543
  %cusan_exactSize4563 = load i64, ptr %cusan_alignedPtr4562, align 8, !dbg !543
  %cusan_bound4564 = add i64 %cusan_rawPtrInt4545, 4, !dbg !543
  %cusan_sizeBound4565 = add i64 %cusan_alignedPtrInt4561, %cusan_exactSize4563, !dbg !543
  %cusan_isInvalid4566 = icmp ugt i64 %cusan_bound4564, %cusan_sizeBound4565, !dbg !543
  %cusan_accessOff4567 = sub i64 %cusan_rawPtrInt4545, %cusan_alignedPtrInt4561, !dbg !543
  %cusan_isInvalidLeft4568 = icmp slt i64 %cusan_accessOff4567, 8, !dbg !543
  %cusan_isInvalid4569 = or i1 %cusan_isInvalid4566, %cusan_isInvalidLeft4568, !dbg !543
  %cusan_isInvalidFinal4570 = or i1 %cusan_isInvalid4569, %cusan_isInvalidPtr4544, !dbg !543
  %cusan_isInvalidOrEpoch4571 = or i1 %cusan_isInvalidFinal4570, %cusan_isEpochInvalidOrPtr4555, !dbg !543
  br i1 %cusan_isInvalidOrEpoch4571, label %cusan_warn4572, label %mem.cont4573, !dbg !543, !prof !19

mem.cont4573:                                     ; preds = %cusan_warn4572, %mem.cont4542
  %951 = load float, ptr %cusan_rawPtr4546, align 4, !dbg !543, !tbaa !77, !cusan_instrumented !14
  %952 = fadd contract float %945, %951, !dbg !544
  %953 = or disjoint i32 %932, 3, !dbg !545
  %954 = mul nsw i32 %953, %916, !dbg !541
  %955 = add nsw i32 %954, %927, !dbg !542
  %956 = sext i32 %955 to i64, !dbg !543
  %957 = getelementptr inbounds float, ptr %930, i64 %956, !dbg !543
  %cusan_origPtrInt1242 = ptrtoint ptr %930 to i64, !dbg !543
  %cusan_gepPtrInt1243 = ptrtoint ptr %957 to i64, !dbg !543
  %cusan_isLocalShifted1244 = lshr i64 %cusan_origPtrInt1242, 48, !dbg !543
  %cusan_isLocal1245 = and i64 %cusan_isLocalShifted1244, 1, !dbg !543
  %cusan_dynOff1246 = mul i64 %cusan_isLocal1245, 8, !dbg !543
  %cusan_dynOff1247 = add i64 %cusan_dynOff1246, 41, !dbg !543
  %cusan_tagPart1248 = lshr i64 %cusan_origPtrInt1242, %cusan_dynOff1247, !dbg !543
  %cusan_tag1249 = and i64 %cusan_tagPart1248, 63, !dbg !543
  %cusan_shiftBaseSize1250 = add i64 %cusan_tag1249, 3, !dbg !543
  %cusan_leastBits1251 = xor i64 %cusan_origPtrInt1242, %cusan_gepPtrInt1243, !dbg !543
  %cusan_isInvalid1252 = lshr i64 %cusan_leastBits1251, %cusan_shiftBaseSize1250, !dbg !543
  %cusan_isInvalidCmp1253 = icmp ugt i64 %cusan_isInvalid1252, 0, !dbg !543
  %cusan_isInvalidZExt1254 = zext i1 %cusan_isInvalidCmp1253 to i64, !dbg !543
  %cusan_isInvalidShifted1255 = shl i64 %cusan_isInvalidZExt1254, 63, !dbg !543
  %cusan_newGEPInt1256 = or i64 %cusan_gepPtrInt1243, %cusan_isInvalidShifted1255, !dbg !543
  %cusan_newGEP1257 = inttoptr i64 %cusan_newGEPInt1256 to ptr, !dbg !543
  %cusan_ptrInt4574 = ptrtoint ptr %cusan_newGEP1257 to i64, !dbg !543
  %cusan_isInvalidPtr4575 = icmp uge i64 %cusan_ptrInt4574, -9223372036854775808, !dbg !543
  %cusan_rawPtrInt4576 = and i64 %cusan_ptrInt4574, -1152640029630136321, !dbg !543
  %cusan_rawPtr4577 = inttoptr i64 %cusan_rawPtrInt4576 to ptr, !dbg !543
  %cusan_isLocalShifted4578 = lshr i64 %cusan_ptrInt4574, 48, !dbg !543
  %cusan_isLocal4579 = and i64 %cusan_isLocalShifted4578, 1, !dbg !543
  %cusan_dynOff4580 = mul i64 %cusan_isLocal4579, 8, !dbg !543
  %cusan_dynOff4581 = add i64 %cusan_dynOff4580, 41, !dbg !543
  %cusan_ptrEpoch4582 = lshr i64 %cusan_ptrInt4574, 54, !dbg !543
  %cusan_ptrEpochCast4583 = trunc i64 %cusan_ptrEpoch4582 to i8, !dbg !543
  %cusan_isEpochInvalid4584 = icmp ugt i8 %cusan_ptrEpochCast4583, %cusan_epochRem, !dbg !543
  %cusan_isLocali14585 = trunc i64 %cusan_isLocal4579 to i1, !dbg !543
  %cusan_isEpochInvalidOrPtr4586 = and i1 %cusan_isEpochInvalid4584, %cusan_isLocali14585, !dbg !543
  %cusan_tagPart4587 = lshr i64 %cusan_ptrInt4574, %cusan_dynOff4581, !dbg !543
  %cusan_tag4588 = and i64 %cusan_tagPart4587, 63, !dbg !543
  %cusan_alignMask4589 = shl i64 8, %cusan_tag4588, !dbg !543
  %cusan_alignMask4590 = sub i64 %cusan_alignMask4589, 1, !dbg !543
  %cusan_alignMask4591 = xor i64 %cusan_alignMask4590, -1, !dbg !543
  %cusan_alignedPtrInt4592 = and i64 %cusan_rawPtrInt4576, %cusan_alignMask4591, !dbg !543
  %cusan_alignedPtr4593 = inttoptr i64 %cusan_alignedPtrInt4592 to ptr, !dbg !543
  %cusan_exactSize4594 = load i64, ptr %cusan_alignedPtr4593, align 8, !dbg !543
  %cusan_bound4595 = add i64 %cusan_rawPtrInt4576, 4, !dbg !543
  %cusan_sizeBound4596 = add i64 %cusan_alignedPtrInt4592, %cusan_exactSize4594, !dbg !543
  %cusan_isInvalid4597 = icmp ugt i64 %cusan_bound4595, %cusan_sizeBound4596, !dbg !543
  %cusan_accessOff4598 = sub i64 %cusan_rawPtrInt4576, %cusan_alignedPtrInt4592, !dbg !543
  %cusan_isInvalidLeft4599 = icmp slt i64 %cusan_accessOff4598, 8, !dbg !543
  %cusan_isInvalid4600 = or i1 %cusan_isInvalid4597, %cusan_isInvalidLeft4599, !dbg !543
  %cusan_isInvalidFinal4601 = or i1 %cusan_isInvalid4600, %cusan_isInvalidPtr4575, !dbg !543
  %cusan_isInvalidOrEpoch4602 = or i1 %cusan_isInvalidFinal4601, %cusan_isEpochInvalidOrPtr4586, !dbg !543
  br i1 %cusan_isInvalidOrEpoch4602, label %cusan_warn4603, label %mem.cont4604, !dbg !543, !prof !19

mem.cont4604:                                     ; preds = %cusan_warn4603, %mem.cont4573
  %958 = load float, ptr %cusan_rawPtr4577, align 4, !dbg !543, !tbaa !77, !cusan_instrumented !14
  %959 = fadd contract float %952, %958, !dbg !544
  %960 = add nuw nsw i32 %932, 4, !dbg !545
  %961 = icmp eq i32 %960, %924, !dbg !540
  br i1 %961, label %.loopexit101.loopexit, label %.preheader100, !dbg !540, !llvm.loop !546

.loopexit101.loopexit:                            ; preds = %mem.cont4604
  br label %.loopexit101, !dbg !540

.loopexit101:                                     ; preds = %.loopexit101.loopexit, %mem.cont4480
  %962 = phi float [ poison, %mem.cont4480 ], [ %959, %.loopexit101.loopexit ]
  %963 = phi float [ 0.000000e+00, %mem.cont4480 ], [ %959, %.loopexit101.loopexit ]
  %964 = phi i32 [ 0, %mem.cont4480 ], [ %924, %.loopexit101.loopexit ]
  br i1 %925, label %.loopexit99, label %.preheader98.preheader, !dbg !540

.preheader98.preheader:                           ; preds = %.loopexit101
  br label %.preheader98, !dbg !540

.preheader98:                                     ; preds = %.preheader98.preheader, %mem.cont4635
  %965 = phi float [ %973, %mem.cont4635 ], [ %963, %.preheader98.preheader ]
  %966 = phi i32 [ %974, %mem.cont4635 ], [ %964, %.preheader98.preheader ]
  %967 = phi i32 [ %975, %mem.cont4635 ], [ 0, %.preheader98.preheader ]
  %968 = mul nsw i32 %966, %916, !dbg !541
  %969 = add nsw i32 %968, %927, !dbg !542
  %970 = sext i32 %969 to i64, !dbg !543
  %971 = getelementptr inbounds float, ptr %930, i64 %970, !dbg !543
  %cusan_origPtrInt1258 = ptrtoint ptr %930 to i64, !dbg !543
  %cusan_gepPtrInt1259 = ptrtoint ptr %971 to i64, !dbg !543
  %cusan_isLocalShifted1260 = lshr i64 %cusan_origPtrInt1258, 48, !dbg !543
  %cusan_isLocal1261 = and i64 %cusan_isLocalShifted1260, 1, !dbg !543
  %cusan_dynOff1262 = mul i64 %cusan_isLocal1261, 8, !dbg !543
  %cusan_dynOff1263 = add i64 %cusan_dynOff1262, 41, !dbg !543
  %cusan_tagPart1264 = lshr i64 %cusan_origPtrInt1258, %cusan_dynOff1263, !dbg !543
  %cusan_tag1265 = and i64 %cusan_tagPart1264, 63, !dbg !543
  %cusan_shiftBaseSize1266 = add i64 %cusan_tag1265, 3, !dbg !543
  %cusan_leastBits1267 = xor i64 %cusan_origPtrInt1258, %cusan_gepPtrInt1259, !dbg !543
  %cusan_isInvalid1268 = lshr i64 %cusan_leastBits1267, %cusan_shiftBaseSize1266, !dbg !543
  %cusan_isInvalidCmp1269 = icmp ugt i64 %cusan_isInvalid1268, 0, !dbg !543
  %cusan_isInvalidZExt1270 = zext i1 %cusan_isInvalidCmp1269 to i64, !dbg !543
  %cusan_isInvalidShifted1271 = shl i64 %cusan_isInvalidZExt1270, 63, !dbg !543
  %cusan_newGEPInt1272 = or i64 %cusan_gepPtrInt1259, %cusan_isInvalidShifted1271, !dbg !543
  %cusan_newGEP1273 = inttoptr i64 %cusan_newGEPInt1272 to ptr, !dbg !543
  %cusan_ptrInt4605 = ptrtoint ptr %cusan_newGEP1273 to i64, !dbg !543
  %cusan_isInvalidPtr4606 = icmp uge i64 %cusan_ptrInt4605, -9223372036854775808, !dbg !543
  %cusan_rawPtrInt4607 = and i64 %cusan_ptrInt4605, -1152640029630136321, !dbg !543
  %cusan_rawPtr4608 = inttoptr i64 %cusan_rawPtrInt4607 to ptr, !dbg !543
  %cusan_isLocalShifted4609 = lshr i64 %cusan_ptrInt4605, 48, !dbg !543
  %cusan_isLocal4610 = and i64 %cusan_isLocalShifted4609, 1, !dbg !543
  %cusan_dynOff4611 = mul i64 %cusan_isLocal4610, 8, !dbg !543
  %cusan_dynOff4612 = add i64 %cusan_dynOff4611, 41, !dbg !543
  %cusan_ptrEpoch4613 = lshr i64 %cusan_ptrInt4605, 54, !dbg !543
  %cusan_ptrEpochCast4614 = trunc i64 %cusan_ptrEpoch4613 to i8, !dbg !543
  %cusan_isEpochInvalid4615 = icmp ugt i8 %cusan_ptrEpochCast4614, %cusan_epochRem, !dbg !543
  %cusan_isLocali14616 = trunc i64 %cusan_isLocal4610 to i1, !dbg !543
  %cusan_isEpochInvalidOrPtr4617 = and i1 %cusan_isEpochInvalid4615, %cusan_isLocali14616, !dbg !543
  %cusan_tagPart4618 = lshr i64 %cusan_ptrInt4605, %cusan_dynOff4612, !dbg !543
  %cusan_tag4619 = and i64 %cusan_tagPart4618, 63, !dbg !543
  %cusan_alignMask4620 = shl i64 8, %cusan_tag4619, !dbg !543
  %cusan_alignMask4621 = sub i64 %cusan_alignMask4620, 1, !dbg !543
  %cusan_alignMask4622 = xor i64 %cusan_alignMask4621, -1, !dbg !543
  %cusan_alignedPtrInt4623 = and i64 %cusan_rawPtrInt4607, %cusan_alignMask4622, !dbg !543
  %cusan_alignedPtr4624 = inttoptr i64 %cusan_alignedPtrInt4623 to ptr, !dbg !543
  %cusan_exactSize4625 = load i64, ptr %cusan_alignedPtr4624, align 8, !dbg !543
  %cusan_bound4626 = add i64 %cusan_rawPtrInt4607, 4, !dbg !543
  %cusan_sizeBound4627 = add i64 %cusan_alignedPtrInt4623, %cusan_exactSize4625, !dbg !543
  %cusan_isInvalid4628 = icmp ugt i64 %cusan_bound4626, %cusan_sizeBound4627, !dbg !543
  %cusan_accessOff4629 = sub i64 %cusan_rawPtrInt4607, %cusan_alignedPtrInt4623, !dbg !543
  %cusan_isInvalidLeft4630 = icmp slt i64 %cusan_accessOff4629, 8, !dbg !543
  %cusan_isInvalid4631 = or i1 %cusan_isInvalid4628, %cusan_isInvalidLeft4630, !dbg !543
  %cusan_isInvalidFinal4632 = or i1 %cusan_isInvalid4631, %cusan_isInvalidPtr4606, !dbg !543
  %cusan_isInvalidOrEpoch4633 = or i1 %cusan_isInvalidFinal4632, %cusan_isEpochInvalidOrPtr4617, !dbg !543
  br i1 %cusan_isInvalidOrEpoch4633, label %cusan_warn4634, label %mem.cont4635, !dbg !543, !prof !19

mem.cont4635:                                     ; preds = %cusan_warn4634, %.preheader98
  %972 = load float, ptr %cusan_rawPtr4608, align 4, !dbg !543, !tbaa !77, !cusan_instrumented !14
  %973 = fadd contract float %965, %972, !dbg !544
  %974 = add nuw nsw i32 %966, 1, !dbg !545
  %975 = add nuw nsw i32 %967, 1, !dbg !540
  %976 = icmp eq i32 %975, %922, !dbg !540
  br i1 %976, label %.loopexit99.loopexit, label %.preheader98, !dbg !540, !llvm.loop !548

.loopexit99.loopexit:                             ; preds = %mem.cont4635
  br label %.loopexit99, !dbg !549

.loopexit99:                                      ; preds = %.loopexit99.loopexit, %.loopexit101, %926
  %977 = phi float [ 0.000000e+00, %926 ], [ %962, %.loopexit101 ], [ %973, %.loopexit99.loopexit ], !dbg !73
  %978 = zext nneg i32 %927 to i64, !dbg !549
  %979 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr), i64 0, i64 %978, !dbg !549
  %cusan_lowerV4636 = ptrtoint ptr %979 to i64, !dbg !550
  %980 = add i64 %cusan_lowerV4636, 4, !dbg !550
  %cusan_isInvalidRight4637 = icmp ugt i64 %980, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), i64 204), !dbg !550
  %cusan_accessOff4638 = sub i64 %cusan_lowerV4636, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), !dbg !550
  %cusan_isInvalidLeft4639 = icmp slt i64 %cusan_accessOff4638, 0, !dbg !550
  %cusan_isInvalid4640 = or i1 %cusan_isInvalidRight4637, %cusan_isInvalidLeft4639, !dbg !550
  br i1 %cusan_isInvalid4640, label %cusan_warn4641, label %mem.cont4642, !dbg !550, !prof !19

mem.cont4642:                                     ; preds = %cusan_warn4641, %.loopexit99
  store float %977, ptr %979, align 4, !dbg !550, !tbaa !77
  %981 = add nuw nsw i32 %927, 256, !dbg !551
  %982 = icmp slt i32 %981, %916, !dbg !537
  br i1 %982, label %926, label %.loopexit102.loopexit, !dbg !538, !llvm.loop !552

.loopexit102.loopexit:                            ; preds = %mem.cont4642
  br label %.loopexit102, !dbg !554

.loopexit102:                                     ; preds = %.loopexit102.loopexit, %mem.cont4468
  tail call void @llvm.nvvm.barrier0(), !dbg !554
  %983 = icmp eq i32 %14, 0, !dbg !555
  br i1 %983, label %984, label %1019, !dbg !555

984:                                              ; preds = %.loopexit102
  store float 0.000000e+00, ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE12in_final_sum to ptr), align 4, !dbg !556, !tbaa !77
  %985 = icmp sgt i32 %855, 0, !dbg !557
  br i1 %985, label %986, label %1091, !dbg !558

986:                                              ; preds = %984
  %987 = and i32 %855, 3, !dbg !558
  %988 = icmp ult i32 %855, 4, !dbg !558
  br i1 %988, label %.loopexit94, label %989, !dbg !558

989:                                              ; preds = %986
  %990 = and i32 %855, 2147483644, !dbg !558
  br label %991, !dbg !558

991:                                              ; preds = %mem.cont4670, %989
  %992 = phi i32 [ 0, %989 ], [ %1017, %mem.cont4670 ]
  %993 = phi float [ 0.000000e+00, %989 ], [ %1016, %mem.cont4670 ]
  %994 = zext nneg i32 %992 to i64, !dbg !559
  %995 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr), i64 0, i64 %994, !dbg !559
  %cusan_lowerV4643 = ptrtoint ptr %995 to i64, !dbg !559
  %996 = add i64 %cusan_lowerV4643, 4, !dbg !559
  %cusan_isInvalidRight4644 = icmp ugt i64 %996, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), i64 204), !dbg !559
  %cusan_accessOff4645 = sub i64 %cusan_lowerV4643, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), !dbg !559
  %cusan_isInvalidLeft4646 = icmp slt i64 %cusan_accessOff4645, 0, !dbg !559
  %cusan_isInvalid4647 = or i1 %cusan_isInvalidRight4644, %cusan_isInvalidLeft4646, !dbg !559
  br i1 %cusan_isInvalid4647, label %cusan_warn4648, label %mem.cont4649, !dbg !559, !prof !19

mem.cont4649:                                     ; preds = %cusan_warn4648, %991
  %997 = load float, ptr %995, align 4, !dbg !559, !tbaa !77
  %998 = fadd contract float %993, %997, !dbg !560
  %999 = or disjoint i32 %992, 1, !dbg !561
  %1000 = zext nneg i32 %999 to i64, !dbg !559
  %1001 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr), i64 0, i64 %1000, !dbg !559
  %cusan_lowerV4650 = ptrtoint ptr %1001 to i64, !dbg !559
  %1002 = add i64 %cusan_lowerV4650, 4, !dbg !559
  %cusan_isInvalidRight4651 = icmp ugt i64 %1002, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), i64 204), !dbg !559
  %cusan_accessOff4652 = sub i64 %cusan_lowerV4650, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), !dbg !559
  %cusan_isInvalidLeft4653 = icmp slt i64 %cusan_accessOff4652, 0, !dbg !559
  %cusan_isInvalid4654 = or i1 %cusan_isInvalidRight4651, %cusan_isInvalidLeft4653, !dbg !559
  br i1 %cusan_isInvalid4654, label %cusan_warn4655, label %mem.cont4656, !dbg !559, !prof !19

mem.cont4656:                                     ; preds = %cusan_warn4655, %mem.cont4649
  %1003 = load float, ptr %1001, align 4, !dbg !559, !tbaa !77
  %1004 = fadd contract float %998, %1003, !dbg !560
  %1005 = or disjoint i32 %992, 2, !dbg !561
  %1006 = zext nneg i32 %1005 to i64, !dbg !559
  %1007 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr), i64 0, i64 %1006, !dbg !559
  %cusan_lowerV4657 = ptrtoint ptr %1007 to i64, !dbg !559
  %1008 = add i64 %cusan_lowerV4657, 4, !dbg !559
  %cusan_isInvalidRight4658 = icmp ugt i64 %1008, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), i64 204), !dbg !559
  %cusan_accessOff4659 = sub i64 %cusan_lowerV4657, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), !dbg !559
  %cusan_isInvalidLeft4660 = icmp slt i64 %cusan_accessOff4659, 0, !dbg !559
  %cusan_isInvalid4661 = or i1 %cusan_isInvalidRight4658, %cusan_isInvalidLeft4660, !dbg !559
  br i1 %cusan_isInvalid4661, label %cusan_warn4662, label %mem.cont4663, !dbg !559, !prof !19

mem.cont4663:                                     ; preds = %cusan_warn4662, %mem.cont4656
  %1009 = load float, ptr %1007, align 4, !dbg !559, !tbaa !77
  %1010 = fadd contract float %1004, %1009, !dbg !560
  %1011 = or disjoint i32 %992, 3, !dbg !561
  %1012 = zext nneg i32 %1011 to i64, !dbg !559
  %1013 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr), i64 0, i64 %1012, !dbg !559
  %cusan_lowerV4664 = ptrtoint ptr %1013 to i64, !dbg !559
  %1014 = add i64 %cusan_lowerV4664, 4, !dbg !559
  %cusan_isInvalidRight4665 = icmp ugt i64 %1014, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), i64 204), !dbg !559
  %cusan_accessOff4666 = sub i64 %cusan_lowerV4664, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), !dbg !559
  %cusan_isInvalidLeft4667 = icmp slt i64 %cusan_accessOff4666, 0, !dbg !559
  %cusan_isInvalid4668 = or i1 %cusan_isInvalidRight4665, %cusan_isInvalidLeft4667, !dbg !559
  br i1 %cusan_isInvalid4668, label %cusan_warn4669, label %mem.cont4670, !dbg !559, !prof !19

mem.cont4670:                                     ; preds = %cusan_warn4669, %mem.cont4663
  %1015 = load float, ptr %1013, align 4, !dbg !559, !tbaa !77
  %1016 = fadd contract float %1010, %1015, !dbg !560
  %1017 = add nuw nsw i32 %992, 4, !dbg !561
  %1018 = icmp eq i32 %1017, %990, !dbg !558
  br i1 %1018, label %.loopexit94.loopexit, label %991, !dbg !558, !llvm.loop !562

1019:                                             ; preds = %.loopexit102
  %1020 = icmp eq i32 %14, 1, !dbg !564
  br i1 %1020, label %1021, label %1091, !dbg !564

1021:                                             ; preds = %1019
  store float 0.000000e+00, ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE16in_sqr_final_sum to ptr), align 4, !dbg !565, !tbaa !77
  %cusan_isInvalidRight4671 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 448) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft4672 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 448) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid4673 = or i1 %cusan_isInvalidRight4671, %cusan_isInvalidLeft4672
  br i1 %cusan_isInvalid4673, label %cusan_warn4674, label %mem.cont4675, !prof !19

mem.cont4675:                                     ; preds = %cusan_warn4674, %1021
  %1022 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 448), align 8, !tbaa !539
  %1023 = icmp sgt i32 %1022, 0, !dbg !566
  br i1 %1023, label %1024, label %1091, !dbg !567

1024:                                             ; preds = %mem.cont4675
  %1025 = and i32 %1022, 3, !dbg !567
  %1026 = icmp ult i32 %1022, 4, !dbg !567
  br i1 %1026, label %.loopexit97, label %1027, !dbg !567

1027:                                             ; preds = %1024
  %1028 = and i32 %1022, 2147483644, !dbg !567
  br label %1029, !dbg !567

1029:                                             ; preds = %mem.cont4703, %1027
  %1030 = phi i32 [ 0, %1027 ], [ %1055, %mem.cont4703 ]
  %1031 = phi float [ 0.000000e+00, %1027 ], [ %1054, %mem.cont4703 ]
  %1032 = zext nneg i32 %1030 to i64, !dbg !568
  %1033 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr), i64 0, i64 %1032, !dbg !568
  %cusan_lowerV4676 = ptrtoint ptr %1033 to i64, !dbg !568
  %1034 = add i64 %cusan_lowerV4676, 4, !dbg !568
  %cusan_isInvalidRight4677 = icmp ugt i64 %1034, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), i64 204), !dbg !568
  %cusan_accessOff4678 = sub i64 %cusan_lowerV4676, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), !dbg !568
  %cusan_isInvalidLeft4679 = icmp slt i64 %cusan_accessOff4678, 0, !dbg !568
  %cusan_isInvalid4680 = or i1 %cusan_isInvalidRight4677, %cusan_isInvalidLeft4679, !dbg !568
  br i1 %cusan_isInvalid4680, label %cusan_warn4681, label %mem.cont4682, !dbg !568, !prof !19

mem.cont4682:                                     ; preds = %cusan_warn4681, %1029
  %1035 = load float, ptr %1033, align 4, !dbg !568, !tbaa !77
  %1036 = fadd contract float %1031, %1035, !dbg !569
  %1037 = or disjoint i32 %1030, 1, !dbg !570
  %1038 = zext nneg i32 %1037 to i64, !dbg !568
  %1039 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr), i64 0, i64 %1038, !dbg !568
  %cusan_lowerV4683 = ptrtoint ptr %1039 to i64, !dbg !568
  %1040 = add i64 %cusan_lowerV4683, 4, !dbg !568
  %cusan_isInvalidRight4684 = icmp ugt i64 %1040, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), i64 204), !dbg !568
  %cusan_accessOff4685 = sub i64 %cusan_lowerV4683, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), !dbg !568
  %cusan_isInvalidLeft4686 = icmp slt i64 %cusan_accessOff4685, 0, !dbg !568
  %cusan_isInvalid4687 = or i1 %cusan_isInvalidRight4684, %cusan_isInvalidLeft4686, !dbg !568
  br i1 %cusan_isInvalid4687, label %cusan_warn4688, label %mem.cont4689, !dbg !568, !prof !19

mem.cont4689:                                     ; preds = %cusan_warn4688, %mem.cont4682
  %1041 = load float, ptr %1039, align 4, !dbg !568, !tbaa !77
  %1042 = fadd contract float %1036, %1041, !dbg !569
  %1043 = or disjoint i32 %1030, 2, !dbg !570
  %1044 = zext nneg i32 %1043 to i64, !dbg !568
  %1045 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr), i64 0, i64 %1044, !dbg !568
  %cusan_lowerV4690 = ptrtoint ptr %1045 to i64, !dbg !568
  %1046 = add i64 %cusan_lowerV4690, 4, !dbg !568
  %cusan_isInvalidRight4691 = icmp ugt i64 %1046, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), i64 204), !dbg !568
  %cusan_accessOff4692 = sub i64 %cusan_lowerV4690, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), !dbg !568
  %cusan_isInvalidLeft4693 = icmp slt i64 %cusan_accessOff4692, 0, !dbg !568
  %cusan_isInvalid4694 = or i1 %cusan_isInvalidRight4691, %cusan_isInvalidLeft4693, !dbg !568
  br i1 %cusan_isInvalid4694, label %cusan_warn4695, label %mem.cont4696, !dbg !568, !prof !19

mem.cont4696:                                     ; preds = %cusan_warn4695, %mem.cont4689
  %1047 = load float, ptr %1045, align 4, !dbg !568, !tbaa !77
  %1048 = fadd contract float %1042, %1047, !dbg !569
  %1049 = or disjoint i32 %1030, 3, !dbg !570
  %1050 = zext nneg i32 %1049 to i64, !dbg !568
  %1051 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr), i64 0, i64 %1050, !dbg !568
  %cusan_lowerV4697 = ptrtoint ptr %1051 to i64, !dbg !568
  %1052 = add i64 %cusan_lowerV4697, 4, !dbg !568
  %cusan_isInvalidRight4698 = icmp ugt i64 %1052, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), i64 204), !dbg !568
  %cusan_accessOff4699 = sub i64 %cusan_lowerV4697, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), !dbg !568
  %cusan_isInvalidLeft4700 = icmp slt i64 %cusan_accessOff4699, 0, !dbg !568
  %cusan_isInvalid4701 = or i1 %cusan_isInvalidRight4698, %cusan_isInvalidLeft4700, !dbg !568
  br i1 %cusan_isInvalid4701, label %cusan_warn4702, label %mem.cont4703, !dbg !568, !prof !19

mem.cont4703:                                     ; preds = %cusan_warn4702, %mem.cont4696
  %1053 = load float, ptr %1051, align 4, !dbg !568, !tbaa !77
  %1054 = fadd contract float %1048, %1053, !dbg !569
  %1055 = add nuw nsw i32 %1030, 4, !dbg !570
  %1056 = icmp eq i32 %1055, %1028, !dbg !567
  br i1 %1056, label %.loopexit97.loopexit, label %1029, !dbg !567, !llvm.loop !571

.loopexit94.loopexit:                             ; preds = %mem.cont4670
  %.lcssa231 = phi float [ %1016, %mem.cont4670 ], !dbg !560
  %1057 = and i32 %855, 2147483644, !dbg !558
  br label %.loopexit94, !dbg !558

.loopexit94:                                      ; preds = %.loopexit94.loopexit, %986
  %1058 = phi float [ poison, %986 ], [ %.lcssa231, %.loopexit94.loopexit ]
  %1059 = phi i32 [ 0, %986 ], [ %1057, %.loopexit94.loopexit ]
  %1060 = phi float [ 0.000000e+00, %986 ], [ %.lcssa231, %.loopexit94.loopexit ]
  %1061 = icmp eq i32 %987, 0, !dbg !558
  br i1 %1061, label %.loopexit93, label %.preheader92.preheader, !dbg !558

.preheader92.preheader:                           ; preds = %.loopexit94
  br label %.preheader92, !dbg !558

.preheader92:                                     ; preds = %.preheader92.preheader, %mem.cont4710
  %1062 = phi i32 [ %1070, %mem.cont4710 ], [ %1059, %.preheader92.preheader ]
  %1063 = phi float [ %1069, %mem.cont4710 ], [ %1060, %.preheader92.preheader ]
  %1064 = phi i32 [ %1071, %mem.cont4710 ], [ 0, %.preheader92.preheader ]
  %1065 = zext nneg i32 %1062 to i64, !dbg !559
  %1066 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr), i64 0, i64 %1065, !dbg !559
  %cusan_lowerV4704 = ptrtoint ptr %1066 to i64, !dbg !559
  %1067 = add i64 %cusan_lowerV4704, 4, !dbg !559
  %cusan_isInvalidRight4705 = icmp ugt i64 %1067, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), i64 204), !dbg !559
  %cusan_accessOff4706 = sub i64 %cusan_lowerV4704, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE14in_partial_sum to ptr) to i64), !dbg !559
  %cusan_isInvalidLeft4707 = icmp slt i64 %cusan_accessOff4706, 0, !dbg !559
  %cusan_isInvalid4708 = or i1 %cusan_isInvalidRight4705, %cusan_isInvalidLeft4707, !dbg !559
  br i1 %cusan_isInvalid4708, label %cusan_warn4709, label %mem.cont4710, !dbg !559, !prof !19

mem.cont4710:                                     ; preds = %cusan_warn4709, %.preheader92
  %1068 = load float, ptr %1066, align 4, !dbg !559, !tbaa !77
  %1069 = fadd contract float %1063, %1068, !dbg !560
  %1070 = add nuw nsw i32 %1062, 1, !dbg !561
  %1071 = add nuw nsw i32 %1064, 1, !dbg !558
  %1072 = icmp eq i32 %1071, %987, !dbg !558
  br i1 %1072, label %.loopexit93.loopexit, label %.preheader92, !dbg !558, !llvm.loop !573

.loopexit93.loopexit:                             ; preds = %mem.cont4710
  br label %.loopexit93, !dbg !574

.loopexit93:                                      ; preds = %.loopexit93.loopexit, %.loopexit94
  %1073 = phi float [ %1058, %.loopexit94 ], [ %1069, %.loopexit93.loopexit ], !dbg !560
  store float %1073, ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE12in_final_sum to ptr), align 4, !dbg !574, !tbaa !77
  br label %1091, !dbg !558

.loopexit97.loopexit:                             ; preds = %mem.cont4703
  %.lcssa232 = phi float [ %1054, %mem.cont4703 ], !dbg !569
  %1074 = and i32 %1022, 2147483644, !dbg !567
  br label %.loopexit97, !dbg !567

.loopexit97:                                      ; preds = %.loopexit97.loopexit, %1024
  %1075 = phi float [ poison, %1024 ], [ %.lcssa232, %.loopexit97.loopexit ]
  %1076 = phi i32 [ 0, %1024 ], [ %1074, %.loopexit97.loopexit ]
  %1077 = phi float [ 0.000000e+00, %1024 ], [ %.lcssa232, %.loopexit97.loopexit ]
  %1078 = icmp eq i32 %1025, 0, !dbg !567
  br i1 %1078, label %.loopexit96, label %.preheader95.preheader, !dbg !567

.preheader95.preheader:                           ; preds = %.loopexit97
  br label %.preheader95, !dbg !567

.preheader95:                                     ; preds = %.preheader95.preheader, %mem.cont4717
  %1079 = phi i32 [ %1087, %mem.cont4717 ], [ %1076, %.preheader95.preheader ]
  %1080 = phi float [ %1086, %mem.cont4717 ], [ %1077, %.preheader95.preheader ]
  %1081 = phi i32 [ %1088, %mem.cont4717 ], [ 0, %.preheader95.preheader ]
  %1082 = zext nneg i32 %1079 to i64, !dbg !568
  %1083 = getelementptr inbounds nuw [51 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr), i64 0, i64 %1082, !dbg !568
  %cusan_lowerV4711 = ptrtoint ptr %1083 to i64, !dbg !568
  %1084 = add i64 %cusan_lowerV4711, 4, !dbg !568
  %cusan_isInvalidRight4712 = icmp ugt i64 %1084, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), i64 204), !dbg !568
  %cusan_accessOff4713 = sub i64 %cusan_lowerV4711, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE18in_sqr_partial_sum to ptr) to i64), !dbg !568
  %cusan_isInvalidLeft4714 = icmp slt i64 %cusan_accessOff4713, 0, !dbg !568
  %cusan_isInvalid4715 = or i1 %cusan_isInvalidRight4712, %cusan_isInvalidLeft4714, !dbg !568
  br i1 %cusan_isInvalid4715, label %cusan_warn4716, label %mem.cont4717, !dbg !568, !prof !19

mem.cont4717:                                     ; preds = %cusan_warn4716, %.preheader95
  %1085 = load float, ptr %1083, align 4, !dbg !568, !tbaa !77
  %1086 = fadd contract float %1080, %1085, !dbg !569
  %1087 = add nuw nsw i32 %1079, 1, !dbg !570
  %1088 = add nuw nsw i32 %1081, 1, !dbg !567
  %1089 = icmp eq i32 %1088, %1025, !dbg !567
  br i1 %1089, label %.loopexit96.loopexit, label %.preheader95, !dbg !567, !llvm.loop !575

.loopexit96.loopexit:                             ; preds = %mem.cont4717
  br label %.loopexit96, !dbg !576

.loopexit96:                                      ; preds = %.loopexit96.loopexit, %.loopexit97
  %1090 = phi float [ %1075, %.loopexit97 ], [ %1086, %.loopexit96.loopexit ], !dbg !569
  store float %1090, ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE16in_sqr_final_sum to ptr), align 4, !dbg !576, !tbaa !77
  br label %1091, !dbg !567

1091:                                             ; preds = %.loopexit96, %.loopexit93, %mem.cont4675, %1019, %984
  tail call void @llvm.nvvm.barrier0(), !dbg !577
  br i1 %983, label %1092, label %1105, !dbg !578

1092:                                             ; preds = %1091
  %1093 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE12in_final_sum to ptr), align 4, !dbg !579, !tbaa !77
  %1094 = sitofp i32 %161 to float, !dbg !580
  %1095 = fdiv contract float %1093, %1094, !dbg !581
  %1096 = fmul contract float %1095, %1095, !dbg !582
  %1097 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE16in_sqr_final_sum to ptr), align 4, !dbg !583, !tbaa !77
  %1098 = fdiv contract float %1097, %1094, !dbg !584
  %1099 = fsub contract float %1098, %1096, !dbg !585
  %1100 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %1099) #6, !dbg !586
  %1101 = add nsw i32 %161, -1, !dbg !589
  %1102 = sitofp i32 %1101 to float, !dbg !590
  %1103 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %1102) #6, !dbg !591
  %1104 = fmul contract float %1100, %1103, !dbg !594
  store float %1104, ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE6denomT to ptr), align 4, !dbg !595, !tbaa !77
  br label %1105, !dbg !596

1105:                                             ; preds = %1092, %1091
  tail call void @llvm.nvvm.barrier0(), !dbg !597
  br i1 %488, label %1106, label %.loopexit91, !dbg !598

1106:                                             ; preds = %1105
  %1107 = getelementptr inbounds nuw i8, ptr %104, i64 120
  %cusan_lowerV4718 = ptrtoint ptr %1107 to i64
  %1108 = add i64 %cusan_lowerV4718, 8
  %cusan_isInvalidRight4719 = icmp ugt i64 %1108, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4720 = sub i64 %cusan_lowerV4718, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4721 = icmp slt i64 %cusan_accessOff4720, 0
  %cusan_isInvalid4722 = or i1 %cusan_isInvalidRight4719, %cusan_isInvalidLeft4721
  br i1 %cusan_isInvalid4722, label %cusan_warn4723, label %mem.cont4724, !prof !19

mem.cont4724:                                     ; preds = %cusan_warn4723, %1106
  %1109 = load ptr, ptr %1107, align 8, !tbaa !461
  %1110 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE6denomT to ptr), align 4, !tbaa !77
  br label %1111, !dbg !598

1111:                                             ; preds = %mem.cont4786, %mem.cont4724
  %1112 = phi i32 [ %14, %mem.cont4724 ], [ %1117, %mem.cont4786 ]
  %1113 = zext nneg i32 %1112 to i64, !dbg !599
  %1114 = getelementptr inbounds nuw float, ptr %1109, i64 %1113, !dbg !599
  %cusan_origPtrInt1274 = ptrtoint ptr %1109 to i64, !dbg !599
  %cusan_gepPtrInt1275 = ptrtoint ptr %1114 to i64, !dbg !599
  %cusan_isLocalShifted1276 = lshr i64 %cusan_origPtrInt1274, 48, !dbg !599
  %cusan_isLocal1277 = and i64 %cusan_isLocalShifted1276, 1, !dbg !599
  %cusan_dynOff1278 = mul i64 %cusan_isLocal1277, 8, !dbg !599
  %cusan_dynOff1279 = add i64 %cusan_dynOff1278, 41, !dbg !599
  %cusan_tagPart1280 = lshr i64 %cusan_origPtrInt1274, %cusan_dynOff1279, !dbg !599
  %cusan_tag1281 = and i64 %cusan_tagPart1280, 63, !dbg !599
  %cusan_shiftBaseSize1282 = add i64 %cusan_tag1281, 3, !dbg !599
  %cusan_leastBits1283 = xor i64 %cusan_origPtrInt1274, %cusan_gepPtrInt1275, !dbg !599
  %cusan_isInvalid1284 = lshr i64 %cusan_leastBits1283, %cusan_shiftBaseSize1282, !dbg !599
  %cusan_isInvalidCmp1285 = icmp ugt i64 %cusan_isInvalid1284, 0, !dbg !599
  %cusan_isInvalidZExt1286 = zext i1 %cusan_isInvalidCmp1285 to i64, !dbg !599
  %cusan_isInvalidShifted1287 = shl i64 %cusan_isInvalidZExt1286, 63, !dbg !599
  %cusan_newGEPInt1288 = or i64 %cusan_gepPtrInt1275, %cusan_isInvalidShifted1287, !dbg !599
  %cusan_newGEP1289 = inttoptr i64 %cusan_newGEPInt1288 to ptr, !dbg !599
  %cusan_ptrInt4725 = ptrtoint ptr %1114 to i64, !dbg !599
  %cusan_isInvalidPtr4726 = icmp uge i64 %cusan_ptrInt4725, -9223372036854775808, !dbg !599
  %cusan_rawPtrInt4727 = and i64 %cusan_ptrInt4725, -1152640029630136321, !dbg !599
  %cusan_rawPtr4728 = inttoptr i64 %cusan_rawPtrInt4727 to ptr, !dbg !599
  %cusan_isLocalShifted4729 = lshr i64 %cusan_ptrInt4725, 48, !dbg !599
  %cusan_isLocal4730 = and i64 %cusan_isLocalShifted4729, 1, !dbg !599
  %cusan_dynOff4731 = mul i64 %cusan_isLocal4730, 8, !dbg !599
  %cusan_dynOff4732 = add i64 %cusan_dynOff4731, 41, !dbg !599
  %cusan_ptrEpoch4733 = lshr i64 %cusan_ptrInt4725, 54, !dbg !599
  %cusan_ptrEpochCast4734 = trunc i64 %cusan_ptrEpoch4733 to i8, !dbg !599
  %cusan_isEpochInvalid4735 = icmp ugt i8 %cusan_ptrEpochCast4734, %cusan_epochRem, !dbg !599
  %cusan_isLocali14736 = trunc i64 %cusan_isLocal4730 to i1, !dbg !599
  %cusan_isEpochInvalidOrPtr4737 = and i1 %cusan_isEpochInvalid4735, %cusan_isLocali14736, !dbg !599
  %cusan_tagPart4738 = lshr i64 %cusan_ptrInt4725, %cusan_dynOff4732, !dbg !599
  %cusan_tag4739 = and i64 %cusan_tagPart4738, 63, !dbg !599
  %cusan_alignMask4740 = shl i64 8, %cusan_tag4739, !dbg !599
  %cusan_alignMask4741 = sub i64 %cusan_alignMask4740, 1, !dbg !599
  %cusan_alignMask4742 = xor i64 %cusan_alignMask4741, -1, !dbg !599
  %cusan_alignedPtrInt4743 = and i64 %cusan_rawPtrInt4727, %cusan_alignMask4742, !dbg !599
  %cusan_alignedPtr4744 = inttoptr i64 %cusan_alignedPtrInt4743 to ptr, !dbg !599
  %cusan_exactSize4745 = load i64, ptr %cusan_alignedPtr4744, align 8, !dbg !599
  %cusan_bound4746 = add i64 %cusan_rawPtrInt4727, 4, !dbg !599
  %cusan_sizeBound4747 = add i64 %cusan_alignedPtrInt4743, %cusan_exactSize4745, !dbg !599
  %cusan_isInvalid4748 = icmp ugt i64 %cusan_bound4746, %cusan_sizeBound4747, !dbg !599
  %cusan_accessOff4749 = sub i64 %cusan_rawPtrInt4727, %cusan_alignedPtrInt4743, !dbg !599
  %cusan_isInvalidLeft4750 = icmp slt i64 %cusan_accessOff4749, 8, !dbg !599
  %cusan_isInvalid4751 = or i1 %cusan_isInvalid4748, %cusan_isInvalidLeft4750, !dbg !599
  %cusan_isInvalidFinal4752 = or i1 %cusan_isInvalid4751, %cusan_isInvalidPtr4726, !dbg !599
  %cusan_isInvalidOrEpoch4753 = or i1 %cusan_isInvalidFinal4752, %cusan_isEpochInvalidOrPtr4737, !dbg !599
  br i1 %cusan_isInvalidOrEpoch4753, label %cusan_warn4754, label %mem.cont4755, !dbg !599, !prof !19

mem.cont4755:                                     ; preds = %cusan_warn4754, %1111
  %1115 = load float, ptr %cusan_rawPtr4728, align 4, !dbg !599, !tbaa !77, !cusan_instrumented !14
  %1116 = fmul contract float %1110, %1115, !dbg !600
  %cusan_ptrInt4756 = ptrtoint ptr %cusan_newGEP1289 to i64, !dbg !601
  %cusan_isInvalidPtr4757 = icmp uge i64 %cusan_ptrInt4756, -9223372036854775808, !dbg !601
  %cusan_rawPtrInt4758 = and i64 %cusan_ptrInt4756, -1152640029630136321, !dbg !601
  %cusan_rawPtr4759 = inttoptr i64 %cusan_rawPtrInt4758 to ptr, !dbg !601
  %cusan_isLocalShifted4760 = lshr i64 %cusan_ptrInt4756, 48, !dbg !601
  %cusan_isLocal4761 = and i64 %cusan_isLocalShifted4760, 1, !dbg !601
  %cusan_dynOff4762 = mul i64 %cusan_isLocal4761, 8, !dbg !601
  %cusan_dynOff4763 = add i64 %cusan_dynOff4762, 41, !dbg !601
  %cusan_ptrEpoch4764 = lshr i64 %cusan_ptrInt4756, 54, !dbg !601
  %cusan_ptrEpochCast4765 = trunc i64 %cusan_ptrEpoch4764 to i8, !dbg !601
  %cusan_isEpochInvalid4766 = icmp ugt i8 %cusan_ptrEpochCast4765, %cusan_epochRem, !dbg !601
  %cusan_isLocali14767 = trunc i64 %cusan_isLocal4761 to i1, !dbg !601
  %cusan_isEpochInvalidOrPtr4768 = and i1 %cusan_isEpochInvalid4766, %cusan_isLocali14767, !dbg !601
  %cusan_tagPart4769 = lshr i64 %cusan_ptrInt4756, %cusan_dynOff4763, !dbg !601
  %cusan_tag4770 = and i64 %cusan_tagPart4769, 63, !dbg !601
  %cusan_alignMask4771 = shl i64 8, %cusan_tag4770, !dbg !601
  %cusan_alignMask4772 = sub i64 %cusan_alignMask4771, 1, !dbg !601
  %cusan_alignMask4773 = xor i64 %cusan_alignMask4772, -1, !dbg !601
  %cusan_alignedPtrInt4774 = and i64 %cusan_rawPtrInt4758, %cusan_alignMask4773, !dbg !601
  %cusan_alignedPtr4775 = inttoptr i64 %cusan_alignedPtrInt4774 to ptr, !dbg !601
  %cusan_exactSize4776 = load i64, ptr %cusan_alignedPtr4775, align 8, !dbg !601
  %cusan_bound4777 = add i64 %cusan_rawPtrInt4758, 4, !dbg !601
  %cusan_sizeBound4778 = add i64 %cusan_alignedPtrInt4774, %cusan_exactSize4776, !dbg !601
  %cusan_isInvalid4779 = icmp ugt i64 %cusan_bound4777, %cusan_sizeBound4778, !dbg !601
  %cusan_accessOff4780 = sub i64 %cusan_rawPtrInt4758, %cusan_alignedPtrInt4774, !dbg !601
  %cusan_isInvalidLeft4781 = icmp slt i64 %cusan_accessOff4780, 8, !dbg !601
  %cusan_isInvalid4782 = or i1 %cusan_isInvalid4779, %cusan_isInvalidLeft4781, !dbg !601
  %cusan_isInvalidFinal4783 = or i1 %cusan_isInvalid4782, %cusan_isInvalidPtr4757, !dbg !601
  %cusan_isInvalidOrEpoch4784 = or i1 %cusan_isInvalidFinal4783, %cusan_isEpochInvalidOrPtr4768, !dbg !601
  br i1 %cusan_isInvalidOrEpoch4784, label %cusan_warn4785, label %mem.cont4786, !dbg !601, !prof !19

mem.cont4786:                                     ; preds = %cusan_warn4785, %mem.cont4755
  store float %1116, ptr %cusan_rawPtr4759, align 4, !dbg !601, !tbaa !77, !cusan_instrumented !14
  %1117 = add nuw nsw i32 %1112, 256, !dbg !602
  %1118 = icmp slt i32 %1117, %487, !dbg !603
  br i1 %1118, label %1111, label %.loopexit91.loopexit, !dbg !598, !llvm.loop !604

.loopexit91.loopexit:                             ; preds = %mem.cont4786
  br label %.loopexit91, !dbg !606

.loopexit91:                                      ; preds = %.loopexit91.loopexit, %1105
  tail call void @llvm.nvvm.barrier0(), !dbg !606
  br i1 %189, label %1119, label %.loopexit90, !dbg !607

1119:                                             ; preds = %.loopexit91
  %1120 = getelementptr inbounds nuw i8, ptr %104, i64 56
  %cusan_lowerV4787 = ptrtoint ptr %1120 to i64
  %1121 = add i64 %cusan_lowerV4787, 8
  %cusan_isInvalidRight4788 = icmp ugt i64 %1121, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4789 = sub i64 %cusan_lowerV4787, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4790 = icmp slt i64 %cusan_accessOff4789, 0
  %cusan_isInvalid4791 = or i1 %cusan_isInvalidRight4788, %cusan_isInvalidLeft4790
  br i1 %cusan_isInvalid4791, label %cusan_warn4792, label %mem.cont4793, !prof !19

mem.cont4793:                                     ; preds = %cusan_warn4792, %1119
  %1122 = load ptr, ptr %1120, align 8, !tbaa !144
  %1123 = getelementptr inbounds nuw i8, ptr %104, i64 104
  %cusan_lowerV4794 = ptrtoint ptr %1123 to i64
  %1124 = add i64 %cusan_lowerV4794, 8
  %cusan_isInvalidRight4795 = icmp ugt i64 %1124, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4796 = sub i64 %cusan_lowerV4794, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4797 = icmp slt i64 %cusan_accessOff4796, 0
  %cusan_isInvalid4798 = or i1 %cusan_isInvalidRight4795, %cusan_isInvalidLeft4797
  br i1 %cusan_isInvalid4798, label %cusan_warn4799, label %mem.cont4800, !prof !19

mem.cont4800:                                     ; preds = %cusan_warn4799, %mem.cont4793
  %1125 = load ptr, ptr %1123, align 8, !tbaa !315
  %1126 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE12in_final_sum to ptr), align 4, !tbaa !77
  %1127 = sitofp i32 %161 to float
  br label %1128, !dbg !607

1128:                                             ; preds = %mem.cont4893, %mem.cont4800
  %1129 = phi i32 [ %14, %mem.cont4800 ], [ %1138, %mem.cont4893 ]
  %1130 = zext nneg i32 %1129 to i64, !dbg !608
  %1131 = getelementptr inbounds nuw float, ptr %1122, i64 %1130, !dbg !608
  %cusan_origPtrInt1290 = ptrtoint ptr %1122 to i64, !dbg !608
  %cusan_gepPtrInt1291 = ptrtoint ptr %1131 to i64, !dbg !608
  %cusan_isLocalShifted1292 = lshr i64 %cusan_origPtrInt1290, 48, !dbg !608
  %cusan_isLocal1293 = and i64 %cusan_isLocalShifted1292, 1, !dbg !608
  %cusan_dynOff1294 = mul i64 %cusan_isLocal1293, 8, !dbg !608
  %cusan_dynOff1295 = add i64 %cusan_dynOff1294, 41, !dbg !608
  %cusan_tagPart1296 = lshr i64 %cusan_origPtrInt1290, %cusan_dynOff1295, !dbg !608
  %cusan_tag1297 = and i64 %cusan_tagPart1296, 63, !dbg !608
  %cusan_shiftBaseSize1298 = add i64 %cusan_tag1297, 3, !dbg !608
  %cusan_leastBits1299 = xor i64 %cusan_origPtrInt1290, %cusan_gepPtrInt1291, !dbg !608
  %cusan_isInvalid1300 = lshr i64 %cusan_leastBits1299, %cusan_shiftBaseSize1298, !dbg !608
  %cusan_isInvalidCmp1301 = icmp ugt i64 %cusan_isInvalid1300, 0, !dbg !608
  %cusan_isInvalidZExt1302 = zext i1 %cusan_isInvalidCmp1301 to i64, !dbg !608
  %cusan_isInvalidShifted1303 = shl i64 %cusan_isInvalidZExt1302, 63, !dbg !608
  %cusan_newGEPInt1304 = or i64 %cusan_gepPtrInt1291, %cusan_isInvalidShifted1303, !dbg !608
  %cusan_newGEP1305 = inttoptr i64 %cusan_newGEPInt1304 to ptr, !dbg !608
  %cusan_ptrInt4801 = ptrtoint ptr %1131 to i64, !dbg !608
  %cusan_isInvalidPtr4802 = icmp uge i64 %cusan_ptrInt4801, -9223372036854775808, !dbg !608
  %cusan_rawPtrInt4803 = and i64 %cusan_ptrInt4801, -1152640029630136321, !dbg !608
  %cusan_rawPtr4804 = inttoptr i64 %cusan_rawPtrInt4803 to ptr, !dbg !608
  %cusan_isLocalShifted4805 = lshr i64 %cusan_ptrInt4801, 48, !dbg !608
  %cusan_isLocal4806 = and i64 %cusan_isLocalShifted4805, 1, !dbg !608
  %cusan_dynOff4807 = mul i64 %cusan_isLocal4806, 8, !dbg !608
  %cusan_dynOff4808 = add i64 %cusan_dynOff4807, 41, !dbg !608
  %cusan_ptrEpoch4809 = lshr i64 %cusan_ptrInt4801, 54, !dbg !608
  %cusan_ptrEpochCast4810 = trunc i64 %cusan_ptrEpoch4809 to i8, !dbg !608
  %cusan_isEpochInvalid4811 = icmp ugt i8 %cusan_ptrEpochCast4810, %cusan_epochRem, !dbg !608
  %cusan_isLocali14812 = trunc i64 %cusan_isLocal4806 to i1, !dbg !608
  %cusan_isEpochInvalidOrPtr4813 = and i1 %cusan_isEpochInvalid4811, %cusan_isLocali14812, !dbg !608
  %cusan_tagPart4814 = lshr i64 %cusan_ptrInt4801, %cusan_dynOff4808, !dbg !608
  %cusan_tag4815 = and i64 %cusan_tagPart4814, 63, !dbg !608
  %cusan_alignMask4816 = shl i64 8, %cusan_tag4815, !dbg !608
  %cusan_alignMask4817 = sub i64 %cusan_alignMask4816, 1, !dbg !608
  %cusan_alignMask4818 = xor i64 %cusan_alignMask4817, -1, !dbg !608
  %cusan_alignedPtrInt4819 = and i64 %cusan_rawPtrInt4803, %cusan_alignMask4818, !dbg !608
  %cusan_alignedPtr4820 = inttoptr i64 %cusan_alignedPtrInt4819 to ptr, !dbg !608
  %cusan_exactSize4821 = load i64, ptr %cusan_alignedPtr4820, align 8, !dbg !608
  %cusan_bound4822 = add i64 %cusan_rawPtrInt4803, 4, !dbg !608
  %cusan_sizeBound4823 = add i64 %cusan_alignedPtrInt4819, %cusan_exactSize4821, !dbg !608
  %cusan_isInvalid4824 = icmp ugt i64 %cusan_bound4822, %cusan_sizeBound4823, !dbg !608
  %cusan_accessOff4825 = sub i64 %cusan_rawPtrInt4803, %cusan_alignedPtrInt4819, !dbg !608
  %cusan_isInvalidLeft4826 = icmp slt i64 %cusan_accessOff4825, 8, !dbg !608
  %cusan_isInvalid4827 = or i1 %cusan_isInvalid4824, %cusan_isInvalidLeft4826, !dbg !608
  %cusan_isInvalidFinal4828 = or i1 %cusan_isInvalid4827, %cusan_isInvalidPtr4802, !dbg !608
  %cusan_isInvalidOrEpoch4829 = or i1 %cusan_isInvalidFinal4828, %cusan_isEpochInvalidOrPtr4813, !dbg !608
  br i1 %cusan_isInvalidOrEpoch4829, label %cusan_warn4830, label %mem.cont4831, !dbg !608, !prof !19

mem.cont4831:                                     ; preds = %cusan_warn4830, %1128
  %1132 = load float, ptr %cusan_rawPtr4804, align 4, !dbg !608, !tbaa !77, !cusan_instrumented !14
  %1133 = getelementptr inbounds nuw float, ptr %1125, i64 %1130, !dbg !609
  %cusan_origPtrInt1306 = ptrtoint ptr %1125 to i64, !dbg !609
  %cusan_gepPtrInt1307 = ptrtoint ptr %1133 to i64, !dbg !609
  %cusan_isLocalShifted1308 = lshr i64 %cusan_origPtrInt1306, 48, !dbg !609
  %cusan_isLocal1309 = and i64 %cusan_isLocalShifted1308, 1, !dbg !609
  %cusan_dynOff1310 = mul i64 %cusan_isLocal1309, 8, !dbg !609
  %cusan_dynOff1311 = add i64 %cusan_dynOff1310, 41, !dbg !609
  %cusan_tagPart1312 = lshr i64 %cusan_origPtrInt1306, %cusan_dynOff1311, !dbg !609
  %cusan_tag1313 = and i64 %cusan_tagPart1312, 63, !dbg !609
  %cusan_shiftBaseSize1314 = add i64 %cusan_tag1313, 3, !dbg !609
  %cusan_leastBits1315 = xor i64 %cusan_origPtrInt1306, %cusan_gepPtrInt1307, !dbg !609
  %cusan_isInvalid1316 = lshr i64 %cusan_leastBits1315, %cusan_shiftBaseSize1314, !dbg !609
  %cusan_isInvalidCmp1317 = icmp ugt i64 %cusan_isInvalid1316, 0, !dbg !609
  %cusan_isInvalidZExt1318 = zext i1 %cusan_isInvalidCmp1317 to i64, !dbg !609
  %cusan_isInvalidShifted1319 = shl i64 %cusan_isInvalidZExt1318, 63, !dbg !609
  %cusan_newGEPInt1320 = or i64 %cusan_gepPtrInt1307, %cusan_isInvalidShifted1319, !dbg !609
  %cusan_newGEP1321 = inttoptr i64 %cusan_newGEPInt1320 to ptr, !dbg !609
  %cusan_ptrInt4832 = ptrtoint ptr %cusan_newGEP1321 to i64, !dbg !609
  %cusan_isInvalidPtr4833 = icmp uge i64 %cusan_ptrInt4832, -9223372036854775808, !dbg !609
  %cusan_rawPtrInt4834 = and i64 %cusan_ptrInt4832, -1152640029630136321, !dbg !609
  %cusan_rawPtr4835 = inttoptr i64 %cusan_rawPtrInt4834 to ptr, !dbg !609
  %cusan_isLocalShifted4836 = lshr i64 %cusan_ptrInt4832, 48, !dbg !609
  %cusan_isLocal4837 = and i64 %cusan_isLocalShifted4836, 1, !dbg !609
  %cusan_dynOff4838 = mul i64 %cusan_isLocal4837, 8, !dbg !609
  %cusan_dynOff4839 = add i64 %cusan_dynOff4838, 41, !dbg !609
  %cusan_ptrEpoch4840 = lshr i64 %cusan_ptrInt4832, 54, !dbg !609
  %cusan_ptrEpochCast4841 = trunc i64 %cusan_ptrEpoch4840 to i8, !dbg !609
  %cusan_isEpochInvalid4842 = icmp ugt i8 %cusan_ptrEpochCast4841, %cusan_epochRem, !dbg !609
  %cusan_isLocali14843 = trunc i64 %cusan_isLocal4837 to i1, !dbg !609
  %cusan_isEpochInvalidOrPtr4844 = and i1 %cusan_isEpochInvalid4842, %cusan_isLocali14843, !dbg !609
  %cusan_tagPart4845 = lshr i64 %cusan_ptrInt4832, %cusan_dynOff4839, !dbg !609
  %cusan_tag4846 = and i64 %cusan_tagPart4845, 63, !dbg !609
  %cusan_alignMask4847 = shl i64 8, %cusan_tag4846, !dbg !609
  %cusan_alignMask4848 = sub i64 %cusan_alignMask4847, 1, !dbg !609
  %cusan_alignMask4849 = xor i64 %cusan_alignMask4848, -1, !dbg !609
  %cusan_alignedPtrInt4850 = and i64 %cusan_rawPtrInt4834, %cusan_alignMask4849, !dbg !609
  %cusan_alignedPtr4851 = inttoptr i64 %cusan_alignedPtrInt4850 to ptr, !dbg !609
  %cusan_exactSize4852 = load i64, ptr %cusan_alignedPtr4851, align 8, !dbg !609
  %cusan_bound4853 = add i64 %cusan_rawPtrInt4834, 4, !dbg !609
  %cusan_sizeBound4854 = add i64 %cusan_alignedPtrInt4850, %cusan_exactSize4852, !dbg !609
  %cusan_isInvalid4855 = icmp ugt i64 %cusan_bound4853, %cusan_sizeBound4854, !dbg !609
  %cusan_accessOff4856 = sub i64 %cusan_rawPtrInt4834, %cusan_alignedPtrInt4850, !dbg !609
  %cusan_isInvalidLeft4857 = icmp slt i64 %cusan_accessOff4856, 8, !dbg !609
  %cusan_isInvalid4858 = or i1 %cusan_isInvalid4855, %cusan_isInvalidLeft4857, !dbg !609
  %cusan_isInvalidFinal4859 = or i1 %cusan_isInvalid4858, %cusan_isInvalidPtr4833, !dbg !609
  %cusan_isInvalidOrEpoch4860 = or i1 %cusan_isInvalidFinal4859, %cusan_isEpochInvalidOrPtr4844, !dbg !609
  br i1 %cusan_isInvalidOrEpoch4860, label %cusan_warn4861, label %mem.cont4862, !dbg !609, !prof !19

mem.cont4862:                                     ; preds = %cusan_warn4861, %mem.cont4831
  %1134 = load float, ptr %cusan_rawPtr4835, align 4, !dbg !609, !tbaa !77, !cusan_instrumented !14
  %1135 = fmul contract float %1126, %1134, !dbg !610
  %1136 = fdiv contract float %1135, %1127, !dbg !611
  %1137 = fsub contract float %1132, %1136, !dbg !612
  %cusan_ptrInt4863 = ptrtoint ptr %cusan_newGEP1305 to i64, !dbg !613
  %cusan_isInvalidPtr4864 = icmp uge i64 %cusan_ptrInt4863, -9223372036854775808, !dbg !613
  %cusan_rawPtrInt4865 = and i64 %cusan_ptrInt4863, -1152640029630136321, !dbg !613
  %cusan_rawPtr4866 = inttoptr i64 %cusan_rawPtrInt4865 to ptr, !dbg !613
  %cusan_isLocalShifted4867 = lshr i64 %cusan_ptrInt4863, 48, !dbg !613
  %cusan_isLocal4868 = and i64 %cusan_isLocalShifted4867, 1, !dbg !613
  %cusan_dynOff4869 = mul i64 %cusan_isLocal4868, 8, !dbg !613
  %cusan_dynOff4870 = add i64 %cusan_dynOff4869, 41, !dbg !613
  %cusan_ptrEpoch4871 = lshr i64 %cusan_ptrInt4863, 54, !dbg !613
  %cusan_ptrEpochCast4872 = trunc i64 %cusan_ptrEpoch4871 to i8, !dbg !613
  %cusan_isEpochInvalid4873 = icmp ugt i8 %cusan_ptrEpochCast4872, %cusan_epochRem, !dbg !613
  %cusan_isLocali14874 = trunc i64 %cusan_isLocal4868 to i1, !dbg !613
  %cusan_isEpochInvalidOrPtr4875 = and i1 %cusan_isEpochInvalid4873, %cusan_isLocali14874, !dbg !613
  %cusan_tagPart4876 = lshr i64 %cusan_ptrInt4863, %cusan_dynOff4870, !dbg !613
  %cusan_tag4877 = and i64 %cusan_tagPart4876, 63, !dbg !613
  %cusan_alignMask4878 = shl i64 8, %cusan_tag4877, !dbg !613
  %cusan_alignMask4879 = sub i64 %cusan_alignMask4878, 1, !dbg !613
  %cusan_alignMask4880 = xor i64 %cusan_alignMask4879, -1, !dbg !613
  %cusan_alignedPtrInt4881 = and i64 %cusan_rawPtrInt4865, %cusan_alignMask4880, !dbg !613
  %cusan_alignedPtr4882 = inttoptr i64 %cusan_alignedPtrInt4881 to ptr, !dbg !613
  %cusan_exactSize4883 = load i64, ptr %cusan_alignedPtr4882, align 8, !dbg !613
  %cusan_bound4884 = add i64 %cusan_rawPtrInt4865, 4, !dbg !613
  %cusan_sizeBound4885 = add i64 %cusan_alignedPtrInt4881, %cusan_exactSize4883, !dbg !613
  %cusan_isInvalid4886 = icmp ugt i64 %cusan_bound4884, %cusan_sizeBound4885, !dbg !613
  %cusan_accessOff4887 = sub i64 %cusan_rawPtrInt4865, %cusan_alignedPtrInt4881, !dbg !613
  %cusan_isInvalidLeft4888 = icmp slt i64 %cusan_accessOff4887, 8, !dbg !613
  %cusan_isInvalid4889 = or i1 %cusan_isInvalid4886, %cusan_isInvalidLeft4888, !dbg !613
  %cusan_isInvalidFinal4890 = or i1 %cusan_isInvalid4889, %cusan_isInvalidPtr4864, !dbg !613
  %cusan_isInvalidOrEpoch4891 = or i1 %cusan_isInvalidFinal4890, %cusan_isEpochInvalidOrPtr4875, !dbg !613
  br i1 %cusan_isInvalidOrEpoch4891, label %cusan_warn4892, label %mem.cont4893, !dbg !613, !prof !19

mem.cont4893:                                     ; preds = %cusan_warn4892, %mem.cont4862
  store float %1137, ptr %cusan_rawPtr4866, align 4, !dbg !613, !tbaa !77, !cusan_instrumented !14
  %1138 = add nuw nsw i32 %1129, 256, !dbg !614
  %1139 = icmp slt i32 %1138, %188, !dbg !615
  br i1 %1139, label %1128, label %.loopexit90.loopexit, !dbg !607, !llvm.loop !616

.loopexit90.loopexit:                             ; preds = %mem.cont4893
  br label %.loopexit90, !dbg !618

.loopexit90:                                      ; preds = %.loopexit90.loopexit, %.loopexit91
  tail call void @llvm.nvvm.barrier0(), !dbg !618
  br i1 %488, label %1140, label %.loopexit89, !dbg !619

1140:                                             ; preds = %.loopexit90
  %1141 = getelementptr inbounds nuw i8, ptr %104, i64 56
  %cusan_lowerV4894 = ptrtoint ptr %1141 to i64
  %1142 = add i64 %cusan_lowerV4894, 8
  %cusan_isInvalidRight4895 = icmp ugt i64 %1142, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4896 = sub i64 %cusan_lowerV4894, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4897 = icmp slt i64 %cusan_accessOff4896, 0
  %cusan_isInvalid4898 = or i1 %cusan_isInvalidRight4895, %cusan_isInvalidLeft4897
  br i1 %cusan_isInvalid4898, label %cusan_warn4899, label %mem.cont4900, !prof !19

mem.cont4900:                                     ; preds = %cusan_warn4899, %1140
  %1143 = load ptr, ptr %1141, align 8, !tbaa !144
  %1144 = getelementptr inbounds nuw i8, ptr %104, i64 120
  %cusan_lowerV4901 = ptrtoint ptr %1144 to i64
  %1145 = add i64 %cusan_lowerV4901, 8
  %cusan_isInvalidRight4902 = icmp ugt i64 %1145, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff4903 = sub i64 %cusan_lowerV4901, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft4904 = icmp slt i64 %cusan_accessOff4903, 0
  %cusan_isInvalid4905 = or i1 %cusan_isInvalidRight4902, %cusan_isInvalidLeft4904
  br i1 %cusan_isInvalid4905, label %cusan_warn4906, label %mem.cont4907, !prof !19

mem.cont4907:                                     ; preds = %cusan_warn4906, %mem.cont4900
  %1146 = load ptr, ptr %1144, align 8, !tbaa !461
  br label %1147, !dbg !619

1147:                                             ; preds = %mem.cont5000, %mem.cont4907
  %1148 = phi i32 [ %14, %mem.cont4907 ], [ %1155, %mem.cont5000 ]
  %1149 = zext nneg i32 %1148 to i64, !dbg !620
  %1150 = getelementptr inbounds nuw float, ptr %1143, i64 %1149, !dbg !620
  %cusan_origPtrInt1322 = ptrtoint ptr %1143 to i64, !dbg !620
  %cusan_gepPtrInt1323 = ptrtoint ptr %1150 to i64, !dbg !620
  %cusan_isLocalShifted1324 = lshr i64 %cusan_origPtrInt1322, 48, !dbg !620
  %cusan_isLocal1325 = and i64 %cusan_isLocalShifted1324, 1, !dbg !620
  %cusan_dynOff1326 = mul i64 %cusan_isLocal1325, 8, !dbg !620
  %cusan_dynOff1327 = add i64 %cusan_dynOff1326, 41, !dbg !620
  %cusan_tagPart1328 = lshr i64 %cusan_origPtrInt1322, %cusan_dynOff1327, !dbg !620
  %cusan_tag1329 = and i64 %cusan_tagPart1328, 63, !dbg !620
  %cusan_shiftBaseSize1330 = add i64 %cusan_tag1329, 3, !dbg !620
  %cusan_leastBits1331 = xor i64 %cusan_origPtrInt1322, %cusan_gepPtrInt1323, !dbg !620
  %cusan_isInvalid1332 = lshr i64 %cusan_leastBits1331, %cusan_shiftBaseSize1330, !dbg !620
  %cusan_isInvalidCmp1333 = icmp ugt i64 %cusan_isInvalid1332, 0, !dbg !620
  %cusan_isInvalidZExt1334 = zext i1 %cusan_isInvalidCmp1333 to i64, !dbg !620
  %cusan_isInvalidShifted1335 = shl i64 %cusan_isInvalidZExt1334, 63, !dbg !620
  %cusan_newGEPInt1336 = or i64 %cusan_gepPtrInt1323, %cusan_isInvalidShifted1335, !dbg !620
  %cusan_newGEP1337 = inttoptr i64 %cusan_newGEPInt1336 to ptr, !dbg !620
  %cusan_ptrInt4908 = ptrtoint ptr %cusan_newGEP1337 to i64, !dbg !620
  %cusan_isInvalidPtr4909 = icmp uge i64 %cusan_ptrInt4908, -9223372036854775808, !dbg !620
  %cusan_rawPtrInt4910 = and i64 %cusan_ptrInt4908, -1152640029630136321, !dbg !620
  %cusan_rawPtr4911 = inttoptr i64 %cusan_rawPtrInt4910 to ptr, !dbg !620
  %cusan_isLocalShifted4912 = lshr i64 %cusan_ptrInt4908, 48, !dbg !620
  %cusan_isLocal4913 = and i64 %cusan_isLocalShifted4912, 1, !dbg !620
  %cusan_dynOff4914 = mul i64 %cusan_isLocal4913, 8, !dbg !620
  %cusan_dynOff4915 = add i64 %cusan_dynOff4914, 41, !dbg !620
  %cusan_ptrEpoch4916 = lshr i64 %cusan_ptrInt4908, 54, !dbg !620
  %cusan_ptrEpochCast4917 = trunc i64 %cusan_ptrEpoch4916 to i8, !dbg !620
  %cusan_isEpochInvalid4918 = icmp ugt i8 %cusan_ptrEpochCast4917, %cusan_epochRem, !dbg !620
  %cusan_isLocali14919 = trunc i64 %cusan_isLocal4913 to i1, !dbg !620
  %cusan_isEpochInvalidOrPtr4920 = and i1 %cusan_isEpochInvalid4918, %cusan_isLocali14919, !dbg !620
  %cusan_tagPart4921 = lshr i64 %cusan_ptrInt4908, %cusan_dynOff4915, !dbg !620
  %cusan_tag4922 = and i64 %cusan_tagPart4921, 63, !dbg !620
  %cusan_alignMask4923 = shl i64 8, %cusan_tag4922, !dbg !620
  %cusan_alignMask4924 = sub i64 %cusan_alignMask4923, 1, !dbg !620
  %cusan_alignMask4925 = xor i64 %cusan_alignMask4924, -1, !dbg !620
  %cusan_alignedPtrInt4926 = and i64 %cusan_rawPtrInt4910, %cusan_alignMask4925, !dbg !620
  %cusan_alignedPtr4927 = inttoptr i64 %cusan_alignedPtrInt4926 to ptr, !dbg !620
  %cusan_exactSize4928 = load i64, ptr %cusan_alignedPtr4927, align 8, !dbg !620
  %cusan_bound4929 = add i64 %cusan_rawPtrInt4910, 4, !dbg !620
  %cusan_sizeBound4930 = add i64 %cusan_alignedPtrInt4926, %cusan_exactSize4928, !dbg !620
  %cusan_isInvalid4931 = icmp ugt i64 %cusan_bound4929, %cusan_sizeBound4930, !dbg !620
  %cusan_accessOff4932 = sub i64 %cusan_rawPtrInt4910, %cusan_alignedPtrInt4926, !dbg !620
  %cusan_isInvalidLeft4933 = icmp slt i64 %cusan_accessOff4932, 8, !dbg !620
  %cusan_isInvalid4934 = or i1 %cusan_isInvalid4931, %cusan_isInvalidLeft4933, !dbg !620
  %cusan_isInvalidFinal4935 = or i1 %cusan_isInvalid4934, %cusan_isInvalidPtr4909, !dbg !620
  %cusan_isInvalidOrEpoch4936 = or i1 %cusan_isInvalidFinal4935, %cusan_isEpochInvalidOrPtr4920, !dbg !620
  br i1 %cusan_isInvalidOrEpoch4936, label %cusan_warn4937, label %mem.cont4938, !dbg !620, !prof !19

mem.cont4938:                                     ; preds = %cusan_warn4937, %1147
  %1151 = load float, ptr %cusan_rawPtr4911, align 4, !dbg !620, !tbaa !77, !cusan_instrumented !14
  %1152 = getelementptr inbounds nuw float, ptr %1146, i64 %1149, !dbg !621
  %cusan_origPtrInt1338 = ptrtoint ptr %1146 to i64, !dbg !621
  %cusan_gepPtrInt1339 = ptrtoint ptr %1152 to i64, !dbg !621
  %cusan_isLocalShifted1340 = lshr i64 %cusan_origPtrInt1338, 48, !dbg !621
  %cusan_isLocal1341 = and i64 %cusan_isLocalShifted1340, 1, !dbg !621
  %cusan_dynOff1342 = mul i64 %cusan_isLocal1341, 8, !dbg !621
  %cusan_dynOff1343 = add i64 %cusan_dynOff1342, 41, !dbg !621
  %cusan_tagPart1344 = lshr i64 %cusan_origPtrInt1338, %cusan_dynOff1343, !dbg !621
  %cusan_tag1345 = and i64 %cusan_tagPart1344, 63, !dbg !621
  %cusan_shiftBaseSize1346 = add i64 %cusan_tag1345, 3, !dbg !621
  %cusan_leastBits1347 = xor i64 %cusan_origPtrInt1338, %cusan_gepPtrInt1339, !dbg !621
  %cusan_isInvalid1348 = lshr i64 %cusan_leastBits1347, %cusan_shiftBaseSize1346, !dbg !621
  %cusan_isInvalidCmp1349 = icmp ugt i64 %cusan_isInvalid1348, 0, !dbg !621
  %cusan_isInvalidZExt1350 = zext i1 %cusan_isInvalidCmp1349 to i64, !dbg !621
  %cusan_isInvalidShifted1351 = shl i64 %cusan_isInvalidZExt1350, 63, !dbg !621
  %cusan_newGEPInt1352 = or i64 %cusan_gepPtrInt1339, %cusan_isInvalidShifted1351, !dbg !621
  %cusan_newGEP1353 = inttoptr i64 %cusan_newGEPInt1352 to ptr, !dbg !621
  %cusan_ptrInt4939 = ptrtoint ptr %1152 to i64, !dbg !621
  %cusan_isInvalidPtr4940 = icmp uge i64 %cusan_ptrInt4939, -9223372036854775808, !dbg !621
  %cusan_rawPtrInt4941 = and i64 %cusan_ptrInt4939, -1152640029630136321, !dbg !621
  %cusan_rawPtr4942 = inttoptr i64 %cusan_rawPtrInt4941 to ptr, !dbg !621
  %cusan_isLocalShifted4943 = lshr i64 %cusan_ptrInt4939, 48, !dbg !621
  %cusan_isLocal4944 = and i64 %cusan_isLocalShifted4943, 1, !dbg !621
  %cusan_dynOff4945 = mul i64 %cusan_isLocal4944, 8, !dbg !621
  %cusan_dynOff4946 = add i64 %cusan_dynOff4945, 41, !dbg !621
  %cusan_ptrEpoch4947 = lshr i64 %cusan_ptrInt4939, 54, !dbg !621
  %cusan_ptrEpochCast4948 = trunc i64 %cusan_ptrEpoch4947 to i8, !dbg !621
  %cusan_isEpochInvalid4949 = icmp ugt i8 %cusan_ptrEpochCast4948, %cusan_epochRem, !dbg !621
  %cusan_isLocali14950 = trunc i64 %cusan_isLocal4944 to i1, !dbg !621
  %cusan_isEpochInvalidOrPtr4951 = and i1 %cusan_isEpochInvalid4949, %cusan_isLocali14950, !dbg !621
  %cusan_tagPart4952 = lshr i64 %cusan_ptrInt4939, %cusan_dynOff4946, !dbg !621
  %cusan_tag4953 = and i64 %cusan_tagPart4952, 63, !dbg !621
  %cusan_alignMask4954 = shl i64 8, %cusan_tag4953, !dbg !621
  %cusan_alignMask4955 = sub i64 %cusan_alignMask4954, 1, !dbg !621
  %cusan_alignMask4956 = xor i64 %cusan_alignMask4955, -1, !dbg !621
  %cusan_alignedPtrInt4957 = and i64 %cusan_rawPtrInt4941, %cusan_alignMask4956, !dbg !621
  %cusan_alignedPtr4958 = inttoptr i64 %cusan_alignedPtrInt4957 to ptr, !dbg !621
  %cusan_exactSize4959 = load i64, ptr %cusan_alignedPtr4958, align 8, !dbg !621
  %cusan_bound4960 = add i64 %cusan_rawPtrInt4941, 4, !dbg !621
  %cusan_sizeBound4961 = add i64 %cusan_alignedPtrInt4957, %cusan_exactSize4959, !dbg !621
  %cusan_isInvalid4962 = icmp ugt i64 %cusan_bound4960, %cusan_sizeBound4961, !dbg !621
  %cusan_accessOff4963 = sub i64 %cusan_rawPtrInt4941, %cusan_alignedPtrInt4957, !dbg !621
  %cusan_isInvalidLeft4964 = icmp slt i64 %cusan_accessOff4963, 8, !dbg !621
  %cusan_isInvalid4965 = or i1 %cusan_isInvalid4962, %cusan_isInvalidLeft4964, !dbg !621
  %cusan_isInvalidFinal4966 = or i1 %cusan_isInvalid4965, %cusan_isInvalidPtr4940, !dbg !621
  %cusan_isInvalidOrEpoch4967 = or i1 %cusan_isInvalidFinal4966, %cusan_isEpochInvalidOrPtr4951, !dbg !621
  br i1 %cusan_isInvalidOrEpoch4967, label %cusan_warn4968, label %mem.cont4969, !dbg !621, !prof !19

mem.cont4969:                                     ; preds = %cusan_warn4968, %mem.cont4938
  %1153 = load float, ptr %cusan_rawPtr4942, align 4, !dbg !621, !tbaa !77, !cusan_instrumented !14
  %1154 = fdiv contract float %1151, %1153, !dbg !622
  %cusan_ptrInt4970 = ptrtoint ptr %cusan_newGEP1353 to i64, !dbg !623
  %cusan_isInvalidPtr4971 = icmp uge i64 %cusan_ptrInt4970, -9223372036854775808, !dbg !623
  %cusan_rawPtrInt4972 = and i64 %cusan_ptrInt4970, -1152640029630136321, !dbg !623
  %cusan_rawPtr4973 = inttoptr i64 %cusan_rawPtrInt4972 to ptr, !dbg !623
  %cusan_isLocalShifted4974 = lshr i64 %cusan_ptrInt4970, 48, !dbg !623
  %cusan_isLocal4975 = and i64 %cusan_isLocalShifted4974, 1, !dbg !623
  %cusan_dynOff4976 = mul i64 %cusan_isLocal4975, 8, !dbg !623
  %cusan_dynOff4977 = add i64 %cusan_dynOff4976, 41, !dbg !623
  %cusan_ptrEpoch4978 = lshr i64 %cusan_ptrInt4970, 54, !dbg !623
  %cusan_ptrEpochCast4979 = trunc i64 %cusan_ptrEpoch4978 to i8, !dbg !623
  %cusan_isEpochInvalid4980 = icmp ugt i8 %cusan_ptrEpochCast4979, %cusan_epochRem, !dbg !623
  %cusan_isLocali14981 = trunc i64 %cusan_isLocal4975 to i1, !dbg !623
  %cusan_isEpochInvalidOrPtr4982 = and i1 %cusan_isEpochInvalid4980, %cusan_isLocali14981, !dbg !623
  %cusan_tagPart4983 = lshr i64 %cusan_ptrInt4970, %cusan_dynOff4977, !dbg !623
  %cusan_tag4984 = and i64 %cusan_tagPart4983, 63, !dbg !623
  %cusan_alignMask4985 = shl i64 8, %cusan_tag4984, !dbg !623
  %cusan_alignMask4986 = sub i64 %cusan_alignMask4985, 1, !dbg !623
  %cusan_alignMask4987 = xor i64 %cusan_alignMask4986, -1, !dbg !623
  %cusan_alignedPtrInt4988 = and i64 %cusan_rawPtrInt4972, %cusan_alignMask4987, !dbg !623
  %cusan_alignedPtr4989 = inttoptr i64 %cusan_alignedPtrInt4988 to ptr, !dbg !623
  %cusan_exactSize4990 = load i64, ptr %cusan_alignedPtr4989, align 8, !dbg !623
  %cusan_bound4991 = add i64 %cusan_rawPtrInt4972, 4, !dbg !623
  %cusan_sizeBound4992 = add i64 %cusan_alignedPtrInt4988, %cusan_exactSize4990, !dbg !623
  %cusan_isInvalid4993 = icmp ugt i64 %cusan_bound4991, %cusan_sizeBound4992, !dbg !623
  %cusan_accessOff4994 = sub i64 %cusan_rawPtrInt4972, %cusan_alignedPtrInt4988, !dbg !623
  %cusan_isInvalidLeft4995 = icmp slt i64 %cusan_accessOff4994, 8, !dbg !623
  %cusan_isInvalid4996 = or i1 %cusan_isInvalid4993, %cusan_isInvalidLeft4995, !dbg !623
  %cusan_isInvalidFinal4997 = or i1 %cusan_isInvalid4996, %cusan_isInvalidPtr4971, !dbg !623
  %cusan_isInvalidOrEpoch4998 = or i1 %cusan_isInvalidFinal4997, %cusan_isEpochInvalidOrPtr4982, !dbg !623
  br i1 %cusan_isInvalidOrEpoch4998, label %cusan_warn4999, label %mem.cont5000, !dbg !623, !prof !19

mem.cont5000:                                     ; preds = %cusan_warn4999, %mem.cont4969
  store float %1154, ptr %cusan_rawPtr4973, align 4, !dbg !623, !tbaa !77, !cusan_instrumented !14
  %1155 = add nuw nsw i32 %1148, 256, !dbg !624
  %1156 = icmp slt i32 %1155, %487, !dbg !625
  br i1 %1156, label %1147, label %.loopexit89.loopexit, !dbg !619, !llvm.loop !626

.loopexit89.loopexit:                             ; preds = %mem.cont5000
  br label %.loopexit89, !dbg !628

.loopexit89:                                      ; preds = %.loopexit89.loopexit, %.loopexit90
  tail call void @llvm.nvvm.barrier0(), !dbg !628
  %cusan_isInvalidRight5001 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 4) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520), !dbg !629
  %cusan_isInvalidLeft5002 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 4) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0, !dbg !629
  %cusan_isInvalid5003 = or i1 %cusan_isInvalidRight5001, %cusan_isInvalidLeft5002, !dbg !629
  br i1 %cusan_isInvalid5003, label %cusan_warn5004, label %mem.cont5005, !dbg !629, !prof !19

mem.cont5005:                                     ; preds = %cusan_warn5004, %.loopexit89
  %1157 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 4), align 4, !dbg !629, !tbaa !630
  %cusan_isInvalidRight5006 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 468) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5007 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 468) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5008 = or i1 %cusan_isInvalidRight5006, %cusan_isInvalidLeft5007
  br i1 %cusan_isInvalid5008, label %cusan_warn5009, label %mem.cont5010, !prof !19

mem.cont5010:                                     ; preds = %cusan_warn5009, %mem.cont5005
  %1158 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 468), align 4, !tbaa !631
  %1159 = icmp slt i32 %14, %1158, !dbg !632
  br i1 %1159, label %1160, label %.loopexit88, !dbg !633

1160:                                             ; preds = %mem.cont5010
  %1161 = getelementptr inbounds nuw i8, ptr %104, i64 24, !dbg !634
  %cusan_lowerV5011 = ptrtoint ptr %1161 to i64, !dbg !634
  %1162 = add i64 %cusan_lowerV5011, 8, !dbg !634
  %cusan_isInvalidRight5012 = icmp ugt i64 %1162, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !634
  %cusan_accessOff5013 = sub i64 %cusan_lowerV5011, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !634
  %cusan_isInvalidLeft5014 = icmp slt i64 %cusan_accessOff5013, 0, !dbg !634
  %cusan_isInvalid5015 = or i1 %cusan_isInvalidRight5012, %cusan_isInvalidLeft5014, !dbg !634
  br i1 %cusan_isInvalid5015, label %cusan_warn5016, label %mem.cont5017, !dbg !634, !prof !19

mem.cont5017:                                     ; preds = %cusan_warn5016, %1160
  %1163 = load ptr, ptr %1161, align 8, !dbg !634, !tbaa !59
  %1164 = add nsw i32 %15, -1, !dbg !635
  %cusan_isInvalidRight5018 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520), !dbg !636
  %cusan_isInvalidLeft5019 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0, !dbg !636
  %cusan_isInvalid5020 = or i1 %cusan_isInvalidRight5018, %cusan_isInvalidLeft5019, !dbg !636
  br i1 %cusan_isInvalid5020, label %cusan_warn5021, label %mem.cont5022, !dbg !636, !prof !19

mem.cont5022:                                     ; preds = %cusan_warn5021, %mem.cont5017
  %1165 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16), align 8, !dbg !636, !tbaa !43
  %1166 = mul nsw i32 %1165, %109, !dbg !637
  %1167 = add nsw i32 %1164, %1166, !dbg !638
  %1168 = sext i32 %1167 to i64, !dbg !639
  %1169 = getelementptr inbounds i32, ptr %1163, i64 %1168, !dbg !640
  %cusan_origPtrInt1354 = ptrtoint ptr %1163 to i64, !dbg !640
  %cusan_gepPtrInt1355 = ptrtoint ptr %1169 to i64, !dbg !640
  %cusan_isLocalShifted1356 = lshr i64 %cusan_origPtrInt1354, 48, !dbg !640
  %cusan_isLocal1357 = and i64 %cusan_isLocalShifted1356, 1, !dbg !640
  %cusan_dynOff1358 = mul i64 %cusan_isLocal1357, 8, !dbg !640
  %cusan_dynOff1359 = add i64 %cusan_dynOff1358, 41, !dbg !640
  %cusan_tagPart1360 = lshr i64 %cusan_origPtrInt1354, %cusan_dynOff1359, !dbg !640
  %cusan_tag1361 = and i64 %cusan_tagPart1360, 63, !dbg !640
  %cusan_shiftBaseSize1362 = add i64 %cusan_tag1361, 3, !dbg !640
  %cusan_leastBits1363 = xor i64 %cusan_origPtrInt1354, %cusan_gepPtrInt1355, !dbg !640
  %cusan_isInvalid1364 = lshr i64 %cusan_leastBits1363, %cusan_shiftBaseSize1362, !dbg !640
  %cusan_isInvalidCmp1365 = icmp ugt i64 %cusan_isInvalid1364, 0, !dbg !640
  %cusan_isInvalidZExt1366 = zext i1 %cusan_isInvalidCmp1365 to i64, !dbg !640
  %cusan_isInvalidShifted1367 = shl i64 %cusan_isInvalidZExt1366, 63, !dbg !640
  %cusan_newGEPInt1368 = or i64 %cusan_gepPtrInt1355, %cusan_isInvalidShifted1367, !dbg !640
  %cusan_newGEP1369 = inttoptr i64 %cusan_newGEPInt1368 to ptr, !dbg !640
  %cusan_ptrInt5023 = ptrtoint ptr %cusan_newGEP1369 to i64, !dbg !640
  %cusan_isInvalidPtr5024 = icmp uge i64 %cusan_ptrInt5023, -9223372036854775808, !dbg !640
  %cusan_rawPtrInt5025 = and i64 %cusan_ptrInt5023, -1152640029630136321, !dbg !640
  %cusan_rawPtr5026 = inttoptr i64 %cusan_rawPtrInt5025 to ptr, !dbg !640
  %cusan_isLocalShifted5027 = lshr i64 %cusan_ptrInt5023, 48, !dbg !640
  %cusan_isLocal5028 = and i64 %cusan_isLocalShifted5027, 1, !dbg !640
  %cusan_dynOff5029 = mul i64 %cusan_isLocal5028, 8, !dbg !640
  %cusan_dynOff5030 = add i64 %cusan_dynOff5029, 41, !dbg !640
  %cusan_ptrEpoch5031 = lshr i64 %cusan_ptrInt5023, 54, !dbg !640
  %cusan_ptrEpochCast5032 = trunc i64 %cusan_ptrEpoch5031 to i8, !dbg !640
  %cusan_isEpochInvalid5033 = icmp ugt i8 %cusan_ptrEpochCast5032, %cusan_epochRem, !dbg !640
  %cusan_isLocali15034 = trunc i64 %cusan_isLocal5028 to i1, !dbg !640
  %cusan_isEpochInvalidOrPtr5035 = and i1 %cusan_isEpochInvalid5033, %cusan_isLocali15034, !dbg !640
  %cusan_tagPart5036 = lshr i64 %cusan_ptrInt5023, %cusan_dynOff5030, !dbg !640
  %cusan_tag5037 = and i64 %cusan_tagPart5036, 63, !dbg !640
  %cusan_alignMask5038 = shl i64 8, %cusan_tag5037, !dbg !640
  %cusan_alignMask5039 = sub i64 %cusan_alignMask5038, 1, !dbg !640
  %cusan_alignMask5040 = xor i64 %cusan_alignMask5039, -1, !dbg !640
  %cusan_alignedPtrInt5041 = and i64 %cusan_rawPtrInt5025, %cusan_alignMask5040, !dbg !640
  %cusan_alignedPtr5042 = inttoptr i64 %cusan_alignedPtrInt5041 to ptr, !dbg !640
  %cusan_exactSize5043 = load i64, ptr %cusan_alignedPtr5042, align 8, !dbg !640
  %cusan_bound5044 = add i64 %cusan_rawPtrInt5025, 4, !dbg !640
  %cusan_sizeBound5045 = add i64 %cusan_alignedPtrInt5041, %cusan_exactSize5043, !dbg !640
  %cusan_isInvalid5046 = icmp ugt i64 %cusan_bound5044, %cusan_sizeBound5045, !dbg !640
  %cusan_accessOff5047 = sub i64 %cusan_rawPtrInt5025, %cusan_alignedPtrInt5041, !dbg !640
  %cusan_isInvalidLeft5048 = icmp slt i64 %cusan_accessOff5047, 8, !dbg !640
  %cusan_isInvalid5049 = or i1 %cusan_isInvalid5046, %cusan_isInvalidLeft5048, !dbg !640
  %cusan_isInvalidFinal5050 = or i1 %cusan_isInvalid5049, %cusan_isInvalidPtr5024, !dbg !640
  %cusan_isInvalidOrEpoch5051 = or i1 %cusan_isInvalidFinal5050, %cusan_isEpochInvalidOrPtr5035, !dbg !640
  br i1 %cusan_isInvalidOrEpoch5051, label %cusan_warn5052, label %mem.cont5053, !dbg !640, !prof !19

mem.cont5053:                                     ; preds = %cusan_warn5052, %mem.cont5022
  %1170 = load i32, ptr %cusan_rawPtr5026, align 4, !dbg !640, !tbaa !50, !cusan_instrumented !14
  %1171 = add i32 %112, 1, !dbg !641
  %1172 = add i32 %1171, %1157, !dbg !642
  %1173 = add nsw i32 %1170, %1172, !dbg !643
  %cusan_ptrInt5054 = ptrtoint ptr %116 to i64, !dbg !644
  %cusan_isInvalidPtr5055 = icmp uge i64 %cusan_ptrInt5054, -9223372036854775808, !dbg !644
  %cusan_rawPtrInt5056 = and i64 %cusan_ptrInt5054, -1152640029630136321, !dbg !644
  %cusan_rawPtr5057 = inttoptr i64 %cusan_rawPtrInt5056 to ptr, !dbg !644
  %cusan_isLocalShifted5058 = lshr i64 %cusan_ptrInt5054, 48, !dbg !644
  %cusan_isLocal5059 = and i64 %cusan_isLocalShifted5058, 1, !dbg !644
  %cusan_dynOff5060 = mul i64 %cusan_isLocal5059, 8, !dbg !644
  %cusan_dynOff5061 = add i64 %cusan_dynOff5060, 41, !dbg !644
  %cusan_ptrEpoch5062 = lshr i64 %cusan_ptrInt5054, 54, !dbg !644
  %cusan_ptrEpochCast5063 = trunc i64 %cusan_ptrEpoch5062 to i8, !dbg !644
  %cusan_isEpochInvalid5064 = icmp ugt i8 %cusan_ptrEpochCast5063, %cusan_epochRem, !dbg !644
  %cusan_isLocali15065 = trunc i64 %cusan_isLocal5059 to i1, !dbg !644
  %cusan_isEpochInvalidOrPtr5066 = and i1 %cusan_isEpochInvalid5064, %cusan_isLocali15065, !dbg !644
  %cusan_tagPart5067 = lshr i64 %cusan_ptrInt5054, %cusan_dynOff5061, !dbg !644
  %cusan_tag5068 = and i64 %cusan_tagPart5067, 63, !dbg !644
  %cusan_alignMask5069 = shl i64 8, %cusan_tag5068, !dbg !644
  %cusan_alignMask5070 = sub i64 %cusan_alignMask5069, 1, !dbg !644
  %cusan_alignMask5071 = xor i64 %cusan_alignMask5070, -1, !dbg !644
  %cusan_alignedPtrInt5072 = and i64 %cusan_rawPtrInt5056, %cusan_alignMask5071, !dbg !644
  %cusan_alignedPtr5073 = inttoptr i64 %cusan_alignedPtrInt5072 to ptr, !dbg !644
  %cusan_exactSize5074 = load i64, ptr %cusan_alignedPtr5073, align 8, !dbg !644
  %cusan_bound5075 = add i64 %cusan_rawPtrInt5056, 4, !dbg !644
  %cusan_sizeBound5076 = add i64 %cusan_alignedPtrInt5072, %cusan_exactSize5074, !dbg !644
  %cusan_isInvalid5077 = icmp ugt i64 %cusan_bound5075, %cusan_sizeBound5076, !dbg !644
  %cusan_accessOff5078 = sub i64 %cusan_rawPtrInt5056, %cusan_alignedPtrInt5072, !dbg !644
  %cusan_isInvalidLeft5079 = icmp slt i64 %cusan_accessOff5078, 8, !dbg !644
  %cusan_isInvalid5080 = or i1 %cusan_isInvalid5077, %cusan_isInvalidLeft5079, !dbg !644
  %cusan_isInvalidFinal5081 = or i1 %cusan_isInvalid5080, %cusan_isInvalidPtr5055, !dbg !644
  %cusan_isInvalidOrEpoch5082 = or i1 %cusan_isInvalidFinal5081, %cusan_isEpochInvalidOrPtr5066, !dbg !644
  br i1 %cusan_isInvalidOrEpoch5082, label %cusan_warn5083, label %mem.cont5084, !dbg !644, !prof !19

mem.cont5084:                                     ; preds = %cusan_warn5083, %mem.cont5053
  %1174 = load i32, ptr %cusan_rawPtr5057, align 4, !dbg !644, !tbaa !50, !cusan_instrumented !14
  %1175 = xor i32 %1174, -1, !dbg !645
  %1176 = add i32 %1173, %1175, !dbg !645
  %1177 = getelementptr inbounds nuw i8, ptr %104, i64 16, !dbg !646
  %cusan_lowerV5085 = ptrtoint ptr %1177 to i64, !dbg !646
  %1178 = add i64 %cusan_lowerV5085, 8, !dbg !646
  %cusan_isInvalidRight5086 = icmp ugt i64 %1178, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !646
  %cusan_accessOff5087 = sub i64 %cusan_lowerV5085, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !646
  %cusan_isInvalidLeft5088 = icmp slt i64 %cusan_accessOff5087, 0, !dbg !646
  %cusan_isInvalid5089 = or i1 %cusan_isInvalidRight5086, %cusan_isInvalidLeft5088, !dbg !646
  br i1 %cusan_isInvalid5089, label %cusan_warn5090, label %mem.cont5091, !dbg !646, !prof !19

mem.cont5091:                                     ; preds = %cusan_warn5090, %mem.cont5084
  %1179 = load ptr, ptr %1177, align 8, !dbg !646, !tbaa !52
  %1180 = getelementptr inbounds i32, ptr %1179, i64 %1168, !dbg !639
  %cusan_origPtrInt1370 = ptrtoint ptr %1179 to i64, !dbg !639
  %cusan_gepPtrInt1371 = ptrtoint ptr %1180 to i64, !dbg !639
  %cusan_isLocalShifted1372 = lshr i64 %cusan_origPtrInt1370, 48, !dbg !639
  %cusan_isLocal1373 = and i64 %cusan_isLocalShifted1372, 1, !dbg !639
  %cusan_dynOff1374 = mul i64 %cusan_isLocal1373, 8, !dbg !639
  %cusan_dynOff1375 = add i64 %cusan_dynOff1374, 41, !dbg !639
  %cusan_tagPart1376 = lshr i64 %cusan_origPtrInt1370, %cusan_dynOff1375, !dbg !639
  %cusan_tag1377 = and i64 %cusan_tagPart1376, 63, !dbg !639
  %cusan_shiftBaseSize1378 = add i64 %cusan_tag1377, 3, !dbg !639
  %cusan_leastBits1379 = xor i64 %cusan_origPtrInt1370, %cusan_gepPtrInt1371, !dbg !639
  %cusan_isInvalid1380 = lshr i64 %cusan_leastBits1379, %cusan_shiftBaseSize1378, !dbg !639
  %cusan_isInvalidCmp1381 = icmp ugt i64 %cusan_isInvalid1380, 0, !dbg !639
  %cusan_isInvalidZExt1382 = zext i1 %cusan_isInvalidCmp1381 to i64, !dbg !639
  %cusan_isInvalidShifted1383 = shl i64 %cusan_isInvalidZExt1382, 63, !dbg !639
  %cusan_newGEPInt1384 = or i64 %cusan_gepPtrInt1371, %cusan_isInvalidShifted1383, !dbg !639
  %cusan_newGEP1385 = inttoptr i64 %cusan_newGEPInt1384 to ptr, !dbg !639
  %cusan_ptrInt5092 = ptrtoint ptr %cusan_newGEP1385 to i64, !dbg !639
  %cusan_isInvalidPtr5093 = icmp uge i64 %cusan_ptrInt5092, -9223372036854775808, !dbg !639
  %cusan_rawPtrInt5094 = and i64 %cusan_ptrInt5092, -1152640029630136321, !dbg !639
  %cusan_rawPtr5095 = inttoptr i64 %cusan_rawPtrInt5094 to ptr, !dbg !639
  %cusan_isLocalShifted5096 = lshr i64 %cusan_ptrInt5092, 48, !dbg !639
  %cusan_isLocal5097 = and i64 %cusan_isLocalShifted5096, 1, !dbg !639
  %cusan_dynOff5098 = mul i64 %cusan_isLocal5097, 8, !dbg !639
  %cusan_dynOff5099 = add i64 %cusan_dynOff5098, 41, !dbg !639
  %cusan_ptrEpoch5100 = lshr i64 %cusan_ptrInt5092, 54, !dbg !639
  %cusan_ptrEpochCast5101 = trunc i64 %cusan_ptrEpoch5100 to i8, !dbg !639
  %cusan_isEpochInvalid5102 = icmp ugt i8 %cusan_ptrEpochCast5101, %cusan_epochRem, !dbg !639
  %cusan_isLocali15103 = trunc i64 %cusan_isLocal5097 to i1, !dbg !639
  %cusan_isEpochInvalidOrPtr5104 = and i1 %cusan_isEpochInvalid5102, %cusan_isLocali15103, !dbg !639
  %cusan_tagPart5105 = lshr i64 %cusan_ptrInt5092, %cusan_dynOff5099, !dbg !639
  %cusan_tag5106 = and i64 %cusan_tagPart5105, 63, !dbg !639
  %cusan_alignMask5107 = shl i64 8, %cusan_tag5106, !dbg !639
  %cusan_alignMask5108 = sub i64 %cusan_alignMask5107, 1, !dbg !639
  %cusan_alignMask5109 = xor i64 %cusan_alignMask5108, -1, !dbg !639
  %cusan_alignedPtrInt5110 = and i64 %cusan_rawPtrInt5094, %cusan_alignMask5109, !dbg !639
  %cusan_alignedPtr5111 = inttoptr i64 %cusan_alignedPtrInt5110 to ptr, !dbg !639
  %cusan_exactSize5112 = load i64, ptr %cusan_alignedPtr5111, align 8, !dbg !639
  %cusan_bound5113 = add i64 %cusan_rawPtrInt5094, 4, !dbg !639
  %cusan_sizeBound5114 = add i64 %cusan_alignedPtrInt5110, %cusan_exactSize5112, !dbg !639
  %cusan_isInvalid5115 = icmp ugt i64 %cusan_bound5113, %cusan_sizeBound5114, !dbg !639
  %cusan_accessOff5116 = sub i64 %cusan_rawPtrInt5094, %cusan_alignedPtrInt5110, !dbg !639
  %cusan_isInvalidLeft5117 = icmp slt i64 %cusan_accessOff5116, 8, !dbg !639
  %cusan_isInvalid5118 = or i1 %cusan_isInvalid5115, %cusan_isInvalidLeft5117, !dbg !639
  %cusan_isInvalidFinal5119 = or i1 %cusan_isInvalid5118, %cusan_isInvalidPtr5093, !dbg !639
  %cusan_isInvalidOrEpoch5120 = or i1 %cusan_isInvalidFinal5119, %cusan_isEpochInvalidOrPtr5104, !dbg !639
  br i1 %cusan_isInvalidOrEpoch5120, label %cusan_warn5121, label %mem.cont5122, !dbg !639, !prof !19

mem.cont5122:                                     ; preds = %cusan_warn5121, %mem.cont5091
  %1181 = load i32, ptr %cusan_rawPtr5095, align 4, !dbg !639, !tbaa !50, !cusan_instrumented !14
  %1182 = add nsw i32 %1181, %1172, !dbg !647
  %cusan_ptrInt5123 = ptrtoint ptr %111 to i64, !dbg !648
  %cusan_isInvalidPtr5124 = icmp uge i64 %cusan_ptrInt5123, -9223372036854775808, !dbg !648
  %cusan_rawPtrInt5125 = and i64 %cusan_ptrInt5123, -1152640029630136321, !dbg !648
  %cusan_rawPtr5126 = inttoptr i64 %cusan_rawPtrInt5125 to ptr, !dbg !648
  %cusan_isLocalShifted5127 = lshr i64 %cusan_ptrInt5123, 48, !dbg !648
  %cusan_isLocal5128 = and i64 %cusan_isLocalShifted5127, 1, !dbg !648
  %cusan_dynOff5129 = mul i64 %cusan_isLocal5128, 8, !dbg !648
  %cusan_dynOff5130 = add i64 %cusan_dynOff5129, 41, !dbg !648
  %cusan_ptrEpoch5131 = lshr i64 %cusan_ptrInt5123, 54, !dbg !648
  %cusan_ptrEpochCast5132 = trunc i64 %cusan_ptrEpoch5131 to i8, !dbg !648
  %cusan_isEpochInvalid5133 = icmp ugt i8 %cusan_ptrEpochCast5132, %cusan_epochRem, !dbg !648
  %cusan_isLocali15134 = trunc i64 %cusan_isLocal5128 to i1, !dbg !648
  %cusan_isEpochInvalidOrPtr5135 = and i1 %cusan_isEpochInvalid5133, %cusan_isLocali15134, !dbg !648
  %cusan_tagPart5136 = lshr i64 %cusan_ptrInt5123, %cusan_dynOff5130, !dbg !648
  %cusan_tag5137 = and i64 %cusan_tagPart5136, 63, !dbg !648
  %cusan_alignMask5138 = shl i64 8, %cusan_tag5137, !dbg !648
  %cusan_alignMask5139 = sub i64 %cusan_alignMask5138, 1, !dbg !648
  %cusan_alignMask5140 = xor i64 %cusan_alignMask5139, -1, !dbg !648
  %cusan_alignedPtrInt5141 = and i64 %cusan_rawPtrInt5125, %cusan_alignMask5140, !dbg !648
  %cusan_alignedPtr5142 = inttoptr i64 %cusan_alignedPtrInt5141 to ptr, !dbg !648
  %cusan_exactSize5143 = load i64, ptr %cusan_alignedPtr5142, align 8, !dbg !648
  %cusan_bound5144 = add i64 %cusan_rawPtrInt5125, 4, !dbg !648
  %cusan_sizeBound5145 = add i64 %cusan_alignedPtrInt5141, %cusan_exactSize5143, !dbg !648
  %cusan_isInvalid5146 = icmp ugt i64 %cusan_bound5144, %cusan_sizeBound5145, !dbg !648
  %cusan_accessOff5147 = sub i64 %cusan_rawPtrInt5125, %cusan_alignedPtrInt5141, !dbg !648
  %cusan_isInvalidLeft5148 = icmp slt i64 %cusan_accessOff5147, 8, !dbg !648
  %cusan_isInvalid5149 = or i1 %cusan_isInvalid5146, %cusan_isInvalidLeft5148, !dbg !648
  %cusan_isInvalidFinal5150 = or i1 %cusan_isInvalid5149, %cusan_isInvalidPtr5124, !dbg !648
  %cusan_isInvalidOrEpoch5151 = or i1 %cusan_isInvalidFinal5150, %cusan_isEpochInvalidOrPtr5135, !dbg !648
  br i1 %cusan_isInvalidOrEpoch5151, label %cusan_warn5152, label %mem.cont5153, !dbg !648, !prof !19

mem.cont5153:                                     ; preds = %cusan_warn5152, %mem.cont5122
  %1183 = load i32, ptr %cusan_rawPtr5126, align 4, !dbg !648, !tbaa !50, !cusan_instrumented !14
  %1184 = xor i32 %1183, -1, !dbg !649
  %1185 = add i32 %1182, %1184, !dbg !649
  %cusan_isInvalidRight5154 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 460) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5155 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 460) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5156 = or i1 %cusan_isInvalidRight5154, %cusan_isInvalidLeft5155
  br i1 %cusan_isInvalid5156, label %cusan_warn5157, label %mem.cont5158, !prof !19

mem.cont5158:                                     ; preds = %cusan_warn5157, %mem.cont5153
  %1186 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 460), align 4, !tbaa !650
  %1187 = mul nsw i32 %1186, %1176
  %1188 = add nsw i32 %1185, %1187
  %1189 = getelementptr inbounds nuw i8, ptr %104, i64 136
  %cusan_lowerV5159 = ptrtoint ptr %1189 to i64
  %1190 = add i64 %cusan_lowerV5159, 8
  %cusan_isInvalidRight5160 = icmp ugt i64 %1190, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff5161 = sub i64 %cusan_lowerV5159, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft5162 = icmp slt i64 %cusan_accessOff5161, 0
  %cusan_isInvalid5163 = or i1 %cusan_isInvalidRight5160, %cusan_isInvalidLeft5162
  br i1 %cusan_isInvalid5163, label %cusan_warn5164, label %mem.cont5165, !prof !19

mem.cont5165:                                     ; preds = %cusan_warn5164, %mem.cont5158
  %1191 = load ptr, ptr %1189, align 8, !tbaa !651
  br label %1192, !dbg !633

1192:                                             ; preds = %mem.cont5196, %mem.cont5165
  %1193 = phi i32 [ %14, %mem.cont5165 ], [ %1198, %mem.cont5196 ]
  %1194 = icmp eq i32 %1193, %1188, !dbg !652
  %1195 = zext nneg i32 %1193 to i64, !dbg !652
  %1196 = select i1 %1194, float 1.000000e+00, float 0.000000e+00, !dbg !652
  %1197 = getelementptr inbounds nuw float, ptr %1191, i64 %1195, !dbg !73
  %cusan_origPtrInt1386 = ptrtoint ptr %1191 to i64, !dbg !73
  %cusan_gepPtrInt1387 = ptrtoint ptr %1197 to i64, !dbg !73
  %cusan_isLocalShifted1388 = lshr i64 %cusan_origPtrInt1386, 48, !dbg !73
  %cusan_isLocal1389 = and i64 %cusan_isLocalShifted1388, 1, !dbg !73
  %cusan_dynOff1390 = mul i64 %cusan_isLocal1389, 8, !dbg !73
  %cusan_dynOff1391 = add i64 %cusan_dynOff1390, 41, !dbg !73
  %cusan_tagPart1392 = lshr i64 %cusan_origPtrInt1386, %cusan_dynOff1391, !dbg !73
  %cusan_tag1393 = and i64 %cusan_tagPart1392, 63, !dbg !73
  %cusan_shiftBaseSize1394 = add i64 %cusan_tag1393, 3, !dbg !73
  %cusan_leastBits1395 = xor i64 %cusan_origPtrInt1386, %cusan_gepPtrInt1387, !dbg !73
  %cusan_isInvalid1396 = lshr i64 %cusan_leastBits1395, %cusan_shiftBaseSize1394, !dbg !73
  %cusan_isInvalidCmp1397 = icmp ugt i64 %cusan_isInvalid1396, 0, !dbg !73
  %cusan_isInvalidZExt1398 = zext i1 %cusan_isInvalidCmp1397 to i64, !dbg !73
  %cusan_isInvalidShifted1399 = shl i64 %cusan_isInvalidZExt1398, 63, !dbg !73
  %cusan_newGEPInt1400 = or i64 %cusan_gepPtrInt1387, %cusan_isInvalidShifted1399, !dbg !73
  %cusan_newGEP1401 = inttoptr i64 %cusan_newGEPInt1400 to ptr, !dbg !73
  %cusan_ptrInt5166 = ptrtoint ptr %cusan_newGEP1401 to i64, !dbg !73
  %cusan_isInvalidPtr5167 = icmp uge i64 %cusan_ptrInt5166, -9223372036854775808, !dbg !73
  %cusan_rawPtrInt5168 = and i64 %cusan_ptrInt5166, -1152640029630136321, !dbg !73
  %cusan_rawPtr5169 = inttoptr i64 %cusan_rawPtrInt5168 to ptr, !dbg !73
  %cusan_isLocalShifted5170 = lshr i64 %cusan_ptrInt5166, 48, !dbg !73
  %cusan_isLocal5171 = and i64 %cusan_isLocalShifted5170, 1, !dbg !73
  %cusan_dynOff5172 = mul i64 %cusan_isLocal5171, 8, !dbg !73
  %cusan_dynOff5173 = add i64 %cusan_dynOff5172, 41, !dbg !73
  %cusan_ptrEpoch5174 = lshr i64 %cusan_ptrInt5166, 54, !dbg !73
  %cusan_ptrEpochCast5175 = trunc i64 %cusan_ptrEpoch5174 to i8, !dbg !73
  %cusan_isEpochInvalid5176 = icmp ugt i8 %cusan_ptrEpochCast5175, %cusan_epochRem, !dbg !73
  %cusan_isLocali15177 = trunc i64 %cusan_isLocal5171 to i1, !dbg !73
  %cusan_isEpochInvalidOrPtr5178 = and i1 %cusan_isEpochInvalid5176, %cusan_isLocali15177, !dbg !73
  %cusan_tagPart5179 = lshr i64 %cusan_ptrInt5166, %cusan_dynOff5173, !dbg !73
  %cusan_tag5180 = and i64 %cusan_tagPart5179, 63, !dbg !73
  %cusan_alignMask5181 = shl i64 8, %cusan_tag5180, !dbg !73
  %cusan_alignMask5182 = sub i64 %cusan_alignMask5181, 1, !dbg !73
  %cusan_alignMask5183 = xor i64 %cusan_alignMask5182, -1, !dbg !73
  %cusan_alignedPtrInt5184 = and i64 %cusan_rawPtrInt5168, %cusan_alignMask5183, !dbg !73
  %cusan_alignedPtr5185 = inttoptr i64 %cusan_alignedPtrInt5184 to ptr, !dbg !73
  %cusan_exactSize5186 = load i64, ptr %cusan_alignedPtr5185, align 8, !dbg !73
  %cusan_bound5187 = add i64 %cusan_rawPtrInt5168, 4, !dbg !73
  %cusan_sizeBound5188 = add i64 %cusan_alignedPtrInt5184, %cusan_exactSize5186, !dbg !73
  %cusan_isInvalid5189 = icmp ugt i64 %cusan_bound5187, %cusan_sizeBound5188, !dbg !73
  %cusan_accessOff5190 = sub i64 %cusan_rawPtrInt5168, %cusan_alignedPtrInt5184, !dbg !73
  %cusan_isInvalidLeft5191 = icmp slt i64 %cusan_accessOff5190, 8, !dbg !73
  %cusan_isInvalid5192 = or i1 %cusan_isInvalid5189, %cusan_isInvalidLeft5191, !dbg !73
  %cusan_isInvalidFinal5193 = or i1 %cusan_isInvalid5192, %cusan_isInvalidPtr5167, !dbg !73
  %cusan_isInvalidOrEpoch5194 = or i1 %cusan_isInvalidFinal5193, %cusan_isEpochInvalidOrPtr5178, !dbg !73
  br i1 %cusan_isInvalidOrEpoch5194, label %cusan_warn5195, label %mem.cont5196, !dbg !73, !prof !19

mem.cont5196:                                     ; preds = %cusan_warn5195, %1192
  store float %1196, ptr %cusan_rawPtr5169, align 4, !dbg !73, !tbaa !77, !cusan_instrumented !14
  %1198 = add nuw nsw i32 %1193, 256, !dbg !653
  %1199 = icmp slt i32 %1198, %1158, !dbg !632
  br i1 %1199, label %1192, label %.loopexit88.loopexit, !dbg !633, !llvm.loop !654

.loopexit88.loopexit:                             ; preds = %mem.cont5196
  br label %.loopexit88, !dbg !656

.loopexit88:                                      ; preds = %.loopexit88.loopexit, %mem.cont5010
  tail call void @llvm.nvvm.barrier0(), !dbg !656
  %cusan_isInvalidRight5197 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 500) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5198 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 500) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5199 = or i1 %cusan_isInvalidRight5197, %cusan_isInvalidLeft5198
  br i1 %cusan_isInvalid5199, label %cusan_warn5200, label %mem.cont5201, !prof !19

mem.cont5201:                                     ; preds = %cusan_warn5200, %.loopexit88
  %1200 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 500), align 4, !tbaa !657
  %1201 = icmp slt i32 %14, %1200, !dbg !658
  %cusan_isInvalidRight5202 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 492) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5203 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 492) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5204 = or i1 %cusan_isInvalidRight5202, %cusan_isInvalidLeft5203
  br i1 %cusan_isInvalid5204, label %cusan_warn5205, label %mem.cont5206, !prof !19

mem.cont5206:                                     ; preds = %cusan_warn5205, %mem.cont5201
  %1202 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 492), align 4, !tbaa !659
  %1203 = freeze i32 %1202, !dbg !660
  br i1 %1201, label %1204, label %.loopexit87, !dbg !661

1204:                                             ; preds = %mem.cont5206
  %cusan_isInvalidRight5207 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 512) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5208 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 512) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5209 = or i1 %cusan_isInvalidRight5207, %cusan_isInvalidLeft5208
  br i1 %cusan_isInvalid5209, label %cusan_warn5210, label %mem.cont5211, !prof !19

mem.cont5211:                                     ; preds = %cusan_warn5210, %1204
  %1205 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 512), align 8, !tbaa !662
  %cusan_isInvalidRight5212 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 480) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5213 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 480) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5214 = or i1 %cusan_isInvalidRight5212, %cusan_isInvalidLeft5213
  br i1 %cusan_isInvalid5214, label %cusan_warn5215, label %mem.cont5216, !prof !19

mem.cont5216:                                     ; preds = %cusan_warn5215, %mem.cont5211
  %1206 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 480), align 8, !tbaa !663
  %cusan_isInvalidRight5217 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 464) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5218 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 464) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5219 = or i1 %cusan_isInvalidRight5217, %cusan_isInvalidLeft5218
  br i1 %cusan_isInvalid5219, label %cusan_warn5220, label %mem.cont5221, !prof !19

mem.cont5221:                                     ; preds = %cusan_warn5220, %mem.cont5216
  %1207 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 464), align 8, !tbaa !664
  %cusan_isInvalidRight5222 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 508) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5223 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 508) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5224 = or i1 %cusan_isInvalidRight5222, %cusan_isInvalidLeft5223
  br i1 %cusan_isInvalid5224, label %cusan_warn5225, label %mem.cont5226, !prof !19

mem.cont5226:                                     ; preds = %cusan_warn5225, %mem.cont5221
  %1208 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 508), align 4, !tbaa !665
  %cusan_isInvalidRight5227 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 476) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5228 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 476) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5229 = or i1 %cusan_isInvalidRight5227, %cusan_isInvalidLeft5228
  br i1 %cusan_isInvalid5229, label %cusan_warn5230, label %mem.cont5231, !prof !19

mem.cont5231:                                     ; preds = %cusan_warn5230, %mem.cont5226
  %1209 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 476), align 4, !tbaa !666
  %cusan_isInvalidRight5232 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 460) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5233 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 460) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5234 = or i1 %cusan_isInvalidRight5232, %cusan_isInvalidLeft5233
  br i1 %cusan_isInvalid5234, label %cusan_warn5235, label %mem.cont5236, !prof !19

mem.cont5236:                                     ; preds = %cusan_warn5235, %mem.cont5231
  %1210 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 460), align 4, !tbaa !650
  %1211 = getelementptr inbounds nuw i8, ptr %104, i64 136
  %1212 = getelementptr inbounds nuw i8, ptr %104, i64 120
  %cusan_lowerV5237 = ptrtoint ptr %1212 to i64
  %1213 = add i64 %cusan_lowerV5237, 8
  %cusan_isInvalidRight5238 = icmp ugt i64 %1213, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff5239 = sub i64 %cusan_lowerV5237, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft5240 = icmp slt i64 %cusan_accessOff5239, 0
  %cusan_isInvalid5241 = or i1 %cusan_isInvalidRight5238, %cusan_isInvalidLeft5240
  br i1 %cusan_isInvalid5241, label %cusan_warn5242, label %mem.cont5243, !prof !19

mem.cont5243:                                     ; preds = %cusan_warn5242, %mem.cont5236
  %1214 = load ptr, ptr %1212, align 8, !tbaa !461
  %1215 = getelementptr inbounds nuw i8, ptr %104, i64 152
  %cusan_lowerV5244 = ptrtoint ptr %1215 to i64
  %1216 = add i64 %cusan_lowerV5244, 8
  %cusan_isInvalidRight5245 = icmp ugt i64 %1216, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff5246 = sub i64 %cusan_lowerV5244, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft5247 = icmp slt i64 %cusan_accessOff5246, 0
  %cusan_isInvalid5248 = or i1 %cusan_isInvalidRight5245, %cusan_isInvalidLeft5247
  br i1 %cusan_isInvalid5248, label %cusan_warn5249, label %mem.cont5250, !prof !19

mem.cont5250:                                     ; preds = %cusan_warn5249, %mem.cont5243
  %1217 = load ptr, ptr %1215, align 8, !tbaa !667
  br label %1218, !dbg !661

1218:                                             ; preds = %mem.cont5350, %mem.cont5250
  %1219 = phi i32 [ %14, %mem.cont5250 ], [ %1269, %mem.cont5350 ]
  %1220 = add nuw nsw i32 %1219, 1, !dbg !668
  %1221 = sdiv i32 %1220, %1203, !dbg !660
  %1222 = mul i32 %1221, %1203, !dbg !669
  %1223 = sub i32 %1220, %1222, !dbg !669
  %1224 = icmp ne i32 %1220, %1222, !dbg !670
  %1225 = zext i1 %1224 to i32, !dbg !670
  %1226 = select i1 %1224, i32 %1223, i32 %1203, !dbg !670
  %1227 = add i32 %1221, %1205, !dbg !670
  %1228 = add i32 %1227, %1225, !dbg !671
  %1229 = icmp sgt i32 %1206, %1228, !dbg !672
  %reass.sub161 = sub i32 %1228, %1206, !dbg !672
  %1230 = add i32 %reass.sub161, 1, !dbg !672
  %1231 = select i1 %1229, i32 1, i32 %1230, !dbg !672
  %1232 = tail call i32 @llvm.smin.i32(i32 %1207, i32 %1228), !dbg !673
  %1233 = add nsw i32 %1226, %1208, !dbg !674
  %1234 = icmp sgt i32 %1209, %1233, !dbg !675
  %reass.sub162 = sub i32 %1233, %1209
  %1235 = add i32 %reass.sub162, 1
  %1236 = select i1 %1234, i32 1, i32 %1235, !dbg !675
  %1237 = tail call i32 @llvm.smin.i32(i32 %1210, i32 %1233), !dbg !676
  %1238 = icmp sgt i32 %1231, %1232, !dbg !677
  br i1 %1238, label %.loopexit86, label %1239, !dbg !678

1239:                                             ; preds = %1218
  %1240 = icmp sgt i32 %1236, %1237
  br label %1241, !dbg !678

1241:                                             ; preds = %.loopexit85, %1239
  %1242 = phi i32 [ %1231, %1239 ], [ %1261, %.loopexit85 ]
  %1243 = phi float [ 0.000000e+00, %1239 ], [ %1260, %.loopexit85 ]
  br i1 %1240, label %.loopexit85, label %1244, !dbg !679

1244:                                             ; preds = %1241
  %cusan_lowerV5251 = ptrtoint ptr %1211 to i64
  %1245 = add i64 %cusan_lowerV5251, 8
  %cusan_isInvalidRight5252 = icmp ugt i64 %1245, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff5253 = sub i64 %cusan_lowerV5251, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft5254 = icmp slt i64 %cusan_accessOff5253, 0
  %cusan_isInvalid5255 = or i1 %cusan_isInvalidRight5252, %cusan_isInvalidLeft5254
  br i1 %cusan_isInvalid5255, label %cusan_warn5256, label %mem.cont5257, !prof !19

mem.cont5257:                                     ; preds = %cusan_warn5256, %1244
  %1246 = load ptr, ptr %1211, align 8, !tbaa !651
  %1247 = add nsw i32 %1242, -1
  %1248 = mul nsw i32 %1247, %1210
  %1249 = getelementptr i8, ptr %1246, i64 -4, !dbg !679
  %cusan_origPtrInt1402 = ptrtoint ptr %1246 to i64, !dbg !679
  %cusan_gepPtrInt1403 = ptrtoint ptr %1249 to i64, !dbg !679
  %cusan_isLocalShifted1404 = lshr i64 %cusan_origPtrInt1402, 48, !dbg !679
  %cusan_isLocal1405 = and i64 %cusan_isLocalShifted1404, 1, !dbg !679
  %cusan_dynOff1406 = mul i64 %cusan_isLocal1405, 8, !dbg !679
  %cusan_dynOff1407 = add i64 %cusan_dynOff1406, 41, !dbg !679
  %cusan_tagPart1408 = lshr i64 %cusan_origPtrInt1402, %cusan_dynOff1407, !dbg !679
  %cusan_tag1409 = and i64 %cusan_tagPart1408, 63, !dbg !679
  %cusan_shiftBaseSize1410 = add i64 %cusan_tag1409, 3, !dbg !679
  %cusan_leastBits1411 = xor i64 %cusan_origPtrInt1402, %cusan_gepPtrInt1403, !dbg !679
  %cusan_isInvalid1412 = lshr i64 %cusan_leastBits1411, %cusan_shiftBaseSize1410, !dbg !679
  %cusan_isInvalidCmp1413 = icmp ugt i64 %cusan_isInvalid1412, 0, !dbg !679
  %cusan_isInvalidZExt1414 = zext i1 %cusan_isInvalidCmp1413 to i64, !dbg !679
  %cusan_isInvalidShifted1415 = shl i64 %cusan_isInvalidZExt1414, 63, !dbg !679
  %cusan_newGEPInt1416 = or i64 %cusan_gepPtrInt1403, %cusan_isInvalidShifted1415, !dbg !679
  %cusan_newGEP1417 = inttoptr i64 %cusan_newGEPInt1416 to ptr, !dbg !679
  br label %1250, !dbg !679

1250:                                             ; preds = %mem.cont5288, %mem.cont5257
  %1251 = phi float [ %1243, %mem.cont5257 ], [ %1257, %mem.cont5288 ]
  %1252 = phi i32 [ %1236, %mem.cont5257 ], [ %1258, %mem.cont5288 ]
  %1253 = add nsw i32 %1252, %1248, !dbg !680
  %1254 = sext i32 %1253 to i64, !dbg !681
  %1255 = getelementptr float, ptr %cusan_newGEP1417, i64 %1254, !dbg !681
  %cusan_origPtrInt1418 = ptrtoint ptr %cusan_newGEP1417 to i64, !dbg !681
  %cusan_gepPtrInt1419 = ptrtoint ptr %1255 to i64, !dbg !681
  %cusan_isLocalShifted1420 = lshr i64 %cusan_origPtrInt1418, 48, !dbg !681
  %cusan_isLocal1421 = and i64 %cusan_isLocalShifted1420, 1, !dbg !681
  %cusan_dynOff1422 = mul i64 %cusan_isLocal1421, 8, !dbg !681
  %cusan_dynOff1423 = add i64 %cusan_dynOff1422, 41, !dbg !681
  %cusan_tagPart1424 = lshr i64 %cusan_origPtrInt1418, %cusan_dynOff1423, !dbg !681
  %cusan_tag1425 = and i64 %cusan_tagPart1424, 63, !dbg !681
  %cusan_shiftBaseSize1426 = add i64 %cusan_tag1425, 3, !dbg !681
  %cusan_leastBits1427 = xor i64 %cusan_origPtrInt1418, %cusan_gepPtrInt1419, !dbg !681
  %cusan_isInvalid1428 = lshr i64 %cusan_leastBits1427, %cusan_shiftBaseSize1426, !dbg !681
  %cusan_isInvalidCmp1429 = icmp ugt i64 %cusan_isInvalid1428, 0, !dbg !681
  %cusan_isInvalidZExt1430 = zext i1 %cusan_isInvalidCmp1429 to i64, !dbg !681
  %cusan_isInvalidShifted1431 = shl i64 %cusan_isInvalidZExt1430, 63, !dbg !681
  %cusan_newGEPInt1432 = or i64 %cusan_gepPtrInt1419, %cusan_isInvalidShifted1431, !dbg !681
  %cusan_newGEP1433 = inttoptr i64 %cusan_newGEPInt1432 to ptr, !dbg !681
  %cusan_ptrInt5258 = ptrtoint ptr %cusan_newGEP1433 to i64, !dbg !681
  %cusan_isInvalidPtr5259 = icmp uge i64 %cusan_ptrInt5258, -9223372036854775808, !dbg !681
  %cusan_rawPtrInt5260 = and i64 %cusan_ptrInt5258, -1152640029630136321, !dbg !681
  %cusan_rawPtr5261 = inttoptr i64 %cusan_rawPtrInt5260 to ptr, !dbg !681
  %cusan_isLocalShifted5262 = lshr i64 %cusan_ptrInt5258, 48, !dbg !681
  %cusan_isLocal5263 = and i64 %cusan_isLocalShifted5262, 1, !dbg !681
  %cusan_dynOff5264 = mul i64 %cusan_isLocal5263, 8, !dbg !681
  %cusan_dynOff5265 = add i64 %cusan_dynOff5264, 41, !dbg !681
  %cusan_ptrEpoch5266 = lshr i64 %cusan_ptrInt5258, 54, !dbg !681
  %cusan_ptrEpochCast5267 = trunc i64 %cusan_ptrEpoch5266 to i8, !dbg !681
  %cusan_isEpochInvalid5268 = icmp ugt i8 %cusan_ptrEpochCast5267, %cusan_epochRem, !dbg !681
  %cusan_isLocali15269 = trunc i64 %cusan_isLocal5263 to i1, !dbg !681
  %cusan_isEpochInvalidOrPtr5270 = and i1 %cusan_isEpochInvalid5268, %cusan_isLocali15269, !dbg !681
  %cusan_tagPart5271 = lshr i64 %cusan_ptrInt5258, %cusan_dynOff5265, !dbg !681
  %cusan_tag5272 = and i64 %cusan_tagPart5271, 63, !dbg !681
  %cusan_alignMask5273 = shl i64 8, %cusan_tag5272, !dbg !681
  %cusan_alignMask5274 = sub i64 %cusan_alignMask5273, 1, !dbg !681
  %cusan_alignMask5275 = xor i64 %cusan_alignMask5274, -1, !dbg !681
  %cusan_alignedPtrInt5276 = and i64 %cusan_rawPtrInt5260, %cusan_alignMask5275, !dbg !681
  %cusan_alignedPtr5277 = inttoptr i64 %cusan_alignedPtrInt5276 to ptr, !dbg !681
  %cusan_exactSize5278 = load i64, ptr %cusan_alignedPtr5277, align 8, !dbg !681
  %cusan_bound5279 = add i64 %cusan_rawPtrInt5260, 4, !dbg !681
  %cusan_sizeBound5280 = add i64 %cusan_alignedPtrInt5276, %cusan_exactSize5278, !dbg !681
  %cusan_isInvalid5281 = icmp ugt i64 %cusan_bound5279, %cusan_sizeBound5280, !dbg !681
  %cusan_accessOff5282 = sub i64 %cusan_rawPtrInt5260, %cusan_alignedPtrInt5276, !dbg !681
  %cusan_isInvalidLeft5283 = icmp slt i64 %cusan_accessOff5282, 8, !dbg !681
  %cusan_isInvalid5284 = or i1 %cusan_isInvalid5281, %cusan_isInvalidLeft5283, !dbg !681
  %cusan_isInvalidFinal5285 = or i1 %cusan_isInvalid5284, %cusan_isInvalidPtr5259, !dbg !681
  %cusan_isInvalidOrEpoch5286 = or i1 %cusan_isInvalidFinal5285, %cusan_isEpochInvalidOrPtr5270, !dbg !681
  br i1 %cusan_isInvalidOrEpoch5286, label %cusan_warn5287, label %mem.cont5288, !dbg !681, !prof !19

mem.cont5288:                                     ; preds = %cusan_warn5287, %1250
  %1256 = load float, ptr %cusan_rawPtr5261, align 4, !dbg !681, !tbaa !77, !cusan_instrumented !14
  %1257 = fadd contract float %1251, %1256, !dbg !682
  %1258 = add nsw i32 %1252, 1, !dbg !683
  %1259 = icmp slt i32 %1252, %1237, !dbg !684
  br i1 %1259, label %1250, label %.loopexit85.loopexit, !dbg !679, !llvm.loop !685

.loopexit85.loopexit:                             ; preds = %mem.cont5288
  br label %.loopexit85, !dbg !687

.loopexit85:                                      ; preds = %.loopexit85.loopexit, %1241
  %1260 = phi float [ %1243, %1241 ], [ %1257, %.loopexit85.loopexit ], !dbg !73
  %1261 = add nsw i32 %1242, 1, !dbg !687
  %1262 = icmp slt i32 %1242, %1232, !dbg !677
  br i1 %1262, label %1241, label %.loopexit86.loopexit, !dbg !678, !llvm.loop !688

.loopexit86.loopexit:                             ; preds = %.loopexit85
  br label %.loopexit86, !dbg !690

.loopexit86:                                      ; preds = %.loopexit86.loopexit, %1218
  %1263 = phi float [ 0.000000e+00, %1218 ], [ %1260, %.loopexit86.loopexit ], !dbg !691
  %1264 = zext nneg i32 %1219 to i64, !dbg !690
  %1265 = getelementptr inbounds nuw float, ptr %1214, i64 %1264, !dbg !690
  %cusan_origPtrInt1434 = ptrtoint ptr %1214 to i64, !dbg !690
  %cusan_gepPtrInt1435 = ptrtoint ptr %1265 to i64, !dbg !690
  %cusan_isLocalShifted1436 = lshr i64 %cusan_origPtrInt1434, 48, !dbg !690
  %cusan_isLocal1437 = and i64 %cusan_isLocalShifted1436, 1, !dbg !690
  %cusan_dynOff1438 = mul i64 %cusan_isLocal1437, 8, !dbg !690
  %cusan_dynOff1439 = add i64 %cusan_dynOff1438, 41, !dbg !690
  %cusan_tagPart1440 = lshr i64 %cusan_origPtrInt1434, %cusan_dynOff1439, !dbg !690
  %cusan_tag1441 = and i64 %cusan_tagPart1440, 63, !dbg !690
  %cusan_shiftBaseSize1442 = add i64 %cusan_tag1441, 3, !dbg !690
  %cusan_leastBits1443 = xor i64 %cusan_origPtrInt1434, %cusan_gepPtrInt1435, !dbg !690
  %cusan_isInvalid1444 = lshr i64 %cusan_leastBits1443, %cusan_shiftBaseSize1442, !dbg !690
  %cusan_isInvalidCmp1445 = icmp ugt i64 %cusan_isInvalid1444, 0, !dbg !690
  %cusan_isInvalidZExt1446 = zext i1 %cusan_isInvalidCmp1445 to i64, !dbg !690
  %cusan_isInvalidShifted1447 = shl i64 %cusan_isInvalidZExt1446, 63, !dbg !690
  %cusan_newGEPInt1448 = or i64 %cusan_gepPtrInt1435, %cusan_isInvalidShifted1447, !dbg !690
  %cusan_newGEP1449 = inttoptr i64 %cusan_newGEPInt1448 to ptr, !dbg !690
  %cusan_ptrInt5289 = ptrtoint ptr %cusan_newGEP1449 to i64, !dbg !690
  %cusan_isInvalidPtr5290 = icmp uge i64 %cusan_ptrInt5289, -9223372036854775808, !dbg !690
  %cusan_rawPtrInt5291 = and i64 %cusan_ptrInt5289, -1152640029630136321, !dbg !690
  %cusan_rawPtr5292 = inttoptr i64 %cusan_rawPtrInt5291 to ptr, !dbg !690
  %cusan_isLocalShifted5293 = lshr i64 %cusan_ptrInt5289, 48, !dbg !690
  %cusan_isLocal5294 = and i64 %cusan_isLocalShifted5293, 1, !dbg !690
  %cusan_dynOff5295 = mul i64 %cusan_isLocal5294, 8, !dbg !690
  %cusan_dynOff5296 = add i64 %cusan_dynOff5295, 41, !dbg !690
  %cusan_ptrEpoch5297 = lshr i64 %cusan_ptrInt5289, 54, !dbg !690
  %cusan_ptrEpochCast5298 = trunc i64 %cusan_ptrEpoch5297 to i8, !dbg !690
  %cusan_isEpochInvalid5299 = icmp ugt i8 %cusan_ptrEpochCast5298, %cusan_epochRem, !dbg !690
  %cusan_isLocali15300 = trunc i64 %cusan_isLocal5294 to i1, !dbg !690
  %cusan_isEpochInvalidOrPtr5301 = and i1 %cusan_isEpochInvalid5299, %cusan_isLocali15300, !dbg !690
  %cusan_tagPart5302 = lshr i64 %cusan_ptrInt5289, %cusan_dynOff5296, !dbg !690
  %cusan_tag5303 = and i64 %cusan_tagPart5302, 63, !dbg !690
  %cusan_alignMask5304 = shl i64 8, %cusan_tag5303, !dbg !690
  %cusan_alignMask5305 = sub i64 %cusan_alignMask5304, 1, !dbg !690
  %cusan_alignMask5306 = xor i64 %cusan_alignMask5305, -1, !dbg !690
  %cusan_alignedPtrInt5307 = and i64 %cusan_rawPtrInt5291, %cusan_alignMask5306, !dbg !690
  %cusan_alignedPtr5308 = inttoptr i64 %cusan_alignedPtrInt5307 to ptr, !dbg !690
  %cusan_exactSize5309 = load i64, ptr %cusan_alignedPtr5308, align 8, !dbg !690
  %cusan_bound5310 = add i64 %cusan_rawPtrInt5291, 4, !dbg !690
  %cusan_sizeBound5311 = add i64 %cusan_alignedPtrInt5307, %cusan_exactSize5309, !dbg !690
  %cusan_isInvalid5312 = icmp ugt i64 %cusan_bound5310, %cusan_sizeBound5311, !dbg !690
  %cusan_accessOff5313 = sub i64 %cusan_rawPtrInt5291, %cusan_alignedPtrInt5307, !dbg !690
  %cusan_isInvalidLeft5314 = icmp slt i64 %cusan_accessOff5313, 8, !dbg !690
  %cusan_isInvalid5315 = or i1 %cusan_isInvalid5312, %cusan_isInvalidLeft5314, !dbg !690
  %cusan_isInvalidFinal5316 = or i1 %cusan_isInvalid5315, %cusan_isInvalidPtr5290, !dbg !690
  %cusan_isInvalidOrEpoch5317 = or i1 %cusan_isInvalidFinal5316, %cusan_isEpochInvalidOrPtr5301, !dbg !690
  br i1 %cusan_isInvalidOrEpoch5317, label %cusan_warn5318, label %mem.cont5319, !dbg !690, !prof !19

mem.cont5319:                                     ; preds = %cusan_warn5318, %.loopexit86
  %1266 = load float, ptr %cusan_rawPtr5292, align 4, !dbg !690, !tbaa !77, !cusan_instrumented !14
  %1267 = fmul contract float %1263, %1266, !dbg !692
  %1268 = getelementptr inbounds nuw float, ptr %1217, i64 %1264, !dbg !693
  %cusan_origPtrInt1450 = ptrtoint ptr %1217 to i64, !dbg !694
  %cusan_gepPtrInt1451 = ptrtoint ptr %1268 to i64, !dbg !694
  %cusan_isLocalShifted1452 = lshr i64 %cusan_origPtrInt1450, 48, !dbg !694
  %cusan_isLocal1453 = and i64 %cusan_isLocalShifted1452, 1, !dbg !694
  %cusan_dynOff1454 = mul i64 %cusan_isLocal1453, 8, !dbg !694
  %cusan_dynOff1455 = add i64 %cusan_dynOff1454, 41, !dbg !694
  %cusan_tagPart1456 = lshr i64 %cusan_origPtrInt1450, %cusan_dynOff1455, !dbg !694
  %cusan_tag1457 = and i64 %cusan_tagPart1456, 63, !dbg !694
  %cusan_shiftBaseSize1458 = add i64 %cusan_tag1457, 3, !dbg !694
  %cusan_leastBits1459 = xor i64 %cusan_origPtrInt1450, %cusan_gepPtrInt1451, !dbg !694
  %cusan_isInvalid1460 = lshr i64 %cusan_leastBits1459, %cusan_shiftBaseSize1458, !dbg !694
  %cusan_isInvalidCmp1461 = icmp ugt i64 %cusan_isInvalid1460, 0, !dbg !694
  %cusan_isInvalidZExt1462 = zext i1 %cusan_isInvalidCmp1461 to i64, !dbg !694
  %cusan_isInvalidShifted1463 = shl i64 %cusan_isInvalidZExt1462, 63, !dbg !694
  %cusan_newGEPInt1464 = or i64 %cusan_gepPtrInt1451, %cusan_isInvalidShifted1463, !dbg !694
  %cusan_newGEP1465 = inttoptr i64 %cusan_newGEPInt1464 to ptr, !dbg !694
  %cusan_ptrInt5320 = ptrtoint ptr %cusan_newGEP1465 to i64, !dbg !694
  %cusan_isInvalidPtr5321 = icmp uge i64 %cusan_ptrInt5320, -9223372036854775808, !dbg !694
  %cusan_rawPtrInt5322 = and i64 %cusan_ptrInt5320, -1152640029630136321, !dbg !694
  %cusan_rawPtr5323 = inttoptr i64 %cusan_rawPtrInt5322 to ptr, !dbg !694
  %cusan_isLocalShifted5324 = lshr i64 %cusan_ptrInt5320, 48, !dbg !694
  %cusan_isLocal5325 = and i64 %cusan_isLocalShifted5324, 1, !dbg !694
  %cusan_dynOff5326 = mul i64 %cusan_isLocal5325, 8, !dbg !694
  %cusan_dynOff5327 = add i64 %cusan_dynOff5326, 41, !dbg !694
  %cusan_ptrEpoch5328 = lshr i64 %cusan_ptrInt5320, 54, !dbg !694
  %cusan_ptrEpochCast5329 = trunc i64 %cusan_ptrEpoch5328 to i8, !dbg !694
  %cusan_isEpochInvalid5330 = icmp ugt i8 %cusan_ptrEpochCast5329, %cusan_epochRem, !dbg !694
  %cusan_isLocali15331 = trunc i64 %cusan_isLocal5325 to i1, !dbg !694
  %cusan_isEpochInvalidOrPtr5332 = and i1 %cusan_isEpochInvalid5330, %cusan_isLocali15331, !dbg !694
  %cusan_tagPart5333 = lshr i64 %cusan_ptrInt5320, %cusan_dynOff5327, !dbg !694
  %cusan_tag5334 = and i64 %cusan_tagPart5333, 63, !dbg !694
  %cusan_alignMask5335 = shl i64 8, %cusan_tag5334, !dbg !694
  %cusan_alignMask5336 = sub i64 %cusan_alignMask5335, 1, !dbg !694
  %cusan_alignMask5337 = xor i64 %cusan_alignMask5336, -1, !dbg !694
  %cusan_alignedPtrInt5338 = and i64 %cusan_rawPtrInt5322, %cusan_alignMask5337, !dbg !694
  %cusan_alignedPtr5339 = inttoptr i64 %cusan_alignedPtrInt5338 to ptr, !dbg !694
  %cusan_exactSize5340 = load i64, ptr %cusan_alignedPtr5339, align 8, !dbg !694
  %cusan_bound5341 = add i64 %cusan_rawPtrInt5322, 4, !dbg !694
  %cusan_sizeBound5342 = add i64 %cusan_alignedPtrInt5338, %cusan_exactSize5340, !dbg !694
  %cusan_isInvalid5343 = icmp ugt i64 %cusan_bound5341, %cusan_sizeBound5342, !dbg !694
  %cusan_accessOff5344 = sub i64 %cusan_rawPtrInt5322, %cusan_alignedPtrInt5338, !dbg !694
  %cusan_isInvalidLeft5345 = icmp slt i64 %cusan_accessOff5344, 8, !dbg !694
  %cusan_isInvalid5346 = or i1 %cusan_isInvalid5343, %cusan_isInvalidLeft5345, !dbg !694
  %cusan_isInvalidFinal5347 = or i1 %cusan_isInvalid5346, %cusan_isInvalidPtr5321, !dbg !694
  %cusan_isInvalidOrEpoch5348 = or i1 %cusan_isInvalidFinal5347, %cusan_isEpochInvalidOrPtr5332, !dbg !694
  br i1 %cusan_isInvalidOrEpoch5348, label %cusan_warn5349, label %mem.cont5350, !dbg !694, !prof !19

mem.cont5350:                                     ; preds = %cusan_warn5349, %mem.cont5319
  store float %1267, ptr %cusan_rawPtr5323, align 4, !dbg !694, !tbaa !77, !cusan_instrumented !14
  %1269 = add nuw nsw i32 %1219, 256, !dbg !695
  %1270 = icmp slt i32 %1269, %1200, !dbg !658
  br i1 %1270, label %1218, label %.loopexit87.loopexit, !dbg !661, !llvm.loop !696

.loopexit87.loopexit:                             ; preds = %mem.cont5350
  br label %.loopexit87, !dbg !698

.loopexit87:                                      ; preds = %.loopexit87.loopexit, %mem.cont5206
  tail call void @llvm.nvvm.barrier0(), !dbg !698
  %1271 = icmp slt i32 %14, %1203, !dbg !699
  br i1 %1271, label %1272, label %.loopexit84, !dbg !700

1272:                                             ; preds = %.loopexit87
  %cusan_isInvalidRight5351 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 496) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5352 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 496) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5353 = or i1 %cusan_isInvalidRight5351, %cusan_isInvalidLeft5352
  br i1 %cusan_isInvalid5353, label %cusan_warn5354, label %mem.cont5355, !prof !19

mem.cont5355:                                     ; preds = %cusan_warn5354, %1272
  %1273 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 496), align 8, !tbaa !701
  %1274 = icmp sgt i32 %1273, 0
  %1275 = getelementptr inbounds nuw i8, ptr %104, i64 152
  %1276 = and i32 %1273, 1
  %1277 = icmp eq i32 %1273, 1
  %1278 = and i32 %1273, 2147483646
  %1279 = icmp eq i32 %1276, 0
  br label %1280, !dbg !700

1280:                                             ; preds = %mem.cont5469, %mem.cont5355
  %1281 = phi i32 [ %14, %mem.cont5355 ], [ %1332, %mem.cont5469 ]
  %1282 = phi i32 [ 0, %mem.cont5355 ], [ %1326, %mem.cont5469 ]
  %1283 = phi float [ 0.000000e+00, %mem.cont5355 ], [ %1325, %mem.cont5469 ]
  br i1 %1274, label %1284, label %1324, !dbg !702

1284:                                             ; preds = %1280
  %1285 = mul nsw i32 %1281, %1203
  %cusan_lowerV5356 = ptrtoint ptr %1275 to i64
  %1286 = add i64 %cusan_lowerV5356, 8
  %cusan_isInvalidRight5357 = icmp ugt i64 %1286, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160)
  %cusan_accessOff5358 = sub i64 %cusan_lowerV5356, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64)
  %cusan_isInvalidLeft5359 = icmp slt i64 %cusan_accessOff5358, 0
  %cusan_isInvalid5360 = or i1 %cusan_isInvalidRight5357, %cusan_isInvalidLeft5359
  br i1 %cusan_isInvalid5360, label %cusan_warn5361, label %mem.cont5362, !prof !19

mem.cont5362:                                     ; preds = %cusan_warn5361, %1284
  %1287 = load ptr, ptr %1275, align 8, !tbaa !667
  br i1 %1277, label %.loopexit83, label %.preheader.preheader, !dbg !702

.preheader.preheader:                             ; preds = %mem.cont5362
  br label %.preheader, !dbg !702

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont5424
  %1288 = phi i32 [ %1307, %mem.cont5424 ], [ %1282, %.preheader.preheader ]
  %1289 = phi float [ %1306, %mem.cont5424 ], [ %1283, %.preheader.preheader ]
  %1290 = phi i32 [ %1308, %mem.cont5424 ], [ 0, %.preheader.preheader ]
  %1291 = add nsw i32 %1290, %1285, !dbg !703
  %1292 = sext i32 %1291 to i64, !dbg !704
  %1293 = getelementptr inbounds float, ptr %1287, i64 %1292, !dbg !704
  %cusan_origPtrInt1466 = ptrtoint ptr %1287 to i64, !dbg !704
  %cusan_gepPtrInt1467 = ptrtoint ptr %1293 to i64, !dbg !704
  %cusan_isLocalShifted1468 = lshr i64 %cusan_origPtrInt1466, 48, !dbg !704
  %cusan_isLocal1469 = and i64 %cusan_isLocalShifted1468, 1, !dbg !704
  %cusan_dynOff1470 = mul i64 %cusan_isLocal1469, 8, !dbg !704
  %cusan_dynOff1471 = add i64 %cusan_dynOff1470, 41, !dbg !704
  %cusan_tagPart1472 = lshr i64 %cusan_origPtrInt1466, %cusan_dynOff1471, !dbg !704
  %cusan_tag1473 = and i64 %cusan_tagPart1472, 63, !dbg !704
  %cusan_shiftBaseSize1474 = add i64 %cusan_tag1473, 3, !dbg !704
  %cusan_leastBits1475 = xor i64 %cusan_origPtrInt1466, %cusan_gepPtrInt1467, !dbg !704
  %cusan_isInvalid1476 = lshr i64 %cusan_leastBits1475, %cusan_shiftBaseSize1474, !dbg !704
  %cusan_isInvalidCmp1477 = icmp ugt i64 %cusan_isInvalid1476, 0, !dbg !704
  %cusan_isInvalidZExt1478 = zext i1 %cusan_isInvalidCmp1477 to i64, !dbg !704
  %cusan_isInvalidShifted1479 = shl i64 %cusan_isInvalidZExt1478, 63, !dbg !704
  %cusan_newGEPInt1480 = or i64 %cusan_gepPtrInt1467, %cusan_isInvalidShifted1479, !dbg !704
  %cusan_newGEP1481 = inttoptr i64 %cusan_newGEPInt1480 to ptr, !dbg !704
  %cusan_ptrInt5363 = ptrtoint ptr %cusan_newGEP1481 to i64, !dbg !704
  %cusan_isInvalidPtr5364 = icmp uge i64 %cusan_ptrInt5363, -9223372036854775808, !dbg !704
  %cusan_rawPtrInt5365 = and i64 %cusan_ptrInt5363, -1152640029630136321, !dbg !704
  %cusan_rawPtr5366 = inttoptr i64 %cusan_rawPtrInt5365 to ptr, !dbg !704
  %cusan_isLocalShifted5367 = lshr i64 %cusan_ptrInt5363, 48, !dbg !704
  %cusan_isLocal5368 = and i64 %cusan_isLocalShifted5367, 1, !dbg !704
  %cusan_dynOff5369 = mul i64 %cusan_isLocal5368, 8, !dbg !704
  %cusan_dynOff5370 = add i64 %cusan_dynOff5369, 41, !dbg !704
  %cusan_ptrEpoch5371 = lshr i64 %cusan_ptrInt5363, 54, !dbg !704
  %cusan_ptrEpochCast5372 = trunc i64 %cusan_ptrEpoch5371 to i8, !dbg !704
  %cusan_isEpochInvalid5373 = icmp ugt i8 %cusan_ptrEpochCast5372, %cusan_epochRem, !dbg !704
  %cusan_isLocali15374 = trunc i64 %cusan_isLocal5368 to i1, !dbg !704
  %cusan_isEpochInvalidOrPtr5375 = and i1 %cusan_isEpochInvalid5373, %cusan_isLocali15374, !dbg !704
  %cusan_tagPart5376 = lshr i64 %cusan_ptrInt5363, %cusan_dynOff5370, !dbg !704
  %cusan_tag5377 = and i64 %cusan_tagPart5376, 63, !dbg !704
  %cusan_alignMask5378 = shl i64 8, %cusan_tag5377, !dbg !704
  %cusan_alignMask5379 = sub i64 %cusan_alignMask5378, 1, !dbg !704
  %cusan_alignMask5380 = xor i64 %cusan_alignMask5379, -1, !dbg !704
  %cusan_alignedPtrInt5381 = and i64 %cusan_rawPtrInt5365, %cusan_alignMask5380, !dbg !704
  %cusan_alignedPtr5382 = inttoptr i64 %cusan_alignedPtrInt5381 to ptr, !dbg !704
  %cusan_exactSize5383 = load i64, ptr %cusan_alignedPtr5382, align 8, !dbg !704
  %cusan_bound5384 = add i64 %cusan_rawPtrInt5365, 4, !dbg !704
  %cusan_sizeBound5385 = add i64 %cusan_alignedPtrInt5381, %cusan_exactSize5383, !dbg !704
  %cusan_isInvalid5386 = icmp ugt i64 %cusan_bound5384, %cusan_sizeBound5385, !dbg !704
  %cusan_accessOff5387 = sub i64 %cusan_rawPtrInt5365, %cusan_alignedPtrInt5381, !dbg !704
  %cusan_isInvalidLeft5388 = icmp slt i64 %cusan_accessOff5387, 8, !dbg !704
  %cusan_isInvalid5389 = or i1 %cusan_isInvalid5386, %cusan_isInvalidLeft5388, !dbg !704
  %cusan_isInvalidFinal5390 = or i1 %cusan_isInvalid5389, %cusan_isInvalidPtr5364, !dbg !704
  %cusan_isInvalidOrEpoch5391 = or i1 %cusan_isInvalidFinal5390, %cusan_isEpochInvalidOrPtr5375, !dbg !704
  br i1 %cusan_isInvalidOrEpoch5391, label %cusan_warn5392, label %mem.cont5393, !dbg !704, !prof !19

mem.cont5393:                                     ; preds = %cusan_warn5392, %.preheader
  %1294 = load float, ptr %cusan_rawPtr5366, align 4, !dbg !704, !tbaa !77, !cusan_instrumented !14
  %1295 = tail call noundef float @llvm.nvvm.fabs.f32(float %1294), !dbg !705
  %1296 = fcmp contract ogt float %1295, %1289, !dbg !710
  %1297 = select i1 %1296, float %1295, float %1289, !dbg !710
  %1298 = select i1 %1296, i32 %1291, i32 %1288, !dbg !710
  %1299 = or disjoint i32 %1290, 1, !dbg !711
  %1300 = add nsw i32 %1299, %1285, !dbg !703
  %1301 = sext i32 %1300 to i64, !dbg !704
  %1302 = getelementptr inbounds float, ptr %1287, i64 %1301, !dbg !704
  %cusan_origPtrInt1482 = ptrtoint ptr %1287 to i64, !dbg !704
  %cusan_gepPtrInt1483 = ptrtoint ptr %1302 to i64, !dbg !704
  %cusan_isLocalShifted1484 = lshr i64 %cusan_origPtrInt1482, 48, !dbg !704
  %cusan_isLocal1485 = and i64 %cusan_isLocalShifted1484, 1, !dbg !704
  %cusan_dynOff1486 = mul i64 %cusan_isLocal1485, 8, !dbg !704
  %cusan_dynOff1487 = add i64 %cusan_dynOff1486, 41, !dbg !704
  %cusan_tagPart1488 = lshr i64 %cusan_origPtrInt1482, %cusan_dynOff1487, !dbg !704
  %cusan_tag1489 = and i64 %cusan_tagPart1488, 63, !dbg !704
  %cusan_shiftBaseSize1490 = add i64 %cusan_tag1489, 3, !dbg !704
  %cusan_leastBits1491 = xor i64 %cusan_origPtrInt1482, %cusan_gepPtrInt1483, !dbg !704
  %cusan_isInvalid1492 = lshr i64 %cusan_leastBits1491, %cusan_shiftBaseSize1490, !dbg !704
  %cusan_isInvalidCmp1493 = icmp ugt i64 %cusan_isInvalid1492, 0, !dbg !704
  %cusan_isInvalidZExt1494 = zext i1 %cusan_isInvalidCmp1493 to i64, !dbg !704
  %cusan_isInvalidShifted1495 = shl i64 %cusan_isInvalidZExt1494, 63, !dbg !704
  %cusan_newGEPInt1496 = or i64 %cusan_gepPtrInt1483, %cusan_isInvalidShifted1495, !dbg !704
  %cusan_newGEP1497 = inttoptr i64 %cusan_newGEPInt1496 to ptr, !dbg !704
  %cusan_ptrInt5394 = ptrtoint ptr %cusan_newGEP1497 to i64, !dbg !704
  %cusan_isInvalidPtr5395 = icmp uge i64 %cusan_ptrInt5394, -9223372036854775808, !dbg !704
  %cusan_rawPtrInt5396 = and i64 %cusan_ptrInt5394, -1152640029630136321, !dbg !704
  %cusan_rawPtr5397 = inttoptr i64 %cusan_rawPtrInt5396 to ptr, !dbg !704
  %cusan_isLocalShifted5398 = lshr i64 %cusan_ptrInt5394, 48, !dbg !704
  %cusan_isLocal5399 = and i64 %cusan_isLocalShifted5398, 1, !dbg !704
  %cusan_dynOff5400 = mul i64 %cusan_isLocal5399, 8, !dbg !704
  %cusan_dynOff5401 = add i64 %cusan_dynOff5400, 41, !dbg !704
  %cusan_ptrEpoch5402 = lshr i64 %cusan_ptrInt5394, 54, !dbg !704
  %cusan_ptrEpochCast5403 = trunc i64 %cusan_ptrEpoch5402 to i8, !dbg !704
  %cusan_isEpochInvalid5404 = icmp ugt i8 %cusan_ptrEpochCast5403, %cusan_epochRem, !dbg !704
  %cusan_isLocali15405 = trunc i64 %cusan_isLocal5399 to i1, !dbg !704
  %cusan_isEpochInvalidOrPtr5406 = and i1 %cusan_isEpochInvalid5404, %cusan_isLocali15405, !dbg !704
  %cusan_tagPart5407 = lshr i64 %cusan_ptrInt5394, %cusan_dynOff5401, !dbg !704
  %cusan_tag5408 = and i64 %cusan_tagPart5407, 63, !dbg !704
  %cusan_alignMask5409 = shl i64 8, %cusan_tag5408, !dbg !704
  %cusan_alignMask5410 = sub i64 %cusan_alignMask5409, 1, !dbg !704
  %cusan_alignMask5411 = xor i64 %cusan_alignMask5410, -1, !dbg !704
  %cusan_alignedPtrInt5412 = and i64 %cusan_rawPtrInt5396, %cusan_alignMask5411, !dbg !704
  %cusan_alignedPtr5413 = inttoptr i64 %cusan_alignedPtrInt5412 to ptr, !dbg !704
  %cusan_exactSize5414 = load i64, ptr %cusan_alignedPtr5413, align 8, !dbg !704
  %cusan_bound5415 = add i64 %cusan_rawPtrInt5396, 4, !dbg !704
  %cusan_sizeBound5416 = add i64 %cusan_alignedPtrInt5412, %cusan_exactSize5414, !dbg !704
  %cusan_isInvalid5417 = icmp ugt i64 %cusan_bound5415, %cusan_sizeBound5416, !dbg !704
  %cusan_accessOff5418 = sub i64 %cusan_rawPtrInt5396, %cusan_alignedPtrInt5412, !dbg !704
  %cusan_isInvalidLeft5419 = icmp slt i64 %cusan_accessOff5418, 8, !dbg !704
  %cusan_isInvalid5420 = or i1 %cusan_isInvalid5417, %cusan_isInvalidLeft5419, !dbg !704
  %cusan_isInvalidFinal5421 = or i1 %cusan_isInvalid5420, %cusan_isInvalidPtr5395, !dbg !704
  %cusan_isInvalidOrEpoch5422 = or i1 %cusan_isInvalidFinal5421, %cusan_isEpochInvalidOrPtr5406, !dbg !704
  br i1 %cusan_isInvalidOrEpoch5422, label %cusan_warn5423, label %mem.cont5424, !dbg !704, !prof !19

mem.cont5424:                                     ; preds = %cusan_warn5423, %mem.cont5393
  %1303 = load float, ptr %cusan_rawPtr5397, align 4, !dbg !704, !tbaa !77, !cusan_instrumented !14
  %1304 = tail call noundef float @llvm.nvvm.fabs.f32(float %1303), !dbg !705
  %1305 = fcmp contract ogt float %1304, %1297, !dbg !710
  %1306 = select i1 %1305, float %1304, float %1297, !dbg !710
  %1307 = select i1 %1305, i32 %1300, i32 %1298, !dbg !710
  %1308 = add nuw i32 %1290, 2, !dbg !711
  %1309 = icmp eq i32 %1308, %1278, !dbg !702
  br i1 %1309, label %.loopexit83.loopexit, label %.preheader, !dbg !702, !llvm.loop !712

.loopexit83.loopexit:                             ; preds = %mem.cont5424
  br label %.loopexit83, !dbg !702

.loopexit83:                                      ; preds = %.loopexit83.loopexit, %mem.cont5362
  %1310 = phi float [ poison, %mem.cont5362 ], [ %1306, %.loopexit83.loopexit ]
  %1311 = phi i32 [ poison, %mem.cont5362 ], [ %1307, %.loopexit83.loopexit ]
  %1312 = phi i32 [ %1282, %mem.cont5362 ], [ %1307, %.loopexit83.loopexit ]
  %1313 = phi float [ %1283, %mem.cont5362 ], [ %1306, %.loopexit83.loopexit ]
  %1314 = phi i32 [ 0, %mem.cont5362 ], [ %1278, %.loopexit83.loopexit ]
  br i1 %1279, label %1324, label %1315, !dbg !702

1315:                                             ; preds = %.loopexit83
  %1316 = add nsw i32 %1314, %1285, !dbg !703
  %1317 = sext i32 %1316 to i64, !dbg !704
  %1318 = getelementptr inbounds float, ptr %1287, i64 %1317, !dbg !704
  %cusan_origPtrInt1498 = ptrtoint ptr %1287 to i64, !dbg !704
  %cusan_gepPtrInt1499 = ptrtoint ptr %1318 to i64, !dbg !704
  %cusan_isLocalShifted1500 = lshr i64 %cusan_origPtrInt1498, 48, !dbg !704
  %cusan_isLocal1501 = and i64 %cusan_isLocalShifted1500, 1, !dbg !704
  %cusan_dynOff1502 = mul i64 %cusan_isLocal1501, 8, !dbg !704
  %cusan_dynOff1503 = add i64 %cusan_dynOff1502, 41, !dbg !704
  %cusan_tagPart1504 = lshr i64 %cusan_origPtrInt1498, %cusan_dynOff1503, !dbg !704
  %cusan_tag1505 = and i64 %cusan_tagPart1504, 63, !dbg !704
  %cusan_shiftBaseSize1506 = add i64 %cusan_tag1505, 3, !dbg !704
  %cusan_leastBits1507 = xor i64 %cusan_origPtrInt1498, %cusan_gepPtrInt1499, !dbg !704
  %cusan_isInvalid1508 = lshr i64 %cusan_leastBits1507, %cusan_shiftBaseSize1506, !dbg !704
  %cusan_isInvalidCmp1509 = icmp ugt i64 %cusan_isInvalid1508, 0, !dbg !704
  %cusan_isInvalidZExt1510 = zext i1 %cusan_isInvalidCmp1509 to i64, !dbg !704
  %cusan_isInvalidShifted1511 = shl i64 %cusan_isInvalidZExt1510, 63, !dbg !704
  %cusan_newGEPInt1512 = or i64 %cusan_gepPtrInt1499, %cusan_isInvalidShifted1511, !dbg !704
  %cusan_newGEP1513 = inttoptr i64 %cusan_newGEPInt1512 to ptr, !dbg !704
  %cusan_ptrInt5425 = ptrtoint ptr %cusan_newGEP1513 to i64, !dbg !704
  %cusan_isInvalidPtr5426 = icmp uge i64 %cusan_ptrInt5425, -9223372036854775808, !dbg !704
  %cusan_rawPtrInt5427 = and i64 %cusan_ptrInt5425, -1152640029630136321, !dbg !704
  %cusan_rawPtr5428 = inttoptr i64 %cusan_rawPtrInt5427 to ptr, !dbg !704
  %cusan_isLocalShifted5429 = lshr i64 %cusan_ptrInt5425, 48, !dbg !704
  %cusan_isLocal5430 = and i64 %cusan_isLocalShifted5429, 1, !dbg !704
  %cusan_dynOff5431 = mul i64 %cusan_isLocal5430, 8, !dbg !704
  %cusan_dynOff5432 = add i64 %cusan_dynOff5431, 41, !dbg !704
  %cusan_ptrEpoch5433 = lshr i64 %cusan_ptrInt5425, 54, !dbg !704
  %cusan_ptrEpochCast5434 = trunc i64 %cusan_ptrEpoch5433 to i8, !dbg !704
  %cusan_isEpochInvalid5435 = icmp ugt i8 %cusan_ptrEpochCast5434, %cusan_epochRem, !dbg !704
  %cusan_isLocali15436 = trunc i64 %cusan_isLocal5430 to i1, !dbg !704
  %cusan_isEpochInvalidOrPtr5437 = and i1 %cusan_isEpochInvalid5435, %cusan_isLocali15436, !dbg !704
  %cusan_tagPart5438 = lshr i64 %cusan_ptrInt5425, %cusan_dynOff5432, !dbg !704
  %cusan_tag5439 = and i64 %cusan_tagPart5438, 63, !dbg !704
  %cusan_alignMask5440 = shl i64 8, %cusan_tag5439, !dbg !704
  %cusan_alignMask5441 = sub i64 %cusan_alignMask5440, 1, !dbg !704
  %cusan_alignMask5442 = xor i64 %cusan_alignMask5441, -1, !dbg !704
  %cusan_alignedPtrInt5443 = and i64 %cusan_rawPtrInt5427, %cusan_alignMask5442, !dbg !704
  %cusan_alignedPtr5444 = inttoptr i64 %cusan_alignedPtrInt5443 to ptr, !dbg !704
  %cusan_exactSize5445 = load i64, ptr %cusan_alignedPtr5444, align 8, !dbg !704
  %cusan_bound5446 = add i64 %cusan_rawPtrInt5427, 4, !dbg !704
  %cusan_sizeBound5447 = add i64 %cusan_alignedPtrInt5443, %cusan_exactSize5445, !dbg !704
  %cusan_isInvalid5448 = icmp ugt i64 %cusan_bound5446, %cusan_sizeBound5447, !dbg !704
  %cusan_accessOff5449 = sub i64 %cusan_rawPtrInt5427, %cusan_alignedPtrInt5443, !dbg !704
  %cusan_isInvalidLeft5450 = icmp slt i64 %cusan_accessOff5449, 8, !dbg !704
  %cusan_isInvalid5451 = or i1 %cusan_isInvalid5448, %cusan_isInvalidLeft5450, !dbg !704
  %cusan_isInvalidFinal5452 = or i1 %cusan_isInvalid5451, %cusan_isInvalidPtr5426, !dbg !704
  %cusan_isInvalidOrEpoch5453 = or i1 %cusan_isInvalidFinal5452, %cusan_isEpochInvalidOrPtr5437, !dbg !704
  br i1 %cusan_isInvalidOrEpoch5453, label %cusan_warn5454, label %mem.cont5455, !dbg !704, !prof !19

mem.cont5455:                                     ; preds = %cusan_warn5454, %1315
  %1319 = load float, ptr %cusan_rawPtr5428, align 4, !dbg !704, !tbaa !77, !cusan_instrumented !14
  %1320 = tail call noundef float @llvm.nvvm.fabs.f32(float %1319), !dbg !705
  %1321 = fcmp contract ogt float %1320, %1313, !dbg !710
  %1322 = select i1 %1321, float %1320, float %1313, !dbg !710
  %1323 = select i1 %1321, i32 %1316, i32 %1312, !dbg !710
  br label %1324, !dbg !714

1324:                                             ; preds = %mem.cont5455, %.loopexit83, %1280
  %1325 = phi float [ %1283, %1280 ], [ %1310, %.loopexit83 ], [ %1322, %mem.cont5455 ], !dbg !73
  %1326 = phi i32 [ %1282, %1280 ], [ %1311, %.loopexit83 ], [ %1323, %mem.cont5455 ], !dbg !73
  %1327 = zext nneg i32 %1281 to i64, !dbg !714
  %1328 = getelementptr inbounds nuw [131 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr), i64 0, i64 %1327, !dbg !714
  %cusan_lowerV5456 = ptrtoint ptr %1328 to i64, !dbg !715
  %1329 = add i64 %cusan_lowerV5456, 4, !dbg !715
  %cusan_isInvalidRight5457 = icmp ugt i64 %1329, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr) to i64), i64 524), !dbg !715
  %cusan_accessOff5458 = sub i64 %cusan_lowerV5456, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr) to i64), !dbg !715
  %cusan_isInvalidLeft5459 = icmp slt i64 %cusan_accessOff5458, 0, !dbg !715
  %cusan_isInvalid5460 = or i1 %cusan_isInvalidRight5457, %cusan_isInvalidLeft5459, !dbg !715
  br i1 %cusan_isInvalid5460, label %cusan_warn5461, label %mem.cont5462, !dbg !715, !prof !19

mem.cont5462:                                     ; preds = %cusan_warn5461, %1324
  store i32 %1326, ptr %1328, align 4, !dbg !715, !tbaa !50
  %1330 = getelementptr inbounds nuw [131 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr), i64 0, i64 %1327, !dbg !716
  %cusan_lowerV5463 = ptrtoint ptr %1330 to i64, !dbg !717
  %1331 = add i64 %cusan_lowerV5463, 4, !dbg !717
  %cusan_isInvalidRight5464 = icmp ugt i64 %1331, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr) to i64), i64 524), !dbg !717
  %cusan_accessOff5465 = sub i64 %cusan_lowerV5463, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr) to i64), !dbg !717
  %cusan_isInvalidLeft5466 = icmp slt i64 %cusan_accessOff5465, 0, !dbg !717
  %cusan_isInvalid5467 = or i1 %cusan_isInvalidRight5464, %cusan_isInvalidLeft5466, !dbg !717
  br i1 %cusan_isInvalid5467, label %cusan_warn5468, label %mem.cont5469, !dbg !717, !prof !19

mem.cont5469:                                     ; preds = %cusan_warn5468, %mem.cont5462
  store float %1325, ptr %1330, align 4, !dbg !717, !tbaa !77
  %1332 = add nuw nsw i32 %1281, 256, !dbg !718
  %1333 = icmp slt i32 %1332, %1203, !dbg !699
  br i1 %1333, label %1280, label %.loopexit84.loopexit, !dbg !700, !llvm.loop !719

.loopexit84.loopexit:                             ; preds = %mem.cont5469
  br label %.loopexit84, !dbg !721

.loopexit84:                                      ; preds = %.loopexit84.loopexit, %.loopexit87
  tail call void @llvm.nvvm.barrier0(), !dbg !721
  br i1 %983, label %1334, label %1424, !dbg !722

1334:                                             ; preds = %.loopexit84
  %1335 = icmp sgt i32 %1203, 0, !dbg !723
  br i1 %1335, label %1336, label %1393, !dbg !724

1336:                                             ; preds = %1334
  %1337 = and i32 %1203, 1, !dbg !724
  %1338 = icmp eq i32 %1203, 1, !dbg !724
  br i1 %1338, label %1375, label %1339, !dbg !724

1339:                                             ; preds = %1336
  %1340 = and i32 %1203, 2147483646, !dbg !724
  br label %1341, !dbg !724

1341:                                             ; preds = %1367, %1339
  %1342 = phi i32 [ 0, %1339 ], [ %1369, %1367 ]
  %1343 = phi float [ 0.000000e+00, %1339 ], [ %1368, %1367 ]
  %1344 = phi i32 [ 0, %1339 ], [ %1370, %1367 ]
  %1345 = zext nneg i32 %1344 to i64, !dbg !725
  %1346 = getelementptr inbounds nuw [131 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr), i64 0, i64 %1345, !dbg !725
  %cusan_lowerV5470 = ptrtoint ptr %1346 to i64, !dbg !725
  %1347 = add i64 %cusan_lowerV5470, 4, !dbg !725
  %cusan_isInvalidRight5471 = icmp ugt i64 %1347, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr) to i64), i64 524), !dbg !725
  %cusan_accessOff5472 = sub i64 %cusan_lowerV5470, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr) to i64), !dbg !725
  %cusan_isInvalidLeft5473 = icmp slt i64 %cusan_accessOff5472, 0, !dbg !725
  %cusan_isInvalid5474 = or i1 %cusan_isInvalidRight5471, %cusan_isInvalidLeft5473, !dbg !725
  br i1 %cusan_isInvalid5474, label %cusan_warn5475, label %mem.cont5476, !dbg !725, !prof !19

mem.cont5476:                                     ; preds = %cusan_warn5475, %1341
  %1348 = load float, ptr %1346, align 4, !dbg !725, !tbaa !77
  %1349 = fcmp contract ogt float %1348, %1343, !dbg !726
  br i1 %1349, label %1350, label %1354, !dbg !726

1350:                                             ; preds = %mem.cont5476
  %1351 = getelementptr inbounds nuw [131 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr), i64 0, i64 %1345
  %cusan_lowerV5477 = ptrtoint ptr %1351 to i64, !dbg !727
  %1352 = add i64 %cusan_lowerV5477, 4, !dbg !727
  %cusan_isInvalidRight5478 = icmp ugt i64 %1352, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr) to i64), i64 524), !dbg !727
  %cusan_accessOff5479 = sub i64 %cusan_lowerV5477, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr) to i64), !dbg !727
  %cusan_isInvalidLeft5480 = icmp slt i64 %cusan_accessOff5479, 0, !dbg !727
  %cusan_isInvalid5481 = or i1 %cusan_isInvalidRight5478, %cusan_isInvalidLeft5480, !dbg !727
  br i1 %cusan_isInvalid5481, label %cusan_warn5482, label %mem.cont5483, !dbg !727, !prof !19

mem.cont5483:                                     ; preds = %cusan_warn5482, %1350
  %1353 = load i32, ptr %1351, align 4, !dbg !727, !tbaa !50
  br label %1354, !dbg !728

1354:                                             ; preds = %mem.cont5483, %mem.cont5476
  %1355 = phi float [ %1348, %mem.cont5483 ], [ %1343, %mem.cont5476 ], !dbg !73
  %1356 = phi i32 [ %1353, %mem.cont5483 ], [ %1342, %mem.cont5476 ], !dbg !73
  %1357 = or disjoint i32 %1344, 1, !dbg !729
  %1358 = zext nneg i32 %1357 to i64, !dbg !725
  %1359 = getelementptr inbounds nuw [131 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr), i64 0, i64 %1358, !dbg !725
  %cusan_lowerV5484 = ptrtoint ptr %1359 to i64, !dbg !725
  %1360 = add i64 %cusan_lowerV5484, 4, !dbg !725
  %cusan_isInvalidRight5485 = icmp ugt i64 %1360, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr) to i64), i64 524), !dbg !725
  %cusan_accessOff5486 = sub i64 %cusan_lowerV5484, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr) to i64), !dbg !725
  %cusan_isInvalidLeft5487 = icmp slt i64 %cusan_accessOff5486, 0, !dbg !725
  %cusan_isInvalid5488 = or i1 %cusan_isInvalidRight5485, %cusan_isInvalidLeft5487, !dbg !725
  br i1 %cusan_isInvalid5488, label %cusan_warn5489, label %mem.cont5490, !dbg !725, !prof !19

mem.cont5490:                                     ; preds = %cusan_warn5489, %1354
  %1361 = load float, ptr %1359, align 4, !dbg !725, !tbaa !77
  %1362 = fcmp contract ogt float %1361, %1355, !dbg !726
  br i1 %1362, label %1363, label %1367, !dbg !726

1363:                                             ; preds = %mem.cont5490
  %1364 = getelementptr inbounds nuw [131 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr), i64 0, i64 %1358
  %cusan_lowerV5491 = ptrtoint ptr %1364 to i64, !dbg !727
  %1365 = add i64 %cusan_lowerV5491, 4, !dbg !727
  %cusan_isInvalidRight5492 = icmp ugt i64 %1365, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr) to i64), i64 524), !dbg !727
  %cusan_accessOff5493 = sub i64 %cusan_lowerV5491, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr) to i64), !dbg !727
  %cusan_isInvalidLeft5494 = icmp slt i64 %cusan_accessOff5493, 0, !dbg !727
  %cusan_isInvalid5495 = or i1 %cusan_isInvalidRight5492, %cusan_isInvalidLeft5494, !dbg !727
  br i1 %cusan_isInvalid5495, label %cusan_warn5496, label %mem.cont5497, !dbg !727, !prof !19

mem.cont5497:                                     ; preds = %cusan_warn5496, %1363
  %1366 = load i32, ptr %1364, align 4, !dbg !727, !tbaa !50
  br label %1367, !dbg !728

1367:                                             ; preds = %mem.cont5497, %mem.cont5490
  %1368 = phi float [ %1361, %mem.cont5497 ], [ %1355, %mem.cont5490 ], !dbg !73
  %1369 = phi i32 [ %1366, %mem.cont5497 ], [ %1356, %mem.cont5490 ], !dbg !73
  %1370 = add nuw i32 %1344, 2, !dbg !729
  %1371 = icmp eq i32 %1370, %1340, !dbg !724
  br i1 %1371, label %1372, label %1341, !dbg !724, !llvm.loop !730

1372:                                             ; preds = %1367
  %.lcssa230 = phi float [ %1368, %1367 ], !dbg !73
  %.lcssa = phi i32 [ %1369, %1367 ], !dbg !73
  %1373 = and i32 %1203, 2147483646, !dbg !724
  %1374 = zext nneg i32 %1373 to i64, !dbg !725
  br label %1375, !dbg !726

1375:                                             ; preds = %1372, %1336
  %1376 = phi i32 [ poison, %1336 ], [ %.lcssa, %1372 ]
  %1377 = phi i32 [ 0, %1336 ], [ %.lcssa, %1372 ]
  %1378 = phi float [ 0.000000e+00, %1336 ], [ %.lcssa230, %1372 ]
  %1379 = phi i64 [ 0, %1336 ], [ %1374, %1372 ]
  %1380 = icmp eq i32 %1337, 0, !dbg !726
  br i1 %1380, label %1390, label %1381, !dbg !726

1381:                                             ; preds = %1375
  %1382 = getelementptr inbounds nuw [131 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr), i64 0, i64 %1379, !dbg !725
  %cusan_lowerV5498 = ptrtoint ptr %1382 to i64, !dbg !725
  %1383 = add i64 %cusan_lowerV5498, 4, !dbg !725
  %cusan_isInvalidRight5499 = icmp ugt i64 %1383, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr) to i64), i64 524), !dbg !725
  %cusan_accessOff5500 = sub i64 %cusan_lowerV5498, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_val to ptr) to i64), !dbg !725
  %cusan_isInvalidLeft5501 = icmp slt i64 %cusan_accessOff5500, 0, !dbg !725
  %cusan_isInvalid5502 = or i1 %cusan_isInvalidRight5499, %cusan_isInvalidLeft5501, !dbg !725
  br i1 %cusan_isInvalid5502, label %cusan_warn5503, label %mem.cont5504, !dbg !725, !prof !19

mem.cont5504:                                     ; preds = %cusan_warn5503, %1381
  %1384 = load float, ptr %1382, align 4, !dbg !725, !tbaa !77
  %1385 = fcmp contract ogt float %1384, %1378, !dbg !726
  br i1 %1385, label %1386, label %1390, !dbg !726

1386:                                             ; preds = %mem.cont5504
  %1387 = getelementptr inbounds nuw [131 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr), i64 0, i64 %1379
  %cusan_lowerV5505 = ptrtoint ptr %1387 to i64, !dbg !727
  %1388 = add i64 %cusan_lowerV5505, 4, !dbg !727
  %cusan_isInvalidRight5506 = icmp ugt i64 %1388, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr) to i64), i64 524), !dbg !727
  %cusan_accessOff5507 = sub i64 %cusan_lowerV5505, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ6kernelvE11par_max_coo to ptr) to i64), !dbg !727
  %cusan_isInvalidLeft5508 = icmp slt i64 %cusan_accessOff5507, 0, !dbg !727
  %cusan_isInvalid5509 = or i1 %cusan_isInvalidRight5506, %cusan_isInvalidLeft5508, !dbg !727
  br i1 %cusan_isInvalid5509, label %cusan_warn5510, label %mem.cont5511, !dbg !727, !prof !19

mem.cont5511:                                     ; preds = %cusan_warn5510, %1386
  %1389 = load i32, ptr %1387, align 4, !dbg !727, !tbaa !50
  br label %1390, !dbg !728

1390:                                             ; preds = %mem.cont5511, %mem.cont5504, %1375
  %1391 = phi i32 [ %1376, %1375 ], [ %1389, %mem.cont5511 ], [ %1377, %mem.cont5504 ], !dbg !73
  %.fr = freeze i32 %1391, !dbg !732
  %1392 = add i32 %.fr, 1, !dbg !732
  br label %1393, !dbg !732

1393:                                             ; preds = %1390, %1334
  %1394 = phi i32 [ 1, %1334 ], [ %1392, %1390 ], !dbg !73
  %1395 = sdiv i32 %1394, %1203, !dbg !733
  %1396 = mul i32 %1395, %1203, !dbg !734
  %1397 = sub i32 %1394, %1396, !dbg !734
  %1398 = icmp eq i32 %1394, %1396, !dbg !735
  %1399 = select i1 %1398, i32 %1203, i32 %1397, !dbg !735
  %1400 = sext i1 %1398 to i32, !dbg !735
  %cusan_isInvalidRight5512 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520), !dbg !736
  %cusan_isInvalidLeft5513 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0, !dbg !736
  %cusan_isInvalid5514 = or i1 %cusan_isInvalidRight5512, %cusan_isInvalidLeft5513, !dbg !736
  br i1 %cusan_isInvalid5514, label %cusan_warn5515, label %mem.cont5516, !dbg !736, !prof !19

mem.cont5516:                                     ; preds = %cusan_warn5515, %1393
  %1401 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204), align 4, !dbg !736, !tbaa !66
  %1402 = sub i32 %1157, %112, !dbg !737
  %1403 = sub i32 %1402, %1401, !dbg !738
  %1404 = add i32 %1403, %1399, !dbg !738
  %cusan_isInvalidRight5517 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520), !dbg !739
  %cusan_isInvalidLeft5518 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0, !dbg !739
  %cusan_isInvalid5519 = or i1 %cusan_isInvalidRight5517, %cusan_isInvalidLeft5518, !dbg !739
  br i1 %cusan_isInvalid5519, label %cusan_warn5520, label %mem.cont5521, !dbg !739, !prof !19

mem.cont5521:                                     ; preds = %cusan_warn5520, %mem.cont5516
  %1405 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16), align 8, !dbg !739, !tbaa !43
  %1406 = mul nsw i32 %1405, %109, !dbg !740
  %1407 = add nsw i32 %1406, %15, !dbg !741
  %cusan_ptrInt5522 = ptrtoint ptr %cusan_newGEP377 to i64, !dbg !742
  %cusan_isInvalidPtr5523 = icmp uge i64 %cusan_ptrInt5522, -9223372036854775808, !dbg !742
  %cusan_rawPtrInt5524 = and i64 %cusan_ptrInt5522, -1152640029630136321, !dbg !742
  %cusan_rawPtr5525 = inttoptr i64 %cusan_rawPtrInt5524 to ptr, !dbg !742
  %cusan_isLocalShifted5526 = lshr i64 %cusan_ptrInt5522, 48, !dbg !742
  %cusan_isLocal5527 = and i64 %cusan_isLocalShifted5526, 1, !dbg !742
  %cusan_dynOff5528 = mul i64 %cusan_isLocal5527, 8, !dbg !742
  %cusan_dynOff5529 = add i64 %cusan_dynOff5528, 41, !dbg !742
  %cusan_ptrEpoch5530 = lshr i64 %cusan_ptrInt5522, 54, !dbg !742
  %cusan_ptrEpochCast5531 = trunc i64 %cusan_ptrEpoch5530 to i8, !dbg !742
  %cusan_isEpochInvalid5532 = icmp ugt i8 %cusan_ptrEpochCast5531, %cusan_epochRem, !dbg !742
  %cusan_isLocali15533 = trunc i64 %cusan_isLocal5527 to i1, !dbg !742
  %cusan_isEpochInvalidOrPtr5534 = and i1 %cusan_isEpochInvalid5532, %cusan_isLocali15533, !dbg !742
  %cusan_tagPart5535 = lshr i64 %cusan_ptrInt5522, %cusan_dynOff5529, !dbg !742
  %cusan_tag5536 = and i64 %cusan_tagPart5535, 63, !dbg !742
  %cusan_alignMask5537 = shl i64 8, %cusan_tag5536, !dbg !742
  %cusan_alignMask5538 = sub i64 %cusan_alignMask5537, 1, !dbg !742
  %cusan_alignMask5539 = xor i64 %cusan_alignMask5538, -1, !dbg !742
  %cusan_alignedPtrInt5540 = and i64 %cusan_rawPtrInt5524, %cusan_alignMask5539, !dbg !742
  %cusan_alignedPtr5541 = inttoptr i64 %cusan_alignedPtrInt5540 to ptr, !dbg !742
  %cusan_exactSize5542 = load i64, ptr %cusan_alignedPtr5541, align 8, !dbg !742
  %cusan_bound5543 = add i64 %cusan_rawPtrInt5524, 4, !dbg !742
  %cusan_sizeBound5544 = add i64 %cusan_alignedPtrInt5540, %cusan_exactSize5542, !dbg !742
  %cusan_isInvalid5545 = icmp ugt i64 %cusan_bound5543, %cusan_sizeBound5544, !dbg !742
  %cusan_accessOff5546 = sub i64 %cusan_rawPtrInt5524, %cusan_alignedPtrInt5540, !dbg !742
  %cusan_isInvalidLeft5547 = icmp slt i64 %cusan_accessOff5546, 8, !dbg !742
  %cusan_isInvalid5548 = or i1 %cusan_isInvalid5545, %cusan_isInvalidLeft5547, !dbg !742
  %cusan_isInvalidFinal5549 = or i1 %cusan_isInvalid5548, %cusan_isInvalidPtr5523, !dbg !742
  %cusan_isInvalidOrEpoch5550 = or i1 %cusan_isInvalidFinal5549, %cusan_isEpochInvalidOrPtr5534, !dbg !742
  br i1 %cusan_isInvalidOrEpoch5550, label %cusan_warn5551, label %mem.cont5552, !dbg !742, !prof !19

mem.cont5552:                                     ; preds = %cusan_warn5551, %mem.cont5521
  %1408 = load i32, ptr %cusan_rawPtr5525, align 4, !dbg !742, !tbaa !50, !cusan_instrumented !14
  %1409 = add nsw i32 %1404, %1408, !dbg !743
  %1410 = getelementptr inbounds nuw i8, ptr %104, i64 16, !dbg !744
  %cusan_lowerV5553 = ptrtoint ptr %1410 to i64, !dbg !744
  %1411 = add i64 %cusan_lowerV5553, 8, !dbg !744
  %cusan_isInvalidRight5554 = icmp ugt i64 %1411, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !744
  %cusan_accessOff5555 = sub i64 %cusan_lowerV5553, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !744
  %cusan_isInvalidLeft5556 = icmp slt i64 %cusan_accessOff5555, 0, !dbg !744
  %cusan_isInvalid5557 = or i1 %cusan_isInvalidRight5554, %cusan_isInvalidLeft5556, !dbg !744
  br i1 %cusan_isInvalid5557, label %cusan_warn5558, label %mem.cont5559, !dbg !744, !prof !19

mem.cont5559:                                     ; preds = %cusan_warn5558, %mem.cont5552
  %1412 = load ptr, ptr %1410, align 8, !dbg !744, !tbaa !52
  %1413 = sext i32 %1407 to i64, !dbg !745
  %1414 = getelementptr inbounds i32, ptr %1412, i64 %1413, !dbg !745
  %cusan_origPtrInt1514 = ptrtoint ptr %1412 to i64, !dbg !746
  %cusan_gepPtrInt1515 = ptrtoint ptr %1414 to i64, !dbg !746
  %cusan_isLocalShifted1516 = lshr i64 %cusan_origPtrInt1514, 48, !dbg !746
  %cusan_isLocal1517 = and i64 %cusan_isLocalShifted1516, 1, !dbg !746
  %cusan_dynOff1518 = mul i64 %cusan_isLocal1517, 8, !dbg !746
  %cusan_dynOff1519 = add i64 %cusan_dynOff1518, 41, !dbg !746
  %cusan_tagPart1520 = lshr i64 %cusan_origPtrInt1514, %cusan_dynOff1519, !dbg !746
  %cusan_tag1521 = and i64 %cusan_tagPart1520, 63, !dbg !746
  %cusan_shiftBaseSize1522 = add i64 %cusan_tag1521, 3, !dbg !746
  %cusan_leastBits1523 = xor i64 %cusan_origPtrInt1514, %cusan_gepPtrInt1515, !dbg !746
  %cusan_isInvalid1524 = lshr i64 %cusan_leastBits1523, %cusan_shiftBaseSize1522, !dbg !746
  %cusan_isInvalidCmp1525 = icmp ugt i64 %cusan_isInvalid1524, 0, !dbg !746
  %cusan_isInvalidZExt1526 = zext i1 %cusan_isInvalidCmp1525 to i64, !dbg !746
  %cusan_isInvalidShifted1527 = shl i64 %cusan_isInvalidZExt1526, 63, !dbg !746
  %cusan_newGEPInt1528 = or i64 %cusan_gepPtrInt1515, %cusan_isInvalidShifted1527, !dbg !746
  %cusan_newGEP1529 = inttoptr i64 %cusan_newGEPInt1528 to ptr, !dbg !746
  %cusan_ptrInt5560 = ptrtoint ptr %cusan_newGEP1529 to i64, !dbg !746
  %cusan_isInvalidPtr5561 = icmp uge i64 %cusan_ptrInt5560, -9223372036854775808, !dbg !746
  %cusan_rawPtrInt5562 = and i64 %cusan_ptrInt5560, -1152640029630136321, !dbg !746
  %cusan_rawPtr5563 = inttoptr i64 %cusan_rawPtrInt5562 to ptr, !dbg !746
  %cusan_isLocalShifted5564 = lshr i64 %cusan_ptrInt5560, 48, !dbg !746
  %cusan_isLocal5565 = and i64 %cusan_isLocalShifted5564, 1, !dbg !746
  %cusan_dynOff5566 = mul i64 %cusan_isLocal5565, 8, !dbg !746
  %cusan_dynOff5567 = add i64 %cusan_dynOff5566, 41, !dbg !746
  %cusan_ptrEpoch5568 = lshr i64 %cusan_ptrInt5560, 54, !dbg !746
  %cusan_ptrEpochCast5569 = trunc i64 %cusan_ptrEpoch5568 to i8, !dbg !746
  %cusan_isEpochInvalid5570 = icmp ugt i8 %cusan_ptrEpochCast5569, %cusan_epochRem, !dbg !746
  %cusan_isLocali15571 = trunc i64 %cusan_isLocal5565 to i1, !dbg !746
  %cusan_isEpochInvalidOrPtr5572 = and i1 %cusan_isEpochInvalid5570, %cusan_isLocali15571, !dbg !746
  %cusan_tagPart5573 = lshr i64 %cusan_ptrInt5560, %cusan_dynOff5567, !dbg !746
  %cusan_tag5574 = and i64 %cusan_tagPart5573, 63, !dbg !746
  %cusan_alignMask5575 = shl i64 8, %cusan_tag5574, !dbg !746
  %cusan_alignMask5576 = sub i64 %cusan_alignMask5575, 1, !dbg !746
  %cusan_alignMask5577 = xor i64 %cusan_alignMask5576, -1, !dbg !746
  %cusan_alignedPtrInt5578 = and i64 %cusan_rawPtrInt5562, %cusan_alignMask5577, !dbg !746
  %cusan_alignedPtr5579 = inttoptr i64 %cusan_alignedPtrInt5578 to ptr, !dbg !746
  %cusan_exactSize5580 = load i64, ptr %cusan_alignedPtr5579, align 8, !dbg !746
  %cusan_bound5581 = add i64 %cusan_rawPtrInt5562, 4, !dbg !746
  %cusan_sizeBound5582 = add i64 %cusan_alignedPtrInt5578, %cusan_exactSize5580, !dbg !746
  %cusan_isInvalid5583 = icmp ugt i64 %cusan_bound5581, %cusan_sizeBound5582, !dbg !746
  %cusan_accessOff5584 = sub i64 %cusan_rawPtrInt5562, %cusan_alignedPtrInt5578, !dbg !746
  %cusan_isInvalidLeft5585 = icmp slt i64 %cusan_accessOff5584, 8, !dbg !746
  %cusan_isInvalid5586 = or i1 %cusan_isInvalid5583, %cusan_isInvalidLeft5585, !dbg !746
  %cusan_isInvalidFinal5587 = or i1 %cusan_isInvalid5586, %cusan_isInvalidPtr5561, !dbg !746
  %cusan_isInvalidOrEpoch5588 = or i1 %cusan_isInvalidFinal5587, %cusan_isEpochInvalidOrPtr5572, !dbg !746
  br i1 %cusan_isInvalidOrEpoch5588, label %cusan_warn5589, label %mem.cont5590, !dbg !746, !prof !19

mem.cont5590:                                     ; preds = %cusan_warn5589, %mem.cont5559
  store i32 %1409, ptr %cusan_rawPtr5563, align 4, !dbg !746, !tbaa !50, !cusan_instrumented !14
  %cusan_ptrInt5591 = ptrtoint ptr %cusan_newGEP393 to i64, !dbg !747
  %cusan_isInvalidPtr5592 = icmp uge i64 %cusan_ptrInt5591, -9223372036854775808, !dbg !747
  %cusan_rawPtrInt5593 = and i64 %cusan_ptrInt5591, -1152640029630136321, !dbg !747
  %cusan_rawPtr5594 = inttoptr i64 %cusan_rawPtrInt5593 to ptr, !dbg !747
  %cusan_isLocalShifted5595 = lshr i64 %cusan_ptrInt5591, 48, !dbg !747
  %cusan_isLocal5596 = and i64 %cusan_isLocalShifted5595, 1, !dbg !747
  %cusan_dynOff5597 = mul i64 %cusan_isLocal5596, 8, !dbg !747
  %cusan_dynOff5598 = add i64 %cusan_dynOff5597, 41, !dbg !747
  %cusan_ptrEpoch5599 = lshr i64 %cusan_ptrInt5591, 54, !dbg !747
  %cusan_ptrEpochCast5600 = trunc i64 %cusan_ptrEpoch5599 to i8, !dbg !747
  %cusan_isEpochInvalid5601 = icmp ugt i8 %cusan_ptrEpochCast5600, %cusan_epochRem, !dbg !747
  %cusan_isLocali15602 = trunc i64 %cusan_isLocal5596 to i1, !dbg !747
  %cusan_isEpochInvalidOrPtr5603 = and i1 %cusan_isEpochInvalid5601, %cusan_isLocali15602, !dbg !747
  %cusan_tagPart5604 = lshr i64 %cusan_ptrInt5591, %cusan_dynOff5598, !dbg !747
  %cusan_tag5605 = and i64 %cusan_tagPart5604, 63, !dbg !747
  %cusan_alignMask5606 = shl i64 8, %cusan_tag5605, !dbg !747
  %cusan_alignMask5607 = sub i64 %cusan_alignMask5606, 1, !dbg !747
  %cusan_alignMask5608 = xor i64 %cusan_alignMask5607, -1, !dbg !747
  %cusan_alignedPtrInt5609 = and i64 %cusan_rawPtrInt5593, %cusan_alignMask5608, !dbg !747
  %cusan_alignedPtr5610 = inttoptr i64 %cusan_alignedPtrInt5609 to ptr, !dbg !747
  %cusan_exactSize5611 = load i64, ptr %cusan_alignedPtr5610, align 8, !dbg !747
  %cusan_bound5612 = add i64 %cusan_rawPtrInt5593, 4, !dbg !747
  %cusan_sizeBound5613 = add i64 %cusan_alignedPtrInt5609, %cusan_exactSize5611, !dbg !747
  %cusan_isInvalid5614 = icmp ugt i64 %cusan_bound5612, %cusan_sizeBound5613, !dbg !747
  %cusan_accessOff5615 = sub i64 %cusan_rawPtrInt5593, %cusan_alignedPtrInt5609, !dbg !747
  %cusan_isInvalidLeft5616 = icmp slt i64 %cusan_accessOff5615, 8, !dbg !747
  %cusan_isInvalid5617 = or i1 %cusan_isInvalid5614, %cusan_isInvalidLeft5616, !dbg !747
  %cusan_isInvalidFinal5618 = or i1 %cusan_isInvalid5617, %cusan_isInvalidPtr5592, !dbg !747
  %cusan_isInvalidOrEpoch5619 = or i1 %cusan_isInvalidFinal5618, %cusan_isEpochInvalidOrPtr5603, !dbg !747
  br i1 %cusan_isInvalidOrEpoch5619, label %cusan_warn5620, label %mem.cont5621, !dbg !747, !prof !19

mem.cont5621:                                     ; preds = %cusan_warn5620, %mem.cont5590
  %1415 = load i32, ptr %cusan_rawPtr5594, align 4, !dbg !747, !tbaa !50, !cusan_instrumented !14
  %reass.sub163 = sub i32 %1402, %855, !dbg !735
  %1416 = add i32 %reass.sub163, 1, !dbg !735
  %1417 = add i32 %1416, %1395, !dbg !748
  %1418 = add i32 %1417, %1400, !dbg !749
  %1419 = add nsw i32 %1418, %1415, !dbg !750
  %1420 = getelementptr inbounds nuw i8, ptr %104, i64 24, !dbg !751
  %cusan_lowerV5622 = ptrtoint ptr %1420 to i64, !dbg !751
  %1421 = add i64 %cusan_lowerV5622, 8, !dbg !751
  %cusan_isInvalidRight5623 = icmp ugt i64 %1421, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !751
  %cusan_accessOff5624 = sub i64 %cusan_lowerV5622, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !751
  %cusan_isInvalidLeft5625 = icmp slt i64 %cusan_accessOff5624, 0, !dbg !751
  %cusan_isInvalid5626 = or i1 %cusan_isInvalidRight5623, %cusan_isInvalidLeft5625, !dbg !751
  br i1 %cusan_isInvalid5626, label %cusan_warn5627, label %mem.cont5628, !dbg !751, !prof !19

mem.cont5628:                                     ; preds = %cusan_warn5627, %mem.cont5621
  %1422 = load ptr, ptr %1420, align 8, !dbg !751, !tbaa !59
  %1423 = getelementptr inbounds i32, ptr %1422, i64 %1413, !dbg !752
  %cusan_origPtrInt1530 = ptrtoint ptr %1422 to i64, !dbg !753
  %cusan_gepPtrInt1531 = ptrtoint ptr %1423 to i64, !dbg !753
  %cusan_isLocalShifted1532 = lshr i64 %cusan_origPtrInt1530, 48, !dbg !753
  %cusan_isLocal1533 = and i64 %cusan_isLocalShifted1532, 1, !dbg !753
  %cusan_dynOff1534 = mul i64 %cusan_isLocal1533, 8, !dbg !753
  %cusan_dynOff1535 = add i64 %cusan_dynOff1534, 41, !dbg !753
  %cusan_tagPart1536 = lshr i64 %cusan_origPtrInt1530, %cusan_dynOff1535, !dbg !753
  %cusan_tag1537 = and i64 %cusan_tagPart1536, 63, !dbg !753
  %cusan_shiftBaseSize1538 = add i64 %cusan_tag1537, 3, !dbg !753
  %cusan_leastBits1539 = xor i64 %cusan_origPtrInt1530, %cusan_gepPtrInt1531, !dbg !753
  %cusan_isInvalid1540 = lshr i64 %cusan_leastBits1539, %cusan_shiftBaseSize1538, !dbg !753
  %cusan_isInvalidCmp1541 = icmp ugt i64 %cusan_isInvalid1540, 0, !dbg !753
  %cusan_isInvalidZExt1542 = zext i1 %cusan_isInvalidCmp1541 to i64, !dbg !753
  %cusan_isInvalidShifted1543 = shl i64 %cusan_isInvalidZExt1542, 63, !dbg !753
  %cusan_newGEPInt1544 = or i64 %cusan_gepPtrInt1531, %cusan_isInvalidShifted1543, !dbg !753
  %cusan_newGEP1545 = inttoptr i64 %cusan_newGEPInt1544 to ptr, !dbg !753
  %cusan_ptrInt5629 = ptrtoint ptr %cusan_newGEP1545 to i64, !dbg !753
  %cusan_isInvalidPtr5630 = icmp uge i64 %cusan_ptrInt5629, -9223372036854775808, !dbg !753
  %cusan_rawPtrInt5631 = and i64 %cusan_ptrInt5629, -1152640029630136321, !dbg !753
  %cusan_rawPtr5632 = inttoptr i64 %cusan_rawPtrInt5631 to ptr, !dbg !753
  %cusan_isLocalShifted5633 = lshr i64 %cusan_ptrInt5629, 48, !dbg !753
  %cusan_isLocal5634 = and i64 %cusan_isLocalShifted5633, 1, !dbg !753
  %cusan_dynOff5635 = mul i64 %cusan_isLocal5634, 8, !dbg !753
  %cusan_dynOff5636 = add i64 %cusan_dynOff5635, 41, !dbg !753
  %cusan_ptrEpoch5637 = lshr i64 %cusan_ptrInt5629, 54, !dbg !753
  %cusan_ptrEpochCast5638 = trunc i64 %cusan_ptrEpoch5637 to i8, !dbg !753
  %cusan_isEpochInvalid5639 = icmp ugt i8 %cusan_ptrEpochCast5638, %cusan_epochRem, !dbg !753
  %cusan_isLocali15640 = trunc i64 %cusan_isLocal5634 to i1, !dbg !753
  %cusan_isEpochInvalidOrPtr5641 = and i1 %cusan_isEpochInvalid5639, %cusan_isLocali15640, !dbg !753
  %cusan_tagPart5642 = lshr i64 %cusan_ptrInt5629, %cusan_dynOff5636, !dbg !753
  %cusan_tag5643 = and i64 %cusan_tagPart5642, 63, !dbg !753
  %cusan_alignMask5644 = shl i64 8, %cusan_tag5643, !dbg !753
  %cusan_alignMask5645 = sub i64 %cusan_alignMask5644, 1, !dbg !753
  %cusan_alignMask5646 = xor i64 %cusan_alignMask5645, -1, !dbg !753
  %cusan_alignedPtrInt5647 = and i64 %cusan_rawPtrInt5631, %cusan_alignMask5646, !dbg !753
  %cusan_alignedPtr5648 = inttoptr i64 %cusan_alignedPtrInt5647 to ptr, !dbg !753
  %cusan_exactSize5649 = load i64, ptr %cusan_alignedPtr5648, align 8, !dbg !753
  %cusan_bound5650 = add i64 %cusan_rawPtrInt5631, 4, !dbg !753
  %cusan_sizeBound5651 = add i64 %cusan_alignedPtrInt5647, %cusan_exactSize5649, !dbg !753
  %cusan_isInvalid5652 = icmp ugt i64 %cusan_bound5650, %cusan_sizeBound5651, !dbg !753
  %cusan_accessOff5653 = sub i64 %cusan_rawPtrInt5631, %cusan_alignedPtrInt5647, !dbg !753
  %cusan_isInvalidLeft5654 = icmp slt i64 %cusan_accessOff5653, 8, !dbg !753
  %cusan_isInvalid5655 = or i1 %cusan_isInvalid5652, %cusan_isInvalidLeft5654, !dbg !753
  %cusan_isInvalidFinal5656 = or i1 %cusan_isInvalid5655, %cusan_isInvalidPtr5630, !dbg !753
  %cusan_isInvalidOrEpoch5657 = or i1 %cusan_isInvalidFinal5656, %cusan_isEpochInvalidOrPtr5641, !dbg !753
  br i1 %cusan_isInvalidOrEpoch5657, label %cusan_warn5658, label %mem.cont5659, !dbg !753, !prof !19

mem.cont5659:                                     ; preds = %cusan_warn5658, %mem.cont5628
  store i32 %1419, ptr %cusan_rawPtr5632, align 4, !dbg !753, !tbaa !50, !cusan_instrumented !14
  br label %1424, !dbg !754

1424:                                             ; preds = %mem.cont5659, %.loopexit84
  tail call void @llvm.nvvm.barrier0(), !dbg !755
  br label %1425, !dbg !756

1425:                                             ; preds = %1424, %.loopexit138
  %1426 = phi ptr [ %cusan_newGEP441, %1424 ], [ %101, %.loopexit138 ], !dbg !73
  %1427 = icmp ne i32 %15, 0, !dbg !757
  %1428 = srem i32 %15, 10
  %1429 = icmp eq i32 %1428, 0
  %1430 = and i1 %1427, %1429, !dbg !758
  br i1 %1430, label %1431, label %.loopexit, !dbg !758

1431:                                             ; preds = %1425
  %1432 = zext nneg i32 %13 to i64, !dbg !759
  %1433 = getelementptr inbounds nuw [51 x %struct.params_unique], ptr addrspacecast (ptr addrspace(4) @d_unique to ptr), i64 0, i64 %1432, !dbg !759
  %1434 = getelementptr inbounds nuw i8, ptr %1433, i64 40, !dbg !760
  %cusan_lowerV5660 = ptrtoint ptr %1434 to i64, !dbg !760
  %1435 = add i64 %cusan_lowerV5660, 4, !dbg !760
  %cusan_isInvalidRight5661 = icmp ugt i64 %1435, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !760
  %cusan_accessOff5662 = sub i64 %cusan_lowerV5660, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !760
  %cusan_isInvalidLeft5663 = icmp slt i64 %cusan_accessOff5662, 0, !dbg !760
  %cusan_isInvalid5664 = or i1 %cusan_isInvalidRight5661, %cusan_isInvalidLeft5663, !dbg !760
  br i1 %cusan_isInvalid5664, label %cusan_warn5665, label %mem.cont5666, !dbg !760, !prof !19

mem.cont5666:                                     ; preds = %cusan_warn5665, %1431
  %1436 = load i32, ptr %1434, align 8, !dbg !760, !tbaa !41
  %cusan_isInvalidRight5667 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520), !dbg !761
  %cusan_isInvalidLeft5668 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0, !dbg !761
  %cusan_isInvalid5669 = or i1 %cusan_isInvalidRight5667, %cusan_isInvalidLeft5668, !dbg !761
  br i1 %cusan_isInvalid5669, label %cusan_warn5670, label %mem.cont5671, !dbg !761, !prof !19

mem.cont5671:                                     ; preds = %cusan_warn5670, %mem.cont5666
  %1437 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 16), align 8, !dbg !761, !tbaa !43
  %1438 = mul nsw i32 %1437, %1436, !dbg !762
  %1439 = add nsw i32 %1438, %15, !dbg !763
  %1440 = getelementptr inbounds nuw i8, ptr %1433, i64 16, !dbg !764
  %cusan_lowerV5672 = ptrtoint ptr %1440 to i64, !dbg !764
  %1441 = add i64 %cusan_lowerV5672, 8, !dbg !764
  %cusan_isInvalidRight5673 = icmp ugt i64 %1441, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !764
  %cusan_accessOff5674 = sub i64 %cusan_lowerV5672, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !764
  %cusan_isInvalidLeft5675 = icmp slt i64 %cusan_accessOff5674, 0, !dbg !764
  %cusan_isInvalid5676 = or i1 %cusan_isInvalidRight5673, %cusan_isInvalidLeft5675, !dbg !764
  br i1 %cusan_isInvalid5676, label %cusan_warn5677, label %mem.cont5678, !dbg !764, !prof !19

mem.cont5678:                                     ; preds = %cusan_warn5677, %mem.cont5671
  %1442 = load ptr, ptr %1440, align 8, !dbg !764, !tbaa !52
  %1443 = sext i32 %1439 to i64, !dbg !765
  %1444 = getelementptr inbounds i32, ptr %1442, i64 %1443, !dbg !765
  %cusan_origPtrInt1546 = ptrtoint ptr %1442 to i64, !dbg !765
  %cusan_gepPtrInt1547 = ptrtoint ptr %1444 to i64, !dbg !765
  %cusan_isLocalShifted1548 = lshr i64 %cusan_origPtrInt1546, 48, !dbg !765
  %cusan_isLocal1549 = and i64 %cusan_isLocalShifted1548, 1, !dbg !765
  %cusan_dynOff1550 = mul i64 %cusan_isLocal1549, 8, !dbg !765
  %cusan_dynOff1551 = add i64 %cusan_dynOff1550, 41, !dbg !765
  %cusan_tagPart1552 = lshr i64 %cusan_origPtrInt1546, %cusan_dynOff1551, !dbg !765
  %cusan_tag1553 = and i64 %cusan_tagPart1552, 63, !dbg !765
  %cusan_shiftBaseSize1554 = add i64 %cusan_tag1553, 3, !dbg !765
  %cusan_leastBits1555 = xor i64 %cusan_origPtrInt1546, %cusan_gepPtrInt1547, !dbg !765
  %cusan_isInvalid1556 = lshr i64 %cusan_leastBits1555, %cusan_shiftBaseSize1554, !dbg !765
  %cusan_isInvalidCmp1557 = icmp ugt i64 %cusan_isInvalid1556, 0, !dbg !765
  %cusan_isInvalidZExt1558 = zext i1 %cusan_isInvalidCmp1557 to i64, !dbg !765
  %cusan_isInvalidShifted1559 = shl i64 %cusan_isInvalidZExt1558, 63, !dbg !765
  %cusan_newGEPInt1560 = or i64 %cusan_gepPtrInt1547, %cusan_isInvalidShifted1559, !dbg !765
  %cusan_newGEP1561 = inttoptr i64 %cusan_newGEPInt1560 to ptr, !dbg !765
  %cusan_ptrInt5679 = ptrtoint ptr %cusan_newGEP1561 to i64, !dbg !765
  %cusan_isInvalidPtr5680 = icmp uge i64 %cusan_ptrInt5679, -9223372036854775808, !dbg !765
  %cusan_rawPtrInt5681 = and i64 %cusan_ptrInt5679, -1152640029630136321, !dbg !765
  %cusan_rawPtr5682 = inttoptr i64 %cusan_rawPtrInt5681 to ptr, !dbg !765
  %cusan_isLocalShifted5683 = lshr i64 %cusan_ptrInt5679, 48, !dbg !765
  %cusan_isLocal5684 = and i64 %cusan_isLocalShifted5683, 1, !dbg !765
  %cusan_dynOff5685 = mul i64 %cusan_isLocal5684, 8, !dbg !765
  %cusan_dynOff5686 = add i64 %cusan_dynOff5685, 41, !dbg !765
  %cusan_ptrEpoch5687 = lshr i64 %cusan_ptrInt5679, 54, !dbg !765
  %cusan_ptrEpochCast5688 = trunc i64 %cusan_ptrEpoch5687 to i8, !dbg !765
  %cusan_isEpochInvalid5689 = icmp ugt i8 %cusan_ptrEpochCast5688, %cusan_epochRem, !dbg !765
  %cusan_isLocali15690 = trunc i64 %cusan_isLocal5684 to i1, !dbg !765
  %cusan_isEpochInvalidOrPtr5691 = and i1 %cusan_isEpochInvalid5689, %cusan_isLocali15690, !dbg !765
  %cusan_tagPart5692 = lshr i64 %cusan_ptrInt5679, %cusan_dynOff5686, !dbg !765
  %cusan_tag5693 = and i64 %cusan_tagPart5692, 63, !dbg !765
  %cusan_alignMask5694 = shl i64 8, %cusan_tag5693, !dbg !765
  %cusan_alignMask5695 = sub i64 %cusan_alignMask5694, 1, !dbg !765
  %cusan_alignMask5696 = xor i64 %cusan_alignMask5695, -1, !dbg !765
  %cusan_alignedPtrInt5697 = and i64 %cusan_rawPtrInt5681, %cusan_alignMask5696, !dbg !765
  %cusan_alignedPtr5698 = inttoptr i64 %cusan_alignedPtrInt5697 to ptr, !dbg !765
  %cusan_exactSize5699 = load i64, ptr %cusan_alignedPtr5698, align 8, !dbg !765
  %cusan_bound5700 = add i64 %cusan_rawPtrInt5681, 4, !dbg !765
  %cusan_sizeBound5701 = add i64 %cusan_alignedPtrInt5697, %cusan_exactSize5699, !dbg !765
  %cusan_isInvalid5702 = icmp ugt i64 %cusan_bound5700, %cusan_sizeBound5701, !dbg !765
  %cusan_accessOff5703 = sub i64 %cusan_rawPtrInt5681, %cusan_alignedPtrInt5697, !dbg !765
  %cusan_isInvalidLeft5704 = icmp slt i64 %cusan_accessOff5703, 8, !dbg !765
  %cusan_isInvalid5705 = or i1 %cusan_isInvalid5702, %cusan_isInvalidLeft5704, !dbg !765
  %cusan_isInvalidFinal5706 = or i1 %cusan_isInvalid5705, %cusan_isInvalidPtr5680, !dbg !765
  %cusan_isInvalidOrEpoch5707 = or i1 %cusan_isInvalidFinal5706, %cusan_isEpochInvalidOrPtr5691, !dbg !765
  br i1 %cusan_isInvalidOrEpoch5707, label %cusan_warn5708, label %mem.cont5709, !dbg !765, !prof !19

mem.cont5709:                                     ; preds = %cusan_warn5708, %mem.cont5678
  %1445 = load i32, ptr %cusan_rawPtr5682, align 4, !dbg !765, !tbaa !50, !cusan_instrumented !14
  %cusan_lowerV5710 = ptrtoint ptr %1433 to i64, !dbg !766
  %1446 = add i64 %cusan_lowerV5710, 8, !dbg !766
  %cusan_isInvalidRight5711 = icmp ugt i64 %1446, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !766
  %cusan_accessOff5712 = sub i64 %cusan_lowerV5710, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !766
  %cusan_isInvalidLeft5713 = icmp slt i64 %cusan_accessOff5712, 0, !dbg !766
  %cusan_isInvalid5714 = or i1 %cusan_isInvalidRight5711, %cusan_isInvalidLeft5713, !dbg !766
  br i1 %cusan_isInvalid5714, label %cusan_warn5715, label %mem.cont5716, !dbg !766, !prof !19

mem.cont5716:                                     ; preds = %cusan_warn5715, %mem.cont5709
  %1447 = load ptr, ptr %1433, align 8, !dbg !766, !tbaa !48
  %1448 = sext i32 %1436 to i64, !dbg !767
  %1449 = getelementptr inbounds i32, ptr %1447, i64 %1448, !dbg !767
  %cusan_origPtrInt1562 = ptrtoint ptr %1447 to i64, !dbg !768
  %cusan_gepPtrInt1563 = ptrtoint ptr %1449 to i64, !dbg !768
  %cusan_isLocalShifted1564 = lshr i64 %cusan_origPtrInt1562, 48, !dbg !768
  %cusan_isLocal1565 = and i64 %cusan_isLocalShifted1564, 1, !dbg !768
  %cusan_dynOff1566 = mul i64 %cusan_isLocal1565, 8, !dbg !768
  %cusan_dynOff1567 = add i64 %cusan_dynOff1566, 41, !dbg !768
  %cusan_tagPart1568 = lshr i64 %cusan_origPtrInt1562, %cusan_dynOff1567, !dbg !768
  %cusan_tag1569 = and i64 %cusan_tagPart1568, 63, !dbg !768
  %cusan_shiftBaseSize1570 = add i64 %cusan_tag1569, 3, !dbg !768
  %cusan_leastBits1571 = xor i64 %cusan_origPtrInt1562, %cusan_gepPtrInt1563, !dbg !768
  %cusan_isInvalid1572 = lshr i64 %cusan_leastBits1571, %cusan_shiftBaseSize1570, !dbg !768
  %cusan_isInvalidCmp1573 = icmp ugt i64 %cusan_isInvalid1572, 0, !dbg !768
  %cusan_isInvalidZExt1574 = zext i1 %cusan_isInvalidCmp1573 to i64, !dbg !768
  %cusan_isInvalidShifted1575 = shl i64 %cusan_isInvalidZExt1574, 63, !dbg !768
  %cusan_newGEPInt1576 = or i64 %cusan_gepPtrInt1563, %cusan_isInvalidShifted1575, !dbg !768
  %cusan_newGEP1577 = inttoptr i64 %cusan_newGEPInt1576 to ptr, !dbg !768
  %cusan_ptrInt5717 = ptrtoint ptr %1449 to i64, !dbg !768
  %cusan_isInvalidPtr5718 = icmp uge i64 %cusan_ptrInt5717, -9223372036854775808, !dbg !768
  %cusan_rawPtrInt5719 = and i64 %cusan_ptrInt5717, -1152640029630136321, !dbg !768
  %cusan_rawPtr5720 = inttoptr i64 %cusan_rawPtrInt5719 to ptr, !dbg !768
  %cusan_isLocalShifted5721 = lshr i64 %cusan_ptrInt5717, 48, !dbg !768
  %cusan_isLocal5722 = and i64 %cusan_isLocalShifted5721, 1, !dbg !768
  %cusan_dynOff5723 = mul i64 %cusan_isLocal5722, 8, !dbg !768
  %cusan_dynOff5724 = add i64 %cusan_dynOff5723, 41, !dbg !768
  %cusan_ptrEpoch5725 = lshr i64 %cusan_ptrInt5717, 54, !dbg !768
  %cusan_ptrEpochCast5726 = trunc i64 %cusan_ptrEpoch5725 to i8, !dbg !768
  %cusan_isEpochInvalid5727 = icmp ugt i8 %cusan_ptrEpochCast5726, %cusan_epochRem, !dbg !768
  %cusan_isLocali15728 = trunc i64 %cusan_isLocal5722 to i1, !dbg !768
  %cusan_isEpochInvalidOrPtr5729 = and i1 %cusan_isEpochInvalid5727, %cusan_isLocali15728, !dbg !768
  %cusan_tagPart5730 = lshr i64 %cusan_ptrInt5717, %cusan_dynOff5724, !dbg !768
  %cusan_tag5731 = and i64 %cusan_tagPart5730, 63, !dbg !768
  %cusan_alignMask5732 = shl i64 8, %cusan_tag5731, !dbg !768
  %cusan_alignMask5733 = sub i64 %cusan_alignMask5732, 1, !dbg !768
  %cusan_alignMask5734 = xor i64 %cusan_alignMask5733, -1, !dbg !768
  %cusan_alignedPtrInt5735 = and i64 %cusan_rawPtrInt5719, %cusan_alignMask5734, !dbg !768
  %cusan_alignedPtr5736 = inttoptr i64 %cusan_alignedPtrInt5735 to ptr, !dbg !768
  %cusan_exactSize5737 = load i64, ptr %cusan_alignedPtr5736, align 8, !dbg !768
  %cusan_bound5738 = add i64 %cusan_rawPtrInt5719, 4, !dbg !768
  %cusan_sizeBound5739 = add i64 %cusan_alignedPtrInt5735, %cusan_exactSize5737, !dbg !768
  %cusan_isInvalid5740 = icmp ugt i64 %cusan_bound5738, %cusan_sizeBound5739, !dbg !768
  %cusan_accessOff5741 = sub i64 %cusan_rawPtrInt5719, %cusan_alignedPtrInt5735, !dbg !768
  %cusan_isInvalidLeft5742 = icmp slt i64 %cusan_accessOff5741, 8, !dbg !768
  %cusan_isInvalid5743 = or i1 %cusan_isInvalid5740, %cusan_isInvalidLeft5742, !dbg !768
  %cusan_isInvalidFinal5744 = or i1 %cusan_isInvalid5743, %cusan_isInvalidPtr5718, !dbg !768
  %cusan_isInvalidOrEpoch5745 = or i1 %cusan_isInvalidFinal5744, %cusan_isEpochInvalidOrPtr5729, !dbg !768
  br i1 %cusan_isInvalidOrEpoch5745, label %cusan_warn5746, label %mem.cont5747, !dbg !768, !prof !19

mem.cont5747:                                     ; preds = %cusan_warn5746, %mem.cont5716
  store i32 %1445, ptr %cusan_rawPtr5720, align 4, !dbg !768, !tbaa !50, !cusan_instrumented !14
  %1450 = getelementptr inbounds nuw i8, ptr %1433, i64 24, !dbg !769
  %cusan_lowerV5748 = ptrtoint ptr %1450 to i64, !dbg !769
  %1451 = add i64 %cusan_lowerV5748, 8, !dbg !769
  %cusan_isInvalidRight5749 = icmp ugt i64 %1451, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !769
  %cusan_accessOff5750 = sub i64 %cusan_lowerV5748, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !769
  %cusan_isInvalidLeft5751 = icmp slt i64 %cusan_accessOff5750, 0, !dbg !769
  %cusan_isInvalid5752 = or i1 %cusan_isInvalidRight5749, %cusan_isInvalidLeft5751, !dbg !769
  br i1 %cusan_isInvalid5752, label %cusan_warn5753, label %mem.cont5754, !dbg !769, !prof !19

mem.cont5754:                                     ; preds = %cusan_warn5753, %mem.cont5747
  %1452 = load ptr, ptr %1450, align 8, !dbg !769, !tbaa !59
  %1453 = getelementptr inbounds i32, ptr %1452, i64 %1443, !dbg !770
  %cusan_origPtrInt1578 = ptrtoint ptr %1452 to i64, !dbg !770
  %cusan_gepPtrInt1579 = ptrtoint ptr %1453 to i64, !dbg !770
  %cusan_isLocalShifted1580 = lshr i64 %cusan_origPtrInt1578, 48, !dbg !770
  %cusan_isLocal1581 = and i64 %cusan_isLocalShifted1580, 1, !dbg !770
  %cusan_dynOff1582 = mul i64 %cusan_isLocal1581, 8, !dbg !770
  %cusan_dynOff1583 = add i64 %cusan_dynOff1582, 41, !dbg !770
  %cusan_tagPart1584 = lshr i64 %cusan_origPtrInt1578, %cusan_dynOff1583, !dbg !770
  %cusan_tag1585 = and i64 %cusan_tagPart1584, 63, !dbg !770
  %cusan_shiftBaseSize1586 = add i64 %cusan_tag1585, 3, !dbg !770
  %cusan_leastBits1587 = xor i64 %cusan_origPtrInt1578, %cusan_gepPtrInt1579, !dbg !770
  %cusan_isInvalid1588 = lshr i64 %cusan_leastBits1587, %cusan_shiftBaseSize1586, !dbg !770
  %cusan_isInvalidCmp1589 = icmp ugt i64 %cusan_isInvalid1588, 0, !dbg !770
  %cusan_isInvalidZExt1590 = zext i1 %cusan_isInvalidCmp1589 to i64, !dbg !770
  %cusan_isInvalidShifted1591 = shl i64 %cusan_isInvalidZExt1590, 63, !dbg !770
  %cusan_newGEPInt1592 = or i64 %cusan_gepPtrInt1579, %cusan_isInvalidShifted1591, !dbg !770
  %cusan_newGEP1593 = inttoptr i64 %cusan_newGEPInt1592 to ptr, !dbg !770
  %cusan_ptrInt5755 = ptrtoint ptr %cusan_newGEP1593 to i64, !dbg !770
  %cusan_isInvalidPtr5756 = icmp uge i64 %cusan_ptrInt5755, -9223372036854775808, !dbg !770
  %cusan_rawPtrInt5757 = and i64 %cusan_ptrInt5755, -1152640029630136321, !dbg !770
  %cusan_rawPtr5758 = inttoptr i64 %cusan_rawPtrInt5757 to ptr, !dbg !770
  %cusan_isLocalShifted5759 = lshr i64 %cusan_ptrInt5755, 48, !dbg !770
  %cusan_isLocal5760 = and i64 %cusan_isLocalShifted5759, 1, !dbg !770
  %cusan_dynOff5761 = mul i64 %cusan_isLocal5760, 8, !dbg !770
  %cusan_dynOff5762 = add i64 %cusan_dynOff5761, 41, !dbg !770
  %cusan_ptrEpoch5763 = lshr i64 %cusan_ptrInt5755, 54, !dbg !770
  %cusan_ptrEpochCast5764 = trunc i64 %cusan_ptrEpoch5763 to i8, !dbg !770
  %cusan_isEpochInvalid5765 = icmp ugt i8 %cusan_ptrEpochCast5764, %cusan_epochRem, !dbg !770
  %cusan_isLocali15766 = trunc i64 %cusan_isLocal5760 to i1, !dbg !770
  %cusan_isEpochInvalidOrPtr5767 = and i1 %cusan_isEpochInvalid5765, %cusan_isLocali15766, !dbg !770
  %cusan_tagPart5768 = lshr i64 %cusan_ptrInt5755, %cusan_dynOff5762, !dbg !770
  %cusan_tag5769 = and i64 %cusan_tagPart5768, 63, !dbg !770
  %cusan_alignMask5770 = shl i64 8, %cusan_tag5769, !dbg !770
  %cusan_alignMask5771 = sub i64 %cusan_alignMask5770, 1, !dbg !770
  %cusan_alignMask5772 = xor i64 %cusan_alignMask5771, -1, !dbg !770
  %cusan_alignedPtrInt5773 = and i64 %cusan_rawPtrInt5757, %cusan_alignMask5772, !dbg !770
  %cusan_alignedPtr5774 = inttoptr i64 %cusan_alignedPtrInt5773 to ptr, !dbg !770
  %cusan_exactSize5775 = load i64, ptr %cusan_alignedPtr5774, align 8, !dbg !770
  %cusan_bound5776 = add i64 %cusan_rawPtrInt5757, 4, !dbg !770
  %cusan_sizeBound5777 = add i64 %cusan_alignedPtrInt5773, %cusan_exactSize5775, !dbg !770
  %cusan_isInvalid5778 = icmp ugt i64 %cusan_bound5776, %cusan_sizeBound5777, !dbg !770
  %cusan_accessOff5779 = sub i64 %cusan_rawPtrInt5757, %cusan_alignedPtrInt5773, !dbg !770
  %cusan_isInvalidLeft5780 = icmp slt i64 %cusan_accessOff5779, 8, !dbg !770
  %cusan_isInvalid5781 = or i1 %cusan_isInvalid5778, %cusan_isInvalidLeft5780, !dbg !770
  %cusan_isInvalidFinal5782 = or i1 %cusan_isInvalid5781, %cusan_isInvalidPtr5756, !dbg !770
  %cusan_isInvalidOrEpoch5783 = or i1 %cusan_isInvalidFinal5782, %cusan_isEpochInvalidOrPtr5767, !dbg !770
  br i1 %cusan_isInvalidOrEpoch5783, label %cusan_warn5784, label %mem.cont5785, !dbg !770, !prof !19

mem.cont5785:                                     ; preds = %cusan_warn5784, %mem.cont5754
  %1454 = load i32, ptr %cusan_rawPtr5758, align 4, !dbg !770, !tbaa !50, !cusan_instrumented !14
  %1455 = getelementptr inbounds nuw i8, ptr %1433, i64 8, !dbg !771
  %cusan_lowerV5786 = ptrtoint ptr %1455 to i64, !dbg !771
  %1456 = add i64 %cusan_lowerV5786, 8, !dbg !771
  %cusan_isInvalidRight5787 = icmp ugt i64 %1456, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), i64 8160), !dbg !771
  %cusan_accessOff5788 = sub i64 %cusan_lowerV5786, ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_unique to ptr) to i64), !dbg !771
  %cusan_isInvalidLeft5789 = icmp slt i64 %cusan_accessOff5788, 0, !dbg !771
  %cusan_isInvalid5790 = or i1 %cusan_isInvalidRight5787, %cusan_isInvalidLeft5789, !dbg !771
  br i1 %cusan_isInvalid5790, label %cusan_warn5791, label %mem.cont5792, !dbg !771, !prof !19

mem.cont5792:                                     ; preds = %cusan_warn5791, %mem.cont5785
  %1457 = load ptr, ptr %1455, align 8, !dbg !771, !tbaa !56
  %1458 = getelementptr inbounds i32, ptr %1457, i64 %1448, !dbg !772
  %cusan_origPtrInt1594 = ptrtoint ptr %1457 to i64, !dbg !773
  %cusan_gepPtrInt1595 = ptrtoint ptr %1458 to i64, !dbg !773
  %cusan_isLocalShifted1596 = lshr i64 %cusan_origPtrInt1594, 48, !dbg !773
  %cusan_isLocal1597 = and i64 %cusan_isLocalShifted1596, 1, !dbg !773
  %cusan_dynOff1598 = mul i64 %cusan_isLocal1597, 8, !dbg !773
  %cusan_dynOff1599 = add i64 %cusan_dynOff1598, 41, !dbg !773
  %cusan_tagPart1600 = lshr i64 %cusan_origPtrInt1594, %cusan_dynOff1599, !dbg !773
  %cusan_tag1601 = and i64 %cusan_tagPart1600, 63, !dbg !773
  %cusan_shiftBaseSize1602 = add i64 %cusan_tag1601, 3, !dbg !773
  %cusan_leastBits1603 = xor i64 %cusan_origPtrInt1594, %cusan_gepPtrInt1595, !dbg !773
  %cusan_isInvalid1604 = lshr i64 %cusan_leastBits1603, %cusan_shiftBaseSize1602, !dbg !773
  %cusan_isInvalidCmp1605 = icmp ugt i64 %cusan_isInvalid1604, 0, !dbg !773
  %cusan_isInvalidZExt1606 = zext i1 %cusan_isInvalidCmp1605 to i64, !dbg !773
  %cusan_isInvalidShifted1607 = shl i64 %cusan_isInvalidZExt1606, 63, !dbg !773
  %cusan_newGEPInt1608 = or i64 %cusan_gepPtrInt1595, %cusan_isInvalidShifted1607, !dbg !773
  %cusan_newGEP1609 = inttoptr i64 %cusan_newGEPInt1608 to ptr, !dbg !773
  %cusan_ptrInt5793 = ptrtoint ptr %cusan_newGEP1609 to i64, !dbg !773
  %cusan_isInvalidPtr5794 = icmp uge i64 %cusan_ptrInt5793, -9223372036854775808, !dbg !773
  %cusan_rawPtrInt5795 = and i64 %cusan_ptrInt5793, -1152640029630136321, !dbg !773
  %cusan_rawPtr5796 = inttoptr i64 %cusan_rawPtrInt5795 to ptr, !dbg !773
  %cusan_isLocalShifted5797 = lshr i64 %cusan_ptrInt5793, 48, !dbg !773
  %cusan_isLocal5798 = and i64 %cusan_isLocalShifted5797, 1, !dbg !773
  %cusan_dynOff5799 = mul i64 %cusan_isLocal5798, 8, !dbg !773
  %cusan_dynOff5800 = add i64 %cusan_dynOff5799, 41, !dbg !773
  %cusan_ptrEpoch5801 = lshr i64 %cusan_ptrInt5793, 54, !dbg !773
  %cusan_ptrEpochCast5802 = trunc i64 %cusan_ptrEpoch5801 to i8, !dbg !773
  %cusan_isEpochInvalid5803 = icmp ugt i8 %cusan_ptrEpochCast5802, %cusan_epochRem, !dbg !773
  %cusan_isLocali15804 = trunc i64 %cusan_isLocal5798 to i1, !dbg !773
  %cusan_isEpochInvalidOrPtr5805 = and i1 %cusan_isEpochInvalid5803, %cusan_isLocali15804, !dbg !773
  %cusan_tagPart5806 = lshr i64 %cusan_ptrInt5793, %cusan_dynOff5800, !dbg !773
  %cusan_tag5807 = and i64 %cusan_tagPart5806, 63, !dbg !773
  %cusan_alignMask5808 = shl i64 8, %cusan_tag5807, !dbg !773
  %cusan_alignMask5809 = sub i64 %cusan_alignMask5808, 1, !dbg !773
  %cusan_alignMask5810 = xor i64 %cusan_alignMask5809, -1, !dbg !773
  %cusan_alignedPtrInt5811 = and i64 %cusan_rawPtrInt5795, %cusan_alignMask5810, !dbg !773
  %cusan_alignedPtr5812 = inttoptr i64 %cusan_alignedPtrInt5811 to ptr, !dbg !773
  %cusan_exactSize5813 = load i64, ptr %cusan_alignedPtr5812, align 8, !dbg !773
  %cusan_bound5814 = add i64 %cusan_rawPtrInt5795, 4, !dbg !773
  %cusan_sizeBound5815 = add i64 %cusan_alignedPtrInt5811, %cusan_exactSize5813, !dbg !773
  %cusan_isInvalid5816 = icmp ugt i64 %cusan_bound5814, %cusan_sizeBound5815, !dbg !773
  %cusan_accessOff5817 = sub i64 %cusan_rawPtrInt5795, %cusan_alignedPtrInt5811, !dbg !773
  %cusan_isInvalidLeft5818 = icmp slt i64 %cusan_accessOff5817, 8, !dbg !773
  %cusan_isInvalid5819 = or i1 %cusan_isInvalid5816, %cusan_isInvalidLeft5818, !dbg !773
  %cusan_isInvalidFinal5820 = or i1 %cusan_isInvalid5819, %cusan_isInvalidPtr5794, !dbg !773
  %cusan_isInvalidOrEpoch5821 = or i1 %cusan_isInvalidFinal5820, %cusan_isEpochInvalidOrPtr5805, !dbg !773
  br i1 %cusan_isInvalidOrEpoch5821, label %cusan_warn5822, label %mem.cont5823, !dbg !773, !prof !19

mem.cont5823:                                     ; preds = %cusan_warn5822, %mem.cont5792
  store i32 %1454, ptr %cusan_rawPtr5796, align 4, !dbg !773, !tbaa !50, !cusan_instrumented !14
  %cusan_isInvalidRight5824 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 212) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5825 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 212) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5826 = or i1 %cusan_isInvalidRight5824, %cusan_isInvalidLeft5825
  br i1 %cusan_isInvalid5826, label %cusan_warn5827, label %mem.cont5828, !prof !19

mem.cont5828:                                     ; preds = %cusan_warn5827, %mem.cont5823
  %1459 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 212), align 4, !tbaa !63
  %1460 = icmp slt i32 %14, %1459, !dbg !774
  br i1 %1460, label %1461, label %.loopexit, !dbg !775

1461:                                             ; preds = %mem.cont5828
  %cusan_isInvalidRight5829 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5830 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5831 = or i1 %cusan_isInvalidRight5829, %cusan_isInvalidLeft5830
  br i1 %cusan_isInvalid5831, label %cusan_warn5832, label %mem.cont5833, !prof !19

mem.cont5833:                                     ; preds = %cusan_warn5832, %1461
  %1462 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 204), align 4, !tbaa !66
  %1463 = freeze i32 %1462, !dbg !776
  %cusan_ptrInt5834 = ptrtoint ptr %cusan_newGEP1577 to i64
  %cusan_isInvalidPtr5835 = icmp uge i64 %cusan_ptrInt5834, -9223372036854775808
  %cusan_rawPtrInt5836 = and i64 %cusan_ptrInt5834, -1152640029630136321
  %cusan_rawPtr5837 = inttoptr i64 %cusan_rawPtrInt5836 to ptr
  %cusan_isLocalShifted5838 = lshr i64 %cusan_ptrInt5834, 48
  %cusan_isLocal5839 = and i64 %cusan_isLocalShifted5838, 1
  %cusan_dynOff5840 = mul i64 %cusan_isLocal5839, 8
  %cusan_dynOff5841 = add i64 %cusan_dynOff5840, 41
  %cusan_ptrEpoch5842 = lshr i64 %cusan_ptrInt5834, 54
  %cusan_ptrEpochCast5843 = trunc i64 %cusan_ptrEpoch5842 to i8
  %cusan_isEpochInvalid5844 = icmp ugt i8 %cusan_ptrEpochCast5843, %cusan_epochRem
  %cusan_isLocali15845 = trunc i64 %cusan_isLocal5839 to i1
  %cusan_isEpochInvalidOrPtr5846 = and i1 %cusan_isEpochInvalid5844, %cusan_isLocali15845
  %cusan_tagPart5847 = lshr i64 %cusan_ptrInt5834, %cusan_dynOff5841
  %cusan_tag5848 = and i64 %cusan_tagPart5847, 63
  %cusan_alignMask5849 = shl i64 8, %cusan_tag5848
  %cusan_alignMask5850 = sub i64 %cusan_alignMask5849, 1
  %cusan_alignMask5851 = xor i64 %cusan_alignMask5850, -1
  %cusan_alignedPtrInt5852 = and i64 %cusan_rawPtrInt5836, %cusan_alignMask5851
  %cusan_alignedPtr5853 = inttoptr i64 %cusan_alignedPtrInt5852 to ptr
  %cusan_exactSize5854 = load i64, ptr %cusan_alignedPtr5853, align 8
  %cusan_bound5855 = add i64 %cusan_rawPtrInt5836, 4
  %cusan_sizeBound5856 = add i64 %cusan_alignedPtrInt5852, %cusan_exactSize5854
  %cusan_isInvalid5857 = icmp ugt i64 %cusan_bound5855, %cusan_sizeBound5856
  %cusan_accessOff5858 = sub i64 %cusan_rawPtrInt5836, %cusan_alignedPtrInt5852
  %cusan_isInvalidLeft5859 = icmp slt i64 %cusan_accessOff5858, 8
  %cusan_isInvalid5860 = or i1 %cusan_isInvalid5857, %cusan_isInvalidLeft5859
  %cusan_isInvalidFinal5861 = or i1 %cusan_isInvalid5860, %cusan_isInvalidPtr5835
  %cusan_isInvalidOrEpoch5862 = or i1 %cusan_isInvalidFinal5861, %cusan_isEpochInvalidOrPtr5846
  br i1 %cusan_isInvalidOrEpoch5862, label %cusan_warn5863, label %mem.cont5864, !prof !19

mem.cont5864:                                     ; preds = %cusan_warn5863, %mem.cont5833
  %1464 = load i32, ptr %cusan_rawPtr5837, align 4, !tbaa !50, !cusan_instrumented !14
  %1465 = add i32 %1454, -26
  %cusan_isInvalidRight5865 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 20) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5866 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 20) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5867 = or i1 %cusan_isInvalidRight5865, %cusan_isInvalidLeft5866
  br i1 %cusan_isInvalid5867, label %cusan_warn5868, label %mem.cont5869, !prof !19

mem.cont5869:                                     ; preds = %cusan_warn5868, %mem.cont5864
  %1466 = load i32, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 20), align 4, !tbaa !68
  %1467 = add i32 %1464, -27, !dbg !775
  %cusan_isInvalidRight5870 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 12) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64), i64 520)
  %cusan_isInvalidLeft5871 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 12) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common to ptr) to i64)), 0
  %cusan_isInvalid5872 = or i1 %cusan_isInvalidRight5870, %cusan_isInvalidLeft5871
  br i1 %cusan_isInvalid5872, label %cusan_warn5873, label %mem.cont5874, !prof !19

mem.cont5874:                                     ; preds = %cusan_warn5873, %mem.cont5869
  %1468 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(4) @d_common to ptr), i64 12), align 4, !tbaa !777
  %1469 = fpext contract float %1468 to double
  %1470 = fsub contract double 1.000000e+00, %1469
  %cusan_isInvalidRight5875 = icmp ugt i64 add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 8), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 16)
  %cusan_isInvalidLeft5876 = icmp slt i64 sub (i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr) to i64)), 0
  %cusan_isInvalid5877 = or i1 %cusan_isInvalidRight5875, %cusan_isInvalidLeft5876
  br i1 %cusan_isInvalid5877, label %cusan_warn5878, label %mem.cont5879, !prof !19

mem.cont5879:                                     ; preds = %cusan_warn5878, %mem.cont5874
  %1471 = load ptr, ptr addrspacecast (ptr addrspace(4) @d_common_change to ptr), align 8, !tbaa !69
  br label %1472, !dbg !775

1472:                                             ; preds = %mem.cont5972, %mem.cont5879
  %1473 = phi i32 [ %14, %mem.cont5879 ], [ %1498, %mem.cont5972 ]
  %1474 = add nuw nsw i32 %1473, 1, !dbg !778
  %1475 = sdiv i32 %1474, %1463, !dbg !776
  %1476 = mul i32 %1475, %1463, !dbg !779
  %1477 = sub i32 %1474, %1476, !dbg !779
  %1478 = icmp eq i32 %1474, %1476, !dbg !780
  %1479 = select i1 %1478, i32 %1463, i32 %1477, !dbg !780
  %1480 = sext i1 %1478 to i32, !dbg !780
  %1481 = add i32 %1465, %1475, !dbg !781
  %1482 = add i32 %1481, %1480, !dbg !782
  %1483 = mul nsw i32 %1482, %1466, !dbg !783
  %1484 = add i32 %1467, %1479
  %1485 = add nsw i32 %1484, %1483, !dbg !784
  %1486 = zext nneg i32 %1473 to i64, !dbg !785
  %1487 = getelementptr inbounds nuw float, ptr %1426, i64 %1486, !dbg !785
  %cusan_origPtrInt1610 = ptrtoint ptr %1426 to i64, !dbg !785
  %cusan_gepPtrInt1611 = ptrtoint ptr %1487 to i64, !dbg !785
  %cusan_isLocalShifted1612 = lshr i64 %cusan_origPtrInt1610, 48, !dbg !785
  %cusan_isLocal1613 = and i64 %cusan_isLocalShifted1612, 1, !dbg !785
  %cusan_dynOff1614 = mul i64 %cusan_isLocal1613, 8, !dbg !785
  %cusan_dynOff1615 = add i64 %cusan_dynOff1614, 41, !dbg !785
  %cusan_tagPart1616 = lshr i64 %cusan_origPtrInt1610, %cusan_dynOff1615, !dbg !785
  %cusan_tag1617 = and i64 %cusan_tagPart1616, 63, !dbg !785
  %cusan_shiftBaseSize1618 = add i64 %cusan_tag1617, 3, !dbg !785
  %cusan_leastBits1619 = xor i64 %cusan_origPtrInt1610, %cusan_gepPtrInt1611, !dbg !785
  %cusan_isInvalid1620 = lshr i64 %cusan_leastBits1619, %cusan_shiftBaseSize1618, !dbg !785
  %cusan_isInvalidCmp1621 = icmp ugt i64 %cusan_isInvalid1620, 0, !dbg !785
  %cusan_isInvalidZExt1622 = zext i1 %cusan_isInvalidCmp1621 to i64, !dbg !785
  %cusan_isInvalidShifted1623 = shl i64 %cusan_isInvalidZExt1622, 63, !dbg !785
  %cusan_newGEPInt1624 = or i64 %cusan_gepPtrInt1611, %cusan_isInvalidShifted1623, !dbg !785
  %cusan_newGEP1625 = inttoptr i64 %cusan_newGEPInt1624 to ptr, !dbg !785
  %cusan_ptrInt5880 = ptrtoint ptr %1487 to i64, !dbg !785
  %cusan_isInvalidPtr5881 = icmp uge i64 %cusan_ptrInt5880, -9223372036854775808, !dbg !785
  %cusan_rawPtrInt5882 = and i64 %cusan_ptrInt5880, -1152640029630136321, !dbg !785
  %cusan_rawPtr5883 = inttoptr i64 %cusan_rawPtrInt5882 to ptr, !dbg !785
  %cusan_isLocalShifted5884 = lshr i64 %cusan_ptrInt5880, 48, !dbg !785
  %cusan_isLocal5885 = and i64 %cusan_isLocalShifted5884, 1, !dbg !785
  %cusan_dynOff5886 = mul i64 %cusan_isLocal5885, 8, !dbg !785
  %cusan_dynOff5887 = add i64 %cusan_dynOff5886, 41, !dbg !785
  %cusan_ptrEpoch5888 = lshr i64 %cusan_ptrInt5880, 54, !dbg !785
  %cusan_ptrEpochCast5889 = trunc i64 %cusan_ptrEpoch5888 to i8, !dbg !785
  %cusan_isEpochInvalid5890 = icmp ugt i8 %cusan_ptrEpochCast5889, %cusan_epochRem, !dbg !785
  %cusan_isLocali15891 = trunc i64 %cusan_isLocal5885 to i1, !dbg !785
  %cusan_isEpochInvalidOrPtr5892 = and i1 %cusan_isEpochInvalid5890, %cusan_isLocali15891, !dbg !785
  %cusan_tagPart5893 = lshr i64 %cusan_ptrInt5880, %cusan_dynOff5887, !dbg !785
  %cusan_tag5894 = and i64 %cusan_tagPart5893, 63, !dbg !785
  %cusan_alignMask5895 = shl i64 8, %cusan_tag5894, !dbg !785
  %cusan_alignMask5896 = sub i64 %cusan_alignMask5895, 1, !dbg !785
  %cusan_alignMask5897 = xor i64 %cusan_alignMask5896, -1, !dbg !785
  %cusan_alignedPtrInt5898 = and i64 %cusan_rawPtrInt5882, %cusan_alignMask5897, !dbg !785
  %cusan_alignedPtr5899 = inttoptr i64 %cusan_alignedPtrInt5898 to ptr, !dbg !785
  %cusan_exactSize5900 = load i64, ptr %cusan_alignedPtr5899, align 8, !dbg !785
  %cusan_bound5901 = add i64 %cusan_rawPtrInt5882, 4, !dbg !785
  %cusan_sizeBound5902 = add i64 %cusan_alignedPtrInt5898, %cusan_exactSize5900, !dbg !785
  %cusan_isInvalid5903 = icmp ugt i64 %cusan_bound5901, %cusan_sizeBound5902, !dbg !785
  %cusan_accessOff5904 = sub i64 %cusan_rawPtrInt5882, %cusan_alignedPtrInt5898, !dbg !785
  %cusan_isInvalidLeft5905 = icmp slt i64 %cusan_accessOff5904, 8, !dbg !785
  %cusan_isInvalid5906 = or i1 %cusan_isInvalid5903, %cusan_isInvalidLeft5905, !dbg !785
  %cusan_isInvalidFinal5907 = or i1 %cusan_isInvalid5906, %cusan_isInvalidPtr5881, !dbg !785
  %cusan_isInvalidOrEpoch5908 = or i1 %cusan_isInvalidFinal5907, %cusan_isEpochInvalidOrPtr5892, !dbg !785
  br i1 %cusan_isInvalidOrEpoch5908, label %cusan_warn5909, label %mem.cont5910, !dbg !785, !prof !19

mem.cont5910:                                     ; preds = %cusan_warn5909, %1472
  %1488 = load float, ptr %cusan_rawPtr5883, align 4, !dbg !785, !tbaa !77, !cusan_instrumented !14
  %1489 = fmul contract float %1468, %1488, !dbg !786
  %1490 = fpext contract float %1489 to double, !dbg !787
  %1491 = sext i32 %1485 to i64, !dbg !788
  %1492 = getelementptr inbounds float, ptr %1471, i64 %1491, !dbg !788
  %cusan_origPtrInt1626 = ptrtoint ptr %1471 to i64, !dbg !788
  %cusan_gepPtrInt1627 = ptrtoint ptr %1492 to i64, !dbg !788
  %cusan_isLocalShifted1628 = lshr i64 %cusan_origPtrInt1626, 48, !dbg !788
  %cusan_isLocal1629 = and i64 %cusan_isLocalShifted1628, 1, !dbg !788
  %cusan_dynOff1630 = mul i64 %cusan_isLocal1629, 8, !dbg !788
  %cusan_dynOff1631 = add i64 %cusan_dynOff1630, 41, !dbg !788
  %cusan_tagPart1632 = lshr i64 %cusan_origPtrInt1626, %cusan_dynOff1631, !dbg !788
  %cusan_tag1633 = and i64 %cusan_tagPart1632, 63, !dbg !788
  %cusan_shiftBaseSize1634 = add i64 %cusan_tag1633, 3, !dbg !788
  %cusan_leastBits1635 = xor i64 %cusan_origPtrInt1626, %cusan_gepPtrInt1627, !dbg !788
  %cusan_isInvalid1636 = lshr i64 %cusan_leastBits1635, %cusan_shiftBaseSize1634, !dbg !788
  %cusan_isInvalidCmp1637 = icmp ugt i64 %cusan_isInvalid1636, 0, !dbg !788
  %cusan_isInvalidZExt1638 = zext i1 %cusan_isInvalidCmp1637 to i64, !dbg !788
  %cusan_isInvalidShifted1639 = shl i64 %cusan_isInvalidZExt1638, 63, !dbg !788
  %cusan_newGEPInt1640 = or i64 %cusan_gepPtrInt1627, %cusan_isInvalidShifted1639, !dbg !788
  %cusan_newGEP1641 = inttoptr i64 %cusan_newGEPInt1640 to ptr, !dbg !788
  %cusan_ptrInt5911 = ptrtoint ptr %cusan_newGEP1641 to i64, !dbg !788
  %cusan_isInvalidPtr5912 = icmp uge i64 %cusan_ptrInt5911, -9223372036854775808, !dbg !788
  %cusan_rawPtrInt5913 = and i64 %cusan_ptrInt5911, -1152640029630136321, !dbg !788
  %cusan_rawPtr5914 = inttoptr i64 %cusan_rawPtrInt5913 to ptr, !dbg !788
  %cusan_isLocalShifted5915 = lshr i64 %cusan_ptrInt5911, 48, !dbg !788
  %cusan_isLocal5916 = and i64 %cusan_isLocalShifted5915, 1, !dbg !788
  %cusan_dynOff5917 = mul i64 %cusan_isLocal5916, 8, !dbg !788
  %cusan_dynOff5918 = add i64 %cusan_dynOff5917, 41, !dbg !788
  %cusan_ptrEpoch5919 = lshr i64 %cusan_ptrInt5911, 54, !dbg !788
  %cusan_ptrEpochCast5920 = trunc i64 %cusan_ptrEpoch5919 to i8, !dbg !788
  %cusan_isEpochInvalid5921 = icmp ugt i8 %cusan_ptrEpochCast5920, %cusan_epochRem, !dbg !788
  %cusan_isLocali15922 = trunc i64 %cusan_isLocal5916 to i1, !dbg !788
  %cusan_isEpochInvalidOrPtr5923 = and i1 %cusan_isEpochInvalid5921, %cusan_isLocali15922, !dbg !788
  %cusan_tagPart5924 = lshr i64 %cusan_ptrInt5911, %cusan_dynOff5918, !dbg !788
  %cusan_tag5925 = and i64 %cusan_tagPart5924, 63, !dbg !788
  %cusan_alignMask5926 = shl i64 8, %cusan_tag5925, !dbg !788
  %cusan_alignMask5927 = sub i64 %cusan_alignMask5926, 1, !dbg !788
  %cusan_alignMask5928 = xor i64 %cusan_alignMask5927, -1, !dbg !788
  %cusan_alignedPtrInt5929 = and i64 %cusan_rawPtrInt5913, %cusan_alignMask5928, !dbg !788
  %cusan_alignedPtr5930 = inttoptr i64 %cusan_alignedPtrInt5929 to ptr, !dbg !788
  %cusan_exactSize5931 = load i64, ptr %cusan_alignedPtr5930, align 8, !dbg !788
  %cusan_bound5932 = add i64 %cusan_rawPtrInt5913, 4, !dbg !788
  %cusan_sizeBound5933 = add i64 %cusan_alignedPtrInt5929, %cusan_exactSize5931, !dbg !788
  %cusan_isInvalid5934 = icmp ugt i64 %cusan_bound5932, %cusan_sizeBound5933, !dbg !788
  %cusan_accessOff5935 = sub i64 %cusan_rawPtrInt5913, %cusan_alignedPtrInt5929, !dbg !788
  %cusan_isInvalidLeft5936 = icmp slt i64 %cusan_accessOff5935, 8, !dbg !788
  %cusan_isInvalid5937 = or i1 %cusan_isInvalid5934, %cusan_isInvalidLeft5936, !dbg !788
  %cusan_isInvalidFinal5938 = or i1 %cusan_isInvalid5937, %cusan_isInvalidPtr5912, !dbg !788
  %cusan_isInvalidOrEpoch5939 = or i1 %cusan_isInvalidFinal5938, %cusan_isEpochInvalidOrPtr5923, !dbg !788
  br i1 %cusan_isInvalidOrEpoch5939, label %cusan_warn5940, label %mem.cont5941, !dbg !788, !prof !19

mem.cont5941:                                     ; preds = %cusan_warn5940, %mem.cont5910
  %1493 = load float, ptr %cusan_rawPtr5914, align 4, !dbg !788, !tbaa !77, !cusan_instrumented !14
  %1494 = fpext contract float %1493 to double, !dbg !788
  %1495 = fmul contract double %1470, %1494, !dbg !789
  %1496 = fadd contract double %1495, %1490, !dbg !790
  %1497 = fptrunc contract double %1496 to float, !dbg !787
  %cusan_ptrInt5942 = ptrtoint ptr %cusan_newGEP1625 to i64, !dbg !791
  %cusan_isInvalidPtr5943 = icmp uge i64 %cusan_ptrInt5942, -9223372036854775808, !dbg !791
  %cusan_rawPtrInt5944 = and i64 %cusan_ptrInt5942, -1152640029630136321, !dbg !791
  %cusan_rawPtr5945 = inttoptr i64 %cusan_rawPtrInt5944 to ptr, !dbg !791
  %cusan_isLocalShifted5946 = lshr i64 %cusan_ptrInt5942, 48, !dbg !791
  %cusan_isLocal5947 = and i64 %cusan_isLocalShifted5946, 1, !dbg !791
  %cusan_dynOff5948 = mul i64 %cusan_isLocal5947, 8, !dbg !791
  %cusan_dynOff5949 = add i64 %cusan_dynOff5948, 41, !dbg !791
  %cusan_ptrEpoch5950 = lshr i64 %cusan_ptrInt5942, 54, !dbg !791
  %cusan_ptrEpochCast5951 = trunc i64 %cusan_ptrEpoch5950 to i8, !dbg !791
  %cusan_isEpochInvalid5952 = icmp ugt i8 %cusan_ptrEpochCast5951, %cusan_epochRem, !dbg !791
  %cusan_isLocali15953 = trunc i64 %cusan_isLocal5947 to i1, !dbg !791
  %cusan_isEpochInvalidOrPtr5954 = and i1 %cusan_isEpochInvalid5952, %cusan_isLocali15953, !dbg !791
  %cusan_tagPart5955 = lshr i64 %cusan_ptrInt5942, %cusan_dynOff5949, !dbg !791
  %cusan_tag5956 = and i64 %cusan_tagPart5955, 63, !dbg !791
  %cusan_alignMask5957 = shl i64 8, %cusan_tag5956, !dbg !791
  %cusan_alignMask5958 = sub i64 %cusan_alignMask5957, 1, !dbg !791
  %cusan_alignMask5959 = xor i64 %cusan_alignMask5958, -1, !dbg !791
  %cusan_alignedPtrInt5960 = and i64 %cusan_rawPtrInt5944, %cusan_alignMask5959, !dbg !791
  %cusan_alignedPtr5961 = inttoptr i64 %cusan_alignedPtrInt5960 to ptr, !dbg !791
  %cusan_exactSize5962 = load i64, ptr %cusan_alignedPtr5961, align 8, !dbg !791
  %cusan_bound5963 = add i64 %cusan_rawPtrInt5944, 4, !dbg !791
  %cusan_sizeBound5964 = add i64 %cusan_alignedPtrInt5960, %cusan_exactSize5962, !dbg !791
  %cusan_isInvalid5965 = icmp ugt i64 %cusan_bound5963, %cusan_sizeBound5964, !dbg !791
  %cusan_accessOff5966 = sub i64 %cusan_rawPtrInt5944, %cusan_alignedPtrInt5960, !dbg !791
  %cusan_isInvalidLeft5967 = icmp slt i64 %cusan_accessOff5966, 8, !dbg !791
  %cusan_isInvalid5968 = or i1 %cusan_isInvalid5965, %cusan_isInvalidLeft5967, !dbg !791
  %cusan_isInvalidFinal5969 = or i1 %cusan_isInvalid5968, %cusan_isInvalidPtr5943, !dbg !791
  %cusan_isInvalidOrEpoch5970 = or i1 %cusan_isInvalidFinal5969, %cusan_isEpochInvalidOrPtr5954, !dbg !791
  br i1 %cusan_isInvalidOrEpoch5970, label %cusan_warn5971, label %mem.cont5972, !dbg !791, !prof !19

mem.cont5972:                                     ; preds = %cusan_warn5971, %mem.cont5941
  store float %1497, ptr %cusan_rawPtr5945, align 4, !dbg !791, !tbaa !77, !cusan_instrumented !14
  %1498 = add nuw nsw i32 %1473, 256, !dbg !792
  %1499 = icmp slt i32 %1498, %1459, !dbg !774
  br i1 %1499, label %1472, label %.loopexit.loopexit, !dbg !775, !llvm.loop !793

.loopexit.loopexit:                               ; preds = %mem.cont5972
  br label %.loopexit, !dbg !795

.loopexit:                                        ; preds = %.loopexit.loopexit, %mem.cont5828, %1425
  ret void, !dbg !795

cusan_warn:                                       ; preds = %0
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !15, !cusan_instrumented !14
  br label %mem.cont, !dbg !15

cusan_warn1646:                                   ; preds = %mem.cont
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !23, !cusan_instrumented !14
  br label %mem.cont1647, !dbg !23

cusan_warn1653:                                   ; preds = %17
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !33, !cusan_instrumented !14
  br label %mem.cont1654, !dbg !33

cusan_warn1660:                                   ; preds = %mem.cont1654
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !37, !cusan_instrumented !14
  br label %mem.cont1661, !dbg !37

cusan_warn1667:                                   ; preds = %29
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !14
  br label %mem.cont1668, !dbg !40

cusan_warn1672:                                   ; preds = %mem.cont1668
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !42, !cusan_instrumented !14
  br label %mem.cont1673, !dbg !42

cusan_warn1679:                                   ; preds = %mem.cont1673
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !47, !cusan_instrumented !14
  br label %mem.cont1680, !dbg !47

cusan_warn1693:                                   ; preds = %mem.cont1680
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !49, !cusan_instrumented !14
  br label %mem.cont1694, !dbg !49

cusan_warn1700:                                   ; preds = %mem.cont1694
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !51, !cusan_instrumented !14
  br label %mem.cont1701, !dbg !51

cusan_warn1731:                                   ; preds = %mem.cont1701
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !14
  br label %mem.cont1732, !dbg !54

cusan_warn1738:                                   ; preds = %mem.cont1732
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !55, !cusan_instrumented !14
  br label %mem.cont1739, !dbg !55

cusan_warn1769:                                   ; preds = %mem.cont1739
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !14
  br label %mem.cont1770, !dbg !57

cusan_warn1776:                                   ; preds = %mem.cont1770
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !58, !cusan_instrumented !14
  br label %mem.cont1777, !dbg !58

cusan_warn1807:                                   ; preds = %mem.cont1777
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !61, !cusan_instrumented !14
  br label %mem.cont1808, !dbg !61

cusan_warn1812:                                   ; preds = %54
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1813

cusan_warn1817:                                   ; preds = %57
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1818

cusan_warn1824:                                   ; preds = %mem.cont1818
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1825

cusan_warn1831:                                   ; preds = %mem.cont1825
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1832

cusan_warn1862:                                   ; preds = %mem.cont1832
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1863

cusan_warn1869:                                   ; preds = %mem.cont1863
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1870

cusan_warn1900:                                   ; preds = %mem.cont1870
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1901

cusan_warn1905:                                   ; preds = %mem.cont1901
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1906

cusan_warn1910:                                   ; preds = %mem.cont1906
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont1911

cusan_warn1941:                                   ; preds = %77
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !76, !cusan_instrumented !14
  br label %mem.cont1942, !dbg !76

cusan_warn1972:                                   ; preds = %mem.cont1942
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !81, !cusan_instrumented !14
  br label %mem.cont1973, !dbg !81

cusan_warn1979:                                   ; preds = %102
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !88, !cusan_instrumented !14
  br label %mem.cont1980, !dbg !88

cusan_warn1986:                                   ; preds = %mem.cont1980
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !14
  br label %mem.cont1987, !dbg !89

cusan_warn1991:                                   ; preds = %mem.cont1987
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !90, !cusan_instrumented !14
  br label %mem.cont1992, !dbg !90

cusan_warn1998:                                   ; preds = %mem.cont1992
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !92, !cusan_instrumented !14
  br label %mem.cont1999, !dbg !92

cusan_warn2003:                                   ; preds = %mem.cont1999
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2004

cusan_warn2034:                                   ; preds = %119
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !93, !cusan_instrumented !14
  br label %mem.cont2035, !dbg !93

cusan_warn2065:                                   ; preds = %mem.cont2035
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !87, !cusan_instrumented !14
  br label %mem.cont2066, !dbg !87

cusan_warn2070:                                   ; preds = %mem.cont2066
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2071

cusan_warn2075:                                   ; preds = %mem.cont2071
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2076

cusan_warn2080:                                   ; preds = %mem.cont2076
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2081

cusan_warn2087:                                   ; preds = %mem.cont2081
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2088

cusan_warn2118:                                   ; preds = %132
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !108, !cusan_instrumented !14
  br label %mem.cont2119, !dbg !108

cusan_warn2149:                                   ; preds = %mem.cont2119
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !110, !cusan_instrumented !14
  br label %mem.cont2150, !dbg !110

cusan_warn2156:                                   ; preds = %.loopexit137
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !115, !cusan_instrumented !14
  br label %mem.cont2157, !dbg !115

cusan_warn2163:                                   ; preds = %mem.cont2157
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !116, !cusan_instrumented !14
  br label %mem.cont2164, !dbg !116

cusan_warn2168:                                   ; preds = %mem.cont2164
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2169

cusan_warn2173:                                   ; preds = %163
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2174

cusan_warn2204:                                   ; preds = %166
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !128, !cusan_instrumented !14
  br label %mem.cont2205, !dbg !128

cusan_warn2211:                                   ; preds = %mem.cont2205
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !130, !cusan_instrumented !14
  br label %mem.cont2212, !dbg !130

cusan_warn2216:                                   ; preds = %.loopexit136
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2217

cusan_warn2221:                                   ; preds = %190
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2222

cusan_warn2226:                                   ; preds = %mem.cont2222
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2227

cusan_warn2231:                                   ; preds = %mem.cont2227
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2232

cusan_warn2236:                                   ; preds = %mem.cont2232
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2237

cusan_warn2241:                                   ; preds = %mem.cont2237
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2242

cusan_warn2246:                                   ; preds = %mem.cont2242
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2247

cusan_warn2251:                                   ; preds = %mem.cont2247
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2252

cusan_warn2258:                                   ; preds = %mem.cont2252
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2259

cusan_warn2265:                                   ; preds = %230
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2266

cusan_warn2272:                                   ; preds = %240
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !159, !cusan_instrumented !14
  br label %mem.cont2273, !dbg !159

cusan_warn2303:                                   ; preds = %mem.cont2273
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !161, !cusan_instrumented !14
  br label %mem.cont2304, !dbg !161

cusan_warn2334:                                   ; preds = %.loopexit134
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !173, !cusan_instrumented !14
  br label %mem.cont2335, !dbg !173

cusan_warn2339:                                   ; preds = %.loopexit135
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2340

cusan_warn2344:                                   ; preds = %266
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2345

cusan_warn2349:                                   ; preds = %mem.cont2345
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2350

cusan_warn2354:                                   ; preds = %mem.cont2350
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2355

cusan_warn2359:                                   ; preds = %mem.cont2355
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2360

cusan_warn2364:                                   ; preds = %mem.cont2360
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2365

cusan_warn2371:                                   ; preds = %mem.cont2365
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2372

cusan_warn2378:                                   ; preds = %297
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !192, !cusan_instrumented !14
  br label %mem.cont2379, !dbg !192

cusan_warn2409:                                   ; preds = %mem.cont2379
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !195, !cusan_instrumented !14
  br label %mem.cont2410, !dbg !195

cusan_warn2440:                                   ; preds = %307
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !73, !cusan_instrumented !14
  br label %mem.cont2441, !dbg !73

cusan_warn2445:                                   ; preds = %.loopexit132
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2446

cusan_warn2450:                                   ; preds = %315
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2451

cusan_warn2457:                                   ; preds = %323
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2458

cusan_warn2488:                                   ; preds = %326
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !206, !cusan_instrumented !14
  br label %mem.cont2489, !dbg !206

cusan_warn2519:                                   ; preds = %mem.cont2489
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !208, !cusan_instrumented !14
  br label %mem.cont2520, !dbg !208

cusan_warn2524:                                   ; preds = %.loopexit131
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2525

cusan_warn2529:                                   ; preds = %339
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2530

cusan_warn2534:                                   ; preds = %mem.cont2530
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2535

cusan_warn2539:                                   ; preds = %mem.cont2535
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2540

cusan_warn2546:                                   ; preds = %mem.cont2540
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2547

cusan_warn2551:                                   ; preds = %mem.cont2547
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2552

cusan_warn2558:                                   ; preds = %mem.cont2552
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2559

cusan_warn2589:                                   ; preds = %353
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !232, !cusan_instrumented !14
  br label %mem.cont2590, !dbg !232

cusan_warn2620:                                   ; preds = %mem.cont2590
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !234, !cusan_instrumented !14
  br label %mem.cont2621, !dbg !234

cusan_warn2625:                                   ; preds = %.loopexit129
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2626

cusan_warn2630:                                   ; preds = %376
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2631

cusan_warn2635:                                   ; preds = %mem.cont2631
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2636

cusan_warn2640:                                   ; preds = %mem.cont2636
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2641

cusan_warn2647:                                   ; preds = %mem.cont2641
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2648

cusan_warn2652:                                   ; preds = %mem.cont2648
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2653

cusan_warn2659:                                   ; preds = %mem.cont2653
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2660

cusan_warn2690:                                   ; preds = %390
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !254, !cusan_instrumented !14
  br label %mem.cont2691, !dbg !254

cusan_warn2721:                                   ; preds = %mem.cont2691
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !256, !cusan_instrumented !14
  br label %mem.cont2722, !dbg !256

cusan_warn2728:                                   ; preds = %411
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2729

cusan_warn2735:                                   ; preds = %mem.cont2729
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2736

cusan_warn2766:                                   ; preds = %418
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !262, !cusan_instrumented !14
  br label %mem.cont2767, !dbg !262

cusan_warn2797:                                   ; preds = %mem.cont2767
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !263, !cusan_instrumented !14
  br label %mem.cont2798, !dbg !263

cusan_warn2828:                                   ; preds = %mem.cont2798
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !265, !cusan_instrumented !14
  br label %mem.cont2829, !dbg !265

cusan_warn2833:                                   ; preds = %.loopexit127
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2834

cusan_warn2840:                                   ; preds = %437
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2841

cusan_warn2871:                                   ; preds = %440
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !275, !cusan_instrumented !14
  br label %mem.cont2872, !dbg !275

cusan_warn2902:                                   ; preds = %mem.cont2872
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !277, !cusan_instrumented !14
  br label %mem.cont2903, !dbg !277

cusan_warn2907:                                   ; preds = %.loopexit126
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2908

cusan_warn2912:                                   ; preds = %453
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2913

cusan_warn2917:                                   ; preds = %mem.cont2913
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2918

cusan_warn2922:                                   ; preds = %mem.cont2918
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2923

cusan_warn2929:                                   ; preds = %mem.cont2923
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2930

cusan_warn2936:                                   ; preds = %mem.cont2930
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont2937

cusan_warn2967:                                   ; preds = %466
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !301, !cusan_instrumented !14
  br label %mem.cont2968, !dbg !301

cusan_warn2998:                                   ; preds = %mem.cont2968
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !303, !cusan_instrumented !14
  br label %mem.cont2999, !dbg !303

cusan_warn3003:                                   ; preds = %.loopexit124
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3004

cusan_warn3008:                                   ; preds = %489
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3009

cusan_warn3013:                                   ; preds = %mem.cont3009
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3014

cusan_warn3018:                                   ; preds = %mem.cont3014
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3019

cusan_warn3025:                                   ; preds = %mem.cont3019
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3026

cusan_warn3032:                                   ; preds = %mem.cont3026
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3033

cusan_warn3063:                                   ; preds = %502
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !323, !cusan_instrumented !14
  br label %mem.cont3064, !dbg !323

cusan_warn3094:                                   ; preds = %mem.cont3064
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !325, !cusan_instrumented !14
  br label %mem.cont3095, !dbg !325

cusan_warn3101:                                   ; preds = %523
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3102

cusan_warn3108:                                   ; preds = %mem.cont3102
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3109

cusan_warn3139:                                   ; preds = %530
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !331, !cusan_instrumented !14
  br label %mem.cont3140, !dbg !331

cusan_warn3170:                                   ; preds = %mem.cont3140
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !332, !cusan_instrumented !14
  br label %mem.cont3171, !dbg !332

cusan_warn3201:                                   ; preds = %mem.cont3171
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !334, !cusan_instrumented !14
  br label %mem.cont3202, !dbg !334

cusan_warn3206:                                   ; preds = %.loopexit122
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3207

cusan_warn3213:                                   ; preds = %542
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3214

cusan_warn3220:                                   ; preds = %mem.cont3214
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3221

cusan_warn3251:                                   ; preds = %549
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !344, !cusan_instrumented !14
  br label %mem.cont3252, !dbg !344

cusan_warn3282:                                   ; preds = %mem.cont3252
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !347, !cusan_instrumented !14
  br label %mem.cont3283, !dbg !347

cusan_warn3287:                                   ; preds = %558
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3288

cusan_warn3292:                                   ; preds = %mem.cont3288
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3293

cusan_warn3297:                                   ; preds = %mem.cont3293
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3298

cusan_warn3302:                                   ; preds = %mem.cont3298
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3303

cusan_warn3307:                                   ; preds = %mem.cont3303
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3308

cusan_warn3314:                                   ; preds = %mem.cont3308
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3315

cusan_warn3321:                                   ; preds = %589
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !361, !cusan_instrumented !14
  br label %mem.cont3322, !dbg !361

cusan_warn3352:                                   ; preds = %mem.cont3322
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !364, !cusan_instrumented !14
  br label %mem.cont3353, !dbg !364

cusan_warn3383:                                   ; preds = %599
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !73, !cusan_instrumented !14
  br label %mem.cont3384, !dbg !73

cusan_warn3388:                                   ; preds = %605
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3389

cusan_warn3395:                                   ; preds = %613
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3396

cusan_warn3426:                                   ; preds = %616
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !374, !cusan_instrumented !14
  br label %mem.cont3427, !dbg !374

cusan_warn3457:                                   ; preds = %mem.cont3427
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !376, !cusan_instrumented !14
  br label %mem.cont3458, !dbg !376

cusan_warn3462:                                   ; preds = %627
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3463

cusan_warn3467:                                   ; preds = %mem.cont3463
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3468

cusan_warn3472:                                   ; preds = %mem.cont3468
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3473

cusan_warn3479:                                   ; preds = %mem.cont3473
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3480

cusan_warn3484:                                   ; preds = %mem.cont3480
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3485

cusan_warn3491:                                   ; preds = %mem.cont3485
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3492

cusan_warn3522:                                   ; preds = %641
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !395, !cusan_instrumented !14
  br label %mem.cont3523, !dbg !395

cusan_warn3553:                                   ; preds = %mem.cont3523
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !397, !cusan_instrumented !14
  br label %mem.cont3554, !dbg !397

cusan_warn3558:                                   ; preds = %662
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3559

cusan_warn3563:                                   ; preds = %mem.cont3559
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3564

cusan_warn3570:                                   ; preds = %mem.cont3564
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3571

cusan_warn3575:                                   ; preds = %mem.cont3571
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3576

cusan_warn3582:                                   ; preds = %mem.cont3576
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3583

cusan_warn3613:                                   ; preds = %674
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !411, !cusan_instrumented !14
  br label %mem.cont3614, !dbg !411

cusan_warn3644:                                   ; preds = %mem.cont3614
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !413, !cusan_instrumented !14
  br label %mem.cont3645, !dbg !413

cusan_warn3651:                                   ; preds = %695
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3652

cusan_warn3658:                                   ; preds = %mem.cont3652
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3659

cusan_warn3689:                                   ; preds = %705
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !421, !cusan_instrumented !14
  br label %mem.cont3690, !dbg !421

cusan_warn3720:                                   ; preds = %mem.cont3690
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !422, !cusan_instrumented !14
  br label %mem.cont3721, !dbg !422

cusan_warn3751:                                   ; preds = %mem.cont3721
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !424, !cusan_instrumented !14
  br label %mem.cont3752, !dbg !424

cusan_warn3758:                                   ; preds = %718
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3759

cusan_warn3789:                                   ; preds = %721
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !430, !cusan_instrumented !14
  br label %mem.cont3790, !dbg !430

cusan_warn3820:                                   ; preds = %mem.cont3790
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !432, !cusan_instrumented !14
  br label %mem.cont3821, !dbg !432

cusan_warn3825:                                   ; preds = %732
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3826

cusan_warn3830:                                   ; preds = %mem.cont3826
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3831

cusan_warn3835:                                   ; preds = %mem.cont3831
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3836

cusan_warn3842:                                   ; preds = %mem.cont3836
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3843

cusan_warn3849:                                   ; preds = %mem.cont3843
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3850

cusan_warn3880:                                   ; preds = %745
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !451, !cusan_instrumented !14
  br label %mem.cont3881, !dbg !451

cusan_warn3911:                                   ; preds = %mem.cont3881
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !453, !cusan_instrumented !14
  br label %mem.cont3912, !dbg !453

cusan_warn3916:                                   ; preds = %766
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3917

cusan_warn3921:                                   ; preds = %mem.cont3917
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3922

cusan_warn3926:                                   ; preds = %mem.cont3922
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3927

cusan_warn3933:                                   ; preds = %mem.cont3927
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3934

cusan_warn3940:                                   ; preds = %mem.cont3934
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont3941

cusan_warn3971:                                   ; preds = %779
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !469, !cusan_instrumented !14
  br label %mem.cont3972, !dbg !469

cusan_warn4002:                                   ; preds = %mem.cont3972
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !471, !cusan_instrumented !14
  br label %mem.cont4003, !dbg !471

cusan_warn4009:                                   ; preds = %800
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4010

cusan_warn4016:                                   ; preds = %mem.cont4010
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4017

cusan_warn4047:                                   ; preds = %807
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !478, !cusan_instrumented !14
  br label %mem.cont4048, !dbg !478

cusan_warn4078:                                   ; preds = %mem.cont4048
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !479, !cusan_instrumented !14
  br label %mem.cont4079, !dbg !479

cusan_warn4109:                                   ; preds = %mem.cont4079
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !481, !cusan_instrumented !14
  br label %mem.cont4110, !dbg !481

cusan_warn4116:                                   ; preds = %817
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4117

cusan_warn4123:                                   ; preds = %mem.cont4117
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4124

cusan_warn4154:                                   ; preds = %825
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !488, !cusan_instrumented !14
  br label %mem.cont4155, !dbg !488

cusan_warn4185:                                   ; preds = %mem.cont4155
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !489, !cusan_instrumented !14
  br label %mem.cont4186, !dbg !489

cusan_warn4216:                                   ; preds = %mem.cont4186
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !501, !cusan_instrumented !14
  br label %mem.cont4217, !dbg !501

cusan_warn4221:                                   ; preds = %.loopexit109
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4222

cusan_warn4228:                                   ; preds = %842
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4229

cusan_warn4259:                                   ; preds = %846
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !511, !cusan_instrumented !14
  br label %mem.cont4260, !dbg !511

cusan_warn4290:                                   ; preds = %mem.cont4260
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !514, !cusan_instrumented !14
  br label %mem.cont4291, !dbg !514

cusan_warn4295:                                   ; preds = %.loopexit108
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4296

cusan_warn4300:                                   ; preds = %857
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4301

cusan_warn4331:                                   ; preds = %871
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !523, !cusan_instrumented !14
  br label %mem.cont4332, !dbg !523

cusan_warn4362:                                   ; preds = %mem.cont4332
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !523, !cusan_instrumented !14
  br label %mem.cont4363, !dbg !523

cusan_warn4393:                                   ; preds = %mem.cont4363
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !523, !cusan_instrumented !14
  br label %mem.cont4394, !dbg !523

cusan_warn4424:                                   ; preds = %mem.cont4394
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !523, !cusan_instrumented !14
  br label %mem.cont4425, !dbg !523

cusan_warn4455:                                   ; preds = %.preheader103
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !523, !cusan_instrumented !14
  br label %mem.cont4456, !dbg !523

cusan_warn4462:                                   ; preds = %.loopexit104
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !531, !cusan_instrumented !14
  br label %mem.cont4463, !dbg !531

cusan_warn4467:                                   ; preds = %.loopexit107
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4468

cusan_warn4472:                                   ; preds = %918
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4473

cusan_warn4479:                                   ; preds = %928
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4480

cusan_warn4510:                                   ; preds = %.preheader100
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !543, !cusan_instrumented !14
  br label %mem.cont4511, !dbg !543

cusan_warn4541:                                   ; preds = %mem.cont4511
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !543, !cusan_instrumented !14
  br label %mem.cont4542, !dbg !543

cusan_warn4572:                                   ; preds = %mem.cont4542
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !543, !cusan_instrumented !14
  br label %mem.cont4573, !dbg !543

cusan_warn4603:                                   ; preds = %mem.cont4573
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !543, !cusan_instrumented !14
  br label %mem.cont4604, !dbg !543

cusan_warn4634:                                   ; preds = %.preheader98
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !543, !cusan_instrumented !14
  br label %mem.cont4635, !dbg !543

cusan_warn4641:                                   ; preds = %.loopexit99
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !550, !cusan_instrumented !14
  br label %mem.cont4642, !dbg !550

cusan_warn4648:                                   ; preds = %991
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !559, !cusan_instrumented !14
  br label %mem.cont4649, !dbg !559

cusan_warn4655:                                   ; preds = %mem.cont4649
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !559, !cusan_instrumented !14
  br label %mem.cont4656, !dbg !559

cusan_warn4662:                                   ; preds = %mem.cont4656
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !559, !cusan_instrumented !14
  br label %mem.cont4663, !dbg !559

cusan_warn4669:                                   ; preds = %mem.cont4663
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !559, !cusan_instrumented !14
  br label %mem.cont4670, !dbg !559

cusan_warn4674:                                   ; preds = %1021
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4675

cusan_warn4681:                                   ; preds = %1029
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !568, !cusan_instrumented !14
  br label %mem.cont4682, !dbg !568

cusan_warn4688:                                   ; preds = %mem.cont4682
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !568, !cusan_instrumented !14
  br label %mem.cont4689, !dbg !568

cusan_warn4695:                                   ; preds = %mem.cont4689
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !568, !cusan_instrumented !14
  br label %mem.cont4696, !dbg !568

cusan_warn4702:                                   ; preds = %mem.cont4696
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !568, !cusan_instrumented !14
  br label %mem.cont4703, !dbg !568

cusan_warn4709:                                   ; preds = %.preheader92
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !559, !cusan_instrumented !14
  br label %mem.cont4710, !dbg !559

cusan_warn4716:                                   ; preds = %.preheader95
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !568, !cusan_instrumented !14
  br label %mem.cont4717, !dbg !568

cusan_warn4723:                                   ; preds = %1106
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4724

cusan_warn4754:                                   ; preds = %1111
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !599, !cusan_instrumented !14
  br label %mem.cont4755, !dbg !599

cusan_warn4785:                                   ; preds = %mem.cont4755
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !601, !cusan_instrumented !14
  br label %mem.cont4786, !dbg !601

cusan_warn4792:                                   ; preds = %1119
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4793

cusan_warn4799:                                   ; preds = %mem.cont4793
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4800

cusan_warn4830:                                   ; preds = %1128
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !608, !cusan_instrumented !14
  br label %mem.cont4831, !dbg !608

cusan_warn4861:                                   ; preds = %mem.cont4831
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !609, !cusan_instrumented !14
  br label %mem.cont4862, !dbg !609

cusan_warn4892:                                   ; preds = %mem.cont4862
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !613, !cusan_instrumented !14
  br label %mem.cont4893, !dbg !613

cusan_warn4899:                                   ; preds = %1140
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4900

cusan_warn4906:                                   ; preds = %mem.cont4900
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont4907

cusan_warn4937:                                   ; preds = %1147
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !620, !cusan_instrumented !14
  br label %mem.cont4938, !dbg !620

cusan_warn4968:                                   ; preds = %mem.cont4938
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !621, !cusan_instrumented !14
  br label %mem.cont4969, !dbg !621

cusan_warn4999:                                   ; preds = %mem.cont4969
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !623, !cusan_instrumented !14
  br label %mem.cont5000, !dbg !623

cusan_warn5004:                                   ; preds = %.loopexit89
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !629, !cusan_instrumented !14
  br label %mem.cont5005, !dbg !629

cusan_warn5009:                                   ; preds = %mem.cont5005
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5010

cusan_warn5016:                                   ; preds = %1160
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !634, !cusan_instrumented !14
  br label %mem.cont5017, !dbg !634

cusan_warn5021:                                   ; preds = %mem.cont5017
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !636, !cusan_instrumented !14
  br label %mem.cont5022, !dbg !636

cusan_warn5052:                                   ; preds = %mem.cont5022
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !640, !cusan_instrumented !14
  br label %mem.cont5053, !dbg !640

cusan_warn5083:                                   ; preds = %mem.cont5053
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !644, !cusan_instrumented !14
  br label %mem.cont5084, !dbg !644

cusan_warn5090:                                   ; preds = %mem.cont5084
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !646, !cusan_instrumented !14
  br label %mem.cont5091, !dbg !646

cusan_warn5121:                                   ; preds = %mem.cont5091
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !639, !cusan_instrumented !14
  br label %mem.cont5122, !dbg !639

cusan_warn5152:                                   ; preds = %mem.cont5122
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !648, !cusan_instrumented !14
  br label %mem.cont5153, !dbg !648

cusan_warn5157:                                   ; preds = %mem.cont5153
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5158

cusan_warn5164:                                   ; preds = %mem.cont5158
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5165

cusan_warn5195:                                   ; preds = %1192
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !73, !cusan_instrumented !14
  br label %mem.cont5196, !dbg !73

cusan_warn5200:                                   ; preds = %.loopexit88
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5201

cusan_warn5205:                                   ; preds = %mem.cont5201
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5206

cusan_warn5210:                                   ; preds = %1204
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5211

cusan_warn5215:                                   ; preds = %mem.cont5211
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5216

cusan_warn5220:                                   ; preds = %mem.cont5216
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5221

cusan_warn5225:                                   ; preds = %mem.cont5221
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5226

cusan_warn5230:                                   ; preds = %mem.cont5226
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5231

cusan_warn5235:                                   ; preds = %mem.cont5231
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5236

cusan_warn5242:                                   ; preds = %mem.cont5236
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5243

cusan_warn5249:                                   ; preds = %mem.cont5243
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5250

cusan_warn5256:                                   ; preds = %1244
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5257

cusan_warn5287:                                   ; preds = %1250
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !681, !cusan_instrumented !14
  br label %mem.cont5288, !dbg !681

cusan_warn5318:                                   ; preds = %.loopexit86
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !690, !cusan_instrumented !14
  br label %mem.cont5319, !dbg !690

cusan_warn5349:                                   ; preds = %mem.cont5319
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !694, !cusan_instrumented !14
  br label %mem.cont5350, !dbg !694

cusan_warn5354:                                   ; preds = %1272
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5355

cusan_warn5361:                                   ; preds = %1284
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5362

cusan_warn5392:                                   ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !704, !cusan_instrumented !14
  br label %mem.cont5393, !dbg !704

cusan_warn5423:                                   ; preds = %mem.cont5393
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !704, !cusan_instrumented !14
  br label %mem.cont5424, !dbg !704

cusan_warn5454:                                   ; preds = %1315
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !704, !cusan_instrumented !14
  br label %mem.cont5455, !dbg !704

cusan_warn5461:                                   ; preds = %1324
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !715, !cusan_instrumented !14
  br label %mem.cont5462, !dbg !715

cusan_warn5468:                                   ; preds = %mem.cont5462
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !717, !cusan_instrumented !14
  br label %mem.cont5469, !dbg !717

cusan_warn5475:                                   ; preds = %1341
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !725, !cusan_instrumented !14
  br label %mem.cont5476, !dbg !725

cusan_warn5482:                                   ; preds = %1350
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !727, !cusan_instrumented !14
  br label %mem.cont5483, !dbg !727

cusan_warn5489:                                   ; preds = %1354
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !725, !cusan_instrumented !14
  br label %mem.cont5490, !dbg !725

cusan_warn5496:                                   ; preds = %1363
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !727, !cusan_instrumented !14
  br label %mem.cont5497, !dbg !727

cusan_warn5503:                                   ; preds = %1381
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !725, !cusan_instrumented !14
  br label %mem.cont5504, !dbg !725

cusan_warn5510:                                   ; preds = %1386
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !727, !cusan_instrumented !14
  br label %mem.cont5511, !dbg !727

cusan_warn5515:                                   ; preds = %1393
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !736, !cusan_instrumented !14
  br label %mem.cont5516, !dbg !736

cusan_warn5520:                                   ; preds = %mem.cont5516
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !739, !cusan_instrumented !14
  br label %mem.cont5521, !dbg !739

cusan_warn5551:                                   ; preds = %mem.cont5521
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !742, !cusan_instrumented !14
  br label %mem.cont5552, !dbg !742

cusan_warn5558:                                   ; preds = %mem.cont5552
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !744, !cusan_instrumented !14
  br label %mem.cont5559, !dbg !744

cusan_warn5589:                                   ; preds = %mem.cont5559
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !746, !cusan_instrumented !14
  br label %mem.cont5590, !dbg !746

cusan_warn5620:                                   ; preds = %mem.cont5590
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !747, !cusan_instrumented !14
  br label %mem.cont5621, !dbg !747

cusan_warn5627:                                   ; preds = %mem.cont5621
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !751, !cusan_instrumented !14
  br label %mem.cont5628, !dbg !751

cusan_warn5658:                                   ; preds = %mem.cont5628
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !753, !cusan_instrumented !14
  br label %mem.cont5659, !dbg !753

cusan_warn5665:                                   ; preds = %1431
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !760, !cusan_instrumented !14
  br label %mem.cont5666, !dbg !760

cusan_warn5670:                                   ; preds = %mem.cont5666
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !761, !cusan_instrumented !14
  br label %mem.cont5671, !dbg !761

cusan_warn5677:                                   ; preds = %mem.cont5671
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !764, !cusan_instrumented !14
  br label %mem.cont5678, !dbg !764

cusan_warn5708:                                   ; preds = %mem.cont5678
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !765, !cusan_instrumented !14
  br label %mem.cont5709, !dbg !765

cusan_warn5715:                                   ; preds = %mem.cont5709
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !766, !cusan_instrumented !14
  br label %mem.cont5716, !dbg !766

cusan_warn5746:                                   ; preds = %mem.cont5716
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !768, !cusan_instrumented !14
  br label %mem.cont5747, !dbg !768

cusan_warn5753:                                   ; preds = %mem.cont5747
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !769, !cusan_instrumented !14
  br label %mem.cont5754, !dbg !769

cusan_warn5784:                                   ; preds = %mem.cont5754
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !770, !cusan_instrumented !14
  br label %mem.cont5785, !dbg !770

cusan_warn5791:                                   ; preds = %mem.cont5785
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !771, !cusan_instrumented !14
  br label %mem.cont5792, !dbg !771

cusan_warn5822:                                   ; preds = %mem.cont5792
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !773, !cusan_instrumented !14
  br label %mem.cont5823, !dbg !773

cusan_warn5827:                                   ; preds = %mem.cont5823
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5828

cusan_warn5832:                                   ; preds = %1461
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5833

cusan_warn5863:                                   ; preds = %mem.cont5833
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5864

cusan_warn5868:                                   ; preds = %mem.cont5864
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5869

cusan_warn5873:                                   ; preds = %mem.cont5869
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5874

cusan_warn5878:                                   ; preds = %mem.cont5874
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !14
  br label %mem.cont5879

cusan_warn5909:                                   ; preds = %1472
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !785, !cusan_instrumented !14
  br label %mem.cont5910, !dbg !785

cusan_warn5940:                                   ; preds = %mem.cont5910
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !788, !cusan_instrumented !14
  br label %mem.cont5941, !dbg !788

cusan_warn5971:                                   ; preds = %mem.cont5941
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !791, !cusan_instrumented !14
  br label %mem.cont5972, !dbg !791
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #2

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
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #5

attributes #0 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent nocallback nounwind }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #4 = { alwaysinline }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind }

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
!7 = !DIFile(filename: "main.cu", directory: "/home/john/nvidia/rodinia/cuda/heartwall")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "kernel", scope: !12, file: !12, line: 7, type: !13, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DIFile(filename: "./kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/heartwall")
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 72, column: 11, scope: !11)
!19 = !{!"branch_weights", i32 0, i32 1}
!20 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 73, column: 11, scope: !11)
!23 = !DILocation(line: 83, column: 21, scope: !11)
!24 = !{!25, !30, i64 8}
!25 = !{!"_ZTS20params_common_change", !26, i64 0, !30, i64 8}
!26 = !{!"p1 float", !27, i64 0}
!27 = !{!"any pointer", !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !{!"int", !28, i64 0}
!31 = !DILocation(line: 83, column: 30, scope: !11)
!32 = !DILocation(line: 90, column: 11, scope: !11)
!33 = !DILocation(line: 90, column: 24, scope: !11)
!34 = !{!35, !26, i64 32}
!35 = !{!"_ZTS13params_unique", !36, i64 0, !36, i64 8, !36, i64 16, !36, i64 24, !26, i64 32, !30, i64 40, !30, i64 44, !26, i64 48, !26, i64 56, !26, i64 64, !26, i64 72, !26, i64 80, !26, i64 88, !26, i64 96, !26, i64 104, !26, i64 112, !26, i64 120, !26, i64 128, !26, i64 136, !26, i64 144, !26, i64 152}
!36 = !{!"p1 int", !27, i64 0}
!37 = !DILocation(line: 90, column: 41, scope: !11)
!38 = !{!35, !30, i64 44}
!39 = !DILocation(line: 98, column: 13, scope: !11)
!40 = !DILocation(line: 101, column: 27, scope: !11)
!41 = !{!35, !30, i64 40}
!42 = !DILocation(line: 101, column: 45, scope: !11)
!43 = !{!44, !30, i64 16}
!44 = !{!"_ZTS13params_common", !30, i64 0, !30, i64 4, !30, i64 8, !45, i64 12, !30, i64 16, !30, i64 20, !30, i64 24, !30, i64 28, !30, i64 32, !30, i64 36, !30, i64 40, !36, i64 48, !36, i64 56, !36, i64 64, !36, i64 72, !36, i64 80, !36, i64 88, !36, i64 96, !36, i64 104, !26, i64 112, !30, i64 120, !30, i64 124, !36, i64 128, !36, i64 136, !36, i64 144, !36, i64 152, !36, i64 160, !36, i64 168, !36, i64 176, !36, i64 184, !26, i64 192, !30, i64 200, !30, i64 204, !30, i64 208, !30, i64 212, !30, i64 216, !30, i64 220, !30, i64 224, !30, i64 228, !30, i64 232, !30, i64 236, !30, i64 240, !30, i64 244, !30, i64 248, !30, i64 252, !30, i64 256, !30, i64 260, !30, i64 264, !30, i64 268, !30, i64 272, !30, i64 276, !30, i64 280, !30, i64 284, !30, i64 288, !30, i64 292, !30, i64 296, !30, i64 300, !30, i64 304, !30, i64 308, !30, i64 312, !30, i64 316, !30, i64 320, !30, i64 324, !30, i64 328, !30, i64 332, !30, i64 336, !30, i64 340, !30, i64 344, !30, i64 348, !30, i64 352, !30, i64 356, !30, i64 360, !30, i64 364, !30, i64 368, !30, i64 372, !30, i64 376, !30, i64 380, !30, i64 384, !30, i64 388, !30, i64 392, !30, i64 396, !30, i64 400, !30, i64 404, !30, i64 408, !30, i64 412, !30, i64 416, !30, i64 420, !30, i64 424, !30, i64 428, !30, i64 432, !30, i64 436, !30, i64 440, !30, i64 444, !30, i64 448, !30, i64 452, !30, i64 456, !30, i64 460, !30, i64 464, !30, i64 468, !30, i64 472, !30, i64 476, !30, i64 480, !30, i64 484, !30, i64 488, !30, i64 492, !30, i64 496, !30, i64 500, !30, i64 504, !30, i64 508, !30, i64 512}
!45 = !{!"float", !28, i64 0}
!46 = !DILocation(line: 101, column: 35, scope: !11)
!47 = !DILocation(line: 102, column: 51, scope: !11)
!48 = !{!35, !36, i64 0}
!49 = !DILocation(line: 102, column: 38, scope: !11)
!50 = !{!30, !30, i64 0}
!51 = !DILocation(line: 102, column: 17, scope: !11)
!52 = !{!35, !36, i64 16}
!53 = !DILocation(line: 102, column: 4, scope: !11)
!54 = !DILocation(line: 102, column: 36, scope: !11)
!55 = !DILocation(line: 103, column: 51, scope: !11)
!56 = !{!35, !36, i64 8}
!57 = !DILocation(line: 103, column: 38, scope: !11)
!58 = !DILocation(line: 103, column: 17, scope: !11)
!59 = !{!35, !36, i64 24}
!60 = !DILocation(line: 103, column: 4, scope: !11)
!61 = !DILocation(line: 103, column: 36, scope: !11)
!62 = !DILocation(line: 105, column: 3, scope: !11)
!63 = !{!44, !30, i64 212}
!64 = !DILocation(line: 113, column: 16, scope: !11)
!65 = !DILocation(line: 113, column: 3, scope: !11)
!66 = !{!44, !30, i64 204}
!67 = !DILocation(line: 117, column: 21, scope: !11)
!68 = !{!44, !30, i64 20}
!69 = !{!25, !26, i64 0}
!70 = !DILocation(line: 116, column: 17, scope: !11)
!71 = !DILocation(line: 116, column: 21, scope: !11)
!72 = !DILocation(line: 118, column: 37, scope: !11)
!73 = !DILocation(line: 0, scope: !11)
!74 = !DILocation(line: 126, column: 25, scope: !11)
!75 = !DILocation(line: 126, column: 45, scope: !11)
!76 = !DILocation(line: 129, column: 37, scope: !11)
!77 = !{!45, !45, i64 0}
!78 = !DILocation(line: 129, column: 12, scope: !11)
!79 = !DILocation(line: 129, column: 29, scope: !11)
!80 = !DILocation(line: 129, column: 4, scope: !11)
!81 = !DILocation(line: 129, column: 35, scope: !11)
!82 = !DILocation(line: 132, column: 20, scope: !11)
!83 = distinct !{!83, !65, !84, !85}
!84 = !DILocation(line: 134, column: 3, scope: !11)
!85 = !{!"llvm.loop.mustprogress"}
!86 = !DILocation(line: 145, column: 30, scope: !11)
!87 = !DILocation(line: 151, column: 16, scope: !11)
!88 = !DILocation(line: 151, column: 29, scope: !11)
!89 = !DILocation(line: 151, column: 48, scope: !11)
!90 = !DILocation(line: 151, column: 69, scope: !11)
!91 = !{!44, !30, i64 0}
!92 = !DILocation(line: 152, column: 29, scope: !11)
!93 = !DILocation(line: 152, column: 16, scope: !11)
!94 = !{!44, !30, i64 228}
!95 = !DILocation(line: 156, column: 16, scope: !11)
!96 = !DILocation(line: 156, column: 3, scope: !11)
!97 = !{!44, !30, i64 220}
!98 = !DILocation(line: 160, column: 21, scope: !11)
!99 = !{!35, !26, i64 48}
!100 = !DILocation(line: 159, column: 17, scope: !11)
!101 = !DILocation(line: 159, column: 21, scope: !11)
!102 = !DILocation(line: 161, column: 38, scope: !11)
!103 = !DILocation(line: 168, column: 18, scope: !11)
!104 = !DILocation(line: 168, column: 31, scope: !11)
!105 = !DILocation(line: 169, column: 64, scope: !11)
!106 = !DILocation(line: 167, column: 31, scope: !11)
!107 = !DILocation(line: 169, column: 84, scope: !11)
!108 = !DILocation(line: 169, column: 33, scope: !11)
!109 = !DILocation(line: 169, column: 4, scope: !11)
!110 = !DILocation(line: 169, column: 31, scope: !11)
!111 = !DILocation(line: 172, column: 20, scope: !11)
!112 = distinct !{!112, !96, !113, !85}
!113 = !DILocation(line: 174, column: 3, scope: !11)
!114 = !DILocation(line: 180, column: 3, scope: !11)
!115 = !DILocation(line: 191, column: 24, scope: !11)
!116 = !DILocation(line: 191, column: 41, scope: !11)
!117 = !DILocation(line: 191, column: 11, scope: !11)
!118 = !DILocation(line: 195, column: 16, scope: !11)
!119 = !DILocation(line: 195, column: 3, scope: !11)
!120 = !DILocation(line: 199, column: 21, scope: !11)
!121 = !DILocation(line: 198, column: 17, scope: !11)
!122 = !DILocation(line: 198, column: 21, scope: !11)
!123 = !DILocation(line: 200, column: 37, scope: !11)
!124 = !DILocation(line: 206, column: 35, scope: !11)
!125 = !DILocation(line: 207, column: 35, scope: !11)
!126 = !DILocation(line: 208, column: 40, scope: !11)
!127 = !DILocation(line: 208, column: 57, scope: !11)
!128 = !DILocation(line: 208, column: 28, scope: !11)
!129 = !DILocation(line: 208, column: 4, scope: !11)
!130 = !DILocation(line: 208, column: 26, scope: !11)
!131 = !DILocation(line: 211, column: 20, scope: !11)
!132 = distinct !{!132, !119, !133, !85}
!133 = !DILocation(line: 213, column: 3, scope: !11)
!134 = !DILocation(line: 219, column: 3, scope: !11)
!135 = !{!44, !30, i64 244}
!136 = !DILocation(line: 227, column: 16, scope: !11)
!137 = !DILocation(line: 227, column: 3, scope: !11)
!138 = !{!44, !30, i64 236}
!139 = !DILocation(line: 231, column: 20, scope: !11)
!140 = !{!44, !30, i64 256}
!141 = !{!44, !30, i64 224}
!142 = !{!44, !30, i64 208}
!143 = !{!44, !30, i64 252}
!144 = !{!35, !26, i64 56}
!145 = !DILocation(line: 230, column: 16, scope: !11)
!146 = !DILocation(line: 230, column: 20, scope: !11)
!147 = !DILocation(line: 232, column: 39, scope: !11)
!148 = !DILocation(line: 238, column: 11, scope: !11)
!149 = !DILocation(line: 240, column: 25, scope: !11)
!150 = !DILocation(line: 246, column: 24, scope: !11)
!151 = !DILocation(line: 253, column: 11, scope: !11)
!152 = !DILocation(line: 254, column: 12, scope: !11)
!153 = !DILocation(line: 256, column: 25, scope: !11)
!154 = !DILocation(line: 262, column: 24, scope: !11)
!155 = !DILocation(line: 271, column: 18, scope: !11)
!156 = !DILocation(line: 271, column: 4, scope: !11)
!157 = !DILocation(line: 273, column: 5, scope: !11)
!158 = !DILocation(line: 275, column: 54, scope: !11)
!159 = !DILocation(line: 275, column: 14, scope: !11)
!160 = !DILocation(line: 275, column: 103, scope: !11)
!161 = !DILocation(line: 275, column: 60, scope: !11)
!162 = !DILocation(line: 275, column: 58, scope: !11)
!163 = !DILocation(line: 275, column: 12, scope: !11)
!164 = !DILocation(line: 273, column: 28, scope: !11)
!165 = !DILocation(line: 273, column: 19, scope: !11)
!166 = distinct !{!166, !157, !167, !85}
!167 = !DILocation(line: 276, column: 5, scope: !11)
!168 = !DILocation(line: 271, column: 27, scope: !11)
!169 = distinct !{!169, !156, !170, !85}
!170 = !DILocation(line: 277, column: 4, scope: !11)
!171 = !DILocation(line: 280, column: 4, scope: !11)
!172 = !DILocation(line: 269, column: 6, scope: !11)
!173 = !DILocation(line: 280, column: 32, scope: !11)
!174 = !DILocation(line: 283, column: 20, scope: !11)
!175 = distinct !{!175, !137, !176, !85}
!176 = !DILocation(line: 285, column: 3, scope: !11)
!177 = !DILocation(line: 291, column: 3, scope: !11)
!178 = !{!44, !30, i64 276}
!179 = !DILocation(line: 307, column: 16, scope: !11)
!180 = !DILocation(line: 307, column: 3, scope: !11)
!181 = !{!44, !30, i64 268}
!182 = !DILocation(line: 311, column: 21, scope: !11)
!183 = !{!44, !30, i64 260}
!184 = !{!35, !26, i64 72}
!185 = !DILocation(line: 310, column: 17, scope: !11)
!186 = !DILocation(line: 310, column: 21, scope: !11)
!187 = !DILocation(line: 312, column: 47, scope: !11)
!188 = !DILocation(line: 318, column: 12, scope: !11)
!189 = !DILocation(line: 318, column: 44, scope: !11)
!190 = !DILocation(line: 322, column: 19, scope: !11)
!191 = !DILocation(line: 323, column: 19, scope: !11)
!192 = !DILocation(line: 324, column: 56, scope: !11)
!193 = !DILocation(line: 324, column: 69, scope: !11)
!194 = !DILocation(line: 324, column: 87, scope: !11)
!195 = !DILocation(line: 324, column: 43, scope: !11)
!196 = !DILocation(line: 325, column: 4, scope: !11)
!197 = !DILocation(line: 331, column: 20, scope: !11)
!198 = distinct !{!198, !180, !199, !85}
!199 = !DILocation(line: 333, column: 3, scope: !11)
!200 = !DILocation(line: 339, column: 3, scope: !11)
!201 = !{!44, !30, i64 272}
!202 = !DILocation(line: 347, column: 16, scope: !11)
!203 = !DILocation(line: 347, column: 3, scope: !11)
!204 = !DILocation(line: 350, column: 20, scope: !11)
!205 = !DILocation(line: 356, column: 4, scope: !11)
!206 = !DILocation(line: 357, column: 45, scope: !11)
!207 = !DILocation(line: 357, column: 83, scope: !11)
!208 = !DILocation(line: 357, column: 43, scope: !11)
!209 = !DILocation(line: 356, column: 95, scope: !11)
!210 = !DILocation(line: 356, column: 37, scope: !11)
!211 = distinct !{!211, !205, !212, !85}
!212 = !DILocation(line: 359, column: 4, scope: !11)
!213 = !DILocation(line: 362, column: 20, scope: !11)
!214 = distinct !{!214, !203, !215, !85}
!215 = !DILocation(line: 364, column: 3, scope: !11)
!216 = !DILocation(line: 370, column: 3, scope: !11)
!217 = !{!44, !30, i64 292}
!218 = !DILocation(line: 378, column: 16, scope: !11)
!219 = !DILocation(line: 378, column: 3, scope: !11)
!220 = !{!44, !30, i64 284}
!221 = !DILocation(line: 382, column: 21, scope: !11)
!222 = !{!44, !30, i64 300}
!223 = !{!44, !30, i64 308}
!224 = !{!35, !26, i64 80}
!225 = !DILocation(line: 381, column: 17, scope: !11)
!226 = !DILocation(line: 381, column: 21, scope: !11)
!227 = !DILocation(line: 383, column: 51, scope: !11)
!228 = !DILocation(line: 390, column: 18, scope: !11)
!229 = !DILocation(line: 390, column: 53, scope: !11)
!230 = !DILocation(line: 391, column: 81, scope: !11)
!231 = !DILocation(line: 391, column: 108, scope: !11)
!232 = !DILocation(line: 391, column: 46, scope: !11)
!233 = !DILocation(line: 391, column: 4, scope: !11)
!234 = !DILocation(line: 391, column: 44, scope: !11)
!235 = !DILocation(line: 394, column: 20, scope: !11)
!236 = distinct !{!236, !219, !237, !85}
!237 = !DILocation(line: 396, column: 3, scope: !11)
!238 = !DILocation(line: 402, column: 3, scope: !11)
!239 = !{!44, !30, i64 340}
!240 = !DILocation(line: 414, column: 16, scope: !11)
!241 = !DILocation(line: 414, column: 3, scope: !11)
!242 = !{!44, !30, i64 332}
!243 = !DILocation(line: 418, column: 21, scope: !11)
!244 = !{!44, !30, i64 316}
!245 = !{!44, !30, i64 324}
!246 = !{!35, !26, i64 88}
!247 = !DILocation(line: 417, column: 17, scope: !11)
!248 = !DILocation(line: 417, column: 21, scope: !11)
!249 = !DILocation(line: 419, column: 47, scope: !11)
!250 = !DILocation(line: 426, column: 18, scope: !11)
!251 = !DILocation(line: 426, column: 54, scope: !11)
!252 = !DILocation(line: 427, column: 77, scope: !11)
!253 = !DILocation(line: 427, column: 104, scope: !11)
!254 = !DILocation(line: 427, column: 42, scope: !11)
!255 = !DILocation(line: 427, column: 4, scope: !11)
!256 = !DILocation(line: 427, column: 40, scope: !11)
!257 = !DILocation(line: 430, column: 20, scope: !11)
!258 = distinct !{!258, !241, !259, !85}
!259 = !DILocation(line: 432, column: 3, scope: !11)
!260 = !DILocation(line: 438, column: 3, scope: !11)
!261 = !DILocation(line: 446, column: 3, scope: !11)
!262 = !DILocation(line: 449, column: 42, scope: !11)
!263 = !DILocation(line: 449, column: 84, scope: !11)
!264 = !DILocation(line: 449, column: 82, scope: !11)
!265 = !DILocation(line: 449, column: 40, scope: !11)
!266 = !DILocation(line: 452, column: 20, scope: !11)
!267 = !DILocation(line: 446, column: 16, scope: !11)
!268 = distinct !{!268, !261, !269, !85}
!269 = !DILocation(line: 454, column: 3, scope: !11)
!270 = !DILocation(line: 460, column: 3, scope: !11)
!271 = !DILocation(line: 730, column: 21, scope: !11)
!272 = !DILocation(line: 468, column: 16, scope: !11)
!273 = !DILocation(line: 468, column: 3, scope: !11)
!274 = !DILocation(line: 477, column: 4, scope: !11)
!275 = !DILocation(line: 478, column: 45, scope: !11)
!276 = !DILocation(line: 478, column: 83, scope: !11)
!277 = !DILocation(line: 478, column: 43, scope: !11)
!278 = !DILocation(line: 477, column: 95, scope: !11)
!279 = !DILocation(line: 477, column: 37, scope: !11)
!280 = distinct !{!280, !274, !281, !85}
!281 = !DILocation(line: 480, column: 4, scope: !11)
!282 = !DILocation(line: 483, column: 20, scope: !11)
!283 = distinct !{!283, !273, !284, !85}
!284 = !DILocation(line: 485, column: 3, scope: !11)
!285 = !DILocation(line: 491, column: 3, scope: !11)
!286 = !{!44, !30, i64 356}
!287 = !DILocation(line: 499, column: 16, scope: !11)
!288 = !DILocation(line: 499, column: 3, scope: !11)
!289 = !{!44, !30, i64 348}
!290 = !DILocation(line: 503, column: 21, scope: !11)
!291 = !{!44, !30, i64 364}
!292 = !{!44, !30, i64 372}
!293 = !{!35, !26, i64 96}
!294 = !DILocation(line: 502, column: 17, scope: !11)
!295 = !DILocation(line: 502, column: 21, scope: !11)
!296 = !DILocation(line: 504, column: 51, scope: !11)
!297 = !DILocation(line: 511, column: 18, scope: !11)
!298 = !DILocation(line: 511, column: 53, scope: !11)
!299 = !DILocation(line: 512, column: 81, scope: !11)
!300 = !DILocation(line: 512, column: 108, scope: !11)
!301 = !DILocation(line: 512, column: 46, scope: !11)
!302 = !DILocation(line: 512, column: 4, scope: !11)
!303 = !DILocation(line: 512, column: 44, scope: !11)
!304 = !DILocation(line: 515, column: 20, scope: !11)
!305 = distinct !{!305, !288, !306, !85}
!306 = !DILocation(line: 517, column: 3, scope: !11)
!307 = !DILocation(line: 523, column: 3, scope: !11)
!308 = !{!44, !30, i64 404}
!309 = !DILocation(line: 535, column: 16, scope: !11)
!310 = !DILocation(line: 535, column: 3, scope: !11)
!311 = !{!44, !30, i64 396}
!312 = !DILocation(line: 539, column: 21, scope: !11)
!313 = !{!44, !30, i64 380}
!314 = !{!44, !30, i64 388}
!315 = !{!35, !26, i64 104}
!316 = !DILocation(line: 538, column: 17, scope: !11)
!317 = !DILocation(line: 538, column: 21, scope: !11)
!318 = !DILocation(line: 540, column: 43, scope: !11)
!319 = !DILocation(line: 547, column: 18, scope: !11)
!320 = !DILocation(line: 547, column: 54, scope: !11)
!321 = !DILocation(line: 548, column: 73, scope: !11)
!322 = !DILocation(line: 548, column: 100, scope: !11)
!323 = !DILocation(line: 548, column: 38, scope: !11)
!324 = !DILocation(line: 548, column: 4, scope: !11)
!325 = !DILocation(line: 548, column: 36, scope: !11)
!326 = !DILocation(line: 551, column: 20, scope: !11)
!327 = distinct !{!327, !310, !328, !85}
!328 = !DILocation(line: 553, column: 3, scope: !11)
!329 = !DILocation(line: 559, column: 3, scope: !11)
!330 = !DILocation(line: 567, column: 3, scope: !11)
!331 = !DILocation(line: 570, column: 38, scope: !11)
!332 = !DILocation(line: 570, column: 80, scope: !11)
!333 = !DILocation(line: 570, column: 78, scope: !11)
!334 = !DILocation(line: 570, column: 36, scope: !11)
!335 = !DILocation(line: 573, column: 20, scope: !11)
!336 = !DILocation(line: 567, column: 16, scope: !11)
!337 = distinct !{!337, !330, !338, !85}
!338 = !DILocation(line: 575, column: 3, scope: !11)
!339 = !DILocation(line: 581, column: 3, scope: !11)
!340 = !{!44, !30, i64 420}
!341 = !DILocation(line: 593, column: 16, scope: !11)
!342 = !DILocation(line: 593, column: 3, scope: !11)
!343 = !{!35, !26, i64 112}
!344 = !DILocation(line: 595, column: 11, scope: !11)
!345 = !DILocation(line: 596, column: 42, scope: !11)
!346 = !DILocation(line: 596, column: 4, scope: !11)
!347 = !DILocation(line: 596, column: 35, scope: !11)
!348 = !DILocation(line: 599, column: 20, scope: !11)
!349 = distinct !{!349, !342, !350, !85}
!350 = !DILocation(line: 601, column: 3, scope: !11)
!351 = !DILocation(line: 607, column: 3, scope: !11)
!352 = !DILocation(line: 619, column: 3, scope: !11)
!353 = !DILocation(line: 623, column: 21, scope: !11)
!354 = !DILocation(line: 622, column: 17, scope: !11)
!355 = !DILocation(line: 622, column: 21, scope: !11)
!356 = !DILocation(line: 624, column: 47, scope: !11)
!357 = !DILocation(line: 630, column: 12, scope: !11)
!358 = !DILocation(line: 630, column: 44, scope: !11)
!359 = !DILocation(line: 634, column: 19, scope: !11)
!360 = !DILocation(line: 635, column: 19, scope: !11)
!361 = !DILocation(line: 636, column: 56, scope: !11)
!362 = !DILocation(line: 636, column: 73, scope: !11)
!363 = !DILocation(line: 636, column: 95, scope: !11)
!364 = !DILocation(line: 636, column: 43, scope: !11)
!365 = !DILocation(line: 637, column: 4, scope: !11)
!366 = !DILocation(line: 643, column: 20, scope: !11)
!367 = !DILocation(line: 619, column: 16, scope: !11)
!368 = distinct !{!368, !352, !369, !85}
!369 = !DILocation(line: 645, column: 3, scope: !11)
!370 = !DILocation(line: 651, column: 3, scope: !11)
!371 = !DILocation(line: 659, column: 3, scope: !11)
!372 = !DILocation(line: 662, column: 20, scope: !11)
!373 = !DILocation(line: 668, column: 4, scope: !11)
!374 = !DILocation(line: 669, column: 45, scope: !11)
!375 = !DILocation(line: 669, column: 83, scope: !11)
!376 = !DILocation(line: 669, column: 43, scope: !11)
!377 = !DILocation(line: 668, column: 95, scope: !11)
!378 = !DILocation(line: 668, column: 37, scope: !11)
!379 = distinct !{!379, !373, !380, !85}
!380 = !DILocation(line: 671, column: 4, scope: !11)
!381 = !DILocation(line: 674, column: 20, scope: !11)
!382 = !DILocation(line: 659, column: 16, scope: !11)
!383 = distinct !{!383, !371, !384, !85}
!384 = !DILocation(line: 676, column: 3, scope: !11)
!385 = !DILocation(line: 682, column: 3, scope: !11)
!386 = !DILocation(line: 690, column: 3, scope: !11)
!387 = !DILocation(line: 694, column: 21, scope: !11)
!388 = !DILocation(line: 693, column: 17, scope: !11)
!389 = !DILocation(line: 693, column: 21, scope: !11)
!390 = !DILocation(line: 695, column: 51, scope: !11)
!391 = !DILocation(line: 702, column: 18, scope: !11)
!392 = !DILocation(line: 702, column: 53, scope: !11)
!393 = !DILocation(line: 703, column: 81, scope: !11)
!394 = !DILocation(line: 703, column: 108, scope: !11)
!395 = !DILocation(line: 703, column: 46, scope: !11)
!396 = !DILocation(line: 703, column: 4, scope: !11)
!397 = !DILocation(line: 703, column: 44, scope: !11)
!398 = !DILocation(line: 706, column: 20, scope: !11)
!399 = !DILocation(line: 690, column: 16, scope: !11)
!400 = distinct !{!400, !386, !401, !85}
!401 = !DILocation(line: 708, column: 3, scope: !11)
!402 = !DILocation(line: 714, column: 3, scope: !11)
!403 = !DILocation(line: 726, column: 3, scope: !11)
!404 = !DILocation(line: 729, column: 17, scope: !11)
!405 = !DILocation(line: 729, column: 21, scope: !11)
!406 = !DILocation(line: 731, column: 47, scope: !11)
!407 = !DILocation(line: 738, column: 18, scope: !11)
!408 = !DILocation(line: 738, column: 54, scope: !11)
!409 = !DILocation(line: 739, column: 77, scope: !11)
!410 = !DILocation(line: 739, column: 104, scope: !11)
!411 = !DILocation(line: 739, column: 42, scope: !11)
!412 = !DILocation(line: 739, column: 4, scope: !11)
!413 = !DILocation(line: 739, column: 40, scope: !11)
!414 = !DILocation(line: 742, column: 20, scope: !11)
!415 = !DILocation(line: 726, column: 16, scope: !11)
!416 = distinct !{!416, !403, !417, !85}
!417 = !DILocation(line: 744, column: 3, scope: !11)
!418 = !DILocation(line: 750, column: 3, scope: !11)
!419 = !DILocation(line: 758, column: 3, scope: !11)
!420 = !DILocation(line: 774, column: 3, scope: !11)
!421 = !DILocation(line: 761, column: 42, scope: !11)
!422 = !DILocation(line: 761, column: 84, scope: !11)
!423 = !DILocation(line: 761, column: 82, scope: !11)
!424 = !DILocation(line: 761, column: 40, scope: !11)
!425 = !DILocation(line: 764, column: 20, scope: !11)
!426 = !DILocation(line: 758, column: 16, scope: !11)
!427 = distinct !{!427, !419, !428, !85}
!428 = !DILocation(line: 766, column: 3, scope: !11)
!429 = !DILocation(line: 783, column: 4, scope: !11)
!430 = !DILocation(line: 784, column: 45, scope: !11)
!431 = !DILocation(line: 784, column: 83, scope: !11)
!432 = !DILocation(line: 784, column: 43, scope: !11)
!433 = !DILocation(line: 783, column: 95, scope: !11)
!434 = !DILocation(line: 783, column: 37, scope: !11)
!435 = distinct !{!435, !429, !436, !85}
!436 = !DILocation(line: 786, column: 4, scope: !11)
!437 = !DILocation(line: 789, column: 20, scope: !11)
!438 = !DILocation(line: 774, column: 16, scope: !11)
!439 = distinct !{!439, !420, !440, !85}
!440 = !DILocation(line: 791, column: 3, scope: !11)
!441 = !DILocation(line: 797, column: 3, scope: !11)
!442 = !DILocation(line: 805, column: 3, scope: !11)
!443 = !DILocation(line: 809, column: 21, scope: !11)
!444 = !DILocation(line: 808, column: 17, scope: !11)
!445 = !DILocation(line: 808, column: 21, scope: !11)
!446 = !DILocation(line: 810, column: 51, scope: !11)
!447 = !DILocation(line: 817, column: 18, scope: !11)
!448 = !DILocation(line: 817, column: 53, scope: !11)
!449 = !DILocation(line: 818, column: 81, scope: !11)
!450 = !DILocation(line: 818, column: 108, scope: !11)
!451 = !DILocation(line: 818, column: 46, scope: !11)
!452 = !DILocation(line: 818, column: 4, scope: !11)
!453 = !DILocation(line: 818, column: 44, scope: !11)
!454 = !DILocation(line: 821, column: 20, scope: !11)
!455 = !DILocation(line: 805, column: 16, scope: !11)
!456 = distinct !{!456, !442, !457, !85}
!457 = !DILocation(line: 823, column: 3, scope: !11)
!458 = !DILocation(line: 829, column: 3, scope: !11)
!459 = !DILocation(line: 841, column: 3, scope: !11)
!460 = !DILocation(line: 845, column: 21, scope: !11)
!461 = !{!35, !26, i64 120}
!462 = !DILocation(line: 844, column: 17, scope: !11)
!463 = !DILocation(line: 844, column: 21, scope: !11)
!464 = !DILocation(line: 846, column: 43, scope: !11)
!465 = !DILocation(line: 853, column: 18, scope: !11)
!466 = !DILocation(line: 853, column: 54, scope: !11)
!467 = !DILocation(line: 854, column: 77, scope: !11)
!468 = !DILocation(line: 854, column: 104, scope: !11)
!469 = !DILocation(line: 854, column: 42, scope: !11)
!470 = !DILocation(line: 854, column: 4, scope: !11)
!471 = !DILocation(line: 854, column: 40, scope: !11)
!472 = !DILocation(line: 857, column: 20, scope: !11)
!473 = !DILocation(line: 841, column: 16, scope: !11)
!474 = distinct !{!474, !459, !475, !85}
!475 = !DILocation(line: 859, column: 3, scope: !11)
!476 = !DILocation(line: 865, column: 3, scope: !11)
!477 = !DILocation(line: 873, column: 3, scope: !11)
!478 = !DILocation(line: 876, column: 42, scope: !11)
!479 = !DILocation(line: 876, column: 84, scope: !11)
!480 = !DILocation(line: 876, column: 82, scope: !11)
!481 = !DILocation(line: 876, column: 40, scope: !11)
!482 = !DILocation(line: 879, column: 20, scope: !11)
!483 = !DILocation(line: 873, column: 16, scope: !11)
!484 = distinct !{!484, !477, !485, !85}
!485 = !DILocation(line: 881, column: 3, scope: !11)
!486 = !DILocation(line: 887, column: 3, scope: !11)
!487 = !DILocation(line: 899, column: 3, scope: !11)
!488 = !DILocation(line: 901, column: 11, scope: !11)
!489 = !DILocation(line: 902, column: 12, scope: !11)
!490 = !DILocation(line: 902, column: 56, scope: !11)
!491 = !DILocation(line: 902, column: 63, scope: !11)
!492 = !DILocation(line: 902, column: 48, scope: !11)
!493 = !DILocation(line: 903, column: 13, scope: !11)
!494 = !DILocation(line: 318, column: 44, scope: !495, inlinedAt: !497)
!495 = distinct !DISubprogram(name: "sqrtf", scope: !496, file: !496, line: 318, type: !13, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!496 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!497 = distinct !DILocation(line: 174, column: 43, scope: !498, inlinedAt: !500)
!498 = distinct !DISubprogram(name: "sqrt", scope: !499, file: !499, line: 174, type: !13, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!499 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!500 = distinct !DILocation(line: 906, column: 42, scope: !11)
!501 = !DILocation(line: 906, column: 40, scope: !11)
!502 = !DILocation(line: 910, column: 20, scope: !11)
!503 = !DILocation(line: 899, column: 16, scope: !11)
!504 = distinct !{!504, !487, !505, !85}
!505 = !DILocation(line: 912, column: 3, scope: !11)
!506 = !DILocation(line: 918, column: 3, scope: !11)
!507 = !{!44, !30, i64 452}
!508 = !DILocation(line: 926, column: 16, scope: !11)
!509 = !DILocation(line: 926, column: 3, scope: !11)
!510 = !{!35, !26, i64 128}
!511 = !DILocation(line: 928, column: 11, scope: !11)
!512 = !DILocation(line: 929, column: 41, scope: !11)
!513 = !DILocation(line: 929, column: 4, scope: !11)
!514 = !DILocation(line: 929, column: 34, scope: !11)
!515 = !DILocation(line: 932, column: 20, scope: !11)
!516 = distinct !{!516, !509, !517, !85}
!517 = !DILocation(line: 934, column: 3, scope: !11)
!518 = !DILocation(line: 940, column: 3, scope: !11)
!519 = !DILocation(line: 948, column: 16, scope: !11)
!520 = !DILocation(line: 948, column: 3, scope: !11)
!521 = !DILocation(line: 951, column: 4, scope: !11)
!522 = !DILocation(line: 953, column: 45, scope: !11)
!523 = !DILocation(line: 953, column: 17, scope: !11)
!524 = !DILocation(line: 953, column: 15, scope: !11)
!525 = !DILocation(line: 951, column: 38, scope: !11)
!526 = distinct !{!526, !521, !527, !85}
!527 = !DILocation(line: 955, column: 4, scope: !11)
!528 = distinct !{!528, !529}
!529 = !{!"llvm.loop.unroll.disable"}
!530 = !DILocation(line: 956, column: 4, scope: !11)
!531 = !DILocation(line: 956, column: 27, scope: !11)
!532 = !DILocation(line: 959, column: 20, scope: !11)
!533 = distinct !{!533, !520, !534, !85}
!534 = !DILocation(line: 961, column: 3, scope: !11)
!535 = !DILocation(line: 967, column: 3, scope: !11)
!536 = !{!44, !30, i64 444}
!537 = !DILocation(line: 974, column: 16, scope: !11)
!538 = !DILocation(line: 974, column: 3, scope: !11)
!539 = !{!44, !30, i64 448}
!540 = !DILocation(line: 977, column: 4, scope: !11)
!541 = !DILocation(line: 979, column: 66, scope: !11)
!542 = !DILocation(line: 979, column: 45, scope: !11)
!543 = !DILocation(line: 979, column: 17, scope: !11)
!544 = !DILocation(line: 979, column: 15, scope: !11)
!545 = !DILocation(line: 977, column: 42, scope: !11)
!546 = distinct !{!546, !540, !547, !85}
!547 = !DILocation(line: 981, column: 4, scope: !11)
!548 = distinct !{!548, !529}
!549 = !DILocation(line: 982, column: 4, scope: !11)
!550 = !DILocation(line: 982, column: 31, scope: !11)
!551 = !DILocation(line: 985, column: 20, scope: !11)
!552 = distinct !{!552, !538, !553, !85}
!553 = !DILocation(line: 987, column: 3, scope: !11)
!554 = !DILocation(line: 993, column: 3, scope: !11)
!555 = !DILocation(line: 999, column: 9, scope: !11)
!556 = !DILocation(line: 1001, column: 17, scope: !11)
!557 = !DILocation(line: 1002, column: 16, scope: !11)
!558 = !DILocation(line: 1002, column: 4, scope: !11)
!559 = !DILocation(line: 1003, column: 35, scope: !11)
!560 = !DILocation(line: 1003, column: 33, scope: !11)
!561 = !DILocation(line: 1002, column: 36, scope: !11)
!562 = distinct !{!562, !558, !563, !85}
!563 = !DILocation(line: 1004, column: 4, scope: !11)
!564 = !DILocation(line: 1006, column: 15, scope: !11)
!565 = !DILocation(line: 1008, column: 21, scope: !11)
!566 = !DILocation(line: 1009, column: 16, scope: !11)
!567 = !DILocation(line: 1009, column: 4, scope: !11)
!568 = !DILocation(line: 1010, column: 43, scope: !11)
!569 = !DILocation(line: 1010, column: 41, scope: !11)
!570 = !DILocation(line: 1009, column: 40, scope: !11)
!571 = distinct !{!571, !567, !572, !85}
!572 = !DILocation(line: 1011, column: 4, scope: !11)
!573 = distinct !{!573, !529}
!574 = !DILocation(line: 1003, column: 18, scope: !11)
!575 = distinct !{!575, !529}
!576 = !DILocation(line: 1010, column: 22, scope: !11)
!577 = !DILocation(line: 1019, column: 3, scope: !11)
!578 = !DILocation(line: 1025, column: 9, scope: !11)
!579 = !DILocation(line: 1027, column: 11, scope: !11)
!580 = !DILocation(line: 1027, column: 26, scope: !11)
!581 = !DILocation(line: 1027, column: 24, scope: !11)
!582 = !DILocation(line: 1028, column: 20, scope: !11)
!583 = !DILocation(line: 1029, column: 17, scope: !11)
!584 = !DILocation(line: 1029, column: 34, scope: !11)
!585 = !DILocation(line: 1029, column: 54, scope: !11)
!586 = !DILocation(line: 318, column: 44, scope: !495, inlinedAt: !587)
!587 = distinct !DILocation(line: 174, column: 43, scope: !498, inlinedAt: !588)
!588 = distinct !DILocation(line: 1030, column: 16, scope: !11)
!589 = !DILocation(line: 1032, column: 40, scope: !11)
!590 = !DILocation(line: 1032, column: 24, scope: !11)
!591 = !DILocation(line: 318, column: 44, scope: !495, inlinedAt: !592)
!592 = distinct !DILocation(line: 174, column: 43, scope: !498, inlinedAt: !593)
!593 = distinct !DILocation(line: 1032, column: 13, scope: !11)
!594 = !DILocation(line: 1032, column: 44, scope: !11)
!595 = !DILocation(line: 1032, column: 11, scope: !11)
!596 = !DILocation(line: 1034, column: 3, scope: !11)
!597 = !DILocation(line: 1040, column: 3, scope: !11)
!598 = !DILocation(line: 1048, column: 3, scope: !11)
!599 = !DILocation(line: 1050, column: 42, scope: !11)
!600 = !DILocation(line: 1050, column: 78, scope: !11)
!601 = !DILocation(line: 1050, column: 40, scope: !11)
!602 = !DILocation(line: 1053, column: 20, scope: !11)
!603 = !DILocation(line: 1048, column: 16, scope: !11)
!604 = distinct !{!604, !598, !605, !85}
!605 = !DILocation(line: 1055, column: 3, scope: !11)
!606 = !DILocation(line: 1061, column: 3, scope: !11)
!607 = !DILocation(line: 1069, column: 3, scope: !11)
!608 = !DILocation(line: 1071, column: 34, scope: !11)
!609 = !DILocation(line: 1071, column: 64, scope: !11)
!610 = !DILocation(line: 1071, column: 96, scope: !11)
!611 = !DILocation(line: 1071, column: 111, scope: !11)
!612 = !DILocation(line: 1071, column: 62, scope: !11)
!613 = !DILocation(line: 1071, column: 32, scope: !11)
!614 = !DILocation(line: 1074, column: 20, scope: !11)
!615 = !DILocation(line: 1069, column: 16, scope: !11)
!616 = distinct !{!616, !607, !617, !85}
!617 = !DILocation(line: 1076, column: 3, scope: !11)
!618 = !DILocation(line: 1082, column: 3, scope: !11)
!619 = !DILocation(line: 1090, column: 3, scope: !11)
!620 = !DILocation(line: 1092, column: 42, scope: !11)
!621 = !DILocation(line: 1092, column: 72, scope: !11)
!622 = !DILocation(line: 1092, column: 70, scope: !11)
!623 = !DILocation(line: 1092, column: 40, scope: !11)
!624 = !DILocation(line: 1095, column: 20, scope: !11)
!625 = !DILocation(line: 1090, column: 16, scope: !11)
!626 = distinct !{!626, !619, !627, !85}
!627 = !DILocation(line: 1097, column: 3, scope: !11)
!628 = !DILocation(line: 1103, column: 3, scope: !11)
!629 = !DILocation(line: 1109, column: 36, scope: !11)
!630 = !{!44, !30, i64 4}
!631 = !{!44, !30, i64 468}
!632 = !DILocation(line: 1123, column: 16, scope: !11)
!633 = !DILocation(line: 1123, column: 3, scope: !11)
!634 = !DILocation(line: 1117, column: 36, scope: !11)
!635 = !DILocation(line: 1115, column: 38, scope: !11)
!636 = !DILocation(line: 1115, column: 72, scope: !11)
!637 = !DILocation(line: 1115, column: 62, scope: !11)
!638 = !DILocation(line: 1115, column: 40, scope: !11)
!639 = !DILocation(line: 1116, column: 23, scope: !11)
!640 = !DILocation(line: 1117, column: 23, scope: !11)
!641 = !DILocation(line: 1109, column: 25, scope: !11)
!642 = !DILocation(line: 1109, column: 42, scope: !11)
!643 = !DILocation(line: 1117, column: 21, scope: !11)
!644 = !DILocation(line: 1117, column: 57, scope: !11)
!645 = !DILocation(line: 1117, column: 99, scope: !11)
!646 = !DILocation(line: 1116, column: 36, scope: !11)
!647 = !DILocation(line: 1116, column: 21, scope: !11)
!648 = !DILocation(line: 1116, column: 57, scope: !11)
!649 = !DILocation(line: 1116, column: 99, scope: !11)
!650 = !{!44, !30, i64 460}
!651 = !{!35, !26, i64 136}
!652 = !DILocation(line: 1127, column: 13, scope: !11)
!653 = !DILocation(line: 1135, column: 20, scope: !11)
!654 = distinct !{!654, !633, !655, !85}
!655 = !DILocation(line: 1137, column: 3, scope: !11)
!656 = !DILocation(line: 1143, column: 3, scope: !11)
!657 = !{!44, !30, i64 500}
!658 = !DILocation(line: 1151, column: 16, scope: !11)
!659 = !{!44, !30, i64 492}
!660 = !DILocation(line: 1155, column: 20, scope: !11)
!661 = !DILocation(line: 1151, column: 3, scope: !11)
!662 = !{!44, !30, i64 512}
!663 = !{!44, !30, i64 480}
!664 = !{!44, !30, i64 464}
!665 = !{!44, !30, i64 508}
!666 = !{!44, !30, i64 476}
!667 = !{!35, !26, i64 152}
!668 = !DILocation(line: 1154, column: 16, scope: !11)
!669 = !DILocation(line: 1154, column: 20, scope: !11)
!670 = !DILocation(line: 1156, column: 44, scope: !11)
!671 = !DILocation(line: 1162, column: 11, scope: !11)
!672 = !DILocation(line: 1164, column: 26, scope: !11)
!673 = !DILocation(line: 1170, column: 27, scope: !11)
!674 = !DILocation(line: 1177, column: 11, scope: !11)
!675 = !DILocation(line: 1180, column: 26, scope: !11)
!676 = !DILocation(line: 1186, column: 27, scope: !11)
!677 = !DILocation(line: 1195, column: 18, scope: !11)
!678 = !DILocation(line: 1195, column: 4, scope: !11)
!679 = !DILocation(line: 1197, column: 5, scope: !11)
!680 = !DILocation(line: 1199, column: 61, scope: !11)
!681 = !DILocation(line: 1199, column: 14, scope: !11)
!682 = !DILocation(line: 1199, column: 12, scope: !11)
!683 = !DILocation(line: 1197, column: 28, scope: !11)
!684 = !DILocation(line: 1197, column: 19, scope: !11)
!685 = distinct !{!685, !679, !686, !85}
!686 = !DILocation(line: 1200, column: 5, scope: !11)
!687 = !DILocation(line: 1195, column: 27, scope: !11)
!688 = distinct !{!688, !678, !689, !85}
!689 = !DILocation(line: 1201, column: 4, scope: !11)
!690 = !DILocation(line: 1204, column: 39, scope: !11)
!691 = !DILocation(line: 1193, column: 6, scope: !11)
!692 = !DILocation(line: 1204, column: 75, scope: !11)
!693 = !DILocation(line: 1204, column: 4, scope: !11)
!694 = !DILocation(line: 1204, column: 37, scope: !11)
!695 = !DILocation(line: 1207, column: 20, scope: !11)
!696 = distinct !{!696, !661, !697, !85}
!697 = !DILocation(line: 1209, column: 3, scope: !11)
!698 = !DILocation(line: 1215, column: 3, scope: !11)
!699 = !DILocation(line: 1226, column: 16, scope: !11)
!700 = !DILocation(line: 1226, column: 3, scope: !11)
!701 = !{!44, !30, i64 496}
!702 = !DILocation(line: 1228, column: 4, scope: !11)
!703 = !DILocation(line: 1229, column: 64, scope: !11)
!704 = !DILocation(line: 1230, column: 33, scope: !11)
!705 = !DILocation(line: 116, column: 44, scope: !706, inlinedAt: !707)
!706 = distinct !DISubprogram(name: "fabsf", scope: !496, file: !496, line: 116, type: !13, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!707 = distinct !DILocation(line: 43, column: 42, scope: !708, inlinedAt: !709)
!708 = distinct !DISubprogram(name: "abs", scope: !499, file: !499, line: 43, type: !13, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!709 = distinct !DILocation(line: 1230, column: 29, scope: !11)
!710 = !DILocation(line: 1231, column: 30, scope: !11)
!711 = !DILocation(line: 1228, column: 41, scope: !11)
!712 = distinct !{!712, !702, !713, !85}
!713 = !DILocation(line: 1235, column: 4, scope: !11)
!714 = !DILocation(line: 1236, column: 4, scope: !11)
!715 = !DILocation(line: 1236, column: 24, scope: !11)
!716 = !DILocation(line: 1237, column: 4, scope: !11)
!717 = !DILocation(line: 1237, column: 24, scope: !11)
!718 = !DILocation(line: 1240, column: 20, scope: !11)
!719 = distinct !{!719, !700, !720, !85}
!720 = !DILocation(line: 1242, column: 3, scope: !11)
!721 = !DILocation(line: 1248, column: 3, scope: !11)
!722 = !DILocation(line: 1254, column: 9, scope: !11)
!723 = !DILocation(line: 1256, column: 17, scope: !11)
!724 = !DILocation(line: 1256, column: 4, scope: !11)
!725 = !DILocation(line: 1257, column: 8, scope: !11)
!726 = !DILocation(line: 1257, column: 23, scope: !11)
!727 = !DILocation(line: 1259, column: 20, scope: !11)
!728 = !DILocation(line: 1260, column: 5, scope: !11)
!729 = !DILocation(line: 1256, column: 45, scope: !11)
!730 = distinct !{!730, !724, !731, !85}
!731 = !DILocation(line: 1261, column: 4, scope: !11)
!732 = !DILocation(line: 1264, column: 30, scope: !11)
!733 = !DILocation(line: 1265, column: 34, scope: !11)
!734 = !DILocation(line: 1264, column: 34, scope: !11)
!735 = !DILocation(line: 1266, column: 49, scope: !11)
!736 = !DILocation(line: 1274, column: 40, scope: !11)
!737 = !DILocation(line: 1274, column: 66, scope: !11)
!738 = !DILocation(line: 1274, column: 48, scope: !11)
!739 = !DILocation(line: 1276, column: 70, scope: !11)
!740 = !DILocation(line: 1276, column: 60, scope: !11)
!741 = !DILocation(line: 1276, column: 38, scope: !11)
!742 = !DILocation(line: 1277, column: 38, scope: !11)
!743 = !DILocation(line: 1277, column: 80, scope: !11)
!744 = !DILocation(line: 1277, column: 17, scope: !11)
!745 = !DILocation(line: 1277, column: 4, scope: !11)
!746 = !DILocation(line: 1277, column: 36, scope: !11)
!747 = !DILocation(line: 1278, column: 38, scope: !11)
!748 = !DILocation(line: 1273, column: 30, scope: !11)
!749 = !DILocation(line: 1275, column: 48, scope: !11)
!750 = !DILocation(line: 1278, column: 80, scope: !11)
!751 = !DILocation(line: 1278, column: 17, scope: !11)
!752 = !DILocation(line: 1278, column: 4, scope: !11)
!753 = !DILocation(line: 1278, column: 36, scope: !11)
!754 = !DILocation(line: 1280, column: 3, scope: !11)
!755 = !DILocation(line: 1286, column: 3, scope: !11)
!756 = !DILocation(line: 1288, column: 2, scope: !11)
!757 = !DILocation(line: 1299, column: 30, scope: !11)
!758 = !DILocation(line: 1299, column: 35, scope: !11)
!759 = !DILocation(line: 1302, column: 17, scope: !11)
!760 = !DILocation(line: 1302, column: 30, scope: !11)
!761 = !DILocation(line: 1302, column: 48, scope: !11)
!762 = !DILocation(line: 1302, column: 38, scope: !11)
!763 = !DILocation(line: 1302, column: 57, scope: !11)
!764 = !DILocation(line: 1303, column: 60, scope: !11)
!765 = !DILocation(line: 1303, column: 47, scope: !11)
!766 = !DILocation(line: 1303, column: 16, scope: !11)
!767 = !DILocation(line: 1303, column: 3, scope: !11)
!768 = !DILocation(line: 1303, column: 45, scope: !11)
!769 = !DILocation(line: 1304, column: 60, scope: !11)
!770 = !DILocation(line: 1304, column: 47, scope: !11)
!771 = !DILocation(line: 1304, column: 16, scope: !11)
!772 = !DILocation(line: 1304, column: 3, scope: !11)
!773 = !DILocation(line: 1304, column: 45, scope: !11)
!774 = !DILocation(line: 1308, column: 16, scope: !11)
!775 = !DILocation(line: 1308, column: 3, scope: !11)
!776 = !DILocation(line: 1312, column: 21, scope: !11)
!777 = !{!44, !45, i64 12}
!778 = !DILocation(line: 1311, column: 17, scope: !11)
!779 = !DILocation(line: 1311, column: 21, scope: !11)
!780 = !DILocation(line: 1313, column: 37, scope: !11)
!781 = !DILocation(line: 1320, column: 61, scope: !11)
!782 = !DILocation(line: 1320, column: 67, scope: !11)
!783 = !DILocation(line: 1321, column: 25, scope: !11)
!784 = !DILocation(line: 1321, column: 45, scope: !11)
!785 = !DILocation(line: 1324, column: 34, scope: !11)
!786 = !DILocation(line: 1324, column: 33, scope: !11)
!787 = !DILocation(line: 1324, column: 19, scope: !11)
!788 = !DILocation(line: 1324, column: 71, scope: !11)
!789 = !DILocation(line: 1324, column: 70, scope: !11)
!790 = !DILocation(line: 1324, column: 47, scope: !11)
!791 = !DILocation(line: 1324, column: 17, scope: !11)
!792 = !DILocation(line: 1327, column: 20, scope: !11)
!793 = distinct !{!793, !775, !794, !85}
!794 = !DILocation(line: 1329, column: 3, scope: !11)
!795 = !DILocation(line: 1333, column: 1, scope: !11)
