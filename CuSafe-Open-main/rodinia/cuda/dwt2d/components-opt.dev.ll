; ModuleID = 'components.dev.ll'
source_filename = "components.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

$_Z21c_CopySrcToComponentsIfEvPT_S1_S1_Phi = comdat any

$_Z21c_CopySrcToComponentsIiEvPT_S1_S1_Phi = comdat any

$_Z20c_CopySrcToComponentIfEvPT_Phi = comdat any

$_Z20c_CopySrcToComponentIiEvPT_Phi = comdat any

$_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData = comdat any

$_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData = comdat any

$_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData = comdat any

$_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData = comdat any

@_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData = linkonce_odr dso_local local_unnamed_addr addrspace(3) global [768 x i8] undef, comdat, align 1
@_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData = linkonce_odr dso_local local_unnamed_addr addrspace(3) global [768 x i8] undef, comdat, align 1
@_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData = linkonce_odr dso_local local_unnamed_addr addrspace(3) global [256 x i8] undef, comdat, align 1
@_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData = linkonce_odr dso_local local_unnamed_addr addrspace(3) global [256 x i8] undef, comdat, align 1
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @_Z15storeComponentsPfS_S_fffi(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, float noundef %3, float noundef %4, float noundef %5, i32 noundef %6) local_unnamed_addr #0 !dbg !11 {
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
  %8 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !14
  %9 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !14
  %10 = add i32 %9, %8, !dbg !14
  %11 = add i32 %cusan_tid_x, %10, !dbg !14
  %12 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !14
  %13 = mul i32 %cusan_blk_z, %12, !dbg !14
  %14 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !14
  %15 = add i32 %14, %13, !dbg !14
  %16 = add i32 %cusan_blk_x, %15, !dbg !14
  %17 = mul i32 %16, %blockSize, !dbg !14
  %18 = add i32 %11, %17, !dbg !14
  %cusan_epochIdx = urem i32 %18, 524288, !dbg !14
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !14
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !14
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !14
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !14
  %19 = add i64 %cusan_lowerV, 1, !dbg !14
  %cusan_isInvalidRight = icmp ugt i64 %19, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !14
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !14
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !14
  %cusan_isInvalid34 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid34, label %cusan_warn, label %mem.cont, !dbg !14, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %7
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %20 = fdiv contract float %3, 2.550000e+02, !dbg !14
  %21 = fadd contract float %20, -5.000000e-01, !dbg !16
  %22 = sext i32 %6 to i64, !dbg !17
  %23 = getelementptr inbounds float, ptr %0, i64 %22, !dbg !17
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !18
  %cusan_gepPtrInt = ptrtoint ptr %23 to i64, !dbg !18
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !18
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !18
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !18
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !18
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !18
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !18
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !18
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !18
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !18
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !18
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !18
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !18
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !18
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !18
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !18
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !18
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !18
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !18
  %cusan_isLocalShifted35 = lshr i64 %cusan_ptrInt, 48, !dbg !18
  %cusan_isLocal36 = and i64 %cusan_isLocalShifted35, 1, !dbg !18
  %cusan_dynOff37 = mul i64 %cusan_isLocal36, 8, !dbg !18
  %cusan_dynOff38 = add i64 %cusan_dynOff37, 41, !dbg !18
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !18
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !18
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !18
  %cusan_isLocali1 = trunc i64 %cusan_isLocal36 to i1, !dbg !18
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !18
  %cusan_tagPart39 = lshr i64 %cusan_ptrInt, %cusan_dynOff38, !dbg !18
  %cusan_tag40 = and i64 %cusan_tagPart39, 63, !dbg !18
  %cusan_alignMask = shl i64 8, %cusan_tag40, !dbg !18
  %cusan_alignMask41 = sub i64 %cusan_alignMask, 1, !dbg !18
  %cusan_alignMask42 = xor i64 %cusan_alignMask41, -1, !dbg !18
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask42, !dbg !18
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !18
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !18
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !18
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !18
  %cusan_isInvalid43 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !18
  %cusan_accessOff44 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !18
  %cusan_isInvalidLeft45 = icmp slt i64 %cusan_accessOff44, 8, !dbg !18
  %cusan_isInvalid46 = or i1 %cusan_isInvalid43, %cusan_isInvalidLeft45, !dbg !18
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid46, %cusan_isInvalidPtr, !dbg !18
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !18
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn47, label %mem.cont48, !dbg !18, !prof !15

mem.cont48:                                       ; preds = %cusan_warn47, %mem.cont
  store float %21, ptr %cusan_rawPtr, align 4, !dbg !18, !tbaa !19, !cusan_instrumented !13
  %24 = fdiv contract float %4, 2.550000e+02, !dbg !23
  %25 = fadd contract float %24, -5.000000e-01, !dbg !24
  %26 = getelementptr inbounds float, ptr %1, i64 %22, !dbg !25
  %cusan_origPtrInt2 = ptrtoint ptr %1 to i64, !dbg !26
  %cusan_gepPtrInt3 = ptrtoint ptr %26 to i64, !dbg !26
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !26
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !26
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !26
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !26
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !26
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !26
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !26
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !26
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !26
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !26
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !26
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !26
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !26
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !26
  %cusan_ptrInt49 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !26
  %cusan_isInvalidPtr50 = icmp uge i64 %cusan_ptrInt49, -9223372036854775808, !dbg !26
  %cusan_rawPtrInt51 = and i64 %cusan_ptrInt49, -1152640029630136321, !dbg !26
  %cusan_rawPtr52 = inttoptr i64 %cusan_rawPtrInt51 to ptr, !dbg !26
  %cusan_isLocalShifted53 = lshr i64 %cusan_ptrInt49, 48, !dbg !26
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !26
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !26
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !26
  %cusan_ptrEpoch57 = lshr i64 %cusan_ptrInt49, 54, !dbg !26
  %cusan_ptrEpochCast58 = trunc i64 %cusan_ptrEpoch57 to i8, !dbg !26
  %cusan_isEpochInvalid59 = icmp ugt i8 %cusan_ptrEpochCast58, %cusan_epochRem, !dbg !26
  %cusan_isLocali160 = trunc i64 %cusan_isLocal54 to i1, !dbg !26
  %cusan_isEpochInvalidOrPtr61 = and i1 %cusan_isEpochInvalid59, %cusan_isLocali160, !dbg !26
  %cusan_tagPart62 = lshr i64 %cusan_ptrInt49, %cusan_dynOff56, !dbg !26
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !26
  %cusan_alignMask64 = shl i64 8, %cusan_tag63, !dbg !26
  %cusan_alignMask65 = sub i64 %cusan_alignMask64, 1, !dbg !26
  %cusan_alignMask66 = xor i64 %cusan_alignMask65, -1, !dbg !26
  %cusan_alignedPtrInt67 = and i64 %cusan_rawPtrInt51, %cusan_alignMask66, !dbg !26
  %cusan_alignedPtr68 = inttoptr i64 %cusan_alignedPtrInt67 to ptr, !dbg !26
  %cusan_exactSize69 = load i64, ptr %cusan_alignedPtr68, align 8, !dbg !26
  %cusan_bound70 = add i64 %cusan_rawPtrInt51, 4, !dbg !26
  %cusan_sizeBound71 = add i64 %cusan_alignedPtrInt67, %cusan_exactSize69, !dbg !26
  %cusan_isInvalid72 = icmp ugt i64 %cusan_bound70, %cusan_sizeBound71, !dbg !26
  %cusan_accessOff73 = sub i64 %cusan_rawPtrInt51, %cusan_alignedPtrInt67, !dbg !26
  %cusan_isInvalidLeft74 = icmp slt i64 %cusan_accessOff73, 8, !dbg !26
  %cusan_isInvalid75 = or i1 %cusan_isInvalid72, %cusan_isInvalidLeft74, !dbg !26
  %cusan_isInvalidFinal76 = or i1 %cusan_isInvalid75, %cusan_isInvalidPtr50, !dbg !26
  %cusan_isInvalidOrEpoch77 = or i1 %cusan_isInvalidFinal76, %cusan_isEpochInvalidOrPtr61, !dbg !26
  br i1 %cusan_isInvalidOrEpoch77, label %cusan_warn78, label %mem.cont79, !dbg !26, !prof !15

mem.cont79:                                       ; preds = %cusan_warn78, %mem.cont48
  store float %25, ptr %cusan_rawPtr52, align 4, !dbg !26, !tbaa !19, !cusan_instrumented !13
  %27 = fdiv contract float %5, 2.550000e+02, !dbg !27
  %28 = fadd contract float %27, -5.000000e-01, !dbg !28
  %29 = getelementptr inbounds float, ptr %2, i64 %22, !dbg !29
  %cusan_origPtrInt18 = ptrtoint ptr %2 to i64, !dbg !30
  %cusan_gepPtrInt19 = ptrtoint ptr %29 to i64, !dbg !30
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !30
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !30
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !30
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !30
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !30
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !30
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !30
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !30
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !30
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !30
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !30
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !30
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !30
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !30
  %cusan_ptrInt80 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !30
  %cusan_isInvalidPtr81 = icmp uge i64 %cusan_ptrInt80, -9223372036854775808, !dbg !30
  %cusan_rawPtrInt82 = and i64 %cusan_ptrInt80, -1152640029630136321, !dbg !30
  %cusan_rawPtr83 = inttoptr i64 %cusan_rawPtrInt82 to ptr, !dbg !30
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt80, 48, !dbg !30
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !30
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !30
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !30
  %cusan_ptrEpoch88 = lshr i64 %cusan_ptrInt80, 54, !dbg !30
  %cusan_ptrEpochCast89 = trunc i64 %cusan_ptrEpoch88 to i8, !dbg !30
  %cusan_isEpochInvalid90 = icmp ugt i8 %cusan_ptrEpochCast89, %cusan_epochRem, !dbg !30
  %cusan_isLocali191 = trunc i64 %cusan_isLocal85 to i1, !dbg !30
  %cusan_isEpochInvalidOrPtr92 = and i1 %cusan_isEpochInvalid90, %cusan_isLocali191, !dbg !30
  %cusan_tagPart93 = lshr i64 %cusan_ptrInt80, %cusan_dynOff87, !dbg !30
  %cusan_tag94 = and i64 %cusan_tagPart93, 63, !dbg !30
  %cusan_alignMask95 = shl i64 8, %cusan_tag94, !dbg !30
  %cusan_alignMask96 = sub i64 %cusan_alignMask95, 1, !dbg !30
  %cusan_alignMask97 = xor i64 %cusan_alignMask96, -1, !dbg !30
  %cusan_alignedPtrInt98 = and i64 %cusan_rawPtrInt82, %cusan_alignMask97, !dbg !30
  %cusan_alignedPtr99 = inttoptr i64 %cusan_alignedPtrInt98 to ptr, !dbg !30
  %cusan_exactSize100 = load i64, ptr %cusan_alignedPtr99, align 8, !dbg !30
  %cusan_bound101 = add i64 %cusan_rawPtrInt82, 4, !dbg !30
  %cusan_sizeBound102 = add i64 %cusan_alignedPtrInt98, %cusan_exactSize100, !dbg !30
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound101, %cusan_sizeBound102, !dbg !30
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt82, %cusan_alignedPtrInt98, !dbg !30
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !30
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !30
  %cusan_isInvalidFinal107 = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr81, !dbg !30
  %cusan_isInvalidOrEpoch108 = or i1 %cusan_isInvalidFinal107, %cusan_isEpochInvalidOrPtr92, !dbg !30
  br i1 %cusan_isInvalidOrEpoch108, label %cusan_warn109, label %mem.cont110, !dbg !30, !prof !15

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont79
  store float %28, ptr %cusan_rawPtr83, align 4, !dbg !30, !tbaa !19, !cusan_instrumented !13
  ret void, !dbg !31

cusan_warn:                                       ; preds = %7
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn47:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !18, !cusan_instrumented !13
  br label %mem.cont48, !dbg !18

cusan_warn78:                                     ; preds = %mem.cont48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !26, !cusan_instrumented !13
  br label %mem.cont79, !dbg !26

cusan_warn109:                                    ; preds = %mem.cont79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !30, !cusan_instrumented !13
  br label %mem.cont110, !dbg !30
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @_Z15storeComponentsPiS_S_iiii(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #0 !dbg !32 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !33
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !33
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !33
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !33
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !33
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !33
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !33
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !33
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !33
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !33
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !33
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !33
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !33
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !33
  %8 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !33
  %9 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !33
  %10 = add i32 %9, %8, !dbg !33
  %11 = add i32 %cusan_tid_x, %10, !dbg !33
  %12 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !33
  %13 = mul i32 %cusan_blk_z, %12, !dbg !33
  %14 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !33
  %15 = add i32 %14, %13, !dbg !33
  %16 = add i32 %cusan_blk_x, %15, !dbg !33
  %17 = mul i32 %16, %blockSize, !dbg !33
  %18 = add i32 %11, %17, !dbg !33
  %cusan_epochIdx = urem i32 %18, 524288, !dbg !33
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !33
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !33
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !33
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !33
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !33
  %19 = add i64 %cusan_lowerV, 1, !dbg !33
  %cusan_isInvalidRight = icmp ugt i64 %19, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !33
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !33
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !33
  %cusan_isInvalid34 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !33
  br i1 %cusan_isInvalid34, label %cusan_warn, label %mem.cont, !dbg !33, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %7
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !33
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !33
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !33
  %20 = add nsw i32 %3, -128, !dbg !33
  %21 = sext i32 %6 to i64, !dbg !34
  %22 = getelementptr inbounds i32, ptr %0, i64 %21, !dbg !34
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !35
  %cusan_gepPtrInt = ptrtoint ptr %22 to i64, !dbg !35
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !35
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !35
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !35
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !35
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !35
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !35
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !35
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !35
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !35
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !35
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !35
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !35
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !35
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !35
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !35
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !35
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !35
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !35
  %cusan_isLocalShifted35 = lshr i64 %cusan_ptrInt, 48, !dbg !35
  %cusan_isLocal36 = and i64 %cusan_isLocalShifted35, 1, !dbg !35
  %cusan_dynOff37 = mul i64 %cusan_isLocal36, 8, !dbg !35
  %cusan_dynOff38 = add i64 %cusan_dynOff37, 41, !dbg !35
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !35
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !35
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !35
  %cusan_isLocali1 = trunc i64 %cusan_isLocal36 to i1, !dbg !35
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !35
  %cusan_tagPart39 = lshr i64 %cusan_ptrInt, %cusan_dynOff38, !dbg !35
  %cusan_tag40 = and i64 %cusan_tagPart39, 63, !dbg !35
  %cusan_alignMask = shl i64 8, %cusan_tag40, !dbg !35
  %cusan_alignMask41 = sub i64 %cusan_alignMask, 1, !dbg !35
  %cusan_alignMask42 = xor i64 %cusan_alignMask41, -1, !dbg !35
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask42, !dbg !35
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !35
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !35
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !35
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !35
  %cusan_isInvalid43 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !35
  %cusan_accessOff44 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !35
  %cusan_isInvalidLeft45 = icmp slt i64 %cusan_accessOff44, 8, !dbg !35
  %cusan_isInvalid46 = or i1 %cusan_isInvalid43, %cusan_isInvalidLeft45, !dbg !35
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid46, %cusan_isInvalidPtr, !dbg !35
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !35
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn47, label %mem.cont48, !dbg !35, !prof !15

mem.cont48:                                       ; preds = %cusan_warn47, %mem.cont
  store i32 %20, ptr %cusan_rawPtr, align 4, !dbg !35, !tbaa !36, !cusan_instrumented !13
  %23 = add nsw i32 %4, -128, !dbg !38
  %24 = getelementptr inbounds i32, ptr %1, i64 %21, !dbg !39
  %cusan_origPtrInt2 = ptrtoint ptr %1 to i64, !dbg !40
  %cusan_gepPtrInt3 = ptrtoint ptr %24 to i64, !dbg !40
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !40
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !40
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !40
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !40
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !40
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !40
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !40
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !40
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !40
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !40
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !40
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !40
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !40
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !40
  %cusan_ptrInt49 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !40
  %cusan_isInvalidPtr50 = icmp uge i64 %cusan_ptrInt49, -9223372036854775808, !dbg !40
  %cusan_rawPtrInt51 = and i64 %cusan_ptrInt49, -1152640029630136321, !dbg !40
  %cusan_rawPtr52 = inttoptr i64 %cusan_rawPtrInt51 to ptr, !dbg !40
  %cusan_isLocalShifted53 = lshr i64 %cusan_ptrInt49, 48, !dbg !40
  %cusan_isLocal54 = and i64 %cusan_isLocalShifted53, 1, !dbg !40
  %cusan_dynOff55 = mul i64 %cusan_isLocal54, 8, !dbg !40
  %cusan_dynOff56 = add i64 %cusan_dynOff55, 41, !dbg !40
  %cusan_ptrEpoch57 = lshr i64 %cusan_ptrInt49, 54, !dbg !40
  %cusan_ptrEpochCast58 = trunc i64 %cusan_ptrEpoch57 to i8, !dbg !40
  %cusan_isEpochInvalid59 = icmp ugt i8 %cusan_ptrEpochCast58, %cusan_epochRem, !dbg !40
  %cusan_isLocali160 = trunc i64 %cusan_isLocal54 to i1, !dbg !40
  %cusan_isEpochInvalidOrPtr61 = and i1 %cusan_isEpochInvalid59, %cusan_isLocali160, !dbg !40
  %cusan_tagPart62 = lshr i64 %cusan_ptrInt49, %cusan_dynOff56, !dbg !40
  %cusan_tag63 = and i64 %cusan_tagPart62, 63, !dbg !40
  %cusan_alignMask64 = shl i64 8, %cusan_tag63, !dbg !40
  %cusan_alignMask65 = sub i64 %cusan_alignMask64, 1, !dbg !40
  %cusan_alignMask66 = xor i64 %cusan_alignMask65, -1, !dbg !40
  %cusan_alignedPtrInt67 = and i64 %cusan_rawPtrInt51, %cusan_alignMask66, !dbg !40
  %cusan_alignedPtr68 = inttoptr i64 %cusan_alignedPtrInt67 to ptr, !dbg !40
  %cusan_exactSize69 = load i64, ptr %cusan_alignedPtr68, align 8, !dbg !40
  %cusan_bound70 = add i64 %cusan_rawPtrInt51, 4, !dbg !40
  %cusan_sizeBound71 = add i64 %cusan_alignedPtrInt67, %cusan_exactSize69, !dbg !40
  %cusan_isInvalid72 = icmp ugt i64 %cusan_bound70, %cusan_sizeBound71, !dbg !40
  %cusan_accessOff73 = sub i64 %cusan_rawPtrInt51, %cusan_alignedPtrInt67, !dbg !40
  %cusan_isInvalidLeft74 = icmp slt i64 %cusan_accessOff73, 8, !dbg !40
  %cusan_isInvalid75 = or i1 %cusan_isInvalid72, %cusan_isInvalidLeft74, !dbg !40
  %cusan_isInvalidFinal76 = or i1 %cusan_isInvalid75, %cusan_isInvalidPtr50, !dbg !40
  %cusan_isInvalidOrEpoch77 = or i1 %cusan_isInvalidFinal76, %cusan_isEpochInvalidOrPtr61, !dbg !40
  br i1 %cusan_isInvalidOrEpoch77, label %cusan_warn78, label %mem.cont79, !dbg !40, !prof !15

mem.cont79:                                       ; preds = %cusan_warn78, %mem.cont48
  store i32 %23, ptr %cusan_rawPtr52, align 4, !dbg !40, !tbaa !36, !cusan_instrumented !13
  %25 = add nsw i32 %5, -128, !dbg !41
  %26 = getelementptr inbounds i32, ptr %2, i64 %21, !dbg !42
  %cusan_origPtrInt18 = ptrtoint ptr %2 to i64, !dbg !43
  %cusan_gepPtrInt19 = ptrtoint ptr %26 to i64, !dbg !43
  %cusan_isLocalShifted20 = lshr i64 %cusan_origPtrInt18, 48, !dbg !43
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !43
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !43
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !43
  %cusan_tagPart24 = lshr i64 %cusan_origPtrInt18, %cusan_dynOff23, !dbg !43
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !43
  %cusan_shiftBaseSize26 = add i64 %cusan_tag25, 3, !dbg !43
  %cusan_leastBits27 = xor i64 %cusan_origPtrInt18, %cusan_gepPtrInt19, !dbg !43
  %cusan_isInvalid28 = lshr i64 %cusan_leastBits27, %cusan_shiftBaseSize26, !dbg !43
  %cusan_isInvalidCmp29 = icmp ugt i64 %cusan_isInvalid28, 0, !dbg !43
  %cusan_isInvalidZExt30 = zext i1 %cusan_isInvalidCmp29 to i64, !dbg !43
  %cusan_isInvalidShifted31 = shl i64 %cusan_isInvalidZExt30, 63, !dbg !43
  %cusan_newGEPInt32 = or i64 %cusan_gepPtrInt19, %cusan_isInvalidShifted31, !dbg !43
  %cusan_newGEP33 = inttoptr i64 %cusan_newGEPInt32 to ptr, !dbg !43
  %cusan_ptrInt80 = ptrtoint ptr %cusan_newGEP33 to i64, !dbg !43
  %cusan_isInvalidPtr81 = icmp uge i64 %cusan_ptrInt80, -9223372036854775808, !dbg !43
  %cusan_rawPtrInt82 = and i64 %cusan_ptrInt80, -1152640029630136321, !dbg !43
  %cusan_rawPtr83 = inttoptr i64 %cusan_rawPtrInt82 to ptr, !dbg !43
  %cusan_isLocalShifted84 = lshr i64 %cusan_ptrInt80, 48, !dbg !43
  %cusan_isLocal85 = and i64 %cusan_isLocalShifted84, 1, !dbg !43
  %cusan_dynOff86 = mul i64 %cusan_isLocal85, 8, !dbg !43
  %cusan_dynOff87 = add i64 %cusan_dynOff86, 41, !dbg !43
  %cusan_ptrEpoch88 = lshr i64 %cusan_ptrInt80, 54, !dbg !43
  %cusan_ptrEpochCast89 = trunc i64 %cusan_ptrEpoch88 to i8, !dbg !43
  %cusan_isEpochInvalid90 = icmp ugt i8 %cusan_ptrEpochCast89, %cusan_epochRem, !dbg !43
  %cusan_isLocali191 = trunc i64 %cusan_isLocal85 to i1, !dbg !43
  %cusan_isEpochInvalidOrPtr92 = and i1 %cusan_isEpochInvalid90, %cusan_isLocali191, !dbg !43
  %cusan_tagPart93 = lshr i64 %cusan_ptrInt80, %cusan_dynOff87, !dbg !43
  %cusan_tag94 = and i64 %cusan_tagPart93, 63, !dbg !43
  %cusan_alignMask95 = shl i64 8, %cusan_tag94, !dbg !43
  %cusan_alignMask96 = sub i64 %cusan_alignMask95, 1, !dbg !43
  %cusan_alignMask97 = xor i64 %cusan_alignMask96, -1, !dbg !43
  %cusan_alignedPtrInt98 = and i64 %cusan_rawPtrInt82, %cusan_alignMask97, !dbg !43
  %cusan_alignedPtr99 = inttoptr i64 %cusan_alignedPtrInt98 to ptr, !dbg !43
  %cusan_exactSize100 = load i64, ptr %cusan_alignedPtr99, align 8, !dbg !43
  %cusan_bound101 = add i64 %cusan_rawPtrInt82, 4, !dbg !43
  %cusan_sizeBound102 = add i64 %cusan_alignedPtrInt98, %cusan_exactSize100, !dbg !43
  %cusan_isInvalid103 = icmp ugt i64 %cusan_bound101, %cusan_sizeBound102, !dbg !43
  %cusan_accessOff104 = sub i64 %cusan_rawPtrInt82, %cusan_alignedPtrInt98, !dbg !43
  %cusan_isInvalidLeft105 = icmp slt i64 %cusan_accessOff104, 8, !dbg !43
  %cusan_isInvalid106 = or i1 %cusan_isInvalid103, %cusan_isInvalidLeft105, !dbg !43
  %cusan_isInvalidFinal107 = or i1 %cusan_isInvalid106, %cusan_isInvalidPtr81, !dbg !43
  %cusan_isInvalidOrEpoch108 = or i1 %cusan_isInvalidFinal107, %cusan_isEpochInvalidOrPtr92, !dbg !43
  br i1 %cusan_isInvalidOrEpoch108, label %cusan_warn109, label %mem.cont110, !dbg !43, !prof !15

mem.cont110:                                      ; preds = %cusan_warn109, %mem.cont79
  store i32 %25, ptr %cusan_rawPtr83, align 4, !dbg !43, !tbaa !36, !cusan_instrumented !13
  ret void, !dbg !44

cusan_warn:                                       ; preds = %7
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !33, !cusan_instrumented !13
  br label %mem.cont, !dbg !33

cusan_warn47:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !35, !cusan_instrumented !13
  br label %mem.cont48, !dbg !35

cusan_warn78:                                     ; preds = %mem.cont48
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !40, !cusan_instrumented !13
  br label %mem.cont79, !dbg !40

cusan_warn109:                                    ; preds = %mem.cont79
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !43, !cusan_instrumented !13
  br label %mem.cont110, !dbg !43
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @_Z14storeComponentPffi(ptr noundef writeonly captures(none) %0, float noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !45 {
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
  %cusan_isInvalid2 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !46
  br i1 %cusan_isInvalid2, label %cusan_warn, label %mem.cont, !dbg !46, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !46
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !46
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !46
  %16 = fdiv contract float %1, 2.550000e+02, !dbg !46
  %17 = fadd contract float %16, -5.000000e-01, !dbg !47
  %18 = sext i32 %2 to i64, !dbg !48
  %19 = getelementptr inbounds float, ptr %0, i64 %18, !dbg !48
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !49
  %cusan_gepPtrInt = ptrtoint ptr %19 to i64, !dbg !49
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !49
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !49
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !49
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !49
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !49
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !49
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !49
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !49
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !49
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !49
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !49
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !49
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !49
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !49
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !49
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !49
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !49
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !49
  %cusan_isLocalShifted3 = lshr i64 %cusan_ptrInt, 48, !dbg !49
  %cusan_isLocal4 = and i64 %cusan_isLocalShifted3, 1, !dbg !49
  %cusan_dynOff5 = mul i64 %cusan_isLocal4, 8, !dbg !49
  %cusan_dynOff6 = add i64 %cusan_dynOff5, 41, !dbg !49
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !49
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !49
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !49
  %cusan_isLocali1 = trunc i64 %cusan_isLocal4 to i1, !dbg !49
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !49
  %cusan_tagPart7 = lshr i64 %cusan_ptrInt, %cusan_dynOff6, !dbg !49
  %cusan_tag8 = and i64 %cusan_tagPart7, 63, !dbg !49
  %cusan_alignMask = shl i64 8, %cusan_tag8, !dbg !49
  %cusan_alignMask9 = sub i64 %cusan_alignMask, 1, !dbg !49
  %cusan_alignMask10 = xor i64 %cusan_alignMask9, -1, !dbg !49
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask10, !dbg !49
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !49
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !49
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !49
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !49
  %cusan_isInvalid11 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !49
  %cusan_accessOff12 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !49
  %cusan_isInvalidLeft13 = icmp slt i64 %cusan_accessOff12, 8, !dbg !49
  %cusan_isInvalid14 = or i1 %cusan_isInvalid11, %cusan_isInvalidLeft13, !dbg !49
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid14, %cusan_isInvalidPtr, !dbg !49
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !49
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn15, label %mem.cont16, !dbg !49, !prof !15

mem.cont16:                                       ; preds = %cusan_warn15, %mem.cont
  store float %17, ptr %cusan_rawPtr, align 4, !dbg !49, !tbaa !19, !cusan_instrumented !13
  ret void, !dbg !50

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !46, !cusan_instrumented !13
  br label %mem.cont, !dbg !46

cusan_warn15:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !49, !cusan_instrumented !13
  br label %mem.cont16, !dbg !49
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @_Z14storeComponentPiii(ptr noundef writeonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !51 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !52
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !52
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !52
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !52
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !52
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !52
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !52
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !52
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !52
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !52
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !52
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !52
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !52
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !52
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !52
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !52
  %6 = add i32 %5, %4, !dbg !52
  %7 = add i32 %cusan_tid_x, %6, !dbg !52
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !52
  %9 = mul i32 %cusan_blk_z, %8, !dbg !52
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !52
  %11 = add i32 %10, %9, !dbg !52
  %12 = add i32 %cusan_blk_x, %11, !dbg !52
  %13 = mul i32 %12, %blockSize, !dbg !52
  %14 = add i32 %7, %13, !dbg !52
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !52
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !52
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !52
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !52
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !52
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !52
  %15 = add i64 %cusan_lowerV, 1, !dbg !52
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !52
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !52
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !52
  %cusan_isInvalid2 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !52
  br i1 %cusan_isInvalid2, label %cusan_warn, label %mem.cont, !dbg !52, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !52
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !52
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !52
  %16 = add nsw i32 %1, -128, !dbg !52
  %17 = sext i32 %2 to i64, !dbg !53
  %18 = getelementptr inbounds i32, ptr %0, i64 %17, !dbg !53
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !54
  %cusan_gepPtrInt = ptrtoint ptr %18 to i64, !dbg !54
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !54
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !54
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !54
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !54
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !54
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !54
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !54
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !54
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !54
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !54
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !54
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !54
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !54
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !54
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !54
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !54
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !54
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !54
  %cusan_isLocalShifted3 = lshr i64 %cusan_ptrInt, 48, !dbg !54
  %cusan_isLocal4 = and i64 %cusan_isLocalShifted3, 1, !dbg !54
  %cusan_dynOff5 = mul i64 %cusan_isLocal4, 8, !dbg !54
  %cusan_dynOff6 = add i64 %cusan_dynOff5, 41, !dbg !54
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !54
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !54
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !54
  %cusan_isLocali1 = trunc i64 %cusan_isLocal4 to i1, !dbg !54
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !54
  %cusan_tagPart7 = lshr i64 %cusan_ptrInt, %cusan_dynOff6, !dbg !54
  %cusan_tag8 = and i64 %cusan_tagPart7, 63, !dbg !54
  %cusan_alignMask = shl i64 8, %cusan_tag8, !dbg !54
  %cusan_alignMask9 = sub i64 %cusan_alignMask, 1, !dbg !54
  %cusan_alignMask10 = xor i64 %cusan_alignMask9, -1, !dbg !54
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask10, !dbg !54
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !54
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !54
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !54
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !54
  %cusan_isInvalid11 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !54
  %cusan_accessOff12 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !54
  %cusan_isInvalidLeft13 = icmp slt i64 %cusan_accessOff12, 8, !dbg !54
  %cusan_isInvalid14 = or i1 %cusan_isInvalid11, %cusan_isInvalidLeft13, !dbg !54
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid14, %cusan_isInvalidPtr, !dbg !54
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !54
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn15, label %mem.cont16, !dbg !54, !prof !15

mem.cont16:                                       ; preds = %cusan_warn15, %mem.cont
  store i32 %16, ptr %cusan_rawPtr, align 4, !dbg !54, !tbaa !36, !cusan_instrumented !13
  ret void, !dbg !55

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !52, !cusan_instrumented !13
  br label %mem.cont, !dbg !52

cusan_warn15:                                     ; preds = %mem.cont
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !54, !cusan_instrumented !13
  br label %mem.cont16, !dbg !54
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21c_CopySrcToComponentsIfEvPT_S1_S1_Phi(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #1 comdat !dbg !56 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !57
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !57
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !57
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !57
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !57
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !57
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !57
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !57
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !57
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !57
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !57
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !57
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !57
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !57
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !57
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !57
  %8 = add i32 %7, %6, !dbg !57
  %9 = add i32 %cusan_tid_x, %8, !dbg !57
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !57
  %11 = mul i32 %cusan_blk_z, %10, !dbg !57
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !57
  %13 = add i32 %12, %11, !dbg !57
  %14 = add i32 %cusan_blk_x, %13, !dbg !57
  %15 = mul i32 %14, %blockSize, !dbg !57
  %16 = add i32 %9, %15, !dbg !57
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !57
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !57
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !57
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !57
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !57
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !57
  %17 = add i64 %cusan_lowerV, 1, !dbg !57
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !57
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !57
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !57
  %cusan_isInvalid51 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !57
  br i1 %cusan_isInvalid51, label %cusan_warn, label %mem.cont, !dbg !57, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !57
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !57
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !57
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !57
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !61
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !64
  %21 = mul i32 %19, %20, !dbg !67
  %22 = icmp samesign ult i32 %18, 192, !dbg !68
  br i1 %22, label %23, label %33, !dbg !68

23:                                               ; preds = %mem.cont
  %24 = zext nneg i32 %18 to i64
  %25 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr), i64 %24
  %26 = mul nsw i32 %21, 3
  %27 = ashr i32 %26, 2
  %28 = add nsw i32 %27, %18
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds float, ptr %3, i64 %29
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !69
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64, !dbg !69
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !69
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !69
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !69
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !69
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !69
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !69
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !69
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !69
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !69
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !69
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !69
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !69
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !69
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !69
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !69
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !69
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !69
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !69
  %cusan_isLocalShifted52 = lshr i64 %cusan_ptrInt, 48, !dbg !69
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !69
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !69
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !69
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !69
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !69
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !69
  %cusan_isLocali1 = trunc i64 %cusan_isLocal53 to i1, !dbg !69
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !69
  %cusan_tagPart56 = lshr i64 %cusan_ptrInt, %cusan_dynOff55, !dbg !69
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !69
  %cusan_alignMask = shl i64 8, %cusan_tag57, !dbg !69
  %cusan_alignMask58 = sub i64 %cusan_alignMask, 1, !dbg !69
  %cusan_alignMask59 = xor i64 %cusan_alignMask58, -1, !dbg !69
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask59, !dbg !69
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !69
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !69
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !69
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !69
  %cusan_isInvalid60 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !69
  %cusan_accessOff61 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !69
  %cusan_isInvalidLeft62 = icmp slt i64 %cusan_accessOff61, 8, !dbg !69
  %cusan_isInvalid63 = or i1 %cusan_isInvalid60, %cusan_isInvalidLeft62, !dbg !69
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid63, %cusan_isInvalidPtr, !dbg !69
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !69
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn64, label %mem.cont65, !dbg !69, !prof !15

mem.cont65:                                       ; preds = %cusan_warn64, %23
  %31 = load float, ptr %cusan_rawPtr, align 4, !dbg !69, !tbaa !19, !cusan_instrumented !13
  %cusan_lowerV66 = ptrtoint ptr %25 to i64, !dbg !70
  %32 = add i64 %cusan_lowerV66, 4, !dbg !70
  %cusan_isInvalidRight67 = icmp ugt i64 %32, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr) to i64), i64 768), !dbg !70
  %cusan_accessOff68 = sub i64 %cusan_lowerV66, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr) to i64), !dbg !70
  %cusan_isInvalidLeft69 = icmp slt i64 %cusan_accessOff68, 0, !dbg !70
  %cusan_isInvalid70 = or i1 %cusan_isInvalidRight67, %cusan_isInvalidLeft69, !dbg !70
  br i1 %cusan_isInvalid70, label %cusan_warn71, label %mem.cont72, !dbg !70, !prof !15

mem.cont72:                                       ; preds = %cusan_warn71, %mem.cont65
  store float %31, ptr %25, align 4, !dbg !70, !tbaa !19
  br label %33, !dbg !71

33:                                               ; preds = %mem.cont72, %mem.cont
  tail call void @llvm.nvvm.barrier0(), !dbg !72
  %34 = add nsw i32 %21, %18, !dbg !73
  %35 = icmp slt i32 %34, %4, !dbg !74
  br i1 %35, label %36, label %65, !dbg !74

36:                                               ; preds = %33
  %37 = mul nuw nsw i32 %18, 3, !dbg !75
  %38 = add nuw nsw i32 %37, 2, !dbg !76
  %39 = zext nneg i32 %38 to i64, !dbg !77
  %40 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %39, !dbg !77
  %cusan_lowerV73 = ptrtoint ptr %40 to i64, !dbg !77
  %41 = add i64 %cusan_lowerV73, 1, !dbg !77
  %cusan_isInvalidRight74 = icmp ugt i64 %41, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr) to i64), i64 768), !dbg !77
  %cusan_accessOff75 = sub i64 %cusan_lowerV73, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr) to i64), !dbg !77
  %cusan_isInvalidLeft76 = icmp slt i64 %cusan_accessOff75, 0, !dbg !77
  %cusan_isInvalid77 = or i1 %cusan_isInvalidRight74, %cusan_isInvalidLeft76, !dbg !77
  br i1 %cusan_isInvalid77, label %cusan_warn78, label %mem.cont79, !dbg !77, !prof !15

mem.cont79:                                       ; preds = %cusan_warn78, %36
  %42 = load i8, ptr %40, align 1, !dbg !77, !tbaa !78
  %43 = uitofp i8 %42 to float, !dbg !79
  %44 = add nuw nsw i32 %37, 1, !dbg !80
  %45 = zext nneg i32 %44 to i64, !dbg !81
  %46 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %45, !dbg !81
  %cusan_lowerV80 = ptrtoint ptr %46 to i64, !dbg !81
  %47 = add i64 %cusan_lowerV80, 1, !dbg !81
  %cusan_isInvalidRight81 = icmp ugt i64 %47, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr) to i64), i64 768), !dbg !81
  %cusan_accessOff82 = sub i64 %cusan_lowerV80, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr) to i64), !dbg !81
  %cusan_isInvalidLeft83 = icmp slt i64 %cusan_accessOff82, 0, !dbg !81
  %cusan_isInvalid84 = or i1 %cusan_isInvalidRight81, %cusan_isInvalidLeft83, !dbg !81
  br i1 %cusan_isInvalid84, label %cusan_warn85, label %mem.cont86, !dbg !81, !prof !15

mem.cont86:                                       ; preds = %cusan_warn85, %mem.cont79
  %48 = load i8, ptr %46, align 1, !dbg !81, !tbaa !78
  %49 = uitofp i8 %48 to float, !dbg !82
  %50 = zext nneg i32 %37 to i64, !dbg !83
  %51 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %50, !dbg !83
  %cusan_lowerV87 = ptrtoint ptr %51 to i64, !dbg !83
  %52 = add i64 %cusan_lowerV87, 1, !dbg !83
  %cusan_isInvalidRight88 = icmp ugt i64 %52, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr) to i64), i64 768), !dbg !83
  %cusan_accessOff89 = sub i64 %cusan_lowerV87, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr) to i64), !dbg !83
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 0, !dbg !83
  %cusan_isInvalid91 = or i1 %cusan_isInvalidRight88, %cusan_isInvalidLeft90, !dbg !83
  br i1 %cusan_isInvalid91, label %cusan_warn92, label %mem.cont93, !dbg !83, !prof !15

mem.cont93:                                       ; preds = %cusan_warn92, %mem.cont86
  %53 = load i8, ptr %51, align 1, !dbg !83, !tbaa !78
  %54 = uitofp i8 %53 to float, !dbg !84
  %55 = fdiv contract float %54, 2.550000e+02, !dbg !85
  %56 = fadd contract float %55, -5.000000e-01, !dbg !87
  %57 = sext i32 %34 to i64, !dbg !88
  %58 = getelementptr inbounds float, ptr %0, i64 %57, !dbg !88
  %cusan_origPtrInt3 = ptrtoint ptr %0 to i64, !dbg !89
  %cusan_gepPtrInt4 = ptrtoint ptr %58 to i64, !dbg !89
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !89
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !89
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !89
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !89
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !89
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !89
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !89
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !89
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !89
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !89
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !89
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !89
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !89
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !89
  %cusan_ptrInt94 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !89
  %cusan_isInvalidPtr95 = icmp uge i64 %cusan_ptrInt94, -9223372036854775808, !dbg !89
  %cusan_rawPtrInt96 = and i64 %cusan_ptrInt94, -1152640029630136321, !dbg !89
  %cusan_rawPtr97 = inttoptr i64 %cusan_rawPtrInt96 to ptr, !dbg !89
  %cusan_isLocalShifted98 = lshr i64 %cusan_ptrInt94, 48, !dbg !89
  %cusan_isLocal99 = and i64 %cusan_isLocalShifted98, 1, !dbg !89
  %cusan_dynOff100 = mul i64 %cusan_isLocal99, 8, !dbg !89
  %cusan_dynOff101 = add i64 %cusan_dynOff100, 41, !dbg !89
  %cusan_ptrEpoch102 = lshr i64 %cusan_ptrInt94, 54, !dbg !89
  %cusan_ptrEpochCast103 = trunc i64 %cusan_ptrEpoch102 to i8, !dbg !89
  %cusan_isEpochInvalid104 = icmp ugt i8 %cusan_ptrEpochCast103, %cusan_epochRem, !dbg !89
  %cusan_isLocali1105 = trunc i64 %cusan_isLocal99 to i1, !dbg !89
  %cusan_isEpochInvalidOrPtr106 = and i1 %cusan_isEpochInvalid104, %cusan_isLocali1105, !dbg !89
  %cusan_tagPart107 = lshr i64 %cusan_ptrInt94, %cusan_dynOff101, !dbg !89
  %cusan_tag108 = and i64 %cusan_tagPart107, 63, !dbg !89
  %cusan_alignMask109 = shl i64 8, %cusan_tag108, !dbg !89
  %cusan_alignMask110 = sub i64 %cusan_alignMask109, 1, !dbg !89
  %cusan_alignMask111 = xor i64 %cusan_alignMask110, -1, !dbg !89
  %cusan_alignedPtrInt112 = and i64 %cusan_rawPtrInt96, %cusan_alignMask111, !dbg !89
  %cusan_alignedPtr113 = inttoptr i64 %cusan_alignedPtrInt112 to ptr, !dbg !89
  %cusan_exactSize114 = load i64, ptr %cusan_alignedPtr113, align 8, !dbg !89
  %cusan_bound115 = add i64 %cusan_rawPtrInt96, 4, !dbg !89
  %cusan_sizeBound116 = add i64 %cusan_alignedPtrInt112, %cusan_exactSize114, !dbg !89
  %cusan_isInvalid117 = icmp ugt i64 %cusan_bound115, %cusan_sizeBound116, !dbg !89
  %cusan_accessOff118 = sub i64 %cusan_rawPtrInt96, %cusan_alignedPtrInt112, !dbg !89
  %cusan_isInvalidLeft119 = icmp slt i64 %cusan_accessOff118, 8, !dbg !89
  %cusan_isInvalid120 = or i1 %cusan_isInvalid117, %cusan_isInvalidLeft119, !dbg !89
  %cusan_isInvalidFinal121 = or i1 %cusan_isInvalid120, %cusan_isInvalidPtr95, !dbg !89
  %cusan_isInvalidOrEpoch122 = or i1 %cusan_isInvalidFinal121, %cusan_isEpochInvalidOrPtr106, !dbg !89
  br i1 %cusan_isInvalidOrEpoch122, label %cusan_warn123, label %mem.cont124, !dbg !89, !prof !15

mem.cont124:                                      ; preds = %cusan_warn123, %mem.cont93
  store float %56, ptr %cusan_rawPtr97, align 4, !dbg !89, !tbaa !19, !cusan_instrumented !13
  %59 = fdiv contract float %49, 2.550000e+02, !dbg !90
  %60 = fadd contract float %59, -5.000000e-01, !dbg !91
  %61 = getelementptr inbounds float, ptr %1, i64 %57, !dbg !92
  %cusan_origPtrInt19 = ptrtoint ptr %1 to i64, !dbg !93
  %cusan_gepPtrInt20 = ptrtoint ptr %61 to i64, !dbg !93
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !93
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !93
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !93
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !93
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !93
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !93
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !93
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !93
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !93
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !93
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !93
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !93
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !93
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !93
  %cusan_ptrInt125 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !93
  %cusan_isInvalidPtr126 = icmp uge i64 %cusan_ptrInt125, -9223372036854775808, !dbg !93
  %cusan_rawPtrInt127 = and i64 %cusan_ptrInt125, -1152640029630136321, !dbg !93
  %cusan_rawPtr128 = inttoptr i64 %cusan_rawPtrInt127 to ptr, !dbg !93
  %cusan_isLocalShifted129 = lshr i64 %cusan_ptrInt125, 48, !dbg !93
  %cusan_isLocal130 = and i64 %cusan_isLocalShifted129, 1, !dbg !93
  %cusan_dynOff131 = mul i64 %cusan_isLocal130, 8, !dbg !93
  %cusan_dynOff132 = add i64 %cusan_dynOff131, 41, !dbg !93
  %cusan_ptrEpoch133 = lshr i64 %cusan_ptrInt125, 54, !dbg !93
  %cusan_ptrEpochCast134 = trunc i64 %cusan_ptrEpoch133 to i8, !dbg !93
  %cusan_isEpochInvalid135 = icmp ugt i8 %cusan_ptrEpochCast134, %cusan_epochRem, !dbg !93
  %cusan_isLocali1136 = trunc i64 %cusan_isLocal130 to i1, !dbg !93
  %cusan_isEpochInvalidOrPtr137 = and i1 %cusan_isEpochInvalid135, %cusan_isLocali1136, !dbg !93
  %cusan_tagPart138 = lshr i64 %cusan_ptrInt125, %cusan_dynOff132, !dbg !93
  %cusan_tag139 = and i64 %cusan_tagPart138, 63, !dbg !93
  %cusan_alignMask140 = shl i64 8, %cusan_tag139, !dbg !93
  %cusan_alignMask141 = sub i64 %cusan_alignMask140, 1, !dbg !93
  %cusan_alignMask142 = xor i64 %cusan_alignMask141, -1, !dbg !93
  %cusan_alignedPtrInt143 = and i64 %cusan_rawPtrInt127, %cusan_alignMask142, !dbg !93
  %cusan_alignedPtr144 = inttoptr i64 %cusan_alignedPtrInt143 to ptr, !dbg !93
  %cusan_exactSize145 = load i64, ptr %cusan_alignedPtr144, align 8, !dbg !93
  %cusan_bound146 = add i64 %cusan_rawPtrInt127, 4, !dbg !93
  %cusan_sizeBound147 = add i64 %cusan_alignedPtrInt143, %cusan_exactSize145, !dbg !93
  %cusan_isInvalid148 = icmp ugt i64 %cusan_bound146, %cusan_sizeBound147, !dbg !93
  %cusan_accessOff149 = sub i64 %cusan_rawPtrInt127, %cusan_alignedPtrInt143, !dbg !93
  %cusan_isInvalidLeft150 = icmp slt i64 %cusan_accessOff149, 8, !dbg !93
  %cusan_isInvalid151 = or i1 %cusan_isInvalid148, %cusan_isInvalidLeft150, !dbg !93
  %cusan_isInvalidFinal152 = or i1 %cusan_isInvalid151, %cusan_isInvalidPtr126, !dbg !93
  %cusan_isInvalidOrEpoch153 = or i1 %cusan_isInvalidFinal152, %cusan_isEpochInvalidOrPtr137, !dbg !93
  br i1 %cusan_isInvalidOrEpoch153, label %cusan_warn154, label %mem.cont155, !dbg !93, !prof !15

mem.cont155:                                      ; preds = %cusan_warn154, %mem.cont124
  store float %60, ptr %cusan_rawPtr128, align 4, !dbg !93, !tbaa !19, !cusan_instrumented !13
  %62 = fdiv contract float %43, 2.550000e+02, !dbg !94
  %63 = fadd contract float %62, -5.000000e-01, !dbg !95
  %64 = getelementptr inbounds float, ptr %2, i64 %57, !dbg !96
  %cusan_origPtrInt35 = ptrtoint ptr %2 to i64, !dbg !97
  %cusan_gepPtrInt36 = ptrtoint ptr %64 to i64, !dbg !97
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !97
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !97
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !97
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !97
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !97
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !97
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !97
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !97
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !97
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !97
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !97
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !97
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !97
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !97
  %cusan_ptrInt156 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !97
  %cusan_isInvalidPtr157 = icmp uge i64 %cusan_ptrInt156, -9223372036854775808, !dbg !97
  %cusan_rawPtrInt158 = and i64 %cusan_ptrInt156, -1152640029630136321, !dbg !97
  %cusan_rawPtr159 = inttoptr i64 %cusan_rawPtrInt158 to ptr, !dbg !97
  %cusan_isLocalShifted160 = lshr i64 %cusan_ptrInt156, 48, !dbg !97
  %cusan_isLocal161 = and i64 %cusan_isLocalShifted160, 1, !dbg !97
  %cusan_dynOff162 = mul i64 %cusan_isLocal161, 8, !dbg !97
  %cusan_dynOff163 = add i64 %cusan_dynOff162, 41, !dbg !97
  %cusan_ptrEpoch164 = lshr i64 %cusan_ptrInt156, 54, !dbg !97
  %cusan_ptrEpochCast165 = trunc i64 %cusan_ptrEpoch164 to i8, !dbg !97
  %cusan_isEpochInvalid166 = icmp ugt i8 %cusan_ptrEpochCast165, %cusan_epochRem, !dbg !97
  %cusan_isLocali1167 = trunc i64 %cusan_isLocal161 to i1, !dbg !97
  %cusan_isEpochInvalidOrPtr168 = and i1 %cusan_isEpochInvalid166, %cusan_isLocali1167, !dbg !97
  %cusan_tagPart169 = lshr i64 %cusan_ptrInt156, %cusan_dynOff163, !dbg !97
  %cusan_tag170 = and i64 %cusan_tagPart169, 63, !dbg !97
  %cusan_alignMask171 = shl i64 8, %cusan_tag170, !dbg !97
  %cusan_alignMask172 = sub i64 %cusan_alignMask171, 1, !dbg !97
  %cusan_alignMask173 = xor i64 %cusan_alignMask172, -1, !dbg !97
  %cusan_alignedPtrInt174 = and i64 %cusan_rawPtrInt158, %cusan_alignMask173, !dbg !97
  %cusan_alignedPtr175 = inttoptr i64 %cusan_alignedPtrInt174 to ptr, !dbg !97
  %cusan_exactSize176 = load i64, ptr %cusan_alignedPtr175, align 8, !dbg !97
  %cusan_bound177 = add i64 %cusan_rawPtrInt158, 4, !dbg !97
  %cusan_sizeBound178 = add i64 %cusan_alignedPtrInt174, %cusan_exactSize176, !dbg !97
  %cusan_isInvalid179 = icmp ugt i64 %cusan_bound177, %cusan_sizeBound178, !dbg !97
  %cusan_accessOff180 = sub i64 %cusan_rawPtrInt158, %cusan_alignedPtrInt174, !dbg !97
  %cusan_isInvalidLeft181 = icmp slt i64 %cusan_accessOff180, 8, !dbg !97
  %cusan_isInvalid182 = or i1 %cusan_isInvalid179, %cusan_isInvalidLeft181, !dbg !97
  %cusan_isInvalidFinal183 = or i1 %cusan_isInvalid182, %cusan_isInvalidPtr157, !dbg !97
  %cusan_isInvalidOrEpoch184 = or i1 %cusan_isInvalidFinal183, %cusan_isEpochInvalidOrPtr168, !dbg !97
  br i1 %cusan_isInvalidOrEpoch184, label %cusan_warn185, label %mem.cont186, !dbg !97, !prof !15

mem.cont186:                                      ; preds = %cusan_warn185, %mem.cont155
  store float %63, ptr %cusan_rawPtr159, align 4, !dbg !97, !tbaa !19, !cusan_instrumented !13
  br label %65, !dbg !98

65:                                               ; preds = %mem.cont186, %33
  ret void, !dbg !99

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !57, !cusan_instrumented !13
  br label %mem.cont, !dbg !57

cusan_warn64:                                     ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !69, !cusan_instrumented !13
  br label %mem.cont65, !dbg !69

cusan_warn71:                                     ; preds = %mem.cont65
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !70, !cusan_instrumented !13
  br label %mem.cont72, !dbg !70

cusan_warn78:                                     ; preds = %36
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !77, !cusan_instrumented !13
  br label %mem.cont79, !dbg !77

cusan_warn85:                                     ; preds = %mem.cont79
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !81, !cusan_instrumented !13
  br label %mem.cont86, !dbg !81

cusan_warn92:                                     ; preds = %mem.cont86
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !83, !cusan_instrumented !13
  br label %mem.cont93, !dbg !83

cusan_warn123:                                    ; preds = %mem.cont93
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !89, !cusan_instrumented !13
  br label %mem.cont124, !dbg !89

cusan_warn154:                                    ; preds = %mem.cont124
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !93, !cusan_instrumented !13
  br label %mem.cont155, !dbg !93

cusan_warn185:                                    ; preds = %mem.cont155
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !97, !cusan_instrumented !13
  br label %mem.cont186, !dbg !97
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21c_CopySrcToComponentsIiEvPT_S1_S1_Phi(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #1 comdat !dbg !100 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !101
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !101
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !101
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !101
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !101
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !101
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !101
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !101
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !101
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !101
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !101
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !101
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !101
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !101
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !101
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !101
  %8 = add i32 %7, %6, !dbg !101
  %9 = add i32 %cusan_tid_x, %8, !dbg !101
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !101
  %11 = mul i32 %cusan_blk_z, %10, !dbg !101
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !101
  %13 = add i32 %12, %11, !dbg !101
  %14 = add i32 %cusan_blk_x, %13, !dbg !101
  %15 = mul i32 %14, %blockSize, !dbg !101
  %16 = add i32 %9, %15, !dbg !101
  %cusan_epochIdx = urem i32 %16, 524288, !dbg !101
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !101
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !101
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !101
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !101
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !101
  %17 = add i64 %cusan_lowerV, 1, !dbg !101
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !101
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !101
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !101
  %cusan_isInvalid51 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !101
  br i1 %cusan_isInvalid51, label %cusan_warn, label %mem.cont, !dbg !101, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !101
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !101
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !101
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !101
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !103
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !105
  %21 = mul i32 %19, %20, !dbg !107
  %22 = icmp samesign ult i32 %18, 192, !dbg !108
  br i1 %22, label %23, label %33, !dbg !108

23:                                               ; preds = %mem.cont
  %24 = zext nneg i32 %18 to i64
  %25 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr), i64 %24
  %26 = mul nsw i32 %21, 3
  %27 = ashr i32 %26, 2
  %28 = add nsw i32 %27, %18
  %29 = sext i32 %28 to i64
  %30 = getelementptr inbounds float, ptr %3, i64 %29
  %cusan_origPtrInt = ptrtoint ptr %3 to i64, !dbg !109
  %cusan_gepPtrInt = ptrtoint ptr %30 to i64, !dbg !109
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !109
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !109
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !109
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !109
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !109
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !109
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !109
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !109
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !109
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !109
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !109
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !109
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !109
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !109
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !109
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !109
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !109
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !109
  %cusan_isLocalShifted52 = lshr i64 %cusan_ptrInt, 48, !dbg !109
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !109
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !109
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !109
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !109
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !109
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !109
  %cusan_isLocali1 = trunc i64 %cusan_isLocal53 to i1, !dbg !109
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !109
  %cusan_tagPart56 = lshr i64 %cusan_ptrInt, %cusan_dynOff55, !dbg !109
  %cusan_tag57 = and i64 %cusan_tagPart56, 63, !dbg !109
  %cusan_alignMask = shl i64 8, %cusan_tag57, !dbg !109
  %cusan_alignMask58 = sub i64 %cusan_alignMask, 1, !dbg !109
  %cusan_alignMask59 = xor i64 %cusan_alignMask58, -1, !dbg !109
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask59, !dbg !109
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !109
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !109
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !109
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !109
  %cusan_isInvalid60 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !109
  %cusan_accessOff61 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !109
  %cusan_isInvalidLeft62 = icmp slt i64 %cusan_accessOff61, 8, !dbg !109
  %cusan_isInvalid63 = or i1 %cusan_isInvalid60, %cusan_isInvalidLeft62, !dbg !109
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid63, %cusan_isInvalidPtr, !dbg !109
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !109
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn64, label %mem.cont65, !dbg !109, !prof !15

mem.cont65:                                       ; preds = %cusan_warn64, %23
  %31 = load float, ptr %cusan_rawPtr, align 4, !dbg !109, !tbaa !19, !cusan_instrumented !13
  %cusan_lowerV66 = ptrtoint ptr %25 to i64, !dbg !110
  %32 = add i64 %cusan_lowerV66, 4, !dbg !110
  %cusan_isInvalidRight67 = icmp ugt i64 %32, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr) to i64), i64 768), !dbg !110
  %cusan_accessOff68 = sub i64 %cusan_lowerV66, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr) to i64), !dbg !110
  %cusan_isInvalidLeft69 = icmp slt i64 %cusan_accessOff68, 0, !dbg !110
  %cusan_isInvalid70 = or i1 %cusan_isInvalidRight67, %cusan_isInvalidLeft69, !dbg !110
  br i1 %cusan_isInvalid70, label %cusan_warn71, label %mem.cont72, !dbg !110, !prof !15

mem.cont72:                                       ; preds = %cusan_warn71, %mem.cont65
  store float %31, ptr %25, align 4, !dbg !110, !tbaa !19
  br label %33, !dbg !111

33:                                               ; preds = %mem.cont72, %mem.cont
  tail call void @llvm.nvvm.barrier0(), !dbg !112
  %34 = add nsw i32 %21, %18, !dbg !113
  %35 = icmp slt i32 %34, %4, !dbg !114
  br i1 %35, label %36, label %62, !dbg !114

36:                                               ; preds = %33
  %37 = mul nuw nsw i32 %18, 3, !dbg !115
  %38 = add nuw nsw i32 %37, 2, !dbg !116
  %39 = zext nneg i32 %38 to i64, !dbg !117
  %40 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %39, !dbg !117
  %cusan_lowerV73 = ptrtoint ptr %40 to i64, !dbg !117
  %41 = add i64 %cusan_lowerV73, 1, !dbg !117
  %cusan_isInvalidRight74 = icmp ugt i64 %41, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr) to i64), i64 768), !dbg !117
  %cusan_accessOff75 = sub i64 %cusan_lowerV73, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr) to i64), !dbg !117
  %cusan_isInvalidLeft76 = icmp slt i64 %cusan_accessOff75, 0, !dbg !117
  %cusan_isInvalid77 = or i1 %cusan_isInvalidRight74, %cusan_isInvalidLeft76, !dbg !117
  br i1 %cusan_isInvalid77, label %cusan_warn78, label %mem.cont79, !dbg !117, !prof !15

mem.cont79:                                       ; preds = %cusan_warn78, %36
  %42 = load i8, ptr %40, align 1, !dbg !117, !tbaa !78
  %43 = zext i8 %42 to i32, !dbg !118
  %44 = add nuw nsw i32 %37, 1, !dbg !119
  %45 = zext nneg i32 %44 to i64, !dbg !120
  %46 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %45, !dbg !120
  %cusan_lowerV80 = ptrtoint ptr %46 to i64, !dbg !120
  %47 = add i64 %cusan_lowerV80, 1, !dbg !120
  %cusan_isInvalidRight81 = icmp ugt i64 %47, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr) to i64), i64 768), !dbg !120
  %cusan_accessOff82 = sub i64 %cusan_lowerV80, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr) to i64), !dbg !120
  %cusan_isInvalidLeft83 = icmp slt i64 %cusan_accessOff82, 0, !dbg !120
  %cusan_isInvalid84 = or i1 %cusan_isInvalidRight81, %cusan_isInvalidLeft83, !dbg !120
  br i1 %cusan_isInvalid84, label %cusan_warn85, label %mem.cont86, !dbg !120, !prof !15

mem.cont86:                                       ; preds = %cusan_warn85, %mem.cont79
  %48 = load i8, ptr %46, align 1, !dbg !120, !tbaa !78
  %49 = zext i8 %48 to i32, !dbg !121
  %50 = zext nneg i32 %37 to i64, !dbg !122
  %51 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %50, !dbg !122
  %cusan_lowerV87 = ptrtoint ptr %51 to i64, !dbg !122
  %52 = add i64 %cusan_lowerV87, 1, !dbg !122
  %cusan_isInvalidRight88 = icmp ugt i64 %52, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr) to i64), i64 768), !dbg !122
  %cusan_accessOff89 = sub i64 %cusan_lowerV87, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr) to i64), !dbg !122
  %cusan_isInvalidLeft90 = icmp slt i64 %cusan_accessOff89, 0, !dbg !122
  %cusan_isInvalid91 = or i1 %cusan_isInvalidRight88, %cusan_isInvalidLeft90, !dbg !122
  br i1 %cusan_isInvalid91, label %cusan_warn92, label %mem.cont93, !dbg !122, !prof !15

mem.cont93:                                       ; preds = %cusan_warn92, %mem.cont86
  %53 = load i8, ptr %51, align 1, !dbg !122, !tbaa !78
  %54 = zext i8 %53 to i32, !dbg !123
  %55 = add nsw i32 %54, -128, !dbg !124
  %56 = sext i32 %34 to i64, !dbg !126
  %57 = getelementptr inbounds i32, ptr %0, i64 %56, !dbg !126
  %cusan_origPtrInt3 = ptrtoint ptr %0 to i64, !dbg !127
  %cusan_gepPtrInt4 = ptrtoint ptr %57 to i64, !dbg !127
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !127
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !127
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !127
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !127
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !127
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !127
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !127
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !127
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !127
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !127
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !127
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !127
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !127
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !127
  %cusan_ptrInt94 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !127
  %cusan_isInvalidPtr95 = icmp uge i64 %cusan_ptrInt94, -9223372036854775808, !dbg !127
  %cusan_rawPtrInt96 = and i64 %cusan_ptrInt94, -1152640029630136321, !dbg !127
  %cusan_rawPtr97 = inttoptr i64 %cusan_rawPtrInt96 to ptr, !dbg !127
  %cusan_isLocalShifted98 = lshr i64 %cusan_ptrInt94, 48, !dbg !127
  %cusan_isLocal99 = and i64 %cusan_isLocalShifted98, 1, !dbg !127
  %cusan_dynOff100 = mul i64 %cusan_isLocal99, 8, !dbg !127
  %cusan_dynOff101 = add i64 %cusan_dynOff100, 41, !dbg !127
  %cusan_ptrEpoch102 = lshr i64 %cusan_ptrInt94, 54, !dbg !127
  %cusan_ptrEpochCast103 = trunc i64 %cusan_ptrEpoch102 to i8, !dbg !127
  %cusan_isEpochInvalid104 = icmp ugt i8 %cusan_ptrEpochCast103, %cusan_epochRem, !dbg !127
  %cusan_isLocali1105 = trunc i64 %cusan_isLocal99 to i1, !dbg !127
  %cusan_isEpochInvalidOrPtr106 = and i1 %cusan_isEpochInvalid104, %cusan_isLocali1105, !dbg !127
  %cusan_tagPart107 = lshr i64 %cusan_ptrInt94, %cusan_dynOff101, !dbg !127
  %cusan_tag108 = and i64 %cusan_tagPart107, 63, !dbg !127
  %cusan_alignMask109 = shl i64 8, %cusan_tag108, !dbg !127
  %cusan_alignMask110 = sub i64 %cusan_alignMask109, 1, !dbg !127
  %cusan_alignMask111 = xor i64 %cusan_alignMask110, -1, !dbg !127
  %cusan_alignedPtrInt112 = and i64 %cusan_rawPtrInt96, %cusan_alignMask111, !dbg !127
  %cusan_alignedPtr113 = inttoptr i64 %cusan_alignedPtrInt112 to ptr, !dbg !127
  %cusan_exactSize114 = load i64, ptr %cusan_alignedPtr113, align 8, !dbg !127
  %cusan_bound115 = add i64 %cusan_rawPtrInt96, 4, !dbg !127
  %cusan_sizeBound116 = add i64 %cusan_alignedPtrInt112, %cusan_exactSize114, !dbg !127
  %cusan_isInvalid117 = icmp ugt i64 %cusan_bound115, %cusan_sizeBound116, !dbg !127
  %cusan_accessOff118 = sub i64 %cusan_rawPtrInt96, %cusan_alignedPtrInt112, !dbg !127
  %cusan_isInvalidLeft119 = icmp slt i64 %cusan_accessOff118, 8, !dbg !127
  %cusan_isInvalid120 = or i1 %cusan_isInvalid117, %cusan_isInvalidLeft119, !dbg !127
  %cusan_isInvalidFinal121 = or i1 %cusan_isInvalid120, %cusan_isInvalidPtr95, !dbg !127
  %cusan_isInvalidOrEpoch122 = or i1 %cusan_isInvalidFinal121, %cusan_isEpochInvalidOrPtr106, !dbg !127
  br i1 %cusan_isInvalidOrEpoch122, label %cusan_warn123, label %mem.cont124, !dbg !127, !prof !15

mem.cont124:                                      ; preds = %cusan_warn123, %mem.cont93
  store i32 %55, ptr %cusan_rawPtr97, align 4, !dbg !127, !tbaa !36, !cusan_instrumented !13
  %58 = add nsw i32 %49, -128, !dbg !128
  %59 = getelementptr inbounds i32, ptr %1, i64 %56, !dbg !129
  %cusan_origPtrInt19 = ptrtoint ptr %1 to i64, !dbg !130
  %cusan_gepPtrInt20 = ptrtoint ptr %59 to i64, !dbg !130
  %cusan_isLocalShifted21 = lshr i64 %cusan_origPtrInt19, 48, !dbg !130
  %cusan_isLocal22 = and i64 %cusan_isLocalShifted21, 1, !dbg !130
  %cusan_dynOff23 = mul i64 %cusan_isLocal22, 8, !dbg !130
  %cusan_dynOff24 = add i64 %cusan_dynOff23, 41, !dbg !130
  %cusan_tagPart25 = lshr i64 %cusan_origPtrInt19, %cusan_dynOff24, !dbg !130
  %cusan_tag26 = and i64 %cusan_tagPart25, 63, !dbg !130
  %cusan_shiftBaseSize27 = add i64 %cusan_tag26, 3, !dbg !130
  %cusan_leastBits28 = xor i64 %cusan_origPtrInt19, %cusan_gepPtrInt20, !dbg !130
  %cusan_isInvalid29 = lshr i64 %cusan_leastBits28, %cusan_shiftBaseSize27, !dbg !130
  %cusan_isInvalidCmp30 = icmp ugt i64 %cusan_isInvalid29, 0, !dbg !130
  %cusan_isInvalidZExt31 = zext i1 %cusan_isInvalidCmp30 to i64, !dbg !130
  %cusan_isInvalidShifted32 = shl i64 %cusan_isInvalidZExt31, 63, !dbg !130
  %cusan_newGEPInt33 = or i64 %cusan_gepPtrInt20, %cusan_isInvalidShifted32, !dbg !130
  %cusan_newGEP34 = inttoptr i64 %cusan_newGEPInt33 to ptr, !dbg !130
  %cusan_ptrInt125 = ptrtoint ptr %cusan_newGEP34 to i64, !dbg !130
  %cusan_isInvalidPtr126 = icmp uge i64 %cusan_ptrInt125, -9223372036854775808, !dbg !130
  %cusan_rawPtrInt127 = and i64 %cusan_ptrInt125, -1152640029630136321, !dbg !130
  %cusan_rawPtr128 = inttoptr i64 %cusan_rawPtrInt127 to ptr, !dbg !130
  %cusan_isLocalShifted129 = lshr i64 %cusan_ptrInt125, 48, !dbg !130
  %cusan_isLocal130 = and i64 %cusan_isLocalShifted129, 1, !dbg !130
  %cusan_dynOff131 = mul i64 %cusan_isLocal130, 8, !dbg !130
  %cusan_dynOff132 = add i64 %cusan_dynOff131, 41, !dbg !130
  %cusan_ptrEpoch133 = lshr i64 %cusan_ptrInt125, 54, !dbg !130
  %cusan_ptrEpochCast134 = trunc i64 %cusan_ptrEpoch133 to i8, !dbg !130
  %cusan_isEpochInvalid135 = icmp ugt i8 %cusan_ptrEpochCast134, %cusan_epochRem, !dbg !130
  %cusan_isLocali1136 = trunc i64 %cusan_isLocal130 to i1, !dbg !130
  %cusan_isEpochInvalidOrPtr137 = and i1 %cusan_isEpochInvalid135, %cusan_isLocali1136, !dbg !130
  %cusan_tagPart138 = lshr i64 %cusan_ptrInt125, %cusan_dynOff132, !dbg !130
  %cusan_tag139 = and i64 %cusan_tagPart138, 63, !dbg !130
  %cusan_alignMask140 = shl i64 8, %cusan_tag139, !dbg !130
  %cusan_alignMask141 = sub i64 %cusan_alignMask140, 1, !dbg !130
  %cusan_alignMask142 = xor i64 %cusan_alignMask141, -1, !dbg !130
  %cusan_alignedPtrInt143 = and i64 %cusan_rawPtrInt127, %cusan_alignMask142, !dbg !130
  %cusan_alignedPtr144 = inttoptr i64 %cusan_alignedPtrInt143 to ptr, !dbg !130
  %cusan_exactSize145 = load i64, ptr %cusan_alignedPtr144, align 8, !dbg !130
  %cusan_bound146 = add i64 %cusan_rawPtrInt127, 4, !dbg !130
  %cusan_sizeBound147 = add i64 %cusan_alignedPtrInt143, %cusan_exactSize145, !dbg !130
  %cusan_isInvalid148 = icmp ugt i64 %cusan_bound146, %cusan_sizeBound147, !dbg !130
  %cusan_accessOff149 = sub i64 %cusan_rawPtrInt127, %cusan_alignedPtrInt143, !dbg !130
  %cusan_isInvalidLeft150 = icmp slt i64 %cusan_accessOff149, 8, !dbg !130
  %cusan_isInvalid151 = or i1 %cusan_isInvalid148, %cusan_isInvalidLeft150, !dbg !130
  %cusan_isInvalidFinal152 = or i1 %cusan_isInvalid151, %cusan_isInvalidPtr126, !dbg !130
  %cusan_isInvalidOrEpoch153 = or i1 %cusan_isInvalidFinal152, %cusan_isEpochInvalidOrPtr137, !dbg !130
  br i1 %cusan_isInvalidOrEpoch153, label %cusan_warn154, label %mem.cont155, !dbg !130, !prof !15

mem.cont155:                                      ; preds = %cusan_warn154, %mem.cont124
  store i32 %58, ptr %cusan_rawPtr128, align 4, !dbg !130, !tbaa !36, !cusan_instrumented !13
  %60 = add nsw i32 %43, -128, !dbg !131
  %61 = getelementptr inbounds i32, ptr %2, i64 %56, !dbg !132
  %cusan_origPtrInt35 = ptrtoint ptr %2 to i64, !dbg !133
  %cusan_gepPtrInt36 = ptrtoint ptr %61 to i64, !dbg !133
  %cusan_isLocalShifted37 = lshr i64 %cusan_origPtrInt35, 48, !dbg !133
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !133
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !133
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !133
  %cusan_tagPart41 = lshr i64 %cusan_origPtrInt35, %cusan_dynOff40, !dbg !133
  %cusan_tag42 = and i64 %cusan_tagPart41, 63, !dbg !133
  %cusan_shiftBaseSize43 = add i64 %cusan_tag42, 3, !dbg !133
  %cusan_leastBits44 = xor i64 %cusan_origPtrInt35, %cusan_gepPtrInt36, !dbg !133
  %cusan_isInvalid45 = lshr i64 %cusan_leastBits44, %cusan_shiftBaseSize43, !dbg !133
  %cusan_isInvalidCmp46 = icmp ugt i64 %cusan_isInvalid45, 0, !dbg !133
  %cusan_isInvalidZExt47 = zext i1 %cusan_isInvalidCmp46 to i64, !dbg !133
  %cusan_isInvalidShifted48 = shl i64 %cusan_isInvalidZExt47, 63, !dbg !133
  %cusan_newGEPInt49 = or i64 %cusan_gepPtrInt36, %cusan_isInvalidShifted48, !dbg !133
  %cusan_newGEP50 = inttoptr i64 %cusan_newGEPInt49 to ptr, !dbg !133
  %cusan_ptrInt156 = ptrtoint ptr %cusan_newGEP50 to i64, !dbg !133
  %cusan_isInvalidPtr157 = icmp uge i64 %cusan_ptrInt156, -9223372036854775808, !dbg !133
  %cusan_rawPtrInt158 = and i64 %cusan_ptrInt156, -1152640029630136321, !dbg !133
  %cusan_rawPtr159 = inttoptr i64 %cusan_rawPtrInt158 to ptr, !dbg !133
  %cusan_isLocalShifted160 = lshr i64 %cusan_ptrInt156, 48, !dbg !133
  %cusan_isLocal161 = and i64 %cusan_isLocalShifted160, 1, !dbg !133
  %cusan_dynOff162 = mul i64 %cusan_isLocal161, 8, !dbg !133
  %cusan_dynOff163 = add i64 %cusan_dynOff162, 41, !dbg !133
  %cusan_ptrEpoch164 = lshr i64 %cusan_ptrInt156, 54, !dbg !133
  %cusan_ptrEpochCast165 = trunc i64 %cusan_ptrEpoch164 to i8, !dbg !133
  %cusan_isEpochInvalid166 = icmp ugt i8 %cusan_ptrEpochCast165, %cusan_epochRem, !dbg !133
  %cusan_isLocali1167 = trunc i64 %cusan_isLocal161 to i1, !dbg !133
  %cusan_isEpochInvalidOrPtr168 = and i1 %cusan_isEpochInvalid166, %cusan_isLocali1167, !dbg !133
  %cusan_tagPart169 = lshr i64 %cusan_ptrInt156, %cusan_dynOff163, !dbg !133
  %cusan_tag170 = and i64 %cusan_tagPart169, 63, !dbg !133
  %cusan_alignMask171 = shl i64 8, %cusan_tag170, !dbg !133
  %cusan_alignMask172 = sub i64 %cusan_alignMask171, 1, !dbg !133
  %cusan_alignMask173 = xor i64 %cusan_alignMask172, -1, !dbg !133
  %cusan_alignedPtrInt174 = and i64 %cusan_rawPtrInt158, %cusan_alignMask173, !dbg !133
  %cusan_alignedPtr175 = inttoptr i64 %cusan_alignedPtrInt174 to ptr, !dbg !133
  %cusan_exactSize176 = load i64, ptr %cusan_alignedPtr175, align 8, !dbg !133
  %cusan_bound177 = add i64 %cusan_rawPtrInt158, 4, !dbg !133
  %cusan_sizeBound178 = add i64 %cusan_alignedPtrInt174, %cusan_exactSize176, !dbg !133
  %cusan_isInvalid179 = icmp ugt i64 %cusan_bound177, %cusan_sizeBound178, !dbg !133
  %cusan_accessOff180 = sub i64 %cusan_rawPtrInt158, %cusan_alignedPtrInt174, !dbg !133
  %cusan_isInvalidLeft181 = icmp slt i64 %cusan_accessOff180, 8, !dbg !133
  %cusan_isInvalid182 = or i1 %cusan_isInvalid179, %cusan_isInvalidLeft181, !dbg !133
  %cusan_isInvalidFinal183 = or i1 %cusan_isInvalid182, %cusan_isInvalidPtr157, !dbg !133
  %cusan_isInvalidOrEpoch184 = or i1 %cusan_isInvalidFinal183, %cusan_isEpochInvalidOrPtr168, !dbg !133
  br i1 %cusan_isInvalidOrEpoch184, label %cusan_warn185, label %mem.cont186, !dbg !133, !prof !15

mem.cont186:                                      ; preds = %cusan_warn185, %mem.cont155
  store i32 %60, ptr %cusan_rawPtr159, align 4, !dbg !133, !tbaa !36, !cusan_instrumented !13
  br label %62, !dbg !134

62:                                               ; preds = %mem.cont186, %33
  ret void, !dbg !135

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !101, !cusan_instrumented !13
  br label %mem.cont, !dbg !101

cusan_warn64:                                     ; preds = %23
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !109, !cusan_instrumented !13
  br label %mem.cont65, !dbg !109

cusan_warn71:                                     ; preds = %mem.cont65
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !110, !cusan_instrumented !13
  br label %mem.cont72, !dbg !110

cusan_warn78:                                     ; preds = %36
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !117, !cusan_instrumented !13
  br label %mem.cont79, !dbg !117

cusan_warn85:                                     ; preds = %mem.cont79
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !120, !cusan_instrumented !13
  br label %mem.cont86, !dbg !120

cusan_warn92:                                     ; preds = %mem.cont86
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !122, !cusan_instrumented !13
  br label %mem.cont93, !dbg !122

cusan_warn123:                                    ; preds = %mem.cont93
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !127, !cusan_instrumented !13
  br label %mem.cont124, !dbg !127

cusan_warn154:                                    ; preds = %mem.cont124
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !130, !cusan_instrumented !13
  br label %mem.cont155, !dbg !130

cusan_warn185:                                    ; preds = %mem.cont155
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !133, !cusan_instrumented !13
  br label %mem.cont186, !dbg !133
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z20c_CopySrcToComponentIfEvPT_Phi(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #1 comdat !dbg !136 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !137
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !137
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !137
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !137
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !137
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !137
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !137
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !137
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !137
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !137
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !137
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !137
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !137
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !137
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !137
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !137
  %6 = add i32 %5, %4, !dbg !137
  %7 = add i32 %cusan_tid_x, %6, !dbg !137
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !137
  %9 = mul i32 %cusan_blk_z, %8, !dbg !137
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !137
  %11 = add i32 %10, %9, !dbg !137
  %12 = add i32 %cusan_blk_x, %11, !dbg !137
  %13 = mul i32 %12, %blockSize, !dbg !137
  %14 = add i32 %7, %13, !dbg !137
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !137
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !137
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !137
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !137
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !137
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !137
  %15 = add i64 %cusan_lowerV, 1, !dbg !137
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !137
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !137
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !137
  %cusan_isInvalid19 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !137
  br i1 %cusan_isInvalid19, label %cusan_warn, label %mem.cont, !dbg !137, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !137
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !137
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !137
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !137
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !139
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !141
  %19 = mul i32 %17, %18, !dbg !143
  %20 = icmp samesign ult i32 %16, 64, !dbg !144
  br i1 %20, label %21, label %30, !dbg !144

21:                                               ; preds = %mem.cont
  %22 = zext nneg i32 %16 to i64
  %23 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData to ptr), i64 %22
  %24 = ashr i32 %19, 2
  %25 = add nsw i32 %24, %16
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds float, ptr %1, i64 %26
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !145
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !145
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !145
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !145
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !145
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !145
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !145
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !145
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !145
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !145
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !145
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !145
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !145
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !145
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !145
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !145
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !145
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !145
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !145
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !145
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt, 48, !dbg !145
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !145
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !145
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !145
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !145
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !145
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !145
  %cusan_isLocali1 = trunc i64 %cusan_isLocal21 to i1, !dbg !145
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !145
  %cusan_tagPart24 = lshr i64 %cusan_ptrInt, %cusan_dynOff23, !dbg !145
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !145
  %cusan_alignMask = shl i64 8, %cusan_tag25, !dbg !145
  %cusan_alignMask26 = sub i64 %cusan_alignMask, 1, !dbg !145
  %cusan_alignMask27 = xor i64 %cusan_alignMask26, -1, !dbg !145
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask27, !dbg !145
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !145
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !145
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !145
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !145
  %cusan_isInvalid28 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !145
  %cusan_accessOff29 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !145
  %cusan_isInvalidLeft30 = icmp slt i64 %cusan_accessOff29, 8, !dbg !145
  %cusan_isInvalid31 = or i1 %cusan_isInvalid28, %cusan_isInvalidLeft30, !dbg !145
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid31, %cusan_isInvalidPtr, !dbg !145
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !145
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn32, label %mem.cont33, !dbg !145, !prof !15

mem.cont33:                                       ; preds = %cusan_warn32, %21
  %28 = load float, ptr %cusan_rawPtr, align 4, !dbg !145, !tbaa !19, !cusan_instrumented !13
  %cusan_lowerV34 = ptrtoint ptr %23 to i64, !dbg !146
  %29 = add i64 %cusan_lowerV34, 4, !dbg !146
  %cusan_isInvalidRight35 = icmp ugt i64 %29, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData to ptr) to i64), i64 256), !dbg !146
  %cusan_accessOff36 = sub i64 %cusan_lowerV34, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData to ptr) to i64), !dbg !146
  %cusan_isInvalidLeft37 = icmp slt i64 %cusan_accessOff36, 0, !dbg !146
  %cusan_isInvalid38 = or i1 %cusan_isInvalidRight35, %cusan_isInvalidLeft37, !dbg !146
  br i1 %cusan_isInvalid38, label %cusan_warn39, label %mem.cont40, !dbg !146, !prof !15

mem.cont40:                                       ; preds = %cusan_warn39, %mem.cont33
  store float %28, ptr %23, align 4, !dbg !146, !tbaa !19
  br label %30, !dbg !147

30:                                               ; preds = %mem.cont40, %mem.cont
  tail call void @llvm.nvvm.barrier0(), !dbg !148
  %31 = add nsw i32 %19, %16, !dbg !149
  %32 = icmp slt i32 %31, %2, !dbg !150
  br i1 %32, label %33, label %43, !dbg !150

33:                                               ; preds = %30
  %34 = zext nneg i32 %16 to i64, !dbg !151
  %35 = getelementptr inbounds nuw [256 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData to ptr), i64 0, i64 %34, !dbg !151
  %cusan_lowerV41 = ptrtoint ptr %35 to i64, !dbg !151
  %36 = add i64 %cusan_lowerV41, 1, !dbg !151
  %cusan_isInvalidRight42 = icmp ugt i64 %36, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData to ptr) to i64), i64 256), !dbg !151
  %cusan_accessOff43 = sub i64 %cusan_lowerV41, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData to ptr) to i64), !dbg !151
  %cusan_isInvalidLeft44 = icmp slt i64 %cusan_accessOff43, 0, !dbg !151
  %cusan_isInvalid45 = or i1 %cusan_isInvalidRight42, %cusan_isInvalidLeft44, !dbg !151
  br i1 %cusan_isInvalid45, label %cusan_warn46, label %mem.cont47, !dbg !151, !prof !15

mem.cont47:                                       ; preds = %cusan_warn46, %33
  %37 = load i8, ptr %35, align 1, !dbg !151, !tbaa !78
  %38 = uitofp i8 %37 to float, !dbg !152
  %39 = fdiv contract float %38, 2.550000e+02, !dbg !153
  %40 = fadd contract float %39, -5.000000e-01, !dbg !155
  %41 = sext i32 %31 to i64, !dbg !156
  %42 = getelementptr inbounds float, ptr %0, i64 %41, !dbg !156
  %cusan_origPtrInt3 = ptrtoint ptr %0 to i64, !dbg !157
  %cusan_gepPtrInt4 = ptrtoint ptr %42 to i64, !dbg !157
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48, !dbg !157
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1, !dbg !157
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8, !dbg !157
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41, !dbg !157
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8, !dbg !157
  %cusan_tag10 = and i64 %cusan_tagPart9, 63, !dbg !157
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3, !dbg !157
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4, !dbg !157
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11, !dbg !157
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0, !dbg !157
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64, !dbg !157
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63, !dbg !157
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16, !dbg !157
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr, !dbg !157
  %cusan_ptrInt48 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !157
  %cusan_isInvalidPtr49 = icmp uge i64 %cusan_ptrInt48, -9223372036854775808, !dbg !157
  %cusan_rawPtrInt50 = and i64 %cusan_ptrInt48, -1152640029630136321, !dbg !157
  %cusan_rawPtr51 = inttoptr i64 %cusan_rawPtrInt50 to ptr, !dbg !157
  %cusan_isLocalShifted52 = lshr i64 %cusan_ptrInt48, 48, !dbg !157
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !157
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !157
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !157
  %cusan_ptrEpoch56 = lshr i64 %cusan_ptrInt48, 54, !dbg !157
  %cusan_ptrEpochCast57 = trunc i64 %cusan_ptrEpoch56 to i8, !dbg !157
  %cusan_isEpochInvalid58 = icmp ugt i8 %cusan_ptrEpochCast57, %cusan_epochRem, !dbg !157
  %cusan_isLocali159 = trunc i64 %cusan_isLocal53 to i1, !dbg !157
  %cusan_isEpochInvalidOrPtr60 = and i1 %cusan_isEpochInvalid58, %cusan_isLocali159, !dbg !157
  %cusan_tagPart61 = lshr i64 %cusan_ptrInt48, %cusan_dynOff55, !dbg !157
  %cusan_tag62 = and i64 %cusan_tagPart61, 63, !dbg !157
  %cusan_alignMask63 = shl i64 8, %cusan_tag62, !dbg !157
  %cusan_alignMask64 = sub i64 %cusan_alignMask63, 1, !dbg !157
  %cusan_alignMask65 = xor i64 %cusan_alignMask64, -1, !dbg !157
  %cusan_alignedPtrInt66 = and i64 %cusan_rawPtrInt50, %cusan_alignMask65, !dbg !157
  %cusan_alignedPtr67 = inttoptr i64 %cusan_alignedPtrInt66 to ptr, !dbg !157
  %cusan_exactSize68 = load i64, ptr %cusan_alignedPtr67, align 8, !dbg !157
  %cusan_bound69 = add i64 %cusan_rawPtrInt50, 4, !dbg !157
  %cusan_sizeBound70 = add i64 %cusan_alignedPtrInt66, %cusan_exactSize68, !dbg !157
  %cusan_isInvalid71 = icmp ugt i64 %cusan_bound69, %cusan_sizeBound70, !dbg !157
  %cusan_accessOff72 = sub i64 %cusan_rawPtrInt50, %cusan_alignedPtrInt66, !dbg !157
  %cusan_isInvalidLeft73 = icmp slt i64 %cusan_accessOff72, 8, !dbg !157
  %cusan_isInvalid74 = or i1 %cusan_isInvalid71, %cusan_isInvalidLeft73, !dbg !157
  %cusan_isInvalidFinal75 = or i1 %cusan_isInvalid74, %cusan_isInvalidPtr49, !dbg !157
  %cusan_isInvalidOrEpoch76 = or i1 %cusan_isInvalidFinal75, %cusan_isEpochInvalidOrPtr60, !dbg !157
  br i1 %cusan_isInvalidOrEpoch76, label %cusan_warn77, label %mem.cont78, !dbg !157, !prof !15

mem.cont78:                                       ; preds = %cusan_warn77, %mem.cont47
  store float %40, ptr %cusan_rawPtr51, align 4, !dbg !157, !tbaa !19, !cusan_instrumented !13
  br label %43, !dbg !158

43:                                               ; preds = %mem.cont78, %30
  ret void, !dbg !159

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !137, !cusan_instrumented !13
  br label %mem.cont, !dbg !137

cusan_warn32:                                     ; preds = %21
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !145, !cusan_instrumented !13
  br label %mem.cont33, !dbg !145

cusan_warn39:                                     ; preds = %mem.cont33
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !146, !cusan_instrumented !13
  br label %mem.cont40, !dbg !146

cusan_warn46:                                     ; preds = %33
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !151, !cusan_instrumented !13
  br label %mem.cont47, !dbg !151

cusan_warn77:                                     ; preds = %mem.cont47
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !157, !cusan_instrumented !13
  br label %mem.cont78, !dbg !157
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z20c_CopySrcToComponentIiEvPT_Phi(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #1 comdat !dbg !160 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !161
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !161
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !161
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !161
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !161
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !161
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !161
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !161
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !161
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !161
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !161
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !161
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !161
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !161
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !161
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !161
  %6 = add i32 %5, %4, !dbg !161
  %7 = add i32 %cusan_tid_x, %6, !dbg !161
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !161
  %9 = mul i32 %cusan_blk_z, %8, !dbg !161
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !161
  %11 = add i32 %10, %9, !dbg !161
  %12 = add i32 %cusan_blk_x, %11, !dbg !161
  %13 = mul i32 %12, %blockSize, !dbg !161
  %14 = add i32 %7, %13, !dbg !161
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !161
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !161
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !161
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !161
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !161
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !161
  %15 = add i64 %cusan_lowerV, 1, !dbg !161
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !161
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !161
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !161
  %cusan_isInvalid19 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !161
  br i1 %cusan_isInvalid19, label %cusan_warn, label %mem.cont, !dbg !161, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !161
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !161
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !161
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !161
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !163
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !165
  %19 = mul i32 %17, %18, !dbg !167
  %20 = icmp samesign ult i32 %16, 64, !dbg !168
  br i1 %20, label %21, label %30, !dbg !168

21:                                               ; preds = %mem.cont
  %22 = zext nneg i32 %16 to i64
  %23 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData to ptr), i64 %22
  %24 = ashr i32 %19, 2
  %25 = add nsw i32 %24, %16
  %26 = sext i32 %25 to i64
  %27 = getelementptr inbounds float, ptr %1, i64 %26
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !169
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !169
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !169
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !169
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !169
  %cusan_dynOff2 = add i64 %cusan_dynOff, 41, !dbg !169
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff2, !dbg !169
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
  %cusan_isLocalShifted20 = lshr i64 %cusan_ptrInt, 48, !dbg !169
  %cusan_isLocal21 = and i64 %cusan_isLocalShifted20, 1, !dbg !169
  %cusan_dynOff22 = mul i64 %cusan_isLocal21, 8, !dbg !169
  %cusan_dynOff23 = add i64 %cusan_dynOff22, 41, !dbg !169
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !169
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !169
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !169
  %cusan_isLocali1 = trunc i64 %cusan_isLocal21 to i1, !dbg !169
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !169
  %cusan_tagPart24 = lshr i64 %cusan_ptrInt, %cusan_dynOff23, !dbg !169
  %cusan_tag25 = and i64 %cusan_tagPart24, 63, !dbg !169
  %cusan_alignMask = shl i64 8, %cusan_tag25, !dbg !169
  %cusan_alignMask26 = sub i64 %cusan_alignMask, 1, !dbg !169
  %cusan_alignMask27 = xor i64 %cusan_alignMask26, -1, !dbg !169
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask27, !dbg !169
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !169
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !169
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !169
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !169
  %cusan_isInvalid28 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !169
  %cusan_accessOff29 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !169
  %cusan_isInvalidLeft30 = icmp slt i64 %cusan_accessOff29, 8, !dbg !169
  %cusan_isInvalid31 = or i1 %cusan_isInvalid28, %cusan_isInvalidLeft30, !dbg !169
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid31, %cusan_isInvalidPtr, !dbg !169
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !169
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn32, label %mem.cont33, !dbg !169, !prof !15

mem.cont33:                                       ; preds = %cusan_warn32, %21
  %28 = load float, ptr %cusan_rawPtr, align 4, !dbg !169, !tbaa !19, !cusan_instrumented !13
  %cusan_lowerV34 = ptrtoint ptr %23 to i64, !dbg !170
  %29 = add i64 %cusan_lowerV34, 4, !dbg !170
  %cusan_isInvalidRight35 = icmp ugt i64 %29, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData to ptr) to i64), i64 256), !dbg !170
  %cusan_accessOff36 = sub i64 %cusan_lowerV34, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData to ptr) to i64), !dbg !170
  %cusan_isInvalidLeft37 = icmp slt i64 %cusan_accessOff36, 0, !dbg !170
  %cusan_isInvalid38 = or i1 %cusan_isInvalidRight35, %cusan_isInvalidLeft37, !dbg !170
  br i1 %cusan_isInvalid38, label %cusan_warn39, label %mem.cont40, !dbg !170, !prof !15

mem.cont40:                                       ; preds = %cusan_warn39, %mem.cont33
  store float %28, ptr %23, align 4, !dbg !170, !tbaa !19
  br label %30, !dbg !171

30:                                               ; preds = %mem.cont40, %mem.cont
  tail call void @llvm.nvvm.barrier0(), !dbg !172
  %31 = add nsw i32 %19, %16, !dbg !173
  %32 = icmp slt i32 %31, %2, !dbg !174
  br i1 %32, label %33, label %42, !dbg !174

33:                                               ; preds = %30
  %34 = sext i32 %31 to i64
  %35 = getelementptr inbounds i32, ptr %0, i64 %34
  %cusan_origPtrInt3 = ptrtoint ptr %0 to i64
  %cusan_gepPtrInt4 = ptrtoint ptr %35 to i64
  %cusan_isLocalShifted5 = lshr i64 %cusan_origPtrInt3, 48
  %cusan_isLocal6 = and i64 %cusan_isLocalShifted5, 1
  %cusan_dynOff7 = mul i64 %cusan_isLocal6, 8
  %cusan_dynOff8 = add i64 %cusan_dynOff7, 41
  %cusan_tagPart9 = lshr i64 %cusan_origPtrInt3, %cusan_dynOff8
  %cusan_tag10 = and i64 %cusan_tagPart9, 63
  %cusan_shiftBaseSize11 = add i64 %cusan_tag10, 3
  %cusan_leastBits12 = xor i64 %cusan_origPtrInt3, %cusan_gepPtrInt4
  %cusan_isInvalid13 = lshr i64 %cusan_leastBits12, %cusan_shiftBaseSize11
  %cusan_isInvalidCmp14 = icmp ugt i64 %cusan_isInvalid13, 0
  %cusan_isInvalidZExt15 = zext i1 %cusan_isInvalidCmp14 to i64
  %cusan_isInvalidShifted16 = shl i64 %cusan_isInvalidZExt15, 63
  %cusan_newGEPInt17 = or i64 %cusan_gepPtrInt4, %cusan_isInvalidShifted16
  %cusan_newGEP18 = inttoptr i64 %cusan_newGEPInt17 to ptr
  %36 = zext nneg i32 %16 to i64
  %37 = getelementptr inbounds nuw [256 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData to ptr), i64 0, i64 %36
  %cusan_lowerV41 = ptrtoint ptr %37 to i64, !dbg !175
  %38 = add i64 %cusan_lowerV41, 1, !dbg !175
  %cusan_isInvalidRight42 = icmp ugt i64 %38, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData to ptr) to i64), i64 256), !dbg !175
  %cusan_accessOff43 = sub i64 %cusan_lowerV41, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData to ptr) to i64), !dbg !175
  %cusan_isInvalidLeft44 = icmp slt i64 %cusan_accessOff43, 0, !dbg !175
  %cusan_isInvalid45 = or i1 %cusan_isInvalidRight42, %cusan_isInvalidLeft44, !dbg !175
  br i1 %cusan_isInvalid45, label %cusan_warn46, label %mem.cont47, !dbg !175, !prof !15

mem.cont47:                                       ; preds = %cusan_warn46, %33
  %39 = load i8, ptr %37, align 1, !dbg !175, !tbaa !78
  %40 = zext i8 %39 to i32, !dbg !176
  %41 = add nsw i32 %40, -128, !dbg !177
  %cusan_ptrInt48 = ptrtoint ptr %cusan_newGEP18 to i64, !dbg !179
  %cusan_isInvalidPtr49 = icmp uge i64 %cusan_ptrInt48, -9223372036854775808, !dbg !179
  %cusan_rawPtrInt50 = and i64 %cusan_ptrInt48, -1152640029630136321, !dbg !179
  %cusan_rawPtr51 = inttoptr i64 %cusan_rawPtrInt50 to ptr, !dbg !179
  %cusan_isLocalShifted52 = lshr i64 %cusan_ptrInt48, 48, !dbg !179
  %cusan_isLocal53 = and i64 %cusan_isLocalShifted52, 1, !dbg !179
  %cusan_dynOff54 = mul i64 %cusan_isLocal53, 8, !dbg !179
  %cusan_dynOff55 = add i64 %cusan_dynOff54, 41, !dbg !179
  %cusan_ptrEpoch56 = lshr i64 %cusan_ptrInt48, 54, !dbg !179
  %cusan_ptrEpochCast57 = trunc i64 %cusan_ptrEpoch56 to i8, !dbg !179
  %cusan_isEpochInvalid58 = icmp ugt i8 %cusan_ptrEpochCast57, %cusan_epochRem, !dbg !179
  %cusan_isLocali159 = trunc i64 %cusan_isLocal53 to i1, !dbg !179
  %cusan_isEpochInvalidOrPtr60 = and i1 %cusan_isEpochInvalid58, %cusan_isLocali159, !dbg !179
  %cusan_tagPart61 = lshr i64 %cusan_ptrInt48, %cusan_dynOff55, !dbg !179
  %cusan_tag62 = and i64 %cusan_tagPart61, 63, !dbg !179
  %cusan_alignMask63 = shl i64 8, %cusan_tag62, !dbg !179
  %cusan_alignMask64 = sub i64 %cusan_alignMask63, 1, !dbg !179
  %cusan_alignMask65 = xor i64 %cusan_alignMask64, -1, !dbg !179
  %cusan_alignedPtrInt66 = and i64 %cusan_rawPtrInt50, %cusan_alignMask65, !dbg !179
  %cusan_alignedPtr67 = inttoptr i64 %cusan_alignedPtrInt66 to ptr, !dbg !179
  %cusan_exactSize68 = load i64, ptr %cusan_alignedPtr67, align 8, !dbg !179
  %cusan_bound69 = add i64 %cusan_rawPtrInt50, 4, !dbg !179
  %cusan_sizeBound70 = add i64 %cusan_alignedPtrInt66, %cusan_exactSize68, !dbg !179
  %cusan_isInvalid71 = icmp ugt i64 %cusan_bound69, %cusan_sizeBound70, !dbg !179
  %cusan_accessOff72 = sub i64 %cusan_rawPtrInt50, %cusan_alignedPtrInt66, !dbg !179
  %cusan_isInvalidLeft73 = icmp slt i64 %cusan_accessOff72, 8, !dbg !179
  %cusan_isInvalid74 = or i1 %cusan_isInvalid71, %cusan_isInvalidLeft73, !dbg !179
  %cusan_isInvalidFinal75 = or i1 %cusan_isInvalid74, %cusan_isInvalidPtr49, !dbg !179
  %cusan_isInvalidOrEpoch76 = or i1 %cusan_isInvalidFinal75, %cusan_isEpochInvalidOrPtr60, !dbg !179
  br i1 %cusan_isInvalidOrEpoch76, label %cusan_warn77, label %mem.cont78, !dbg !179, !prof !15

mem.cont78:                                       ; preds = %cusan_warn77, %mem.cont47
  store i32 %41, ptr %cusan_rawPtr51, align 4, !dbg !179, !tbaa !36, !cusan_instrumented !13
  br label %42, !dbg !180

42:                                               ; preds = %mem.cont78, %30
  ret void, !dbg !181

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !161, !cusan_instrumented !13
  br label %mem.cont, !dbg !161

cusan_warn32:                                     ; preds = %21
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !169, !cusan_instrumented !13
  br label %mem.cont33, !dbg !169

cusan_warn39:                                     ; preds = %mem.cont33
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !170, !cusan_instrumented !13
  br label %mem.cont40, !dbg !170

cusan_warn46:                                     ; preds = %33
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !175, !cusan_instrumented !13
  br label %mem.cont47, !dbg !175

cusan_warn77:                                     ; preds = %mem.cont47
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !179, !cusan_instrumented !13
  br label %mem.cont78, !dbg !179
}

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #4 {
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
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #5

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { convergent nocallback nounwind }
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
!7 = !DIFile(filename: "components.cu", directory: "/home/john/nvidia/rodinia/cuda/dwt2d")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "storeComponents", scope: !7, file: !7, line: 40, type: !12, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 42, column: 18, scope: !11)
!15 = !{!"branch_weights", i32 0, i32 1}
!16 = !DILocation(line: 42, column: 27, scope: !11)
!17 = !DILocation(line: 42, column: 5, scope: !11)
!18 = !DILocation(line: 42, column: 14, scope: !11)
!19 = !{!20, !20, i64 0}
!20 = !{!"float", !21, i64 0}
!21 = !{!"omnipotent char", !22, i64 0}
!22 = !{!"Simple C++ TBAA"}
!23 = !DILocation(line: 43, column: 18, scope: !11)
!24 = !DILocation(line: 43, column: 27, scope: !11)
!25 = !DILocation(line: 43, column: 5, scope: !11)
!26 = !DILocation(line: 43, column: 14, scope: !11)
!27 = !DILocation(line: 44, column: 18, scope: !11)
!28 = !DILocation(line: 44, column: 27, scope: !11)
!29 = !DILocation(line: 44, column: 5, scope: !11)
!30 = !DILocation(line: 44, column: 14, scope: !11)
!31 = !DILocation(line: 45, column: 1, scope: !11)
!32 = distinct !DISubprogram(name: "storeComponents", scope: !7, file: !7, line: 48, type: !12, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!33 = !DILocation(line: 50, column: 18, scope: !32)
!34 = !DILocation(line: 50, column: 5, scope: !32)
!35 = !DILocation(line: 50, column: 14, scope: !32)
!36 = !{!37, !37, i64 0}
!37 = !{!"int", !21, i64 0}
!38 = !DILocation(line: 51, column: 18, scope: !32)
!39 = !DILocation(line: 51, column: 5, scope: !32)
!40 = !DILocation(line: 51, column: 14, scope: !32)
!41 = !DILocation(line: 52, column: 18, scope: !32)
!42 = !DILocation(line: 52, column: 5, scope: !32)
!43 = !DILocation(line: 52, column: 14, scope: !32)
!44 = !DILocation(line: 53, column: 1, scope: !32)
!45 = distinct !DISubprogram(name: "storeComponent", scope: !7, file: !7, line: 56, type: !12, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!46 = !DILocation(line: 58, column: 18, scope: !45)
!47 = !DILocation(line: 58, column: 27, scope: !45)
!48 = !DILocation(line: 58, column: 5, scope: !45)
!49 = !DILocation(line: 58, column: 14, scope: !45)
!50 = !DILocation(line: 59, column: 1, scope: !45)
!51 = distinct !DISubprogram(name: "storeComponent", scope: !7, file: !7, line: 62, type: !12, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!52 = !DILocation(line: 64, column: 18, scope: !51)
!53 = !DILocation(line: 64, column: 5, scope: !51)
!54 = !DILocation(line: 64, column: 14, scope: !51)
!55 = !DILocation(line: 65, column: 1, scope: !51)
!56 = distinct !DISubprogram(name: "c_CopySrcToComponents<float>", scope: !7, file: !7, line: 69, type: !12, scopeLine: 72, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!57 = !DILocation(line: 53, column: 3, scope: !58, inlinedAt: !60)
!58 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !59, file: !59, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!59 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!60 = distinct !DILocation(line: 73, column: 14, scope: !56)
!61 = !DILocation(line: 79, column: 3, scope: !62, inlinedAt: !63)
!62 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !59, file: !59, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!63 = distinct !DILocation(line: 74, column: 14, scope: !56)
!64 = !DILocation(line: 66, column: 3, scope: !65, inlinedAt: !66)
!65 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !59, file: !59, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!66 = distinct !DILocation(line: 74, column: 25, scope: !56)
!67 = !DILocation(line: 74, column: 24, scope: !56)
!68 = !DILocation(line: 81, column: 16, scope: !56)
!69 = !DILocation(line: 84, column: 16, scope: !56)
!70 = !DILocation(line: 84, column: 14, scope: !56)
!71 = !DILocation(line: 85, column: 5, scope: !56)
!72 = !DILocation(line: 86, column: 5, scope: !56)
!73 = !DILocation(line: 95, column: 35, scope: !56)
!74 = !DILocation(line: 96, column: 30, scope: !56)
!75 = !DILocation(line: 90, column: 19, scope: !56)
!76 = !DILocation(line: 93, column: 25, scope: !56)
!77 = !DILocation(line: 93, column: 13, scope: !56)
!78 = !{!21, !21, i64 0}
!79 = !DILocation(line: 93, column: 12, scope: !56)
!80 = !DILocation(line: 92, column: 25, scope: !56)
!81 = !DILocation(line: 92, column: 13, scope: !56)
!82 = !DILocation(line: 92, column: 12, scope: !56)
!83 = !DILocation(line: 91, column: 13, scope: !56)
!84 = !DILocation(line: 91, column: 12, scope: !56)
!85 = !DILocation(line: 42, column: 18, scope: !11, inlinedAt: !86)
!86 = distinct !DILocation(line: 97, column: 9, scope: !56)
!87 = !DILocation(line: 42, column: 27, scope: !11, inlinedAt: !86)
!88 = !DILocation(line: 42, column: 5, scope: !11, inlinedAt: !86)
!89 = !DILocation(line: 42, column: 14, scope: !11, inlinedAt: !86)
!90 = !DILocation(line: 43, column: 18, scope: !11, inlinedAt: !86)
!91 = !DILocation(line: 43, column: 27, scope: !11, inlinedAt: !86)
!92 = !DILocation(line: 43, column: 5, scope: !11, inlinedAt: !86)
!93 = !DILocation(line: 43, column: 14, scope: !11, inlinedAt: !86)
!94 = !DILocation(line: 44, column: 18, scope: !11, inlinedAt: !86)
!95 = !DILocation(line: 44, column: 27, scope: !11, inlinedAt: !86)
!96 = !DILocation(line: 44, column: 5, scope: !11, inlinedAt: !86)
!97 = !DILocation(line: 44, column: 14, scope: !11, inlinedAt: !86)
!98 = !DILocation(line: 98, column: 5, scope: !56)
!99 = !DILocation(line: 99, column: 1, scope: !56)
!100 = distinct !DISubprogram(name: "c_CopySrcToComponents<int>", scope: !7, file: !7, line: 69, type: !12, scopeLine: 72, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!101 = !DILocation(line: 53, column: 3, scope: !58, inlinedAt: !102)
!102 = distinct !DILocation(line: 73, column: 14, scope: !100)
!103 = !DILocation(line: 79, column: 3, scope: !62, inlinedAt: !104)
!104 = distinct !DILocation(line: 74, column: 14, scope: !100)
!105 = !DILocation(line: 66, column: 3, scope: !65, inlinedAt: !106)
!106 = distinct !DILocation(line: 74, column: 25, scope: !100)
!107 = !DILocation(line: 74, column: 24, scope: !100)
!108 = !DILocation(line: 81, column: 16, scope: !100)
!109 = !DILocation(line: 84, column: 16, scope: !100)
!110 = !DILocation(line: 84, column: 14, scope: !100)
!111 = !DILocation(line: 85, column: 5, scope: !100)
!112 = !DILocation(line: 86, column: 5, scope: !100)
!113 = !DILocation(line: 95, column: 35, scope: !100)
!114 = !DILocation(line: 96, column: 30, scope: !100)
!115 = !DILocation(line: 90, column: 19, scope: !100)
!116 = !DILocation(line: 93, column: 25, scope: !100)
!117 = !DILocation(line: 93, column: 13, scope: !100)
!118 = !DILocation(line: 93, column: 12, scope: !100)
!119 = !DILocation(line: 92, column: 25, scope: !100)
!120 = !DILocation(line: 92, column: 13, scope: !100)
!121 = !DILocation(line: 92, column: 12, scope: !100)
!122 = !DILocation(line: 91, column: 13, scope: !100)
!123 = !DILocation(line: 91, column: 12, scope: !100)
!124 = !DILocation(line: 50, column: 18, scope: !32, inlinedAt: !125)
!125 = distinct !DILocation(line: 97, column: 9, scope: !100)
!126 = !DILocation(line: 50, column: 5, scope: !32, inlinedAt: !125)
!127 = !DILocation(line: 50, column: 14, scope: !32, inlinedAt: !125)
!128 = !DILocation(line: 51, column: 18, scope: !32, inlinedAt: !125)
!129 = !DILocation(line: 51, column: 5, scope: !32, inlinedAt: !125)
!130 = !DILocation(line: 51, column: 14, scope: !32, inlinedAt: !125)
!131 = !DILocation(line: 52, column: 18, scope: !32, inlinedAt: !125)
!132 = !DILocation(line: 52, column: 5, scope: !32, inlinedAt: !125)
!133 = !DILocation(line: 52, column: 14, scope: !32, inlinedAt: !125)
!134 = !DILocation(line: 98, column: 5, scope: !100)
!135 = !DILocation(line: 99, column: 1, scope: !100)
!136 = distinct !DISubprogram(name: "c_CopySrcToComponent<float>", scope: !7, file: !7, line: 103, type: !12, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!137 = !DILocation(line: 53, column: 3, scope: !58, inlinedAt: !138)
!138 = distinct !DILocation(line: 105, column: 14, scope: !136)
!139 = !DILocation(line: 79, column: 3, scope: !62, inlinedAt: !140)
!140 = distinct !DILocation(line: 106, column: 14, scope: !136)
!141 = !DILocation(line: 66, column: 3, scope: !65, inlinedAt: !142)
!142 = distinct !DILocation(line: 106, column: 25, scope: !136)
!143 = !DILocation(line: 106, column: 24, scope: !136)
!144 = !DILocation(line: 113, column: 16, scope: !136)
!145 = !DILocation(line: 116, column: 16, scope: !136)
!146 = !DILocation(line: 116, column: 14, scope: !136)
!147 = !DILocation(line: 117, column: 5, scope: !136)
!148 = !DILocation(line: 118, column: 5, scope: !136)
!149 = !DILocation(line: 124, column: 35, scope: !136)
!150 = !DILocation(line: 125, column: 30, scope: !136)
!151 = !DILocation(line: 122, column: 13, scope: !136)
!152 = !DILocation(line: 122, column: 12, scope: !136)
!153 = !DILocation(line: 58, column: 18, scope: !45, inlinedAt: !154)
!154 = distinct !DILocation(line: 126, column: 9, scope: !136)
!155 = !DILocation(line: 58, column: 27, scope: !45, inlinedAt: !154)
!156 = !DILocation(line: 58, column: 5, scope: !45, inlinedAt: !154)
!157 = !DILocation(line: 58, column: 14, scope: !45, inlinedAt: !154)
!158 = !DILocation(line: 127, column: 5, scope: !136)
!159 = !DILocation(line: 128, column: 1, scope: !136)
!160 = distinct !DISubprogram(name: "c_CopySrcToComponent<int>", scope: !7, file: !7, line: 103, type: !12, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!161 = !DILocation(line: 53, column: 3, scope: !58, inlinedAt: !162)
!162 = distinct !DILocation(line: 105, column: 14, scope: !160)
!163 = !DILocation(line: 79, column: 3, scope: !62, inlinedAt: !164)
!164 = distinct !DILocation(line: 106, column: 14, scope: !160)
!165 = !DILocation(line: 66, column: 3, scope: !65, inlinedAt: !166)
!166 = distinct !DILocation(line: 106, column: 25, scope: !160)
!167 = !DILocation(line: 106, column: 24, scope: !160)
!168 = !DILocation(line: 113, column: 16, scope: !160)
!169 = !DILocation(line: 116, column: 16, scope: !160)
!170 = !DILocation(line: 116, column: 14, scope: !160)
!171 = !DILocation(line: 117, column: 5, scope: !160)
!172 = !DILocation(line: 118, column: 5, scope: !160)
!173 = !DILocation(line: 124, column: 35, scope: !160)
!174 = !DILocation(line: 125, column: 30, scope: !160)
!175 = !DILocation(line: 122, column: 13, scope: !160)
!176 = !DILocation(line: 122, column: 12, scope: !160)
!177 = !DILocation(line: 64, column: 18, scope: !51, inlinedAt: !178)
!178 = distinct !DILocation(line: 126, column: 9, scope: !160)
!179 = !DILocation(line: 64, column: 14, scope: !51, inlinedAt: !178)
!180 = !DILocation(line: 127, column: 5, scope: !160)
!181 = !DILocation(line: 128, column: 1, scope: !160)
