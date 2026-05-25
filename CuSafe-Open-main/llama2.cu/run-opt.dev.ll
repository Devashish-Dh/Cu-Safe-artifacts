; ModuleID = 'run.dev.ll'
source_filename = "run.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%"struct.cub::CUB_200700___CUDA_ARCH_LIST___NS::BlockReduce<float, 1024>::TempStorage" = type { %"struct.cub::CUB_200700___CUDA_ARCH_LIST___NS::Uninitialized" }
%"struct.cub::CUB_200700___CUDA_ARCH_LIST___NS::Uninitialized" = type { [41 x i32] }

$_ZN3cub32CUB_200700___CUDA_ARCH_LIST___NS11EmptyKernelIvEEvv = comdat any

@_ZZ14rmsnorm_kernelPfS_S_iiE4temp = internal unnamed_addr addrspace(3) global %"struct.cub::CUB_200700___CUDA_ARCH_LIST___NS::BlockReduce<float, 1024>::TempStorage" undef, align 4
@_ZZ14rmsnorm_kernelPfS_S_iiE9shared_ss = internal unnamed_addr addrspace(3) global float undef, align 4
@_ZZ11softmax_gpuPfiE4temp = internal unnamed_addr addrspace(3) global %"struct.cub::CUB_200700___CUDA_ARCH_LIST___NS::BlockReduce<float, 1024>::TempStorage" undef, align 4
@_ZZ11softmax_gpuPfiE10shared_val = internal unnamed_addr addrspace(3) global float undef, align 4
@__cudart_i2opi_f = internal unnamed_addr addrspace(1) constant [6 x i32] [i32 1011060801, i32 -614296167, i32 -181084736, i32 -64530479, i32 1313084713, i32 -1560706194], align 4
@cusan_dummy = local_unnamed_addr global i8 0
@cusan_fmt = private unnamed_addr constant [113 x i8] c"CuSan EXACT:base 0x%lx size 0x%lx alignedBase 0x%lx exactSize 0x%lx invalidPtr 0x%lx epoch 0x%lx sizeVio 0x%lx \0A\00", align 1
@cusan_fmt1 = private unnamed_addr constant [22 x i8] c"CuSan DUMMY warning!\0A\00", align 1
@epoch_array = weak global [524288 x i8] zeroinitializer

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z14rmsnorm_kernelPfS_S_ii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !11 {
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
  %cusan_isInvalid196 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !14
  br i1 %cusan_isInvalid196, label %cusan_warn, label %mem.cont, !dbg !14, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !14
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !14
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !14
  %18 = icmp sgt i32 %4, 0, !dbg !14
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  br i1 %18, label %20, label %42, !dbg !16

20:                                               ; preds = %mem.cont
  %21 = and i32 %4, 1, !dbg !16
  %22 = icmp eq i32 %4, 1, !dbg !16
  br i1 %22, label %28, label %23, !dbg !16

23:                                               ; preds = %20
  %24 = and i32 %4, 2147483646, !dbg !16
  %invariant.op = or i32 %19, 1024, !dbg !16
  br label %123, !dbg !16

25:                                               ; preds = %144
  %.lcssa18 = phi float [ %145, %144 ], !dbg !17
  %26 = shl i32 %4, 10, !dbg !18
  %27 = and i32 %26, -2048, !dbg !18
  br label %28, !dbg !19

28:                                               ; preds = %25, %20
  %29 = phi float [ poison, %20 ], [ %.lcssa18, %25 ]
  %30 = phi float [ 0.000000e+00, %20 ], [ %.lcssa18, %25 ]
  %31 = phi i32 [ 0, %20 ], [ %27, %25 ]
  %32 = icmp eq i32 %21, 0, !dbg !19
  br i1 %32, label %42, label %33, !dbg !19

33:                                               ; preds = %28
  %34 = or disjoint i32 %31, %19, !dbg !20
  %35 = icmp slt i32 %34, %3, !dbg !19
  br i1 %35, label %36, label %42, !dbg !19

36:                                               ; preds = %33
  %37 = zext nneg i32 %34 to i64
  %38 = getelementptr inbounds nuw float, ptr %1, i64 %37
  %cusan_origPtrInt = ptrtoint ptr %1 to i64, !dbg !21
  %cusan_gepPtrInt = ptrtoint ptr %38 to i64, !dbg !21
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !21
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !21
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !21
  %cusan_dynOff19 = add i64 %cusan_dynOff, 41, !dbg !21
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff19, !dbg !21
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !21
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !21
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !21
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !21
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !21
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !21
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !21
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !21
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !21
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !21
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !21
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !21
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !21
  %cusan_isLocalShifted197 = lshr i64 %cusan_ptrInt, 48, !dbg !21
  %cusan_isLocal198 = and i64 %cusan_isLocalShifted197, 1, !dbg !21
  %cusan_dynOff199 = mul i64 %cusan_isLocal198, 8, !dbg !21
  %cusan_dynOff200 = add i64 %cusan_dynOff199, 41, !dbg !21
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !21
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !21
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !21
  %cusan_isLocali1 = trunc i64 %cusan_isLocal198 to i1, !dbg !21
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !21
  %cusan_tagPart201 = lshr i64 %cusan_ptrInt, %cusan_dynOff200, !dbg !21
  %cusan_tag202 = and i64 %cusan_tagPart201, 63, !dbg !21
  %cusan_alignMask = shl i64 8, %cusan_tag202, !dbg !21
  %cusan_alignMask203 = sub i64 %cusan_alignMask, 1, !dbg !21
  %cusan_alignMask204 = xor i64 %cusan_alignMask203, -1, !dbg !21
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask204, !dbg !21
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !21
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !21
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !21
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !21
  %cusan_isInvalid205 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !21
  %cusan_accessOff206 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !21
  %cusan_isInvalidLeft207 = icmp slt i64 %cusan_accessOff206, 8, !dbg !21
  %cusan_isInvalid208 = or i1 %cusan_isInvalid205, %cusan_isInvalidLeft207, !dbg !21
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid208, %cusan_isInvalidPtr, !dbg !21
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !21
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn209, label %mem.cont210, !dbg !21, !prof !15

mem.cont210:                                      ; preds = %cusan_warn209, %36
  %39 = load float, ptr %cusan_rawPtr, align 4, !dbg !21, !tbaa !22, !cusan_instrumented !13
  %40 = fmul contract float %39, %39, !dbg !26
  %41 = fadd contract float %30, %40, !dbg !27
  br label %42, !dbg !28

42:                                               ; preds = %mem.cont210, %33, %28, %mem.cont
  %43 = phi float [ 0.000000e+00, %mem.cont ], [ %29, %28 ], [ %41, %mem.cont210 ], [ %30, %33 ], !dbg !17
  %44 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #12, !dbg !29, !srcloc !41
  %45 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %43, i32 1, i32 31, float %43, i32 -1) #13, !dbg !42, !srcloc !56
  %46 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %45, i32 2, i32 31, float %45, i32 -1) #13, !dbg !57, !srcloc !56
  %47 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %46, i32 4, i32 31, float %46, i32 -1) #13, !dbg !62, !srcloc !56
  %48 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %47, i32 8, i32 31, float %47, i32 -1) #13, !dbg !67, !srcloc !56
  %49 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %48, i32 16, i32 31, float %48, i32 -1) #13, !dbg !72, !srcloc !56
  %50 = icmp eq i32 %44, 0, !dbg !77
  br i1 %50, label %51, label %56, !dbg !77

51:                                               ; preds = %42
  %52 = lshr i32 %19, 5, !dbg !80
  %53 = zext nneg i32 %52 to i64, !dbg !81
  %54 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 32), i64 %53
  %cusan_lowerV211 = ptrtoint ptr %54 to i64, !dbg !82
  %55 = add i64 %cusan_lowerV211, 4, !dbg !82
  %cusan_isInvalidRight212 = icmp ugt i64 %55, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !82
  %cusan_accessOff213 = sub i64 %cusan_lowerV211, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), !dbg !82
  %cusan_isInvalidLeft214 = icmp slt i64 %cusan_accessOff213, 0, !dbg !82
  %cusan_isInvalid215 = or i1 %cusan_isInvalidRight212, %cusan_isInvalidLeft214, !dbg !82
  br i1 %cusan_isInvalid215, label %cusan_warn216, label %mem.cont217, !dbg !82, !prof !15

mem.cont217:                                      ; preds = %cusan_warn216, %51
  store float %49, ptr %54, align 4, !dbg !82, !tbaa !22
  br label %56, !dbg !86

56:                                               ; preds = %mem.cont217, %42
  tail call void @llvm.nvvm.barrier0(), !dbg !87
  %57 = icmp eq i32 %19, 0, !dbg !90
  br i1 %57, label %58, label %121, !dbg !90

58:                                               ; preds = %56
  %cusan_isInvalidRight218 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 36) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !91
  %cusan_isInvalidLeft219 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 36) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !91
  %cusan_isInvalid220 = or i1 %cusan_isInvalidRight218, %cusan_isInvalidLeft219, !dbg !91
  br i1 %cusan_isInvalid220, label %cusan_warn221, label %mem.cont222, !dbg !91, !prof !15

mem.cont222:                                      ; preds = %cusan_warn221, %58
  %59 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 36), align 4, !dbg !91, !tbaa !22
  %60 = fadd contract float %49, %59, !dbg !94
  %cusan_isInvalidRight223 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 40) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !98
  %cusan_isInvalidLeft224 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 40) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !98
  %cusan_isInvalid225 = or i1 %cusan_isInvalidRight223, %cusan_isInvalidLeft224, !dbg !98
  br i1 %cusan_isInvalid225, label %cusan_warn226, label %mem.cont227, !dbg !98, !prof !15

mem.cont227:                                      ; preds = %cusan_warn226, %mem.cont222
  %61 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 40), align 4, !dbg !98, !tbaa !22
  %62 = fadd contract float %60, %61, !dbg !101
  %cusan_isInvalidRight228 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 44) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !103
  %cusan_isInvalidLeft229 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 44) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !103
  %cusan_isInvalid230 = or i1 %cusan_isInvalidRight228, %cusan_isInvalidLeft229, !dbg !103
  br i1 %cusan_isInvalid230, label %cusan_warn231, label %mem.cont232, !dbg !103, !prof !15

mem.cont232:                                      ; preds = %cusan_warn231, %mem.cont227
  %63 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 44), align 4, !dbg !103, !tbaa !22
  %64 = fadd contract float %62, %63, !dbg !106
  %cusan_isInvalidRight233 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 48) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !108
  %cusan_isInvalidLeft234 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 48) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !108
  %cusan_isInvalid235 = or i1 %cusan_isInvalidRight233, %cusan_isInvalidLeft234, !dbg !108
  br i1 %cusan_isInvalid235, label %cusan_warn236, label %mem.cont237, !dbg !108, !prof !15

mem.cont237:                                      ; preds = %cusan_warn236, %mem.cont232
  %65 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 48), align 4, !dbg !108, !tbaa !22
  %66 = fadd contract float %64, %65, !dbg !111
  %cusan_isInvalidRight238 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 52) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !113
  %cusan_isInvalidLeft239 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 52) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !113
  %cusan_isInvalid240 = or i1 %cusan_isInvalidRight238, %cusan_isInvalidLeft239, !dbg !113
  br i1 %cusan_isInvalid240, label %cusan_warn241, label %mem.cont242, !dbg !113, !prof !15

mem.cont242:                                      ; preds = %cusan_warn241, %mem.cont237
  %67 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 52), align 4, !dbg !113, !tbaa !22
  %68 = fadd contract float %66, %67, !dbg !116
  %cusan_isInvalidRight243 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 56) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !118
  %cusan_isInvalidLeft244 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 56) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !118
  %cusan_isInvalid245 = or i1 %cusan_isInvalidRight243, %cusan_isInvalidLeft244, !dbg !118
  br i1 %cusan_isInvalid245, label %cusan_warn246, label %mem.cont247, !dbg !118, !prof !15

mem.cont247:                                      ; preds = %cusan_warn246, %mem.cont242
  %69 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 56), align 4, !dbg !118, !tbaa !22
  %70 = fadd contract float %68, %69, !dbg !121
  %cusan_isInvalidRight248 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 60) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !123
  %cusan_isInvalidLeft249 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 60) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !123
  %cusan_isInvalid250 = or i1 %cusan_isInvalidRight248, %cusan_isInvalidLeft249, !dbg !123
  br i1 %cusan_isInvalid250, label %cusan_warn251, label %mem.cont252, !dbg !123, !prof !15

mem.cont252:                                      ; preds = %cusan_warn251, %mem.cont247
  %71 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 60), align 4, !dbg !123, !tbaa !22
  %72 = fadd contract float %70, %71, !dbg !126
  %cusan_isInvalidRight253 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 64) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !128
  %cusan_isInvalidLeft254 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 64) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !128
  %cusan_isInvalid255 = or i1 %cusan_isInvalidRight253, %cusan_isInvalidLeft254, !dbg !128
  br i1 %cusan_isInvalid255, label %cusan_warn256, label %mem.cont257, !dbg !128, !prof !15

mem.cont257:                                      ; preds = %cusan_warn256, %mem.cont252
  %73 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 64), align 4, !dbg !128, !tbaa !22
  %74 = fadd contract float %72, %73, !dbg !131
  %cusan_isInvalidRight258 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 68) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !133
  %cusan_isInvalidLeft259 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 68) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !133
  %cusan_isInvalid260 = or i1 %cusan_isInvalidRight258, %cusan_isInvalidLeft259, !dbg !133
  br i1 %cusan_isInvalid260, label %cusan_warn261, label %mem.cont262, !dbg !133, !prof !15

mem.cont262:                                      ; preds = %cusan_warn261, %mem.cont257
  %75 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 68), align 4, !dbg !133, !tbaa !22
  %76 = fadd contract float %74, %75, !dbg !136
  %cusan_isInvalidRight263 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 72) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !138
  %cusan_isInvalidLeft264 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 72) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !138
  %cusan_isInvalid265 = or i1 %cusan_isInvalidRight263, %cusan_isInvalidLeft264, !dbg !138
  br i1 %cusan_isInvalid265, label %cusan_warn266, label %mem.cont267, !dbg !138, !prof !15

mem.cont267:                                      ; preds = %cusan_warn266, %mem.cont262
  %77 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 72), align 4, !dbg !138, !tbaa !22
  %78 = fadd contract float %76, %77, !dbg !141
  %cusan_isInvalidRight268 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 76) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !143
  %cusan_isInvalidLeft269 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 76) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !143
  %cusan_isInvalid270 = or i1 %cusan_isInvalidRight268, %cusan_isInvalidLeft269, !dbg !143
  br i1 %cusan_isInvalid270, label %cusan_warn271, label %mem.cont272, !dbg !143, !prof !15

mem.cont272:                                      ; preds = %cusan_warn271, %mem.cont267
  %79 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 76), align 4, !dbg !143, !tbaa !22
  %80 = fadd contract float %78, %79, !dbg !146
  %cusan_isInvalidRight273 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 80) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !148
  %cusan_isInvalidLeft274 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 80) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !148
  %cusan_isInvalid275 = or i1 %cusan_isInvalidRight273, %cusan_isInvalidLeft274, !dbg !148
  br i1 %cusan_isInvalid275, label %cusan_warn276, label %mem.cont277, !dbg !148, !prof !15

mem.cont277:                                      ; preds = %cusan_warn276, %mem.cont272
  %81 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 80), align 4, !dbg !148, !tbaa !22
  %82 = fadd contract float %80, %81, !dbg !151
  %cusan_isInvalidRight278 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 84) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !153
  %cusan_isInvalidLeft279 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 84) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !153
  %cusan_isInvalid280 = or i1 %cusan_isInvalidRight278, %cusan_isInvalidLeft279, !dbg !153
  br i1 %cusan_isInvalid280, label %cusan_warn281, label %mem.cont282, !dbg !153, !prof !15

mem.cont282:                                      ; preds = %cusan_warn281, %mem.cont277
  %83 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 84), align 4, !dbg !153, !tbaa !22
  %84 = fadd contract float %82, %83, !dbg !156
  %cusan_isInvalidRight283 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 88) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !158
  %cusan_isInvalidLeft284 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 88) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !158
  %cusan_isInvalid285 = or i1 %cusan_isInvalidRight283, %cusan_isInvalidLeft284, !dbg !158
  br i1 %cusan_isInvalid285, label %cusan_warn286, label %mem.cont287, !dbg !158, !prof !15

mem.cont287:                                      ; preds = %cusan_warn286, %mem.cont282
  %85 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 88), align 4, !dbg !158, !tbaa !22
  %86 = fadd contract float %84, %85, !dbg !161
  %cusan_isInvalidRight288 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 92) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !163
  %cusan_isInvalidLeft289 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 92) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !163
  %cusan_isInvalid290 = or i1 %cusan_isInvalidRight288, %cusan_isInvalidLeft289, !dbg !163
  br i1 %cusan_isInvalid290, label %cusan_warn291, label %mem.cont292, !dbg !163, !prof !15

mem.cont292:                                      ; preds = %cusan_warn291, %mem.cont287
  %87 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 92), align 4, !dbg !163, !tbaa !22
  %88 = fadd contract float %86, %87, !dbg !166
  %cusan_isInvalidRight293 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 96) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !168
  %cusan_isInvalidLeft294 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 96) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !168
  %cusan_isInvalid295 = or i1 %cusan_isInvalidRight293, %cusan_isInvalidLeft294, !dbg !168
  br i1 %cusan_isInvalid295, label %cusan_warn296, label %mem.cont297, !dbg !168, !prof !15

mem.cont297:                                      ; preds = %cusan_warn296, %mem.cont292
  %89 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 96), align 4, !dbg !168, !tbaa !22
  %90 = fadd contract float %88, %89, !dbg !171
  %cusan_isInvalidRight298 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 100) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !173
  %cusan_isInvalidLeft299 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 100) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !173
  %cusan_isInvalid300 = or i1 %cusan_isInvalidRight298, %cusan_isInvalidLeft299, !dbg !173
  br i1 %cusan_isInvalid300, label %cusan_warn301, label %mem.cont302, !dbg !173, !prof !15

mem.cont302:                                      ; preds = %cusan_warn301, %mem.cont297
  %91 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 100), align 4, !dbg !173, !tbaa !22
  %92 = fadd contract float %90, %91, !dbg !176
  %cusan_isInvalidRight303 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 104) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !178
  %cusan_isInvalidLeft304 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 104) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !178
  %cusan_isInvalid305 = or i1 %cusan_isInvalidRight303, %cusan_isInvalidLeft304, !dbg !178
  br i1 %cusan_isInvalid305, label %cusan_warn306, label %mem.cont307, !dbg !178, !prof !15

mem.cont307:                                      ; preds = %cusan_warn306, %mem.cont302
  %93 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 104), align 4, !dbg !178, !tbaa !22
  %94 = fadd contract float %92, %93, !dbg !181
  %cusan_isInvalidRight308 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 108) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !183
  %cusan_isInvalidLeft309 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 108) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !183
  %cusan_isInvalid310 = or i1 %cusan_isInvalidRight308, %cusan_isInvalidLeft309, !dbg !183
  br i1 %cusan_isInvalid310, label %cusan_warn311, label %mem.cont312, !dbg !183, !prof !15

mem.cont312:                                      ; preds = %cusan_warn311, %mem.cont307
  %95 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 108), align 4, !dbg !183, !tbaa !22
  %96 = fadd contract float %94, %95, !dbg !186
  %cusan_isInvalidRight313 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 112) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !188
  %cusan_isInvalidLeft314 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 112) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !188
  %cusan_isInvalid315 = or i1 %cusan_isInvalidRight313, %cusan_isInvalidLeft314, !dbg !188
  br i1 %cusan_isInvalid315, label %cusan_warn316, label %mem.cont317, !dbg !188, !prof !15

mem.cont317:                                      ; preds = %cusan_warn316, %mem.cont312
  %97 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 112), align 4, !dbg !188, !tbaa !22
  %98 = fadd contract float %96, %97, !dbg !191
  %cusan_isInvalidRight318 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 116) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !193
  %cusan_isInvalidLeft319 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 116) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !193
  %cusan_isInvalid320 = or i1 %cusan_isInvalidRight318, %cusan_isInvalidLeft319, !dbg !193
  br i1 %cusan_isInvalid320, label %cusan_warn321, label %mem.cont322, !dbg !193, !prof !15

mem.cont322:                                      ; preds = %cusan_warn321, %mem.cont317
  %99 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 116), align 4, !dbg !193, !tbaa !22
  %100 = fadd contract float %98, %99, !dbg !196
  %cusan_isInvalidRight323 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 120) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !198
  %cusan_isInvalidLeft324 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 120) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !198
  %cusan_isInvalid325 = or i1 %cusan_isInvalidRight323, %cusan_isInvalidLeft324, !dbg !198
  br i1 %cusan_isInvalid325, label %cusan_warn326, label %mem.cont327, !dbg !198, !prof !15

mem.cont327:                                      ; preds = %cusan_warn326, %mem.cont322
  %101 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 120), align 4, !dbg !198, !tbaa !22
  %102 = fadd contract float %100, %101, !dbg !201
  %cusan_isInvalidRight328 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 124) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !203
  %cusan_isInvalidLeft329 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 124) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !203
  %cusan_isInvalid330 = or i1 %cusan_isInvalidRight328, %cusan_isInvalidLeft329, !dbg !203
  br i1 %cusan_isInvalid330, label %cusan_warn331, label %mem.cont332, !dbg !203, !prof !15

mem.cont332:                                      ; preds = %cusan_warn331, %mem.cont327
  %103 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 124), align 4, !dbg !203, !tbaa !22
  %104 = fadd contract float %102, %103, !dbg !206
  %cusan_isInvalidRight333 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 128) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !208
  %cusan_isInvalidLeft334 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 128) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !208
  %cusan_isInvalid335 = or i1 %cusan_isInvalidRight333, %cusan_isInvalidLeft334, !dbg !208
  br i1 %cusan_isInvalid335, label %cusan_warn336, label %mem.cont337, !dbg !208, !prof !15

mem.cont337:                                      ; preds = %cusan_warn336, %mem.cont332
  %105 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 128), align 4, !dbg !208, !tbaa !22
  %106 = fadd contract float %104, %105, !dbg !211
  %cusan_isInvalidRight338 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 132) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !213
  %cusan_isInvalidLeft339 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 132) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !213
  %cusan_isInvalid340 = or i1 %cusan_isInvalidRight338, %cusan_isInvalidLeft339, !dbg !213
  br i1 %cusan_isInvalid340, label %cusan_warn341, label %mem.cont342, !dbg !213, !prof !15

mem.cont342:                                      ; preds = %cusan_warn341, %mem.cont337
  %107 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 132), align 4, !dbg !213, !tbaa !22
  %108 = fadd contract float %106, %107, !dbg !216
  %cusan_isInvalidRight343 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 136) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !218
  %cusan_isInvalidLeft344 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 136) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !218
  %cusan_isInvalid345 = or i1 %cusan_isInvalidRight343, %cusan_isInvalidLeft344, !dbg !218
  br i1 %cusan_isInvalid345, label %cusan_warn346, label %mem.cont347, !dbg !218, !prof !15

mem.cont347:                                      ; preds = %cusan_warn346, %mem.cont342
  %109 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 136), align 4, !dbg !218, !tbaa !22
  %110 = fadd contract float %108, %109, !dbg !221
  %cusan_isInvalidRight348 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 140) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !223
  %cusan_isInvalidLeft349 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 140) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !223
  %cusan_isInvalid350 = or i1 %cusan_isInvalidRight348, %cusan_isInvalidLeft349, !dbg !223
  br i1 %cusan_isInvalid350, label %cusan_warn351, label %mem.cont352, !dbg !223, !prof !15

mem.cont352:                                      ; preds = %cusan_warn351, %mem.cont347
  %111 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 140), align 4, !dbg !223, !tbaa !22
  %112 = fadd contract float %110, %111, !dbg !226
  %cusan_isInvalidRight353 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 144) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !228
  %cusan_isInvalidLeft354 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 144) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !228
  %cusan_isInvalid355 = or i1 %cusan_isInvalidRight353, %cusan_isInvalidLeft354, !dbg !228
  br i1 %cusan_isInvalid355, label %cusan_warn356, label %mem.cont357, !dbg !228, !prof !15

mem.cont357:                                      ; preds = %cusan_warn356, %mem.cont352
  %113 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 144), align 4, !dbg !228, !tbaa !22
  %114 = fadd contract float %112, %113, !dbg !231
  %cusan_isInvalidRight358 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 148) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !233
  %cusan_isInvalidLeft359 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 148) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !233
  %cusan_isInvalid360 = or i1 %cusan_isInvalidRight358, %cusan_isInvalidLeft359, !dbg !233
  br i1 %cusan_isInvalid360, label %cusan_warn361, label %mem.cont362, !dbg !233, !prof !15

mem.cont362:                                      ; preds = %cusan_warn361, %mem.cont357
  %115 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 148), align 4, !dbg !233, !tbaa !22
  %116 = fadd contract float %114, %115, !dbg !236
  %cusan_isInvalidRight363 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 152) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !238
  %cusan_isInvalidLeft364 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 152) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !238
  %cusan_isInvalid365 = or i1 %cusan_isInvalidRight363, %cusan_isInvalidLeft364, !dbg !238
  br i1 %cusan_isInvalid365, label %cusan_warn366, label %mem.cont367, !dbg !238, !prof !15

mem.cont367:                                      ; preds = %cusan_warn366, %mem.cont362
  %117 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 152), align 4, !dbg !238, !tbaa !22
  %118 = fadd contract float %116, %117, !dbg !241
  %cusan_isInvalidRight368 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 156) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64), i64 164), !dbg !243
  %cusan_isInvalidLeft369 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 156) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr) to i64)), 0, !dbg !243
  %cusan_isInvalid370 = or i1 %cusan_isInvalidRight368, %cusan_isInvalidLeft369, !dbg !243
  br i1 %cusan_isInvalid370, label %cusan_warn371, label %mem.cont372, !dbg !243, !prof !15

mem.cont372:                                      ; preds = %cusan_warn371, %mem.cont367
  %119 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 156), align 4, !dbg !243, !tbaa !22
  %120 = fadd contract float %118, %119, !dbg !246
  br label %121, !dbg !248

121:                                              ; preds = %mem.cont372, %56
  %122 = phi float [ %120, %mem.cont372 ], [ %49, %56 ]
  br i1 %57, label %148, label %154, !dbg !249

123:                                              ; preds = %144, %23
  %124 = phi float [ 0.000000e+00, %23 ], [ %145, %144 ]
  %125 = phi i32 [ 0, %23 ], [ %146, %144 ]
  %126 = shl nsw i32 %125, 10, !dbg !18
  %127 = or disjoint i32 %126, %19, !dbg !20
  %128 = icmp slt i32 %127, %3, !dbg !19
  br i1 %128, label %129, label %135, !dbg !19

129:                                              ; preds = %123
  %130 = zext nneg i32 %127 to i64
  %131 = getelementptr inbounds nuw float, ptr %1, i64 %130
  %cusan_origPtrInt20 = ptrtoint ptr %1 to i64, !dbg !21
  %cusan_gepPtrInt21 = ptrtoint ptr %131 to i64, !dbg !21
  %cusan_isLocalShifted22 = lshr i64 %cusan_origPtrInt20, 48, !dbg !21
  %cusan_isLocal23 = and i64 %cusan_isLocalShifted22, 1, !dbg !21
  %cusan_dynOff24 = mul i64 %cusan_isLocal23, 8, !dbg !21
  %cusan_dynOff25 = add i64 %cusan_dynOff24, 41, !dbg !21
  %cusan_tagPart26 = lshr i64 %cusan_origPtrInt20, %cusan_dynOff25, !dbg !21
  %cusan_tag27 = and i64 %cusan_tagPart26, 63, !dbg !21
  %cusan_shiftBaseSize28 = add i64 %cusan_tag27, 3, !dbg !21
  %cusan_leastBits29 = xor i64 %cusan_origPtrInt20, %cusan_gepPtrInt21, !dbg !21
  %cusan_isInvalid30 = lshr i64 %cusan_leastBits29, %cusan_shiftBaseSize28, !dbg !21
  %cusan_isInvalidCmp31 = icmp ugt i64 %cusan_isInvalid30, 0, !dbg !21
  %cusan_isInvalidZExt32 = zext i1 %cusan_isInvalidCmp31 to i64, !dbg !21
  %cusan_isInvalidShifted33 = shl i64 %cusan_isInvalidZExt32, 63, !dbg !21
  %cusan_newGEPInt34 = or i64 %cusan_gepPtrInt21, %cusan_isInvalidShifted33, !dbg !21
  %cusan_newGEP35 = inttoptr i64 %cusan_newGEPInt34 to ptr, !dbg !21
  %cusan_ptrInt373 = ptrtoint ptr %cusan_newGEP35 to i64, !dbg !21
  %cusan_isInvalidPtr374 = icmp uge i64 %cusan_ptrInt373, -9223372036854775808, !dbg !21
  %cusan_rawPtrInt375 = and i64 %cusan_ptrInt373, -1152640029630136321, !dbg !21
  %cusan_rawPtr376 = inttoptr i64 %cusan_rawPtrInt375 to ptr, !dbg !21
  %cusan_isLocalShifted377 = lshr i64 %cusan_ptrInt373, 48, !dbg !21
  %cusan_isLocal378 = and i64 %cusan_isLocalShifted377, 1, !dbg !21
  %cusan_dynOff379 = mul i64 %cusan_isLocal378, 8, !dbg !21
  %cusan_dynOff380 = add i64 %cusan_dynOff379, 41, !dbg !21
  %cusan_ptrEpoch381 = lshr i64 %cusan_ptrInt373, 54, !dbg !21
  %cusan_ptrEpochCast382 = trunc i64 %cusan_ptrEpoch381 to i8, !dbg !21
  %cusan_isEpochInvalid383 = icmp ugt i8 %cusan_ptrEpochCast382, %cusan_epochRem, !dbg !21
  %cusan_isLocali1384 = trunc i64 %cusan_isLocal378 to i1, !dbg !21
  %cusan_isEpochInvalidOrPtr385 = and i1 %cusan_isEpochInvalid383, %cusan_isLocali1384, !dbg !21
  %cusan_tagPart386 = lshr i64 %cusan_ptrInt373, %cusan_dynOff380, !dbg !21
  %cusan_tag387 = and i64 %cusan_tagPart386, 63, !dbg !21
  %cusan_alignMask388 = shl i64 8, %cusan_tag387, !dbg !21
  %cusan_alignMask389 = sub i64 %cusan_alignMask388, 1, !dbg !21
  %cusan_alignMask390 = xor i64 %cusan_alignMask389, -1, !dbg !21
  %cusan_alignedPtrInt391 = and i64 %cusan_rawPtrInt375, %cusan_alignMask390, !dbg !21
  %cusan_alignedPtr392 = inttoptr i64 %cusan_alignedPtrInt391 to ptr, !dbg !21
  %cusan_exactSize393 = load i64, ptr %cusan_alignedPtr392, align 8, !dbg !21
  %cusan_bound394 = add i64 %cusan_rawPtrInt375, 4, !dbg !21
  %cusan_sizeBound395 = add i64 %cusan_alignedPtrInt391, %cusan_exactSize393, !dbg !21
  %cusan_isInvalid396 = icmp ugt i64 %cusan_bound394, %cusan_sizeBound395, !dbg !21
  %cusan_accessOff397 = sub i64 %cusan_rawPtrInt375, %cusan_alignedPtrInt391, !dbg !21
  %cusan_isInvalidLeft398 = icmp slt i64 %cusan_accessOff397, 8, !dbg !21
  %cusan_isInvalid399 = or i1 %cusan_isInvalid396, %cusan_isInvalidLeft398, !dbg !21
  %cusan_isInvalidFinal400 = or i1 %cusan_isInvalid399, %cusan_isInvalidPtr374, !dbg !21
  %cusan_isInvalidOrEpoch401 = or i1 %cusan_isInvalidFinal400, %cusan_isEpochInvalidOrPtr385, !dbg !21
  br i1 %cusan_isInvalidOrEpoch401, label %cusan_warn402, label %mem.cont403, !dbg !21, !prof !15

mem.cont403:                                      ; preds = %cusan_warn402, %129
  %132 = load float, ptr %cusan_rawPtr376, align 4, !dbg !21, !tbaa !22, !cusan_instrumented !13
  %133 = fmul contract float %132, %132, !dbg !26
  %134 = fadd contract float %124, %133, !dbg !27
  br label %135, !dbg !28

135:                                              ; preds = %mem.cont403, %123
  %136 = phi float [ %134, %mem.cont403 ], [ %124, %123 ], !dbg !17
  %.reass = or i32 %126, %invariant.op
  %137 = icmp slt i32 %.reass, %3, !dbg !19
  br i1 %137, label %138, label %144, !dbg !19

138:                                              ; preds = %135
  %139 = zext nneg i32 %.reass to i64
  %140 = getelementptr inbounds nuw float, ptr %1, i64 %139
  %cusan_origPtrInt36 = ptrtoint ptr %1 to i64, !dbg !21
  %cusan_gepPtrInt37 = ptrtoint ptr %140 to i64, !dbg !21
  %cusan_isLocalShifted38 = lshr i64 %cusan_origPtrInt36, 48, !dbg !21
  %cusan_isLocal39 = and i64 %cusan_isLocalShifted38, 1, !dbg !21
  %cusan_dynOff40 = mul i64 %cusan_isLocal39, 8, !dbg !21
  %cusan_dynOff41 = add i64 %cusan_dynOff40, 41, !dbg !21
  %cusan_tagPart42 = lshr i64 %cusan_origPtrInt36, %cusan_dynOff41, !dbg !21
  %cusan_tag43 = and i64 %cusan_tagPart42, 63, !dbg !21
  %cusan_shiftBaseSize44 = add i64 %cusan_tag43, 3, !dbg !21
  %cusan_leastBits45 = xor i64 %cusan_origPtrInt36, %cusan_gepPtrInt37, !dbg !21
  %cusan_isInvalid46 = lshr i64 %cusan_leastBits45, %cusan_shiftBaseSize44, !dbg !21
  %cusan_isInvalidCmp47 = icmp ugt i64 %cusan_isInvalid46, 0, !dbg !21
  %cusan_isInvalidZExt48 = zext i1 %cusan_isInvalidCmp47 to i64, !dbg !21
  %cusan_isInvalidShifted49 = shl i64 %cusan_isInvalidZExt48, 63, !dbg !21
  %cusan_newGEPInt50 = or i64 %cusan_gepPtrInt37, %cusan_isInvalidShifted49, !dbg !21
  %cusan_newGEP51 = inttoptr i64 %cusan_newGEPInt50 to ptr, !dbg !21
  %cusan_ptrInt404 = ptrtoint ptr %cusan_newGEP51 to i64, !dbg !21
  %cusan_isInvalidPtr405 = icmp uge i64 %cusan_ptrInt404, -9223372036854775808, !dbg !21
  %cusan_rawPtrInt406 = and i64 %cusan_ptrInt404, -1152640029630136321, !dbg !21
  %cusan_rawPtr407 = inttoptr i64 %cusan_rawPtrInt406 to ptr, !dbg !21
  %cusan_isLocalShifted408 = lshr i64 %cusan_ptrInt404, 48, !dbg !21
  %cusan_isLocal409 = and i64 %cusan_isLocalShifted408, 1, !dbg !21
  %cusan_dynOff410 = mul i64 %cusan_isLocal409, 8, !dbg !21
  %cusan_dynOff411 = add i64 %cusan_dynOff410, 41, !dbg !21
  %cusan_ptrEpoch412 = lshr i64 %cusan_ptrInt404, 54, !dbg !21
  %cusan_ptrEpochCast413 = trunc i64 %cusan_ptrEpoch412 to i8, !dbg !21
  %cusan_isEpochInvalid414 = icmp ugt i8 %cusan_ptrEpochCast413, %cusan_epochRem, !dbg !21
  %cusan_isLocali1415 = trunc i64 %cusan_isLocal409 to i1, !dbg !21
  %cusan_isEpochInvalidOrPtr416 = and i1 %cusan_isEpochInvalid414, %cusan_isLocali1415, !dbg !21
  %cusan_tagPart417 = lshr i64 %cusan_ptrInt404, %cusan_dynOff411, !dbg !21
  %cusan_tag418 = and i64 %cusan_tagPart417, 63, !dbg !21
  %cusan_alignMask419 = shl i64 8, %cusan_tag418, !dbg !21
  %cusan_alignMask420 = sub i64 %cusan_alignMask419, 1, !dbg !21
  %cusan_alignMask421 = xor i64 %cusan_alignMask420, -1, !dbg !21
  %cusan_alignedPtrInt422 = and i64 %cusan_rawPtrInt406, %cusan_alignMask421, !dbg !21
  %cusan_alignedPtr423 = inttoptr i64 %cusan_alignedPtrInt422 to ptr, !dbg !21
  %cusan_exactSize424 = load i64, ptr %cusan_alignedPtr423, align 8, !dbg !21
  %cusan_bound425 = add i64 %cusan_rawPtrInt406, 4, !dbg !21
  %cusan_sizeBound426 = add i64 %cusan_alignedPtrInt422, %cusan_exactSize424, !dbg !21
  %cusan_isInvalid427 = icmp ugt i64 %cusan_bound425, %cusan_sizeBound426, !dbg !21
  %cusan_accessOff428 = sub i64 %cusan_rawPtrInt406, %cusan_alignedPtrInt422, !dbg !21
  %cusan_isInvalidLeft429 = icmp slt i64 %cusan_accessOff428, 8, !dbg !21
  %cusan_isInvalid430 = or i1 %cusan_isInvalid427, %cusan_isInvalidLeft429, !dbg !21
  %cusan_isInvalidFinal431 = or i1 %cusan_isInvalid430, %cusan_isInvalidPtr405, !dbg !21
  %cusan_isInvalidOrEpoch432 = or i1 %cusan_isInvalidFinal431, %cusan_isEpochInvalidOrPtr416, !dbg !21
  br i1 %cusan_isInvalidOrEpoch432, label %cusan_warn433, label %mem.cont434, !dbg !21, !prof !15

mem.cont434:                                      ; preds = %cusan_warn433, %138
  %141 = load float, ptr %cusan_rawPtr407, align 4, !dbg !21, !tbaa !22, !cusan_instrumented !13
  %142 = fmul contract float %141, %141, !dbg !26
  %143 = fadd contract float %136, %142, !dbg !27
  br label %144, !dbg !28

144:                                              ; preds = %mem.cont434, %135
  %145 = phi float [ %143, %mem.cont434 ], [ %136, %135 ], !dbg !17
  %146 = add nuw i32 %125, 2, !dbg !250
  %147 = icmp eq i32 %146, %24, !dbg !16
  br i1 %147, label %25, label %123, !dbg !16, !llvm.loop !251

148:                                              ; preds = %121
  %149 = sitofp i32 %3 to float
  %150 = fdiv contract float %122, %149
  %151 = fadd contract float %150, 0x3EE4F8B580000000
  %152 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %151) #14, !dbg !254
  %153 = fdiv contract float 1.000000e+00, %152, !dbg !258
  store float %153, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE9shared_ss to ptr), align 4, !dbg !259, !tbaa !22
  br label %154, !dbg !260

154:                                              ; preds = %148, %121
  tail call void @llvm.nvvm.barrier0(), !dbg !261
  %155 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE9shared_ss to ptr), align 4, !dbg !262, !tbaa !22
  br i1 %18, label %156, label %178, !dbg !263

156:                                              ; preds = %154
  %157 = and i32 %4, 1, !dbg !263
  %158 = icmp eq i32 %4, 1, !dbg !263
  br i1 %158, label %163, label %159, !dbg !263

159:                                              ; preds = %156
  %160 = and i32 %4, 2147483646, !dbg !263
  %invariant.op16 = or i32 %19, 1024, !dbg !263
  br label %179, !dbg !263

161:                                              ; preds = %204
  %.lcssa = phi i32 [ %205, %204 ], !dbg !264
  %162 = shl nsw i32 %.lcssa, 10, !dbg !265
  br label %163, !dbg !266

163:                                              ; preds = %161, %156
  %164 = phi i32 [ 0, %156 ], [ %162, %161 ]
  %165 = icmp eq i32 %157, 0, !dbg !266
  br i1 %165, label %178, label %166, !dbg !266

166:                                              ; preds = %163
  %167 = or disjoint i32 %164, %19, !dbg !267
  %168 = icmp slt i32 %167, %3, !dbg !266
  br i1 %168, label %169, label %178, !dbg !266

169:                                              ; preds = %166
  %170 = zext nneg i32 %167 to i64, !dbg !268
  %171 = getelementptr inbounds nuw float, ptr %2, i64 %170, !dbg !268
  %cusan_origPtrInt52 = ptrtoint ptr %2 to i64, !dbg !268
  %cusan_gepPtrInt53 = ptrtoint ptr %171 to i64, !dbg !268
  %cusan_isLocalShifted54 = lshr i64 %cusan_origPtrInt52, 48, !dbg !268
  %cusan_isLocal55 = and i64 %cusan_isLocalShifted54, 1, !dbg !268
  %cusan_dynOff56 = mul i64 %cusan_isLocal55, 8, !dbg !268
  %cusan_dynOff57 = add i64 %cusan_dynOff56, 41, !dbg !268
  %cusan_tagPart58 = lshr i64 %cusan_origPtrInt52, %cusan_dynOff57, !dbg !268
  %cusan_tag59 = and i64 %cusan_tagPart58, 63, !dbg !268
  %cusan_shiftBaseSize60 = add i64 %cusan_tag59, 3, !dbg !268
  %cusan_leastBits61 = xor i64 %cusan_origPtrInt52, %cusan_gepPtrInt53, !dbg !268
  %cusan_isInvalid62 = lshr i64 %cusan_leastBits61, %cusan_shiftBaseSize60, !dbg !268
  %cusan_isInvalidCmp63 = icmp ugt i64 %cusan_isInvalid62, 0, !dbg !268
  %cusan_isInvalidZExt64 = zext i1 %cusan_isInvalidCmp63 to i64, !dbg !268
  %cusan_isInvalidShifted65 = shl i64 %cusan_isInvalidZExt64, 63, !dbg !268
  %cusan_newGEPInt66 = or i64 %cusan_gepPtrInt53, %cusan_isInvalidShifted65, !dbg !268
  %cusan_newGEP67 = inttoptr i64 %cusan_newGEPInt66 to ptr, !dbg !268
  %cusan_ptrInt435 = ptrtoint ptr %cusan_newGEP67 to i64, !dbg !268
  %cusan_isInvalidPtr436 = icmp uge i64 %cusan_ptrInt435, -9223372036854775808, !dbg !268
  %cusan_rawPtrInt437 = and i64 %cusan_ptrInt435, -1152640029630136321, !dbg !268
  %cusan_rawPtr438 = inttoptr i64 %cusan_rawPtrInt437 to ptr, !dbg !268
  %cusan_isLocalShifted439 = lshr i64 %cusan_ptrInt435, 48, !dbg !268
  %cusan_isLocal440 = and i64 %cusan_isLocalShifted439, 1, !dbg !268
  %cusan_dynOff441 = mul i64 %cusan_isLocal440, 8, !dbg !268
  %cusan_dynOff442 = add i64 %cusan_dynOff441, 41, !dbg !268
  %cusan_ptrEpoch443 = lshr i64 %cusan_ptrInt435, 54, !dbg !268
  %cusan_ptrEpochCast444 = trunc i64 %cusan_ptrEpoch443 to i8, !dbg !268
  %cusan_isEpochInvalid445 = icmp ugt i8 %cusan_ptrEpochCast444, %cusan_epochRem, !dbg !268
  %cusan_isLocali1446 = trunc i64 %cusan_isLocal440 to i1, !dbg !268
  %cusan_isEpochInvalidOrPtr447 = and i1 %cusan_isEpochInvalid445, %cusan_isLocali1446, !dbg !268
  %cusan_tagPart448 = lshr i64 %cusan_ptrInt435, %cusan_dynOff442, !dbg !268
  %cusan_tag449 = and i64 %cusan_tagPart448, 63, !dbg !268
  %cusan_alignMask450 = shl i64 8, %cusan_tag449, !dbg !268
  %cusan_alignMask451 = sub i64 %cusan_alignMask450, 1, !dbg !268
  %cusan_alignMask452 = xor i64 %cusan_alignMask451, -1, !dbg !268
  %cusan_alignedPtrInt453 = and i64 %cusan_rawPtrInt437, %cusan_alignMask452, !dbg !268
  %cusan_alignedPtr454 = inttoptr i64 %cusan_alignedPtrInt453 to ptr, !dbg !268
  %cusan_exactSize455 = load i64, ptr %cusan_alignedPtr454, align 8, !dbg !268
  %cusan_bound456 = add i64 %cusan_rawPtrInt437, 4, !dbg !268
  %cusan_sizeBound457 = add i64 %cusan_alignedPtrInt453, %cusan_exactSize455, !dbg !268
  %cusan_isInvalid458 = icmp ugt i64 %cusan_bound456, %cusan_sizeBound457, !dbg !268
  %cusan_accessOff459 = sub i64 %cusan_rawPtrInt437, %cusan_alignedPtrInt453, !dbg !268
  %cusan_isInvalidLeft460 = icmp slt i64 %cusan_accessOff459, 8, !dbg !268
  %cusan_isInvalid461 = or i1 %cusan_isInvalid458, %cusan_isInvalidLeft460, !dbg !268
  %cusan_isInvalidFinal462 = or i1 %cusan_isInvalid461, %cusan_isInvalidPtr436, !dbg !268
  %cusan_isInvalidOrEpoch463 = or i1 %cusan_isInvalidFinal462, %cusan_isEpochInvalidOrPtr447, !dbg !268
  br i1 %cusan_isInvalidOrEpoch463, label %cusan_warn464, label %mem.cont465, !dbg !268, !prof !15

mem.cont465:                                      ; preds = %cusan_warn464, %169
  %172 = load float, ptr %cusan_rawPtr438, align 4, !dbg !268, !tbaa !22, !cusan_instrumented !13
  %173 = getelementptr inbounds nuw float, ptr %1, i64 %170, !dbg !269
  %cusan_origPtrInt68 = ptrtoint ptr %1 to i64, !dbg !269
  %cusan_gepPtrInt69 = ptrtoint ptr %173 to i64, !dbg !269
  %cusan_isLocalShifted70 = lshr i64 %cusan_origPtrInt68, 48, !dbg !269
  %cusan_isLocal71 = and i64 %cusan_isLocalShifted70, 1, !dbg !269
  %cusan_dynOff72 = mul i64 %cusan_isLocal71, 8, !dbg !269
  %cusan_dynOff73 = add i64 %cusan_dynOff72, 41, !dbg !269
  %cusan_tagPart74 = lshr i64 %cusan_origPtrInt68, %cusan_dynOff73, !dbg !269
  %cusan_tag75 = and i64 %cusan_tagPart74, 63, !dbg !269
  %cusan_shiftBaseSize76 = add i64 %cusan_tag75, 3, !dbg !269
  %cusan_leastBits77 = xor i64 %cusan_origPtrInt68, %cusan_gepPtrInt69, !dbg !269
  %cusan_isInvalid78 = lshr i64 %cusan_leastBits77, %cusan_shiftBaseSize76, !dbg !269
  %cusan_isInvalidCmp79 = icmp ugt i64 %cusan_isInvalid78, 0, !dbg !269
  %cusan_isInvalidZExt80 = zext i1 %cusan_isInvalidCmp79 to i64, !dbg !269
  %cusan_isInvalidShifted81 = shl i64 %cusan_isInvalidZExt80, 63, !dbg !269
  %cusan_newGEPInt82 = or i64 %cusan_gepPtrInt69, %cusan_isInvalidShifted81, !dbg !269
  %cusan_newGEP83 = inttoptr i64 %cusan_newGEPInt82 to ptr, !dbg !269
  %cusan_ptrInt466 = ptrtoint ptr %cusan_newGEP83 to i64, !dbg !269
  %cusan_isInvalidPtr467 = icmp uge i64 %cusan_ptrInt466, -9223372036854775808, !dbg !269
  %cusan_rawPtrInt468 = and i64 %cusan_ptrInt466, -1152640029630136321, !dbg !269
  %cusan_rawPtr469 = inttoptr i64 %cusan_rawPtrInt468 to ptr, !dbg !269
  %cusan_isLocalShifted470 = lshr i64 %cusan_ptrInt466, 48, !dbg !269
  %cusan_isLocal471 = and i64 %cusan_isLocalShifted470, 1, !dbg !269
  %cusan_dynOff472 = mul i64 %cusan_isLocal471, 8, !dbg !269
  %cusan_dynOff473 = add i64 %cusan_dynOff472, 41, !dbg !269
  %cusan_ptrEpoch474 = lshr i64 %cusan_ptrInt466, 54, !dbg !269
  %cusan_ptrEpochCast475 = trunc i64 %cusan_ptrEpoch474 to i8, !dbg !269
  %cusan_isEpochInvalid476 = icmp ugt i8 %cusan_ptrEpochCast475, %cusan_epochRem, !dbg !269
  %cusan_isLocali1477 = trunc i64 %cusan_isLocal471 to i1, !dbg !269
  %cusan_isEpochInvalidOrPtr478 = and i1 %cusan_isEpochInvalid476, %cusan_isLocali1477, !dbg !269
  %cusan_tagPart479 = lshr i64 %cusan_ptrInt466, %cusan_dynOff473, !dbg !269
  %cusan_tag480 = and i64 %cusan_tagPart479, 63, !dbg !269
  %cusan_alignMask481 = shl i64 8, %cusan_tag480, !dbg !269
  %cusan_alignMask482 = sub i64 %cusan_alignMask481, 1, !dbg !269
  %cusan_alignMask483 = xor i64 %cusan_alignMask482, -1, !dbg !269
  %cusan_alignedPtrInt484 = and i64 %cusan_rawPtrInt468, %cusan_alignMask483, !dbg !269
  %cusan_alignedPtr485 = inttoptr i64 %cusan_alignedPtrInt484 to ptr, !dbg !269
  %cusan_exactSize486 = load i64, ptr %cusan_alignedPtr485, align 8, !dbg !269
  %cusan_bound487 = add i64 %cusan_rawPtrInt468, 4, !dbg !269
  %cusan_sizeBound488 = add i64 %cusan_alignedPtrInt484, %cusan_exactSize486, !dbg !269
  %cusan_isInvalid489 = icmp ugt i64 %cusan_bound487, %cusan_sizeBound488, !dbg !269
  %cusan_accessOff490 = sub i64 %cusan_rawPtrInt468, %cusan_alignedPtrInt484, !dbg !269
  %cusan_isInvalidLeft491 = icmp slt i64 %cusan_accessOff490, 8, !dbg !269
  %cusan_isInvalid492 = or i1 %cusan_isInvalid489, %cusan_isInvalidLeft491, !dbg !269
  %cusan_isInvalidFinal493 = or i1 %cusan_isInvalid492, %cusan_isInvalidPtr467, !dbg !269
  %cusan_isInvalidOrEpoch494 = or i1 %cusan_isInvalidFinal493, %cusan_isEpochInvalidOrPtr478, !dbg !269
  br i1 %cusan_isInvalidOrEpoch494, label %cusan_warn495, label %mem.cont496, !dbg !269, !prof !15

mem.cont496:                                      ; preds = %cusan_warn495, %mem.cont465
  %174 = load float, ptr %cusan_rawPtr469, align 4, !dbg !269, !tbaa !22, !cusan_instrumented !13
  %175 = fmul contract float %155, %174, !dbg !270
  %176 = fmul contract float %172, %175, !dbg !271
  %177 = getelementptr inbounds nuw float, ptr %0, i64 %170, !dbg !272
  %cusan_origPtrInt84 = ptrtoint ptr %0 to i64, !dbg !273
  %cusan_gepPtrInt85 = ptrtoint ptr %177 to i64, !dbg !273
  %cusan_isLocalShifted86 = lshr i64 %cusan_origPtrInt84, 48, !dbg !273
  %cusan_isLocal87 = and i64 %cusan_isLocalShifted86, 1, !dbg !273
  %cusan_dynOff88 = mul i64 %cusan_isLocal87, 8, !dbg !273
  %cusan_dynOff89 = add i64 %cusan_dynOff88, 41, !dbg !273
  %cusan_tagPart90 = lshr i64 %cusan_origPtrInt84, %cusan_dynOff89, !dbg !273
  %cusan_tag91 = and i64 %cusan_tagPart90, 63, !dbg !273
  %cusan_shiftBaseSize92 = add i64 %cusan_tag91, 3, !dbg !273
  %cusan_leastBits93 = xor i64 %cusan_origPtrInt84, %cusan_gepPtrInt85, !dbg !273
  %cusan_isInvalid94 = lshr i64 %cusan_leastBits93, %cusan_shiftBaseSize92, !dbg !273
  %cusan_isInvalidCmp95 = icmp ugt i64 %cusan_isInvalid94, 0, !dbg !273
  %cusan_isInvalidZExt96 = zext i1 %cusan_isInvalidCmp95 to i64, !dbg !273
  %cusan_isInvalidShifted97 = shl i64 %cusan_isInvalidZExt96, 63, !dbg !273
  %cusan_newGEPInt98 = or i64 %cusan_gepPtrInt85, %cusan_isInvalidShifted97, !dbg !273
  %cusan_newGEP99 = inttoptr i64 %cusan_newGEPInt98 to ptr, !dbg !273
  %cusan_ptrInt497 = ptrtoint ptr %cusan_newGEP99 to i64, !dbg !273
  %cusan_isInvalidPtr498 = icmp uge i64 %cusan_ptrInt497, -9223372036854775808, !dbg !273
  %cusan_rawPtrInt499 = and i64 %cusan_ptrInt497, -1152640029630136321, !dbg !273
  %cusan_rawPtr500 = inttoptr i64 %cusan_rawPtrInt499 to ptr, !dbg !273
  %cusan_isLocalShifted501 = lshr i64 %cusan_ptrInt497, 48, !dbg !273
  %cusan_isLocal502 = and i64 %cusan_isLocalShifted501, 1, !dbg !273
  %cusan_dynOff503 = mul i64 %cusan_isLocal502, 8, !dbg !273
  %cusan_dynOff504 = add i64 %cusan_dynOff503, 41, !dbg !273
  %cusan_ptrEpoch505 = lshr i64 %cusan_ptrInt497, 54, !dbg !273
  %cusan_ptrEpochCast506 = trunc i64 %cusan_ptrEpoch505 to i8, !dbg !273
  %cusan_isEpochInvalid507 = icmp ugt i8 %cusan_ptrEpochCast506, %cusan_epochRem, !dbg !273
  %cusan_isLocali1508 = trunc i64 %cusan_isLocal502 to i1, !dbg !273
  %cusan_isEpochInvalidOrPtr509 = and i1 %cusan_isEpochInvalid507, %cusan_isLocali1508, !dbg !273
  %cusan_tagPart510 = lshr i64 %cusan_ptrInt497, %cusan_dynOff504, !dbg !273
  %cusan_tag511 = and i64 %cusan_tagPart510, 63, !dbg !273
  %cusan_alignMask512 = shl i64 8, %cusan_tag511, !dbg !273
  %cusan_alignMask513 = sub i64 %cusan_alignMask512, 1, !dbg !273
  %cusan_alignMask514 = xor i64 %cusan_alignMask513, -1, !dbg !273
  %cusan_alignedPtrInt515 = and i64 %cusan_rawPtrInt499, %cusan_alignMask514, !dbg !273
  %cusan_alignedPtr516 = inttoptr i64 %cusan_alignedPtrInt515 to ptr, !dbg !273
  %cusan_exactSize517 = load i64, ptr %cusan_alignedPtr516, align 8, !dbg !273
  %cusan_bound518 = add i64 %cusan_rawPtrInt499, 4, !dbg !273
  %cusan_sizeBound519 = add i64 %cusan_alignedPtrInt515, %cusan_exactSize517, !dbg !273
  %cusan_isInvalid520 = icmp ugt i64 %cusan_bound518, %cusan_sizeBound519, !dbg !273
  %cusan_accessOff521 = sub i64 %cusan_rawPtrInt499, %cusan_alignedPtrInt515, !dbg !273
  %cusan_isInvalidLeft522 = icmp slt i64 %cusan_accessOff521, 8, !dbg !273
  %cusan_isInvalid523 = or i1 %cusan_isInvalid520, %cusan_isInvalidLeft522, !dbg !273
  %cusan_isInvalidFinal524 = or i1 %cusan_isInvalid523, %cusan_isInvalidPtr498, !dbg !273
  %cusan_isInvalidOrEpoch525 = or i1 %cusan_isInvalidFinal524, %cusan_isEpochInvalidOrPtr509, !dbg !273
  br i1 %cusan_isInvalidOrEpoch525, label %cusan_warn526, label %mem.cont527, !dbg !273, !prof !15

mem.cont527:                                      ; preds = %cusan_warn526, %mem.cont496
  store float %176, ptr %cusan_rawPtr500, align 4, !dbg !273, !tbaa !22, !cusan_instrumented !13
  br label %178, !dbg !274

178:                                              ; preds = %mem.cont527, %166, %163, %154
  ret void, !dbg !275

179:                                              ; preds = %204, %159
  %180 = phi i32 [ 0, %159 ], [ %205, %204 ]
  %181 = shl nsw i32 %180, 10, !dbg !265
  %182 = or disjoint i32 %181, %19, !dbg !267
  %183 = icmp slt i32 %182, %3, !dbg !266
  br i1 %183, label %184, label %193, !dbg !266

184:                                              ; preds = %179
  %185 = zext nneg i32 %182 to i64, !dbg !268
  %186 = getelementptr inbounds nuw float, ptr %2, i64 %185, !dbg !268
  %cusan_origPtrInt100 = ptrtoint ptr %2 to i64, !dbg !268
  %cusan_gepPtrInt101 = ptrtoint ptr %186 to i64, !dbg !268
  %cusan_isLocalShifted102 = lshr i64 %cusan_origPtrInt100, 48, !dbg !268
  %cusan_isLocal103 = and i64 %cusan_isLocalShifted102, 1, !dbg !268
  %cusan_dynOff104 = mul i64 %cusan_isLocal103, 8, !dbg !268
  %cusan_dynOff105 = add i64 %cusan_dynOff104, 41, !dbg !268
  %cusan_tagPart106 = lshr i64 %cusan_origPtrInt100, %cusan_dynOff105, !dbg !268
  %cusan_tag107 = and i64 %cusan_tagPart106, 63, !dbg !268
  %cusan_shiftBaseSize108 = add i64 %cusan_tag107, 3, !dbg !268
  %cusan_leastBits109 = xor i64 %cusan_origPtrInt100, %cusan_gepPtrInt101, !dbg !268
  %cusan_isInvalid110 = lshr i64 %cusan_leastBits109, %cusan_shiftBaseSize108, !dbg !268
  %cusan_isInvalidCmp111 = icmp ugt i64 %cusan_isInvalid110, 0, !dbg !268
  %cusan_isInvalidZExt112 = zext i1 %cusan_isInvalidCmp111 to i64, !dbg !268
  %cusan_isInvalidShifted113 = shl i64 %cusan_isInvalidZExt112, 63, !dbg !268
  %cusan_newGEPInt114 = or i64 %cusan_gepPtrInt101, %cusan_isInvalidShifted113, !dbg !268
  %cusan_newGEP115 = inttoptr i64 %cusan_newGEPInt114 to ptr, !dbg !268
  %cusan_ptrInt528 = ptrtoint ptr %cusan_newGEP115 to i64, !dbg !268
  %cusan_isInvalidPtr529 = icmp uge i64 %cusan_ptrInt528, -9223372036854775808, !dbg !268
  %cusan_rawPtrInt530 = and i64 %cusan_ptrInt528, -1152640029630136321, !dbg !268
  %cusan_rawPtr531 = inttoptr i64 %cusan_rawPtrInt530 to ptr, !dbg !268
  %cusan_isLocalShifted532 = lshr i64 %cusan_ptrInt528, 48, !dbg !268
  %cusan_isLocal533 = and i64 %cusan_isLocalShifted532, 1, !dbg !268
  %cusan_dynOff534 = mul i64 %cusan_isLocal533, 8, !dbg !268
  %cusan_dynOff535 = add i64 %cusan_dynOff534, 41, !dbg !268
  %cusan_ptrEpoch536 = lshr i64 %cusan_ptrInt528, 54, !dbg !268
  %cusan_ptrEpochCast537 = trunc i64 %cusan_ptrEpoch536 to i8, !dbg !268
  %cusan_isEpochInvalid538 = icmp ugt i8 %cusan_ptrEpochCast537, %cusan_epochRem, !dbg !268
  %cusan_isLocali1539 = trunc i64 %cusan_isLocal533 to i1, !dbg !268
  %cusan_isEpochInvalidOrPtr540 = and i1 %cusan_isEpochInvalid538, %cusan_isLocali1539, !dbg !268
  %cusan_tagPart541 = lshr i64 %cusan_ptrInt528, %cusan_dynOff535, !dbg !268
  %cusan_tag542 = and i64 %cusan_tagPart541, 63, !dbg !268
  %cusan_alignMask543 = shl i64 8, %cusan_tag542, !dbg !268
  %cusan_alignMask544 = sub i64 %cusan_alignMask543, 1, !dbg !268
  %cusan_alignMask545 = xor i64 %cusan_alignMask544, -1, !dbg !268
  %cusan_alignedPtrInt546 = and i64 %cusan_rawPtrInt530, %cusan_alignMask545, !dbg !268
  %cusan_alignedPtr547 = inttoptr i64 %cusan_alignedPtrInt546 to ptr, !dbg !268
  %cusan_exactSize548 = load i64, ptr %cusan_alignedPtr547, align 8, !dbg !268
  %cusan_bound549 = add i64 %cusan_rawPtrInt530, 4, !dbg !268
  %cusan_sizeBound550 = add i64 %cusan_alignedPtrInt546, %cusan_exactSize548, !dbg !268
  %cusan_isInvalid551 = icmp ugt i64 %cusan_bound549, %cusan_sizeBound550, !dbg !268
  %cusan_accessOff552 = sub i64 %cusan_rawPtrInt530, %cusan_alignedPtrInt546, !dbg !268
  %cusan_isInvalidLeft553 = icmp slt i64 %cusan_accessOff552, 8, !dbg !268
  %cusan_isInvalid554 = or i1 %cusan_isInvalid551, %cusan_isInvalidLeft553, !dbg !268
  %cusan_isInvalidFinal555 = or i1 %cusan_isInvalid554, %cusan_isInvalidPtr529, !dbg !268
  %cusan_isInvalidOrEpoch556 = or i1 %cusan_isInvalidFinal555, %cusan_isEpochInvalidOrPtr540, !dbg !268
  br i1 %cusan_isInvalidOrEpoch556, label %cusan_warn557, label %mem.cont558, !dbg !268, !prof !15

mem.cont558:                                      ; preds = %cusan_warn557, %184
  %187 = load float, ptr %cusan_rawPtr531, align 4, !dbg !268, !tbaa !22, !cusan_instrumented !13
  %188 = getelementptr inbounds nuw float, ptr %1, i64 %185, !dbg !269
  %cusan_origPtrInt116 = ptrtoint ptr %1 to i64, !dbg !269
  %cusan_gepPtrInt117 = ptrtoint ptr %188 to i64, !dbg !269
  %cusan_isLocalShifted118 = lshr i64 %cusan_origPtrInt116, 48, !dbg !269
  %cusan_isLocal119 = and i64 %cusan_isLocalShifted118, 1, !dbg !269
  %cusan_dynOff120 = mul i64 %cusan_isLocal119, 8, !dbg !269
  %cusan_dynOff121 = add i64 %cusan_dynOff120, 41, !dbg !269
  %cusan_tagPart122 = lshr i64 %cusan_origPtrInt116, %cusan_dynOff121, !dbg !269
  %cusan_tag123 = and i64 %cusan_tagPart122, 63, !dbg !269
  %cusan_shiftBaseSize124 = add i64 %cusan_tag123, 3, !dbg !269
  %cusan_leastBits125 = xor i64 %cusan_origPtrInt116, %cusan_gepPtrInt117, !dbg !269
  %cusan_isInvalid126 = lshr i64 %cusan_leastBits125, %cusan_shiftBaseSize124, !dbg !269
  %cusan_isInvalidCmp127 = icmp ugt i64 %cusan_isInvalid126, 0, !dbg !269
  %cusan_isInvalidZExt128 = zext i1 %cusan_isInvalidCmp127 to i64, !dbg !269
  %cusan_isInvalidShifted129 = shl i64 %cusan_isInvalidZExt128, 63, !dbg !269
  %cusan_newGEPInt130 = or i64 %cusan_gepPtrInt117, %cusan_isInvalidShifted129, !dbg !269
  %cusan_newGEP131 = inttoptr i64 %cusan_newGEPInt130 to ptr, !dbg !269
  %cusan_ptrInt559 = ptrtoint ptr %cusan_newGEP131 to i64, !dbg !269
  %cusan_isInvalidPtr560 = icmp uge i64 %cusan_ptrInt559, -9223372036854775808, !dbg !269
  %cusan_rawPtrInt561 = and i64 %cusan_ptrInt559, -1152640029630136321, !dbg !269
  %cusan_rawPtr562 = inttoptr i64 %cusan_rawPtrInt561 to ptr, !dbg !269
  %cusan_isLocalShifted563 = lshr i64 %cusan_ptrInt559, 48, !dbg !269
  %cusan_isLocal564 = and i64 %cusan_isLocalShifted563, 1, !dbg !269
  %cusan_dynOff565 = mul i64 %cusan_isLocal564, 8, !dbg !269
  %cusan_dynOff566 = add i64 %cusan_dynOff565, 41, !dbg !269
  %cusan_ptrEpoch567 = lshr i64 %cusan_ptrInt559, 54, !dbg !269
  %cusan_ptrEpochCast568 = trunc i64 %cusan_ptrEpoch567 to i8, !dbg !269
  %cusan_isEpochInvalid569 = icmp ugt i8 %cusan_ptrEpochCast568, %cusan_epochRem, !dbg !269
  %cusan_isLocali1570 = trunc i64 %cusan_isLocal564 to i1, !dbg !269
  %cusan_isEpochInvalidOrPtr571 = and i1 %cusan_isEpochInvalid569, %cusan_isLocali1570, !dbg !269
  %cusan_tagPart572 = lshr i64 %cusan_ptrInt559, %cusan_dynOff566, !dbg !269
  %cusan_tag573 = and i64 %cusan_tagPart572, 63, !dbg !269
  %cusan_alignMask574 = shl i64 8, %cusan_tag573, !dbg !269
  %cusan_alignMask575 = sub i64 %cusan_alignMask574, 1, !dbg !269
  %cusan_alignMask576 = xor i64 %cusan_alignMask575, -1, !dbg !269
  %cusan_alignedPtrInt577 = and i64 %cusan_rawPtrInt561, %cusan_alignMask576, !dbg !269
  %cusan_alignedPtr578 = inttoptr i64 %cusan_alignedPtrInt577 to ptr, !dbg !269
  %cusan_exactSize579 = load i64, ptr %cusan_alignedPtr578, align 8, !dbg !269
  %cusan_bound580 = add i64 %cusan_rawPtrInt561, 4, !dbg !269
  %cusan_sizeBound581 = add i64 %cusan_alignedPtrInt577, %cusan_exactSize579, !dbg !269
  %cusan_isInvalid582 = icmp ugt i64 %cusan_bound580, %cusan_sizeBound581, !dbg !269
  %cusan_accessOff583 = sub i64 %cusan_rawPtrInt561, %cusan_alignedPtrInt577, !dbg !269
  %cusan_isInvalidLeft584 = icmp slt i64 %cusan_accessOff583, 8, !dbg !269
  %cusan_isInvalid585 = or i1 %cusan_isInvalid582, %cusan_isInvalidLeft584, !dbg !269
  %cusan_isInvalidFinal586 = or i1 %cusan_isInvalid585, %cusan_isInvalidPtr560, !dbg !269
  %cusan_isInvalidOrEpoch587 = or i1 %cusan_isInvalidFinal586, %cusan_isEpochInvalidOrPtr571, !dbg !269
  br i1 %cusan_isInvalidOrEpoch587, label %cusan_warn588, label %mem.cont589, !dbg !269, !prof !15

mem.cont589:                                      ; preds = %cusan_warn588, %mem.cont558
  %189 = load float, ptr %cusan_rawPtr562, align 4, !dbg !269, !tbaa !22, !cusan_instrumented !13
  %190 = fmul contract float %155, %189, !dbg !270
  %191 = fmul contract float %187, %190, !dbg !271
  %192 = getelementptr inbounds nuw float, ptr %0, i64 %185, !dbg !272
  %cusan_origPtrInt132 = ptrtoint ptr %0 to i64, !dbg !273
  %cusan_gepPtrInt133 = ptrtoint ptr %192 to i64, !dbg !273
  %cusan_isLocalShifted134 = lshr i64 %cusan_origPtrInt132, 48, !dbg !273
  %cusan_isLocal135 = and i64 %cusan_isLocalShifted134, 1, !dbg !273
  %cusan_dynOff136 = mul i64 %cusan_isLocal135, 8, !dbg !273
  %cusan_dynOff137 = add i64 %cusan_dynOff136, 41, !dbg !273
  %cusan_tagPart138 = lshr i64 %cusan_origPtrInt132, %cusan_dynOff137, !dbg !273
  %cusan_tag139 = and i64 %cusan_tagPart138, 63, !dbg !273
  %cusan_shiftBaseSize140 = add i64 %cusan_tag139, 3, !dbg !273
  %cusan_leastBits141 = xor i64 %cusan_origPtrInt132, %cusan_gepPtrInt133, !dbg !273
  %cusan_isInvalid142 = lshr i64 %cusan_leastBits141, %cusan_shiftBaseSize140, !dbg !273
  %cusan_isInvalidCmp143 = icmp ugt i64 %cusan_isInvalid142, 0, !dbg !273
  %cusan_isInvalidZExt144 = zext i1 %cusan_isInvalidCmp143 to i64, !dbg !273
  %cusan_isInvalidShifted145 = shl i64 %cusan_isInvalidZExt144, 63, !dbg !273
  %cusan_newGEPInt146 = or i64 %cusan_gepPtrInt133, %cusan_isInvalidShifted145, !dbg !273
  %cusan_newGEP147 = inttoptr i64 %cusan_newGEPInt146 to ptr, !dbg !273
  %cusan_ptrInt590 = ptrtoint ptr %cusan_newGEP147 to i64, !dbg !273
  %cusan_isInvalidPtr591 = icmp uge i64 %cusan_ptrInt590, -9223372036854775808, !dbg !273
  %cusan_rawPtrInt592 = and i64 %cusan_ptrInt590, -1152640029630136321, !dbg !273
  %cusan_rawPtr593 = inttoptr i64 %cusan_rawPtrInt592 to ptr, !dbg !273
  %cusan_isLocalShifted594 = lshr i64 %cusan_ptrInt590, 48, !dbg !273
  %cusan_isLocal595 = and i64 %cusan_isLocalShifted594, 1, !dbg !273
  %cusan_dynOff596 = mul i64 %cusan_isLocal595, 8, !dbg !273
  %cusan_dynOff597 = add i64 %cusan_dynOff596, 41, !dbg !273
  %cusan_ptrEpoch598 = lshr i64 %cusan_ptrInt590, 54, !dbg !273
  %cusan_ptrEpochCast599 = trunc i64 %cusan_ptrEpoch598 to i8, !dbg !273
  %cusan_isEpochInvalid600 = icmp ugt i8 %cusan_ptrEpochCast599, %cusan_epochRem, !dbg !273
  %cusan_isLocali1601 = trunc i64 %cusan_isLocal595 to i1, !dbg !273
  %cusan_isEpochInvalidOrPtr602 = and i1 %cusan_isEpochInvalid600, %cusan_isLocali1601, !dbg !273
  %cusan_tagPart603 = lshr i64 %cusan_ptrInt590, %cusan_dynOff597, !dbg !273
  %cusan_tag604 = and i64 %cusan_tagPart603, 63, !dbg !273
  %cusan_alignMask605 = shl i64 8, %cusan_tag604, !dbg !273
  %cusan_alignMask606 = sub i64 %cusan_alignMask605, 1, !dbg !273
  %cusan_alignMask607 = xor i64 %cusan_alignMask606, -1, !dbg !273
  %cusan_alignedPtrInt608 = and i64 %cusan_rawPtrInt592, %cusan_alignMask607, !dbg !273
  %cusan_alignedPtr609 = inttoptr i64 %cusan_alignedPtrInt608 to ptr, !dbg !273
  %cusan_exactSize610 = load i64, ptr %cusan_alignedPtr609, align 8, !dbg !273
  %cusan_bound611 = add i64 %cusan_rawPtrInt592, 4, !dbg !273
  %cusan_sizeBound612 = add i64 %cusan_alignedPtrInt608, %cusan_exactSize610, !dbg !273
  %cusan_isInvalid613 = icmp ugt i64 %cusan_bound611, %cusan_sizeBound612, !dbg !273
  %cusan_accessOff614 = sub i64 %cusan_rawPtrInt592, %cusan_alignedPtrInt608, !dbg !273
  %cusan_isInvalidLeft615 = icmp slt i64 %cusan_accessOff614, 8, !dbg !273
  %cusan_isInvalid616 = or i1 %cusan_isInvalid613, %cusan_isInvalidLeft615, !dbg !273
  %cusan_isInvalidFinal617 = or i1 %cusan_isInvalid616, %cusan_isInvalidPtr591, !dbg !273
  %cusan_isInvalidOrEpoch618 = or i1 %cusan_isInvalidFinal617, %cusan_isEpochInvalidOrPtr602, !dbg !273
  br i1 %cusan_isInvalidOrEpoch618, label %cusan_warn619, label %mem.cont620, !dbg !273, !prof !15

mem.cont620:                                      ; preds = %cusan_warn619, %mem.cont589
  store float %191, ptr %cusan_rawPtr593, align 4, !dbg !273, !tbaa !22, !cusan_instrumented !13
  br label %193, !dbg !274

193:                                              ; preds = %mem.cont620, %179
  %.reass17 = or i32 %181, %invariant.op16
  %194 = icmp slt i32 %.reass17, %3, !dbg !266
  br i1 %194, label %195, label %204, !dbg !266

195:                                              ; preds = %193
  %196 = zext nneg i32 %.reass17 to i64, !dbg !268
  %197 = getelementptr inbounds nuw float, ptr %2, i64 %196, !dbg !268
  %cusan_origPtrInt148 = ptrtoint ptr %2 to i64, !dbg !268
  %cusan_gepPtrInt149 = ptrtoint ptr %197 to i64, !dbg !268
  %cusan_isLocalShifted150 = lshr i64 %cusan_origPtrInt148, 48, !dbg !268
  %cusan_isLocal151 = and i64 %cusan_isLocalShifted150, 1, !dbg !268
  %cusan_dynOff152 = mul i64 %cusan_isLocal151, 8, !dbg !268
  %cusan_dynOff153 = add i64 %cusan_dynOff152, 41, !dbg !268
  %cusan_tagPart154 = lshr i64 %cusan_origPtrInt148, %cusan_dynOff153, !dbg !268
  %cusan_tag155 = and i64 %cusan_tagPart154, 63, !dbg !268
  %cusan_shiftBaseSize156 = add i64 %cusan_tag155, 3, !dbg !268
  %cusan_leastBits157 = xor i64 %cusan_origPtrInt148, %cusan_gepPtrInt149, !dbg !268
  %cusan_isInvalid158 = lshr i64 %cusan_leastBits157, %cusan_shiftBaseSize156, !dbg !268
  %cusan_isInvalidCmp159 = icmp ugt i64 %cusan_isInvalid158, 0, !dbg !268
  %cusan_isInvalidZExt160 = zext i1 %cusan_isInvalidCmp159 to i64, !dbg !268
  %cusan_isInvalidShifted161 = shl i64 %cusan_isInvalidZExt160, 63, !dbg !268
  %cusan_newGEPInt162 = or i64 %cusan_gepPtrInt149, %cusan_isInvalidShifted161, !dbg !268
  %cusan_newGEP163 = inttoptr i64 %cusan_newGEPInt162 to ptr, !dbg !268
  %cusan_ptrInt621 = ptrtoint ptr %cusan_newGEP163 to i64, !dbg !268
  %cusan_isInvalidPtr622 = icmp uge i64 %cusan_ptrInt621, -9223372036854775808, !dbg !268
  %cusan_rawPtrInt623 = and i64 %cusan_ptrInt621, -1152640029630136321, !dbg !268
  %cusan_rawPtr624 = inttoptr i64 %cusan_rawPtrInt623 to ptr, !dbg !268
  %cusan_isLocalShifted625 = lshr i64 %cusan_ptrInt621, 48, !dbg !268
  %cusan_isLocal626 = and i64 %cusan_isLocalShifted625, 1, !dbg !268
  %cusan_dynOff627 = mul i64 %cusan_isLocal626, 8, !dbg !268
  %cusan_dynOff628 = add i64 %cusan_dynOff627, 41, !dbg !268
  %cusan_ptrEpoch629 = lshr i64 %cusan_ptrInt621, 54, !dbg !268
  %cusan_ptrEpochCast630 = trunc i64 %cusan_ptrEpoch629 to i8, !dbg !268
  %cusan_isEpochInvalid631 = icmp ugt i8 %cusan_ptrEpochCast630, %cusan_epochRem, !dbg !268
  %cusan_isLocali1632 = trunc i64 %cusan_isLocal626 to i1, !dbg !268
  %cusan_isEpochInvalidOrPtr633 = and i1 %cusan_isEpochInvalid631, %cusan_isLocali1632, !dbg !268
  %cusan_tagPart634 = lshr i64 %cusan_ptrInt621, %cusan_dynOff628, !dbg !268
  %cusan_tag635 = and i64 %cusan_tagPart634, 63, !dbg !268
  %cusan_alignMask636 = shl i64 8, %cusan_tag635, !dbg !268
  %cusan_alignMask637 = sub i64 %cusan_alignMask636, 1, !dbg !268
  %cusan_alignMask638 = xor i64 %cusan_alignMask637, -1, !dbg !268
  %cusan_alignedPtrInt639 = and i64 %cusan_rawPtrInt623, %cusan_alignMask638, !dbg !268
  %cusan_alignedPtr640 = inttoptr i64 %cusan_alignedPtrInt639 to ptr, !dbg !268
  %cusan_exactSize641 = load i64, ptr %cusan_alignedPtr640, align 8, !dbg !268
  %cusan_bound642 = add i64 %cusan_rawPtrInt623, 4, !dbg !268
  %cusan_sizeBound643 = add i64 %cusan_alignedPtrInt639, %cusan_exactSize641, !dbg !268
  %cusan_isInvalid644 = icmp ugt i64 %cusan_bound642, %cusan_sizeBound643, !dbg !268
  %cusan_accessOff645 = sub i64 %cusan_rawPtrInt623, %cusan_alignedPtrInt639, !dbg !268
  %cusan_isInvalidLeft646 = icmp slt i64 %cusan_accessOff645, 8, !dbg !268
  %cusan_isInvalid647 = or i1 %cusan_isInvalid644, %cusan_isInvalidLeft646, !dbg !268
  %cusan_isInvalidFinal648 = or i1 %cusan_isInvalid647, %cusan_isInvalidPtr622, !dbg !268
  %cusan_isInvalidOrEpoch649 = or i1 %cusan_isInvalidFinal648, %cusan_isEpochInvalidOrPtr633, !dbg !268
  br i1 %cusan_isInvalidOrEpoch649, label %cusan_warn650, label %mem.cont651, !dbg !268, !prof !15

mem.cont651:                                      ; preds = %cusan_warn650, %195
  %198 = load float, ptr %cusan_rawPtr624, align 4, !dbg !268, !tbaa !22, !cusan_instrumented !13
  %199 = getelementptr inbounds nuw float, ptr %1, i64 %196, !dbg !269
  %cusan_origPtrInt164 = ptrtoint ptr %1 to i64, !dbg !269
  %cusan_gepPtrInt165 = ptrtoint ptr %199 to i64, !dbg !269
  %cusan_isLocalShifted166 = lshr i64 %cusan_origPtrInt164, 48, !dbg !269
  %cusan_isLocal167 = and i64 %cusan_isLocalShifted166, 1, !dbg !269
  %cusan_dynOff168 = mul i64 %cusan_isLocal167, 8, !dbg !269
  %cusan_dynOff169 = add i64 %cusan_dynOff168, 41, !dbg !269
  %cusan_tagPart170 = lshr i64 %cusan_origPtrInt164, %cusan_dynOff169, !dbg !269
  %cusan_tag171 = and i64 %cusan_tagPart170, 63, !dbg !269
  %cusan_shiftBaseSize172 = add i64 %cusan_tag171, 3, !dbg !269
  %cusan_leastBits173 = xor i64 %cusan_origPtrInt164, %cusan_gepPtrInt165, !dbg !269
  %cusan_isInvalid174 = lshr i64 %cusan_leastBits173, %cusan_shiftBaseSize172, !dbg !269
  %cusan_isInvalidCmp175 = icmp ugt i64 %cusan_isInvalid174, 0, !dbg !269
  %cusan_isInvalidZExt176 = zext i1 %cusan_isInvalidCmp175 to i64, !dbg !269
  %cusan_isInvalidShifted177 = shl i64 %cusan_isInvalidZExt176, 63, !dbg !269
  %cusan_newGEPInt178 = or i64 %cusan_gepPtrInt165, %cusan_isInvalidShifted177, !dbg !269
  %cusan_newGEP179 = inttoptr i64 %cusan_newGEPInt178 to ptr, !dbg !269
  %cusan_ptrInt652 = ptrtoint ptr %cusan_newGEP179 to i64, !dbg !269
  %cusan_isInvalidPtr653 = icmp uge i64 %cusan_ptrInt652, -9223372036854775808, !dbg !269
  %cusan_rawPtrInt654 = and i64 %cusan_ptrInt652, -1152640029630136321, !dbg !269
  %cusan_rawPtr655 = inttoptr i64 %cusan_rawPtrInt654 to ptr, !dbg !269
  %cusan_isLocalShifted656 = lshr i64 %cusan_ptrInt652, 48, !dbg !269
  %cusan_isLocal657 = and i64 %cusan_isLocalShifted656, 1, !dbg !269
  %cusan_dynOff658 = mul i64 %cusan_isLocal657, 8, !dbg !269
  %cusan_dynOff659 = add i64 %cusan_dynOff658, 41, !dbg !269
  %cusan_ptrEpoch660 = lshr i64 %cusan_ptrInt652, 54, !dbg !269
  %cusan_ptrEpochCast661 = trunc i64 %cusan_ptrEpoch660 to i8, !dbg !269
  %cusan_isEpochInvalid662 = icmp ugt i8 %cusan_ptrEpochCast661, %cusan_epochRem, !dbg !269
  %cusan_isLocali1663 = trunc i64 %cusan_isLocal657 to i1, !dbg !269
  %cusan_isEpochInvalidOrPtr664 = and i1 %cusan_isEpochInvalid662, %cusan_isLocali1663, !dbg !269
  %cusan_tagPart665 = lshr i64 %cusan_ptrInt652, %cusan_dynOff659, !dbg !269
  %cusan_tag666 = and i64 %cusan_tagPart665, 63, !dbg !269
  %cusan_alignMask667 = shl i64 8, %cusan_tag666, !dbg !269
  %cusan_alignMask668 = sub i64 %cusan_alignMask667, 1, !dbg !269
  %cusan_alignMask669 = xor i64 %cusan_alignMask668, -1, !dbg !269
  %cusan_alignedPtrInt670 = and i64 %cusan_rawPtrInt654, %cusan_alignMask669, !dbg !269
  %cusan_alignedPtr671 = inttoptr i64 %cusan_alignedPtrInt670 to ptr, !dbg !269
  %cusan_exactSize672 = load i64, ptr %cusan_alignedPtr671, align 8, !dbg !269
  %cusan_bound673 = add i64 %cusan_rawPtrInt654, 4, !dbg !269
  %cusan_sizeBound674 = add i64 %cusan_alignedPtrInt670, %cusan_exactSize672, !dbg !269
  %cusan_isInvalid675 = icmp ugt i64 %cusan_bound673, %cusan_sizeBound674, !dbg !269
  %cusan_accessOff676 = sub i64 %cusan_rawPtrInt654, %cusan_alignedPtrInt670, !dbg !269
  %cusan_isInvalidLeft677 = icmp slt i64 %cusan_accessOff676, 8, !dbg !269
  %cusan_isInvalid678 = or i1 %cusan_isInvalid675, %cusan_isInvalidLeft677, !dbg !269
  %cusan_isInvalidFinal679 = or i1 %cusan_isInvalid678, %cusan_isInvalidPtr653, !dbg !269
  %cusan_isInvalidOrEpoch680 = or i1 %cusan_isInvalidFinal679, %cusan_isEpochInvalidOrPtr664, !dbg !269
  br i1 %cusan_isInvalidOrEpoch680, label %cusan_warn681, label %mem.cont682, !dbg !269, !prof !15

mem.cont682:                                      ; preds = %cusan_warn681, %mem.cont651
  %200 = load float, ptr %cusan_rawPtr655, align 4, !dbg !269, !tbaa !22, !cusan_instrumented !13
  %201 = fmul contract float %155, %200, !dbg !270
  %202 = fmul contract float %198, %201, !dbg !271
  %203 = getelementptr inbounds nuw float, ptr %0, i64 %196, !dbg !272
  %cusan_origPtrInt180 = ptrtoint ptr %0 to i64, !dbg !273
  %cusan_gepPtrInt181 = ptrtoint ptr %203 to i64, !dbg !273
  %cusan_isLocalShifted182 = lshr i64 %cusan_origPtrInt180, 48, !dbg !273
  %cusan_isLocal183 = and i64 %cusan_isLocalShifted182, 1, !dbg !273
  %cusan_dynOff184 = mul i64 %cusan_isLocal183, 8, !dbg !273
  %cusan_dynOff185 = add i64 %cusan_dynOff184, 41, !dbg !273
  %cusan_tagPart186 = lshr i64 %cusan_origPtrInt180, %cusan_dynOff185, !dbg !273
  %cusan_tag187 = and i64 %cusan_tagPart186, 63, !dbg !273
  %cusan_shiftBaseSize188 = add i64 %cusan_tag187, 3, !dbg !273
  %cusan_leastBits189 = xor i64 %cusan_origPtrInt180, %cusan_gepPtrInt181, !dbg !273
  %cusan_isInvalid190 = lshr i64 %cusan_leastBits189, %cusan_shiftBaseSize188, !dbg !273
  %cusan_isInvalidCmp191 = icmp ugt i64 %cusan_isInvalid190, 0, !dbg !273
  %cusan_isInvalidZExt192 = zext i1 %cusan_isInvalidCmp191 to i64, !dbg !273
  %cusan_isInvalidShifted193 = shl i64 %cusan_isInvalidZExt192, 63, !dbg !273
  %cusan_newGEPInt194 = or i64 %cusan_gepPtrInt181, %cusan_isInvalidShifted193, !dbg !273
  %cusan_newGEP195 = inttoptr i64 %cusan_newGEPInt194 to ptr, !dbg !273
  %cusan_ptrInt683 = ptrtoint ptr %cusan_newGEP195 to i64, !dbg !273
  %cusan_isInvalidPtr684 = icmp uge i64 %cusan_ptrInt683, -9223372036854775808, !dbg !273
  %cusan_rawPtrInt685 = and i64 %cusan_ptrInt683, -1152640029630136321, !dbg !273
  %cusan_rawPtr686 = inttoptr i64 %cusan_rawPtrInt685 to ptr, !dbg !273
  %cusan_isLocalShifted687 = lshr i64 %cusan_ptrInt683, 48, !dbg !273
  %cusan_isLocal688 = and i64 %cusan_isLocalShifted687, 1, !dbg !273
  %cusan_dynOff689 = mul i64 %cusan_isLocal688, 8, !dbg !273
  %cusan_dynOff690 = add i64 %cusan_dynOff689, 41, !dbg !273
  %cusan_ptrEpoch691 = lshr i64 %cusan_ptrInt683, 54, !dbg !273
  %cusan_ptrEpochCast692 = trunc i64 %cusan_ptrEpoch691 to i8, !dbg !273
  %cusan_isEpochInvalid693 = icmp ugt i8 %cusan_ptrEpochCast692, %cusan_epochRem, !dbg !273
  %cusan_isLocali1694 = trunc i64 %cusan_isLocal688 to i1, !dbg !273
  %cusan_isEpochInvalidOrPtr695 = and i1 %cusan_isEpochInvalid693, %cusan_isLocali1694, !dbg !273
  %cusan_tagPart696 = lshr i64 %cusan_ptrInt683, %cusan_dynOff690, !dbg !273
  %cusan_tag697 = and i64 %cusan_tagPart696, 63, !dbg !273
  %cusan_alignMask698 = shl i64 8, %cusan_tag697, !dbg !273
  %cusan_alignMask699 = sub i64 %cusan_alignMask698, 1, !dbg !273
  %cusan_alignMask700 = xor i64 %cusan_alignMask699, -1, !dbg !273
  %cusan_alignedPtrInt701 = and i64 %cusan_rawPtrInt685, %cusan_alignMask700, !dbg !273
  %cusan_alignedPtr702 = inttoptr i64 %cusan_alignedPtrInt701 to ptr, !dbg !273
  %cusan_exactSize703 = load i64, ptr %cusan_alignedPtr702, align 8, !dbg !273
  %cusan_bound704 = add i64 %cusan_rawPtrInt685, 4, !dbg !273
  %cusan_sizeBound705 = add i64 %cusan_alignedPtrInt701, %cusan_exactSize703, !dbg !273
  %cusan_isInvalid706 = icmp ugt i64 %cusan_bound704, %cusan_sizeBound705, !dbg !273
  %cusan_accessOff707 = sub i64 %cusan_rawPtrInt685, %cusan_alignedPtrInt701, !dbg !273
  %cusan_isInvalidLeft708 = icmp slt i64 %cusan_accessOff707, 8, !dbg !273
  %cusan_isInvalid709 = or i1 %cusan_isInvalid706, %cusan_isInvalidLeft708, !dbg !273
  %cusan_isInvalidFinal710 = or i1 %cusan_isInvalid709, %cusan_isInvalidPtr684, !dbg !273
  %cusan_isInvalidOrEpoch711 = or i1 %cusan_isInvalidFinal710, %cusan_isEpochInvalidOrPtr695, !dbg !273
  br i1 %cusan_isInvalidOrEpoch711, label %cusan_warn712, label %mem.cont713, !dbg !273, !prof !15

mem.cont713:                                      ; preds = %cusan_warn712, %mem.cont682
  store float %202, ptr %cusan_rawPtr686, align 4, !dbg !273, !tbaa !22, !cusan_instrumented !13
  br label %204, !dbg !274

204:                                              ; preds = %mem.cont713, %193
  %205 = add nuw i32 %180, 2, !dbg !264
  %206 = icmp eq i32 %205, %160, !dbg !263
  br i1 %206, label %161, label %179, !dbg !263, !llvm.loop !276

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !14, !cusan_instrumented !13
  br label %mem.cont, !dbg !14

cusan_warn209:                                    ; preds = %36
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !21, !cusan_instrumented !13
  br label %mem.cont210, !dbg !21

cusan_warn216:                                    ; preds = %51
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !82, !cusan_instrumented !13
  br label %mem.cont217, !dbg !82

cusan_warn221:                                    ; preds = %58
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !91, !cusan_instrumented !13
  br label %mem.cont222, !dbg !91

cusan_warn226:                                    ; preds = %mem.cont222
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !98, !cusan_instrumented !13
  br label %mem.cont227, !dbg !98

cusan_warn231:                                    ; preds = %mem.cont227
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !103, !cusan_instrumented !13
  br label %mem.cont232, !dbg !103

cusan_warn236:                                    ; preds = %mem.cont232
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !108, !cusan_instrumented !13
  br label %mem.cont237, !dbg !108

cusan_warn241:                                    ; preds = %mem.cont237
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !113, !cusan_instrumented !13
  br label %mem.cont242, !dbg !113

cusan_warn246:                                    ; preds = %mem.cont242
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !118, !cusan_instrumented !13
  br label %mem.cont247, !dbg !118

cusan_warn251:                                    ; preds = %mem.cont247
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !123, !cusan_instrumented !13
  br label %mem.cont252, !dbg !123

cusan_warn256:                                    ; preds = %mem.cont252
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !128, !cusan_instrumented !13
  br label %mem.cont257, !dbg !128

cusan_warn261:                                    ; preds = %mem.cont257
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !133, !cusan_instrumented !13
  br label %mem.cont262, !dbg !133

cusan_warn266:                                    ; preds = %mem.cont262
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !138, !cusan_instrumented !13
  br label %mem.cont267, !dbg !138

cusan_warn271:                                    ; preds = %mem.cont267
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !143, !cusan_instrumented !13
  br label %mem.cont272, !dbg !143

cusan_warn276:                                    ; preds = %mem.cont272
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !148, !cusan_instrumented !13
  br label %mem.cont277, !dbg !148

cusan_warn281:                                    ; preds = %mem.cont277
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !153, !cusan_instrumented !13
  br label %mem.cont282, !dbg !153

cusan_warn286:                                    ; preds = %mem.cont282
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !158, !cusan_instrumented !13
  br label %mem.cont287, !dbg !158

cusan_warn291:                                    ; preds = %mem.cont287
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !163, !cusan_instrumented !13
  br label %mem.cont292, !dbg !163

cusan_warn296:                                    ; preds = %mem.cont292
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !168, !cusan_instrumented !13
  br label %mem.cont297, !dbg !168

cusan_warn301:                                    ; preds = %mem.cont297
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !173, !cusan_instrumented !13
  br label %mem.cont302, !dbg !173

cusan_warn306:                                    ; preds = %mem.cont302
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !178, !cusan_instrumented !13
  br label %mem.cont307, !dbg !178

cusan_warn311:                                    ; preds = %mem.cont307
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !183, !cusan_instrumented !13
  br label %mem.cont312, !dbg !183

cusan_warn316:                                    ; preds = %mem.cont312
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !188, !cusan_instrumented !13
  br label %mem.cont317, !dbg !188

cusan_warn321:                                    ; preds = %mem.cont317
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !193, !cusan_instrumented !13
  br label %mem.cont322, !dbg !193

cusan_warn326:                                    ; preds = %mem.cont322
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !198, !cusan_instrumented !13
  br label %mem.cont327, !dbg !198

cusan_warn331:                                    ; preds = %mem.cont327
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !203, !cusan_instrumented !13
  br label %mem.cont332, !dbg !203

cusan_warn336:                                    ; preds = %mem.cont332
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !208, !cusan_instrumented !13
  br label %mem.cont337, !dbg !208

cusan_warn341:                                    ; preds = %mem.cont337
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !213, !cusan_instrumented !13
  br label %mem.cont342, !dbg !213

cusan_warn346:                                    ; preds = %mem.cont342
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !218, !cusan_instrumented !13
  br label %mem.cont347, !dbg !218

cusan_warn351:                                    ; preds = %mem.cont347
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !223, !cusan_instrumented !13
  br label %mem.cont352, !dbg !223

cusan_warn356:                                    ; preds = %mem.cont352
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !228, !cusan_instrumented !13
  br label %mem.cont357, !dbg !228

cusan_warn361:                                    ; preds = %mem.cont357
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !233, !cusan_instrumented !13
  br label %mem.cont362, !dbg !233

cusan_warn366:                                    ; preds = %mem.cont362
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !238, !cusan_instrumented !13
  br label %mem.cont367, !dbg !238

cusan_warn371:                                    ; preds = %mem.cont367
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !243, !cusan_instrumented !13
  br label %mem.cont372, !dbg !243

cusan_warn402:                                    ; preds = %129
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !21, !cusan_instrumented !13
  br label %mem.cont403, !dbg !21

cusan_warn433:                                    ; preds = %138
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !21, !cusan_instrumented !13
  br label %mem.cont434, !dbg !21

cusan_warn464:                                    ; preds = %169
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !268, !cusan_instrumented !13
  br label %mem.cont465, !dbg !268

cusan_warn495:                                    ; preds = %mem.cont465
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !269, !cusan_instrumented !13
  br label %mem.cont496, !dbg !269

cusan_warn526:                                    ; preds = %mem.cont496
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !273, !cusan_instrumented !13
  br label %mem.cont527, !dbg !273

cusan_warn557:                                    ; preds = %184
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !268, !cusan_instrumented !13
  br label %mem.cont558, !dbg !268

cusan_warn588:                                    ; preds = %mem.cont558
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !269, !cusan_instrumented !13
  br label %mem.cont589, !dbg !269

cusan_warn619:                                    ; preds = %mem.cont589
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !273, !cusan_instrumented !13
  br label %mem.cont620, !dbg !273

cusan_warn650:                                    ; preds = %195
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !268, !cusan_instrumented !13
  br label %mem.cont651, !dbg !268

cusan_warn681:                                    ; preds = %mem.cont651
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !269, !cusan_instrumented !13
  br label %mem.cont682, !dbg !269

cusan_warn712:                                    ; preds = %mem.cont682
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !273, !cusan_instrumented !13
  br label %mem.cont713, !dbg !273
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: convergent nounwind
define dso_local void @_Z11softmax_gpuPfi(ptr noalias noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !278 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !279
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !279
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !279
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !279
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !279
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !279
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !279
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !279
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !279
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !279
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !279
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !279
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !279
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !279
  %3 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !279
  %4 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !279
  %5 = add i32 %4, %3, !dbg !279
  %6 = add i32 %cusan_tid_x, %5, !dbg !279
  %7 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !279
  %8 = mul i32 %cusan_blk_z, %7, !dbg !279
  %9 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !279
  %10 = add i32 %9, %8, !dbg !279
  %11 = add i32 %cusan_blk_x, %10, !dbg !279
  %12 = mul i32 %11, %blockSize, !dbg !279
  %13 = add i32 %6, %12, !dbg !279
  %cusan_epochIdx = urem i32 %13, 524288, !dbg !279
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !279
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !279
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !279
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !279
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !279
  %14 = add i64 %cusan_lowerV, 1, !dbg !279
  %cusan_isInvalidRight = icmp ugt i64 %14, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !279
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !279
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !279
  %cusan_isInvalid60 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !279
  br i1 %cusan_isInvalid60, label %cusan_warn, label %mem.cont, !dbg !279, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %2
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !279
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !279
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !279
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !279
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !283
  %17 = icmp slt i32 %15, %1, !dbg !286
  br i1 %17, label %18, label %22, !dbg !287

18:                                               ; preds = %mem.cont
  %19 = zext nneg i32 %15 to i64
  %20 = getelementptr inbounds nuw float, ptr %0, i64 %19
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !288
  %cusan_gepPtrInt = ptrtoint ptr %20 to i64, !dbg !288
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !288
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !288
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !288
  %cusan_dynOff11 = add i64 %cusan_dynOff, 41, !dbg !288
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff11, !dbg !288
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !288
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !288
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !288
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !288
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !288
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !288
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !288
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !288
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !288
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !288
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !288
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !288
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !288
  %cusan_isLocalShifted61 = lshr i64 %cusan_ptrInt, 48, !dbg !288
  %cusan_isLocal62 = and i64 %cusan_isLocalShifted61, 1, !dbg !288
  %cusan_dynOff63 = mul i64 %cusan_isLocal62, 8, !dbg !288
  %cusan_dynOff64 = add i64 %cusan_dynOff63, 41, !dbg !288
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !288
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !288
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !288
  %cusan_isLocali1 = trunc i64 %cusan_isLocal62 to i1, !dbg !288
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !288
  %cusan_tagPart65 = lshr i64 %cusan_ptrInt, %cusan_dynOff64, !dbg !288
  %cusan_tag66 = and i64 %cusan_tagPart65, 63, !dbg !288
  %cusan_alignMask = shl i64 8, %cusan_tag66, !dbg !288
  %cusan_alignMask67 = sub i64 %cusan_alignMask, 1, !dbg !288
  %cusan_alignMask68 = xor i64 %cusan_alignMask67, -1, !dbg !288
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask68, !dbg !288
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !288
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !288
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !288
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !288
  %cusan_isInvalid69 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !288
  %cusan_accessOff70 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !288
  %cusan_isInvalidLeft71 = icmp slt i64 %cusan_accessOff70, 8, !dbg !288
  %cusan_isInvalid72 = or i1 %cusan_isInvalid69, %cusan_isInvalidLeft71, !dbg !288
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid72, %cusan_isInvalidPtr, !dbg !288
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !288
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn73, label %mem.cont74, !dbg !288, !prof !15

mem.cont74:                                       ; preds = %cusan_warn73, %18
  %21 = load float, ptr %cusan_rawPtr, align 4, !dbg !288, !tbaa !22, !cusan_instrumented !13
  br label %22, !dbg !287

22:                                               ; preds = %mem.cont74, %mem.cont
  %23 = phi float [ %21, %mem.cont74 ], [ 0.000000e+00, %mem.cont ], !dbg !287
  %24 = add nuw nsw i32 %15, %16, !dbg !289
  %25 = icmp slt i32 %24, %1, !dbg !290
  br i1 %25, label %.preheader4.preheader, label %.loopexit5, !dbg !291

.preheader4.preheader:                            ; preds = %22
  br label %.preheader4, !dbg !291

.loopexit5.loopexit:                              ; preds = %mem.cont267
  br label %.loopexit5, !dbg !292

.loopexit5:                                       ; preds = %.loopexit5.loopexit, %22
  %26 = phi float [ %23, %22 ], [ %173, %.loopexit5.loopexit ], !dbg !297
  %27 = lshr i32 %15, 5, !dbg !292
  %28 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #12, !dbg !298, !srcloc !41
  %29 = zext nneg i32 %27 to i64, !dbg !300
  %30 = bitcast float %26 to i32, !dbg !303
  %31 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %30, i32 1, i32 31, i32 -1) #13, !dbg !316, !srcloc !319
  %32 = bitcast i32 %31 to float, !dbg !320
  %33 = icmp sgt i32 %28, 30, !dbg !321
  %34 = fcmp contract olt float %26, %32
  %35 = select contract i1 %34, float %32, float %26
  %36 = select i1 %33, float %26, float %35, !dbg !321
  %37 = bitcast float %36 to i32, !dbg !322
  %38 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %37, i32 2, i32 31, i32 -1) #13, !dbg !328, !srcloc !319
  %39 = bitcast i32 %38 to float, !dbg !330
  %40 = icmp sgt i32 %28, 29, !dbg !331
  %41 = fcmp contract olt float %36, %39
  %42 = select contract i1 %41, float %39, float %36
  %43 = select i1 %40, float %36, float %42, !dbg !331
  %44 = bitcast float %43 to i32, !dbg !332
  %45 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %44, i32 4, i32 31, i32 -1) #13, !dbg !338, !srcloc !319
  %46 = bitcast i32 %45 to float, !dbg !340
  %47 = icmp sgt i32 %28, 27, !dbg !341
  %48 = fcmp contract olt float %43, %46
  %49 = select contract i1 %48, float %46, float %43
  %50 = select i1 %47, float %43, float %49, !dbg !341
  %51 = bitcast float %50 to i32, !dbg !342
  %52 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %51, i32 8, i32 31, i32 -1) #13, !dbg !348, !srcloc !319
  %53 = bitcast i32 %52 to float, !dbg !350
  %54 = icmp sgt i32 %28, 23, !dbg !351
  %55 = fcmp contract olt float %50, %53
  %56 = select contract i1 %55, float %53, float %50
  %57 = select i1 %54, float %50, float %56, !dbg !351
  %58 = bitcast float %57 to i32, !dbg !352
  %59 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %58, i32 16, i32 31, i32 -1) #13, !dbg !358, !srcloc !319
  %60 = bitcast i32 %59 to float, !dbg !360
  %61 = icmp sgt i32 %28, 15, !dbg !361
  %62 = fcmp contract olt float %57, %60
  %63 = select contract i1 %62, float %60, float %57
  %64 = select i1 %61, float %57, float %63, !dbg !361
  %65 = icmp eq i32 %28, 0, !dbg !362
  br i1 %65, label %66, label %69, !dbg !362

66:                                               ; preds = %.loopexit5
  %67 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 32), i64 %29
  %cusan_lowerV75 = ptrtoint ptr %67 to i64, !dbg !365
  %68 = add i64 %cusan_lowerV75, 4, !dbg !365
  %cusan_isInvalidRight76 = icmp ugt i64 %68, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !365
  %cusan_accessOff77 = sub i64 %cusan_lowerV75, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), !dbg !365
  %cusan_isInvalidLeft78 = icmp slt i64 %cusan_accessOff77, 0, !dbg !365
  %cusan_isInvalid79 = or i1 %cusan_isInvalidRight76, %cusan_isInvalidLeft78, !dbg !365
  br i1 %cusan_isInvalid79, label %cusan_warn80, label %mem.cont81, !dbg !365, !prof !15

mem.cont81:                                       ; preds = %cusan_warn80, %66
  store float %63, ptr %67, align 4, !dbg !365, !tbaa !22
  br label %69, !dbg !367

69:                                               ; preds = %mem.cont81, %.loopexit5
  tail call void @llvm.nvvm.barrier0(), !dbg !368
  %70 = icmp eq i32 %15, 0, !dbg !370
  br i1 %70, label %71, label %165, !dbg !370

71:                                               ; preds = %69
  %cusan_isInvalidRight82 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !371
  %cusan_isInvalidLeft83 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !371
  %cusan_isInvalid84 = or i1 %cusan_isInvalidRight82, %cusan_isInvalidLeft83, !dbg !371
  br i1 %cusan_isInvalid84, label %cusan_warn85, label %mem.cont86, !dbg !371, !prof !15

mem.cont86:                                       ; preds = %cusan_warn85, %71
  %72 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36), align 4, !dbg !371, !tbaa !22
  %73 = fcmp contract ogt float %72, %64, !dbg !374
  %74 = select contract i1 %73, float %72, float %64, !dbg !374
  %cusan_isInvalidRight87 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !378
  %cusan_isInvalidLeft88 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !378
  %cusan_isInvalid89 = or i1 %cusan_isInvalidRight87, %cusan_isInvalidLeft88, !dbg !378
  br i1 %cusan_isInvalid89, label %cusan_warn90, label %mem.cont91, !dbg !378, !prof !15

mem.cont91:                                       ; preds = %cusan_warn90, %mem.cont86
  %75 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40), align 4, !dbg !378, !tbaa !22
  %76 = fcmp contract ogt float %75, %74, !dbg !381
  %77 = select contract i1 %76, float %75, float %74, !dbg !381
  %cusan_isInvalidRight92 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !383
  %cusan_isInvalidLeft93 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !383
  %cusan_isInvalid94 = or i1 %cusan_isInvalidRight92, %cusan_isInvalidLeft93, !dbg !383
  br i1 %cusan_isInvalid94, label %cusan_warn95, label %mem.cont96, !dbg !383, !prof !15

mem.cont96:                                       ; preds = %cusan_warn95, %mem.cont91
  %78 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44), align 4, !dbg !383, !tbaa !22
  %79 = fcmp contract ogt float %78, %77, !dbg !386
  %80 = select contract i1 %79, float %78, float %77, !dbg !386
  %cusan_isInvalidRight97 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !388
  %cusan_isInvalidLeft98 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !388
  %cusan_isInvalid99 = or i1 %cusan_isInvalidRight97, %cusan_isInvalidLeft98, !dbg !388
  br i1 %cusan_isInvalid99, label %cusan_warn100, label %mem.cont101, !dbg !388, !prof !15

mem.cont101:                                      ; preds = %cusan_warn100, %mem.cont96
  %81 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48), align 4, !dbg !388, !tbaa !22
  %82 = fcmp contract ogt float %81, %80, !dbg !391
  %83 = select contract i1 %82, float %81, float %80, !dbg !391
  %cusan_isInvalidRight102 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !393
  %cusan_isInvalidLeft103 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !393
  %cusan_isInvalid104 = or i1 %cusan_isInvalidRight102, %cusan_isInvalidLeft103, !dbg !393
  br i1 %cusan_isInvalid104, label %cusan_warn105, label %mem.cont106, !dbg !393, !prof !15

mem.cont106:                                      ; preds = %cusan_warn105, %mem.cont101
  %84 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52), align 4, !dbg !393, !tbaa !22
  %85 = fcmp contract ogt float %84, %83, !dbg !396
  %86 = select contract i1 %85, float %84, float %83, !dbg !396
  %cusan_isInvalidRight107 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !398
  %cusan_isInvalidLeft108 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !398
  %cusan_isInvalid109 = or i1 %cusan_isInvalidRight107, %cusan_isInvalidLeft108, !dbg !398
  br i1 %cusan_isInvalid109, label %cusan_warn110, label %mem.cont111, !dbg !398, !prof !15

mem.cont111:                                      ; preds = %cusan_warn110, %mem.cont106
  %87 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56), align 4, !dbg !398, !tbaa !22
  %88 = fcmp contract ogt float %87, %86, !dbg !401
  %89 = select contract i1 %88, float %87, float %86, !dbg !401
  %cusan_isInvalidRight112 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !403
  %cusan_isInvalidLeft113 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !403
  %cusan_isInvalid114 = or i1 %cusan_isInvalidRight112, %cusan_isInvalidLeft113, !dbg !403
  br i1 %cusan_isInvalid114, label %cusan_warn115, label %mem.cont116, !dbg !403, !prof !15

mem.cont116:                                      ; preds = %cusan_warn115, %mem.cont111
  %90 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60), align 4, !dbg !403, !tbaa !22
  %91 = fcmp contract ogt float %90, %89, !dbg !406
  %92 = select contract i1 %91, float %90, float %89, !dbg !406
  %cusan_isInvalidRight117 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !408
  %cusan_isInvalidLeft118 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !408
  %cusan_isInvalid119 = or i1 %cusan_isInvalidRight117, %cusan_isInvalidLeft118, !dbg !408
  br i1 %cusan_isInvalid119, label %cusan_warn120, label %mem.cont121, !dbg !408, !prof !15

mem.cont121:                                      ; preds = %cusan_warn120, %mem.cont116
  %93 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64), align 4, !dbg !408, !tbaa !22
  %94 = fcmp contract ogt float %93, %92, !dbg !411
  %95 = select contract i1 %94, float %93, float %92, !dbg !411
  %cusan_isInvalidRight122 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !413
  %cusan_isInvalidLeft123 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !413
  %cusan_isInvalid124 = or i1 %cusan_isInvalidRight122, %cusan_isInvalidLeft123, !dbg !413
  br i1 %cusan_isInvalid124, label %cusan_warn125, label %mem.cont126, !dbg !413, !prof !15

mem.cont126:                                      ; preds = %cusan_warn125, %mem.cont121
  %96 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68), align 4, !dbg !413, !tbaa !22
  %97 = fcmp contract ogt float %96, %95, !dbg !416
  %98 = select contract i1 %97, float %96, float %95, !dbg !416
  %cusan_isInvalidRight127 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !418
  %cusan_isInvalidLeft128 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !418
  %cusan_isInvalid129 = or i1 %cusan_isInvalidRight127, %cusan_isInvalidLeft128, !dbg !418
  br i1 %cusan_isInvalid129, label %cusan_warn130, label %mem.cont131, !dbg !418, !prof !15

mem.cont131:                                      ; preds = %cusan_warn130, %mem.cont126
  %99 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72), align 4, !dbg !418, !tbaa !22
  %100 = fcmp contract ogt float %99, %98, !dbg !421
  %101 = select contract i1 %100, float %99, float %98, !dbg !421
  %cusan_isInvalidRight132 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !423
  %cusan_isInvalidLeft133 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !423
  %cusan_isInvalid134 = or i1 %cusan_isInvalidRight132, %cusan_isInvalidLeft133, !dbg !423
  br i1 %cusan_isInvalid134, label %cusan_warn135, label %mem.cont136, !dbg !423, !prof !15

mem.cont136:                                      ; preds = %cusan_warn135, %mem.cont131
  %102 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76), align 4, !dbg !423, !tbaa !22
  %103 = fcmp contract ogt float %102, %101, !dbg !426
  %104 = select contract i1 %103, float %102, float %101, !dbg !426
  %cusan_isInvalidRight137 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !428
  %cusan_isInvalidLeft138 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !428
  %cusan_isInvalid139 = or i1 %cusan_isInvalidRight137, %cusan_isInvalidLeft138, !dbg !428
  br i1 %cusan_isInvalid139, label %cusan_warn140, label %mem.cont141, !dbg !428, !prof !15

mem.cont141:                                      ; preds = %cusan_warn140, %mem.cont136
  %105 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80), align 4, !dbg !428, !tbaa !22
  %106 = fcmp contract ogt float %105, %104, !dbg !431
  %107 = select contract i1 %106, float %105, float %104, !dbg !431
  %cusan_isInvalidRight142 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !433
  %cusan_isInvalidLeft143 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !433
  %cusan_isInvalid144 = or i1 %cusan_isInvalidRight142, %cusan_isInvalidLeft143, !dbg !433
  br i1 %cusan_isInvalid144, label %cusan_warn145, label %mem.cont146, !dbg !433, !prof !15

mem.cont146:                                      ; preds = %cusan_warn145, %mem.cont141
  %108 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84), align 4, !dbg !433, !tbaa !22
  %109 = fcmp contract ogt float %108, %107, !dbg !436
  %110 = select contract i1 %109, float %108, float %107, !dbg !436
  %cusan_isInvalidRight147 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !438
  %cusan_isInvalidLeft148 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !438
  %cusan_isInvalid149 = or i1 %cusan_isInvalidRight147, %cusan_isInvalidLeft148, !dbg !438
  br i1 %cusan_isInvalid149, label %cusan_warn150, label %mem.cont151, !dbg !438, !prof !15

mem.cont151:                                      ; preds = %cusan_warn150, %mem.cont146
  %111 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88), align 4, !dbg !438, !tbaa !22
  %112 = fcmp contract ogt float %111, %110, !dbg !441
  %113 = select contract i1 %112, float %111, float %110, !dbg !441
  %cusan_isInvalidRight152 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !443
  %cusan_isInvalidLeft153 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !443
  %cusan_isInvalid154 = or i1 %cusan_isInvalidRight152, %cusan_isInvalidLeft153, !dbg !443
  br i1 %cusan_isInvalid154, label %cusan_warn155, label %mem.cont156, !dbg !443, !prof !15

mem.cont156:                                      ; preds = %cusan_warn155, %mem.cont151
  %114 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92), align 4, !dbg !443, !tbaa !22
  %115 = fcmp contract ogt float %114, %113, !dbg !446
  %116 = select contract i1 %115, float %114, float %113, !dbg !446
  %cusan_isInvalidRight157 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !448
  %cusan_isInvalidLeft158 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !448
  %cusan_isInvalid159 = or i1 %cusan_isInvalidRight157, %cusan_isInvalidLeft158, !dbg !448
  br i1 %cusan_isInvalid159, label %cusan_warn160, label %mem.cont161, !dbg !448, !prof !15

mem.cont161:                                      ; preds = %cusan_warn160, %mem.cont156
  %117 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96), align 4, !dbg !448, !tbaa !22
  %118 = fcmp contract ogt float %117, %116, !dbg !451
  %119 = select contract i1 %118, float %117, float %116, !dbg !451
  %cusan_isInvalidRight162 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !453
  %cusan_isInvalidLeft163 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !453
  %cusan_isInvalid164 = or i1 %cusan_isInvalidRight162, %cusan_isInvalidLeft163, !dbg !453
  br i1 %cusan_isInvalid164, label %cusan_warn165, label %mem.cont166, !dbg !453, !prof !15

mem.cont166:                                      ; preds = %cusan_warn165, %mem.cont161
  %120 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100), align 4, !dbg !453, !tbaa !22
  %121 = fcmp contract ogt float %120, %119, !dbg !456
  %122 = select contract i1 %121, float %120, float %119, !dbg !456
  %cusan_isInvalidRight167 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !458
  %cusan_isInvalidLeft168 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !458
  %cusan_isInvalid169 = or i1 %cusan_isInvalidRight167, %cusan_isInvalidLeft168, !dbg !458
  br i1 %cusan_isInvalid169, label %cusan_warn170, label %mem.cont171, !dbg !458, !prof !15

mem.cont171:                                      ; preds = %cusan_warn170, %mem.cont166
  %123 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104), align 4, !dbg !458, !tbaa !22
  %124 = fcmp contract ogt float %123, %122, !dbg !461
  %125 = select contract i1 %124, float %123, float %122, !dbg !461
  %cusan_isInvalidRight172 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !463
  %cusan_isInvalidLeft173 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !463
  %cusan_isInvalid174 = or i1 %cusan_isInvalidRight172, %cusan_isInvalidLeft173, !dbg !463
  br i1 %cusan_isInvalid174, label %cusan_warn175, label %mem.cont176, !dbg !463, !prof !15

mem.cont176:                                      ; preds = %cusan_warn175, %mem.cont171
  %126 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108), align 4, !dbg !463, !tbaa !22
  %127 = fcmp contract ogt float %126, %125, !dbg !466
  %128 = select contract i1 %127, float %126, float %125, !dbg !466
  %cusan_isInvalidRight177 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !468
  %cusan_isInvalidLeft178 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !468
  %cusan_isInvalid179 = or i1 %cusan_isInvalidRight177, %cusan_isInvalidLeft178, !dbg !468
  br i1 %cusan_isInvalid179, label %cusan_warn180, label %mem.cont181, !dbg !468, !prof !15

mem.cont181:                                      ; preds = %cusan_warn180, %mem.cont176
  %129 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112), align 4, !dbg !468, !tbaa !22
  %130 = fcmp contract ogt float %129, %128, !dbg !471
  %131 = select contract i1 %130, float %129, float %128, !dbg !471
  %cusan_isInvalidRight182 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !473
  %cusan_isInvalidLeft183 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !473
  %cusan_isInvalid184 = or i1 %cusan_isInvalidRight182, %cusan_isInvalidLeft183, !dbg !473
  br i1 %cusan_isInvalid184, label %cusan_warn185, label %mem.cont186, !dbg !473, !prof !15

mem.cont186:                                      ; preds = %cusan_warn185, %mem.cont181
  %132 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116), align 4, !dbg !473, !tbaa !22
  %133 = fcmp contract ogt float %132, %131, !dbg !476
  %134 = select contract i1 %133, float %132, float %131, !dbg !476
  %cusan_isInvalidRight187 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !478
  %cusan_isInvalidLeft188 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !478
  %cusan_isInvalid189 = or i1 %cusan_isInvalidRight187, %cusan_isInvalidLeft188, !dbg !478
  br i1 %cusan_isInvalid189, label %cusan_warn190, label %mem.cont191, !dbg !478, !prof !15

mem.cont191:                                      ; preds = %cusan_warn190, %mem.cont186
  %135 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120), align 4, !dbg !478, !tbaa !22
  %136 = fcmp contract ogt float %135, %134, !dbg !481
  %137 = select contract i1 %136, float %135, float %134, !dbg !481
  %cusan_isInvalidRight192 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !483
  %cusan_isInvalidLeft193 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !483
  %cusan_isInvalid194 = or i1 %cusan_isInvalidRight192, %cusan_isInvalidLeft193, !dbg !483
  br i1 %cusan_isInvalid194, label %cusan_warn195, label %mem.cont196, !dbg !483, !prof !15

mem.cont196:                                      ; preds = %cusan_warn195, %mem.cont191
  %138 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124), align 4, !dbg !483, !tbaa !22
  %139 = fcmp contract ogt float %138, %137, !dbg !486
  %140 = select contract i1 %139, float %138, float %137, !dbg !486
  %cusan_isInvalidRight197 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !488
  %cusan_isInvalidLeft198 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !488
  %cusan_isInvalid199 = or i1 %cusan_isInvalidRight197, %cusan_isInvalidLeft198, !dbg !488
  br i1 %cusan_isInvalid199, label %cusan_warn200, label %mem.cont201, !dbg !488, !prof !15

mem.cont201:                                      ; preds = %cusan_warn200, %mem.cont196
  %141 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128), align 4, !dbg !488, !tbaa !22
  %142 = fcmp contract ogt float %141, %140, !dbg !491
  %143 = select contract i1 %142, float %141, float %140, !dbg !491
  %cusan_isInvalidRight202 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !493
  %cusan_isInvalidLeft203 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !493
  %cusan_isInvalid204 = or i1 %cusan_isInvalidRight202, %cusan_isInvalidLeft203, !dbg !493
  br i1 %cusan_isInvalid204, label %cusan_warn205, label %mem.cont206, !dbg !493, !prof !15

mem.cont206:                                      ; preds = %cusan_warn205, %mem.cont201
  %144 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132), align 4, !dbg !493, !tbaa !22
  %145 = fcmp contract ogt float %144, %143, !dbg !496
  %146 = select contract i1 %145, float %144, float %143, !dbg !496
  %cusan_isInvalidRight207 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !498
  %cusan_isInvalidLeft208 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !498
  %cusan_isInvalid209 = or i1 %cusan_isInvalidRight207, %cusan_isInvalidLeft208, !dbg !498
  br i1 %cusan_isInvalid209, label %cusan_warn210, label %mem.cont211, !dbg !498, !prof !15

mem.cont211:                                      ; preds = %cusan_warn210, %mem.cont206
  %147 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136), align 4, !dbg !498, !tbaa !22
  %148 = fcmp contract ogt float %147, %146, !dbg !501
  %149 = select contract i1 %148, float %147, float %146, !dbg !501
  %cusan_isInvalidRight212 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !503
  %cusan_isInvalidLeft213 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !503
  %cusan_isInvalid214 = or i1 %cusan_isInvalidRight212, %cusan_isInvalidLeft213, !dbg !503
  br i1 %cusan_isInvalid214, label %cusan_warn215, label %mem.cont216, !dbg !503, !prof !15

mem.cont216:                                      ; preds = %cusan_warn215, %mem.cont211
  %150 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140), align 4, !dbg !503, !tbaa !22
  %151 = fcmp contract ogt float %150, %149, !dbg !506
  %152 = select contract i1 %151, float %150, float %149, !dbg !506
  %cusan_isInvalidRight217 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !508
  %cusan_isInvalidLeft218 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !508
  %cusan_isInvalid219 = or i1 %cusan_isInvalidRight217, %cusan_isInvalidLeft218, !dbg !508
  br i1 %cusan_isInvalid219, label %cusan_warn220, label %mem.cont221, !dbg !508, !prof !15

mem.cont221:                                      ; preds = %cusan_warn220, %mem.cont216
  %153 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144), align 4, !dbg !508, !tbaa !22
  %154 = fcmp contract ogt float %153, %152, !dbg !511
  %155 = select contract i1 %154, float %153, float %152, !dbg !511
  %cusan_isInvalidRight222 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !513
  %cusan_isInvalidLeft223 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !513
  %cusan_isInvalid224 = or i1 %cusan_isInvalidRight222, %cusan_isInvalidLeft223, !dbg !513
  br i1 %cusan_isInvalid224, label %cusan_warn225, label %mem.cont226, !dbg !513, !prof !15

mem.cont226:                                      ; preds = %cusan_warn225, %mem.cont221
  %156 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148), align 4, !dbg !513, !tbaa !22
  %157 = fcmp contract ogt float %156, %155, !dbg !516
  %158 = select contract i1 %157, float %156, float %155, !dbg !516
  %cusan_isInvalidRight227 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !518
  %cusan_isInvalidLeft228 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !518
  %cusan_isInvalid229 = or i1 %cusan_isInvalidRight227, %cusan_isInvalidLeft228, !dbg !518
  br i1 %cusan_isInvalid229, label %cusan_warn230, label %mem.cont231, !dbg !518, !prof !15

mem.cont231:                                      ; preds = %cusan_warn230, %mem.cont226
  %159 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152), align 4, !dbg !518, !tbaa !22
  %160 = fcmp contract ogt float %159, %158, !dbg !521
  %161 = select contract i1 %160, float %159, float %158, !dbg !521
  %cusan_isInvalidRight232 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !523
  %cusan_isInvalidLeft233 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !523
  %cusan_isInvalid234 = or i1 %cusan_isInvalidRight232, %cusan_isInvalidLeft233, !dbg !523
  br i1 %cusan_isInvalid234, label %cusan_warn235, label %mem.cont236, !dbg !523, !prof !15

mem.cont236:                                      ; preds = %cusan_warn235, %mem.cont231
  %162 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156), align 4, !dbg !523, !tbaa !22
  %163 = fcmp contract ogt float %162, %161, !dbg !526
  %164 = select contract i1 %163, float %162, float %161, !dbg !526
  br label %165, !dbg !528

165:                                              ; preds = %mem.cont236, %69
  %166 = phi float [ %164, %mem.cont236 ], [ %64, %69 ]
  br i1 %70, label %176, label %177, !dbg !529

.preheader4:                                      ; preds = %.preheader4.preheader, %mem.cont267
  %167 = phi i32 [ %174, %mem.cont267 ], [ %24, %.preheader4.preheader ]
  %168 = phi float [ %173, %mem.cont267 ], [ %23, %.preheader4.preheader ]
  %169 = zext nneg i32 %167 to i64, !dbg !530
  %170 = getelementptr inbounds nuw float, ptr %0, i64 %169, !dbg !530
  %cusan_origPtrInt12 = ptrtoint ptr %0 to i64, !dbg !530
  %cusan_gepPtrInt13 = ptrtoint ptr %170 to i64, !dbg !530
  %cusan_isLocalShifted14 = lshr i64 %cusan_origPtrInt12, 48, !dbg !530
  %cusan_isLocal15 = and i64 %cusan_isLocalShifted14, 1, !dbg !530
  %cusan_dynOff16 = mul i64 %cusan_isLocal15, 8, !dbg !530
  %cusan_dynOff17 = add i64 %cusan_dynOff16, 41, !dbg !530
  %cusan_tagPart18 = lshr i64 %cusan_origPtrInt12, %cusan_dynOff17, !dbg !530
  %cusan_tag19 = and i64 %cusan_tagPart18, 63, !dbg !530
  %cusan_shiftBaseSize20 = add i64 %cusan_tag19, 3, !dbg !530
  %cusan_leastBits21 = xor i64 %cusan_origPtrInt12, %cusan_gepPtrInt13, !dbg !530
  %cusan_isInvalid22 = lshr i64 %cusan_leastBits21, %cusan_shiftBaseSize20, !dbg !530
  %cusan_isInvalidCmp23 = icmp ugt i64 %cusan_isInvalid22, 0, !dbg !530
  %cusan_isInvalidZExt24 = zext i1 %cusan_isInvalidCmp23 to i64, !dbg !530
  %cusan_isInvalidShifted25 = shl i64 %cusan_isInvalidZExt24, 63, !dbg !530
  %cusan_newGEPInt26 = or i64 %cusan_gepPtrInt13, %cusan_isInvalidShifted25, !dbg !530
  %cusan_newGEP27 = inttoptr i64 %cusan_newGEPInt26 to ptr, !dbg !530
  %cusan_ptrInt237 = ptrtoint ptr %cusan_newGEP27 to i64, !dbg !530
  %cusan_isInvalidPtr238 = icmp uge i64 %cusan_ptrInt237, -9223372036854775808, !dbg !530
  %cusan_rawPtrInt239 = and i64 %cusan_ptrInt237, -1152640029630136321, !dbg !530
  %cusan_rawPtr240 = inttoptr i64 %cusan_rawPtrInt239 to ptr, !dbg !530
  %cusan_isLocalShifted241 = lshr i64 %cusan_ptrInt237, 48, !dbg !530
  %cusan_isLocal242 = and i64 %cusan_isLocalShifted241, 1, !dbg !530
  %cusan_dynOff243 = mul i64 %cusan_isLocal242, 8, !dbg !530
  %cusan_dynOff244 = add i64 %cusan_dynOff243, 41, !dbg !530
  %cusan_ptrEpoch245 = lshr i64 %cusan_ptrInt237, 54, !dbg !530
  %cusan_ptrEpochCast246 = trunc i64 %cusan_ptrEpoch245 to i8, !dbg !530
  %cusan_isEpochInvalid247 = icmp ugt i8 %cusan_ptrEpochCast246, %cusan_epochRem, !dbg !530
  %cusan_isLocali1248 = trunc i64 %cusan_isLocal242 to i1, !dbg !530
  %cusan_isEpochInvalidOrPtr249 = and i1 %cusan_isEpochInvalid247, %cusan_isLocali1248, !dbg !530
  %cusan_tagPart250 = lshr i64 %cusan_ptrInt237, %cusan_dynOff244, !dbg !530
  %cusan_tag251 = and i64 %cusan_tagPart250, 63, !dbg !530
  %cusan_alignMask252 = shl i64 8, %cusan_tag251, !dbg !530
  %cusan_alignMask253 = sub i64 %cusan_alignMask252, 1, !dbg !530
  %cusan_alignMask254 = xor i64 %cusan_alignMask253, -1, !dbg !530
  %cusan_alignedPtrInt255 = and i64 %cusan_rawPtrInt239, %cusan_alignMask254, !dbg !530
  %cusan_alignedPtr256 = inttoptr i64 %cusan_alignedPtrInt255 to ptr, !dbg !530
  %cusan_exactSize257 = load i64, ptr %cusan_alignedPtr256, align 8, !dbg !530
  %cusan_bound258 = add i64 %cusan_rawPtrInt239, 4, !dbg !530
  %cusan_sizeBound259 = add i64 %cusan_alignedPtrInt255, %cusan_exactSize257, !dbg !530
  %cusan_isInvalid260 = icmp ugt i64 %cusan_bound258, %cusan_sizeBound259, !dbg !530
  %cusan_accessOff261 = sub i64 %cusan_rawPtrInt239, %cusan_alignedPtrInt255, !dbg !530
  %cusan_isInvalidLeft262 = icmp slt i64 %cusan_accessOff261, 8, !dbg !530
  %cusan_isInvalid263 = or i1 %cusan_isInvalid260, %cusan_isInvalidLeft262, !dbg !530
  %cusan_isInvalidFinal264 = or i1 %cusan_isInvalid263, %cusan_isInvalidPtr238, !dbg !530
  %cusan_isInvalidOrEpoch265 = or i1 %cusan_isInvalidFinal264, %cusan_isEpochInvalidOrPtr249, !dbg !530
  br i1 %cusan_isInvalidOrEpoch265, label %cusan_warn266, label %mem.cont267, !dbg !530, !prof !15

mem.cont267:                                      ; preds = %cusan_warn266, %.preheader4
  %171 = load float, ptr %cusan_rawPtr240, align 4, !dbg !530, !tbaa !22, !cusan_instrumented !13
  %172 = fcmp contract ogt float %171, %168, !dbg !531
  %173 = select i1 %172, float %171, float %168, !dbg !531
  %174 = add nuw nsw i32 %167, %16, !dbg !289
  %175 = icmp slt i32 %174, %1, !dbg !290
  br i1 %175, label %.preheader4, label %.loopexit5.loopexit, !dbg !291, !llvm.loop !532

176:                                              ; preds = %165
  store float %166, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !534, !tbaa !22
  br label %177, !dbg !535

177:                                              ; preds = %176, %165
  tail call void @llvm.nvvm.barrier0(), !dbg !536
  %178 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !537, !tbaa !22
  br i1 %17, label %.preheader2.preheader, label %.loopexit3, !dbg !538

.preheader2.preheader:                            ; preds = %177
  br label %.preheader2, !dbg !538

.loopexit3.loopexit:                              ; preds = %mem.cont491
  br label %.loopexit3, !dbg !539

.loopexit3:                                       ; preds = %.loopexit3.loopexit, %177
  %179 = phi float [ 0.000000e+00, %177 ], [ %274, %.loopexit3.loopexit ], !dbg !297
  %180 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #12, !dbg !539, !srcloc !41
  %181 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %179, i32 1, i32 31, float %179, i32 -1) #13, !dbg !544, !srcloc !56
  %182 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %181, i32 2, i32 31, float %181, i32 -1) #13, !dbg !551, !srcloc !56
  %183 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %182, i32 4, i32 31, float %182, i32 -1) #13, !dbg !555, !srcloc !56
  %184 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %183, i32 8, i32 31, float %183, i32 -1) #13, !dbg !559, !srcloc !56
  %185 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %184, i32 16, i32 31, float %184, i32 -1) #13, !dbg !563, !srcloc !56
  %186 = icmp eq i32 %180, 0, !dbg !567
  br i1 %186, label %187, label %190, !dbg !567

187:                                              ; preds = %.loopexit3
  %188 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 32), i64 %29
  %cusan_lowerV268 = ptrtoint ptr %188 to i64, !dbg !569
  %189 = add i64 %cusan_lowerV268, 4, !dbg !569
  %cusan_isInvalidRight269 = icmp ugt i64 %189, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !569
  %cusan_accessOff270 = sub i64 %cusan_lowerV268, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), !dbg !569
  %cusan_isInvalidLeft271 = icmp slt i64 %cusan_accessOff270, 0, !dbg !569
  %cusan_isInvalid272 = or i1 %cusan_isInvalidRight269, %cusan_isInvalidLeft271, !dbg !569
  br i1 %cusan_isInvalid272, label %cusan_warn273, label %mem.cont274, !dbg !569, !prof !15

mem.cont274:                                      ; preds = %cusan_warn273, %187
  store float %185, ptr %188, align 4, !dbg !569, !tbaa !22
  br label %190, !dbg !571

190:                                              ; preds = %mem.cont274, %.loopexit3
  tail call void @llvm.nvvm.barrier0(), !dbg !572
  br i1 %70, label %191, label %254, !dbg !574

191:                                              ; preds = %190
  %cusan_isInvalidRight275 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !575
  %cusan_isInvalidLeft276 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !575
  %cusan_isInvalid277 = or i1 %cusan_isInvalidRight275, %cusan_isInvalidLeft276, !dbg !575
  br i1 %cusan_isInvalid277, label %cusan_warn278, label %mem.cont279, !dbg !575, !prof !15

mem.cont279:                                      ; preds = %cusan_warn278, %191
  %192 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36), align 4, !dbg !575, !tbaa !22
  %193 = fadd contract float %185, %192, !dbg !577
  %cusan_isInvalidRight280 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !579
  %cusan_isInvalidLeft281 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !579
  %cusan_isInvalid282 = or i1 %cusan_isInvalidRight280, %cusan_isInvalidLeft281, !dbg !579
  br i1 %cusan_isInvalid282, label %cusan_warn283, label %mem.cont284, !dbg !579, !prof !15

mem.cont284:                                      ; preds = %cusan_warn283, %mem.cont279
  %194 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40), align 4, !dbg !579, !tbaa !22
  %195 = fadd contract float %193, %194, !dbg !581
  %cusan_isInvalidRight285 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !583
  %cusan_isInvalidLeft286 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !583
  %cusan_isInvalid287 = or i1 %cusan_isInvalidRight285, %cusan_isInvalidLeft286, !dbg !583
  br i1 %cusan_isInvalid287, label %cusan_warn288, label %mem.cont289, !dbg !583, !prof !15

mem.cont289:                                      ; preds = %cusan_warn288, %mem.cont284
  %196 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44), align 4, !dbg !583, !tbaa !22
  %197 = fadd contract float %195, %196, !dbg !585
  %cusan_isInvalidRight290 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !587
  %cusan_isInvalidLeft291 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !587
  %cusan_isInvalid292 = or i1 %cusan_isInvalidRight290, %cusan_isInvalidLeft291, !dbg !587
  br i1 %cusan_isInvalid292, label %cusan_warn293, label %mem.cont294, !dbg !587, !prof !15

mem.cont294:                                      ; preds = %cusan_warn293, %mem.cont289
  %198 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48), align 4, !dbg !587, !tbaa !22
  %199 = fadd contract float %197, %198, !dbg !589
  %cusan_isInvalidRight295 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !591
  %cusan_isInvalidLeft296 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !591
  %cusan_isInvalid297 = or i1 %cusan_isInvalidRight295, %cusan_isInvalidLeft296, !dbg !591
  br i1 %cusan_isInvalid297, label %cusan_warn298, label %mem.cont299, !dbg !591, !prof !15

mem.cont299:                                      ; preds = %cusan_warn298, %mem.cont294
  %200 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52), align 4, !dbg !591, !tbaa !22
  %201 = fadd contract float %199, %200, !dbg !593
  %cusan_isInvalidRight300 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !595
  %cusan_isInvalidLeft301 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !595
  %cusan_isInvalid302 = or i1 %cusan_isInvalidRight300, %cusan_isInvalidLeft301, !dbg !595
  br i1 %cusan_isInvalid302, label %cusan_warn303, label %mem.cont304, !dbg !595, !prof !15

mem.cont304:                                      ; preds = %cusan_warn303, %mem.cont299
  %202 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56), align 4, !dbg !595, !tbaa !22
  %203 = fadd contract float %201, %202, !dbg !597
  %cusan_isInvalidRight305 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !599
  %cusan_isInvalidLeft306 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !599
  %cusan_isInvalid307 = or i1 %cusan_isInvalidRight305, %cusan_isInvalidLeft306, !dbg !599
  br i1 %cusan_isInvalid307, label %cusan_warn308, label %mem.cont309, !dbg !599, !prof !15

mem.cont309:                                      ; preds = %cusan_warn308, %mem.cont304
  %204 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60), align 4, !dbg !599, !tbaa !22
  %205 = fadd contract float %203, %204, !dbg !601
  %cusan_isInvalidRight310 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !603
  %cusan_isInvalidLeft311 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !603
  %cusan_isInvalid312 = or i1 %cusan_isInvalidRight310, %cusan_isInvalidLeft311, !dbg !603
  br i1 %cusan_isInvalid312, label %cusan_warn313, label %mem.cont314, !dbg !603, !prof !15

mem.cont314:                                      ; preds = %cusan_warn313, %mem.cont309
  %206 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64), align 4, !dbg !603, !tbaa !22
  %207 = fadd contract float %205, %206, !dbg !605
  %cusan_isInvalidRight315 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !607
  %cusan_isInvalidLeft316 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !607
  %cusan_isInvalid317 = or i1 %cusan_isInvalidRight315, %cusan_isInvalidLeft316, !dbg !607
  br i1 %cusan_isInvalid317, label %cusan_warn318, label %mem.cont319, !dbg !607, !prof !15

mem.cont319:                                      ; preds = %cusan_warn318, %mem.cont314
  %208 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68), align 4, !dbg !607, !tbaa !22
  %209 = fadd contract float %207, %208, !dbg !609
  %cusan_isInvalidRight320 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !611
  %cusan_isInvalidLeft321 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !611
  %cusan_isInvalid322 = or i1 %cusan_isInvalidRight320, %cusan_isInvalidLeft321, !dbg !611
  br i1 %cusan_isInvalid322, label %cusan_warn323, label %mem.cont324, !dbg !611, !prof !15

mem.cont324:                                      ; preds = %cusan_warn323, %mem.cont319
  %210 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72), align 4, !dbg !611, !tbaa !22
  %211 = fadd contract float %209, %210, !dbg !613
  %cusan_isInvalidRight325 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !615
  %cusan_isInvalidLeft326 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !615
  %cusan_isInvalid327 = or i1 %cusan_isInvalidRight325, %cusan_isInvalidLeft326, !dbg !615
  br i1 %cusan_isInvalid327, label %cusan_warn328, label %mem.cont329, !dbg !615, !prof !15

mem.cont329:                                      ; preds = %cusan_warn328, %mem.cont324
  %212 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76), align 4, !dbg !615, !tbaa !22
  %213 = fadd contract float %211, %212, !dbg !617
  %cusan_isInvalidRight330 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !619
  %cusan_isInvalidLeft331 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !619
  %cusan_isInvalid332 = or i1 %cusan_isInvalidRight330, %cusan_isInvalidLeft331, !dbg !619
  br i1 %cusan_isInvalid332, label %cusan_warn333, label %mem.cont334, !dbg !619, !prof !15

mem.cont334:                                      ; preds = %cusan_warn333, %mem.cont329
  %214 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80), align 4, !dbg !619, !tbaa !22
  %215 = fadd contract float %213, %214, !dbg !621
  %cusan_isInvalidRight335 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !623
  %cusan_isInvalidLeft336 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !623
  %cusan_isInvalid337 = or i1 %cusan_isInvalidRight335, %cusan_isInvalidLeft336, !dbg !623
  br i1 %cusan_isInvalid337, label %cusan_warn338, label %mem.cont339, !dbg !623, !prof !15

mem.cont339:                                      ; preds = %cusan_warn338, %mem.cont334
  %216 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84), align 4, !dbg !623, !tbaa !22
  %217 = fadd contract float %215, %216, !dbg !625
  %cusan_isInvalidRight340 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !627
  %cusan_isInvalidLeft341 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !627
  %cusan_isInvalid342 = or i1 %cusan_isInvalidRight340, %cusan_isInvalidLeft341, !dbg !627
  br i1 %cusan_isInvalid342, label %cusan_warn343, label %mem.cont344, !dbg !627, !prof !15

mem.cont344:                                      ; preds = %cusan_warn343, %mem.cont339
  %218 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88), align 4, !dbg !627, !tbaa !22
  %219 = fadd contract float %217, %218, !dbg !629
  %cusan_isInvalidRight345 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !631
  %cusan_isInvalidLeft346 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !631
  %cusan_isInvalid347 = or i1 %cusan_isInvalidRight345, %cusan_isInvalidLeft346, !dbg !631
  br i1 %cusan_isInvalid347, label %cusan_warn348, label %mem.cont349, !dbg !631, !prof !15

mem.cont349:                                      ; preds = %cusan_warn348, %mem.cont344
  %220 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92), align 4, !dbg !631, !tbaa !22
  %221 = fadd contract float %219, %220, !dbg !633
  %cusan_isInvalidRight350 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !635
  %cusan_isInvalidLeft351 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !635
  %cusan_isInvalid352 = or i1 %cusan_isInvalidRight350, %cusan_isInvalidLeft351, !dbg !635
  br i1 %cusan_isInvalid352, label %cusan_warn353, label %mem.cont354, !dbg !635, !prof !15

mem.cont354:                                      ; preds = %cusan_warn353, %mem.cont349
  %222 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96), align 4, !dbg !635, !tbaa !22
  %223 = fadd contract float %221, %222, !dbg !637
  %cusan_isInvalidRight355 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !639
  %cusan_isInvalidLeft356 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !639
  %cusan_isInvalid357 = or i1 %cusan_isInvalidRight355, %cusan_isInvalidLeft356, !dbg !639
  br i1 %cusan_isInvalid357, label %cusan_warn358, label %mem.cont359, !dbg !639, !prof !15

mem.cont359:                                      ; preds = %cusan_warn358, %mem.cont354
  %224 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100), align 4, !dbg !639, !tbaa !22
  %225 = fadd contract float %223, %224, !dbg !641
  %cusan_isInvalidRight360 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !643
  %cusan_isInvalidLeft361 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !643
  %cusan_isInvalid362 = or i1 %cusan_isInvalidRight360, %cusan_isInvalidLeft361, !dbg !643
  br i1 %cusan_isInvalid362, label %cusan_warn363, label %mem.cont364, !dbg !643, !prof !15

mem.cont364:                                      ; preds = %cusan_warn363, %mem.cont359
  %226 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104), align 4, !dbg !643, !tbaa !22
  %227 = fadd contract float %225, %226, !dbg !645
  %cusan_isInvalidRight365 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !647
  %cusan_isInvalidLeft366 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !647
  %cusan_isInvalid367 = or i1 %cusan_isInvalidRight365, %cusan_isInvalidLeft366, !dbg !647
  br i1 %cusan_isInvalid367, label %cusan_warn368, label %mem.cont369, !dbg !647, !prof !15

mem.cont369:                                      ; preds = %cusan_warn368, %mem.cont364
  %228 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108), align 4, !dbg !647, !tbaa !22
  %229 = fadd contract float %227, %228, !dbg !649
  %cusan_isInvalidRight370 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !651
  %cusan_isInvalidLeft371 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !651
  %cusan_isInvalid372 = or i1 %cusan_isInvalidRight370, %cusan_isInvalidLeft371, !dbg !651
  br i1 %cusan_isInvalid372, label %cusan_warn373, label %mem.cont374, !dbg !651, !prof !15

mem.cont374:                                      ; preds = %cusan_warn373, %mem.cont369
  %230 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112), align 4, !dbg !651, !tbaa !22
  %231 = fadd contract float %229, %230, !dbg !653
  %cusan_isInvalidRight375 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !655
  %cusan_isInvalidLeft376 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !655
  %cusan_isInvalid377 = or i1 %cusan_isInvalidRight375, %cusan_isInvalidLeft376, !dbg !655
  br i1 %cusan_isInvalid377, label %cusan_warn378, label %mem.cont379, !dbg !655, !prof !15

mem.cont379:                                      ; preds = %cusan_warn378, %mem.cont374
  %232 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116), align 4, !dbg !655, !tbaa !22
  %233 = fadd contract float %231, %232, !dbg !657
  %cusan_isInvalidRight380 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !659
  %cusan_isInvalidLeft381 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !659
  %cusan_isInvalid382 = or i1 %cusan_isInvalidRight380, %cusan_isInvalidLeft381, !dbg !659
  br i1 %cusan_isInvalid382, label %cusan_warn383, label %mem.cont384, !dbg !659, !prof !15

mem.cont384:                                      ; preds = %cusan_warn383, %mem.cont379
  %234 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120), align 4, !dbg !659, !tbaa !22
  %235 = fadd contract float %233, %234, !dbg !661
  %cusan_isInvalidRight385 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !663
  %cusan_isInvalidLeft386 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !663
  %cusan_isInvalid387 = or i1 %cusan_isInvalidRight385, %cusan_isInvalidLeft386, !dbg !663
  br i1 %cusan_isInvalid387, label %cusan_warn388, label %mem.cont389, !dbg !663, !prof !15

mem.cont389:                                      ; preds = %cusan_warn388, %mem.cont384
  %236 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124), align 4, !dbg !663, !tbaa !22
  %237 = fadd contract float %235, %236, !dbg !665
  %cusan_isInvalidRight390 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !667
  %cusan_isInvalidLeft391 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !667
  %cusan_isInvalid392 = or i1 %cusan_isInvalidRight390, %cusan_isInvalidLeft391, !dbg !667
  br i1 %cusan_isInvalid392, label %cusan_warn393, label %mem.cont394, !dbg !667, !prof !15

mem.cont394:                                      ; preds = %cusan_warn393, %mem.cont389
  %238 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128), align 4, !dbg !667, !tbaa !22
  %239 = fadd contract float %237, %238, !dbg !669
  %cusan_isInvalidRight395 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !671
  %cusan_isInvalidLeft396 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !671
  %cusan_isInvalid397 = or i1 %cusan_isInvalidRight395, %cusan_isInvalidLeft396, !dbg !671
  br i1 %cusan_isInvalid397, label %cusan_warn398, label %mem.cont399, !dbg !671, !prof !15

mem.cont399:                                      ; preds = %cusan_warn398, %mem.cont394
  %240 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132), align 4, !dbg !671, !tbaa !22
  %241 = fadd contract float %239, %240, !dbg !673
  %cusan_isInvalidRight400 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !675
  %cusan_isInvalidLeft401 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !675
  %cusan_isInvalid402 = or i1 %cusan_isInvalidRight400, %cusan_isInvalidLeft401, !dbg !675
  br i1 %cusan_isInvalid402, label %cusan_warn403, label %mem.cont404, !dbg !675, !prof !15

mem.cont404:                                      ; preds = %cusan_warn403, %mem.cont399
  %242 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136), align 4, !dbg !675, !tbaa !22
  %243 = fadd contract float %241, %242, !dbg !677
  %cusan_isInvalidRight405 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !679
  %cusan_isInvalidLeft406 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !679
  %cusan_isInvalid407 = or i1 %cusan_isInvalidRight405, %cusan_isInvalidLeft406, !dbg !679
  br i1 %cusan_isInvalid407, label %cusan_warn408, label %mem.cont409, !dbg !679, !prof !15

mem.cont409:                                      ; preds = %cusan_warn408, %mem.cont404
  %244 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140), align 4, !dbg !679, !tbaa !22
  %245 = fadd contract float %243, %244, !dbg !681
  %cusan_isInvalidRight410 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !683
  %cusan_isInvalidLeft411 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !683
  %cusan_isInvalid412 = or i1 %cusan_isInvalidRight410, %cusan_isInvalidLeft411, !dbg !683
  br i1 %cusan_isInvalid412, label %cusan_warn413, label %mem.cont414, !dbg !683, !prof !15

mem.cont414:                                      ; preds = %cusan_warn413, %mem.cont409
  %246 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144), align 4, !dbg !683, !tbaa !22
  %247 = fadd contract float %245, %246, !dbg !685
  %cusan_isInvalidRight415 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !687
  %cusan_isInvalidLeft416 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !687
  %cusan_isInvalid417 = or i1 %cusan_isInvalidRight415, %cusan_isInvalidLeft416, !dbg !687
  br i1 %cusan_isInvalid417, label %cusan_warn418, label %mem.cont419, !dbg !687, !prof !15

mem.cont419:                                      ; preds = %cusan_warn418, %mem.cont414
  %248 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148), align 4, !dbg !687, !tbaa !22
  %249 = fadd contract float %247, %248, !dbg !689
  %cusan_isInvalidRight420 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !691
  %cusan_isInvalidLeft421 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !691
  %cusan_isInvalid422 = or i1 %cusan_isInvalidRight420, %cusan_isInvalidLeft421, !dbg !691
  br i1 %cusan_isInvalid422, label %cusan_warn423, label %mem.cont424, !dbg !691, !prof !15

mem.cont424:                                      ; preds = %cusan_warn423, %mem.cont419
  %250 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152), align 4, !dbg !691, !tbaa !22
  %251 = fadd contract float %249, %250, !dbg !693
  %cusan_isInvalidRight425 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !695
  %cusan_isInvalidLeft426 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !695
  %cusan_isInvalid427 = or i1 %cusan_isInvalidRight425, %cusan_isInvalidLeft426, !dbg !695
  br i1 %cusan_isInvalid427, label %cusan_warn428, label %mem.cont429, !dbg !695, !prof !15

mem.cont429:                                      ; preds = %cusan_warn428, %mem.cont424
  %252 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156), align 4, !dbg !695, !tbaa !22
  %253 = fadd contract float %251, %252, !dbg !697
  br label %254, !dbg !699

254:                                              ; preds = %mem.cont429, %190
  %255 = phi float [ %253, %mem.cont429 ], [ %185, %190 ]
  br i1 %70, label %277, label %278, !dbg !700

.preheader2:                                      ; preds = %.preheader2.preheader, %mem.cont491
  %256 = phi i32 [ %275, %mem.cont491 ], [ %15, %.preheader2.preheader ]
  %257 = phi float [ %274, %mem.cont491 ], [ 0.000000e+00, %.preheader2.preheader ]
  %258 = zext nneg i32 %256 to i64, !dbg !701
  %259 = getelementptr inbounds nuw float, ptr %0, i64 %258, !dbg !701
  %cusan_origPtrInt28 = ptrtoint ptr %0 to i64, !dbg !701
  %cusan_gepPtrInt29 = ptrtoint ptr %259 to i64, !dbg !701
  %cusan_isLocalShifted30 = lshr i64 %cusan_origPtrInt28, 48, !dbg !701
  %cusan_isLocal31 = and i64 %cusan_isLocalShifted30, 1, !dbg !701
  %cusan_dynOff32 = mul i64 %cusan_isLocal31, 8, !dbg !701
  %cusan_dynOff33 = add i64 %cusan_dynOff32, 41, !dbg !701
  %cusan_tagPart34 = lshr i64 %cusan_origPtrInt28, %cusan_dynOff33, !dbg !701
  %cusan_tag35 = and i64 %cusan_tagPart34, 63, !dbg !701
  %cusan_shiftBaseSize36 = add i64 %cusan_tag35, 3, !dbg !701
  %cusan_leastBits37 = xor i64 %cusan_origPtrInt28, %cusan_gepPtrInt29, !dbg !701
  %cusan_isInvalid38 = lshr i64 %cusan_leastBits37, %cusan_shiftBaseSize36, !dbg !701
  %cusan_isInvalidCmp39 = icmp ugt i64 %cusan_isInvalid38, 0, !dbg !701
  %cusan_isInvalidZExt40 = zext i1 %cusan_isInvalidCmp39 to i64, !dbg !701
  %cusan_isInvalidShifted41 = shl i64 %cusan_isInvalidZExt40, 63, !dbg !701
  %cusan_newGEPInt42 = or i64 %cusan_gepPtrInt29, %cusan_isInvalidShifted41, !dbg !701
  %cusan_newGEP43 = inttoptr i64 %cusan_newGEPInt42 to ptr, !dbg !701
  %cusan_ptrInt430 = ptrtoint ptr %259 to i64, !dbg !701
  %cusan_isInvalidPtr431 = icmp uge i64 %cusan_ptrInt430, -9223372036854775808, !dbg !701
  %cusan_rawPtrInt432 = and i64 %cusan_ptrInt430, -1152640029630136321, !dbg !701
  %cusan_rawPtr433 = inttoptr i64 %cusan_rawPtrInt432 to ptr, !dbg !701
  %cusan_isLocalShifted434 = lshr i64 %cusan_ptrInt430, 48, !dbg !701
  %cusan_isLocal435 = and i64 %cusan_isLocalShifted434, 1, !dbg !701
  %cusan_dynOff436 = mul i64 %cusan_isLocal435, 8, !dbg !701
  %cusan_dynOff437 = add i64 %cusan_dynOff436, 41, !dbg !701
  %cusan_ptrEpoch438 = lshr i64 %cusan_ptrInt430, 54, !dbg !701
  %cusan_ptrEpochCast439 = trunc i64 %cusan_ptrEpoch438 to i8, !dbg !701
  %cusan_isEpochInvalid440 = icmp ugt i8 %cusan_ptrEpochCast439, %cusan_epochRem, !dbg !701
  %cusan_isLocali1441 = trunc i64 %cusan_isLocal435 to i1, !dbg !701
  %cusan_isEpochInvalidOrPtr442 = and i1 %cusan_isEpochInvalid440, %cusan_isLocali1441, !dbg !701
  %cusan_tagPart443 = lshr i64 %cusan_ptrInt430, %cusan_dynOff437, !dbg !701
  %cusan_tag444 = and i64 %cusan_tagPart443, 63, !dbg !701
  %cusan_alignMask445 = shl i64 8, %cusan_tag444, !dbg !701
  %cusan_alignMask446 = sub i64 %cusan_alignMask445, 1, !dbg !701
  %cusan_alignMask447 = xor i64 %cusan_alignMask446, -1, !dbg !701
  %cusan_alignedPtrInt448 = and i64 %cusan_rawPtrInt432, %cusan_alignMask447, !dbg !701
  %cusan_alignedPtr449 = inttoptr i64 %cusan_alignedPtrInt448 to ptr, !dbg !701
  %cusan_exactSize450 = load i64, ptr %cusan_alignedPtr449, align 8, !dbg !701
  %cusan_bound451 = add i64 %cusan_rawPtrInt432, 4, !dbg !701
  %cusan_sizeBound452 = add i64 %cusan_alignedPtrInt448, %cusan_exactSize450, !dbg !701
  %cusan_isInvalid453 = icmp ugt i64 %cusan_bound451, %cusan_sizeBound452, !dbg !701
  %cusan_accessOff454 = sub i64 %cusan_rawPtrInt432, %cusan_alignedPtrInt448, !dbg !701
  %cusan_isInvalidLeft455 = icmp slt i64 %cusan_accessOff454, 8, !dbg !701
  %cusan_isInvalid456 = or i1 %cusan_isInvalid453, %cusan_isInvalidLeft455, !dbg !701
  %cusan_isInvalidFinal457 = or i1 %cusan_isInvalid456, %cusan_isInvalidPtr431, !dbg !701
  %cusan_isInvalidOrEpoch458 = or i1 %cusan_isInvalidFinal457, %cusan_isEpochInvalidOrPtr442, !dbg !701
  br i1 %cusan_isInvalidOrEpoch458, label %cusan_warn459, label %mem.cont460, !dbg !701, !prof !15

mem.cont460:                                      ; preds = %cusan_warn459, %.preheader2
  %260 = load float, ptr %cusan_rawPtr433, align 4, !dbg !701, !tbaa !22, !cusan_instrumented !13
  %261 = fsub contract float %260, %178, !dbg !702
  %262 = tail call float @llvm.fma.f32(float %261, float 0x3F777313A0000000, float 5.000000e-01), !dbg !703
  %263 = tail call float @llvm.nvvm.saturate.f(float %262) #14, !dbg !703
  %264 = tail call float @llvm.nvvm.fma.rm.f(float %263, float 2.520000e+02, float 0x4168000020000000) #14, !dbg !703
  %265 = fadd float %264, 0xC168000FE0000000, !dbg !703
  %266 = fneg float %265, !dbg !703
  %267 = tail call float @llvm.fma.f32(float %261, float 0x3FF7154760000000, float %266), !dbg !703
  %268 = tail call float @llvm.fma.f32(float %261, float 0x3E54AE0C00000000, float %267), !dbg !703
  %269 = bitcast float %264 to i32, !dbg !703
  %270 = shl i32 %269, 23, !dbg !703
  %271 = bitcast i32 %270 to float, !dbg !703
  %272 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %268) #14, !dbg !703
  %273 = fmul float %272, %271, !dbg !703
  %cusan_ptrInt461 = ptrtoint ptr %cusan_newGEP43 to i64, !dbg !706
  %cusan_isInvalidPtr462 = icmp uge i64 %cusan_ptrInt461, -9223372036854775808, !dbg !706
  %cusan_rawPtrInt463 = and i64 %cusan_ptrInt461, -1152640029630136321, !dbg !706
  %cusan_rawPtr464 = inttoptr i64 %cusan_rawPtrInt463 to ptr, !dbg !706
  %cusan_isLocalShifted465 = lshr i64 %cusan_ptrInt461, 48, !dbg !706
  %cusan_isLocal466 = and i64 %cusan_isLocalShifted465, 1, !dbg !706
  %cusan_dynOff467 = mul i64 %cusan_isLocal466, 8, !dbg !706
  %cusan_dynOff468 = add i64 %cusan_dynOff467, 41, !dbg !706
  %cusan_ptrEpoch469 = lshr i64 %cusan_ptrInt461, 54, !dbg !706
  %cusan_ptrEpochCast470 = trunc i64 %cusan_ptrEpoch469 to i8, !dbg !706
  %cusan_isEpochInvalid471 = icmp ugt i8 %cusan_ptrEpochCast470, %cusan_epochRem, !dbg !706
  %cusan_isLocali1472 = trunc i64 %cusan_isLocal466 to i1, !dbg !706
  %cusan_isEpochInvalidOrPtr473 = and i1 %cusan_isEpochInvalid471, %cusan_isLocali1472, !dbg !706
  %cusan_tagPart474 = lshr i64 %cusan_ptrInt461, %cusan_dynOff468, !dbg !706
  %cusan_tag475 = and i64 %cusan_tagPart474, 63, !dbg !706
  %cusan_alignMask476 = shl i64 8, %cusan_tag475, !dbg !706
  %cusan_alignMask477 = sub i64 %cusan_alignMask476, 1, !dbg !706
  %cusan_alignMask478 = xor i64 %cusan_alignMask477, -1, !dbg !706
  %cusan_alignedPtrInt479 = and i64 %cusan_rawPtrInt463, %cusan_alignMask478, !dbg !706
  %cusan_alignedPtr480 = inttoptr i64 %cusan_alignedPtrInt479 to ptr, !dbg !706
  %cusan_exactSize481 = load i64, ptr %cusan_alignedPtr480, align 8, !dbg !706
  %cusan_bound482 = add i64 %cusan_rawPtrInt463, 4, !dbg !706
  %cusan_sizeBound483 = add i64 %cusan_alignedPtrInt479, %cusan_exactSize481, !dbg !706
  %cusan_isInvalid484 = icmp ugt i64 %cusan_bound482, %cusan_sizeBound483, !dbg !706
  %cusan_accessOff485 = sub i64 %cusan_rawPtrInt463, %cusan_alignedPtrInt479, !dbg !706
  %cusan_isInvalidLeft486 = icmp slt i64 %cusan_accessOff485, 8, !dbg !706
  %cusan_isInvalid487 = or i1 %cusan_isInvalid484, %cusan_isInvalidLeft486, !dbg !706
  %cusan_isInvalidFinal488 = or i1 %cusan_isInvalid487, %cusan_isInvalidPtr462, !dbg !706
  %cusan_isInvalidOrEpoch489 = or i1 %cusan_isInvalidFinal488, %cusan_isEpochInvalidOrPtr473, !dbg !706
  br i1 %cusan_isInvalidOrEpoch489, label %cusan_warn490, label %mem.cont491, !dbg !706, !prof !15

mem.cont491:                                      ; preds = %cusan_warn490, %mem.cont460
  store float %273, ptr %cusan_rawPtr464, align 4, !dbg !706, !tbaa !22, !cusan_instrumented !13
  %274 = fadd contract float %257, %273, !dbg !707
  %275 = add nuw nsw i32 %256, %16, !dbg !708
  %276 = icmp slt i32 %275, %1, !dbg !709
  br i1 %276, label %.preheader2, label %.loopexit3.loopexit, !dbg !538, !llvm.loop !710

277:                                              ; preds = %254
  store float %255, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !712, !tbaa !22
  br label %278, !dbg !713

278:                                              ; preds = %277, %254
  tail call void @llvm.nvvm.barrier0(), !dbg !714
  %279 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !715, !tbaa !22
  br i1 %17, label %.preheader.preheader, label %.loopexit, !dbg !716

.preheader.preheader:                             ; preds = %278
  br label %.preheader, !dbg !716

.loopexit.loopexit:                               ; preds = %mem.cont553
  br label %.loopexit, !dbg !717

.loopexit:                                        ; preds = %.loopexit.loopexit, %278
  ret void, !dbg !717

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont553
  %280 = phi i32 [ %285, %mem.cont553 ], [ %15, %.preheader.preheader ]
  %281 = zext nneg i32 %280 to i64, !dbg !718
  %282 = getelementptr inbounds nuw float, ptr %0, i64 %281, !dbg !718
  %cusan_origPtrInt44 = ptrtoint ptr %0 to i64, !dbg !719
  %cusan_gepPtrInt45 = ptrtoint ptr %282 to i64, !dbg !719
  %cusan_isLocalShifted46 = lshr i64 %cusan_origPtrInt44, 48, !dbg !719
  %cusan_isLocal47 = and i64 %cusan_isLocalShifted46, 1, !dbg !719
  %cusan_dynOff48 = mul i64 %cusan_isLocal47, 8, !dbg !719
  %cusan_dynOff49 = add i64 %cusan_dynOff48, 41, !dbg !719
  %cusan_tagPart50 = lshr i64 %cusan_origPtrInt44, %cusan_dynOff49, !dbg !719
  %cusan_tag51 = and i64 %cusan_tagPart50, 63, !dbg !719
  %cusan_shiftBaseSize52 = add i64 %cusan_tag51, 3, !dbg !719
  %cusan_leastBits53 = xor i64 %cusan_origPtrInt44, %cusan_gepPtrInt45, !dbg !719
  %cusan_isInvalid54 = lshr i64 %cusan_leastBits53, %cusan_shiftBaseSize52, !dbg !719
  %cusan_isInvalidCmp55 = icmp ugt i64 %cusan_isInvalid54, 0, !dbg !719
  %cusan_isInvalidZExt56 = zext i1 %cusan_isInvalidCmp55 to i64, !dbg !719
  %cusan_isInvalidShifted57 = shl i64 %cusan_isInvalidZExt56, 63, !dbg !719
  %cusan_newGEPInt58 = or i64 %cusan_gepPtrInt45, %cusan_isInvalidShifted57, !dbg !719
  %cusan_newGEP59 = inttoptr i64 %cusan_newGEPInt58 to ptr, !dbg !719
  %cusan_ptrInt492 = ptrtoint ptr %282 to i64, !dbg !719
  %cusan_isInvalidPtr493 = icmp uge i64 %cusan_ptrInt492, -9223372036854775808, !dbg !719
  %cusan_rawPtrInt494 = and i64 %cusan_ptrInt492, -1152640029630136321, !dbg !719
  %cusan_rawPtr495 = inttoptr i64 %cusan_rawPtrInt494 to ptr, !dbg !719
  %cusan_isLocalShifted496 = lshr i64 %cusan_ptrInt492, 48, !dbg !719
  %cusan_isLocal497 = and i64 %cusan_isLocalShifted496, 1, !dbg !719
  %cusan_dynOff498 = mul i64 %cusan_isLocal497, 8, !dbg !719
  %cusan_dynOff499 = add i64 %cusan_dynOff498, 41, !dbg !719
  %cusan_ptrEpoch500 = lshr i64 %cusan_ptrInt492, 54, !dbg !719
  %cusan_ptrEpochCast501 = trunc i64 %cusan_ptrEpoch500 to i8, !dbg !719
  %cusan_isEpochInvalid502 = icmp ugt i8 %cusan_ptrEpochCast501, %cusan_epochRem, !dbg !719
  %cusan_isLocali1503 = trunc i64 %cusan_isLocal497 to i1, !dbg !719
  %cusan_isEpochInvalidOrPtr504 = and i1 %cusan_isEpochInvalid502, %cusan_isLocali1503, !dbg !719
  %cusan_tagPart505 = lshr i64 %cusan_ptrInt492, %cusan_dynOff499, !dbg !719
  %cusan_tag506 = and i64 %cusan_tagPart505, 63, !dbg !719
  %cusan_alignMask507 = shl i64 8, %cusan_tag506, !dbg !719
  %cusan_alignMask508 = sub i64 %cusan_alignMask507, 1, !dbg !719
  %cusan_alignMask509 = xor i64 %cusan_alignMask508, -1, !dbg !719
  %cusan_alignedPtrInt510 = and i64 %cusan_rawPtrInt494, %cusan_alignMask509, !dbg !719
  %cusan_alignedPtr511 = inttoptr i64 %cusan_alignedPtrInt510 to ptr, !dbg !719
  %cusan_exactSize512 = load i64, ptr %cusan_alignedPtr511, align 8, !dbg !719
  %cusan_bound513 = add i64 %cusan_rawPtrInt494, 4, !dbg !719
  %cusan_sizeBound514 = add i64 %cusan_alignedPtrInt510, %cusan_exactSize512, !dbg !719
  %cusan_isInvalid515 = icmp ugt i64 %cusan_bound513, %cusan_sizeBound514, !dbg !719
  %cusan_accessOff516 = sub i64 %cusan_rawPtrInt494, %cusan_alignedPtrInt510, !dbg !719
  %cusan_isInvalidLeft517 = icmp slt i64 %cusan_accessOff516, 8, !dbg !719
  %cusan_isInvalid518 = or i1 %cusan_isInvalid515, %cusan_isInvalidLeft517, !dbg !719
  %cusan_isInvalidFinal519 = or i1 %cusan_isInvalid518, %cusan_isInvalidPtr493, !dbg !719
  %cusan_isInvalidOrEpoch520 = or i1 %cusan_isInvalidFinal519, %cusan_isEpochInvalidOrPtr504, !dbg !719
  br i1 %cusan_isInvalidOrEpoch520, label %cusan_warn521, label %mem.cont522, !dbg !719, !prof !15

mem.cont522:                                      ; preds = %cusan_warn521, %.preheader
  %283 = load float, ptr %cusan_rawPtr495, align 4, !dbg !719, !tbaa !22, !cusan_instrumented !13
  %284 = fdiv contract float %283, %279, !dbg !719
  %cusan_ptrInt523 = ptrtoint ptr %cusan_newGEP59 to i64, !dbg !719
  %cusan_isInvalidPtr524 = icmp uge i64 %cusan_ptrInt523, -9223372036854775808, !dbg !719
  %cusan_rawPtrInt525 = and i64 %cusan_ptrInt523, -1152640029630136321, !dbg !719
  %cusan_rawPtr526 = inttoptr i64 %cusan_rawPtrInt525 to ptr, !dbg !719
  %cusan_isLocalShifted527 = lshr i64 %cusan_ptrInt523, 48, !dbg !719
  %cusan_isLocal528 = and i64 %cusan_isLocalShifted527, 1, !dbg !719
  %cusan_dynOff529 = mul i64 %cusan_isLocal528, 8, !dbg !719
  %cusan_dynOff530 = add i64 %cusan_dynOff529, 41, !dbg !719
  %cusan_ptrEpoch531 = lshr i64 %cusan_ptrInt523, 54, !dbg !719
  %cusan_ptrEpochCast532 = trunc i64 %cusan_ptrEpoch531 to i8, !dbg !719
  %cusan_isEpochInvalid533 = icmp ugt i8 %cusan_ptrEpochCast532, %cusan_epochRem, !dbg !719
  %cusan_isLocali1534 = trunc i64 %cusan_isLocal528 to i1, !dbg !719
  %cusan_isEpochInvalidOrPtr535 = and i1 %cusan_isEpochInvalid533, %cusan_isLocali1534, !dbg !719
  %cusan_tagPart536 = lshr i64 %cusan_ptrInt523, %cusan_dynOff530, !dbg !719
  %cusan_tag537 = and i64 %cusan_tagPart536, 63, !dbg !719
  %cusan_alignMask538 = shl i64 8, %cusan_tag537, !dbg !719
  %cusan_alignMask539 = sub i64 %cusan_alignMask538, 1, !dbg !719
  %cusan_alignMask540 = xor i64 %cusan_alignMask539, -1, !dbg !719
  %cusan_alignedPtrInt541 = and i64 %cusan_rawPtrInt525, %cusan_alignMask540, !dbg !719
  %cusan_alignedPtr542 = inttoptr i64 %cusan_alignedPtrInt541 to ptr, !dbg !719
  %cusan_exactSize543 = load i64, ptr %cusan_alignedPtr542, align 8, !dbg !719
  %cusan_bound544 = add i64 %cusan_rawPtrInt525, 4, !dbg !719
  %cusan_sizeBound545 = add i64 %cusan_alignedPtrInt541, %cusan_exactSize543, !dbg !719
  %cusan_isInvalid546 = icmp ugt i64 %cusan_bound544, %cusan_sizeBound545, !dbg !719
  %cusan_accessOff547 = sub i64 %cusan_rawPtrInt525, %cusan_alignedPtrInt541, !dbg !719
  %cusan_isInvalidLeft548 = icmp slt i64 %cusan_accessOff547, 8, !dbg !719
  %cusan_isInvalid549 = or i1 %cusan_isInvalid546, %cusan_isInvalidLeft548, !dbg !719
  %cusan_isInvalidFinal550 = or i1 %cusan_isInvalid549, %cusan_isInvalidPtr524, !dbg !719
  %cusan_isInvalidOrEpoch551 = or i1 %cusan_isInvalidFinal550, %cusan_isEpochInvalidOrPtr535, !dbg !719
  br i1 %cusan_isInvalidOrEpoch551, label %cusan_warn552, label %mem.cont553, !dbg !719, !prof !15

mem.cont553:                                      ; preds = %cusan_warn552, %mem.cont522
  store float %284, ptr %cusan_rawPtr526, align 4, !dbg !719, !tbaa !22, !cusan_instrumented !13
  %285 = add nuw nsw i32 %280, %16, !dbg !720
  %286 = icmp slt i32 %285, %1, !dbg !721
  br i1 %286, label %.preheader, label %.loopexit.loopexit, !dbg !716, !llvm.loop !722

cusan_warn:                                       ; preds = %2
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !279, !cusan_instrumented !13
  br label %mem.cont, !dbg !279

cusan_warn73:                                     ; preds = %18
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !288, !cusan_instrumented !13
  br label %mem.cont74, !dbg !288

cusan_warn80:                                     ; preds = %66
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !365, !cusan_instrumented !13
  br label %mem.cont81, !dbg !365

cusan_warn85:                                     ; preds = %71
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !371, !cusan_instrumented !13
  br label %mem.cont86, !dbg !371

cusan_warn90:                                     ; preds = %mem.cont86
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !378, !cusan_instrumented !13
  br label %mem.cont91, !dbg !378

cusan_warn95:                                     ; preds = %mem.cont91
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !383, !cusan_instrumented !13
  br label %mem.cont96, !dbg !383

cusan_warn100:                                    ; preds = %mem.cont96
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !388, !cusan_instrumented !13
  br label %mem.cont101, !dbg !388

cusan_warn105:                                    ; preds = %mem.cont101
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !393, !cusan_instrumented !13
  br label %mem.cont106, !dbg !393

cusan_warn110:                                    ; preds = %mem.cont106
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !398, !cusan_instrumented !13
  br label %mem.cont111, !dbg !398

cusan_warn115:                                    ; preds = %mem.cont111
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !403, !cusan_instrumented !13
  br label %mem.cont116, !dbg !403

cusan_warn120:                                    ; preds = %mem.cont116
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !408, !cusan_instrumented !13
  br label %mem.cont121, !dbg !408

cusan_warn125:                                    ; preds = %mem.cont121
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !413, !cusan_instrumented !13
  br label %mem.cont126, !dbg !413

cusan_warn130:                                    ; preds = %mem.cont126
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !418, !cusan_instrumented !13
  br label %mem.cont131, !dbg !418

cusan_warn135:                                    ; preds = %mem.cont131
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !423, !cusan_instrumented !13
  br label %mem.cont136, !dbg !423

cusan_warn140:                                    ; preds = %mem.cont136
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !428, !cusan_instrumented !13
  br label %mem.cont141, !dbg !428

cusan_warn145:                                    ; preds = %mem.cont141
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !433, !cusan_instrumented !13
  br label %mem.cont146, !dbg !433

cusan_warn150:                                    ; preds = %mem.cont146
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !438, !cusan_instrumented !13
  br label %mem.cont151, !dbg !438

cusan_warn155:                                    ; preds = %mem.cont151
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !443, !cusan_instrumented !13
  br label %mem.cont156, !dbg !443

cusan_warn160:                                    ; preds = %mem.cont156
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !448, !cusan_instrumented !13
  br label %mem.cont161, !dbg !448

cusan_warn165:                                    ; preds = %mem.cont161
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !453, !cusan_instrumented !13
  br label %mem.cont166, !dbg !453

cusan_warn170:                                    ; preds = %mem.cont166
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !458, !cusan_instrumented !13
  br label %mem.cont171, !dbg !458

cusan_warn175:                                    ; preds = %mem.cont171
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !463, !cusan_instrumented !13
  br label %mem.cont176, !dbg !463

cusan_warn180:                                    ; preds = %mem.cont176
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !468, !cusan_instrumented !13
  br label %mem.cont181, !dbg !468

cusan_warn185:                                    ; preds = %mem.cont181
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !473, !cusan_instrumented !13
  br label %mem.cont186, !dbg !473

cusan_warn190:                                    ; preds = %mem.cont186
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !478, !cusan_instrumented !13
  br label %mem.cont191, !dbg !478

cusan_warn195:                                    ; preds = %mem.cont191
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !483, !cusan_instrumented !13
  br label %mem.cont196, !dbg !483

cusan_warn200:                                    ; preds = %mem.cont196
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !488, !cusan_instrumented !13
  br label %mem.cont201, !dbg !488

cusan_warn205:                                    ; preds = %mem.cont201
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !493, !cusan_instrumented !13
  br label %mem.cont206, !dbg !493

cusan_warn210:                                    ; preds = %mem.cont206
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !498, !cusan_instrumented !13
  br label %mem.cont211, !dbg !498

cusan_warn215:                                    ; preds = %mem.cont211
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !503, !cusan_instrumented !13
  br label %mem.cont216, !dbg !503

cusan_warn220:                                    ; preds = %mem.cont216
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !508, !cusan_instrumented !13
  br label %mem.cont221, !dbg !508

cusan_warn225:                                    ; preds = %mem.cont221
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !513, !cusan_instrumented !13
  br label %mem.cont226, !dbg !513

cusan_warn230:                                    ; preds = %mem.cont226
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !518, !cusan_instrumented !13
  br label %mem.cont231, !dbg !518

cusan_warn235:                                    ; preds = %mem.cont231
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !523, !cusan_instrumented !13
  br label %mem.cont236, !dbg !523

cusan_warn266:                                    ; preds = %.preheader4
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !530, !cusan_instrumented !13
  br label %mem.cont267, !dbg !530

cusan_warn273:                                    ; preds = %187
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !569, !cusan_instrumented !13
  br label %mem.cont274, !dbg !569

cusan_warn278:                                    ; preds = %191
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !575, !cusan_instrumented !13
  br label %mem.cont279, !dbg !575

cusan_warn283:                                    ; preds = %mem.cont279
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !579, !cusan_instrumented !13
  br label %mem.cont284, !dbg !579

cusan_warn288:                                    ; preds = %mem.cont284
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !583, !cusan_instrumented !13
  br label %mem.cont289, !dbg !583

cusan_warn293:                                    ; preds = %mem.cont289
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !587, !cusan_instrumented !13
  br label %mem.cont294, !dbg !587

cusan_warn298:                                    ; preds = %mem.cont294
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !591, !cusan_instrumented !13
  br label %mem.cont299, !dbg !591

cusan_warn303:                                    ; preds = %mem.cont299
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !595, !cusan_instrumented !13
  br label %mem.cont304, !dbg !595

cusan_warn308:                                    ; preds = %mem.cont304
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !599, !cusan_instrumented !13
  br label %mem.cont309, !dbg !599

cusan_warn313:                                    ; preds = %mem.cont309
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !603, !cusan_instrumented !13
  br label %mem.cont314, !dbg !603

cusan_warn318:                                    ; preds = %mem.cont314
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !607, !cusan_instrumented !13
  br label %mem.cont319, !dbg !607

cusan_warn323:                                    ; preds = %mem.cont319
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !611, !cusan_instrumented !13
  br label %mem.cont324, !dbg !611

cusan_warn328:                                    ; preds = %mem.cont324
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !615, !cusan_instrumented !13
  br label %mem.cont329, !dbg !615

cusan_warn333:                                    ; preds = %mem.cont329
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !619, !cusan_instrumented !13
  br label %mem.cont334, !dbg !619

cusan_warn338:                                    ; preds = %mem.cont334
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !623, !cusan_instrumented !13
  br label %mem.cont339, !dbg !623

cusan_warn343:                                    ; preds = %mem.cont339
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !627, !cusan_instrumented !13
  br label %mem.cont344, !dbg !627

cusan_warn348:                                    ; preds = %mem.cont344
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !631, !cusan_instrumented !13
  br label %mem.cont349, !dbg !631

cusan_warn353:                                    ; preds = %mem.cont349
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !635, !cusan_instrumented !13
  br label %mem.cont354, !dbg !635

cusan_warn358:                                    ; preds = %mem.cont354
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !639, !cusan_instrumented !13
  br label %mem.cont359, !dbg !639

cusan_warn363:                                    ; preds = %mem.cont359
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !643, !cusan_instrumented !13
  br label %mem.cont364, !dbg !643

cusan_warn368:                                    ; preds = %mem.cont364
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !647, !cusan_instrumented !13
  br label %mem.cont369, !dbg !647

cusan_warn373:                                    ; preds = %mem.cont369
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !651, !cusan_instrumented !13
  br label %mem.cont374, !dbg !651

cusan_warn378:                                    ; preds = %mem.cont374
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !655, !cusan_instrumented !13
  br label %mem.cont379, !dbg !655

cusan_warn383:                                    ; preds = %mem.cont379
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !659, !cusan_instrumented !13
  br label %mem.cont384, !dbg !659

cusan_warn388:                                    ; preds = %mem.cont384
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !663, !cusan_instrumented !13
  br label %mem.cont389, !dbg !663

cusan_warn393:                                    ; preds = %mem.cont389
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !667, !cusan_instrumented !13
  br label %mem.cont394, !dbg !667

cusan_warn398:                                    ; preds = %mem.cont394
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !671, !cusan_instrumented !13
  br label %mem.cont399, !dbg !671

cusan_warn403:                                    ; preds = %mem.cont399
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !675, !cusan_instrumented !13
  br label %mem.cont404, !dbg !675

cusan_warn408:                                    ; preds = %mem.cont404
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !679, !cusan_instrumented !13
  br label %mem.cont409, !dbg !679

cusan_warn413:                                    ; preds = %mem.cont409
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !683, !cusan_instrumented !13
  br label %mem.cont414, !dbg !683

cusan_warn418:                                    ; preds = %mem.cont414
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !687, !cusan_instrumented !13
  br label %mem.cont419, !dbg !687

cusan_warn423:                                    ; preds = %mem.cont419
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !691, !cusan_instrumented !13
  br label %mem.cont424, !dbg !691

cusan_warn428:                                    ; preds = %mem.cont424
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !695, !cusan_instrumented !13
  br label %mem.cont429, !dbg !695

cusan_warn459:                                    ; preds = %.preheader2
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !701, !cusan_instrumented !13
  br label %mem.cont460, !dbg !701

cusan_warn490:                                    ; preds = %mem.cont460
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !706, !cusan_instrumented !13
  br label %mem.cont491, !dbg !706

cusan_warn521:                                    ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !719, !cusan_instrumented !13
  br label %mem.cont522, !dbg !719

cusan_warn552:                                    ; preds = %mem.cont522
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !719, !cusan_instrumented !13
  br label %mem.cont553, !dbg !719
}

; Function Attrs: norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z20RoPe_rotation_kerneliPfS_ii(i32 noundef %0, ptr noundef captures(none) %1, ptr noundef captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #4 !dbg !724 {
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
  %6 = mul i32 %cusan_tid_z, %ntidx_ntidy
  %7 = mul i32 %cusan_tid_y, %cusan_ntid_x
  %8 = add i32 %7, %6
  %9 = add i32 %cusan_tid_x, %8
  %10 = mul i32 %cusan_nblk_x, %cusan_nblk_y
  %11 = mul i32 %cusan_blk_z, %10
  %12 = mul i32 %cusan_blk_y, %cusan_nblk_x
  %13 = add i32 %12, %11
  %14 = add i32 %cusan_blk_x, %13
  %15 = mul i32 %14, %blockSize
  %16 = add i32 %9, %15
  %cusan_epochIdx = urem i32 %16, 524288
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1
  %cusan_epochInc = add i8 %cusan_epochLoad, 1
  %cusan_epochRem = urem i8 %cusan_epochInc, 64
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64
  %17 = add i64 %cusan_lowerV, 1
  %cusan_isInvalidRight = icmp ugt i64 %17, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288)
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64)
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0
  %cusan_isInvalid224 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft
  br i1 %cusan_isInvalid224, label %cusan_warn, label %mem.cont, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %5
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54
  %18 = alloca [36 x i8], align 64
  store i64 36, ptr %18, align 8, !cusan_inserted !13
  %cusan_allocaTagInt = or i64 %cusan_epochShifted, 1970324836974592
  %cusan_allocaPtrInt = ptrtoint ptr %18 to i64
  %cusan_allocaShiftedPtrInt = add i64 %cusan_allocaPtrInt, 8
  %cusan_allocaShiftedPtr = inttoptr i64 %cusan_allocaShiftedPtrInt to ptr
  %cusan_allocaTaggedShiftedInt = or i64 %cusan_allocaShiftedPtrInt, %cusan_allocaTagInt
  %cusan_allocaTaggedShiftedPtr = inttoptr i64 %cusan_allocaTaggedShiftedInt to ptr
  %19 = alloca [36 x i8], align 64
  store i64 36, ptr %19, align 8, !dbg !725, !cusan_inserted !13
  %cusan_allocaTagInt9 = or i64 %cusan_epochShifted, 1970324836974592, !dbg !725
  %cusan_allocaPtrInt10 = ptrtoint ptr %19 to i64, !dbg !725
  %cusan_allocaShiftedPtrInt11 = add i64 %cusan_allocaPtrInt10, 8, !dbg !725
  %cusan_allocaShiftedPtr12 = inttoptr i64 %cusan_allocaShiftedPtrInt11 to ptr, !dbg !725
  %cusan_allocaTaggedShiftedInt13 = or i64 %cusan_allocaShiftedPtrInt11, %cusan_allocaTagInt9, !dbg !725
  %cusan_allocaTaggedShiftedPtr14 = inttoptr i64 %cusan_allocaTaggedShiftedInt13 to ptr, !dbg !725
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !725
  %21 = shl nuw nsw i32 %20, 1, !dbg !727
  %22 = srem i32 %21, %4, !dbg !728
  %23 = uitofp nneg i32 %22 to float, !dbg !729
  %24 = sitofp i32 %4 to float, !dbg !730
  %25 = fdiv contract float %23, %24, !dbg !731
  %26 = tail call float @llvm.nvvm.fabs.f32(float 1.000000e+04), !dbg !732
  %27 = fcmp olt float %26, 0x3810000000000000, !dbg !732
  %28 = fmul float %26, 0x4170000000000000, !dbg !732
  %29 = select i1 %27, float %28, float %26, !dbg !732
  %30 = select i1 %27, float -2.400000e+01, float 0.000000e+00, !dbg !732
  %31 = bitcast float %29 to i32, !dbg !732
  %32 = add i32 %31, -1060439283, !dbg !732
  %33 = and i32 %32, -8388608, !dbg !732
  %34 = sub i32 %31, %33, !dbg !732
  %35 = bitcast i32 %34 to float, !dbg !732
  %36 = sitofp i32 %33 to float, !dbg !732
  %37 = tail call float @llvm.fma.f32(float %36, float 0x3E80000000000000, float %30), !dbg !732
  %38 = fadd float %35, -1.000000e+00, !dbg !732
  %39 = fadd float %35, 1.000000e+00, !dbg !732
  %40 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %39) #15, !dbg !732, !srcloc !735
  %41 = fmul float %38, 2.000000e+00, !dbg !732
  %42 = fmul float %41, %40, !dbg !732
  %43 = fmul float %42, %42, !dbg !732
  %44 = fsub float %38, %42, !dbg !732
  %45 = fmul float %44, 2.000000e+00, !dbg !732
  %46 = fneg float %42, !dbg !732
  %47 = tail call float @llvm.fma.f32(float %46, float %38, float %45), !dbg !732
  %48 = tail call float @llvm.nvvm.mul.rn.f(float %40, float %47) #14, !dbg !732
  %49 = tail call float @llvm.fma.f32(float %43, float 0x3F45865C80000000, float 0x3F6A5CFB60000000), !dbg !732
  %50 = tail call float @llvm.fma.f32(float %49, float %43, float 0x3F92776E60000000), !dbg !732
  %51 = tail call float @llvm.fma.f32(float %50, float %43, float 0x3FBEC709E0000000), !dbg !732
  %52 = tail call float @llvm.nvvm.mul.rn.f(float %51, float %43) #14, !dbg !732
  %53 = tail call float @llvm.fma.f32(float %42, float 0x3FF7154760000000, float %37), !dbg !732
  %54 = fsub float %37, %53, !dbg !732
  %55 = tail call float @llvm.fma.f32(float %42, float 0x3FF7154760000000, float %54), !dbg !732
  %56 = tail call float @llvm.fma.f32(float %48, float 0x3FF7154760000000, float %55), !dbg !732
  %57 = tail call float @llvm.fma.f32(float %42, float 0x3E54ABC680000000, float %56), !dbg !732
  %58 = fmul float %52, 3.000000e+00, !dbg !732
  %59 = tail call float @llvm.fma.f32(float %58, float %48, float %57), !dbg !732
  %60 = tail call float @llvm.fma.f32(float %52, float %42, float %59), !dbg !732
  %61 = tail call float @llvm.nvvm.add.rn.f(float %53, float %60) #14, !dbg !732
  %62 = fneg float %53, !dbg !732
  %63 = tail call float @llvm.nvvm.add.rn.f(float %61, float %62) #14, !dbg !732
  %64 = fneg float %63, !dbg !732
  %65 = tail call float @llvm.nvvm.add.rn.f(float %60, float %64) #14, !dbg !732
  %66 = tail call float @llvm.nvvm.mul.rn.f(float %61, float %25) #14, !dbg !732
  %67 = fneg float %66, !dbg !732
  %68 = tail call float @llvm.fma.f32(float %61, float %25, float %67), !dbg !732
  %69 = tail call float @llvm.fma.f32(float %65, float %25, float %68), !dbg !732
  %70 = tail call float @llvm.nvvm.round.f(float %66) #14, !dbg !732
  %71 = fsub float %66, %70, !dbg !732
  %72 = fadd float %71, %69, !dbg !732
  %73 = tail call float @llvm.fma.f32(float %72, float 0x3F23F971C0000000, float 0x3F55F0BDA0000000), !dbg !732
  %74 = tail call float @llvm.fma.f32(float %73, float %72, float 0x3F83B30AC0000000), !dbg !732
  %75 = tail call float @llvm.fma.f32(float %74, float %72, float 0x3FAC6AF760000000), !dbg !732
  %76 = tail call float @llvm.fma.f32(float %75, float %72, float 0x3FCEBFBD80000000), !dbg !732
  %77 = tail call float @llvm.fma.f32(float %76, float %72, float 0x3FE62E4300000000), !dbg !732
  %78 = tail call float @llvm.fma.f32(float %77, float %72, float 1.000000e+00), !dbg !732
  %79 = fptosi float %70 to i32, !dbg !732
  %80 = fcmp ogt float %70, 0.000000e+00, !dbg !732
  %81 = select i1 %80, i32 0, i32 -2097152000, !dbg !732
  %82 = add nsw i32 %81, 2130706432, !dbg !732
  %83 = bitcast i32 %82 to float, !dbg !732
  %84 = fmul float %78, %83, !dbg !732
  %85 = shl i32 %79, 23, !dbg !732
  %86 = sub i32 %85, %81, !dbg !732
  %87 = bitcast i32 %86 to float, !dbg !732
  %88 = fmul float %84, %87, !dbg !732
  %89 = tail call float @llvm.nvvm.fabs.f32(float %66), !dbg !732
  %90 = fcmp ogt float %89, 1.520000e+02, !dbg !732
  %91 = fcmp olt float %66, 0.000000e+00, !dbg !732
  %92 = select i1 %91, float 0.000000e+00, float 0x7FF0000000000000, !dbg !732
  %93 = select i1 %90, float %92, float %88, !dbg !732
  %94 = fcmp oeq float %25, 0.000000e+00, !dbg !732
  br i1 %94, label %107, label %95, !dbg !732

95:                                               ; preds = %mem.cont
  %96 = fcmp uno float %26, 0.000000e+00, !dbg !732
  %97 = tail call float @llvm.nvvm.fabs.f32(float %25), !dbg !732
  %98 = fcmp uno float %97, 0.000000e+00, !dbg !732
  %99 = select i1 %96, i1 true, i1 %98, !dbg !732
  br i1 %99, label %100, label %102, !dbg !732

100:                                              ; preds = %95
  %101 = tail call float @llvm.nvvm.add.rn.f(float 1.000000e+04, float %25) #14, !dbg !732
  br label %107, !dbg !732

102:                                              ; preds = %95
  %103 = fcmp oeq float %26, 0x7FF0000000000000, !dbg !732
  br i1 %103, label %104, label %107, !dbg !732

104:                                              ; preds = %102
  %105 = fcmp olt float %25, 0.000000e+00
  %106 = select i1 %105, float 0x3F23880000000000, float 2.000000e+04
  br label %107, !dbg !732

107:                                              ; preds = %104, %102, %100, %mem.cont
  %108 = phi float [ 1.000000e+00, %mem.cont ], [ %101, %100 ], [ %106, %104 ], [ %93, %102 ], !dbg !732
  %109 = fdiv contract float 1.000000e+00, %108, !dbg !736
  %110 = sitofp i32 %0 to float, !dbg !737
  %111 = fmul contract float %109, %110, !dbg !738
  call void @llvm.lifetime.start.p0(i64 28, ptr nonnull %18), !dbg !739, !origUse1 !742
  %112 = fmul float %111, 0x3FE45F3060000000, !dbg !739
  %113 = tail call i32 @llvm.nvvm.f2i.rn(float %112) #14, !dbg !739
  %114 = sitofp i32 %113 to float, !dbg !739
  %115 = tail call float @llvm.fma.f32(float %114, float 0xBFF921FB40000000, float %111), !dbg !739
  %116 = tail call float @llvm.fma.f32(float %114, float 0xBE74442D00000000, float %115), !dbg !739
  %117 = tail call float @llvm.fma.f32(float %114, float 0xBCF84698A0000000, float %116), !dbg !739
  %118 = tail call float @llvm.nvvm.fabs.f32(float %111), !dbg !739
  %119 = fcmp ult float %118, 1.056150e+05, !dbg !739
  br i1 %119, label %189, label %120, !dbg !739

120:                                              ; preds = %107
  %121 = fcmp oeq float %118, 0x7FF0000000000000, !dbg !739
  br i1 %121, label %122, label %124, !dbg !739

122:                                              ; preds = %120
  %123 = tail call float @llvm.nvvm.mul.rn.f(float %111, float 0.000000e+00) #14, !dbg !739
  br label %189, !dbg !739

124:                                              ; preds = %120
  %125 = bitcast float %111 to i32, !dbg !739
  %126 = shl i32 %125, 8, !dbg !739
  %127 = or i32 %126, -2147483648, !dbg !739
  br label %128, !dbg !739

128:                                              ; preds = %mem.cont245, %124
  %129 = phi i32 [ 0, %124 ], [ %139, %mem.cont245 ]
  %130 = phi i32 [ 0, %124 ], [ %137, %mem.cont245 ]
  %131 = zext nneg i32 %129 to i64, !dbg !739
  %132 = getelementptr inbounds nuw [6 x i32], ptr addrspace(1) @__cudart_i2opi_f, i64 0, i64 %131, !dbg !739
  %cusan_lowerV225 = ptrtoint ptr addrspace(1) %132 to i64, !dbg !739
  %133 = add i64 %cusan_lowerV225, 4, !dbg !739
  %cusan_isInvalidRight226 = icmp ugt i64 %133, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_f to ptr) to i64), i64 24), !dbg !739
  %cusan_accessOff227 = sub i64 %cusan_lowerV225, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_f to ptr) to i64), !dbg !739
  %cusan_isInvalidLeft228 = icmp slt i64 %cusan_accessOff227, 0, !dbg !739
  %cusan_isInvalid229 = or i1 %cusan_isInvalidRight226, %cusan_isInvalidLeft228, !dbg !739
  br i1 %cusan_isInvalid229, label %cusan_warn230, label %mem.cont231, !dbg !739, !prof !15

mem.cont231:                                      ; preds = %cusan_warn230, %128
  %134 = load i32, ptr addrspace(1) %132, align 4, !dbg !739
  %135 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 %134, i32 %127, i32 %130) #15, !dbg !739, !srcloc !743
  %136 = extractvalue { i32, i32 } %135, 0, !dbg !739
  %137 = extractvalue { i32, i32 } %135, 1, !dbg !739
  %138 = getelementptr inbounds nuw [7 x i32], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %131, !dbg !739, !origUse0 !742
  %cusan_origPtrInt = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !739
  %cusan_gepPtrInt = ptrtoint ptr %138 to i64, !dbg !739
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !739
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !739
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !739
  %cusan_dynOff15 = add i64 %cusan_dynOff, 41, !dbg !739
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff15, !dbg !739
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !739
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !739
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !739
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !739
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !739
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !739
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !739
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !739
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !739
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP to i64, !dbg !739
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !739
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !739
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !739
  %cusan_isLocalShifted232 = lshr i64 %cusan_ptrInt, 48, !dbg !739
  %cusan_isLocal233 = and i64 %cusan_isLocalShifted232, 1, !dbg !739
  %cusan_dynOff234 = mul i64 %cusan_isLocal233, 8, !dbg !739
  %cusan_dynOff235 = add i64 %cusan_dynOff234, 41, !dbg !739
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !739
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !739
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !739
  %cusan_isLocali1 = trunc i64 %cusan_isLocal233 to i1, !dbg !739
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !739
  %cusan_tagPart236 = lshr i64 %cusan_ptrInt, %cusan_dynOff235, !dbg !739
  %cusan_tag237 = and i64 %cusan_tagPart236, 63, !dbg !739
  %cusan_alignMask = shl i64 8, %cusan_tag237, !dbg !739
  %cusan_alignMask238 = sub i64 %cusan_alignMask, 1, !dbg !739
  %cusan_alignMask239 = xor i64 %cusan_alignMask238, -1, !dbg !739
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask239, !dbg !739
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !739
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !739
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !739
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !739
  %cusan_isInvalid240 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !739
  %cusan_accessOff241 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !739
  %cusan_isInvalidLeft242 = icmp slt i64 %cusan_accessOff241, 8, !dbg !739
  %cusan_isInvalid243 = or i1 %cusan_isInvalid240, %cusan_isInvalidLeft242, !dbg !739
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid243, %cusan_isInvalidPtr, !dbg !739
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !739
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn244, label %mem.cont245, !dbg !739, !prof !15

mem.cont245:                                      ; preds = %cusan_warn244, %mem.cont231
  store i32 %136, ptr %cusan_rawPtr, align 4, !dbg !739, !cusan_instrumented !13
  %139 = add nuw nsw i32 %129, 1, !dbg !739
  %140 = icmp eq i32 %139, 6, !dbg !739
  br i1 %140, label %141, label %128, !dbg !739, !llvm.loop !744

141:                                              ; preds = %mem.cont245
  %.lcssa8 = phi i32 [ %137, %mem.cont245 ], !dbg !739
  %142 = lshr i32 %125, 23, !dbg !739
  %143 = and i32 %142, 224, !dbg !739
  %144 = add nsw i32 %143, -128, !dbg !739
  %145 = lshr exact i32 %144, 5, !dbg !739
  %146 = getelementptr inbounds nuw i8, ptr %cusan_allocaTaggedShiftedPtr, i64 24, !dbg !739, !origUse0 !742
  %cusan_origPtrInt16 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !739
  %cusan_gepPtrInt17 = ptrtoint ptr %146 to i64, !dbg !739
  %cusan_isLocalShifted18 = lshr i64 %cusan_origPtrInt16, 48, !dbg !739
  %cusan_isLocal19 = and i64 %cusan_isLocalShifted18, 1, !dbg !739
  %cusan_dynOff20 = mul i64 %cusan_isLocal19, 8, !dbg !739
  %cusan_dynOff21 = add i64 %cusan_dynOff20, 41, !dbg !739
  %cusan_tagPart22 = lshr i64 %cusan_origPtrInt16, %cusan_dynOff21, !dbg !739
  %cusan_tag23 = and i64 %cusan_tagPart22, 63, !dbg !739
  %cusan_shiftBaseSize24 = add i64 %cusan_tag23, 3, !dbg !739
  %cusan_leastBits25 = xor i64 %cusan_origPtrInt16, %cusan_gepPtrInt17, !dbg !739
  %cusan_isInvalid26 = lshr i64 %cusan_leastBits25, %cusan_shiftBaseSize24, !dbg !739
  %cusan_isInvalidCmp27 = icmp ugt i64 %cusan_isInvalid26, 0, !dbg !739
  %cusan_isInvalidZExt28 = zext i1 %cusan_isInvalidCmp27 to i64, !dbg !739
  %cusan_isInvalidShifted29 = shl i64 %cusan_isInvalidZExt28, 63, !dbg !739
  %cusan_newGEPInt30 = or i64 %cusan_gepPtrInt17, %cusan_isInvalidShifted29, !dbg !739
  %cusan_newGEP31 = inttoptr i64 %cusan_newGEPInt30 to ptr, !dbg !739
  %cusan_ptrInt246 = ptrtoint ptr %cusan_newGEP31 to i64, !dbg !739
  %cusan_isInvalidPtr247 = icmp uge i64 %cusan_ptrInt246, -9223372036854775808, !dbg !739
  %cusan_rawPtrInt248 = and i64 %cusan_ptrInt246, -1152640029630136321, !dbg !739
  %cusan_rawPtr249 = inttoptr i64 %cusan_rawPtrInt248 to ptr, !dbg !739
  %cusan_isLocalShifted250 = lshr i64 %cusan_ptrInt246, 48, !dbg !739
  %cusan_isLocal251 = and i64 %cusan_isLocalShifted250, 1, !dbg !739
  %cusan_dynOff252 = mul i64 %cusan_isLocal251, 8, !dbg !739
  %cusan_dynOff253 = add i64 %cusan_dynOff252, 41, !dbg !739
  %cusan_ptrEpoch254 = lshr i64 %cusan_ptrInt246, 54, !dbg !739
  %cusan_ptrEpochCast255 = trunc i64 %cusan_ptrEpoch254 to i8, !dbg !739
  %cusan_isEpochInvalid256 = icmp ugt i8 %cusan_ptrEpochCast255, %cusan_epochRem, !dbg !739
  %cusan_isLocali1257 = trunc i64 %cusan_isLocal251 to i1, !dbg !739
  %cusan_isEpochInvalidOrPtr258 = and i1 %cusan_isEpochInvalid256, %cusan_isLocali1257, !dbg !739
  %cusan_tagPart259 = lshr i64 %cusan_ptrInt246, %cusan_dynOff253, !dbg !739
  %cusan_tag260 = and i64 %cusan_tagPart259, 63, !dbg !739
  %cusan_alignMask261 = shl i64 8, %cusan_tag260, !dbg !739
  %cusan_alignMask262 = sub i64 %cusan_alignMask261, 1, !dbg !739
  %cusan_alignMask263 = xor i64 %cusan_alignMask262, -1, !dbg !739
  %cusan_alignedPtrInt264 = and i64 %cusan_rawPtrInt248, %cusan_alignMask263, !dbg !739
  %cusan_alignedPtr265 = inttoptr i64 %cusan_alignedPtrInt264 to ptr, !dbg !739
  %cusan_exactSize266 = load i64, ptr %cusan_alignedPtr265, align 8, !dbg !739
  %cusan_bound267 = add i64 %cusan_rawPtrInt248, 4, !dbg !739
  %cusan_sizeBound268 = add i64 %cusan_alignedPtrInt264, %cusan_exactSize266, !dbg !739
  %cusan_isInvalid269 = icmp ugt i64 %cusan_bound267, %cusan_sizeBound268, !dbg !739
  %cusan_accessOff270 = sub i64 %cusan_rawPtrInt248, %cusan_alignedPtrInt264, !dbg !739
  %cusan_isInvalidLeft271 = icmp slt i64 %cusan_accessOff270, 8, !dbg !739
  %cusan_isInvalid272 = or i1 %cusan_isInvalid269, %cusan_isInvalidLeft271, !dbg !739
  %cusan_isInvalidFinal273 = or i1 %cusan_isInvalid272, %cusan_isInvalidPtr247, !dbg !739
  %cusan_isInvalidOrEpoch274 = or i1 %cusan_isInvalidFinal273, %cusan_isEpochInvalidOrPtr258, !dbg !739
  br i1 %cusan_isInvalidOrEpoch274, label %cusan_warn275, label %mem.cont276, !dbg !739, !prof !15

mem.cont276:                                      ; preds = %cusan_warn275, %141
  store i32 %.lcssa8, ptr %cusan_rawPtr249, align 4, !dbg !739, !cusan_instrumented !13
  %147 = sub nsw i32 6, %145, !dbg !739
  %148 = sext i32 %147 to i64, !dbg !739
  %149 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %148, !dbg !739, !origUse0 !742
  %cusan_origPtrInt32 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !739
  %cusan_gepPtrInt33 = ptrtoint ptr %149 to i64, !dbg !739
  %cusan_isLocalShifted34 = lshr i64 %cusan_origPtrInt32, 48, !dbg !739
  %cusan_isLocal35 = and i64 %cusan_isLocalShifted34, 1, !dbg !739
  %cusan_dynOff36 = mul i64 %cusan_isLocal35, 8, !dbg !739
  %cusan_dynOff37 = add i64 %cusan_dynOff36, 41, !dbg !739
  %cusan_tagPart38 = lshr i64 %cusan_origPtrInt32, %cusan_dynOff37, !dbg !739
  %cusan_tag39 = and i64 %cusan_tagPart38, 63, !dbg !739
  %cusan_shiftBaseSize40 = add i64 %cusan_tag39, 3, !dbg !739
  %cusan_leastBits41 = xor i64 %cusan_origPtrInt32, %cusan_gepPtrInt33, !dbg !739
  %cusan_isInvalid42 = lshr i64 %cusan_leastBits41, %cusan_shiftBaseSize40, !dbg !739
  %cusan_isInvalidCmp43 = icmp ugt i64 %cusan_isInvalid42, 0, !dbg !739
  %cusan_isInvalidZExt44 = zext i1 %cusan_isInvalidCmp43 to i64, !dbg !739
  %cusan_isInvalidShifted45 = shl i64 %cusan_isInvalidZExt44, 63, !dbg !739
  %cusan_newGEPInt46 = or i64 %cusan_gepPtrInt33, %cusan_isInvalidShifted45, !dbg !739
  %cusan_newGEP47 = inttoptr i64 %cusan_newGEPInt46 to ptr, !dbg !739
  %cusan_ptrInt277 = ptrtoint ptr %cusan_newGEP47 to i64, !dbg !739
  %cusan_isInvalidPtr278 = icmp uge i64 %cusan_ptrInt277, -9223372036854775808, !dbg !739
  %cusan_rawPtrInt279 = and i64 %cusan_ptrInt277, -1152640029630136321, !dbg !739
  %cusan_rawPtr280 = inttoptr i64 %cusan_rawPtrInt279 to ptr, !dbg !739
  %cusan_isLocalShifted281 = lshr i64 %cusan_ptrInt277, 48, !dbg !739
  %cusan_isLocal282 = and i64 %cusan_isLocalShifted281, 1, !dbg !739
  %cusan_dynOff283 = mul i64 %cusan_isLocal282, 8, !dbg !739
  %cusan_dynOff284 = add i64 %cusan_dynOff283, 41, !dbg !739
  %cusan_ptrEpoch285 = lshr i64 %cusan_ptrInt277, 54, !dbg !739
  %cusan_ptrEpochCast286 = trunc i64 %cusan_ptrEpoch285 to i8, !dbg !739
  %cusan_isEpochInvalid287 = icmp ugt i8 %cusan_ptrEpochCast286, %cusan_epochRem, !dbg !739
  %cusan_isLocali1288 = trunc i64 %cusan_isLocal282 to i1, !dbg !739
  %cusan_isEpochInvalidOrPtr289 = and i1 %cusan_isEpochInvalid287, %cusan_isLocali1288, !dbg !739
  %cusan_tagPart290 = lshr i64 %cusan_ptrInt277, %cusan_dynOff284, !dbg !739
  %cusan_tag291 = and i64 %cusan_tagPart290, 63, !dbg !739
  %cusan_alignMask292 = shl i64 8, %cusan_tag291, !dbg !739
  %cusan_alignMask293 = sub i64 %cusan_alignMask292, 1, !dbg !739
  %cusan_alignMask294 = xor i64 %cusan_alignMask293, -1, !dbg !739
  %cusan_alignedPtrInt295 = and i64 %cusan_rawPtrInt279, %cusan_alignMask294, !dbg !739
  %cusan_alignedPtr296 = inttoptr i64 %cusan_alignedPtrInt295 to ptr, !dbg !739
  %cusan_exactSize297 = load i64, ptr %cusan_alignedPtr296, align 8, !dbg !739
  %cusan_bound298 = add i64 %cusan_rawPtrInt279, 4, !dbg !739
  %cusan_sizeBound299 = add i64 %cusan_alignedPtrInt295, %cusan_exactSize297, !dbg !739
  %cusan_isInvalid300 = icmp ugt i64 %cusan_bound298, %cusan_sizeBound299, !dbg !739
  %cusan_accessOff301 = sub i64 %cusan_rawPtrInt279, %cusan_alignedPtrInt295, !dbg !739
  %cusan_isInvalidLeft302 = icmp slt i64 %cusan_accessOff301, 8, !dbg !739
  %cusan_isInvalid303 = or i1 %cusan_isInvalid300, %cusan_isInvalidLeft302, !dbg !739
  %cusan_isInvalidFinal304 = or i1 %cusan_isInvalid303, %cusan_isInvalidPtr278, !dbg !739
  %cusan_isInvalidOrEpoch305 = or i1 %cusan_isInvalidFinal304, %cusan_isEpochInvalidOrPtr289, !dbg !739
  br i1 %cusan_isInvalidOrEpoch305, label %cusan_warn306, label %mem.cont307, !dbg !739, !prof !15

mem.cont307:                                      ; preds = %cusan_warn306, %mem.cont276
  %150 = load i32, ptr %cusan_rawPtr280, align 4, !dbg !739, !cusan_instrumented !13
  %151 = sub nsw i32 5, %145, !dbg !739
  %152 = sext i32 %151 to i64, !dbg !739
  %153 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %152, !dbg !739, !origUse0 !742
  %cusan_origPtrInt48 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !739
  %cusan_gepPtrInt49 = ptrtoint ptr %153 to i64, !dbg !739
  %cusan_isLocalShifted50 = lshr i64 %cusan_origPtrInt48, 48, !dbg !739
  %cusan_isLocal51 = and i64 %cusan_isLocalShifted50, 1, !dbg !739
  %cusan_dynOff52 = mul i64 %cusan_isLocal51, 8, !dbg !739
  %cusan_dynOff53 = add i64 %cusan_dynOff52, 41, !dbg !739
  %cusan_tagPart54 = lshr i64 %cusan_origPtrInt48, %cusan_dynOff53, !dbg !739
  %cusan_tag55 = and i64 %cusan_tagPart54, 63, !dbg !739
  %cusan_shiftBaseSize56 = add i64 %cusan_tag55, 3, !dbg !739
  %cusan_leastBits57 = xor i64 %cusan_origPtrInt48, %cusan_gepPtrInt49, !dbg !739
  %cusan_isInvalid58 = lshr i64 %cusan_leastBits57, %cusan_shiftBaseSize56, !dbg !739
  %cusan_isInvalidCmp59 = icmp ugt i64 %cusan_isInvalid58, 0, !dbg !739
  %cusan_isInvalidZExt60 = zext i1 %cusan_isInvalidCmp59 to i64, !dbg !739
  %cusan_isInvalidShifted61 = shl i64 %cusan_isInvalidZExt60, 63, !dbg !739
  %cusan_newGEPInt62 = or i64 %cusan_gepPtrInt49, %cusan_isInvalidShifted61, !dbg !739
  %cusan_newGEP63 = inttoptr i64 %cusan_newGEPInt62 to ptr, !dbg !739
  %cusan_ptrInt308 = ptrtoint ptr %cusan_newGEP63 to i64, !dbg !739
  %cusan_isInvalidPtr309 = icmp uge i64 %cusan_ptrInt308, -9223372036854775808, !dbg !739
  %cusan_rawPtrInt310 = and i64 %cusan_ptrInt308, -1152640029630136321, !dbg !739
  %cusan_rawPtr311 = inttoptr i64 %cusan_rawPtrInt310 to ptr, !dbg !739
  %cusan_isLocalShifted312 = lshr i64 %cusan_ptrInt308, 48, !dbg !739
  %cusan_isLocal313 = and i64 %cusan_isLocalShifted312, 1, !dbg !739
  %cusan_dynOff314 = mul i64 %cusan_isLocal313, 8, !dbg !739
  %cusan_dynOff315 = add i64 %cusan_dynOff314, 41, !dbg !739
  %cusan_ptrEpoch316 = lshr i64 %cusan_ptrInt308, 54, !dbg !739
  %cusan_ptrEpochCast317 = trunc i64 %cusan_ptrEpoch316 to i8, !dbg !739
  %cusan_isEpochInvalid318 = icmp ugt i8 %cusan_ptrEpochCast317, %cusan_epochRem, !dbg !739
  %cusan_isLocali1319 = trunc i64 %cusan_isLocal313 to i1, !dbg !739
  %cusan_isEpochInvalidOrPtr320 = and i1 %cusan_isEpochInvalid318, %cusan_isLocali1319, !dbg !739
  %cusan_tagPart321 = lshr i64 %cusan_ptrInt308, %cusan_dynOff315, !dbg !739
  %cusan_tag322 = and i64 %cusan_tagPart321, 63, !dbg !739
  %cusan_alignMask323 = shl i64 8, %cusan_tag322, !dbg !739
  %cusan_alignMask324 = sub i64 %cusan_alignMask323, 1, !dbg !739
  %cusan_alignMask325 = xor i64 %cusan_alignMask324, -1, !dbg !739
  %cusan_alignedPtrInt326 = and i64 %cusan_rawPtrInt310, %cusan_alignMask325, !dbg !739
  %cusan_alignedPtr327 = inttoptr i64 %cusan_alignedPtrInt326 to ptr, !dbg !739
  %cusan_exactSize328 = load i64, ptr %cusan_alignedPtr327, align 8, !dbg !739
  %cusan_bound329 = add i64 %cusan_rawPtrInt310, 4, !dbg !739
  %cusan_sizeBound330 = add i64 %cusan_alignedPtrInt326, %cusan_exactSize328, !dbg !739
  %cusan_isInvalid331 = icmp ugt i64 %cusan_bound329, %cusan_sizeBound330, !dbg !739
  %cusan_accessOff332 = sub i64 %cusan_rawPtrInt310, %cusan_alignedPtrInt326, !dbg !739
  %cusan_isInvalidLeft333 = icmp slt i64 %cusan_accessOff332, 8, !dbg !739
  %cusan_isInvalid334 = or i1 %cusan_isInvalid331, %cusan_isInvalidLeft333, !dbg !739
  %cusan_isInvalidFinal335 = or i1 %cusan_isInvalid334, %cusan_isInvalidPtr309, !dbg !739
  %cusan_isInvalidOrEpoch336 = or i1 %cusan_isInvalidFinal335, %cusan_isEpochInvalidOrPtr320, !dbg !739
  br i1 %cusan_isInvalidOrEpoch336, label %cusan_warn337, label %mem.cont338, !dbg !739, !prof !15

mem.cont338:                                      ; preds = %cusan_warn337, %mem.cont307
  %154 = load i32, ptr %cusan_rawPtr311, align 4, !dbg !739, !cusan_instrumented !13
  %155 = freeze i32 %154, !dbg !739
  %156 = and i32 %125, 260046848, !dbg !739
  %157 = icmp eq i32 %156, 0, !dbg !739
  br i1 %157, label %164, label %158, !dbg !739

158:                                              ; preds = %mem.cont338
  %159 = sub nsw i32 4, %145, !dbg !739
  %160 = sext i32 %159 to i64
  %161 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr, i64 0, i64 %160, !origUse0 !742
  %cusan_origPtrInt64 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr to i64, !dbg !739
  %cusan_gepPtrInt65 = ptrtoint ptr %161 to i64, !dbg !739
  %cusan_isLocalShifted66 = lshr i64 %cusan_origPtrInt64, 48, !dbg !739
  %cusan_isLocal67 = and i64 %cusan_isLocalShifted66, 1, !dbg !739
  %cusan_dynOff68 = mul i64 %cusan_isLocal67, 8, !dbg !739
  %cusan_dynOff69 = add i64 %cusan_dynOff68, 41, !dbg !739
  %cusan_tagPart70 = lshr i64 %cusan_origPtrInt64, %cusan_dynOff69, !dbg !739
  %cusan_tag71 = and i64 %cusan_tagPart70, 63, !dbg !739
  %cusan_shiftBaseSize72 = add i64 %cusan_tag71, 3, !dbg !739
  %cusan_leastBits73 = xor i64 %cusan_origPtrInt64, %cusan_gepPtrInt65, !dbg !739
  %cusan_isInvalid74 = lshr i64 %cusan_leastBits73, %cusan_shiftBaseSize72, !dbg !739
  %cusan_isInvalidCmp75 = icmp ugt i64 %cusan_isInvalid74, 0, !dbg !739
  %cusan_isInvalidZExt76 = zext i1 %cusan_isInvalidCmp75 to i64, !dbg !739
  %cusan_isInvalidShifted77 = shl i64 %cusan_isInvalidZExt76, 63, !dbg !739
  %cusan_newGEPInt78 = or i64 %cusan_gepPtrInt65, %cusan_isInvalidShifted77, !dbg !739
  %cusan_newGEP79 = inttoptr i64 %cusan_newGEPInt78 to ptr, !dbg !739
  %cusan_ptrInt339 = ptrtoint ptr %cusan_newGEP79 to i64, !dbg !739
  %cusan_isInvalidPtr340 = icmp uge i64 %cusan_ptrInt339, -9223372036854775808, !dbg !739
  %cusan_rawPtrInt341 = and i64 %cusan_ptrInt339, -1152640029630136321, !dbg !739
  %cusan_rawPtr342 = inttoptr i64 %cusan_rawPtrInt341 to ptr, !dbg !739
  %cusan_isLocalShifted343 = lshr i64 %cusan_ptrInt339, 48, !dbg !739
  %cusan_isLocal344 = and i64 %cusan_isLocalShifted343, 1, !dbg !739
  %cusan_dynOff345 = mul i64 %cusan_isLocal344, 8, !dbg !739
  %cusan_dynOff346 = add i64 %cusan_dynOff345, 41, !dbg !739
  %cusan_ptrEpoch347 = lshr i64 %cusan_ptrInt339, 54, !dbg !739
  %cusan_ptrEpochCast348 = trunc i64 %cusan_ptrEpoch347 to i8, !dbg !739
  %cusan_isEpochInvalid349 = icmp ugt i8 %cusan_ptrEpochCast348, %cusan_epochRem, !dbg !739
  %cusan_isLocali1350 = trunc i64 %cusan_isLocal344 to i1, !dbg !739
  %cusan_isEpochInvalidOrPtr351 = and i1 %cusan_isEpochInvalid349, %cusan_isLocali1350, !dbg !739
  %cusan_tagPart352 = lshr i64 %cusan_ptrInt339, %cusan_dynOff346, !dbg !739
  %cusan_tag353 = and i64 %cusan_tagPart352, 63, !dbg !739
  %cusan_alignMask354 = shl i64 8, %cusan_tag353, !dbg !739
  %cusan_alignMask355 = sub i64 %cusan_alignMask354, 1, !dbg !739
  %cusan_alignMask356 = xor i64 %cusan_alignMask355, -1, !dbg !739
  %cusan_alignedPtrInt357 = and i64 %cusan_rawPtrInt341, %cusan_alignMask356, !dbg !739
  %cusan_alignedPtr358 = inttoptr i64 %cusan_alignedPtrInt357 to ptr, !dbg !739
  %cusan_exactSize359 = load i64, ptr %cusan_alignedPtr358, align 8, !dbg !739
  %cusan_bound360 = add i64 %cusan_rawPtrInt341, 4, !dbg !739
  %cusan_sizeBound361 = add i64 %cusan_alignedPtrInt357, %cusan_exactSize359, !dbg !739
  %cusan_isInvalid362 = icmp ugt i64 %cusan_bound360, %cusan_sizeBound361, !dbg !739
  %cusan_accessOff363 = sub i64 %cusan_rawPtrInt341, %cusan_alignedPtrInt357, !dbg !739
  %cusan_isInvalidLeft364 = icmp slt i64 %cusan_accessOff363, 8, !dbg !739
  %cusan_isInvalid365 = or i1 %cusan_isInvalid362, %cusan_isInvalidLeft364, !dbg !739
  %cusan_isInvalidFinal366 = or i1 %cusan_isInvalid365, %cusan_isInvalidPtr340, !dbg !739
  %cusan_isInvalidOrEpoch367 = or i1 %cusan_isInvalidFinal366, %cusan_isEpochInvalidOrPtr351, !dbg !739
  br i1 %cusan_isInvalidOrEpoch367, label %cusan_warn368, label %mem.cont369, !dbg !739, !prof !15

mem.cont369:                                      ; preds = %cusan_warn368, %158
  %162 = load i32, ptr %cusan_rawPtr342, align 4, !dbg !739, !cusan_instrumented !13
  %163 = tail call i32 @llvm.fshl.i32(i32 %155, i32 %162, i32 %142), !dbg !739
  br label %164, !dbg !739

164:                                              ; preds = %mem.cont369, %mem.cont338
  %165 = phi i32 [ %163, %mem.cont369 ], [ %155, %mem.cont338 ], !dbg !739
  %166 = tail call i32 @llvm.fshl.i32(i32 %150, i32 %155, i32 %142), !dbg !739
  %167 = lshr i32 %166, 30, !dbg !739
  %168 = tail call i32 @llvm.fshl.i32(i32 %166, i32 %165, i32 2), !dbg !739
  %169 = shl i32 %165, 2, !dbg !739
  %170 = lshr i32 %168, 31, !dbg !739
  %171 = add nuw nsw i32 %170, %167, !dbg !739
  %172 = sub nsw i32 0, %171, !dbg !739
  %173 = icmp slt i32 %125, 0, !dbg !739
  %174 = select i1 %173, i32 %172, i32 %171, !dbg !739
  %175 = xor i32 %168, %125, !dbg !739
  %176 = ashr i32 %168, 31, !dbg !739
  %177 = xor i32 %176, %168, !dbg !739
  %178 = xor i32 %176, %169, !dbg !739
  %179 = zext i32 %177 to i64, !dbg !739
  %180 = shl nuw i64 %179, 32, !dbg !739
  %181 = zext i32 %178 to i64, !dbg !739
  %182 = or disjoint i64 %180, %181, !dbg !739
  %183 = sitofp i64 %182 to double, !dbg !739
  %184 = fmul double %183, 0x3BF921FB54442D19, !dbg !739
  %185 = fptrunc double %184 to float, !dbg !739
  %186 = fneg float %185, !dbg !739
  %187 = icmp slt i32 %175, 0, !dbg !739
  %188 = select i1 %187, float %186, float %185, !dbg !739
  br label %189, !dbg !739

189:                                              ; preds = %164, %122, %107
  %190 = phi i32 [ %113, %107 ], [ 0, %122 ], [ %174, %164 ], !dbg !739
  %191 = phi float [ %117, %107 ], [ %123, %122 ], [ %188, %164 ], !dbg !739
  %192 = add i32 %190, 1, !dbg !739
  %193 = tail call float @llvm.nvvm.mul.rn.f(float %191, float %191) #14, !dbg !739
  %194 = and i32 %190, 1, !dbg !739
  %195 = icmp eq i32 %194, 0, !dbg !739
  %196 = select i1 %195, float 1.000000e+00, float %191, !dbg !739
  %197 = tail call float @llvm.fma.f32(float %193, float %196, float 0.000000e+00), !dbg !739
  %198 = tail call float @llvm.fma.f32(float %193, float 0x3EF9758000000000, float 0xBF56C0FDA0000000), !dbg !739
  %199 = select i1 %195, float %198, float 0xBF29A82A60000000, !dbg !739
  %200 = select i1 %195, float 0x3FA5555760000000, float 0x3F8110BC80000000, !dbg !739
  %201 = tail call float @llvm.fma.f32(float %199, float %193, float %200), !dbg !739
  %202 = select i1 %195, float 0xBFDFFFFFE0000000, float 0xBFC5555500000000, !dbg !739
  %203 = tail call float @llvm.fma.f32(float %201, float %193, float %202), !dbg !739
  %204 = tail call float @llvm.fma.f32(float %203, float %197, float %196), !dbg !739
  %205 = and i32 %192, 2, !dbg !739
  %206 = icmp eq i32 %205, 0, !dbg !739
  %207 = fsub float 0.000000e+00, %204, !dbg !739
  %208 = select i1 %206, float %204, float %207, !dbg !739
  store volatile i64 0, ptr %18, align 8, !dbg !739
  call void @llvm.lifetime.end.p0(i64 28, ptr nonnull %18), !dbg !739, !origUse1 !742
  call void @llvm.lifetime.start.p0(i64 28, ptr nonnull %19), !dbg !746, !origUse1 !749
  br i1 %119, label %278, label %209, !dbg !746

209:                                              ; preds = %189
  %210 = fcmp oeq float %118, 0x7FF0000000000000, !dbg !746
  br i1 %210, label %211, label %213, !dbg !746

211:                                              ; preds = %209
  %212 = tail call float @llvm.nvvm.mul.rn.f(float %111, float 0.000000e+00) #14, !dbg !746
  br label %278, !dbg !746

213:                                              ; preds = %209
  %214 = bitcast float %111 to i32, !dbg !746
  %215 = shl i32 %214, 8, !dbg !746
  %216 = or i32 %215, -2147483648, !dbg !746
  br label %217, !dbg !746

217:                                              ; preds = %mem.cont407, %213
  %218 = phi i32 [ 0, %213 ], [ %228, %mem.cont407 ]
  %219 = phi i32 [ 0, %213 ], [ %226, %mem.cont407 ]
  %220 = zext nneg i32 %218 to i64, !dbg !746
  %221 = getelementptr inbounds nuw [6 x i32], ptr addrspace(1) @__cudart_i2opi_f, i64 0, i64 %220, !dbg !746
  %cusan_lowerV370 = ptrtoint ptr addrspace(1) %221 to i64, !dbg !746
  %222 = add i64 %cusan_lowerV370, 4, !dbg !746
  %cusan_isInvalidRight371 = icmp ugt i64 %222, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_f to ptr) to i64), i64 24), !dbg !746
  %cusan_accessOff372 = sub i64 %cusan_lowerV370, ptrtoint (ptr addrspacecast (ptr addrspace(1) @__cudart_i2opi_f to ptr) to i64), !dbg !746
  %cusan_isInvalidLeft373 = icmp slt i64 %cusan_accessOff372, 0, !dbg !746
  %cusan_isInvalid374 = or i1 %cusan_isInvalidRight371, %cusan_isInvalidLeft373, !dbg !746
  br i1 %cusan_isInvalid374, label %cusan_warn375, label %mem.cont376, !dbg !746, !prof !15

mem.cont376:                                      ; preds = %cusan_warn375, %217
  %223 = load i32, ptr addrspace(1) %221, align 4, !dbg !746
  %224 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 %223, i32 %216, i32 %219) #15, !dbg !746, !srcloc !743
  %225 = extractvalue { i32, i32 } %224, 0, !dbg !746
  %226 = extractvalue { i32, i32 } %224, 1, !dbg !746
  %227 = getelementptr inbounds nuw [7 x i32], ptr %cusan_allocaTaggedShiftedPtr14, i64 0, i64 %220, !dbg !746, !origUse0 !749
  %cusan_origPtrInt80 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr14 to i64, !dbg !746
  %cusan_gepPtrInt81 = ptrtoint ptr %227 to i64, !dbg !746
  %cusan_isLocalShifted82 = lshr i64 %cusan_origPtrInt80, 48, !dbg !746
  %cusan_isLocal83 = and i64 %cusan_isLocalShifted82, 1, !dbg !746
  %cusan_dynOff84 = mul i64 %cusan_isLocal83, 8, !dbg !746
  %cusan_dynOff85 = add i64 %cusan_dynOff84, 41, !dbg !746
  %cusan_tagPart86 = lshr i64 %cusan_origPtrInt80, %cusan_dynOff85, !dbg !746
  %cusan_tag87 = and i64 %cusan_tagPart86, 63, !dbg !746
  %cusan_shiftBaseSize88 = add i64 %cusan_tag87, 3, !dbg !746
  %cusan_leastBits89 = xor i64 %cusan_origPtrInt80, %cusan_gepPtrInt81, !dbg !746
  %cusan_isInvalid90 = lshr i64 %cusan_leastBits89, %cusan_shiftBaseSize88, !dbg !746
  %cusan_isInvalidCmp91 = icmp ugt i64 %cusan_isInvalid90, 0, !dbg !746
  %cusan_isInvalidZExt92 = zext i1 %cusan_isInvalidCmp91 to i64, !dbg !746
  %cusan_isInvalidShifted93 = shl i64 %cusan_isInvalidZExt92, 63, !dbg !746
  %cusan_newGEPInt94 = or i64 %cusan_gepPtrInt81, %cusan_isInvalidShifted93, !dbg !746
  %cusan_newGEP95 = inttoptr i64 %cusan_newGEPInt94 to ptr, !dbg !746
  %cusan_ptrInt377 = ptrtoint ptr %cusan_newGEP95 to i64, !dbg !746
  %cusan_isInvalidPtr378 = icmp uge i64 %cusan_ptrInt377, -9223372036854775808, !dbg !746
  %cusan_rawPtrInt379 = and i64 %cusan_ptrInt377, -1152640029630136321, !dbg !746
  %cusan_rawPtr380 = inttoptr i64 %cusan_rawPtrInt379 to ptr, !dbg !746
  %cusan_isLocalShifted381 = lshr i64 %cusan_ptrInt377, 48, !dbg !746
  %cusan_isLocal382 = and i64 %cusan_isLocalShifted381, 1, !dbg !746
  %cusan_dynOff383 = mul i64 %cusan_isLocal382, 8, !dbg !746
  %cusan_dynOff384 = add i64 %cusan_dynOff383, 41, !dbg !746
  %cusan_ptrEpoch385 = lshr i64 %cusan_ptrInt377, 54, !dbg !746
  %cusan_ptrEpochCast386 = trunc i64 %cusan_ptrEpoch385 to i8, !dbg !746
  %cusan_isEpochInvalid387 = icmp ugt i8 %cusan_ptrEpochCast386, %cusan_epochRem, !dbg !746
  %cusan_isLocali1388 = trunc i64 %cusan_isLocal382 to i1, !dbg !746
  %cusan_isEpochInvalidOrPtr389 = and i1 %cusan_isEpochInvalid387, %cusan_isLocali1388, !dbg !746
  %cusan_tagPart390 = lshr i64 %cusan_ptrInt377, %cusan_dynOff384, !dbg !746
  %cusan_tag391 = and i64 %cusan_tagPart390, 63, !dbg !746
  %cusan_alignMask392 = shl i64 8, %cusan_tag391, !dbg !746
  %cusan_alignMask393 = sub i64 %cusan_alignMask392, 1, !dbg !746
  %cusan_alignMask394 = xor i64 %cusan_alignMask393, -1, !dbg !746
  %cusan_alignedPtrInt395 = and i64 %cusan_rawPtrInt379, %cusan_alignMask394, !dbg !746
  %cusan_alignedPtr396 = inttoptr i64 %cusan_alignedPtrInt395 to ptr, !dbg !746
  %cusan_exactSize397 = load i64, ptr %cusan_alignedPtr396, align 8, !dbg !746
  %cusan_bound398 = add i64 %cusan_rawPtrInt379, 4, !dbg !746
  %cusan_sizeBound399 = add i64 %cusan_alignedPtrInt395, %cusan_exactSize397, !dbg !746
  %cusan_isInvalid400 = icmp ugt i64 %cusan_bound398, %cusan_sizeBound399, !dbg !746
  %cusan_accessOff401 = sub i64 %cusan_rawPtrInt379, %cusan_alignedPtrInt395, !dbg !746
  %cusan_isInvalidLeft402 = icmp slt i64 %cusan_accessOff401, 8, !dbg !746
  %cusan_isInvalid403 = or i1 %cusan_isInvalid400, %cusan_isInvalidLeft402, !dbg !746
  %cusan_isInvalidFinal404 = or i1 %cusan_isInvalid403, %cusan_isInvalidPtr378, !dbg !746
  %cusan_isInvalidOrEpoch405 = or i1 %cusan_isInvalidFinal404, %cusan_isEpochInvalidOrPtr389, !dbg !746
  br i1 %cusan_isInvalidOrEpoch405, label %cusan_warn406, label %mem.cont407, !dbg !746, !prof !15

mem.cont407:                                      ; preds = %cusan_warn406, %mem.cont376
  store i32 %225, ptr %cusan_rawPtr380, align 4, !dbg !746, !cusan_instrumented !13
  %228 = add nuw nsw i32 %218, 1, !dbg !746
  %229 = icmp eq i32 %228, 6, !dbg !746
  br i1 %229, label %230, label %217, !dbg !746, !llvm.loop !750

230:                                              ; preds = %mem.cont407
  %.lcssa = phi i32 [ %226, %mem.cont407 ], !dbg !746
  %231 = lshr i32 %214, 23, !dbg !746
  %232 = and i32 %231, 224, !dbg !746
  %233 = add nsw i32 %232, -128, !dbg !746
  %234 = lshr exact i32 %233, 5, !dbg !746
  %235 = getelementptr inbounds nuw i8, ptr %cusan_allocaTaggedShiftedPtr14, i64 24, !dbg !746, !origUse0 !749
  %cusan_origPtrInt96 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr14 to i64, !dbg !746
  %cusan_gepPtrInt97 = ptrtoint ptr %235 to i64, !dbg !746
  %cusan_isLocalShifted98 = lshr i64 %cusan_origPtrInt96, 48, !dbg !746
  %cusan_isLocal99 = and i64 %cusan_isLocalShifted98, 1, !dbg !746
  %cusan_dynOff100 = mul i64 %cusan_isLocal99, 8, !dbg !746
  %cusan_dynOff101 = add i64 %cusan_dynOff100, 41, !dbg !746
  %cusan_tagPart102 = lshr i64 %cusan_origPtrInt96, %cusan_dynOff101, !dbg !746
  %cusan_tag103 = and i64 %cusan_tagPart102, 63, !dbg !746
  %cusan_shiftBaseSize104 = add i64 %cusan_tag103, 3, !dbg !746
  %cusan_leastBits105 = xor i64 %cusan_origPtrInt96, %cusan_gepPtrInt97, !dbg !746
  %cusan_isInvalid106 = lshr i64 %cusan_leastBits105, %cusan_shiftBaseSize104, !dbg !746
  %cusan_isInvalidCmp107 = icmp ugt i64 %cusan_isInvalid106, 0, !dbg !746
  %cusan_isInvalidZExt108 = zext i1 %cusan_isInvalidCmp107 to i64, !dbg !746
  %cusan_isInvalidShifted109 = shl i64 %cusan_isInvalidZExt108, 63, !dbg !746
  %cusan_newGEPInt110 = or i64 %cusan_gepPtrInt97, %cusan_isInvalidShifted109, !dbg !746
  %cusan_newGEP111 = inttoptr i64 %cusan_newGEPInt110 to ptr, !dbg !746
  %cusan_ptrInt408 = ptrtoint ptr %cusan_newGEP111 to i64, !dbg !746
  %cusan_isInvalidPtr409 = icmp uge i64 %cusan_ptrInt408, -9223372036854775808, !dbg !746
  %cusan_rawPtrInt410 = and i64 %cusan_ptrInt408, -1152640029630136321, !dbg !746
  %cusan_rawPtr411 = inttoptr i64 %cusan_rawPtrInt410 to ptr, !dbg !746
  %cusan_isLocalShifted412 = lshr i64 %cusan_ptrInt408, 48, !dbg !746
  %cusan_isLocal413 = and i64 %cusan_isLocalShifted412, 1, !dbg !746
  %cusan_dynOff414 = mul i64 %cusan_isLocal413, 8, !dbg !746
  %cusan_dynOff415 = add i64 %cusan_dynOff414, 41, !dbg !746
  %cusan_ptrEpoch416 = lshr i64 %cusan_ptrInt408, 54, !dbg !746
  %cusan_ptrEpochCast417 = trunc i64 %cusan_ptrEpoch416 to i8, !dbg !746
  %cusan_isEpochInvalid418 = icmp ugt i8 %cusan_ptrEpochCast417, %cusan_epochRem, !dbg !746
  %cusan_isLocali1419 = trunc i64 %cusan_isLocal413 to i1, !dbg !746
  %cusan_isEpochInvalidOrPtr420 = and i1 %cusan_isEpochInvalid418, %cusan_isLocali1419, !dbg !746
  %cusan_tagPart421 = lshr i64 %cusan_ptrInt408, %cusan_dynOff415, !dbg !746
  %cusan_tag422 = and i64 %cusan_tagPart421, 63, !dbg !746
  %cusan_alignMask423 = shl i64 8, %cusan_tag422, !dbg !746
  %cusan_alignMask424 = sub i64 %cusan_alignMask423, 1, !dbg !746
  %cusan_alignMask425 = xor i64 %cusan_alignMask424, -1, !dbg !746
  %cusan_alignedPtrInt426 = and i64 %cusan_rawPtrInt410, %cusan_alignMask425, !dbg !746
  %cusan_alignedPtr427 = inttoptr i64 %cusan_alignedPtrInt426 to ptr, !dbg !746
  %cusan_exactSize428 = load i64, ptr %cusan_alignedPtr427, align 8, !dbg !746
  %cusan_bound429 = add i64 %cusan_rawPtrInt410, 4, !dbg !746
  %cusan_sizeBound430 = add i64 %cusan_alignedPtrInt426, %cusan_exactSize428, !dbg !746
  %cusan_isInvalid431 = icmp ugt i64 %cusan_bound429, %cusan_sizeBound430, !dbg !746
  %cusan_accessOff432 = sub i64 %cusan_rawPtrInt410, %cusan_alignedPtrInt426, !dbg !746
  %cusan_isInvalidLeft433 = icmp slt i64 %cusan_accessOff432, 8, !dbg !746
  %cusan_isInvalid434 = or i1 %cusan_isInvalid431, %cusan_isInvalidLeft433, !dbg !746
  %cusan_isInvalidFinal435 = or i1 %cusan_isInvalid434, %cusan_isInvalidPtr409, !dbg !746
  %cusan_isInvalidOrEpoch436 = or i1 %cusan_isInvalidFinal435, %cusan_isEpochInvalidOrPtr420, !dbg !746
  br i1 %cusan_isInvalidOrEpoch436, label %cusan_warn437, label %mem.cont438, !dbg !746, !prof !15

mem.cont438:                                      ; preds = %cusan_warn437, %230
  store i32 %.lcssa, ptr %cusan_rawPtr411, align 4, !dbg !746, !cusan_instrumented !13
  %236 = sub nsw i32 6, %234, !dbg !746
  %237 = sext i32 %236 to i64, !dbg !746
  %238 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr14, i64 0, i64 %237, !dbg !746, !origUse0 !749
  %cusan_origPtrInt112 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr14 to i64, !dbg !746
  %cusan_gepPtrInt113 = ptrtoint ptr %238 to i64, !dbg !746
  %cusan_isLocalShifted114 = lshr i64 %cusan_origPtrInt112, 48, !dbg !746
  %cusan_isLocal115 = and i64 %cusan_isLocalShifted114, 1, !dbg !746
  %cusan_dynOff116 = mul i64 %cusan_isLocal115, 8, !dbg !746
  %cusan_dynOff117 = add i64 %cusan_dynOff116, 41, !dbg !746
  %cusan_tagPart118 = lshr i64 %cusan_origPtrInt112, %cusan_dynOff117, !dbg !746
  %cusan_tag119 = and i64 %cusan_tagPart118, 63, !dbg !746
  %cusan_shiftBaseSize120 = add i64 %cusan_tag119, 3, !dbg !746
  %cusan_leastBits121 = xor i64 %cusan_origPtrInt112, %cusan_gepPtrInt113, !dbg !746
  %cusan_isInvalid122 = lshr i64 %cusan_leastBits121, %cusan_shiftBaseSize120, !dbg !746
  %cusan_isInvalidCmp123 = icmp ugt i64 %cusan_isInvalid122, 0, !dbg !746
  %cusan_isInvalidZExt124 = zext i1 %cusan_isInvalidCmp123 to i64, !dbg !746
  %cusan_isInvalidShifted125 = shl i64 %cusan_isInvalidZExt124, 63, !dbg !746
  %cusan_newGEPInt126 = or i64 %cusan_gepPtrInt113, %cusan_isInvalidShifted125, !dbg !746
  %cusan_newGEP127 = inttoptr i64 %cusan_newGEPInt126 to ptr, !dbg !746
  %cusan_ptrInt439 = ptrtoint ptr %cusan_newGEP127 to i64, !dbg !746
  %cusan_isInvalidPtr440 = icmp uge i64 %cusan_ptrInt439, -9223372036854775808, !dbg !746
  %cusan_rawPtrInt441 = and i64 %cusan_ptrInt439, -1152640029630136321, !dbg !746
  %cusan_rawPtr442 = inttoptr i64 %cusan_rawPtrInt441 to ptr, !dbg !746
  %cusan_isLocalShifted443 = lshr i64 %cusan_ptrInt439, 48, !dbg !746
  %cusan_isLocal444 = and i64 %cusan_isLocalShifted443, 1, !dbg !746
  %cusan_dynOff445 = mul i64 %cusan_isLocal444, 8, !dbg !746
  %cusan_dynOff446 = add i64 %cusan_dynOff445, 41, !dbg !746
  %cusan_ptrEpoch447 = lshr i64 %cusan_ptrInt439, 54, !dbg !746
  %cusan_ptrEpochCast448 = trunc i64 %cusan_ptrEpoch447 to i8, !dbg !746
  %cusan_isEpochInvalid449 = icmp ugt i8 %cusan_ptrEpochCast448, %cusan_epochRem, !dbg !746
  %cusan_isLocali1450 = trunc i64 %cusan_isLocal444 to i1, !dbg !746
  %cusan_isEpochInvalidOrPtr451 = and i1 %cusan_isEpochInvalid449, %cusan_isLocali1450, !dbg !746
  %cusan_tagPart452 = lshr i64 %cusan_ptrInt439, %cusan_dynOff446, !dbg !746
  %cusan_tag453 = and i64 %cusan_tagPart452, 63, !dbg !746
  %cusan_alignMask454 = shl i64 8, %cusan_tag453, !dbg !746
  %cusan_alignMask455 = sub i64 %cusan_alignMask454, 1, !dbg !746
  %cusan_alignMask456 = xor i64 %cusan_alignMask455, -1, !dbg !746
  %cusan_alignedPtrInt457 = and i64 %cusan_rawPtrInt441, %cusan_alignMask456, !dbg !746
  %cusan_alignedPtr458 = inttoptr i64 %cusan_alignedPtrInt457 to ptr, !dbg !746
  %cusan_exactSize459 = load i64, ptr %cusan_alignedPtr458, align 8, !dbg !746
  %cusan_bound460 = add i64 %cusan_rawPtrInt441, 4, !dbg !746
  %cusan_sizeBound461 = add i64 %cusan_alignedPtrInt457, %cusan_exactSize459, !dbg !746
  %cusan_isInvalid462 = icmp ugt i64 %cusan_bound460, %cusan_sizeBound461, !dbg !746
  %cusan_accessOff463 = sub i64 %cusan_rawPtrInt441, %cusan_alignedPtrInt457, !dbg !746
  %cusan_isInvalidLeft464 = icmp slt i64 %cusan_accessOff463, 8, !dbg !746
  %cusan_isInvalid465 = or i1 %cusan_isInvalid462, %cusan_isInvalidLeft464, !dbg !746
  %cusan_isInvalidFinal466 = or i1 %cusan_isInvalid465, %cusan_isInvalidPtr440, !dbg !746
  %cusan_isInvalidOrEpoch467 = or i1 %cusan_isInvalidFinal466, %cusan_isEpochInvalidOrPtr451, !dbg !746
  br i1 %cusan_isInvalidOrEpoch467, label %cusan_warn468, label %mem.cont469, !dbg !746, !prof !15

mem.cont469:                                      ; preds = %cusan_warn468, %mem.cont438
  %239 = load i32, ptr %cusan_rawPtr442, align 4, !dbg !746, !cusan_instrumented !13
  %240 = sub nsw i32 5, %234, !dbg !746
  %241 = sext i32 %240 to i64, !dbg !746
  %242 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr14, i64 0, i64 %241, !dbg !746, !origUse0 !749
  %cusan_origPtrInt128 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr14 to i64, !dbg !746
  %cusan_gepPtrInt129 = ptrtoint ptr %242 to i64, !dbg !746
  %cusan_isLocalShifted130 = lshr i64 %cusan_origPtrInt128, 48, !dbg !746
  %cusan_isLocal131 = and i64 %cusan_isLocalShifted130, 1, !dbg !746
  %cusan_dynOff132 = mul i64 %cusan_isLocal131, 8, !dbg !746
  %cusan_dynOff133 = add i64 %cusan_dynOff132, 41, !dbg !746
  %cusan_tagPart134 = lshr i64 %cusan_origPtrInt128, %cusan_dynOff133, !dbg !746
  %cusan_tag135 = and i64 %cusan_tagPart134, 63, !dbg !746
  %cusan_shiftBaseSize136 = add i64 %cusan_tag135, 3, !dbg !746
  %cusan_leastBits137 = xor i64 %cusan_origPtrInt128, %cusan_gepPtrInt129, !dbg !746
  %cusan_isInvalid138 = lshr i64 %cusan_leastBits137, %cusan_shiftBaseSize136, !dbg !746
  %cusan_isInvalidCmp139 = icmp ugt i64 %cusan_isInvalid138, 0, !dbg !746
  %cusan_isInvalidZExt140 = zext i1 %cusan_isInvalidCmp139 to i64, !dbg !746
  %cusan_isInvalidShifted141 = shl i64 %cusan_isInvalidZExt140, 63, !dbg !746
  %cusan_newGEPInt142 = or i64 %cusan_gepPtrInt129, %cusan_isInvalidShifted141, !dbg !746
  %cusan_newGEP143 = inttoptr i64 %cusan_newGEPInt142 to ptr, !dbg !746
  %cusan_ptrInt470 = ptrtoint ptr %cusan_newGEP143 to i64, !dbg !746
  %cusan_isInvalidPtr471 = icmp uge i64 %cusan_ptrInt470, -9223372036854775808, !dbg !746
  %cusan_rawPtrInt472 = and i64 %cusan_ptrInt470, -1152640029630136321, !dbg !746
  %cusan_rawPtr473 = inttoptr i64 %cusan_rawPtrInt472 to ptr, !dbg !746
  %cusan_isLocalShifted474 = lshr i64 %cusan_ptrInt470, 48, !dbg !746
  %cusan_isLocal475 = and i64 %cusan_isLocalShifted474, 1, !dbg !746
  %cusan_dynOff476 = mul i64 %cusan_isLocal475, 8, !dbg !746
  %cusan_dynOff477 = add i64 %cusan_dynOff476, 41, !dbg !746
  %cusan_ptrEpoch478 = lshr i64 %cusan_ptrInt470, 54, !dbg !746
  %cusan_ptrEpochCast479 = trunc i64 %cusan_ptrEpoch478 to i8, !dbg !746
  %cusan_isEpochInvalid480 = icmp ugt i8 %cusan_ptrEpochCast479, %cusan_epochRem, !dbg !746
  %cusan_isLocali1481 = trunc i64 %cusan_isLocal475 to i1, !dbg !746
  %cusan_isEpochInvalidOrPtr482 = and i1 %cusan_isEpochInvalid480, %cusan_isLocali1481, !dbg !746
  %cusan_tagPart483 = lshr i64 %cusan_ptrInt470, %cusan_dynOff477, !dbg !746
  %cusan_tag484 = and i64 %cusan_tagPart483, 63, !dbg !746
  %cusan_alignMask485 = shl i64 8, %cusan_tag484, !dbg !746
  %cusan_alignMask486 = sub i64 %cusan_alignMask485, 1, !dbg !746
  %cusan_alignMask487 = xor i64 %cusan_alignMask486, -1, !dbg !746
  %cusan_alignedPtrInt488 = and i64 %cusan_rawPtrInt472, %cusan_alignMask487, !dbg !746
  %cusan_alignedPtr489 = inttoptr i64 %cusan_alignedPtrInt488 to ptr, !dbg !746
  %cusan_exactSize490 = load i64, ptr %cusan_alignedPtr489, align 8, !dbg !746
  %cusan_bound491 = add i64 %cusan_rawPtrInt472, 4, !dbg !746
  %cusan_sizeBound492 = add i64 %cusan_alignedPtrInt488, %cusan_exactSize490, !dbg !746
  %cusan_isInvalid493 = icmp ugt i64 %cusan_bound491, %cusan_sizeBound492, !dbg !746
  %cusan_accessOff494 = sub i64 %cusan_rawPtrInt472, %cusan_alignedPtrInt488, !dbg !746
  %cusan_isInvalidLeft495 = icmp slt i64 %cusan_accessOff494, 8, !dbg !746
  %cusan_isInvalid496 = or i1 %cusan_isInvalid493, %cusan_isInvalidLeft495, !dbg !746
  %cusan_isInvalidFinal497 = or i1 %cusan_isInvalid496, %cusan_isInvalidPtr471, !dbg !746
  %cusan_isInvalidOrEpoch498 = or i1 %cusan_isInvalidFinal497, %cusan_isEpochInvalidOrPtr482, !dbg !746
  br i1 %cusan_isInvalidOrEpoch498, label %cusan_warn499, label %mem.cont500, !dbg !746, !prof !15

mem.cont500:                                      ; preds = %cusan_warn499, %mem.cont469
  %243 = load i32, ptr %cusan_rawPtr473, align 4, !dbg !746, !cusan_instrumented !13
  %244 = freeze i32 %243, !dbg !746
  %245 = and i32 %214, 260046848, !dbg !746
  %246 = icmp eq i32 %245, 0, !dbg !746
  br i1 %246, label %253, label %247, !dbg !746

247:                                              ; preds = %mem.cont500
  %248 = sub nsw i32 4, %234, !dbg !746
  %249 = sext i32 %248 to i64
  %250 = getelementptr inbounds [7 x i32], ptr %cusan_allocaTaggedShiftedPtr14, i64 0, i64 %249, !origUse0 !749
  %cusan_origPtrInt144 = ptrtoint ptr %cusan_allocaTaggedShiftedPtr14 to i64, !dbg !746
  %cusan_gepPtrInt145 = ptrtoint ptr %250 to i64, !dbg !746
  %cusan_isLocalShifted146 = lshr i64 %cusan_origPtrInt144, 48, !dbg !746
  %cusan_isLocal147 = and i64 %cusan_isLocalShifted146, 1, !dbg !746
  %cusan_dynOff148 = mul i64 %cusan_isLocal147, 8, !dbg !746
  %cusan_dynOff149 = add i64 %cusan_dynOff148, 41, !dbg !746
  %cusan_tagPart150 = lshr i64 %cusan_origPtrInt144, %cusan_dynOff149, !dbg !746
  %cusan_tag151 = and i64 %cusan_tagPart150, 63, !dbg !746
  %cusan_shiftBaseSize152 = add i64 %cusan_tag151, 3, !dbg !746
  %cusan_leastBits153 = xor i64 %cusan_origPtrInt144, %cusan_gepPtrInt145, !dbg !746
  %cusan_isInvalid154 = lshr i64 %cusan_leastBits153, %cusan_shiftBaseSize152, !dbg !746
  %cusan_isInvalidCmp155 = icmp ugt i64 %cusan_isInvalid154, 0, !dbg !746
  %cusan_isInvalidZExt156 = zext i1 %cusan_isInvalidCmp155 to i64, !dbg !746
  %cusan_isInvalidShifted157 = shl i64 %cusan_isInvalidZExt156, 63, !dbg !746
  %cusan_newGEPInt158 = or i64 %cusan_gepPtrInt145, %cusan_isInvalidShifted157, !dbg !746
  %cusan_newGEP159 = inttoptr i64 %cusan_newGEPInt158 to ptr, !dbg !746
  %cusan_ptrInt501 = ptrtoint ptr %cusan_newGEP159 to i64, !dbg !746
  %cusan_isInvalidPtr502 = icmp uge i64 %cusan_ptrInt501, -9223372036854775808, !dbg !746
  %cusan_rawPtrInt503 = and i64 %cusan_ptrInt501, -1152640029630136321, !dbg !746
  %cusan_rawPtr504 = inttoptr i64 %cusan_rawPtrInt503 to ptr, !dbg !746
  %cusan_isLocalShifted505 = lshr i64 %cusan_ptrInt501, 48, !dbg !746
  %cusan_isLocal506 = and i64 %cusan_isLocalShifted505, 1, !dbg !746
  %cusan_dynOff507 = mul i64 %cusan_isLocal506, 8, !dbg !746
  %cusan_dynOff508 = add i64 %cusan_dynOff507, 41, !dbg !746
  %cusan_ptrEpoch509 = lshr i64 %cusan_ptrInt501, 54, !dbg !746
  %cusan_ptrEpochCast510 = trunc i64 %cusan_ptrEpoch509 to i8, !dbg !746
  %cusan_isEpochInvalid511 = icmp ugt i8 %cusan_ptrEpochCast510, %cusan_epochRem, !dbg !746
  %cusan_isLocali1512 = trunc i64 %cusan_isLocal506 to i1, !dbg !746
  %cusan_isEpochInvalidOrPtr513 = and i1 %cusan_isEpochInvalid511, %cusan_isLocali1512, !dbg !746
  %cusan_tagPart514 = lshr i64 %cusan_ptrInt501, %cusan_dynOff508, !dbg !746
  %cusan_tag515 = and i64 %cusan_tagPart514, 63, !dbg !746
  %cusan_alignMask516 = shl i64 8, %cusan_tag515, !dbg !746
  %cusan_alignMask517 = sub i64 %cusan_alignMask516, 1, !dbg !746
  %cusan_alignMask518 = xor i64 %cusan_alignMask517, -1, !dbg !746
  %cusan_alignedPtrInt519 = and i64 %cusan_rawPtrInt503, %cusan_alignMask518, !dbg !746
  %cusan_alignedPtr520 = inttoptr i64 %cusan_alignedPtrInt519 to ptr, !dbg !746
  %cusan_exactSize521 = load i64, ptr %cusan_alignedPtr520, align 8, !dbg !746
  %cusan_bound522 = add i64 %cusan_rawPtrInt503, 4, !dbg !746
  %cusan_sizeBound523 = add i64 %cusan_alignedPtrInt519, %cusan_exactSize521, !dbg !746
  %cusan_isInvalid524 = icmp ugt i64 %cusan_bound522, %cusan_sizeBound523, !dbg !746
  %cusan_accessOff525 = sub i64 %cusan_rawPtrInt503, %cusan_alignedPtrInt519, !dbg !746
  %cusan_isInvalidLeft526 = icmp slt i64 %cusan_accessOff525, 8, !dbg !746
  %cusan_isInvalid527 = or i1 %cusan_isInvalid524, %cusan_isInvalidLeft526, !dbg !746
  %cusan_isInvalidFinal528 = or i1 %cusan_isInvalid527, %cusan_isInvalidPtr502, !dbg !746
  %cusan_isInvalidOrEpoch529 = or i1 %cusan_isInvalidFinal528, %cusan_isEpochInvalidOrPtr513, !dbg !746
  br i1 %cusan_isInvalidOrEpoch529, label %cusan_warn530, label %mem.cont531, !dbg !746, !prof !15

mem.cont531:                                      ; preds = %cusan_warn530, %247
  %251 = load i32, ptr %cusan_rawPtr504, align 4, !dbg !746, !cusan_instrumented !13
  %252 = tail call i32 @llvm.fshl.i32(i32 %244, i32 %251, i32 %231), !dbg !746
  br label %253, !dbg !746

253:                                              ; preds = %mem.cont531, %mem.cont500
  %254 = phi i32 [ %252, %mem.cont531 ], [ %244, %mem.cont500 ], !dbg !746
  %255 = tail call i32 @llvm.fshl.i32(i32 %239, i32 %244, i32 %231), !dbg !746
  %256 = lshr i32 %255, 30, !dbg !746
  %257 = tail call i32 @llvm.fshl.i32(i32 %255, i32 %254, i32 2), !dbg !746
  %258 = shl i32 %254, 2, !dbg !746
  %259 = lshr i32 %257, 31, !dbg !746
  %260 = add nuw nsw i32 %259, %256, !dbg !746
  %261 = sub nsw i32 0, %260, !dbg !746
  %262 = icmp slt i32 %214, 0, !dbg !746
  %263 = select i1 %262, i32 %261, i32 %260, !dbg !746
  %264 = xor i32 %257, %214, !dbg !746
  %265 = ashr i32 %257, 31, !dbg !746
  %266 = xor i32 %265, %257, !dbg !746
  %267 = xor i32 %265, %258, !dbg !746
  %268 = zext i32 %266 to i64, !dbg !746
  %269 = shl nuw i64 %268, 32, !dbg !746
  %270 = zext i32 %267 to i64, !dbg !746
  %271 = or disjoint i64 %269, %270, !dbg !746
  %272 = sitofp i64 %271 to double, !dbg !746
  %273 = fmul double %272, 0x3BF921FB54442D19, !dbg !746
  %274 = fptrunc double %273 to float, !dbg !746
  %275 = fneg float %274, !dbg !746
  %276 = icmp slt i32 %264, 0, !dbg !746
  %277 = select i1 %276, float %275, float %274, !dbg !746
  br label %278, !dbg !746

278:                                              ; preds = %253, %211, %189
  %279 = phi i32 [ %113, %189 ], [ 0, %211 ], [ %263, %253 ], !dbg !746
  %280 = phi float [ %117, %189 ], [ %212, %211 ], [ %277, %253 ], !dbg !746
  %281 = tail call float @llvm.nvvm.mul.rn.f(float %280, float %280) #14, !dbg !746
  %282 = and i32 %279, 1, !dbg !746
  %283 = icmp eq i32 %282, 0, !dbg !746
  %284 = select i1 %283, float %280, float 1.000000e+00, !dbg !746
  %285 = tail call float @llvm.fma.f32(float %281, float %284, float 0.000000e+00), !dbg !746
  %286 = tail call float @llvm.fma.f32(float %281, float 0x3EF9758000000000, float 0xBF56C0FDA0000000), !dbg !746
  %287 = select i1 %283, float 0xBF29A82A60000000, float %286, !dbg !746
  %288 = select i1 %283, float 0x3F8110BC80000000, float 0x3FA5555760000000, !dbg !746
  %289 = tail call float @llvm.fma.f32(float %287, float %281, float %288), !dbg !746
  %290 = select i1 %283, float 0xBFC5555500000000, float 0xBFDFFFFFE0000000, !dbg !746
  %291 = tail call float @llvm.fma.f32(float %289, float %281, float %290), !dbg !746
  %292 = tail call float @llvm.fma.f32(float %291, float %285, float %284), !dbg !746
  %293 = and i32 %279, 2, !dbg !746
  %294 = icmp eq i32 %293, 0, !dbg !746
  %295 = fsub float 0.000000e+00, %292, !dbg !746
  %296 = select i1 %294, float %292, float %295, !dbg !746
  store volatile i64 0, ptr %19, align 8, !dbg !746
  call void @llvm.lifetime.end.p0(i64 28, ptr nonnull %19), !dbg !746, !origUse1 !749
  %297 = icmp slt i32 %21, %3, !dbg !751
  %298 = zext nneg i32 %21 to i64
  %299 = getelementptr inbounds nuw float, ptr %1, i64 %298, !dbg !752
  %cusan_origPtrInt160 = ptrtoint ptr %1 to i64, !dbg !752
  %cusan_gepPtrInt161 = ptrtoint ptr %299 to i64, !dbg !752
  %cusan_isLocalShifted162 = lshr i64 %cusan_origPtrInt160, 48, !dbg !752
  %cusan_isLocal163 = and i64 %cusan_isLocalShifted162, 1, !dbg !752
  %cusan_dynOff164 = mul i64 %cusan_isLocal163, 8, !dbg !752
  %cusan_dynOff165 = add i64 %cusan_dynOff164, 41, !dbg !752
  %cusan_tagPart166 = lshr i64 %cusan_origPtrInt160, %cusan_dynOff165, !dbg !752
  %cusan_tag167 = and i64 %cusan_tagPart166, 63, !dbg !752
  %cusan_shiftBaseSize168 = add i64 %cusan_tag167, 3, !dbg !752
  %cusan_leastBits169 = xor i64 %cusan_origPtrInt160, %cusan_gepPtrInt161, !dbg !752
  %cusan_isInvalid170 = lshr i64 %cusan_leastBits169, %cusan_shiftBaseSize168, !dbg !752
  %cusan_isInvalidCmp171 = icmp ugt i64 %cusan_isInvalid170, 0, !dbg !752
  %cusan_isInvalidZExt172 = zext i1 %cusan_isInvalidCmp171 to i64, !dbg !752
  %cusan_isInvalidShifted173 = shl i64 %cusan_isInvalidZExt172, 63, !dbg !752
  %cusan_newGEPInt174 = or i64 %cusan_gepPtrInt161, %cusan_isInvalidShifted173, !dbg !752
  %cusan_newGEP175 = inttoptr i64 %cusan_newGEPInt174 to ptr, !dbg !752
  %cusan_ptrInt532 = ptrtoint ptr %299 to i64, !dbg !752
  %cusan_isInvalidPtr533 = icmp uge i64 %cusan_ptrInt532, -9223372036854775808, !dbg !752
  %cusan_rawPtrInt534 = and i64 %cusan_ptrInt532, -1152640029630136321, !dbg !752
  %cusan_rawPtr535 = inttoptr i64 %cusan_rawPtrInt534 to ptr, !dbg !752
  %cusan_isLocalShifted536 = lshr i64 %cusan_ptrInt532, 48, !dbg !752
  %cusan_isLocal537 = and i64 %cusan_isLocalShifted536, 1, !dbg !752
  %cusan_dynOff538 = mul i64 %cusan_isLocal537, 8, !dbg !752
  %cusan_dynOff539 = add i64 %cusan_dynOff538, 41, !dbg !752
  %cusan_ptrEpoch540 = lshr i64 %cusan_ptrInt532, 54, !dbg !752
  %cusan_ptrEpochCast541 = trunc i64 %cusan_ptrEpoch540 to i8, !dbg !752
  %cusan_isEpochInvalid542 = icmp ugt i8 %cusan_ptrEpochCast541, %cusan_epochRem, !dbg !752
  %cusan_isLocali1543 = trunc i64 %cusan_isLocal537 to i1, !dbg !752
  %cusan_isEpochInvalidOrPtr544 = and i1 %cusan_isEpochInvalid542, %cusan_isLocali1543, !dbg !752
  %cusan_tagPart545 = lshr i64 %cusan_ptrInt532, %cusan_dynOff539, !dbg !752
  %cusan_tag546 = and i64 %cusan_tagPart545, 63, !dbg !752
  %cusan_alignMask547 = shl i64 8, %cusan_tag546, !dbg !752
  %cusan_alignMask548 = sub i64 %cusan_alignMask547, 1, !dbg !752
  %cusan_alignMask549 = xor i64 %cusan_alignMask548, -1, !dbg !752
  %cusan_alignedPtrInt550 = and i64 %cusan_rawPtrInt534, %cusan_alignMask549, !dbg !752
  %cusan_alignedPtr551 = inttoptr i64 %cusan_alignedPtrInt550 to ptr, !dbg !752
  %cusan_exactSize552 = load i64, ptr %cusan_alignedPtr551, align 8, !dbg !752
  %cusan_bound553 = add i64 %cusan_rawPtrInt534, 4, !dbg !752
  %cusan_sizeBound554 = add i64 %cusan_alignedPtrInt550, %cusan_exactSize552, !dbg !752
  %cusan_isInvalid555 = icmp ugt i64 %cusan_bound553, %cusan_sizeBound554, !dbg !752
  %cusan_accessOff556 = sub i64 %cusan_rawPtrInt534, %cusan_alignedPtrInt550, !dbg !752
  %cusan_isInvalidLeft557 = icmp slt i64 %cusan_accessOff556, 8, !dbg !752
  %cusan_isInvalid558 = or i1 %cusan_isInvalid555, %cusan_isInvalidLeft557, !dbg !752
  %cusan_isInvalidFinal559 = or i1 %cusan_isInvalid558, %cusan_isInvalidPtr533, !dbg !752
  %cusan_isInvalidOrEpoch560 = or i1 %cusan_isInvalidFinal559, %cusan_isEpochInvalidOrPtr544, !dbg !752
  br i1 %cusan_isInvalidOrEpoch560, label %cusan_warn561, label %mem.cont562, !dbg !752, !prof !15

mem.cont562:                                      ; preds = %cusan_warn561, %278
  %300 = load float, ptr %cusan_rawPtr535, align 4, !dbg !752, !tbaa !22, !cusan_instrumented !13
  %301 = getelementptr i8, ptr %299, i64 4, !dbg !753
  %cusan_origPtrInt176 = ptrtoint ptr %299 to i64, !dbg !753
  %cusan_gepPtrInt177 = ptrtoint ptr %301 to i64, !dbg !753
  %cusan_isLocalShifted178 = lshr i64 %cusan_origPtrInt176, 48, !dbg !753
  %cusan_isLocal179 = and i64 %cusan_isLocalShifted178, 1, !dbg !753
  %cusan_dynOff180 = mul i64 %cusan_isLocal179, 8, !dbg !753
  %cusan_dynOff181 = add i64 %cusan_dynOff180, 41, !dbg !753
  %cusan_tagPart182 = lshr i64 %cusan_origPtrInt176, %cusan_dynOff181, !dbg !753
  %cusan_tag183 = and i64 %cusan_tagPart182, 63, !dbg !753
  %cusan_shiftBaseSize184 = add i64 %cusan_tag183, 3, !dbg !753
  %cusan_leastBits185 = xor i64 %cusan_origPtrInt176, %cusan_gepPtrInt177, !dbg !753
  %cusan_isInvalid186 = lshr i64 %cusan_leastBits185, %cusan_shiftBaseSize184, !dbg !753
  %cusan_isInvalidCmp187 = icmp ugt i64 %cusan_isInvalid186, 0, !dbg !753
  %cusan_isInvalidZExt188 = zext i1 %cusan_isInvalidCmp187 to i64, !dbg !753
  %cusan_isInvalidShifted189 = shl i64 %cusan_isInvalidZExt188, 63, !dbg !753
  %cusan_newGEPInt190 = or i64 %cusan_gepPtrInt177, %cusan_isInvalidShifted189, !dbg !753
  %cusan_newGEP191 = inttoptr i64 %cusan_newGEPInt190 to ptr, !dbg !753
  %cusan_ptrInt563 = ptrtoint ptr %301 to i64, !dbg !753
  %cusan_isInvalidPtr564 = icmp uge i64 %cusan_ptrInt563, -9223372036854775808, !dbg !753
  %cusan_rawPtrInt565 = and i64 %cusan_ptrInt563, -1152640029630136321, !dbg !753
  %cusan_rawPtr566 = inttoptr i64 %cusan_rawPtrInt565 to ptr, !dbg !753
  %cusan_isLocalShifted567 = lshr i64 %cusan_ptrInt563, 48, !dbg !753
  %cusan_isLocal568 = and i64 %cusan_isLocalShifted567, 1, !dbg !753
  %cusan_dynOff569 = mul i64 %cusan_isLocal568, 8, !dbg !753
  %cusan_dynOff570 = add i64 %cusan_dynOff569, 41, !dbg !753
  %cusan_ptrEpoch571 = lshr i64 %cusan_ptrInt563, 54, !dbg !753
  %cusan_ptrEpochCast572 = trunc i64 %cusan_ptrEpoch571 to i8, !dbg !753
  %cusan_isEpochInvalid573 = icmp ugt i8 %cusan_ptrEpochCast572, %cusan_epochRem, !dbg !753
  %cusan_isLocali1574 = trunc i64 %cusan_isLocal568 to i1, !dbg !753
  %cusan_isEpochInvalidOrPtr575 = and i1 %cusan_isEpochInvalid573, %cusan_isLocali1574, !dbg !753
  %cusan_tagPart576 = lshr i64 %cusan_ptrInt563, %cusan_dynOff570, !dbg !753
  %cusan_tag577 = and i64 %cusan_tagPart576, 63, !dbg !753
  %cusan_alignMask578 = shl i64 8, %cusan_tag577, !dbg !753
  %cusan_alignMask579 = sub i64 %cusan_alignMask578, 1, !dbg !753
  %cusan_alignMask580 = xor i64 %cusan_alignMask579, -1, !dbg !753
  %cusan_alignedPtrInt581 = and i64 %cusan_rawPtrInt565, %cusan_alignMask580, !dbg !753
  %cusan_alignedPtr582 = inttoptr i64 %cusan_alignedPtrInt581 to ptr, !dbg !753
  %cusan_exactSize583 = load i64, ptr %cusan_alignedPtr582, align 8, !dbg !753
  %cusan_bound584 = add i64 %cusan_rawPtrInt565, 4, !dbg !753
  %cusan_sizeBound585 = add i64 %cusan_alignedPtrInt581, %cusan_exactSize583, !dbg !753
  %cusan_isInvalid586 = icmp ugt i64 %cusan_bound584, %cusan_sizeBound585, !dbg !753
  %cusan_accessOff587 = sub i64 %cusan_rawPtrInt565, %cusan_alignedPtrInt581, !dbg !753
  %cusan_isInvalidLeft588 = icmp slt i64 %cusan_accessOff587, 8, !dbg !753
  %cusan_isInvalid589 = or i1 %cusan_isInvalid586, %cusan_isInvalidLeft588, !dbg !753
  %cusan_isInvalidFinal590 = or i1 %cusan_isInvalid589, %cusan_isInvalidPtr564, !dbg !753
  %cusan_isInvalidOrEpoch591 = or i1 %cusan_isInvalidFinal590, %cusan_isEpochInvalidOrPtr575, !dbg !753
  br i1 %cusan_isInvalidOrEpoch591, label %cusan_warn592, label %mem.cont593, !dbg !753, !prof !15

mem.cont593:                                      ; preds = %cusan_warn592, %mem.cont562
  %302 = load float, ptr %cusan_rawPtr566, align 4, !dbg !753, !tbaa !22, !cusan_instrumented !13
  %303 = fmul contract float %208, %300, !dbg !754
  %304 = fmul contract float %302, %296, !dbg !755
  %305 = fsub contract float %303, %304, !dbg !756
  %cusan_ptrInt594 = ptrtoint ptr %cusan_newGEP175 to i64, !dbg !757
  %cusan_isInvalidPtr595 = icmp uge i64 %cusan_ptrInt594, -9223372036854775808, !dbg !757
  %cusan_rawPtrInt596 = and i64 %cusan_ptrInt594, -1152640029630136321, !dbg !757
  %cusan_rawPtr597 = inttoptr i64 %cusan_rawPtrInt596 to ptr, !dbg !757
  %cusan_isLocalShifted598 = lshr i64 %cusan_ptrInt594, 48, !dbg !757
  %cusan_isLocal599 = and i64 %cusan_isLocalShifted598, 1, !dbg !757
  %cusan_dynOff600 = mul i64 %cusan_isLocal599, 8, !dbg !757
  %cusan_dynOff601 = add i64 %cusan_dynOff600, 41, !dbg !757
  %cusan_ptrEpoch602 = lshr i64 %cusan_ptrInt594, 54, !dbg !757
  %cusan_ptrEpochCast603 = trunc i64 %cusan_ptrEpoch602 to i8, !dbg !757
  %cusan_isEpochInvalid604 = icmp ugt i8 %cusan_ptrEpochCast603, %cusan_epochRem, !dbg !757
  %cusan_isLocali1605 = trunc i64 %cusan_isLocal599 to i1, !dbg !757
  %cusan_isEpochInvalidOrPtr606 = and i1 %cusan_isEpochInvalid604, %cusan_isLocali1605, !dbg !757
  %cusan_tagPart607 = lshr i64 %cusan_ptrInt594, %cusan_dynOff601, !dbg !757
  %cusan_tag608 = and i64 %cusan_tagPart607, 63, !dbg !757
  %cusan_alignMask609 = shl i64 8, %cusan_tag608, !dbg !757
  %cusan_alignMask610 = sub i64 %cusan_alignMask609, 1, !dbg !757
  %cusan_alignMask611 = xor i64 %cusan_alignMask610, -1, !dbg !757
  %cusan_alignedPtrInt612 = and i64 %cusan_rawPtrInt596, %cusan_alignMask611, !dbg !757
  %cusan_alignedPtr613 = inttoptr i64 %cusan_alignedPtrInt612 to ptr, !dbg !757
  %cusan_exactSize614 = load i64, ptr %cusan_alignedPtr613, align 8, !dbg !757
  %cusan_bound615 = add i64 %cusan_rawPtrInt596, 4, !dbg !757
  %cusan_sizeBound616 = add i64 %cusan_alignedPtrInt612, %cusan_exactSize614, !dbg !757
  %cusan_isInvalid617 = icmp ugt i64 %cusan_bound615, %cusan_sizeBound616, !dbg !757
  %cusan_accessOff618 = sub i64 %cusan_rawPtrInt596, %cusan_alignedPtrInt612, !dbg !757
  %cusan_isInvalidLeft619 = icmp slt i64 %cusan_accessOff618, 8, !dbg !757
  %cusan_isInvalid620 = or i1 %cusan_isInvalid617, %cusan_isInvalidLeft619, !dbg !757
  %cusan_isInvalidFinal621 = or i1 %cusan_isInvalid620, %cusan_isInvalidPtr595, !dbg !757
  %cusan_isInvalidOrEpoch622 = or i1 %cusan_isInvalidFinal621, %cusan_isEpochInvalidOrPtr606, !dbg !757
  br i1 %cusan_isInvalidOrEpoch622, label %cusan_warn623, label %mem.cont624, !dbg !757, !prof !15

mem.cont624:                                      ; preds = %cusan_warn623, %mem.cont593
  store float %305, ptr %cusan_rawPtr597, align 4, !dbg !757, !tbaa !22, !cusan_instrumented !13
  %306 = fmul contract float %300, %296, !dbg !758
  %307 = fmul contract float %208, %302, !dbg !759
  %308 = fadd contract float %307, %306, !dbg !760
  %cusan_ptrInt625 = ptrtoint ptr %cusan_newGEP191 to i64, !dbg !761
  %cusan_isInvalidPtr626 = icmp uge i64 %cusan_ptrInt625, -9223372036854775808, !dbg !761
  %cusan_rawPtrInt627 = and i64 %cusan_ptrInt625, -1152640029630136321, !dbg !761
  %cusan_rawPtr628 = inttoptr i64 %cusan_rawPtrInt627 to ptr, !dbg !761
  %cusan_isLocalShifted629 = lshr i64 %cusan_ptrInt625, 48, !dbg !761
  %cusan_isLocal630 = and i64 %cusan_isLocalShifted629, 1, !dbg !761
  %cusan_dynOff631 = mul i64 %cusan_isLocal630, 8, !dbg !761
  %cusan_dynOff632 = add i64 %cusan_dynOff631, 41, !dbg !761
  %cusan_ptrEpoch633 = lshr i64 %cusan_ptrInt625, 54, !dbg !761
  %cusan_ptrEpochCast634 = trunc i64 %cusan_ptrEpoch633 to i8, !dbg !761
  %cusan_isEpochInvalid635 = icmp ugt i8 %cusan_ptrEpochCast634, %cusan_epochRem, !dbg !761
  %cusan_isLocali1636 = trunc i64 %cusan_isLocal630 to i1, !dbg !761
  %cusan_isEpochInvalidOrPtr637 = and i1 %cusan_isEpochInvalid635, %cusan_isLocali1636, !dbg !761
  %cusan_tagPart638 = lshr i64 %cusan_ptrInt625, %cusan_dynOff632, !dbg !761
  %cusan_tag639 = and i64 %cusan_tagPart638, 63, !dbg !761
  %cusan_alignMask640 = shl i64 8, %cusan_tag639, !dbg !761
  %cusan_alignMask641 = sub i64 %cusan_alignMask640, 1, !dbg !761
  %cusan_alignMask642 = xor i64 %cusan_alignMask641, -1, !dbg !761
  %cusan_alignedPtrInt643 = and i64 %cusan_rawPtrInt627, %cusan_alignMask642, !dbg !761
  %cusan_alignedPtr644 = inttoptr i64 %cusan_alignedPtrInt643 to ptr, !dbg !761
  %cusan_exactSize645 = load i64, ptr %cusan_alignedPtr644, align 8, !dbg !761
  %cusan_bound646 = add i64 %cusan_rawPtrInt627, 4, !dbg !761
  %cusan_sizeBound647 = add i64 %cusan_alignedPtrInt643, %cusan_exactSize645, !dbg !761
  %cusan_isInvalid648 = icmp ugt i64 %cusan_bound646, %cusan_sizeBound647, !dbg !761
  %cusan_accessOff649 = sub i64 %cusan_rawPtrInt627, %cusan_alignedPtrInt643, !dbg !761
  %cusan_isInvalidLeft650 = icmp slt i64 %cusan_accessOff649, 8, !dbg !761
  %cusan_isInvalid651 = or i1 %cusan_isInvalid648, %cusan_isInvalidLeft650, !dbg !761
  %cusan_isInvalidFinal652 = or i1 %cusan_isInvalid651, %cusan_isInvalidPtr626, !dbg !761
  %cusan_isInvalidOrEpoch653 = or i1 %cusan_isInvalidFinal652, %cusan_isEpochInvalidOrPtr637, !dbg !761
  br i1 %cusan_isInvalidOrEpoch653, label %cusan_warn654, label %mem.cont655, !dbg !761, !prof !15

mem.cont655:                                      ; preds = %cusan_warn654, %mem.cont624
  store float %308, ptr %cusan_rawPtr628, align 4, !dbg !761, !tbaa !22, !cusan_instrumented !13
  br i1 %297, label %309, label %320, !dbg !762

309:                                              ; preds = %mem.cont655
  %310 = getelementptr inbounds nuw float, ptr %2, i64 %298
  %cusan_origPtrInt192 = ptrtoint ptr %2 to i64
  %cusan_gepPtrInt193 = ptrtoint ptr %310 to i64
  %cusan_isLocalShifted194 = lshr i64 %cusan_origPtrInt192, 48
  %cusan_isLocal195 = and i64 %cusan_isLocalShifted194, 1
  %cusan_dynOff196 = mul i64 %cusan_isLocal195, 8
  %cusan_dynOff197 = add i64 %cusan_dynOff196, 41
  %cusan_tagPart198 = lshr i64 %cusan_origPtrInt192, %cusan_dynOff197
  %cusan_tag199 = and i64 %cusan_tagPart198, 63
  %cusan_shiftBaseSize200 = add i64 %cusan_tag199, 3
  %cusan_leastBits201 = xor i64 %cusan_origPtrInt192, %cusan_gepPtrInt193
  %cusan_isInvalid202 = lshr i64 %cusan_leastBits201, %cusan_shiftBaseSize200
  %cusan_isInvalidCmp203 = icmp ugt i64 %cusan_isInvalid202, 0
  %cusan_isInvalidZExt204 = zext i1 %cusan_isInvalidCmp203 to i64
  %cusan_isInvalidShifted205 = shl i64 %cusan_isInvalidZExt204, 63
  %cusan_newGEPInt206 = or i64 %cusan_gepPtrInt193, %cusan_isInvalidShifted205
  %cusan_newGEP207 = inttoptr i64 %cusan_newGEPInt206 to ptr
  %311 = getelementptr i8, ptr %310, i64 4
  %cusan_origPtrInt208 = ptrtoint ptr %310 to i64
  %cusan_gepPtrInt209 = ptrtoint ptr %311 to i64
  %cusan_isLocalShifted210 = lshr i64 %cusan_origPtrInt208, 48
  %cusan_isLocal211 = and i64 %cusan_isLocalShifted210, 1
  %cusan_dynOff212 = mul i64 %cusan_isLocal211, 8
  %cusan_dynOff213 = add i64 %cusan_dynOff212, 41
  %cusan_tagPart214 = lshr i64 %cusan_origPtrInt208, %cusan_dynOff213
  %cusan_tag215 = and i64 %cusan_tagPart214, 63
  %cusan_shiftBaseSize216 = add i64 %cusan_tag215, 3
  %cusan_leastBits217 = xor i64 %cusan_origPtrInt208, %cusan_gepPtrInt209
  %cusan_isInvalid218 = lshr i64 %cusan_leastBits217, %cusan_shiftBaseSize216
  %cusan_isInvalidCmp219 = icmp ugt i64 %cusan_isInvalid218, 0
  %cusan_isInvalidZExt220 = zext i1 %cusan_isInvalidCmp219 to i64
  %cusan_isInvalidShifted221 = shl i64 %cusan_isInvalidZExt220, 63
  %cusan_newGEPInt222 = or i64 %cusan_gepPtrInt209, %cusan_isInvalidShifted221
  %cusan_newGEP223 = inttoptr i64 %cusan_newGEPInt222 to ptr
  %cusan_ptrInt656 = ptrtoint ptr %310 to i64
  %cusan_isInvalidPtr657 = icmp uge i64 %cusan_ptrInt656, -9223372036854775808
  %cusan_rawPtrInt658 = and i64 %cusan_ptrInt656, -1152640029630136321
  %cusan_rawPtr659 = inttoptr i64 %cusan_rawPtrInt658 to ptr
  %cusan_isLocalShifted660 = lshr i64 %cusan_ptrInt656, 48
  %cusan_isLocal661 = and i64 %cusan_isLocalShifted660, 1
  %cusan_dynOff662 = mul i64 %cusan_isLocal661, 8
  %cusan_dynOff663 = add i64 %cusan_dynOff662, 41
  %cusan_ptrEpoch664 = lshr i64 %cusan_ptrInt656, 54
  %cusan_ptrEpochCast665 = trunc i64 %cusan_ptrEpoch664 to i8
  %cusan_isEpochInvalid666 = icmp ugt i8 %cusan_ptrEpochCast665, %cusan_epochRem
  %cusan_isLocali1667 = trunc i64 %cusan_isLocal661 to i1
  %cusan_isEpochInvalidOrPtr668 = and i1 %cusan_isEpochInvalid666, %cusan_isLocali1667
  %cusan_tagPart669 = lshr i64 %cusan_ptrInt656, %cusan_dynOff663
  %cusan_tag670 = and i64 %cusan_tagPart669, 63
  %cusan_alignMask671 = shl i64 8, %cusan_tag670
  %cusan_alignMask672 = sub i64 %cusan_alignMask671, 1
  %cusan_alignMask673 = xor i64 %cusan_alignMask672, -1
  %cusan_alignedPtrInt674 = and i64 %cusan_rawPtrInt658, %cusan_alignMask673
  %cusan_alignedPtr675 = inttoptr i64 %cusan_alignedPtrInt674 to ptr
  %cusan_exactSize676 = load i64, ptr %cusan_alignedPtr675, align 8
  %cusan_bound677 = add i64 %cusan_rawPtrInt658, 4
  %cusan_sizeBound678 = add i64 %cusan_alignedPtrInt674, %cusan_exactSize676
  %cusan_isInvalid679 = icmp ugt i64 %cusan_bound677, %cusan_sizeBound678
  %cusan_accessOff680 = sub i64 %cusan_rawPtrInt658, %cusan_alignedPtrInt674
  %cusan_isInvalidLeft681 = icmp slt i64 %cusan_accessOff680, 8
  %cusan_isInvalid682 = or i1 %cusan_isInvalid679, %cusan_isInvalidLeft681
  %cusan_isInvalidFinal683 = or i1 %cusan_isInvalid682, %cusan_isInvalidPtr657
  %cusan_isInvalidOrEpoch684 = or i1 %cusan_isInvalidFinal683, %cusan_isEpochInvalidOrPtr668
  br i1 %cusan_isInvalidOrEpoch684, label %cusan_warn685, label %mem.cont686, !prof !15

mem.cont686:                                      ; preds = %cusan_warn685, %309
  %312 = load float, ptr %cusan_rawPtr659, align 4, !tbaa !22, !cusan_instrumented !13
  %cusan_ptrInt687 = ptrtoint ptr %311 to i64
  %cusan_isInvalidPtr688 = icmp uge i64 %cusan_ptrInt687, -9223372036854775808
  %cusan_rawPtrInt689 = and i64 %cusan_ptrInt687, -1152640029630136321
  %cusan_rawPtr690 = inttoptr i64 %cusan_rawPtrInt689 to ptr
  %cusan_isLocalShifted691 = lshr i64 %cusan_ptrInt687, 48
  %cusan_isLocal692 = and i64 %cusan_isLocalShifted691, 1
  %cusan_dynOff693 = mul i64 %cusan_isLocal692, 8
  %cusan_dynOff694 = add i64 %cusan_dynOff693, 41
  %cusan_ptrEpoch695 = lshr i64 %cusan_ptrInt687, 54
  %cusan_ptrEpochCast696 = trunc i64 %cusan_ptrEpoch695 to i8
  %cusan_isEpochInvalid697 = icmp ugt i8 %cusan_ptrEpochCast696, %cusan_epochRem
  %cusan_isLocali1698 = trunc i64 %cusan_isLocal692 to i1
  %cusan_isEpochInvalidOrPtr699 = and i1 %cusan_isEpochInvalid697, %cusan_isLocali1698
  %cusan_tagPart700 = lshr i64 %cusan_ptrInt687, %cusan_dynOff694
  %cusan_tag701 = and i64 %cusan_tagPart700, 63
  %cusan_alignMask702 = shl i64 8, %cusan_tag701
  %cusan_alignMask703 = sub i64 %cusan_alignMask702, 1
  %cusan_alignMask704 = xor i64 %cusan_alignMask703, -1
  %cusan_alignedPtrInt705 = and i64 %cusan_rawPtrInt689, %cusan_alignMask704
  %cusan_alignedPtr706 = inttoptr i64 %cusan_alignedPtrInt705 to ptr
  %cusan_exactSize707 = load i64, ptr %cusan_alignedPtr706, align 8
  %cusan_bound708 = add i64 %cusan_rawPtrInt689, 4
  %cusan_sizeBound709 = add i64 %cusan_alignedPtrInt705, %cusan_exactSize707
  %cusan_isInvalid710 = icmp ugt i64 %cusan_bound708, %cusan_sizeBound709
  %cusan_accessOff711 = sub i64 %cusan_rawPtrInt689, %cusan_alignedPtrInt705
  %cusan_isInvalidLeft712 = icmp slt i64 %cusan_accessOff711, 8
  %cusan_isInvalid713 = or i1 %cusan_isInvalid710, %cusan_isInvalidLeft712
  %cusan_isInvalidFinal714 = or i1 %cusan_isInvalid713, %cusan_isInvalidPtr688
  %cusan_isInvalidOrEpoch715 = or i1 %cusan_isInvalidFinal714, %cusan_isEpochInvalidOrPtr699
  br i1 %cusan_isInvalidOrEpoch715, label %cusan_warn716, label %mem.cont717, !prof !15

mem.cont717:                                      ; preds = %cusan_warn716, %mem.cont686
  %313 = load float, ptr %cusan_rawPtr690, align 4, !tbaa !22, !cusan_instrumented !13
  %314 = fmul contract float %208, %312, !dbg !754
  %315 = fmul contract float %296, %313, !dbg !755
  %316 = fsub contract float %314, %315, !dbg !756
  %317 = fmul contract float %296, %312, !dbg !758
  %318 = fmul contract float %208, %313, !dbg !759
  %319 = fadd contract float %317, %318, !dbg !760
  %cusan_ptrInt718 = ptrtoint ptr %cusan_newGEP207 to i64, !dbg !763
  %cusan_isInvalidPtr719 = icmp uge i64 %cusan_ptrInt718, -9223372036854775808, !dbg !763
  %cusan_rawPtrInt720 = and i64 %cusan_ptrInt718, -1152640029630136321, !dbg !763
  %cusan_rawPtr721 = inttoptr i64 %cusan_rawPtrInt720 to ptr, !dbg !763
  %cusan_isLocalShifted722 = lshr i64 %cusan_ptrInt718, 48, !dbg !763
  %cusan_isLocal723 = and i64 %cusan_isLocalShifted722, 1, !dbg !763
  %cusan_dynOff724 = mul i64 %cusan_isLocal723, 8, !dbg !763
  %cusan_dynOff725 = add i64 %cusan_dynOff724, 41, !dbg !763
  %cusan_ptrEpoch726 = lshr i64 %cusan_ptrInt718, 54, !dbg !763
  %cusan_ptrEpochCast727 = trunc i64 %cusan_ptrEpoch726 to i8, !dbg !763
  %cusan_isEpochInvalid728 = icmp ugt i8 %cusan_ptrEpochCast727, %cusan_epochRem, !dbg !763
  %cusan_isLocali1729 = trunc i64 %cusan_isLocal723 to i1, !dbg !763
  %cusan_isEpochInvalidOrPtr730 = and i1 %cusan_isEpochInvalid728, %cusan_isLocali1729, !dbg !763
  %cusan_tagPart731 = lshr i64 %cusan_ptrInt718, %cusan_dynOff725, !dbg !763
  %cusan_tag732 = and i64 %cusan_tagPart731, 63, !dbg !763
  %cusan_alignMask733 = shl i64 8, %cusan_tag732, !dbg !763
  %cusan_alignMask734 = sub i64 %cusan_alignMask733, 1, !dbg !763
  %cusan_alignMask735 = xor i64 %cusan_alignMask734, -1, !dbg !763
  %cusan_alignedPtrInt736 = and i64 %cusan_rawPtrInt720, %cusan_alignMask735, !dbg !763
  %cusan_alignedPtr737 = inttoptr i64 %cusan_alignedPtrInt736 to ptr, !dbg !763
  %cusan_exactSize738 = load i64, ptr %cusan_alignedPtr737, align 8, !dbg !763
  %cusan_bound739 = add i64 %cusan_rawPtrInt720, 4, !dbg !763
  %cusan_sizeBound740 = add i64 %cusan_alignedPtrInt736, %cusan_exactSize738, !dbg !763
  %cusan_isInvalid741 = icmp ugt i64 %cusan_bound739, %cusan_sizeBound740, !dbg !763
  %cusan_accessOff742 = sub i64 %cusan_rawPtrInt720, %cusan_alignedPtrInt736, !dbg !763
  %cusan_isInvalidLeft743 = icmp slt i64 %cusan_accessOff742, 8, !dbg !763
  %cusan_isInvalid744 = or i1 %cusan_isInvalid741, %cusan_isInvalidLeft743, !dbg !763
  %cusan_isInvalidFinal745 = or i1 %cusan_isInvalid744, %cusan_isInvalidPtr719, !dbg !763
  %cusan_isInvalidOrEpoch746 = or i1 %cusan_isInvalidFinal745, %cusan_isEpochInvalidOrPtr730, !dbg !763
  br i1 %cusan_isInvalidOrEpoch746, label %cusan_warn747, label %mem.cont748, !dbg !763, !prof !15

mem.cont748:                                      ; preds = %cusan_warn747, %mem.cont717
  store float %316, ptr %cusan_rawPtr721, align 4, !dbg !763, !tbaa !22, !cusan_instrumented !13
  %cusan_ptrInt749 = ptrtoint ptr %cusan_newGEP223 to i64, !dbg !763
  %cusan_isInvalidPtr750 = icmp uge i64 %cusan_ptrInt749, -9223372036854775808, !dbg !763
  %cusan_rawPtrInt751 = and i64 %cusan_ptrInt749, -1152640029630136321, !dbg !763
  %cusan_rawPtr752 = inttoptr i64 %cusan_rawPtrInt751 to ptr, !dbg !763
  %cusan_isLocalShifted753 = lshr i64 %cusan_ptrInt749, 48, !dbg !763
  %cusan_isLocal754 = and i64 %cusan_isLocalShifted753, 1, !dbg !763
  %cusan_dynOff755 = mul i64 %cusan_isLocal754, 8, !dbg !763
  %cusan_dynOff756 = add i64 %cusan_dynOff755, 41, !dbg !763
  %cusan_ptrEpoch757 = lshr i64 %cusan_ptrInt749, 54, !dbg !763
  %cusan_ptrEpochCast758 = trunc i64 %cusan_ptrEpoch757 to i8, !dbg !763
  %cusan_isEpochInvalid759 = icmp ugt i8 %cusan_ptrEpochCast758, %cusan_epochRem, !dbg !763
  %cusan_isLocali1760 = trunc i64 %cusan_isLocal754 to i1, !dbg !763
  %cusan_isEpochInvalidOrPtr761 = and i1 %cusan_isEpochInvalid759, %cusan_isLocali1760, !dbg !763
  %cusan_tagPart762 = lshr i64 %cusan_ptrInt749, %cusan_dynOff756, !dbg !763
  %cusan_tag763 = and i64 %cusan_tagPart762, 63, !dbg !763
  %cusan_alignMask764 = shl i64 8, %cusan_tag763, !dbg !763
  %cusan_alignMask765 = sub i64 %cusan_alignMask764, 1, !dbg !763
  %cusan_alignMask766 = xor i64 %cusan_alignMask765, -1, !dbg !763
  %cusan_alignedPtrInt767 = and i64 %cusan_rawPtrInt751, %cusan_alignMask766, !dbg !763
  %cusan_alignedPtr768 = inttoptr i64 %cusan_alignedPtrInt767 to ptr, !dbg !763
  %cusan_exactSize769 = load i64, ptr %cusan_alignedPtr768, align 8, !dbg !763
  %cusan_bound770 = add i64 %cusan_rawPtrInt751, 4, !dbg !763
  %cusan_sizeBound771 = add i64 %cusan_alignedPtrInt767, %cusan_exactSize769, !dbg !763
  %cusan_isInvalid772 = icmp ugt i64 %cusan_bound770, %cusan_sizeBound771, !dbg !763
  %cusan_accessOff773 = sub i64 %cusan_rawPtrInt751, %cusan_alignedPtrInt767, !dbg !763
  %cusan_isInvalidLeft774 = icmp slt i64 %cusan_accessOff773, 8, !dbg !763
  %cusan_isInvalid775 = or i1 %cusan_isInvalid772, %cusan_isInvalidLeft774, !dbg !763
  %cusan_isInvalidFinal776 = or i1 %cusan_isInvalid775, %cusan_isInvalidPtr750, !dbg !763
  %cusan_isInvalidOrEpoch777 = or i1 %cusan_isInvalidFinal776, %cusan_isEpochInvalidOrPtr761, !dbg !763
  br i1 %cusan_isInvalidOrEpoch777, label %cusan_warn778, label %mem.cont779, !dbg !763, !prof !15

mem.cont779:                                      ; preds = %cusan_warn778, %mem.cont748
  store float %319, ptr %cusan_rawPtr752, align 4, !dbg !763, !tbaa !22, !cusan_instrumented !13
  br label %320, !dbg !764

320:                                              ; preds = %mem.cont779, %mem.cont655
  ret void, !dbg !764

cusan_warn:                                       ; preds = %5
  store volatile i8 2, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont

cusan_warn230:                                    ; preds = %128
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !739, !cusan_instrumented !13
  br label %mem.cont231, !dbg !739

cusan_warn244:                                    ; preds = %mem.cont231
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !739, !cusan_instrumented !13
  br label %mem.cont245, !dbg !739

cusan_warn275:                                    ; preds = %141
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !739, !cusan_instrumented !13
  br label %mem.cont276, !dbg !739

cusan_warn306:                                    ; preds = %mem.cont276
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !739, !cusan_instrumented !13
  br label %mem.cont307, !dbg !739

cusan_warn337:                                    ; preds = %mem.cont307
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !739, !cusan_instrumented !13
  br label %mem.cont338, !dbg !739

cusan_warn368:                                    ; preds = %158
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !739, !cusan_instrumented !13
  br label %mem.cont369, !dbg !739

cusan_warn375:                                    ; preds = %217
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !746, !cusan_instrumented !13
  br label %mem.cont376, !dbg !746

cusan_warn406:                                    ; preds = %mem.cont376
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !746, !cusan_instrumented !13
  br label %mem.cont407, !dbg !746

cusan_warn437:                                    ; preds = %230
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !746, !cusan_instrumented !13
  br label %mem.cont438, !dbg !746

cusan_warn468:                                    ; preds = %mem.cont438
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !746, !cusan_instrumented !13
  br label %mem.cont469, !dbg !746

cusan_warn499:                                    ; preds = %mem.cont469
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !746, !cusan_instrumented !13
  br label %mem.cont500, !dbg !746

cusan_warn530:                                    ; preds = %247
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !746, !cusan_instrumented !13
  br label %mem.cont531, !dbg !746

cusan_warn561:                                    ; preds = %278
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !752, !cusan_instrumented !13
  br label %mem.cont562, !dbg !752

cusan_warn592:                                    ; preds = %mem.cont562
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !753, !cusan_instrumented !13
  br label %mem.cont593, !dbg !753

cusan_warn623:                                    ; preds = %mem.cont593
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !757, !cusan_instrumented !13
  br label %mem.cont624, !dbg !757

cusan_warn654:                                    ; preds = %mem.cont624
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !761, !cusan_instrumented !13
  br label %mem.cont655, !dbg !761

cusan_warn685:                                    ; preds = %309
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont686

cusan_warn716:                                    ; preds = %mem.cont686
  store volatile i8 1, ptr @cusan_dummy, align 1, !cusan_instrumented !13
  br label %mem.cont717

cusan_warn747:                                    ; preds = %mem.cont717
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !763, !cusan_instrumented !13
  br label %mem.cont748, !dbg !763

cusan_warn778:                                    ; preds = %mem.cont748
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !763, !cusan_instrumented !13
  br label %mem.cont779, !dbg !763
}

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z27multi_head_attention_kerneliiPfS_S_S_S_iiii(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3, ptr noundef writeonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #0 !dbg !765 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !766
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !766
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !766
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !766
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !766
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !766
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !766
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !766
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !766
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !766
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !766
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !766
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !766
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !766
  %12 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !766
  %13 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !766
  %14 = add i32 %13, %12, !dbg !766
  %15 = add i32 %cusan_tid_x, %14, !dbg !766
  %16 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !766
  %17 = mul i32 %cusan_blk_z, %16, !dbg !766
  %18 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !766
  %19 = add i32 %18, %17, !dbg !766
  %20 = add i32 %cusan_blk_x, %19, !dbg !766
  %21 = mul i32 %20, %blockSize, !dbg !766
  %22 = add i32 %15, %21, !dbg !766
  %cusan_epochIdx = urem i32 %22, 524288, !dbg !766
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !766
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !766
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !766
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !766
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !766
  %23 = add i64 %cusan_lowerV, 1, !dbg !766
  %cusan_isInvalidRight = icmp ugt i64 %23, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !766
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !766
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !766
  %cusan_isInvalid523 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !766
  br i1 %cusan_isInvalid523, label %cusan_warn, label %mem.cont, !dbg !766, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %11
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !766
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !766
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !766
  %24 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !766
  %25 = mul nsw i32 %9, %24, !dbg !769
  %26 = sext i32 %25 to i64, !dbg !770
  %27 = getelementptr inbounds float, ptr %2, i64 %26, !dbg !770
  %cusan_origPtrInt = ptrtoint ptr %2 to i64, !dbg !771
  %cusan_gepPtrInt = ptrtoint ptr %27 to i64, !dbg !771
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !771
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !771
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !771
  %cusan_dynOff42 = add i64 %cusan_dynOff, 41, !dbg !771
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff42, !dbg !771
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !771
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !771
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !771
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !771
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !771
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !771
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !771
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !771
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !771
  %28 = mul nsw i32 %1, %24, !dbg !771
  %29 = sext i32 %28 to i64, !dbg !772
  %30 = getelementptr inbounds float, ptr %3, i64 %29, !dbg !772
  %cusan_origPtrInt43 = ptrtoint ptr %3 to i64, !dbg !773
  %cusan_gepPtrInt44 = ptrtoint ptr %30 to i64, !dbg !773
  %cusan_isLocalShifted45 = lshr i64 %cusan_origPtrInt43, 48, !dbg !773
  %cusan_isLocal46 = and i64 %cusan_isLocalShifted45, 1, !dbg !773
  %cusan_dynOff47 = mul i64 %cusan_isLocal46, 8, !dbg !773
  %cusan_dynOff48 = add i64 %cusan_dynOff47, 41, !dbg !773
  %cusan_tagPart49 = lshr i64 %cusan_origPtrInt43, %cusan_dynOff48, !dbg !773
  %cusan_tag50 = and i64 %cusan_tagPart49, 63, !dbg !773
  %cusan_shiftBaseSize51 = add i64 %cusan_tag50, 3, !dbg !773
  %cusan_leastBits52 = xor i64 %cusan_origPtrInt43, %cusan_gepPtrInt44, !dbg !773
  %cusan_isInvalid53 = lshr i64 %cusan_leastBits52, %cusan_shiftBaseSize51, !dbg !773
  %cusan_isInvalidCmp54 = icmp ugt i64 %cusan_isInvalid53, 0, !dbg !773
  %cusan_isInvalidZExt55 = zext i1 %cusan_isInvalidCmp54 to i64, !dbg !773
  %cusan_isInvalidShifted56 = shl i64 %cusan_isInvalidZExt55, 63, !dbg !773
  %cusan_newGEPInt57 = or i64 %cusan_gepPtrInt44, %cusan_isInvalidShifted56, !dbg !773
  %cusan_newGEP58 = inttoptr i64 %cusan_newGEPInt57 to ptr, !dbg !773
  %31 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !773
  %32 = icmp sgt i32 %31, %0, !dbg !775
  br i1 %32, label %33, label %35, !dbg !776

33:                                               ; preds = %mem.cont
  %34 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !777
  br label %.loopexit17, !dbg !776

35:                                               ; preds = %mem.cont
  %36 = sext i32 %10 to i64
  %37 = getelementptr inbounds float, ptr %5, i64 %36
  %cusan_origPtrInt59 = ptrtoint ptr %5 to i64
  %cusan_gepPtrInt60 = ptrtoint ptr %37 to i64
  %cusan_isLocalShifted61 = lshr i64 %cusan_origPtrInt59, 48
  %cusan_isLocal62 = and i64 %cusan_isLocalShifted61, 1
  %cusan_dynOff63 = mul i64 %cusan_isLocal62, 8
  %cusan_dynOff64 = add i64 %cusan_dynOff63, 41
  %cusan_tagPart65 = lshr i64 %cusan_origPtrInt59, %cusan_dynOff64
  %cusan_tag66 = and i64 %cusan_tagPart65, 63
  %cusan_shiftBaseSize67 = add i64 %cusan_tag66, 3
  %cusan_leastBits68 = xor i64 %cusan_origPtrInt59, %cusan_gepPtrInt60
  %cusan_isInvalid69 = lshr i64 %cusan_leastBits68, %cusan_shiftBaseSize67
  %cusan_isInvalidCmp70 = icmp ugt i64 %cusan_isInvalid69, 0
  %cusan_isInvalidZExt71 = zext i1 %cusan_isInvalidCmp70 to i64
  %cusan_isInvalidShifted72 = shl i64 %cusan_isInvalidZExt71, 63
  %cusan_newGEPInt73 = or i64 %cusan_gepPtrInt60, %cusan_isInvalidShifted72
  %cusan_newGEP74 = inttoptr i64 %cusan_newGEPInt73 to ptr
  %38 = sdiv i32 %24, %8
  %39 = mul nsw i32 %38, %9
  %40 = sext i32 %39 to i64
  %41 = getelementptr float, ptr %cusan_newGEP74, i64 %40, !dbg !776
  %cusan_origPtrInt75 = ptrtoint ptr %cusan_newGEP74 to i64
  %cusan_gepPtrInt76 = ptrtoint ptr %41 to i64
  %cusan_isLocalShifted77 = lshr i64 %cusan_origPtrInt75, 48
  %cusan_isLocal78 = and i64 %cusan_isLocalShifted77, 1
  %cusan_dynOff79 = mul i64 %cusan_isLocal78, 8
  %cusan_dynOff80 = add i64 %cusan_dynOff79, 41
  %cusan_tagPart81 = lshr i64 %cusan_origPtrInt75, %cusan_dynOff80
  %cusan_tag82 = and i64 %cusan_tagPart81, 63
  %cusan_shiftBaseSize83 = add i64 %cusan_tag82, 3
  %cusan_leastBits84 = xor i64 %cusan_origPtrInt75, %cusan_gepPtrInt76
  %cusan_isInvalid85 = lshr i64 %cusan_leastBits84, %cusan_shiftBaseSize83
  %cusan_isInvalidCmp86 = icmp ugt i64 %cusan_isInvalid85, 0
  %cusan_isInvalidZExt87 = zext i1 %cusan_isInvalidCmp86 to i64
  %cusan_isInvalidShifted88 = shl i64 %cusan_isInvalidZExt87, 63
  %cusan_newGEPInt89 = or i64 %cusan_gepPtrInt76, %cusan_isInvalidShifted88
  %cusan_newGEP90 = inttoptr i64 %cusan_newGEPInt89 to ptr
  %42 = icmp sgt i32 %9, 0
  %43 = sitofp i32 %9 to float
  %44 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %43) #14
  %45 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x()
  %46 = and i32 %9, 3
  %47 = icmp ult i32 %9, 4
  %48 = and i32 %9, 2147483644
  %49 = icmp eq i32 %46, 0
  br label %334, !dbg !776

.loopexit17.loopexit:                             ; preds = %mem.cont1109
  br label %.loopexit17, !dbg !780

.loopexit17:                                      ; preds = %.loopexit17.loopexit, %33
  %50 = phi i32 [ %34, %33 ], [ %45, %.loopexit17.loopexit ], !dbg !777
  tail call void @llvm.nvvm.barrier0(), !dbg !780
  tail call void @llvm.experimental.noalias.scope.decl(metadata !781), !dbg !784
  br i1 %32, label %55, label %51, !dbg !785

51:                                               ; preds = %.loopexit17
  %52 = zext nneg i32 %31 to i64
  %53 = getelementptr inbounds nuw float, ptr %30, i64 %52
  %cusan_origPtrInt91 = ptrtoint ptr %30 to i64, !dbg !786
  %cusan_gepPtrInt92 = ptrtoint ptr %53 to i64, !dbg !786
  %cusan_isLocalShifted93 = lshr i64 %cusan_origPtrInt91, 48, !dbg !786
  %cusan_isLocal94 = and i64 %cusan_isLocalShifted93, 1, !dbg !786
  %cusan_dynOff95 = mul i64 %cusan_isLocal94, 8, !dbg !786
  %cusan_dynOff96 = add i64 %cusan_dynOff95, 41, !dbg !786
  %cusan_tagPart97 = lshr i64 %cusan_origPtrInt91, %cusan_dynOff96, !dbg !786
  %cusan_tag98 = and i64 %cusan_tagPart97, 63, !dbg !786
  %cusan_shiftBaseSize99 = add i64 %cusan_tag98, 3, !dbg !786
  %cusan_leastBits100 = xor i64 %cusan_origPtrInt91, %cusan_gepPtrInt92, !dbg !786
  %cusan_isInvalid101 = lshr i64 %cusan_leastBits100, %cusan_shiftBaseSize99, !dbg !786
  %cusan_isInvalidCmp102 = icmp ugt i64 %cusan_isInvalid101, 0, !dbg !786
  %cusan_isInvalidZExt103 = zext i1 %cusan_isInvalidCmp102 to i64, !dbg !786
  %cusan_isInvalidShifted104 = shl i64 %cusan_isInvalidZExt103, 63, !dbg !786
  %cusan_newGEPInt105 = or i64 %cusan_gepPtrInt92, %cusan_isInvalidShifted104, !dbg !786
  %cusan_newGEP106 = inttoptr i64 %cusan_newGEPInt105 to ptr, !dbg !786
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP106 to i64, !dbg !786
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !786
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !786
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !786
  %cusan_isLocalShifted524 = lshr i64 %cusan_ptrInt, 48, !dbg !786
  %cusan_isLocal525 = and i64 %cusan_isLocalShifted524, 1, !dbg !786
  %cusan_dynOff526 = mul i64 %cusan_isLocal525, 8, !dbg !786
  %cusan_dynOff527 = add i64 %cusan_dynOff526, 41, !dbg !786
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !786
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !786
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !786
  %cusan_isLocali1 = trunc i64 %cusan_isLocal525 to i1, !dbg !786
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !786
  %cusan_tagPart528 = lshr i64 %cusan_ptrInt, %cusan_dynOff527, !dbg !786
  %cusan_tag529 = and i64 %cusan_tagPart528, 63, !dbg !786
  %cusan_alignMask = shl i64 8, %cusan_tag529, !dbg !786
  %cusan_alignMask530 = sub i64 %cusan_alignMask, 1, !dbg !786
  %cusan_alignMask531 = xor i64 %cusan_alignMask530, -1, !dbg !786
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask531, !dbg !786
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !786
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !786
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !786
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !786
  %cusan_isInvalid532 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !786
  %cusan_accessOff533 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !786
  %cusan_isInvalidLeft534 = icmp slt i64 %cusan_accessOff533, 8, !dbg !786
  %cusan_isInvalid535 = or i1 %cusan_isInvalid532, %cusan_isInvalidLeft534, !dbg !786
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid535, %cusan_isInvalidPtr, !dbg !786
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !786
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn536, label %mem.cont537, !dbg !786, !prof !15

mem.cont537:                                      ; preds = %cusan_warn536, %51
  %54 = load float, ptr %cusan_rawPtr, align 4, !dbg !786, !tbaa !22, !alias.scope !781, !cusan_instrumented !13
  br label %55, !dbg !785

55:                                               ; preds = %mem.cont537, %.loopexit17
  %56 = phi float [ %54, %mem.cont537 ], [ 0.000000e+00, %.loopexit17 ], !dbg !785
  %57 = add nuw nsw i32 %50, %31, !dbg !787
  %58 = icmp sgt i32 %57, %0, !dbg !788
  br i1 %58, label %.loopexit12, label %.preheader11.preheader, !dbg !789

.preheader11.preheader:                           ; preds = %55
  br label %.preheader11, !dbg !789

.loopexit12.loopexit:                             ; preds = %mem.cont730
  br label %.loopexit12, !dbg !790

.loopexit12:                                      ; preds = %.loopexit12.loopexit, %55
  %59 = phi float [ %56, %55 ], [ %206, %.loopexit12.loopexit ], !dbg !794
  %60 = lshr i32 %31, 5, !dbg !790
  %61 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #12, !dbg !795, !srcloc !41
  %62 = zext nneg i32 %60 to i64, !dbg !797
  %63 = bitcast float %59 to i32, !dbg !799
  %64 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %63, i32 1, i32 31, i32 -1) #13, !dbg !806, !noalias !781, !srcloc !319
  %65 = bitcast i32 %64 to float, !dbg !808
  %66 = icmp sgt i32 %61, 30, !dbg !809
  %67 = fcmp contract olt float %59, %65
  %68 = select contract i1 %67, float %65, float %59
  %69 = select i1 %66, float %59, float %68, !dbg !809
  %70 = bitcast float %69 to i32, !dbg !810
  %71 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %70, i32 2, i32 31, i32 -1) #13, !dbg !815, !noalias !781, !srcloc !319
  %72 = bitcast i32 %71 to float, !dbg !817
  %73 = icmp sgt i32 %61, 29, !dbg !818
  %74 = fcmp contract olt float %69, %72
  %75 = select contract i1 %74, float %72, float %69
  %76 = select i1 %73, float %69, float %75, !dbg !818
  %77 = bitcast float %76 to i32, !dbg !819
  %78 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %77, i32 4, i32 31, i32 -1) #13, !dbg !824, !noalias !781, !srcloc !319
  %79 = bitcast i32 %78 to float, !dbg !826
  %80 = icmp sgt i32 %61, 27, !dbg !827
  %81 = fcmp contract olt float %76, %79
  %82 = select contract i1 %81, float %79, float %76
  %83 = select i1 %80, float %76, float %82, !dbg !827
  %84 = bitcast float %83 to i32, !dbg !828
  %85 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %84, i32 8, i32 31, i32 -1) #13, !dbg !833, !noalias !781, !srcloc !319
  %86 = bitcast i32 %85 to float, !dbg !835
  %87 = icmp sgt i32 %61, 23, !dbg !836
  %88 = fcmp contract olt float %83, %86
  %89 = select contract i1 %88, float %86, float %83
  %90 = select i1 %87, float %83, float %89, !dbg !836
  %91 = bitcast float %90 to i32, !dbg !837
  %92 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %91, i32 16, i32 31, i32 -1) #13, !dbg !842, !noalias !781, !srcloc !319
  %93 = bitcast i32 %92 to float, !dbg !844
  %94 = icmp sgt i32 %61, 15, !dbg !845
  %95 = fcmp contract olt float %90, %93
  %96 = select contract i1 %95, float %93, float %90
  %97 = select i1 %94, float %90, float %96, !dbg !845
  %98 = icmp eq i32 %61, 0, !dbg !846
  br i1 %98, label %99, label %102, !dbg !846

99:                                               ; preds = %.loopexit12
  %100 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 32), i64 %62
  %cusan_lowerV538 = ptrtoint ptr %100 to i64, !dbg !848
  %101 = add i64 %cusan_lowerV538, 4, !dbg !848
  %cusan_isInvalidRight539 = icmp ugt i64 %101, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !848
  %cusan_accessOff540 = sub i64 %cusan_lowerV538, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), !dbg !848
  %cusan_isInvalidLeft541 = icmp slt i64 %cusan_accessOff540, 0, !dbg !848
  %cusan_isInvalid542 = or i1 %cusan_isInvalidRight539, %cusan_isInvalidLeft541, !dbg !848
  br i1 %cusan_isInvalid542, label %cusan_warn543, label %mem.cont544, !dbg !848, !prof !15

mem.cont544:                                      ; preds = %cusan_warn543, %99
  store float %96, ptr %100, align 4, !dbg !848, !tbaa !22, !noalias !781
  br label %102, !dbg !850

102:                                              ; preds = %mem.cont544, %.loopexit12
  tail call void @llvm.nvvm.barrier0(), !dbg !851, !noalias !781
  %103 = icmp eq i32 %31, 0, !dbg !853
  br i1 %103, label %104, label %198, !dbg !853

104:                                              ; preds = %102
  %cusan_isInvalidRight545 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !854
  %cusan_isInvalidLeft546 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !854
  %cusan_isInvalid547 = or i1 %cusan_isInvalidRight545, %cusan_isInvalidLeft546, !dbg !854
  br i1 %cusan_isInvalid547, label %cusan_warn548, label %mem.cont549, !dbg !854, !prof !15

mem.cont549:                                      ; preds = %cusan_warn548, %104
  %105 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36), align 4, !dbg !854, !tbaa !22, !noalias !781
  %106 = fcmp contract ogt float %105, %97, !dbg !856
  %107 = select contract i1 %106, float %105, float %97, !dbg !856
  %cusan_isInvalidRight550 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !858
  %cusan_isInvalidLeft551 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !858
  %cusan_isInvalid552 = or i1 %cusan_isInvalidRight550, %cusan_isInvalidLeft551, !dbg !858
  br i1 %cusan_isInvalid552, label %cusan_warn553, label %mem.cont554, !dbg !858, !prof !15

mem.cont554:                                      ; preds = %cusan_warn553, %mem.cont549
  %108 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40), align 4, !dbg !858, !tbaa !22, !noalias !781
  %109 = fcmp contract ogt float %108, %107, !dbg !860
  %110 = select contract i1 %109, float %108, float %107, !dbg !860
  %cusan_isInvalidRight555 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !862
  %cusan_isInvalidLeft556 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !862
  %cusan_isInvalid557 = or i1 %cusan_isInvalidRight555, %cusan_isInvalidLeft556, !dbg !862
  br i1 %cusan_isInvalid557, label %cusan_warn558, label %mem.cont559, !dbg !862, !prof !15

mem.cont559:                                      ; preds = %cusan_warn558, %mem.cont554
  %111 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44), align 4, !dbg !862, !tbaa !22, !noalias !781
  %112 = fcmp contract ogt float %111, %110, !dbg !864
  %113 = select contract i1 %112, float %111, float %110, !dbg !864
  %cusan_isInvalidRight560 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !866
  %cusan_isInvalidLeft561 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !866
  %cusan_isInvalid562 = or i1 %cusan_isInvalidRight560, %cusan_isInvalidLeft561, !dbg !866
  br i1 %cusan_isInvalid562, label %cusan_warn563, label %mem.cont564, !dbg !866, !prof !15

mem.cont564:                                      ; preds = %cusan_warn563, %mem.cont559
  %114 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48), align 4, !dbg !866, !tbaa !22, !noalias !781
  %115 = fcmp contract ogt float %114, %113, !dbg !868
  %116 = select contract i1 %115, float %114, float %113, !dbg !868
  %cusan_isInvalidRight565 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !870
  %cusan_isInvalidLeft566 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !870
  %cusan_isInvalid567 = or i1 %cusan_isInvalidRight565, %cusan_isInvalidLeft566, !dbg !870
  br i1 %cusan_isInvalid567, label %cusan_warn568, label %mem.cont569, !dbg !870, !prof !15

mem.cont569:                                      ; preds = %cusan_warn568, %mem.cont564
  %117 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52), align 4, !dbg !870, !tbaa !22, !noalias !781
  %118 = fcmp contract ogt float %117, %116, !dbg !872
  %119 = select contract i1 %118, float %117, float %116, !dbg !872
  %cusan_isInvalidRight570 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !874
  %cusan_isInvalidLeft571 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !874
  %cusan_isInvalid572 = or i1 %cusan_isInvalidRight570, %cusan_isInvalidLeft571, !dbg !874
  br i1 %cusan_isInvalid572, label %cusan_warn573, label %mem.cont574, !dbg !874, !prof !15

mem.cont574:                                      ; preds = %cusan_warn573, %mem.cont569
  %120 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56), align 4, !dbg !874, !tbaa !22, !noalias !781
  %121 = fcmp contract ogt float %120, %119, !dbg !876
  %122 = select contract i1 %121, float %120, float %119, !dbg !876
  %cusan_isInvalidRight575 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !878
  %cusan_isInvalidLeft576 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !878
  %cusan_isInvalid577 = or i1 %cusan_isInvalidRight575, %cusan_isInvalidLeft576, !dbg !878
  br i1 %cusan_isInvalid577, label %cusan_warn578, label %mem.cont579, !dbg !878, !prof !15

mem.cont579:                                      ; preds = %cusan_warn578, %mem.cont574
  %123 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60), align 4, !dbg !878, !tbaa !22, !noalias !781
  %124 = fcmp contract ogt float %123, %122, !dbg !880
  %125 = select contract i1 %124, float %123, float %122, !dbg !880
  %cusan_isInvalidRight580 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !882
  %cusan_isInvalidLeft581 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !882
  %cusan_isInvalid582 = or i1 %cusan_isInvalidRight580, %cusan_isInvalidLeft581, !dbg !882
  br i1 %cusan_isInvalid582, label %cusan_warn583, label %mem.cont584, !dbg !882, !prof !15

mem.cont584:                                      ; preds = %cusan_warn583, %mem.cont579
  %126 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64), align 4, !dbg !882, !tbaa !22, !noalias !781
  %127 = fcmp contract ogt float %126, %125, !dbg !884
  %128 = select contract i1 %127, float %126, float %125, !dbg !884
  %cusan_isInvalidRight585 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !886
  %cusan_isInvalidLeft586 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !886
  %cusan_isInvalid587 = or i1 %cusan_isInvalidRight585, %cusan_isInvalidLeft586, !dbg !886
  br i1 %cusan_isInvalid587, label %cusan_warn588, label %mem.cont589, !dbg !886, !prof !15

mem.cont589:                                      ; preds = %cusan_warn588, %mem.cont584
  %129 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68), align 4, !dbg !886, !tbaa !22, !noalias !781
  %130 = fcmp contract ogt float %129, %128, !dbg !888
  %131 = select contract i1 %130, float %129, float %128, !dbg !888
  %cusan_isInvalidRight590 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !890
  %cusan_isInvalidLeft591 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !890
  %cusan_isInvalid592 = or i1 %cusan_isInvalidRight590, %cusan_isInvalidLeft591, !dbg !890
  br i1 %cusan_isInvalid592, label %cusan_warn593, label %mem.cont594, !dbg !890, !prof !15

mem.cont594:                                      ; preds = %cusan_warn593, %mem.cont589
  %132 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72), align 4, !dbg !890, !tbaa !22, !noalias !781
  %133 = fcmp contract ogt float %132, %131, !dbg !892
  %134 = select contract i1 %133, float %132, float %131, !dbg !892
  %cusan_isInvalidRight595 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !894
  %cusan_isInvalidLeft596 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !894
  %cusan_isInvalid597 = or i1 %cusan_isInvalidRight595, %cusan_isInvalidLeft596, !dbg !894
  br i1 %cusan_isInvalid597, label %cusan_warn598, label %mem.cont599, !dbg !894, !prof !15

mem.cont599:                                      ; preds = %cusan_warn598, %mem.cont594
  %135 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76), align 4, !dbg !894, !tbaa !22, !noalias !781
  %136 = fcmp contract ogt float %135, %134, !dbg !896
  %137 = select contract i1 %136, float %135, float %134, !dbg !896
  %cusan_isInvalidRight600 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !898
  %cusan_isInvalidLeft601 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !898
  %cusan_isInvalid602 = or i1 %cusan_isInvalidRight600, %cusan_isInvalidLeft601, !dbg !898
  br i1 %cusan_isInvalid602, label %cusan_warn603, label %mem.cont604, !dbg !898, !prof !15

mem.cont604:                                      ; preds = %cusan_warn603, %mem.cont599
  %138 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80), align 4, !dbg !898, !tbaa !22, !noalias !781
  %139 = fcmp contract ogt float %138, %137, !dbg !900
  %140 = select contract i1 %139, float %138, float %137, !dbg !900
  %cusan_isInvalidRight605 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !902
  %cusan_isInvalidLeft606 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !902
  %cusan_isInvalid607 = or i1 %cusan_isInvalidRight605, %cusan_isInvalidLeft606, !dbg !902
  br i1 %cusan_isInvalid607, label %cusan_warn608, label %mem.cont609, !dbg !902, !prof !15

mem.cont609:                                      ; preds = %cusan_warn608, %mem.cont604
  %141 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84), align 4, !dbg !902, !tbaa !22, !noalias !781
  %142 = fcmp contract ogt float %141, %140, !dbg !904
  %143 = select contract i1 %142, float %141, float %140, !dbg !904
  %cusan_isInvalidRight610 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !906
  %cusan_isInvalidLeft611 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !906
  %cusan_isInvalid612 = or i1 %cusan_isInvalidRight610, %cusan_isInvalidLeft611, !dbg !906
  br i1 %cusan_isInvalid612, label %cusan_warn613, label %mem.cont614, !dbg !906, !prof !15

mem.cont614:                                      ; preds = %cusan_warn613, %mem.cont609
  %144 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88), align 4, !dbg !906, !tbaa !22, !noalias !781
  %145 = fcmp contract ogt float %144, %143, !dbg !908
  %146 = select contract i1 %145, float %144, float %143, !dbg !908
  %cusan_isInvalidRight615 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !910
  %cusan_isInvalidLeft616 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !910
  %cusan_isInvalid617 = or i1 %cusan_isInvalidRight615, %cusan_isInvalidLeft616, !dbg !910
  br i1 %cusan_isInvalid617, label %cusan_warn618, label %mem.cont619, !dbg !910, !prof !15

mem.cont619:                                      ; preds = %cusan_warn618, %mem.cont614
  %147 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92), align 4, !dbg !910, !tbaa !22, !noalias !781
  %148 = fcmp contract ogt float %147, %146, !dbg !912
  %149 = select contract i1 %148, float %147, float %146, !dbg !912
  %cusan_isInvalidRight620 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !914
  %cusan_isInvalidLeft621 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !914
  %cusan_isInvalid622 = or i1 %cusan_isInvalidRight620, %cusan_isInvalidLeft621, !dbg !914
  br i1 %cusan_isInvalid622, label %cusan_warn623, label %mem.cont624, !dbg !914, !prof !15

mem.cont624:                                      ; preds = %cusan_warn623, %mem.cont619
  %150 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96), align 4, !dbg !914, !tbaa !22, !noalias !781
  %151 = fcmp contract ogt float %150, %149, !dbg !916
  %152 = select contract i1 %151, float %150, float %149, !dbg !916
  %cusan_isInvalidRight625 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !918
  %cusan_isInvalidLeft626 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !918
  %cusan_isInvalid627 = or i1 %cusan_isInvalidRight625, %cusan_isInvalidLeft626, !dbg !918
  br i1 %cusan_isInvalid627, label %cusan_warn628, label %mem.cont629, !dbg !918, !prof !15

mem.cont629:                                      ; preds = %cusan_warn628, %mem.cont624
  %153 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100), align 4, !dbg !918, !tbaa !22, !noalias !781
  %154 = fcmp contract ogt float %153, %152, !dbg !920
  %155 = select contract i1 %154, float %153, float %152, !dbg !920
  %cusan_isInvalidRight630 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !922
  %cusan_isInvalidLeft631 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !922
  %cusan_isInvalid632 = or i1 %cusan_isInvalidRight630, %cusan_isInvalidLeft631, !dbg !922
  br i1 %cusan_isInvalid632, label %cusan_warn633, label %mem.cont634, !dbg !922, !prof !15

mem.cont634:                                      ; preds = %cusan_warn633, %mem.cont629
  %156 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104), align 4, !dbg !922, !tbaa !22, !noalias !781
  %157 = fcmp contract ogt float %156, %155, !dbg !924
  %158 = select contract i1 %157, float %156, float %155, !dbg !924
  %cusan_isInvalidRight635 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !926
  %cusan_isInvalidLeft636 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !926
  %cusan_isInvalid637 = or i1 %cusan_isInvalidRight635, %cusan_isInvalidLeft636, !dbg !926
  br i1 %cusan_isInvalid637, label %cusan_warn638, label %mem.cont639, !dbg !926, !prof !15

mem.cont639:                                      ; preds = %cusan_warn638, %mem.cont634
  %159 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108), align 4, !dbg !926, !tbaa !22, !noalias !781
  %160 = fcmp contract ogt float %159, %158, !dbg !928
  %161 = select contract i1 %160, float %159, float %158, !dbg !928
  %cusan_isInvalidRight640 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !930
  %cusan_isInvalidLeft641 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !930
  %cusan_isInvalid642 = or i1 %cusan_isInvalidRight640, %cusan_isInvalidLeft641, !dbg !930
  br i1 %cusan_isInvalid642, label %cusan_warn643, label %mem.cont644, !dbg !930, !prof !15

mem.cont644:                                      ; preds = %cusan_warn643, %mem.cont639
  %162 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112), align 4, !dbg !930, !tbaa !22, !noalias !781
  %163 = fcmp contract ogt float %162, %161, !dbg !932
  %164 = select contract i1 %163, float %162, float %161, !dbg !932
  %cusan_isInvalidRight645 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !934
  %cusan_isInvalidLeft646 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !934
  %cusan_isInvalid647 = or i1 %cusan_isInvalidRight645, %cusan_isInvalidLeft646, !dbg !934
  br i1 %cusan_isInvalid647, label %cusan_warn648, label %mem.cont649, !dbg !934, !prof !15

mem.cont649:                                      ; preds = %cusan_warn648, %mem.cont644
  %165 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116), align 4, !dbg !934, !tbaa !22, !noalias !781
  %166 = fcmp contract ogt float %165, %164, !dbg !936
  %167 = select contract i1 %166, float %165, float %164, !dbg !936
  %cusan_isInvalidRight650 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !938
  %cusan_isInvalidLeft651 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !938
  %cusan_isInvalid652 = or i1 %cusan_isInvalidRight650, %cusan_isInvalidLeft651, !dbg !938
  br i1 %cusan_isInvalid652, label %cusan_warn653, label %mem.cont654, !dbg !938, !prof !15

mem.cont654:                                      ; preds = %cusan_warn653, %mem.cont649
  %168 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120), align 4, !dbg !938, !tbaa !22, !noalias !781
  %169 = fcmp contract ogt float %168, %167, !dbg !940
  %170 = select contract i1 %169, float %168, float %167, !dbg !940
  %cusan_isInvalidRight655 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !942
  %cusan_isInvalidLeft656 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !942
  %cusan_isInvalid657 = or i1 %cusan_isInvalidRight655, %cusan_isInvalidLeft656, !dbg !942
  br i1 %cusan_isInvalid657, label %cusan_warn658, label %mem.cont659, !dbg !942, !prof !15

mem.cont659:                                      ; preds = %cusan_warn658, %mem.cont654
  %171 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124), align 4, !dbg !942, !tbaa !22, !noalias !781
  %172 = fcmp contract ogt float %171, %170, !dbg !944
  %173 = select contract i1 %172, float %171, float %170, !dbg !944
  %cusan_isInvalidRight660 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !946
  %cusan_isInvalidLeft661 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !946
  %cusan_isInvalid662 = or i1 %cusan_isInvalidRight660, %cusan_isInvalidLeft661, !dbg !946
  br i1 %cusan_isInvalid662, label %cusan_warn663, label %mem.cont664, !dbg !946, !prof !15

mem.cont664:                                      ; preds = %cusan_warn663, %mem.cont659
  %174 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128), align 4, !dbg !946, !tbaa !22, !noalias !781
  %175 = fcmp contract ogt float %174, %173, !dbg !948
  %176 = select contract i1 %175, float %174, float %173, !dbg !948
  %cusan_isInvalidRight665 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !950
  %cusan_isInvalidLeft666 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !950
  %cusan_isInvalid667 = or i1 %cusan_isInvalidRight665, %cusan_isInvalidLeft666, !dbg !950
  br i1 %cusan_isInvalid667, label %cusan_warn668, label %mem.cont669, !dbg !950, !prof !15

mem.cont669:                                      ; preds = %cusan_warn668, %mem.cont664
  %177 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132), align 4, !dbg !950, !tbaa !22, !noalias !781
  %178 = fcmp contract ogt float %177, %176, !dbg !952
  %179 = select contract i1 %178, float %177, float %176, !dbg !952
  %cusan_isInvalidRight670 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !954
  %cusan_isInvalidLeft671 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !954
  %cusan_isInvalid672 = or i1 %cusan_isInvalidRight670, %cusan_isInvalidLeft671, !dbg !954
  br i1 %cusan_isInvalid672, label %cusan_warn673, label %mem.cont674, !dbg !954, !prof !15

mem.cont674:                                      ; preds = %cusan_warn673, %mem.cont669
  %180 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136), align 4, !dbg !954, !tbaa !22, !noalias !781
  %181 = fcmp contract ogt float %180, %179, !dbg !956
  %182 = select contract i1 %181, float %180, float %179, !dbg !956
  %cusan_isInvalidRight675 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !958
  %cusan_isInvalidLeft676 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !958
  %cusan_isInvalid677 = or i1 %cusan_isInvalidRight675, %cusan_isInvalidLeft676, !dbg !958
  br i1 %cusan_isInvalid677, label %cusan_warn678, label %mem.cont679, !dbg !958, !prof !15

mem.cont679:                                      ; preds = %cusan_warn678, %mem.cont674
  %183 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140), align 4, !dbg !958, !tbaa !22, !noalias !781
  %184 = fcmp contract ogt float %183, %182, !dbg !960
  %185 = select contract i1 %184, float %183, float %182, !dbg !960
  %cusan_isInvalidRight680 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !962
  %cusan_isInvalidLeft681 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !962
  %cusan_isInvalid682 = or i1 %cusan_isInvalidRight680, %cusan_isInvalidLeft681, !dbg !962
  br i1 %cusan_isInvalid682, label %cusan_warn683, label %mem.cont684, !dbg !962, !prof !15

mem.cont684:                                      ; preds = %cusan_warn683, %mem.cont679
  %186 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144), align 4, !dbg !962, !tbaa !22, !noalias !781
  %187 = fcmp contract ogt float %186, %185, !dbg !964
  %188 = select contract i1 %187, float %186, float %185, !dbg !964
  %cusan_isInvalidRight685 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !966
  %cusan_isInvalidLeft686 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !966
  %cusan_isInvalid687 = or i1 %cusan_isInvalidRight685, %cusan_isInvalidLeft686, !dbg !966
  br i1 %cusan_isInvalid687, label %cusan_warn688, label %mem.cont689, !dbg !966, !prof !15

mem.cont689:                                      ; preds = %cusan_warn688, %mem.cont684
  %189 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148), align 4, !dbg !966, !tbaa !22, !noalias !781
  %190 = fcmp contract ogt float %189, %188, !dbg !968
  %191 = select contract i1 %190, float %189, float %188, !dbg !968
  %cusan_isInvalidRight690 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !970
  %cusan_isInvalidLeft691 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !970
  %cusan_isInvalid692 = or i1 %cusan_isInvalidRight690, %cusan_isInvalidLeft691, !dbg !970
  br i1 %cusan_isInvalid692, label %cusan_warn693, label %mem.cont694, !dbg !970, !prof !15

mem.cont694:                                      ; preds = %cusan_warn693, %mem.cont689
  %192 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152), align 4, !dbg !970, !tbaa !22, !noalias !781
  %193 = fcmp contract ogt float %192, %191, !dbg !972
  %194 = select contract i1 %193, float %192, float %191, !dbg !972
  %cusan_isInvalidRight695 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !974
  %cusan_isInvalidLeft696 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !974
  %cusan_isInvalid697 = or i1 %cusan_isInvalidRight695, %cusan_isInvalidLeft696, !dbg !974
  br i1 %cusan_isInvalid697, label %cusan_warn698, label %mem.cont699, !dbg !974, !prof !15

mem.cont699:                                      ; preds = %cusan_warn698, %mem.cont694
  %195 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156), align 4, !dbg !974, !tbaa !22, !noalias !781
  %196 = fcmp contract ogt float %195, %194, !dbg !976
  %197 = select contract i1 %196, float %195, float %194, !dbg !976
  br label %198, !dbg !978

198:                                              ; preds = %mem.cont699, %102
  %199 = phi float [ %197, %mem.cont699 ], [ %97, %102 ]
  br i1 %103, label %209, label %210, !dbg !979

.preheader11:                                     ; preds = %.preheader11.preheader, %mem.cont730
  %200 = phi i32 [ %207, %mem.cont730 ], [ %57, %.preheader11.preheader ]
  %201 = phi float [ %206, %mem.cont730 ], [ %56, %.preheader11.preheader ]
  %202 = zext nneg i32 %200 to i64, !dbg !980
  %203 = getelementptr inbounds nuw float, ptr %30, i64 %202, !dbg !980
  %cusan_origPtrInt107 = ptrtoint ptr %30 to i64, !dbg !980
  %cusan_gepPtrInt108 = ptrtoint ptr %203 to i64, !dbg !980
  %cusan_isLocalShifted109 = lshr i64 %cusan_origPtrInt107, 48, !dbg !980
  %cusan_isLocal110 = and i64 %cusan_isLocalShifted109, 1, !dbg !980
  %cusan_dynOff111 = mul i64 %cusan_isLocal110, 8, !dbg !980
  %cusan_dynOff112 = add i64 %cusan_dynOff111, 41, !dbg !980
  %cusan_tagPart113 = lshr i64 %cusan_origPtrInt107, %cusan_dynOff112, !dbg !980
  %cusan_tag114 = and i64 %cusan_tagPart113, 63, !dbg !980
  %cusan_shiftBaseSize115 = add i64 %cusan_tag114, 3, !dbg !980
  %cusan_leastBits116 = xor i64 %cusan_origPtrInt107, %cusan_gepPtrInt108, !dbg !980
  %cusan_isInvalid117 = lshr i64 %cusan_leastBits116, %cusan_shiftBaseSize115, !dbg !980
  %cusan_isInvalidCmp118 = icmp ugt i64 %cusan_isInvalid117, 0, !dbg !980
  %cusan_isInvalidZExt119 = zext i1 %cusan_isInvalidCmp118 to i64, !dbg !980
  %cusan_isInvalidShifted120 = shl i64 %cusan_isInvalidZExt119, 63, !dbg !980
  %cusan_newGEPInt121 = or i64 %cusan_gepPtrInt108, %cusan_isInvalidShifted120, !dbg !980
  %cusan_newGEP122 = inttoptr i64 %cusan_newGEPInt121 to ptr, !dbg !980
  %cusan_ptrInt700 = ptrtoint ptr %cusan_newGEP122 to i64, !dbg !980
  %cusan_isInvalidPtr701 = icmp uge i64 %cusan_ptrInt700, -9223372036854775808, !dbg !980
  %cusan_rawPtrInt702 = and i64 %cusan_ptrInt700, -1152640029630136321, !dbg !980
  %cusan_rawPtr703 = inttoptr i64 %cusan_rawPtrInt702 to ptr, !dbg !980
  %cusan_isLocalShifted704 = lshr i64 %cusan_ptrInt700, 48, !dbg !980
  %cusan_isLocal705 = and i64 %cusan_isLocalShifted704, 1, !dbg !980
  %cusan_dynOff706 = mul i64 %cusan_isLocal705, 8, !dbg !980
  %cusan_dynOff707 = add i64 %cusan_dynOff706, 41, !dbg !980
  %cusan_ptrEpoch708 = lshr i64 %cusan_ptrInt700, 54, !dbg !980
  %cusan_ptrEpochCast709 = trunc i64 %cusan_ptrEpoch708 to i8, !dbg !980
  %cusan_isEpochInvalid710 = icmp ugt i8 %cusan_ptrEpochCast709, %cusan_epochRem, !dbg !980
  %cusan_isLocali1711 = trunc i64 %cusan_isLocal705 to i1, !dbg !980
  %cusan_isEpochInvalidOrPtr712 = and i1 %cusan_isEpochInvalid710, %cusan_isLocali1711, !dbg !980
  %cusan_tagPart713 = lshr i64 %cusan_ptrInt700, %cusan_dynOff707, !dbg !980
  %cusan_tag714 = and i64 %cusan_tagPart713, 63, !dbg !980
  %cusan_alignMask715 = shl i64 8, %cusan_tag714, !dbg !980
  %cusan_alignMask716 = sub i64 %cusan_alignMask715, 1, !dbg !980
  %cusan_alignMask717 = xor i64 %cusan_alignMask716, -1, !dbg !980
  %cusan_alignedPtrInt718 = and i64 %cusan_rawPtrInt702, %cusan_alignMask717, !dbg !980
  %cusan_alignedPtr719 = inttoptr i64 %cusan_alignedPtrInt718 to ptr, !dbg !980
  %cusan_exactSize720 = load i64, ptr %cusan_alignedPtr719, align 8, !dbg !980
  %cusan_bound721 = add i64 %cusan_rawPtrInt702, 4, !dbg !980
  %cusan_sizeBound722 = add i64 %cusan_alignedPtrInt718, %cusan_exactSize720, !dbg !980
  %cusan_isInvalid723 = icmp ugt i64 %cusan_bound721, %cusan_sizeBound722, !dbg !980
  %cusan_accessOff724 = sub i64 %cusan_rawPtrInt702, %cusan_alignedPtrInt718, !dbg !980
  %cusan_isInvalidLeft725 = icmp slt i64 %cusan_accessOff724, 8, !dbg !980
  %cusan_isInvalid726 = or i1 %cusan_isInvalid723, %cusan_isInvalidLeft725, !dbg !980
  %cusan_isInvalidFinal727 = or i1 %cusan_isInvalid726, %cusan_isInvalidPtr701, !dbg !980
  %cusan_isInvalidOrEpoch728 = or i1 %cusan_isInvalidFinal727, %cusan_isEpochInvalidOrPtr712, !dbg !980
  br i1 %cusan_isInvalidOrEpoch728, label %cusan_warn729, label %mem.cont730, !dbg !980, !prof !15

mem.cont730:                                      ; preds = %cusan_warn729, %.preheader11
  %204 = load float, ptr %cusan_rawPtr703, align 4, !dbg !980, !tbaa !22, !alias.scope !781, !cusan_instrumented !13
  %205 = fcmp contract ogt float %204, %201, !dbg !981
  %206 = select i1 %205, float %204, float %201, !dbg !981
  %207 = add nuw nsw i32 %200, %50, !dbg !787
  %208 = icmp sgt i32 %207, %0, !dbg !788
  br i1 %208, label %.loopexit12.loopexit, label %.preheader11, !dbg !789, !llvm.loop !982

209:                                              ; preds = %198
  store float %199, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !984, !tbaa !22, !noalias !781
  br label %210, !dbg !985

210:                                              ; preds = %209, %198
  tail call void @llvm.nvvm.barrier0(), !dbg !986, !noalias !781
  %211 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !987, !tbaa !22, !noalias !781
  br i1 %32, label %.loopexit10, label %.preheader9.preheader, !dbg !988

.preheader9.preheader:                            ; preds = %210
  br label %.preheader9, !dbg !988

.loopexit10.loopexit:                             ; preds = %mem.cont954
  br label %.loopexit10, !dbg !989

.loopexit10:                                      ; preds = %.loopexit10.loopexit, %210
  %212 = phi float [ 0.000000e+00, %210 ], [ %307, %.loopexit10.loopexit ], !dbg !794
  %213 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #12, !dbg !989, !srcloc !41
  %214 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %212, i32 1, i32 31, float %212, i32 -1) #13, !dbg !994, !noalias !781, !srcloc !56
  %215 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %214, i32 2, i32 31, float %214, i32 -1) #13, !dbg !1001, !noalias !781, !srcloc !56
  %216 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %215, i32 4, i32 31, float %215, i32 -1) #13, !dbg !1005, !noalias !781, !srcloc !56
  %217 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %216, i32 8, i32 31, float %216, i32 -1) #13, !dbg !1009, !noalias !781, !srcloc !56
  %218 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %217, i32 16, i32 31, float %217, i32 -1) #13, !dbg !1013, !noalias !781, !srcloc !56
  %219 = icmp eq i32 %213, 0, !dbg !1017
  br i1 %219, label %220, label %223, !dbg !1017

220:                                              ; preds = %.loopexit10
  %221 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 32), i64 %62
  %cusan_lowerV731 = ptrtoint ptr %221 to i64, !dbg !1019
  %222 = add i64 %cusan_lowerV731, 4, !dbg !1019
  %cusan_isInvalidRight732 = icmp ugt i64 %222, add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1019
  %cusan_accessOff733 = sub i64 %cusan_lowerV731, ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), !dbg !1019
  %cusan_isInvalidLeft734 = icmp slt i64 %cusan_accessOff733, 0, !dbg !1019
  %cusan_isInvalid735 = or i1 %cusan_isInvalidRight732, %cusan_isInvalidLeft734, !dbg !1019
  br i1 %cusan_isInvalid735, label %cusan_warn736, label %mem.cont737, !dbg !1019, !prof !15

mem.cont737:                                      ; preds = %cusan_warn736, %220
  store float %218, ptr %221, align 4, !dbg !1019, !tbaa !22, !noalias !781
  br label %223, !dbg !1021

223:                                              ; preds = %mem.cont737, %.loopexit10
  tail call void @llvm.nvvm.barrier0(), !dbg !1022, !noalias !781
  br i1 %103, label %224, label %287, !dbg !1024

224:                                              ; preds = %223
  %cusan_isInvalidRight738 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1025
  %cusan_isInvalidLeft739 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1025
  %cusan_isInvalid740 = or i1 %cusan_isInvalidRight738, %cusan_isInvalidLeft739, !dbg !1025
  br i1 %cusan_isInvalid740, label %cusan_warn741, label %mem.cont742, !dbg !1025, !prof !15

mem.cont742:                                      ; preds = %cusan_warn741, %224
  %225 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36), align 4, !dbg !1025, !tbaa !22, !noalias !781
  %226 = fadd contract float %218, %225, !dbg !1027
  %cusan_isInvalidRight743 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1029
  %cusan_isInvalidLeft744 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1029
  %cusan_isInvalid745 = or i1 %cusan_isInvalidRight743, %cusan_isInvalidLeft744, !dbg !1029
  br i1 %cusan_isInvalid745, label %cusan_warn746, label %mem.cont747, !dbg !1029, !prof !15

mem.cont747:                                      ; preds = %cusan_warn746, %mem.cont742
  %227 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40), align 4, !dbg !1029, !tbaa !22, !noalias !781
  %228 = fadd contract float %226, %227, !dbg !1031
  %cusan_isInvalidRight748 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1033
  %cusan_isInvalidLeft749 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1033
  %cusan_isInvalid750 = or i1 %cusan_isInvalidRight748, %cusan_isInvalidLeft749, !dbg !1033
  br i1 %cusan_isInvalid750, label %cusan_warn751, label %mem.cont752, !dbg !1033, !prof !15

mem.cont752:                                      ; preds = %cusan_warn751, %mem.cont747
  %229 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44), align 4, !dbg !1033, !tbaa !22, !noalias !781
  %230 = fadd contract float %228, %229, !dbg !1035
  %cusan_isInvalidRight753 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1037
  %cusan_isInvalidLeft754 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1037
  %cusan_isInvalid755 = or i1 %cusan_isInvalidRight753, %cusan_isInvalidLeft754, !dbg !1037
  br i1 %cusan_isInvalid755, label %cusan_warn756, label %mem.cont757, !dbg !1037, !prof !15

mem.cont757:                                      ; preds = %cusan_warn756, %mem.cont752
  %231 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48), align 4, !dbg !1037, !tbaa !22, !noalias !781
  %232 = fadd contract float %230, %231, !dbg !1039
  %cusan_isInvalidRight758 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1041
  %cusan_isInvalidLeft759 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1041
  %cusan_isInvalid760 = or i1 %cusan_isInvalidRight758, %cusan_isInvalidLeft759, !dbg !1041
  br i1 %cusan_isInvalid760, label %cusan_warn761, label %mem.cont762, !dbg !1041, !prof !15

mem.cont762:                                      ; preds = %cusan_warn761, %mem.cont757
  %233 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52), align 4, !dbg !1041, !tbaa !22, !noalias !781
  %234 = fadd contract float %232, %233, !dbg !1043
  %cusan_isInvalidRight763 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1045
  %cusan_isInvalidLeft764 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1045
  %cusan_isInvalid765 = or i1 %cusan_isInvalidRight763, %cusan_isInvalidLeft764, !dbg !1045
  br i1 %cusan_isInvalid765, label %cusan_warn766, label %mem.cont767, !dbg !1045, !prof !15

mem.cont767:                                      ; preds = %cusan_warn766, %mem.cont762
  %235 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56), align 4, !dbg !1045, !tbaa !22, !noalias !781
  %236 = fadd contract float %234, %235, !dbg !1047
  %cusan_isInvalidRight768 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1049
  %cusan_isInvalidLeft769 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1049
  %cusan_isInvalid770 = or i1 %cusan_isInvalidRight768, %cusan_isInvalidLeft769, !dbg !1049
  br i1 %cusan_isInvalid770, label %cusan_warn771, label %mem.cont772, !dbg !1049, !prof !15

mem.cont772:                                      ; preds = %cusan_warn771, %mem.cont767
  %237 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60), align 4, !dbg !1049, !tbaa !22, !noalias !781
  %238 = fadd contract float %236, %237, !dbg !1051
  %cusan_isInvalidRight773 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1053
  %cusan_isInvalidLeft774 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1053
  %cusan_isInvalid775 = or i1 %cusan_isInvalidRight773, %cusan_isInvalidLeft774, !dbg !1053
  br i1 %cusan_isInvalid775, label %cusan_warn776, label %mem.cont777, !dbg !1053, !prof !15

mem.cont777:                                      ; preds = %cusan_warn776, %mem.cont772
  %239 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64), align 4, !dbg !1053, !tbaa !22, !noalias !781
  %240 = fadd contract float %238, %239, !dbg !1055
  %cusan_isInvalidRight778 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1057
  %cusan_isInvalidLeft779 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1057
  %cusan_isInvalid780 = or i1 %cusan_isInvalidRight778, %cusan_isInvalidLeft779, !dbg !1057
  br i1 %cusan_isInvalid780, label %cusan_warn781, label %mem.cont782, !dbg !1057, !prof !15

mem.cont782:                                      ; preds = %cusan_warn781, %mem.cont777
  %241 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68), align 4, !dbg !1057, !tbaa !22, !noalias !781
  %242 = fadd contract float %240, %241, !dbg !1059
  %cusan_isInvalidRight783 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1061
  %cusan_isInvalidLeft784 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1061
  %cusan_isInvalid785 = or i1 %cusan_isInvalidRight783, %cusan_isInvalidLeft784, !dbg !1061
  br i1 %cusan_isInvalid785, label %cusan_warn786, label %mem.cont787, !dbg !1061, !prof !15

mem.cont787:                                      ; preds = %cusan_warn786, %mem.cont782
  %243 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72), align 4, !dbg !1061, !tbaa !22, !noalias !781
  %244 = fadd contract float %242, %243, !dbg !1063
  %cusan_isInvalidRight788 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1065
  %cusan_isInvalidLeft789 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1065
  %cusan_isInvalid790 = or i1 %cusan_isInvalidRight788, %cusan_isInvalidLeft789, !dbg !1065
  br i1 %cusan_isInvalid790, label %cusan_warn791, label %mem.cont792, !dbg !1065, !prof !15

mem.cont792:                                      ; preds = %cusan_warn791, %mem.cont787
  %245 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76), align 4, !dbg !1065, !tbaa !22, !noalias !781
  %246 = fadd contract float %244, %245, !dbg !1067
  %cusan_isInvalidRight793 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1069
  %cusan_isInvalidLeft794 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1069
  %cusan_isInvalid795 = or i1 %cusan_isInvalidRight793, %cusan_isInvalidLeft794, !dbg !1069
  br i1 %cusan_isInvalid795, label %cusan_warn796, label %mem.cont797, !dbg !1069, !prof !15

mem.cont797:                                      ; preds = %cusan_warn796, %mem.cont792
  %247 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80), align 4, !dbg !1069, !tbaa !22, !noalias !781
  %248 = fadd contract float %246, %247, !dbg !1071
  %cusan_isInvalidRight798 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1073
  %cusan_isInvalidLeft799 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1073
  %cusan_isInvalid800 = or i1 %cusan_isInvalidRight798, %cusan_isInvalidLeft799, !dbg !1073
  br i1 %cusan_isInvalid800, label %cusan_warn801, label %mem.cont802, !dbg !1073, !prof !15

mem.cont802:                                      ; preds = %cusan_warn801, %mem.cont797
  %249 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84), align 4, !dbg !1073, !tbaa !22, !noalias !781
  %250 = fadd contract float %248, %249, !dbg !1075
  %cusan_isInvalidRight803 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1077
  %cusan_isInvalidLeft804 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1077
  %cusan_isInvalid805 = or i1 %cusan_isInvalidRight803, %cusan_isInvalidLeft804, !dbg !1077
  br i1 %cusan_isInvalid805, label %cusan_warn806, label %mem.cont807, !dbg !1077, !prof !15

mem.cont807:                                      ; preds = %cusan_warn806, %mem.cont802
  %251 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88), align 4, !dbg !1077, !tbaa !22, !noalias !781
  %252 = fadd contract float %250, %251, !dbg !1079
  %cusan_isInvalidRight808 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1081
  %cusan_isInvalidLeft809 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1081
  %cusan_isInvalid810 = or i1 %cusan_isInvalidRight808, %cusan_isInvalidLeft809, !dbg !1081
  br i1 %cusan_isInvalid810, label %cusan_warn811, label %mem.cont812, !dbg !1081, !prof !15

mem.cont812:                                      ; preds = %cusan_warn811, %mem.cont807
  %253 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92), align 4, !dbg !1081, !tbaa !22, !noalias !781
  %254 = fadd contract float %252, %253, !dbg !1083
  %cusan_isInvalidRight813 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1085
  %cusan_isInvalidLeft814 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1085
  %cusan_isInvalid815 = or i1 %cusan_isInvalidRight813, %cusan_isInvalidLeft814, !dbg !1085
  br i1 %cusan_isInvalid815, label %cusan_warn816, label %mem.cont817, !dbg !1085, !prof !15

mem.cont817:                                      ; preds = %cusan_warn816, %mem.cont812
  %255 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96), align 4, !dbg !1085, !tbaa !22, !noalias !781
  %256 = fadd contract float %254, %255, !dbg !1087
  %cusan_isInvalidRight818 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1089
  %cusan_isInvalidLeft819 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1089
  %cusan_isInvalid820 = or i1 %cusan_isInvalidRight818, %cusan_isInvalidLeft819, !dbg !1089
  br i1 %cusan_isInvalid820, label %cusan_warn821, label %mem.cont822, !dbg !1089, !prof !15

mem.cont822:                                      ; preds = %cusan_warn821, %mem.cont817
  %257 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100), align 4, !dbg !1089, !tbaa !22, !noalias !781
  %258 = fadd contract float %256, %257, !dbg !1091
  %cusan_isInvalidRight823 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1093
  %cusan_isInvalidLeft824 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1093
  %cusan_isInvalid825 = or i1 %cusan_isInvalidRight823, %cusan_isInvalidLeft824, !dbg !1093
  br i1 %cusan_isInvalid825, label %cusan_warn826, label %mem.cont827, !dbg !1093, !prof !15

mem.cont827:                                      ; preds = %cusan_warn826, %mem.cont822
  %259 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104), align 4, !dbg !1093, !tbaa !22, !noalias !781
  %260 = fadd contract float %258, %259, !dbg !1095
  %cusan_isInvalidRight828 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1097
  %cusan_isInvalidLeft829 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1097
  %cusan_isInvalid830 = or i1 %cusan_isInvalidRight828, %cusan_isInvalidLeft829, !dbg !1097
  br i1 %cusan_isInvalid830, label %cusan_warn831, label %mem.cont832, !dbg !1097, !prof !15

mem.cont832:                                      ; preds = %cusan_warn831, %mem.cont827
  %261 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108), align 4, !dbg !1097, !tbaa !22, !noalias !781
  %262 = fadd contract float %260, %261, !dbg !1099
  %cusan_isInvalidRight833 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1101
  %cusan_isInvalidLeft834 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1101
  %cusan_isInvalid835 = or i1 %cusan_isInvalidRight833, %cusan_isInvalidLeft834, !dbg !1101
  br i1 %cusan_isInvalid835, label %cusan_warn836, label %mem.cont837, !dbg !1101, !prof !15

mem.cont837:                                      ; preds = %cusan_warn836, %mem.cont832
  %263 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112), align 4, !dbg !1101, !tbaa !22, !noalias !781
  %264 = fadd contract float %262, %263, !dbg !1103
  %cusan_isInvalidRight838 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1105
  %cusan_isInvalidLeft839 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1105
  %cusan_isInvalid840 = or i1 %cusan_isInvalidRight838, %cusan_isInvalidLeft839, !dbg !1105
  br i1 %cusan_isInvalid840, label %cusan_warn841, label %mem.cont842, !dbg !1105, !prof !15

mem.cont842:                                      ; preds = %cusan_warn841, %mem.cont837
  %265 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116), align 4, !dbg !1105, !tbaa !22, !noalias !781
  %266 = fadd contract float %264, %265, !dbg !1107
  %cusan_isInvalidRight843 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1109
  %cusan_isInvalidLeft844 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1109
  %cusan_isInvalid845 = or i1 %cusan_isInvalidRight843, %cusan_isInvalidLeft844, !dbg !1109
  br i1 %cusan_isInvalid845, label %cusan_warn846, label %mem.cont847, !dbg !1109, !prof !15

mem.cont847:                                      ; preds = %cusan_warn846, %mem.cont842
  %267 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120), align 4, !dbg !1109, !tbaa !22, !noalias !781
  %268 = fadd contract float %266, %267, !dbg !1111
  %cusan_isInvalidRight848 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1113
  %cusan_isInvalidLeft849 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1113
  %cusan_isInvalid850 = or i1 %cusan_isInvalidRight848, %cusan_isInvalidLeft849, !dbg !1113
  br i1 %cusan_isInvalid850, label %cusan_warn851, label %mem.cont852, !dbg !1113, !prof !15

mem.cont852:                                      ; preds = %cusan_warn851, %mem.cont847
  %269 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124), align 4, !dbg !1113, !tbaa !22, !noalias !781
  %270 = fadd contract float %268, %269, !dbg !1115
  %cusan_isInvalidRight853 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1117
  %cusan_isInvalidLeft854 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1117
  %cusan_isInvalid855 = or i1 %cusan_isInvalidRight853, %cusan_isInvalidLeft854, !dbg !1117
  br i1 %cusan_isInvalid855, label %cusan_warn856, label %mem.cont857, !dbg !1117, !prof !15

mem.cont857:                                      ; preds = %cusan_warn856, %mem.cont852
  %271 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128), align 4, !dbg !1117, !tbaa !22, !noalias !781
  %272 = fadd contract float %270, %271, !dbg !1119
  %cusan_isInvalidRight858 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1121
  %cusan_isInvalidLeft859 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1121
  %cusan_isInvalid860 = or i1 %cusan_isInvalidRight858, %cusan_isInvalidLeft859, !dbg !1121
  br i1 %cusan_isInvalid860, label %cusan_warn861, label %mem.cont862, !dbg !1121, !prof !15

mem.cont862:                                      ; preds = %cusan_warn861, %mem.cont857
  %273 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132), align 4, !dbg !1121, !tbaa !22, !noalias !781
  %274 = fadd contract float %272, %273, !dbg !1123
  %cusan_isInvalidRight863 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1125
  %cusan_isInvalidLeft864 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1125
  %cusan_isInvalid865 = or i1 %cusan_isInvalidRight863, %cusan_isInvalidLeft864, !dbg !1125
  br i1 %cusan_isInvalid865, label %cusan_warn866, label %mem.cont867, !dbg !1125, !prof !15

mem.cont867:                                      ; preds = %cusan_warn866, %mem.cont862
  %275 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136), align 4, !dbg !1125, !tbaa !22, !noalias !781
  %276 = fadd contract float %274, %275, !dbg !1127
  %cusan_isInvalidRight868 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1129
  %cusan_isInvalidLeft869 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1129
  %cusan_isInvalid870 = or i1 %cusan_isInvalidRight868, %cusan_isInvalidLeft869, !dbg !1129
  br i1 %cusan_isInvalid870, label %cusan_warn871, label %mem.cont872, !dbg !1129, !prof !15

mem.cont872:                                      ; preds = %cusan_warn871, %mem.cont867
  %277 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140), align 4, !dbg !1129, !tbaa !22, !noalias !781
  %278 = fadd contract float %276, %277, !dbg !1131
  %cusan_isInvalidRight873 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1133
  %cusan_isInvalidLeft874 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1133
  %cusan_isInvalid875 = or i1 %cusan_isInvalidRight873, %cusan_isInvalidLeft874, !dbg !1133
  br i1 %cusan_isInvalid875, label %cusan_warn876, label %mem.cont877, !dbg !1133, !prof !15

mem.cont877:                                      ; preds = %cusan_warn876, %mem.cont872
  %279 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144), align 4, !dbg !1133, !tbaa !22, !noalias !781
  %280 = fadd contract float %278, %279, !dbg !1135
  %cusan_isInvalidRight878 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1137
  %cusan_isInvalidLeft879 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1137
  %cusan_isInvalid880 = or i1 %cusan_isInvalidRight878, %cusan_isInvalidLeft879, !dbg !1137
  br i1 %cusan_isInvalid880, label %cusan_warn881, label %mem.cont882, !dbg !1137, !prof !15

mem.cont882:                                      ; preds = %cusan_warn881, %mem.cont877
  %281 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148), align 4, !dbg !1137, !tbaa !22, !noalias !781
  %282 = fadd contract float %280, %281, !dbg !1139
  %cusan_isInvalidRight883 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1141
  %cusan_isInvalidLeft884 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1141
  %cusan_isInvalid885 = or i1 %cusan_isInvalidRight883, %cusan_isInvalidLeft884, !dbg !1141
  br i1 %cusan_isInvalid885, label %cusan_warn886, label %mem.cont887, !dbg !1141, !prof !15

mem.cont887:                                      ; preds = %cusan_warn886, %mem.cont882
  %283 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152), align 4, !dbg !1141, !tbaa !22, !noalias !781
  %284 = fadd contract float %282, %283, !dbg !1143
  %cusan_isInvalidRight888 = icmp ugt i64 add (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156) to i64), i64 4), add (i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64), i64 164), !dbg !1145
  %cusan_isInvalidLeft889 = icmp slt i64 sub (i64 ptrtoint (ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156) to i64), i64 ptrtoint (ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr) to i64)), 0, !dbg !1145
  %cusan_isInvalid890 = or i1 %cusan_isInvalidRight888, %cusan_isInvalidLeft889, !dbg !1145
  br i1 %cusan_isInvalid890, label %cusan_warn891, label %mem.cont892, !dbg !1145, !prof !15

mem.cont892:                                      ; preds = %cusan_warn891, %mem.cont887
  %285 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156), align 4, !dbg !1145, !tbaa !22, !noalias !781
  %286 = fadd contract float %284, %285, !dbg !1147
  br label %287, !dbg !1149

287:                                              ; preds = %mem.cont892, %223
  %288 = phi float [ %286, %mem.cont892 ], [ %218, %223 ]
  br i1 %103, label %310, label %311, !dbg !1150

.preheader9:                                      ; preds = %.preheader9.preheader, %mem.cont954
  %289 = phi i32 [ %308, %mem.cont954 ], [ %31, %.preheader9.preheader ]
  %290 = phi float [ %307, %mem.cont954 ], [ 0.000000e+00, %.preheader9.preheader ]
  %291 = zext nneg i32 %289 to i64, !dbg !1151
  %292 = getelementptr inbounds nuw float, ptr %30, i64 %291, !dbg !1151
  %cusan_origPtrInt123 = ptrtoint ptr %30 to i64, !dbg !1151
  %cusan_gepPtrInt124 = ptrtoint ptr %292 to i64, !dbg !1151
  %cusan_isLocalShifted125 = lshr i64 %cusan_origPtrInt123, 48, !dbg !1151
  %cusan_isLocal126 = and i64 %cusan_isLocalShifted125, 1, !dbg !1151
  %cusan_dynOff127 = mul i64 %cusan_isLocal126, 8, !dbg !1151
  %cusan_dynOff128 = add i64 %cusan_dynOff127, 41, !dbg !1151
  %cusan_tagPart129 = lshr i64 %cusan_origPtrInt123, %cusan_dynOff128, !dbg !1151
  %cusan_tag130 = and i64 %cusan_tagPart129, 63, !dbg !1151
  %cusan_shiftBaseSize131 = add i64 %cusan_tag130, 3, !dbg !1151
  %cusan_leastBits132 = xor i64 %cusan_origPtrInt123, %cusan_gepPtrInt124, !dbg !1151
  %cusan_isInvalid133 = lshr i64 %cusan_leastBits132, %cusan_shiftBaseSize131, !dbg !1151
  %cusan_isInvalidCmp134 = icmp ugt i64 %cusan_isInvalid133, 0, !dbg !1151
  %cusan_isInvalidZExt135 = zext i1 %cusan_isInvalidCmp134 to i64, !dbg !1151
  %cusan_isInvalidShifted136 = shl i64 %cusan_isInvalidZExt135, 63, !dbg !1151
  %cusan_newGEPInt137 = or i64 %cusan_gepPtrInt124, %cusan_isInvalidShifted136, !dbg !1151
  %cusan_newGEP138 = inttoptr i64 %cusan_newGEPInt137 to ptr, !dbg !1151
  %cusan_ptrInt893 = ptrtoint ptr %292 to i64, !dbg !1151
  %cusan_isInvalidPtr894 = icmp uge i64 %cusan_ptrInt893, -9223372036854775808, !dbg !1151
  %cusan_rawPtrInt895 = and i64 %cusan_ptrInt893, -1152640029630136321, !dbg !1151
  %cusan_rawPtr896 = inttoptr i64 %cusan_rawPtrInt895 to ptr, !dbg !1151
  %cusan_isLocalShifted897 = lshr i64 %cusan_ptrInt893, 48, !dbg !1151
  %cusan_isLocal898 = and i64 %cusan_isLocalShifted897, 1, !dbg !1151
  %cusan_dynOff899 = mul i64 %cusan_isLocal898, 8, !dbg !1151
  %cusan_dynOff900 = add i64 %cusan_dynOff899, 41, !dbg !1151
  %cusan_ptrEpoch901 = lshr i64 %cusan_ptrInt893, 54, !dbg !1151
  %cusan_ptrEpochCast902 = trunc i64 %cusan_ptrEpoch901 to i8, !dbg !1151
  %cusan_isEpochInvalid903 = icmp ugt i8 %cusan_ptrEpochCast902, %cusan_epochRem, !dbg !1151
  %cusan_isLocali1904 = trunc i64 %cusan_isLocal898 to i1, !dbg !1151
  %cusan_isEpochInvalidOrPtr905 = and i1 %cusan_isEpochInvalid903, %cusan_isLocali1904, !dbg !1151
  %cusan_tagPart906 = lshr i64 %cusan_ptrInt893, %cusan_dynOff900, !dbg !1151
  %cusan_tag907 = and i64 %cusan_tagPart906, 63, !dbg !1151
  %cusan_alignMask908 = shl i64 8, %cusan_tag907, !dbg !1151
  %cusan_alignMask909 = sub i64 %cusan_alignMask908, 1, !dbg !1151
  %cusan_alignMask910 = xor i64 %cusan_alignMask909, -1, !dbg !1151
  %cusan_alignedPtrInt911 = and i64 %cusan_rawPtrInt895, %cusan_alignMask910, !dbg !1151
  %cusan_alignedPtr912 = inttoptr i64 %cusan_alignedPtrInt911 to ptr, !dbg !1151
  %cusan_exactSize913 = load i64, ptr %cusan_alignedPtr912, align 8, !dbg !1151
  %cusan_bound914 = add i64 %cusan_rawPtrInt895, 4, !dbg !1151
  %cusan_sizeBound915 = add i64 %cusan_alignedPtrInt911, %cusan_exactSize913, !dbg !1151
  %cusan_isInvalid916 = icmp ugt i64 %cusan_bound914, %cusan_sizeBound915, !dbg !1151
  %cusan_accessOff917 = sub i64 %cusan_rawPtrInt895, %cusan_alignedPtrInt911, !dbg !1151
  %cusan_isInvalidLeft918 = icmp slt i64 %cusan_accessOff917, 8, !dbg !1151
  %cusan_isInvalid919 = or i1 %cusan_isInvalid916, %cusan_isInvalidLeft918, !dbg !1151
  %cusan_isInvalidFinal920 = or i1 %cusan_isInvalid919, %cusan_isInvalidPtr894, !dbg !1151
  %cusan_isInvalidOrEpoch921 = or i1 %cusan_isInvalidFinal920, %cusan_isEpochInvalidOrPtr905, !dbg !1151
  br i1 %cusan_isInvalidOrEpoch921, label %cusan_warn922, label %mem.cont923, !dbg !1151, !prof !15

mem.cont923:                                      ; preds = %cusan_warn922, %.preheader9
  %293 = load float, ptr %cusan_rawPtr896, align 4, !dbg !1151, !tbaa !22, !alias.scope !781, !cusan_instrumented !13
  %294 = fsub contract float %293, %211, !dbg !1152
  %295 = tail call float @llvm.fma.f32(float %294, float 0x3F777313A0000000, float 5.000000e-01), !dbg !1153
  %296 = tail call float @llvm.nvvm.saturate.f(float %295) #14, !dbg !1153
  %297 = tail call float @llvm.nvvm.fma.rm.f(float %296, float 2.520000e+02, float 0x4168000020000000) #14, !dbg !1153
  %298 = fadd float %297, 0xC168000FE0000000, !dbg !1153
  %299 = fneg float %298, !dbg !1153
  %300 = tail call float @llvm.fma.f32(float %294, float 0x3FF7154760000000, float %299), !dbg !1153
  %301 = tail call float @llvm.fma.f32(float %294, float 0x3E54AE0C00000000, float %300), !dbg !1153
  %302 = bitcast float %297 to i32, !dbg !1153
  %303 = shl i32 %302, 23, !dbg !1153
  %304 = bitcast i32 %303 to float, !dbg !1153
  %305 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %301) #14, !dbg !1153
  %306 = fmul float %305, %304, !dbg !1153
  %cusan_ptrInt924 = ptrtoint ptr %cusan_newGEP138 to i64, !dbg !1155
  %cusan_isInvalidPtr925 = icmp uge i64 %cusan_ptrInt924, -9223372036854775808, !dbg !1155
  %cusan_rawPtrInt926 = and i64 %cusan_ptrInt924, -1152640029630136321, !dbg !1155
  %cusan_rawPtr927 = inttoptr i64 %cusan_rawPtrInt926 to ptr, !dbg !1155
  %cusan_isLocalShifted928 = lshr i64 %cusan_ptrInt924, 48, !dbg !1155
  %cusan_isLocal929 = and i64 %cusan_isLocalShifted928, 1, !dbg !1155
  %cusan_dynOff930 = mul i64 %cusan_isLocal929, 8, !dbg !1155
  %cusan_dynOff931 = add i64 %cusan_dynOff930, 41, !dbg !1155
  %cusan_ptrEpoch932 = lshr i64 %cusan_ptrInt924, 54, !dbg !1155
  %cusan_ptrEpochCast933 = trunc i64 %cusan_ptrEpoch932 to i8, !dbg !1155
  %cusan_isEpochInvalid934 = icmp ugt i8 %cusan_ptrEpochCast933, %cusan_epochRem, !dbg !1155
  %cusan_isLocali1935 = trunc i64 %cusan_isLocal929 to i1, !dbg !1155
  %cusan_isEpochInvalidOrPtr936 = and i1 %cusan_isEpochInvalid934, %cusan_isLocali1935, !dbg !1155
  %cusan_tagPart937 = lshr i64 %cusan_ptrInt924, %cusan_dynOff931, !dbg !1155
  %cusan_tag938 = and i64 %cusan_tagPart937, 63, !dbg !1155
  %cusan_alignMask939 = shl i64 8, %cusan_tag938, !dbg !1155
  %cusan_alignMask940 = sub i64 %cusan_alignMask939, 1, !dbg !1155
  %cusan_alignMask941 = xor i64 %cusan_alignMask940, -1, !dbg !1155
  %cusan_alignedPtrInt942 = and i64 %cusan_rawPtrInt926, %cusan_alignMask941, !dbg !1155
  %cusan_alignedPtr943 = inttoptr i64 %cusan_alignedPtrInt942 to ptr, !dbg !1155
  %cusan_exactSize944 = load i64, ptr %cusan_alignedPtr943, align 8, !dbg !1155
  %cusan_bound945 = add i64 %cusan_rawPtrInt926, 4, !dbg !1155
  %cusan_sizeBound946 = add i64 %cusan_alignedPtrInt942, %cusan_exactSize944, !dbg !1155
  %cusan_isInvalid947 = icmp ugt i64 %cusan_bound945, %cusan_sizeBound946, !dbg !1155
  %cusan_accessOff948 = sub i64 %cusan_rawPtrInt926, %cusan_alignedPtrInt942, !dbg !1155
  %cusan_isInvalidLeft949 = icmp slt i64 %cusan_accessOff948, 8, !dbg !1155
  %cusan_isInvalid950 = or i1 %cusan_isInvalid947, %cusan_isInvalidLeft949, !dbg !1155
  %cusan_isInvalidFinal951 = or i1 %cusan_isInvalid950, %cusan_isInvalidPtr925, !dbg !1155
  %cusan_isInvalidOrEpoch952 = or i1 %cusan_isInvalidFinal951, %cusan_isEpochInvalidOrPtr936, !dbg !1155
  br i1 %cusan_isInvalidOrEpoch952, label %cusan_warn953, label %mem.cont954, !dbg !1155, !prof !15

mem.cont954:                                      ; preds = %cusan_warn953, %mem.cont923
  store float %306, ptr %cusan_rawPtr927, align 4, !dbg !1155, !tbaa !22, !alias.scope !781, !cusan_instrumented !13
  %307 = fadd contract float %290, %306, !dbg !1156
  %308 = add nuw nsw i32 %289, %50, !dbg !1157
  %309 = icmp sgt i32 %308, %0, !dbg !1158
  br i1 %309, label %.loopexit10.loopexit, label %.preheader9, !dbg !988, !llvm.loop !1159

310:                                              ; preds = %287
  store float %288, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !1161, !tbaa !22, !noalias !781
  br label %311, !dbg !1162

311:                                              ; preds = %310, %287
  tail call void @llvm.nvvm.barrier0(), !dbg !1163, !noalias !781
  %312 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !1164, !tbaa !22, !noalias !781
  br i1 %32, label %.loopexit8, label %.preheader7.preheader, !dbg !1165

.preheader7.preheader:                            ; preds = %311
  br label %.preheader7, !dbg !1165

.preheader7:                                      ; preds = %.preheader7.preheader, %mem.cont1016
  %313 = phi i32 [ %318, %mem.cont1016 ], [ %31, %.preheader7.preheader ]
  %314 = zext nneg i32 %313 to i64, !dbg !1166
  %315 = getelementptr inbounds nuw float, ptr %30, i64 %314, !dbg !1166
  %cusan_origPtrInt139 = ptrtoint ptr %30 to i64, !dbg !1167
  %cusan_gepPtrInt140 = ptrtoint ptr %315 to i64, !dbg !1167
  %cusan_isLocalShifted141 = lshr i64 %cusan_origPtrInt139, 48, !dbg !1167
  %cusan_isLocal142 = and i64 %cusan_isLocalShifted141, 1, !dbg !1167
  %cusan_dynOff143 = mul i64 %cusan_isLocal142, 8, !dbg !1167
  %cusan_dynOff144 = add i64 %cusan_dynOff143, 41, !dbg !1167
  %cusan_tagPart145 = lshr i64 %cusan_origPtrInt139, %cusan_dynOff144, !dbg !1167
  %cusan_tag146 = and i64 %cusan_tagPart145, 63, !dbg !1167
  %cusan_shiftBaseSize147 = add i64 %cusan_tag146, 3, !dbg !1167
  %cusan_leastBits148 = xor i64 %cusan_origPtrInt139, %cusan_gepPtrInt140, !dbg !1167
  %cusan_isInvalid149 = lshr i64 %cusan_leastBits148, %cusan_shiftBaseSize147, !dbg !1167
  %cusan_isInvalidCmp150 = icmp ugt i64 %cusan_isInvalid149, 0, !dbg !1167
  %cusan_isInvalidZExt151 = zext i1 %cusan_isInvalidCmp150 to i64, !dbg !1167
  %cusan_isInvalidShifted152 = shl i64 %cusan_isInvalidZExt151, 63, !dbg !1167
  %cusan_newGEPInt153 = or i64 %cusan_gepPtrInt140, %cusan_isInvalidShifted152, !dbg !1167
  %cusan_newGEP154 = inttoptr i64 %cusan_newGEPInt153 to ptr, !dbg !1167
  %cusan_ptrInt955 = ptrtoint ptr %315 to i64, !dbg !1167
  %cusan_isInvalidPtr956 = icmp uge i64 %cusan_ptrInt955, -9223372036854775808, !dbg !1167
  %cusan_rawPtrInt957 = and i64 %cusan_ptrInt955, -1152640029630136321, !dbg !1167
  %cusan_rawPtr958 = inttoptr i64 %cusan_rawPtrInt957 to ptr, !dbg !1167
  %cusan_isLocalShifted959 = lshr i64 %cusan_ptrInt955, 48, !dbg !1167
  %cusan_isLocal960 = and i64 %cusan_isLocalShifted959, 1, !dbg !1167
  %cusan_dynOff961 = mul i64 %cusan_isLocal960, 8, !dbg !1167
  %cusan_dynOff962 = add i64 %cusan_dynOff961, 41, !dbg !1167
  %cusan_ptrEpoch963 = lshr i64 %cusan_ptrInt955, 54, !dbg !1167
  %cusan_ptrEpochCast964 = trunc i64 %cusan_ptrEpoch963 to i8, !dbg !1167
  %cusan_isEpochInvalid965 = icmp ugt i8 %cusan_ptrEpochCast964, %cusan_epochRem, !dbg !1167
  %cusan_isLocali1966 = trunc i64 %cusan_isLocal960 to i1, !dbg !1167
  %cusan_isEpochInvalidOrPtr967 = and i1 %cusan_isEpochInvalid965, %cusan_isLocali1966, !dbg !1167
  %cusan_tagPart968 = lshr i64 %cusan_ptrInt955, %cusan_dynOff962, !dbg !1167
  %cusan_tag969 = and i64 %cusan_tagPart968, 63, !dbg !1167
  %cusan_alignMask970 = shl i64 8, %cusan_tag969, !dbg !1167
  %cusan_alignMask971 = sub i64 %cusan_alignMask970, 1, !dbg !1167
  %cusan_alignMask972 = xor i64 %cusan_alignMask971, -1, !dbg !1167
  %cusan_alignedPtrInt973 = and i64 %cusan_rawPtrInt957, %cusan_alignMask972, !dbg !1167
  %cusan_alignedPtr974 = inttoptr i64 %cusan_alignedPtrInt973 to ptr, !dbg !1167
  %cusan_exactSize975 = load i64, ptr %cusan_alignedPtr974, align 8, !dbg !1167
  %cusan_bound976 = add i64 %cusan_rawPtrInt957, 4, !dbg !1167
  %cusan_sizeBound977 = add i64 %cusan_alignedPtrInt973, %cusan_exactSize975, !dbg !1167
  %cusan_isInvalid978 = icmp ugt i64 %cusan_bound976, %cusan_sizeBound977, !dbg !1167
  %cusan_accessOff979 = sub i64 %cusan_rawPtrInt957, %cusan_alignedPtrInt973, !dbg !1167
  %cusan_isInvalidLeft980 = icmp slt i64 %cusan_accessOff979, 8, !dbg !1167
  %cusan_isInvalid981 = or i1 %cusan_isInvalid978, %cusan_isInvalidLeft980, !dbg !1167
  %cusan_isInvalidFinal982 = or i1 %cusan_isInvalid981, %cusan_isInvalidPtr956, !dbg !1167
  %cusan_isInvalidOrEpoch983 = or i1 %cusan_isInvalidFinal982, %cusan_isEpochInvalidOrPtr967, !dbg !1167
  br i1 %cusan_isInvalidOrEpoch983, label %cusan_warn984, label %mem.cont985, !dbg !1167, !prof !15

mem.cont985:                                      ; preds = %cusan_warn984, %.preheader7
  %316 = load float, ptr %cusan_rawPtr958, align 4, !dbg !1167, !tbaa !22, !alias.scope !781, !cusan_instrumented !13
  %317 = fdiv contract float %316, %312, !dbg !1167
  %cusan_ptrInt986 = ptrtoint ptr %cusan_newGEP154 to i64, !dbg !1167
  %cusan_isInvalidPtr987 = icmp uge i64 %cusan_ptrInt986, -9223372036854775808, !dbg !1167
  %cusan_rawPtrInt988 = and i64 %cusan_ptrInt986, -1152640029630136321, !dbg !1167
  %cusan_rawPtr989 = inttoptr i64 %cusan_rawPtrInt988 to ptr, !dbg !1167
  %cusan_isLocalShifted990 = lshr i64 %cusan_ptrInt986, 48, !dbg !1167
  %cusan_isLocal991 = and i64 %cusan_isLocalShifted990, 1, !dbg !1167
  %cusan_dynOff992 = mul i64 %cusan_isLocal991, 8, !dbg !1167
  %cusan_dynOff993 = add i64 %cusan_dynOff992, 41, !dbg !1167
  %cusan_ptrEpoch994 = lshr i64 %cusan_ptrInt986, 54, !dbg !1167
  %cusan_ptrEpochCast995 = trunc i64 %cusan_ptrEpoch994 to i8, !dbg !1167
  %cusan_isEpochInvalid996 = icmp ugt i8 %cusan_ptrEpochCast995, %cusan_epochRem, !dbg !1167
  %cusan_isLocali1997 = trunc i64 %cusan_isLocal991 to i1, !dbg !1167
  %cusan_isEpochInvalidOrPtr998 = and i1 %cusan_isEpochInvalid996, %cusan_isLocali1997, !dbg !1167
  %cusan_tagPart999 = lshr i64 %cusan_ptrInt986, %cusan_dynOff993, !dbg !1167
  %cusan_tag1000 = and i64 %cusan_tagPart999, 63, !dbg !1167
  %cusan_alignMask1001 = shl i64 8, %cusan_tag1000, !dbg !1167
  %cusan_alignMask1002 = sub i64 %cusan_alignMask1001, 1, !dbg !1167
  %cusan_alignMask1003 = xor i64 %cusan_alignMask1002, -1, !dbg !1167
  %cusan_alignedPtrInt1004 = and i64 %cusan_rawPtrInt988, %cusan_alignMask1003, !dbg !1167
  %cusan_alignedPtr1005 = inttoptr i64 %cusan_alignedPtrInt1004 to ptr, !dbg !1167
  %cusan_exactSize1006 = load i64, ptr %cusan_alignedPtr1005, align 8, !dbg !1167
  %cusan_bound1007 = add i64 %cusan_rawPtrInt988, 4, !dbg !1167
  %cusan_sizeBound1008 = add i64 %cusan_alignedPtrInt1004, %cusan_exactSize1006, !dbg !1167
  %cusan_isInvalid1009 = icmp ugt i64 %cusan_bound1007, %cusan_sizeBound1008, !dbg !1167
  %cusan_accessOff1010 = sub i64 %cusan_rawPtrInt988, %cusan_alignedPtrInt1004, !dbg !1167
  %cusan_isInvalidLeft1011 = icmp slt i64 %cusan_accessOff1010, 8, !dbg !1167
  %cusan_isInvalid1012 = or i1 %cusan_isInvalid1009, %cusan_isInvalidLeft1011, !dbg !1167
  %cusan_isInvalidFinal1013 = or i1 %cusan_isInvalid1012, %cusan_isInvalidPtr987, !dbg !1167
  %cusan_isInvalidOrEpoch1014 = or i1 %cusan_isInvalidFinal1013, %cusan_isEpochInvalidOrPtr998, !dbg !1167
  br i1 %cusan_isInvalidOrEpoch1014, label %cusan_warn1015, label %mem.cont1016, !dbg !1167, !prof !15

mem.cont1016:                                     ; preds = %cusan_warn1015, %mem.cont985
  store float %317, ptr %cusan_rawPtr989, align 4, !dbg !1167, !tbaa !22, !alias.scope !781, !cusan_instrumented !13
  %318 = add nuw nsw i32 %313, %50, !dbg !1168
  %319 = icmp sgt i32 %318, %0, !dbg !1169
  br i1 %319, label %.loopexit8.loopexit, label %.preheader7, !dbg !1165, !llvm.loop !1170

.loopexit8.loopexit:                              ; preds = %mem.cont1016
  br label %.loopexit8, !dbg !1172

.loopexit8:                                       ; preds = %.loopexit8.loopexit, %311
  tail call void @llvm.nvvm.barrier0(), !dbg !1172
  %320 = getelementptr inbounds float, ptr %4, i64 %26, !dbg !1173
  %cusan_origPtrInt155 = ptrtoint ptr %4 to i64, !dbg !1174
  %cusan_gepPtrInt156 = ptrtoint ptr %320 to i64, !dbg !1174
  %cusan_isLocalShifted157 = lshr i64 %cusan_origPtrInt155, 48, !dbg !1174
  %cusan_isLocal158 = and i64 %cusan_isLocalShifted157, 1, !dbg !1174
  %cusan_dynOff159 = mul i64 %cusan_isLocal158, 8, !dbg !1174
  %cusan_dynOff160 = add i64 %cusan_dynOff159, 41, !dbg !1174
  %cusan_tagPart161 = lshr i64 %cusan_origPtrInt155, %cusan_dynOff160, !dbg !1174
  %cusan_tag162 = and i64 %cusan_tagPart161, 63, !dbg !1174
  %cusan_shiftBaseSize163 = add i64 %cusan_tag162, 3, !dbg !1174
  %cusan_leastBits164 = xor i64 %cusan_origPtrInt155, %cusan_gepPtrInt156, !dbg !1174
  %cusan_isInvalid165 = lshr i64 %cusan_leastBits164, %cusan_shiftBaseSize163, !dbg !1174
  %cusan_isInvalidCmp166 = icmp ugt i64 %cusan_isInvalid165, 0, !dbg !1174
  %cusan_isInvalidZExt167 = zext i1 %cusan_isInvalidCmp166 to i64, !dbg !1174
  %cusan_isInvalidShifted168 = shl i64 %cusan_isInvalidZExt167, 63, !dbg !1174
  %cusan_newGEPInt169 = or i64 %cusan_gepPtrInt156, %cusan_isInvalidShifted168, !dbg !1174
  %cusan_newGEP170 = inttoptr i64 %cusan_newGEPInt169 to ptr, !dbg !1174
  %321 = icmp slt i32 %31, %9, !dbg !1174
  br i1 %321, label %322, label %.loopexit6, !dbg !1175

322:                                              ; preds = %.loopexit8
  %323 = icmp slt i32 %0, 0
  %324 = sext i32 %10 to i64
  %325 = getelementptr inbounds float, ptr %6, i64 %324
  %cusan_origPtrInt171 = ptrtoint ptr %6 to i64, !dbg !1175
  %cusan_gepPtrInt172 = ptrtoint ptr %325 to i64, !dbg !1175
  %cusan_isLocalShifted173 = lshr i64 %cusan_origPtrInt171, 48, !dbg !1175
  %cusan_isLocal174 = and i64 %cusan_isLocalShifted173, 1, !dbg !1175
  %cusan_dynOff175 = mul i64 %cusan_isLocal174, 8, !dbg !1175
  %cusan_dynOff176 = add i64 %cusan_dynOff175, 41, !dbg !1175
  %cusan_tagPart177 = lshr i64 %cusan_origPtrInt171, %cusan_dynOff176, !dbg !1175
  %cusan_tag178 = and i64 %cusan_tagPart177, 63, !dbg !1175
  %cusan_shiftBaseSize179 = add i64 %cusan_tag178, 3, !dbg !1175
  %cusan_leastBits180 = xor i64 %cusan_origPtrInt171, %cusan_gepPtrInt172, !dbg !1175
  %cusan_isInvalid181 = lshr i64 %cusan_leastBits180, %cusan_shiftBaseSize179, !dbg !1175
  %cusan_isInvalidCmp182 = icmp ugt i64 %cusan_isInvalid181, 0, !dbg !1175
  %cusan_isInvalidZExt183 = zext i1 %cusan_isInvalidCmp182 to i64, !dbg !1175
  %cusan_isInvalidShifted184 = shl i64 %cusan_isInvalidZExt183, 63, !dbg !1175
  %cusan_newGEPInt185 = or i64 %cusan_gepPtrInt172, %cusan_isInvalidShifted184, !dbg !1175
  %cusan_newGEP186 = inttoptr i64 %cusan_newGEPInt185 to ptr, !dbg !1175
  %326 = add i32 %0, 1, !dbg !1175
  %327 = icmp eq i32 %0, 0
  %328 = and i32 %326, -2
  %329 = and i32 %0, 1
  %330 = icmp eq i32 %329, 0
  %331 = add i32 %0, -1, !dbg !1175
  %332 = and i32 %331, -2, !dbg !1175
  %333 = add i32 %332, 2, !dbg !1175
  br label %397, !dbg !1175

334:                                              ; preds = %mem.cont1109, %35
  %335 = phi i32 [ %31, %35 ], [ %360, %mem.cont1109 ]
  %336 = mul nsw i32 %335, %7, !dbg !1176
  %337 = sext i32 %336 to i64, !dbg !1177
  %338 = getelementptr float, ptr %cusan_newGEP90, i64 %337, !dbg !1178
  %cusan_origPtrInt187 = ptrtoint ptr %cusan_newGEP90 to i64, !dbg !1179
  %cusan_gepPtrInt188 = ptrtoint ptr %338 to i64, !dbg !1179
  %cusan_isLocalShifted189 = lshr i64 %cusan_origPtrInt187, 48, !dbg !1179
  %cusan_isLocal190 = and i64 %cusan_isLocalShifted189, 1, !dbg !1179
  %cusan_dynOff191 = mul i64 %cusan_isLocal190, 8, !dbg !1179
  %cusan_dynOff192 = add i64 %cusan_dynOff191, 41, !dbg !1179
  %cusan_tagPart193 = lshr i64 %cusan_origPtrInt187, %cusan_dynOff192, !dbg !1179
  %cusan_tag194 = and i64 %cusan_tagPart193, 63, !dbg !1179
  %cusan_shiftBaseSize195 = add i64 %cusan_tag194, 3, !dbg !1179
  %cusan_leastBits196 = xor i64 %cusan_origPtrInt187, %cusan_gepPtrInt188, !dbg !1179
  %cusan_isInvalid197 = lshr i64 %cusan_leastBits196, %cusan_shiftBaseSize195, !dbg !1179
  %cusan_isInvalidCmp198 = icmp ugt i64 %cusan_isInvalid197, 0, !dbg !1179
  %cusan_isInvalidZExt199 = zext i1 %cusan_isInvalidCmp198 to i64, !dbg !1179
  %cusan_isInvalidShifted200 = shl i64 %cusan_isInvalidZExt199, 63, !dbg !1179
  %cusan_newGEPInt201 = or i64 %cusan_gepPtrInt188, %cusan_isInvalidShifted200, !dbg !1179
  %cusan_newGEP202 = inttoptr i64 %cusan_newGEPInt201 to ptr, !dbg !1179
  br i1 %42, label %339, label %.loopexit14, !dbg !1179

339:                                              ; preds = %334
  br i1 %47, label %.loopexit16, label %.preheader15.preheader, !dbg !1179

.preheader15.preheader:                           ; preds = %339
  br label %.preheader15, !dbg !1179

.loopexit16.loopexit:                             ; preds = %mem.cont1357
  br label %.loopexit16, !dbg !1179

.loopexit16:                                      ; preds = %.loopexit16.loopexit, %339
  %340 = phi float [ poison, %339 ], [ %394, %.loopexit16.loopexit ]
  %341 = phi float [ 0.000000e+00, %339 ], [ %394, %.loopexit16.loopexit ]
  %342 = phi i32 [ 0, %339 ], [ %48, %.loopexit16.loopexit ]
  br i1 %49, label %.loopexit14, label %.preheader13.preheader, !dbg !1179

.preheader13.preheader:                           ; preds = %.loopexit16
  br label %.preheader13, !dbg !1179

.preheader13:                                     ; preds = %.preheader13.preheader, %mem.cont1078
  %343 = phi float [ %352, %mem.cont1078 ], [ %341, %.preheader13.preheader ]
  %344 = phi i32 [ %353, %mem.cont1078 ], [ %342, %.preheader13.preheader ]
  %345 = phi i32 [ %354, %mem.cont1078 ], [ 0, %.preheader13.preheader ]
  %346 = zext nneg i32 %344 to i64, !dbg !1180
  %347 = getelementptr inbounds nuw float, ptr %27, i64 %346, !dbg !1180
  %cusan_origPtrInt203 = ptrtoint ptr %27 to i64, !dbg !1180
  %cusan_gepPtrInt204 = ptrtoint ptr %347 to i64, !dbg !1180
  %cusan_isLocalShifted205 = lshr i64 %cusan_origPtrInt203, 48, !dbg !1180
  %cusan_isLocal206 = and i64 %cusan_isLocalShifted205, 1, !dbg !1180
  %cusan_dynOff207 = mul i64 %cusan_isLocal206, 8, !dbg !1180
  %cusan_dynOff208 = add i64 %cusan_dynOff207, 41, !dbg !1180
  %cusan_tagPart209 = lshr i64 %cusan_origPtrInt203, %cusan_dynOff208, !dbg !1180
  %cusan_tag210 = and i64 %cusan_tagPart209, 63, !dbg !1180
  %cusan_shiftBaseSize211 = add i64 %cusan_tag210, 3, !dbg !1180
  %cusan_leastBits212 = xor i64 %cusan_origPtrInt203, %cusan_gepPtrInt204, !dbg !1180
  %cusan_isInvalid213 = lshr i64 %cusan_leastBits212, %cusan_shiftBaseSize211, !dbg !1180
  %cusan_isInvalidCmp214 = icmp ugt i64 %cusan_isInvalid213, 0, !dbg !1180
  %cusan_isInvalidZExt215 = zext i1 %cusan_isInvalidCmp214 to i64, !dbg !1180
  %cusan_isInvalidShifted216 = shl i64 %cusan_isInvalidZExt215, 63, !dbg !1180
  %cusan_newGEPInt217 = or i64 %cusan_gepPtrInt204, %cusan_isInvalidShifted216, !dbg !1180
  %cusan_newGEP218 = inttoptr i64 %cusan_newGEPInt217 to ptr, !dbg !1180
  %cusan_ptrInt1017 = ptrtoint ptr %cusan_newGEP218 to i64, !dbg !1180
  %cusan_isInvalidPtr1018 = icmp uge i64 %cusan_ptrInt1017, -9223372036854775808, !dbg !1180
  %cusan_rawPtrInt1019 = and i64 %cusan_ptrInt1017, -1152640029630136321, !dbg !1180
  %cusan_rawPtr1020 = inttoptr i64 %cusan_rawPtrInt1019 to ptr, !dbg !1180
  %cusan_isLocalShifted1021 = lshr i64 %cusan_ptrInt1017, 48, !dbg !1180
  %cusan_isLocal1022 = and i64 %cusan_isLocalShifted1021, 1, !dbg !1180
  %cusan_dynOff1023 = mul i64 %cusan_isLocal1022, 8, !dbg !1180
  %cusan_dynOff1024 = add i64 %cusan_dynOff1023, 41, !dbg !1180
  %cusan_ptrEpoch1025 = lshr i64 %cusan_ptrInt1017, 54, !dbg !1180
  %cusan_ptrEpochCast1026 = trunc i64 %cusan_ptrEpoch1025 to i8, !dbg !1180
  %cusan_isEpochInvalid1027 = icmp ugt i8 %cusan_ptrEpochCast1026, %cusan_epochRem, !dbg !1180
  %cusan_isLocali11028 = trunc i64 %cusan_isLocal1022 to i1, !dbg !1180
  %cusan_isEpochInvalidOrPtr1029 = and i1 %cusan_isEpochInvalid1027, %cusan_isLocali11028, !dbg !1180
  %cusan_tagPart1030 = lshr i64 %cusan_ptrInt1017, %cusan_dynOff1024, !dbg !1180
  %cusan_tag1031 = and i64 %cusan_tagPart1030, 63, !dbg !1180
  %cusan_alignMask1032 = shl i64 8, %cusan_tag1031, !dbg !1180
  %cusan_alignMask1033 = sub i64 %cusan_alignMask1032, 1, !dbg !1180
  %cusan_alignMask1034 = xor i64 %cusan_alignMask1033, -1, !dbg !1180
  %cusan_alignedPtrInt1035 = and i64 %cusan_rawPtrInt1019, %cusan_alignMask1034, !dbg !1180
  %cusan_alignedPtr1036 = inttoptr i64 %cusan_alignedPtrInt1035 to ptr, !dbg !1180
  %cusan_exactSize1037 = load i64, ptr %cusan_alignedPtr1036, align 8, !dbg !1180
  %cusan_bound1038 = add i64 %cusan_rawPtrInt1019, 4, !dbg !1180
  %cusan_sizeBound1039 = add i64 %cusan_alignedPtrInt1035, %cusan_exactSize1037, !dbg !1180
  %cusan_isInvalid1040 = icmp ugt i64 %cusan_bound1038, %cusan_sizeBound1039, !dbg !1180
  %cusan_accessOff1041 = sub i64 %cusan_rawPtrInt1019, %cusan_alignedPtrInt1035, !dbg !1180
  %cusan_isInvalidLeft1042 = icmp slt i64 %cusan_accessOff1041, 8, !dbg !1180
  %cusan_isInvalid1043 = or i1 %cusan_isInvalid1040, %cusan_isInvalidLeft1042, !dbg !1180
  %cusan_isInvalidFinal1044 = or i1 %cusan_isInvalid1043, %cusan_isInvalidPtr1018, !dbg !1180
  %cusan_isInvalidOrEpoch1045 = or i1 %cusan_isInvalidFinal1044, %cusan_isEpochInvalidOrPtr1029, !dbg !1180
  br i1 %cusan_isInvalidOrEpoch1045, label %cusan_warn1046, label %mem.cont1047, !dbg !1180, !prof !15

mem.cont1047:                                     ; preds = %cusan_warn1046, %.preheader13
  %348 = load float, ptr %cusan_rawPtr1020, align 4, !dbg !1180, !tbaa !22, !cusan_instrumented !13
  %349 = getelementptr inbounds nuw float, ptr %338, i64 %346, !dbg !1181
  %cusan_origPtrInt219 = ptrtoint ptr %338 to i64, !dbg !1181
  %cusan_gepPtrInt220 = ptrtoint ptr %349 to i64, !dbg !1181
  %cusan_isLocalShifted221 = lshr i64 %cusan_origPtrInt219, 48, !dbg !1181
  %cusan_isLocal222 = and i64 %cusan_isLocalShifted221, 1, !dbg !1181
  %cusan_dynOff223 = mul i64 %cusan_isLocal222, 8, !dbg !1181
  %cusan_dynOff224 = add i64 %cusan_dynOff223, 41, !dbg !1181
  %cusan_tagPart225 = lshr i64 %cusan_origPtrInt219, %cusan_dynOff224, !dbg !1181
  %cusan_tag226 = and i64 %cusan_tagPart225, 63, !dbg !1181
  %cusan_shiftBaseSize227 = add i64 %cusan_tag226, 3, !dbg !1181
  %cusan_leastBits228 = xor i64 %cusan_origPtrInt219, %cusan_gepPtrInt220, !dbg !1181
  %cusan_isInvalid229 = lshr i64 %cusan_leastBits228, %cusan_shiftBaseSize227, !dbg !1181
  %cusan_isInvalidCmp230 = icmp ugt i64 %cusan_isInvalid229, 0, !dbg !1181
  %cusan_isInvalidZExt231 = zext i1 %cusan_isInvalidCmp230 to i64, !dbg !1181
  %cusan_isInvalidShifted232 = shl i64 %cusan_isInvalidZExt231, 63, !dbg !1181
  %cusan_newGEPInt233 = or i64 %cusan_gepPtrInt220, %cusan_isInvalidShifted232, !dbg !1181
  %cusan_newGEP234 = inttoptr i64 %cusan_newGEPInt233 to ptr, !dbg !1181
  %cusan_ptrInt1048 = ptrtoint ptr %cusan_newGEP234 to i64, !dbg !1181
  %cusan_isInvalidPtr1049 = icmp uge i64 %cusan_ptrInt1048, -9223372036854775808, !dbg !1181
  %cusan_rawPtrInt1050 = and i64 %cusan_ptrInt1048, -1152640029630136321, !dbg !1181
  %cusan_rawPtr1051 = inttoptr i64 %cusan_rawPtrInt1050 to ptr, !dbg !1181
  %cusan_isLocalShifted1052 = lshr i64 %cusan_ptrInt1048, 48, !dbg !1181
  %cusan_isLocal1053 = and i64 %cusan_isLocalShifted1052, 1, !dbg !1181
  %cusan_dynOff1054 = mul i64 %cusan_isLocal1053, 8, !dbg !1181
  %cusan_dynOff1055 = add i64 %cusan_dynOff1054, 41, !dbg !1181
  %cusan_ptrEpoch1056 = lshr i64 %cusan_ptrInt1048, 54, !dbg !1181
  %cusan_ptrEpochCast1057 = trunc i64 %cusan_ptrEpoch1056 to i8, !dbg !1181
  %cusan_isEpochInvalid1058 = icmp ugt i8 %cusan_ptrEpochCast1057, %cusan_epochRem, !dbg !1181
  %cusan_isLocali11059 = trunc i64 %cusan_isLocal1053 to i1, !dbg !1181
  %cusan_isEpochInvalidOrPtr1060 = and i1 %cusan_isEpochInvalid1058, %cusan_isLocali11059, !dbg !1181
  %cusan_tagPart1061 = lshr i64 %cusan_ptrInt1048, %cusan_dynOff1055, !dbg !1181
  %cusan_tag1062 = and i64 %cusan_tagPart1061, 63, !dbg !1181
  %cusan_alignMask1063 = shl i64 8, %cusan_tag1062, !dbg !1181
  %cusan_alignMask1064 = sub i64 %cusan_alignMask1063, 1, !dbg !1181
  %cusan_alignMask1065 = xor i64 %cusan_alignMask1064, -1, !dbg !1181
  %cusan_alignedPtrInt1066 = and i64 %cusan_rawPtrInt1050, %cusan_alignMask1065, !dbg !1181
  %cusan_alignedPtr1067 = inttoptr i64 %cusan_alignedPtrInt1066 to ptr, !dbg !1181
  %cusan_exactSize1068 = load i64, ptr %cusan_alignedPtr1067, align 8, !dbg !1181
  %cusan_bound1069 = add i64 %cusan_rawPtrInt1050, 4, !dbg !1181
  %cusan_sizeBound1070 = add i64 %cusan_alignedPtrInt1066, %cusan_exactSize1068, !dbg !1181
  %cusan_isInvalid1071 = icmp ugt i64 %cusan_bound1069, %cusan_sizeBound1070, !dbg !1181
  %cusan_accessOff1072 = sub i64 %cusan_rawPtrInt1050, %cusan_alignedPtrInt1066, !dbg !1181
  %cusan_isInvalidLeft1073 = icmp slt i64 %cusan_accessOff1072, 8, !dbg !1181
  %cusan_isInvalid1074 = or i1 %cusan_isInvalid1071, %cusan_isInvalidLeft1073, !dbg !1181
  %cusan_isInvalidFinal1075 = or i1 %cusan_isInvalid1074, %cusan_isInvalidPtr1049, !dbg !1181
  %cusan_isInvalidOrEpoch1076 = or i1 %cusan_isInvalidFinal1075, %cusan_isEpochInvalidOrPtr1060, !dbg !1181
  br i1 %cusan_isInvalidOrEpoch1076, label %cusan_warn1077, label %mem.cont1078, !dbg !1181, !prof !15

mem.cont1078:                                     ; preds = %cusan_warn1077, %mem.cont1047
  %350 = load float, ptr %cusan_rawPtr1051, align 4, !dbg !1181, !tbaa !22, !cusan_instrumented !13
  %351 = fmul contract float %348, %350, !dbg !1182
  %352 = fadd contract float %343, %351, !dbg !1183
  %353 = add nuw nsw i32 %344, 1, !dbg !1184
  %354 = add nuw nsw i32 %345, 1, !dbg !1179
  %355 = icmp eq i32 %354, %46, !dbg !1179
  br i1 %355, label %.loopexit14.loopexit, label %.preheader13, !dbg !1179, !llvm.loop !1185

.loopexit14.loopexit:                             ; preds = %mem.cont1078
  br label %.loopexit14, !dbg !1187

.loopexit14:                                      ; preds = %.loopexit14.loopexit, %.loopexit16, %334
  %356 = phi float [ 0.000000e+00, %334 ], [ %340, %.loopexit16 ], [ %352, %.loopexit14.loopexit ], !dbg !1188
  %357 = fdiv contract float %356, %44, !dbg !1187
  %358 = sext i32 %335 to i64, !dbg !1189
  %359 = getelementptr inbounds float, ptr %30, i64 %358, !dbg !1189
  %cusan_origPtrInt235 = ptrtoint ptr %30 to i64, !dbg !1190
  %cusan_gepPtrInt236 = ptrtoint ptr %359 to i64, !dbg !1190
  %cusan_isLocalShifted237 = lshr i64 %cusan_origPtrInt235, 48, !dbg !1190
  %cusan_isLocal238 = and i64 %cusan_isLocalShifted237, 1, !dbg !1190
  %cusan_dynOff239 = mul i64 %cusan_isLocal238, 8, !dbg !1190
  %cusan_dynOff240 = add i64 %cusan_dynOff239, 41, !dbg !1190
  %cusan_tagPart241 = lshr i64 %cusan_origPtrInt235, %cusan_dynOff240, !dbg !1190
  %cusan_tag242 = and i64 %cusan_tagPart241, 63, !dbg !1190
  %cusan_shiftBaseSize243 = add i64 %cusan_tag242, 3, !dbg !1190
  %cusan_leastBits244 = xor i64 %cusan_origPtrInt235, %cusan_gepPtrInt236, !dbg !1190
  %cusan_isInvalid245 = lshr i64 %cusan_leastBits244, %cusan_shiftBaseSize243, !dbg !1190
  %cusan_isInvalidCmp246 = icmp ugt i64 %cusan_isInvalid245, 0, !dbg !1190
  %cusan_isInvalidZExt247 = zext i1 %cusan_isInvalidCmp246 to i64, !dbg !1190
  %cusan_isInvalidShifted248 = shl i64 %cusan_isInvalidZExt247, 63, !dbg !1190
  %cusan_newGEPInt249 = or i64 %cusan_gepPtrInt236, %cusan_isInvalidShifted248, !dbg !1190
  %cusan_newGEP250 = inttoptr i64 %cusan_newGEPInt249 to ptr, !dbg !1190
  %cusan_ptrInt1079 = ptrtoint ptr %cusan_newGEP250 to i64, !dbg !1190
  %cusan_isInvalidPtr1080 = icmp uge i64 %cusan_ptrInt1079, -9223372036854775808, !dbg !1190
  %cusan_rawPtrInt1081 = and i64 %cusan_ptrInt1079, -1152640029630136321, !dbg !1190
  %cusan_rawPtr1082 = inttoptr i64 %cusan_rawPtrInt1081 to ptr, !dbg !1190
  %cusan_isLocalShifted1083 = lshr i64 %cusan_ptrInt1079, 48, !dbg !1190
  %cusan_isLocal1084 = and i64 %cusan_isLocalShifted1083, 1, !dbg !1190
  %cusan_dynOff1085 = mul i64 %cusan_isLocal1084, 8, !dbg !1190
  %cusan_dynOff1086 = add i64 %cusan_dynOff1085, 41, !dbg !1190
  %cusan_ptrEpoch1087 = lshr i64 %cusan_ptrInt1079, 54, !dbg !1190
  %cusan_ptrEpochCast1088 = trunc i64 %cusan_ptrEpoch1087 to i8, !dbg !1190
  %cusan_isEpochInvalid1089 = icmp ugt i8 %cusan_ptrEpochCast1088, %cusan_epochRem, !dbg !1190
  %cusan_isLocali11090 = trunc i64 %cusan_isLocal1084 to i1, !dbg !1190
  %cusan_isEpochInvalidOrPtr1091 = and i1 %cusan_isEpochInvalid1089, %cusan_isLocali11090, !dbg !1190
  %cusan_tagPart1092 = lshr i64 %cusan_ptrInt1079, %cusan_dynOff1086, !dbg !1190
  %cusan_tag1093 = and i64 %cusan_tagPart1092, 63, !dbg !1190
  %cusan_alignMask1094 = shl i64 8, %cusan_tag1093, !dbg !1190
  %cusan_alignMask1095 = sub i64 %cusan_alignMask1094, 1, !dbg !1190
  %cusan_alignMask1096 = xor i64 %cusan_alignMask1095, -1, !dbg !1190
  %cusan_alignedPtrInt1097 = and i64 %cusan_rawPtrInt1081, %cusan_alignMask1096, !dbg !1190
  %cusan_alignedPtr1098 = inttoptr i64 %cusan_alignedPtrInt1097 to ptr, !dbg !1190
  %cusan_exactSize1099 = load i64, ptr %cusan_alignedPtr1098, align 8, !dbg !1190
  %cusan_bound1100 = add i64 %cusan_rawPtrInt1081, 4, !dbg !1190
  %cusan_sizeBound1101 = add i64 %cusan_alignedPtrInt1097, %cusan_exactSize1099, !dbg !1190
  %cusan_isInvalid1102 = icmp ugt i64 %cusan_bound1100, %cusan_sizeBound1101, !dbg !1190
  %cusan_accessOff1103 = sub i64 %cusan_rawPtrInt1081, %cusan_alignedPtrInt1097, !dbg !1190
  %cusan_isInvalidLeft1104 = icmp slt i64 %cusan_accessOff1103, 8, !dbg !1190
  %cusan_isInvalid1105 = or i1 %cusan_isInvalid1102, %cusan_isInvalidLeft1104, !dbg !1190
  %cusan_isInvalidFinal1106 = or i1 %cusan_isInvalid1105, %cusan_isInvalidPtr1080, !dbg !1190
  %cusan_isInvalidOrEpoch1107 = or i1 %cusan_isInvalidFinal1106, %cusan_isEpochInvalidOrPtr1091, !dbg !1190
  br i1 %cusan_isInvalidOrEpoch1107, label %cusan_warn1108, label %mem.cont1109, !dbg !1190, !prof !15

mem.cont1109:                                     ; preds = %cusan_warn1108, %.loopexit14
  store float %357, ptr %cusan_rawPtr1082, align 4, !dbg !1190, !tbaa !22, !cusan_instrumented !13
  %360 = add i32 %335, %45, !dbg !1191
  %361 = icmp sgt i32 %360, %0, !dbg !775
  br i1 %361, label %.loopexit17.loopexit, label %334, !dbg !776, !llvm.loop !1192

.preheader15:                                     ; preds = %.preheader15.preheader, %mem.cont1357
  %362 = phi float [ %394, %mem.cont1357 ], [ 0.000000e+00, %.preheader15.preheader ]
  %363 = phi i32 [ %395, %mem.cont1357 ], [ 0, %.preheader15.preheader ]
  %364 = zext nneg i32 %363 to i64, !dbg !1180
  %365 = getelementptr inbounds nuw float, ptr %27, i64 %364, !dbg !1180
  %cusan_origPtrInt251 = ptrtoint ptr %27 to i64, !dbg !1180
  %cusan_gepPtrInt252 = ptrtoint ptr %365 to i64, !dbg !1180
  %cusan_isLocalShifted253 = lshr i64 %cusan_origPtrInt251, 48, !dbg !1180
  %cusan_isLocal254 = and i64 %cusan_isLocalShifted253, 1, !dbg !1180
  %cusan_dynOff255 = mul i64 %cusan_isLocal254, 8, !dbg !1180
  %cusan_dynOff256 = add i64 %cusan_dynOff255, 41, !dbg !1180
  %cusan_tagPart257 = lshr i64 %cusan_origPtrInt251, %cusan_dynOff256, !dbg !1180
  %cusan_tag258 = and i64 %cusan_tagPart257, 63, !dbg !1180
  %cusan_shiftBaseSize259 = add i64 %cusan_tag258, 3, !dbg !1180
  %cusan_leastBits260 = xor i64 %cusan_origPtrInt251, %cusan_gepPtrInt252, !dbg !1180
  %cusan_isInvalid261 = lshr i64 %cusan_leastBits260, %cusan_shiftBaseSize259, !dbg !1180
  %cusan_isInvalidCmp262 = icmp ugt i64 %cusan_isInvalid261, 0, !dbg !1180
  %cusan_isInvalidZExt263 = zext i1 %cusan_isInvalidCmp262 to i64, !dbg !1180
  %cusan_isInvalidShifted264 = shl i64 %cusan_isInvalidZExt263, 63, !dbg !1180
  %cusan_newGEPInt265 = or i64 %cusan_gepPtrInt252, %cusan_isInvalidShifted264, !dbg !1180
  %cusan_newGEP266 = inttoptr i64 %cusan_newGEPInt265 to ptr, !dbg !1180
  %cusan_ptrInt1110 = ptrtoint ptr %cusan_newGEP266 to i64, !dbg !1180
  %cusan_isInvalidPtr1111 = icmp uge i64 %cusan_ptrInt1110, -9223372036854775808, !dbg !1180
  %cusan_rawPtrInt1112 = and i64 %cusan_ptrInt1110, -1152640029630136321, !dbg !1180
  %cusan_rawPtr1113 = inttoptr i64 %cusan_rawPtrInt1112 to ptr, !dbg !1180
  %cusan_isLocalShifted1114 = lshr i64 %cusan_ptrInt1110, 48, !dbg !1180
  %cusan_isLocal1115 = and i64 %cusan_isLocalShifted1114, 1, !dbg !1180
  %cusan_dynOff1116 = mul i64 %cusan_isLocal1115, 8, !dbg !1180
  %cusan_dynOff1117 = add i64 %cusan_dynOff1116, 41, !dbg !1180
  %cusan_ptrEpoch1118 = lshr i64 %cusan_ptrInt1110, 54, !dbg !1180
  %cusan_ptrEpochCast1119 = trunc i64 %cusan_ptrEpoch1118 to i8, !dbg !1180
  %cusan_isEpochInvalid1120 = icmp ugt i8 %cusan_ptrEpochCast1119, %cusan_epochRem, !dbg !1180
  %cusan_isLocali11121 = trunc i64 %cusan_isLocal1115 to i1, !dbg !1180
  %cusan_isEpochInvalidOrPtr1122 = and i1 %cusan_isEpochInvalid1120, %cusan_isLocali11121, !dbg !1180
  %cusan_tagPart1123 = lshr i64 %cusan_ptrInt1110, %cusan_dynOff1117, !dbg !1180
  %cusan_tag1124 = and i64 %cusan_tagPart1123, 63, !dbg !1180
  %cusan_alignMask1125 = shl i64 8, %cusan_tag1124, !dbg !1180
  %cusan_alignMask1126 = sub i64 %cusan_alignMask1125, 1, !dbg !1180
  %cusan_alignMask1127 = xor i64 %cusan_alignMask1126, -1, !dbg !1180
  %cusan_alignedPtrInt1128 = and i64 %cusan_rawPtrInt1112, %cusan_alignMask1127, !dbg !1180
  %cusan_alignedPtr1129 = inttoptr i64 %cusan_alignedPtrInt1128 to ptr, !dbg !1180
  %cusan_exactSize1130 = load i64, ptr %cusan_alignedPtr1129, align 8, !dbg !1180
  %cusan_bound1131 = add i64 %cusan_rawPtrInt1112, 4, !dbg !1180
  %cusan_sizeBound1132 = add i64 %cusan_alignedPtrInt1128, %cusan_exactSize1130, !dbg !1180
  %cusan_isInvalid1133 = icmp ugt i64 %cusan_bound1131, %cusan_sizeBound1132, !dbg !1180
  %cusan_accessOff1134 = sub i64 %cusan_rawPtrInt1112, %cusan_alignedPtrInt1128, !dbg !1180
  %cusan_isInvalidLeft1135 = icmp slt i64 %cusan_accessOff1134, 8, !dbg !1180
  %cusan_isInvalid1136 = or i1 %cusan_isInvalid1133, %cusan_isInvalidLeft1135, !dbg !1180
  %cusan_isInvalidFinal1137 = or i1 %cusan_isInvalid1136, %cusan_isInvalidPtr1111, !dbg !1180
  %cusan_isInvalidOrEpoch1138 = or i1 %cusan_isInvalidFinal1137, %cusan_isEpochInvalidOrPtr1122, !dbg !1180
  br i1 %cusan_isInvalidOrEpoch1138, label %cusan_warn1139, label %mem.cont1140, !dbg !1180, !prof !15

mem.cont1140:                                     ; preds = %cusan_warn1139, %.preheader15
  %366 = load float, ptr %cusan_rawPtr1113, align 4, !dbg !1180, !tbaa !22, !cusan_instrumented !13
  %367 = getelementptr inbounds nuw float, ptr %338, i64 %364, !dbg !1181
  %cusan_origPtrInt267 = ptrtoint ptr %338 to i64, !dbg !1181
  %cusan_gepPtrInt268 = ptrtoint ptr %367 to i64, !dbg !1181
  %cusan_isLocalShifted269 = lshr i64 %cusan_origPtrInt267, 48, !dbg !1181
  %cusan_isLocal270 = and i64 %cusan_isLocalShifted269, 1, !dbg !1181
  %cusan_dynOff271 = mul i64 %cusan_isLocal270, 8, !dbg !1181
  %cusan_dynOff272 = add i64 %cusan_dynOff271, 41, !dbg !1181
  %cusan_tagPart273 = lshr i64 %cusan_origPtrInt267, %cusan_dynOff272, !dbg !1181
  %cusan_tag274 = and i64 %cusan_tagPart273, 63, !dbg !1181
  %cusan_shiftBaseSize275 = add i64 %cusan_tag274, 3, !dbg !1181
  %cusan_leastBits276 = xor i64 %cusan_origPtrInt267, %cusan_gepPtrInt268, !dbg !1181
  %cusan_isInvalid277 = lshr i64 %cusan_leastBits276, %cusan_shiftBaseSize275, !dbg !1181
  %cusan_isInvalidCmp278 = icmp ugt i64 %cusan_isInvalid277, 0, !dbg !1181
  %cusan_isInvalidZExt279 = zext i1 %cusan_isInvalidCmp278 to i64, !dbg !1181
  %cusan_isInvalidShifted280 = shl i64 %cusan_isInvalidZExt279, 63, !dbg !1181
  %cusan_newGEPInt281 = or i64 %cusan_gepPtrInt268, %cusan_isInvalidShifted280, !dbg !1181
  %cusan_newGEP282 = inttoptr i64 %cusan_newGEPInt281 to ptr, !dbg !1181
  %cusan_ptrInt1141 = ptrtoint ptr %cusan_newGEP282 to i64, !dbg !1181
  %cusan_isInvalidPtr1142 = icmp uge i64 %cusan_ptrInt1141, -9223372036854775808, !dbg !1181
  %cusan_rawPtrInt1143 = and i64 %cusan_ptrInt1141, -1152640029630136321, !dbg !1181
  %cusan_rawPtr1144 = inttoptr i64 %cusan_rawPtrInt1143 to ptr, !dbg !1181
  %cusan_isLocalShifted1145 = lshr i64 %cusan_ptrInt1141, 48, !dbg !1181
  %cusan_isLocal1146 = and i64 %cusan_isLocalShifted1145, 1, !dbg !1181
  %cusan_dynOff1147 = mul i64 %cusan_isLocal1146, 8, !dbg !1181
  %cusan_dynOff1148 = add i64 %cusan_dynOff1147, 41, !dbg !1181
  %cusan_ptrEpoch1149 = lshr i64 %cusan_ptrInt1141, 54, !dbg !1181
  %cusan_ptrEpochCast1150 = trunc i64 %cusan_ptrEpoch1149 to i8, !dbg !1181
  %cusan_isEpochInvalid1151 = icmp ugt i8 %cusan_ptrEpochCast1150, %cusan_epochRem, !dbg !1181
  %cusan_isLocali11152 = trunc i64 %cusan_isLocal1146 to i1, !dbg !1181
  %cusan_isEpochInvalidOrPtr1153 = and i1 %cusan_isEpochInvalid1151, %cusan_isLocali11152, !dbg !1181
  %cusan_tagPart1154 = lshr i64 %cusan_ptrInt1141, %cusan_dynOff1148, !dbg !1181
  %cusan_tag1155 = and i64 %cusan_tagPart1154, 63, !dbg !1181
  %cusan_alignMask1156 = shl i64 8, %cusan_tag1155, !dbg !1181
  %cusan_alignMask1157 = sub i64 %cusan_alignMask1156, 1, !dbg !1181
  %cusan_alignMask1158 = xor i64 %cusan_alignMask1157, -1, !dbg !1181
  %cusan_alignedPtrInt1159 = and i64 %cusan_rawPtrInt1143, %cusan_alignMask1158, !dbg !1181
  %cusan_alignedPtr1160 = inttoptr i64 %cusan_alignedPtrInt1159 to ptr, !dbg !1181
  %cusan_exactSize1161 = load i64, ptr %cusan_alignedPtr1160, align 8, !dbg !1181
  %cusan_bound1162 = add i64 %cusan_rawPtrInt1143, 4, !dbg !1181
  %cusan_sizeBound1163 = add i64 %cusan_alignedPtrInt1159, %cusan_exactSize1161, !dbg !1181
  %cusan_isInvalid1164 = icmp ugt i64 %cusan_bound1162, %cusan_sizeBound1163, !dbg !1181
  %cusan_accessOff1165 = sub i64 %cusan_rawPtrInt1143, %cusan_alignedPtrInt1159, !dbg !1181
  %cusan_isInvalidLeft1166 = icmp slt i64 %cusan_accessOff1165, 8, !dbg !1181
  %cusan_isInvalid1167 = or i1 %cusan_isInvalid1164, %cusan_isInvalidLeft1166, !dbg !1181
  %cusan_isInvalidFinal1168 = or i1 %cusan_isInvalid1167, %cusan_isInvalidPtr1142, !dbg !1181
  %cusan_isInvalidOrEpoch1169 = or i1 %cusan_isInvalidFinal1168, %cusan_isEpochInvalidOrPtr1153, !dbg !1181
  br i1 %cusan_isInvalidOrEpoch1169, label %cusan_warn1170, label %mem.cont1171, !dbg !1181, !prof !15

mem.cont1171:                                     ; preds = %cusan_warn1170, %mem.cont1140
  %368 = load float, ptr %cusan_rawPtr1144, align 4, !dbg !1181, !tbaa !22, !cusan_instrumented !13
  %369 = fmul contract float %366, %368, !dbg !1182
  %370 = fadd contract float %362, %369, !dbg !1183
  %371 = or disjoint i32 %363, 1, !dbg !1184
  %372 = zext nneg i32 %371 to i64, !dbg !1180
  %373 = getelementptr inbounds nuw float, ptr %27, i64 %372, !dbg !1180
  %cusan_origPtrInt283 = ptrtoint ptr %27 to i64, !dbg !1180
  %cusan_gepPtrInt284 = ptrtoint ptr %373 to i64, !dbg !1180
  %cusan_isLocalShifted285 = lshr i64 %cusan_origPtrInt283, 48, !dbg !1180
  %cusan_isLocal286 = and i64 %cusan_isLocalShifted285, 1, !dbg !1180
  %cusan_dynOff287 = mul i64 %cusan_isLocal286, 8, !dbg !1180
  %cusan_dynOff288 = add i64 %cusan_dynOff287, 41, !dbg !1180
  %cusan_tagPart289 = lshr i64 %cusan_origPtrInt283, %cusan_dynOff288, !dbg !1180
  %cusan_tag290 = and i64 %cusan_tagPart289, 63, !dbg !1180
  %cusan_shiftBaseSize291 = add i64 %cusan_tag290, 3, !dbg !1180
  %cusan_leastBits292 = xor i64 %cusan_origPtrInt283, %cusan_gepPtrInt284, !dbg !1180
  %cusan_isInvalid293 = lshr i64 %cusan_leastBits292, %cusan_shiftBaseSize291, !dbg !1180
  %cusan_isInvalidCmp294 = icmp ugt i64 %cusan_isInvalid293, 0, !dbg !1180
  %cusan_isInvalidZExt295 = zext i1 %cusan_isInvalidCmp294 to i64, !dbg !1180
  %cusan_isInvalidShifted296 = shl i64 %cusan_isInvalidZExt295, 63, !dbg !1180
  %cusan_newGEPInt297 = or i64 %cusan_gepPtrInt284, %cusan_isInvalidShifted296, !dbg !1180
  %cusan_newGEP298 = inttoptr i64 %cusan_newGEPInt297 to ptr, !dbg !1180
  %cusan_ptrInt1172 = ptrtoint ptr %cusan_newGEP298 to i64, !dbg !1180
  %cusan_isInvalidPtr1173 = icmp uge i64 %cusan_ptrInt1172, -9223372036854775808, !dbg !1180
  %cusan_rawPtrInt1174 = and i64 %cusan_ptrInt1172, -1152640029630136321, !dbg !1180
  %cusan_rawPtr1175 = inttoptr i64 %cusan_rawPtrInt1174 to ptr, !dbg !1180
  %cusan_isLocalShifted1176 = lshr i64 %cusan_ptrInt1172, 48, !dbg !1180
  %cusan_isLocal1177 = and i64 %cusan_isLocalShifted1176, 1, !dbg !1180
  %cusan_dynOff1178 = mul i64 %cusan_isLocal1177, 8, !dbg !1180
  %cusan_dynOff1179 = add i64 %cusan_dynOff1178, 41, !dbg !1180
  %cusan_ptrEpoch1180 = lshr i64 %cusan_ptrInt1172, 54, !dbg !1180
  %cusan_ptrEpochCast1181 = trunc i64 %cusan_ptrEpoch1180 to i8, !dbg !1180
  %cusan_isEpochInvalid1182 = icmp ugt i8 %cusan_ptrEpochCast1181, %cusan_epochRem, !dbg !1180
  %cusan_isLocali11183 = trunc i64 %cusan_isLocal1177 to i1, !dbg !1180
  %cusan_isEpochInvalidOrPtr1184 = and i1 %cusan_isEpochInvalid1182, %cusan_isLocali11183, !dbg !1180
  %cusan_tagPart1185 = lshr i64 %cusan_ptrInt1172, %cusan_dynOff1179, !dbg !1180
  %cusan_tag1186 = and i64 %cusan_tagPart1185, 63, !dbg !1180
  %cusan_alignMask1187 = shl i64 8, %cusan_tag1186, !dbg !1180
  %cusan_alignMask1188 = sub i64 %cusan_alignMask1187, 1, !dbg !1180
  %cusan_alignMask1189 = xor i64 %cusan_alignMask1188, -1, !dbg !1180
  %cusan_alignedPtrInt1190 = and i64 %cusan_rawPtrInt1174, %cusan_alignMask1189, !dbg !1180
  %cusan_alignedPtr1191 = inttoptr i64 %cusan_alignedPtrInt1190 to ptr, !dbg !1180
  %cusan_exactSize1192 = load i64, ptr %cusan_alignedPtr1191, align 8, !dbg !1180
  %cusan_bound1193 = add i64 %cusan_rawPtrInt1174, 4, !dbg !1180
  %cusan_sizeBound1194 = add i64 %cusan_alignedPtrInt1190, %cusan_exactSize1192, !dbg !1180
  %cusan_isInvalid1195 = icmp ugt i64 %cusan_bound1193, %cusan_sizeBound1194, !dbg !1180
  %cusan_accessOff1196 = sub i64 %cusan_rawPtrInt1174, %cusan_alignedPtrInt1190, !dbg !1180
  %cusan_isInvalidLeft1197 = icmp slt i64 %cusan_accessOff1196, 8, !dbg !1180
  %cusan_isInvalid1198 = or i1 %cusan_isInvalid1195, %cusan_isInvalidLeft1197, !dbg !1180
  %cusan_isInvalidFinal1199 = or i1 %cusan_isInvalid1198, %cusan_isInvalidPtr1173, !dbg !1180
  %cusan_isInvalidOrEpoch1200 = or i1 %cusan_isInvalidFinal1199, %cusan_isEpochInvalidOrPtr1184, !dbg !1180
  br i1 %cusan_isInvalidOrEpoch1200, label %cusan_warn1201, label %mem.cont1202, !dbg !1180, !prof !15

mem.cont1202:                                     ; preds = %cusan_warn1201, %mem.cont1171
  %374 = load float, ptr %cusan_rawPtr1175, align 4, !dbg !1180, !tbaa !22, !cusan_instrumented !13
  %375 = getelementptr inbounds nuw float, ptr %338, i64 %372, !dbg !1181
  %cusan_origPtrInt299 = ptrtoint ptr %338 to i64, !dbg !1181
  %cusan_gepPtrInt300 = ptrtoint ptr %375 to i64, !dbg !1181
  %cusan_isLocalShifted301 = lshr i64 %cusan_origPtrInt299, 48, !dbg !1181
  %cusan_isLocal302 = and i64 %cusan_isLocalShifted301, 1, !dbg !1181
  %cusan_dynOff303 = mul i64 %cusan_isLocal302, 8, !dbg !1181
  %cusan_dynOff304 = add i64 %cusan_dynOff303, 41, !dbg !1181
  %cusan_tagPart305 = lshr i64 %cusan_origPtrInt299, %cusan_dynOff304, !dbg !1181
  %cusan_tag306 = and i64 %cusan_tagPart305, 63, !dbg !1181
  %cusan_shiftBaseSize307 = add i64 %cusan_tag306, 3, !dbg !1181
  %cusan_leastBits308 = xor i64 %cusan_origPtrInt299, %cusan_gepPtrInt300, !dbg !1181
  %cusan_isInvalid309 = lshr i64 %cusan_leastBits308, %cusan_shiftBaseSize307, !dbg !1181
  %cusan_isInvalidCmp310 = icmp ugt i64 %cusan_isInvalid309, 0, !dbg !1181
  %cusan_isInvalidZExt311 = zext i1 %cusan_isInvalidCmp310 to i64, !dbg !1181
  %cusan_isInvalidShifted312 = shl i64 %cusan_isInvalidZExt311, 63, !dbg !1181
  %cusan_newGEPInt313 = or i64 %cusan_gepPtrInt300, %cusan_isInvalidShifted312, !dbg !1181
  %cusan_newGEP314 = inttoptr i64 %cusan_newGEPInt313 to ptr, !dbg !1181
  %cusan_ptrInt1203 = ptrtoint ptr %cusan_newGEP314 to i64, !dbg !1181
  %cusan_isInvalidPtr1204 = icmp uge i64 %cusan_ptrInt1203, -9223372036854775808, !dbg !1181
  %cusan_rawPtrInt1205 = and i64 %cusan_ptrInt1203, -1152640029630136321, !dbg !1181
  %cusan_rawPtr1206 = inttoptr i64 %cusan_rawPtrInt1205 to ptr, !dbg !1181
  %cusan_isLocalShifted1207 = lshr i64 %cusan_ptrInt1203, 48, !dbg !1181
  %cusan_isLocal1208 = and i64 %cusan_isLocalShifted1207, 1, !dbg !1181
  %cusan_dynOff1209 = mul i64 %cusan_isLocal1208, 8, !dbg !1181
  %cusan_dynOff1210 = add i64 %cusan_dynOff1209, 41, !dbg !1181
  %cusan_ptrEpoch1211 = lshr i64 %cusan_ptrInt1203, 54, !dbg !1181
  %cusan_ptrEpochCast1212 = trunc i64 %cusan_ptrEpoch1211 to i8, !dbg !1181
  %cusan_isEpochInvalid1213 = icmp ugt i8 %cusan_ptrEpochCast1212, %cusan_epochRem, !dbg !1181
  %cusan_isLocali11214 = trunc i64 %cusan_isLocal1208 to i1, !dbg !1181
  %cusan_isEpochInvalidOrPtr1215 = and i1 %cusan_isEpochInvalid1213, %cusan_isLocali11214, !dbg !1181
  %cusan_tagPart1216 = lshr i64 %cusan_ptrInt1203, %cusan_dynOff1210, !dbg !1181
  %cusan_tag1217 = and i64 %cusan_tagPart1216, 63, !dbg !1181
  %cusan_alignMask1218 = shl i64 8, %cusan_tag1217, !dbg !1181
  %cusan_alignMask1219 = sub i64 %cusan_alignMask1218, 1, !dbg !1181
  %cusan_alignMask1220 = xor i64 %cusan_alignMask1219, -1, !dbg !1181
  %cusan_alignedPtrInt1221 = and i64 %cusan_rawPtrInt1205, %cusan_alignMask1220, !dbg !1181
  %cusan_alignedPtr1222 = inttoptr i64 %cusan_alignedPtrInt1221 to ptr, !dbg !1181
  %cusan_exactSize1223 = load i64, ptr %cusan_alignedPtr1222, align 8, !dbg !1181
  %cusan_bound1224 = add i64 %cusan_rawPtrInt1205, 4, !dbg !1181
  %cusan_sizeBound1225 = add i64 %cusan_alignedPtrInt1221, %cusan_exactSize1223, !dbg !1181
  %cusan_isInvalid1226 = icmp ugt i64 %cusan_bound1224, %cusan_sizeBound1225, !dbg !1181
  %cusan_accessOff1227 = sub i64 %cusan_rawPtrInt1205, %cusan_alignedPtrInt1221, !dbg !1181
  %cusan_isInvalidLeft1228 = icmp slt i64 %cusan_accessOff1227, 8, !dbg !1181
  %cusan_isInvalid1229 = or i1 %cusan_isInvalid1226, %cusan_isInvalidLeft1228, !dbg !1181
  %cusan_isInvalidFinal1230 = or i1 %cusan_isInvalid1229, %cusan_isInvalidPtr1204, !dbg !1181
  %cusan_isInvalidOrEpoch1231 = or i1 %cusan_isInvalidFinal1230, %cusan_isEpochInvalidOrPtr1215, !dbg !1181
  br i1 %cusan_isInvalidOrEpoch1231, label %cusan_warn1232, label %mem.cont1233, !dbg !1181, !prof !15

mem.cont1233:                                     ; preds = %cusan_warn1232, %mem.cont1202
  %376 = load float, ptr %cusan_rawPtr1206, align 4, !dbg !1181, !tbaa !22, !cusan_instrumented !13
  %377 = fmul contract float %374, %376, !dbg !1182
  %378 = fadd contract float %370, %377, !dbg !1183
  %379 = or disjoint i32 %363, 2, !dbg !1184
  %380 = zext nneg i32 %379 to i64, !dbg !1180
  %381 = getelementptr inbounds nuw float, ptr %27, i64 %380, !dbg !1180
  %cusan_origPtrInt315 = ptrtoint ptr %27 to i64, !dbg !1180
  %cusan_gepPtrInt316 = ptrtoint ptr %381 to i64, !dbg !1180
  %cusan_isLocalShifted317 = lshr i64 %cusan_origPtrInt315, 48, !dbg !1180
  %cusan_isLocal318 = and i64 %cusan_isLocalShifted317, 1, !dbg !1180
  %cusan_dynOff319 = mul i64 %cusan_isLocal318, 8, !dbg !1180
  %cusan_dynOff320 = add i64 %cusan_dynOff319, 41, !dbg !1180
  %cusan_tagPart321 = lshr i64 %cusan_origPtrInt315, %cusan_dynOff320, !dbg !1180
  %cusan_tag322 = and i64 %cusan_tagPart321, 63, !dbg !1180
  %cusan_shiftBaseSize323 = add i64 %cusan_tag322, 3, !dbg !1180
  %cusan_leastBits324 = xor i64 %cusan_origPtrInt315, %cusan_gepPtrInt316, !dbg !1180
  %cusan_isInvalid325 = lshr i64 %cusan_leastBits324, %cusan_shiftBaseSize323, !dbg !1180
  %cusan_isInvalidCmp326 = icmp ugt i64 %cusan_isInvalid325, 0, !dbg !1180
  %cusan_isInvalidZExt327 = zext i1 %cusan_isInvalidCmp326 to i64, !dbg !1180
  %cusan_isInvalidShifted328 = shl i64 %cusan_isInvalidZExt327, 63, !dbg !1180
  %cusan_newGEPInt329 = or i64 %cusan_gepPtrInt316, %cusan_isInvalidShifted328, !dbg !1180
  %cusan_newGEP330 = inttoptr i64 %cusan_newGEPInt329 to ptr, !dbg !1180
  %cusan_ptrInt1234 = ptrtoint ptr %cusan_newGEP330 to i64, !dbg !1180
  %cusan_isInvalidPtr1235 = icmp uge i64 %cusan_ptrInt1234, -9223372036854775808, !dbg !1180
  %cusan_rawPtrInt1236 = and i64 %cusan_ptrInt1234, -1152640029630136321, !dbg !1180
  %cusan_rawPtr1237 = inttoptr i64 %cusan_rawPtrInt1236 to ptr, !dbg !1180
  %cusan_isLocalShifted1238 = lshr i64 %cusan_ptrInt1234, 48, !dbg !1180
  %cusan_isLocal1239 = and i64 %cusan_isLocalShifted1238, 1, !dbg !1180
  %cusan_dynOff1240 = mul i64 %cusan_isLocal1239, 8, !dbg !1180
  %cusan_dynOff1241 = add i64 %cusan_dynOff1240, 41, !dbg !1180
  %cusan_ptrEpoch1242 = lshr i64 %cusan_ptrInt1234, 54, !dbg !1180
  %cusan_ptrEpochCast1243 = trunc i64 %cusan_ptrEpoch1242 to i8, !dbg !1180
  %cusan_isEpochInvalid1244 = icmp ugt i8 %cusan_ptrEpochCast1243, %cusan_epochRem, !dbg !1180
  %cusan_isLocali11245 = trunc i64 %cusan_isLocal1239 to i1, !dbg !1180
  %cusan_isEpochInvalidOrPtr1246 = and i1 %cusan_isEpochInvalid1244, %cusan_isLocali11245, !dbg !1180
  %cusan_tagPart1247 = lshr i64 %cusan_ptrInt1234, %cusan_dynOff1241, !dbg !1180
  %cusan_tag1248 = and i64 %cusan_tagPart1247, 63, !dbg !1180
  %cusan_alignMask1249 = shl i64 8, %cusan_tag1248, !dbg !1180
  %cusan_alignMask1250 = sub i64 %cusan_alignMask1249, 1, !dbg !1180
  %cusan_alignMask1251 = xor i64 %cusan_alignMask1250, -1, !dbg !1180
  %cusan_alignedPtrInt1252 = and i64 %cusan_rawPtrInt1236, %cusan_alignMask1251, !dbg !1180
  %cusan_alignedPtr1253 = inttoptr i64 %cusan_alignedPtrInt1252 to ptr, !dbg !1180
  %cusan_exactSize1254 = load i64, ptr %cusan_alignedPtr1253, align 8, !dbg !1180
  %cusan_bound1255 = add i64 %cusan_rawPtrInt1236, 4, !dbg !1180
  %cusan_sizeBound1256 = add i64 %cusan_alignedPtrInt1252, %cusan_exactSize1254, !dbg !1180
  %cusan_isInvalid1257 = icmp ugt i64 %cusan_bound1255, %cusan_sizeBound1256, !dbg !1180
  %cusan_accessOff1258 = sub i64 %cusan_rawPtrInt1236, %cusan_alignedPtrInt1252, !dbg !1180
  %cusan_isInvalidLeft1259 = icmp slt i64 %cusan_accessOff1258, 8, !dbg !1180
  %cusan_isInvalid1260 = or i1 %cusan_isInvalid1257, %cusan_isInvalidLeft1259, !dbg !1180
  %cusan_isInvalidFinal1261 = or i1 %cusan_isInvalid1260, %cusan_isInvalidPtr1235, !dbg !1180
  %cusan_isInvalidOrEpoch1262 = or i1 %cusan_isInvalidFinal1261, %cusan_isEpochInvalidOrPtr1246, !dbg !1180
  br i1 %cusan_isInvalidOrEpoch1262, label %cusan_warn1263, label %mem.cont1264, !dbg !1180, !prof !15

mem.cont1264:                                     ; preds = %cusan_warn1263, %mem.cont1233
  %382 = load float, ptr %cusan_rawPtr1237, align 4, !dbg !1180, !tbaa !22, !cusan_instrumented !13
  %383 = getelementptr inbounds nuw float, ptr %338, i64 %380, !dbg !1181
  %cusan_origPtrInt331 = ptrtoint ptr %338 to i64, !dbg !1181
  %cusan_gepPtrInt332 = ptrtoint ptr %383 to i64, !dbg !1181
  %cusan_isLocalShifted333 = lshr i64 %cusan_origPtrInt331, 48, !dbg !1181
  %cusan_isLocal334 = and i64 %cusan_isLocalShifted333, 1, !dbg !1181
  %cusan_dynOff335 = mul i64 %cusan_isLocal334, 8, !dbg !1181
  %cusan_dynOff336 = add i64 %cusan_dynOff335, 41, !dbg !1181
  %cusan_tagPart337 = lshr i64 %cusan_origPtrInt331, %cusan_dynOff336, !dbg !1181
  %cusan_tag338 = and i64 %cusan_tagPart337, 63, !dbg !1181
  %cusan_shiftBaseSize339 = add i64 %cusan_tag338, 3, !dbg !1181
  %cusan_leastBits340 = xor i64 %cusan_origPtrInt331, %cusan_gepPtrInt332, !dbg !1181
  %cusan_isInvalid341 = lshr i64 %cusan_leastBits340, %cusan_shiftBaseSize339, !dbg !1181
  %cusan_isInvalidCmp342 = icmp ugt i64 %cusan_isInvalid341, 0, !dbg !1181
  %cusan_isInvalidZExt343 = zext i1 %cusan_isInvalidCmp342 to i64, !dbg !1181
  %cusan_isInvalidShifted344 = shl i64 %cusan_isInvalidZExt343, 63, !dbg !1181
  %cusan_newGEPInt345 = or i64 %cusan_gepPtrInt332, %cusan_isInvalidShifted344, !dbg !1181
  %cusan_newGEP346 = inttoptr i64 %cusan_newGEPInt345 to ptr, !dbg !1181
  %cusan_ptrInt1265 = ptrtoint ptr %cusan_newGEP346 to i64, !dbg !1181
  %cusan_isInvalidPtr1266 = icmp uge i64 %cusan_ptrInt1265, -9223372036854775808, !dbg !1181
  %cusan_rawPtrInt1267 = and i64 %cusan_ptrInt1265, -1152640029630136321, !dbg !1181
  %cusan_rawPtr1268 = inttoptr i64 %cusan_rawPtrInt1267 to ptr, !dbg !1181
  %cusan_isLocalShifted1269 = lshr i64 %cusan_ptrInt1265, 48, !dbg !1181
  %cusan_isLocal1270 = and i64 %cusan_isLocalShifted1269, 1, !dbg !1181
  %cusan_dynOff1271 = mul i64 %cusan_isLocal1270, 8, !dbg !1181
  %cusan_dynOff1272 = add i64 %cusan_dynOff1271, 41, !dbg !1181
  %cusan_ptrEpoch1273 = lshr i64 %cusan_ptrInt1265, 54, !dbg !1181
  %cusan_ptrEpochCast1274 = trunc i64 %cusan_ptrEpoch1273 to i8, !dbg !1181
  %cusan_isEpochInvalid1275 = icmp ugt i8 %cusan_ptrEpochCast1274, %cusan_epochRem, !dbg !1181
  %cusan_isLocali11276 = trunc i64 %cusan_isLocal1270 to i1, !dbg !1181
  %cusan_isEpochInvalidOrPtr1277 = and i1 %cusan_isEpochInvalid1275, %cusan_isLocali11276, !dbg !1181
  %cusan_tagPart1278 = lshr i64 %cusan_ptrInt1265, %cusan_dynOff1272, !dbg !1181
  %cusan_tag1279 = and i64 %cusan_tagPart1278, 63, !dbg !1181
  %cusan_alignMask1280 = shl i64 8, %cusan_tag1279, !dbg !1181
  %cusan_alignMask1281 = sub i64 %cusan_alignMask1280, 1, !dbg !1181
  %cusan_alignMask1282 = xor i64 %cusan_alignMask1281, -1, !dbg !1181
  %cusan_alignedPtrInt1283 = and i64 %cusan_rawPtrInt1267, %cusan_alignMask1282, !dbg !1181
  %cusan_alignedPtr1284 = inttoptr i64 %cusan_alignedPtrInt1283 to ptr, !dbg !1181
  %cusan_exactSize1285 = load i64, ptr %cusan_alignedPtr1284, align 8, !dbg !1181
  %cusan_bound1286 = add i64 %cusan_rawPtrInt1267, 4, !dbg !1181
  %cusan_sizeBound1287 = add i64 %cusan_alignedPtrInt1283, %cusan_exactSize1285, !dbg !1181
  %cusan_isInvalid1288 = icmp ugt i64 %cusan_bound1286, %cusan_sizeBound1287, !dbg !1181
  %cusan_accessOff1289 = sub i64 %cusan_rawPtrInt1267, %cusan_alignedPtrInt1283, !dbg !1181
  %cusan_isInvalidLeft1290 = icmp slt i64 %cusan_accessOff1289, 8, !dbg !1181
  %cusan_isInvalid1291 = or i1 %cusan_isInvalid1288, %cusan_isInvalidLeft1290, !dbg !1181
  %cusan_isInvalidFinal1292 = or i1 %cusan_isInvalid1291, %cusan_isInvalidPtr1266, !dbg !1181
  %cusan_isInvalidOrEpoch1293 = or i1 %cusan_isInvalidFinal1292, %cusan_isEpochInvalidOrPtr1277, !dbg !1181
  br i1 %cusan_isInvalidOrEpoch1293, label %cusan_warn1294, label %mem.cont1295, !dbg !1181, !prof !15

mem.cont1295:                                     ; preds = %cusan_warn1294, %mem.cont1264
  %384 = load float, ptr %cusan_rawPtr1268, align 4, !dbg !1181, !tbaa !22, !cusan_instrumented !13
  %385 = fmul contract float %382, %384, !dbg !1182
  %386 = fadd contract float %378, %385, !dbg !1183
  %387 = or disjoint i32 %363, 3, !dbg !1184
  %388 = zext nneg i32 %387 to i64, !dbg !1180
  %389 = getelementptr inbounds nuw float, ptr %cusan_newGEP, i64 %388, !dbg !1180
  %cusan_origPtrInt347 = ptrtoint ptr %cusan_newGEP to i64, !dbg !1180
  %cusan_gepPtrInt348 = ptrtoint ptr %389 to i64, !dbg !1180
  %cusan_isLocalShifted349 = lshr i64 %cusan_origPtrInt347, 48, !dbg !1180
  %cusan_isLocal350 = and i64 %cusan_isLocalShifted349, 1, !dbg !1180
  %cusan_dynOff351 = mul i64 %cusan_isLocal350, 8, !dbg !1180
  %cusan_dynOff352 = add i64 %cusan_dynOff351, 41, !dbg !1180
  %cusan_tagPart353 = lshr i64 %cusan_origPtrInt347, %cusan_dynOff352, !dbg !1180
  %cusan_tag354 = and i64 %cusan_tagPart353, 63, !dbg !1180
  %cusan_shiftBaseSize355 = add i64 %cusan_tag354, 3, !dbg !1180
  %cusan_leastBits356 = xor i64 %cusan_origPtrInt347, %cusan_gepPtrInt348, !dbg !1180
  %cusan_isInvalid357 = lshr i64 %cusan_leastBits356, %cusan_shiftBaseSize355, !dbg !1180
  %cusan_isInvalidCmp358 = icmp ugt i64 %cusan_isInvalid357, 0, !dbg !1180
  %cusan_isInvalidZExt359 = zext i1 %cusan_isInvalidCmp358 to i64, !dbg !1180
  %cusan_isInvalidShifted360 = shl i64 %cusan_isInvalidZExt359, 63, !dbg !1180
  %cusan_newGEPInt361 = or i64 %cusan_gepPtrInt348, %cusan_isInvalidShifted360, !dbg !1180
  %cusan_newGEP362 = inttoptr i64 %cusan_newGEPInt361 to ptr, !dbg !1180
  %cusan_ptrInt1296 = ptrtoint ptr %cusan_newGEP362 to i64, !dbg !1180
  %cusan_isInvalidPtr1297 = icmp uge i64 %cusan_ptrInt1296, -9223372036854775808, !dbg !1180
  %cusan_rawPtrInt1298 = and i64 %cusan_ptrInt1296, -1152640029630136321, !dbg !1180
  %cusan_rawPtr1299 = inttoptr i64 %cusan_rawPtrInt1298 to ptr, !dbg !1180
  %cusan_isLocalShifted1300 = lshr i64 %cusan_ptrInt1296, 48, !dbg !1180
  %cusan_isLocal1301 = and i64 %cusan_isLocalShifted1300, 1, !dbg !1180
  %cusan_dynOff1302 = mul i64 %cusan_isLocal1301, 8, !dbg !1180
  %cusan_dynOff1303 = add i64 %cusan_dynOff1302, 41, !dbg !1180
  %cusan_ptrEpoch1304 = lshr i64 %cusan_ptrInt1296, 54, !dbg !1180
  %cusan_ptrEpochCast1305 = trunc i64 %cusan_ptrEpoch1304 to i8, !dbg !1180
  %cusan_isEpochInvalid1306 = icmp ugt i8 %cusan_ptrEpochCast1305, %cusan_epochRem, !dbg !1180
  %cusan_isLocali11307 = trunc i64 %cusan_isLocal1301 to i1, !dbg !1180
  %cusan_isEpochInvalidOrPtr1308 = and i1 %cusan_isEpochInvalid1306, %cusan_isLocali11307, !dbg !1180
  %cusan_tagPart1309 = lshr i64 %cusan_ptrInt1296, %cusan_dynOff1303, !dbg !1180
  %cusan_tag1310 = and i64 %cusan_tagPart1309, 63, !dbg !1180
  %cusan_alignMask1311 = shl i64 8, %cusan_tag1310, !dbg !1180
  %cusan_alignMask1312 = sub i64 %cusan_alignMask1311, 1, !dbg !1180
  %cusan_alignMask1313 = xor i64 %cusan_alignMask1312, -1, !dbg !1180
  %cusan_alignedPtrInt1314 = and i64 %cusan_rawPtrInt1298, %cusan_alignMask1313, !dbg !1180
  %cusan_alignedPtr1315 = inttoptr i64 %cusan_alignedPtrInt1314 to ptr, !dbg !1180
  %cusan_exactSize1316 = load i64, ptr %cusan_alignedPtr1315, align 8, !dbg !1180
  %cusan_bound1317 = add i64 %cusan_rawPtrInt1298, 4, !dbg !1180
  %cusan_sizeBound1318 = add i64 %cusan_alignedPtrInt1314, %cusan_exactSize1316, !dbg !1180
  %cusan_isInvalid1319 = icmp ugt i64 %cusan_bound1317, %cusan_sizeBound1318, !dbg !1180
  %cusan_accessOff1320 = sub i64 %cusan_rawPtrInt1298, %cusan_alignedPtrInt1314, !dbg !1180
  %cusan_isInvalidLeft1321 = icmp slt i64 %cusan_accessOff1320, 8, !dbg !1180
  %cusan_isInvalid1322 = or i1 %cusan_isInvalid1319, %cusan_isInvalidLeft1321, !dbg !1180
  %cusan_isInvalidFinal1323 = or i1 %cusan_isInvalid1322, %cusan_isInvalidPtr1297, !dbg !1180
  %cusan_isInvalidOrEpoch1324 = or i1 %cusan_isInvalidFinal1323, %cusan_isEpochInvalidOrPtr1308, !dbg !1180
  br i1 %cusan_isInvalidOrEpoch1324, label %cusan_warn1325, label %mem.cont1326, !dbg !1180, !prof !15

mem.cont1326:                                     ; preds = %cusan_warn1325, %mem.cont1295
  %390 = load float, ptr %cusan_rawPtr1299, align 4, !dbg !1180, !tbaa !22, !cusan_instrumented !13
  %391 = getelementptr inbounds nuw float, ptr %cusan_newGEP202, i64 %388, !dbg !1181
  %cusan_origPtrInt363 = ptrtoint ptr %cusan_newGEP202 to i64, !dbg !1181
  %cusan_gepPtrInt364 = ptrtoint ptr %391 to i64, !dbg !1181
  %cusan_isLocalShifted365 = lshr i64 %cusan_origPtrInt363, 48, !dbg !1181
  %cusan_isLocal366 = and i64 %cusan_isLocalShifted365, 1, !dbg !1181
  %cusan_dynOff367 = mul i64 %cusan_isLocal366, 8, !dbg !1181
  %cusan_dynOff368 = add i64 %cusan_dynOff367, 41, !dbg !1181
  %cusan_tagPart369 = lshr i64 %cusan_origPtrInt363, %cusan_dynOff368, !dbg !1181
  %cusan_tag370 = and i64 %cusan_tagPart369, 63, !dbg !1181
  %cusan_shiftBaseSize371 = add i64 %cusan_tag370, 3, !dbg !1181
  %cusan_leastBits372 = xor i64 %cusan_origPtrInt363, %cusan_gepPtrInt364, !dbg !1181
  %cusan_isInvalid373 = lshr i64 %cusan_leastBits372, %cusan_shiftBaseSize371, !dbg !1181
  %cusan_isInvalidCmp374 = icmp ugt i64 %cusan_isInvalid373, 0, !dbg !1181
  %cusan_isInvalidZExt375 = zext i1 %cusan_isInvalidCmp374 to i64, !dbg !1181
  %cusan_isInvalidShifted376 = shl i64 %cusan_isInvalidZExt375, 63, !dbg !1181
  %cusan_newGEPInt377 = or i64 %cusan_gepPtrInt364, %cusan_isInvalidShifted376, !dbg !1181
  %cusan_newGEP378 = inttoptr i64 %cusan_newGEPInt377 to ptr, !dbg !1181
  %cusan_ptrInt1327 = ptrtoint ptr %cusan_newGEP378 to i64, !dbg !1181
  %cusan_isInvalidPtr1328 = icmp uge i64 %cusan_ptrInt1327, -9223372036854775808, !dbg !1181
  %cusan_rawPtrInt1329 = and i64 %cusan_ptrInt1327, -1152640029630136321, !dbg !1181
  %cusan_rawPtr1330 = inttoptr i64 %cusan_rawPtrInt1329 to ptr, !dbg !1181
  %cusan_isLocalShifted1331 = lshr i64 %cusan_ptrInt1327, 48, !dbg !1181
  %cusan_isLocal1332 = and i64 %cusan_isLocalShifted1331, 1, !dbg !1181
  %cusan_dynOff1333 = mul i64 %cusan_isLocal1332, 8, !dbg !1181
  %cusan_dynOff1334 = add i64 %cusan_dynOff1333, 41, !dbg !1181
  %cusan_ptrEpoch1335 = lshr i64 %cusan_ptrInt1327, 54, !dbg !1181
  %cusan_ptrEpochCast1336 = trunc i64 %cusan_ptrEpoch1335 to i8, !dbg !1181
  %cusan_isEpochInvalid1337 = icmp ugt i8 %cusan_ptrEpochCast1336, %cusan_epochRem, !dbg !1181
  %cusan_isLocali11338 = trunc i64 %cusan_isLocal1332 to i1, !dbg !1181
  %cusan_isEpochInvalidOrPtr1339 = and i1 %cusan_isEpochInvalid1337, %cusan_isLocali11338, !dbg !1181
  %cusan_tagPart1340 = lshr i64 %cusan_ptrInt1327, %cusan_dynOff1334, !dbg !1181
  %cusan_tag1341 = and i64 %cusan_tagPart1340, 63, !dbg !1181
  %cusan_alignMask1342 = shl i64 8, %cusan_tag1341, !dbg !1181
  %cusan_alignMask1343 = sub i64 %cusan_alignMask1342, 1, !dbg !1181
  %cusan_alignMask1344 = xor i64 %cusan_alignMask1343, -1, !dbg !1181
  %cusan_alignedPtrInt1345 = and i64 %cusan_rawPtrInt1329, %cusan_alignMask1344, !dbg !1181
  %cusan_alignedPtr1346 = inttoptr i64 %cusan_alignedPtrInt1345 to ptr, !dbg !1181
  %cusan_exactSize1347 = load i64, ptr %cusan_alignedPtr1346, align 8, !dbg !1181
  %cusan_bound1348 = add i64 %cusan_rawPtrInt1329, 4, !dbg !1181
  %cusan_sizeBound1349 = add i64 %cusan_alignedPtrInt1345, %cusan_exactSize1347, !dbg !1181
  %cusan_isInvalid1350 = icmp ugt i64 %cusan_bound1348, %cusan_sizeBound1349, !dbg !1181
  %cusan_accessOff1351 = sub i64 %cusan_rawPtrInt1329, %cusan_alignedPtrInt1345, !dbg !1181
  %cusan_isInvalidLeft1352 = icmp slt i64 %cusan_accessOff1351, 8, !dbg !1181
  %cusan_isInvalid1353 = or i1 %cusan_isInvalid1350, %cusan_isInvalidLeft1352, !dbg !1181
  %cusan_isInvalidFinal1354 = or i1 %cusan_isInvalid1353, %cusan_isInvalidPtr1328, !dbg !1181
  %cusan_isInvalidOrEpoch1355 = or i1 %cusan_isInvalidFinal1354, %cusan_isEpochInvalidOrPtr1339, !dbg !1181
  br i1 %cusan_isInvalidOrEpoch1355, label %cusan_warn1356, label %mem.cont1357, !dbg !1181, !prof !15

mem.cont1357:                                     ; preds = %cusan_warn1356, %mem.cont1326
  %392 = load float, ptr %cusan_rawPtr1330, align 4, !dbg !1181, !tbaa !22, !cusan_instrumented !13
  %393 = fmul contract float %390, %392, !dbg !1182
  %394 = fadd contract float %386, %393, !dbg !1183
  %395 = add nuw nsw i32 %363, 4, !dbg !1184
  %396 = icmp eq i32 %395, %48, !dbg !1179
  br i1 %396, label %.loopexit16.loopexit, label %.preheader15, !dbg !1179, !llvm.loop !1194

397:                                              ; preds = %mem.cont1450, %322
  %398 = phi i32 [ %31, %322 ], [ %425, %mem.cont1450 ]
  br i1 %323, label %399, label %401, !dbg !1196

399:                                              ; preds = %397
  %400 = sext i32 %398 to i64, !dbg !1197
  br label %421, !dbg !1196

401:                                              ; preds = %397
  %402 = sdiv i32 %24, %8
  %403 = mul nsw i32 %402, %9
  %404 = sext i32 %403 to i64
  %405 = getelementptr float, ptr %cusan_newGEP186, i64 %404, !dbg !1196
  %cusan_origPtrInt379 = ptrtoint ptr %cusan_newGEP186 to i64
  %cusan_gepPtrInt380 = ptrtoint ptr %405 to i64
  %cusan_isLocalShifted381 = lshr i64 %cusan_origPtrInt379, 48
  %cusan_isLocal382 = and i64 %cusan_isLocalShifted381, 1
  %cusan_dynOff383 = mul i64 %cusan_isLocal382, 8
  %cusan_dynOff384 = add i64 %cusan_dynOff383, 41
  %cusan_tagPart385 = lshr i64 %cusan_origPtrInt379, %cusan_dynOff384
  %cusan_tag386 = and i64 %cusan_tagPart385, 63
  %cusan_shiftBaseSize387 = add i64 %cusan_tag386, 3
  %cusan_leastBits388 = xor i64 %cusan_origPtrInt379, %cusan_gepPtrInt380
  %cusan_isInvalid389 = lshr i64 %cusan_leastBits388, %cusan_shiftBaseSize387
  %cusan_isInvalidCmp390 = icmp ugt i64 %cusan_isInvalid389, 0
  %cusan_isInvalidZExt391 = zext i1 %cusan_isInvalidCmp390 to i64
  %cusan_isInvalidShifted392 = shl i64 %cusan_isInvalidZExt391, 63
  %cusan_newGEPInt393 = or i64 %cusan_gepPtrInt380, %cusan_isInvalidShifted392
  %cusan_newGEP394 = inttoptr i64 %cusan_newGEPInt393 to ptr
  %406 = sext i32 %398 to i64
  %407 = getelementptr float, ptr %cusan_newGEP394, i64 %406, !dbg !1196
  %cusan_origPtrInt395 = ptrtoint ptr %cusan_newGEP394 to i64, !dbg !1196
  %cusan_gepPtrInt396 = ptrtoint ptr %407 to i64, !dbg !1196
  %cusan_isLocalShifted397 = lshr i64 %cusan_origPtrInt395, 48, !dbg !1196
  %cusan_isLocal398 = and i64 %cusan_isLocalShifted397, 1, !dbg !1196
  %cusan_dynOff399 = mul i64 %cusan_isLocal398, 8, !dbg !1196
  %cusan_dynOff400 = add i64 %cusan_dynOff399, 41, !dbg !1196
  %cusan_tagPart401 = lshr i64 %cusan_origPtrInt395, %cusan_dynOff400, !dbg !1196
  %cusan_tag402 = and i64 %cusan_tagPart401, 63, !dbg !1196
  %cusan_shiftBaseSize403 = add i64 %cusan_tag402, 3, !dbg !1196
  %cusan_leastBits404 = xor i64 %cusan_origPtrInt395, %cusan_gepPtrInt396, !dbg !1196
  %cusan_isInvalid405 = lshr i64 %cusan_leastBits404, %cusan_shiftBaseSize403, !dbg !1196
  %cusan_isInvalidCmp406 = icmp ugt i64 %cusan_isInvalid405, 0, !dbg !1196
  %cusan_isInvalidZExt407 = zext i1 %cusan_isInvalidCmp406 to i64, !dbg !1196
  %cusan_isInvalidShifted408 = shl i64 %cusan_isInvalidZExt407, 63, !dbg !1196
  %cusan_newGEPInt409 = or i64 %cusan_gepPtrInt396, %cusan_isInvalidShifted408, !dbg !1196
  %cusan_newGEP410 = inttoptr i64 %cusan_newGEPInt409 to ptr, !dbg !1196
  br i1 %327, label %.loopexit, label %.preheader.preheader, !dbg !1196

.preheader.preheader:                             ; preds = %401
  br label %.preheader, !dbg !1196

.loopexit6.loopexit:                              ; preds = %mem.cont1450
  br label %.loopexit6, !dbg !1198

.loopexit6:                                       ; preds = %.loopexit6.loopexit, %.loopexit8
  ret void, !dbg !1198

.loopexit.loopexit:                               ; preds = %mem.cont1574
  br label %.loopexit, !dbg !1196

.loopexit:                                        ; preds = %.loopexit.loopexit, %401
  %408 = phi float [ poison, %401 ], [ %447, %.loopexit.loopexit ]
  %409 = phi i32 [ 0, %401 ], [ %333, %.loopexit.loopexit ]
  %410 = phi float [ 0.000000e+00, %401 ], [ %447, %.loopexit.loopexit ]
  br i1 %330, label %411, label %421, !dbg !1196

411:                                              ; preds = %.loopexit
  %412 = mul nsw i32 %409, %7, !dbg !1199
  %413 = sext i32 %412 to i64, !dbg !1200
  %414 = zext nneg i32 %409 to i64, !dbg !1201
  %415 = getelementptr inbounds nuw float, ptr %30, i64 %414, !dbg !1201
  %cusan_origPtrInt411 = ptrtoint ptr %30 to i64, !dbg !1201
  %cusan_gepPtrInt412 = ptrtoint ptr %415 to i64, !dbg !1201
  %cusan_isLocalShifted413 = lshr i64 %cusan_origPtrInt411, 48, !dbg !1201
  %cusan_isLocal414 = and i64 %cusan_isLocalShifted413, 1, !dbg !1201
  %cusan_dynOff415 = mul i64 %cusan_isLocal414, 8, !dbg !1201
  %cusan_dynOff416 = add i64 %cusan_dynOff415, 41, !dbg !1201
  %cusan_tagPart417 = lshr i64 %cusan_origPtrInt411, %cusan_dynOff416, !dbg !1201
  %cusan_tag418 = and i64 %cusan_tagPart417, 63, !dbg !1201
  %cusan_shiftBaseSize419 = add i64 %cusan_tag418, 3, !dbg !1201
  %cusan_leastBits420 = xor i64 %cusan_origPtrInt411, %cusan_gepPtrInt412, !dbg !1201
  %cusan_isInvalid421 = lshr i64 %cusan_leastBits420, %cusan_shiftBaseSize419, !dbg !1201
  %cusan_isInvalidCmp422 = icmp ugt i64 %cusan_isInvalid421, 0, !dbg !1201
  %cusan_isInvalidZExt423 = zext i1 %cusan_isInvalidCmp422 to i64, !dbg !1201
  %cusan_isInvalidShifted424 = shl i64 %cusan_isInvalidZExt423, 63, !dbg !1201
  %cusan_newGEPInt425 = or i64 %cusan_gepPtrInt412, %cusan_isInvalidShifted424, !dbg !1201
  %cusan_newGEP426 = inttoptr i64 %cusan_newGEPInt425 to ptr, !dbg !1201
  %cusan_ptrInt1358 = ptrtoint ptr %cusan_newGEP426 to i64, !dbg !1201
  %cusan_isInvalidPtr1359 = icmp uge i64 %cusan_ptrInt1358, -9223372036854775808, !dbg !1201
  %cusan_rawPtrInt1360 = and i64 %cusan_ptrInt1358, -1152640029630136321, !dbg !1201
  %cusan_rawPtr1361 = inttoptr i64 %cusan_rawPtrInt1360 to ptr, !dbg !1201
  %cusan_isLocalShifted1362 = lshr i64 %cusan_ptrInt1358, 48, !dbg !1201
  %cusan_isLocal1363 = and i64 %cusan_isLocalShifted1362, 1, !dbg !1201
  %cusan_dynOff1364 = mul i64 %cusan_isLocal1363, 8, !dbg !1201
  %cusan_dynOff1365 = add i64 %cusan_dynOff1364, 41, !dbg !1201
  %cusan_ptrEpoch1366 = lshr i64 %cusan_ptrInt1358, 54, !dbg !1201
  %cusan_ptrEpochCast1367 = trunc i64 %cusan_ptrEpoch1366 to i8, !dbg !1201
  %cusan_isEpochInvalid1368 = icmp ugt i8 %cusan_ptrEpochCast1367, %cusan_epochRem, !dbg !1201
  %cusan_isLocali11369 = trunc i64 %cusan_isLocal1363 to i1, !dbg !1201
  %cusan_isEpochInvalidOrPtr1370 = and i1 %cusan_isEpochInvalid1368, %cusan_isLocali11369, !dbg !1201
  %cusan_tagPart1371 = lshr i64 %cusan_ptrInt1358, %cusan_dynOff1365, !dbg !1201
  %cusan_tag1372 = and i64 %cusan_tagPart1371, 63, !dbg !1201
  %cusan_alignMask1373 = shl i64 8, %cusan_tag1372, !dbg !1201
  %cusan_alignMask1374 = sub i64 %cusan_alignMask1373, 1, !dbg !1201
  %cusan_alignMask1375 = xor i64 %cusan_alignMask1374, -1, !dbg !1201
  %cusan_alignedPtrInt1376 = and i64 %cusan_rawPtrInt1360, %cusan_alignMask1375, !dbg !1201
  %cusan_alignedPtr1377 = inttoptr i64 %cusan_alignedPtrInt1376 to ptr, !dbg !1201
  %cusan_exactSize1378 = load i64, ptr %cusan_alignedPtr1377, align 8, !dbg !1201
  %cusan_bound1379 = add i64 %cusan_rawPtrInt1360, 4, !dbg !1201
  %cusan_sizeBound1380 = add i64 %cusan_alignedPtrInt1376, %cusan_exactSize1378, !dbg !1201
  %cusan_isInvalid1381 = icmp ugt i64 %cusan_bound1379, %cusan_sizeBound1380, !dbg !1201
  %cusan_accessOff1382 = sub i64 %cusan_rawPtrInt1360, %cusan_alignedPtrInt1376, !dbg !1201
  %cusan_isInvalidLeft1383 = icmp slt i64 %cusan_accessOff1382, 8, !dbg !1201
  %cusan_isInvalid1384 = or i1 %cusan_isInvalid1381, %cusan_isInvalidLeft1383, !dbg !1201
  %cusan_isInvalidFinal1385 = or i1 %cusan_isInvalid1384, %cusan_isInvalidPtr1359, !dbg !1201
  %cusan_isInvalidOrEpoch1386 = or i1 %cusan_isInvalidFinal1385, %cusan_isEpochInvalidOrPtr1370, !dbg !1201
  br i1 %cusan_isInvalidOrEpoch1386, label %cusan_warn1387, label %mem.cont1388, !dbg !1201, !prof !15

mem.cont1388:                                     ; preds = %cusan_warn1387, %411
  %416 = load float, ptr %cusan_rawPtr1361, align 4, !dbg !1201, !tbaa !22, !cusan_instrumented !13
  %417 = getelementptr float, ptr %407, i64 %413, !dbg !1202
  %cusan_origPtrInt427 = ptrtoint ptr %407 to i64, !dbg !1202
  %cusan_gepPtrInt428 = ptrtoint ptr %417 to i64, !dbg !1202
  %cusan_isLocalShifted429 = lshr i64 %cusan_origPtrInt427, 48, !dbg !1202
  %cusan_isLocal430 = and i64 %cusan_isLocalShifted429, 1, !dbg !1202
  %cusan_dynOff431 = mul i64 %cusan_isLocal430, 8, !dbg !1202
  %cusan_dynOff432 = add i64 %cusan_dynOff431, 41, !dbg !1202
  %cusan_tagPart433 = lshr i64 %cusan_origPtrInt427, %cusan_dynOff432, !dbg !1202
  %cusan_tag434 = and i64 %cusan_tagPart433, 63, !dbg !1202
  %cusan_shiftBaseSize435 = add i64 %cusan_tag434, 3, !dbg !1202
  %cusan_leastBits436 = xor i64 %cusan_origPtrInt427, %cusan_gepPtrInt428, !dbg !1202
  %cusan_isInvalid437 = lshr i64 %cusan_leastBits436, %cusan_shiftBaseSize435, !dbg !1202
  %cusan_isInvalidCmp438 = icmp ugt i64 %cusan_isInvalid437, 0, !dbg !1202
  %cusan_isInvalidZExt439 = zext i1 %cusan_isInvalidCmp438 to i64, !dbg !1202
  %cusan_isInvalidShifted440 = shl i64 %cusan_isInvalidZExt439, 63, !dbg !1202
  %cusan_newGEPInt441 = or i64 %cusan_gepPtrInt428, %cusan_isInvalidShifted440, !dbg !1202
  %cusan_newGEP442 = inttoptr i64 %cusan_newGEPInt441 to ptr, !dbg !1202
  %cusan_ptrInt1389 = ptrtoint ptr %cusan_newGEP442 to i64, !dbg !1202
  %cusan_isInvalidPtr1390 = icmp uge i64 %cusan_ptrInt1389, -9223372036854775808, !dbg !1202
  %cusan_rawPtrInt1391 = and i64 %cusan_ptrInt1389, -1152640029630136321, !dbg !1202
  %cusan_rawPtr1392 = inttoptr i64 %cusan_rawPtrInt1391 to ptr, !dbg !1202
  %cusan_isLocalShifted1393 = lshr i64 %cusan_ptrInt1389, 48, !dbg !1202
  %cusan_isLocal1394 = and i64 %cusan_isLocalShifted1393, 1, !dbg !1202
  %cusan_dynOff1395 = mul i64 %cusan_isLocal1394, 8, !dbg !1202
  %cusan_dynOff1396 = add i64 %cusan_dynOff1395, 41, !dbg !1202
  %cusan_ptrEpoch1397 = lshr i64 %cusan_ptrInt1389, 54, !dbg !1202
  %cusan_ptrEpochCast1398 = trunc i64 %cusan_ptrEpoch1397 to i8, !dbg !1202
  %cusan_isEpochInvalid1399 = icmp ugt i8 %cusan_ptrEpochCast1398, %cusan_epochRem, !dbg !1202
  %cusan_isLocali11400 = trunc i64 %cusan_isLocal1394 to i1, !dbg !1202
  %cusan_isEpochInvalidOrPtr1401 = and i1 %cusan_isEpochInvalid1399, %cusan_isLocali11400, !dbg !1202
  %cusan_tagPart1402 = lshr i64 %cusan_ptrInt1389, %cusan_dynOff1396, !dbg !1202
  %cusan_tag1403 = and i64 %cusan_tagPart1402, 63, !dbg !1202
  %cusan_alignMask1404 = shl i64 8, %cusan_tag1403, !dbg !1202
  %cusan_alignMask1405 = sub i64 %cusan_alignMask1404, 1, !dbg !1202
  %cusan_alignMask1406 = xor i64 %cusan_alignMask1405, -1, !dbg !1202
  %cusan_alignedPtrInt1407 = and i64 %cusan_rawPtrInt1391, %cusan_alignMask1406, !dbg !1202
  %cusan_alignedPtr1408 = inttoptr i64 %cusan_alignedPtrInt1407 to ptr, !dbg !1202
  %cusan_exactSize1409 = load i64, ptr %cusan_alignedPtr1408, align 8, !dbg !1202
  %cusan_bound1410 = add i64 %cusan_rawPtrInt1391, 4, !dbg !1202
  %cusan_sizeBound1411 = add i64 %cusan_alignedPtrInt1407, %cusan_exactSize1409, !dbg !1202
  %cusan_isInvalid1412 = icmp ugt i64 %cusan_bound1410, %cusan_sizeBound1411, !dbg !1202
  %cusan_accessOff1413 = sub i64 %cusan_rawPtrInt1391, %cusan_alignedPtrInt1407, !dbg !1202
  %cusan_isInvalidLeft1414 = icmp slt i64 %cusan_accessOff1413, 8, !dbg !1202
  %cusan_isInvalid1415 = or i1 %cusan_isInvalid1412, %cusan_isInvalidLeft1414, !dbg !1202
  %cusan_isInvalidFinal1416 = or i1 %cusan_isInvalid1415, %cusan_isInvalidPtr1390, !dbg !1202
  %cusan_isInvalidOrEpoch1417 = or i1 %cusan_isInvalidFinal1416, %cusan_isEpochInvalidOrPtr1401, !dbg !1202
  br i1 %cusan_isInvalidOrEpoch1417, label %cusan_warn1418, label %mem.cont1419, !dbg !1202, !prof !15

mem.cont1419:                                     ; preds = %cusan_warn1418, %mem.cont1388
  %418 = load float, ptr %cusan_rawPtr1392, align 4, !dbg !1202, !tbaa !22, !cusan_instrumented !13
  %419 = fmul contract float %416, %418, !dbg !1203
  %420 = fadd contract float %410, %419, !dbg !1204
  br label %421, !dbg !1197

421:                                              ; preds = %mem.cont1419, %.loopexit, %399
  %422 = phi i64 [ %400, %399 ], [ %406, %.loopexit ], [ %406, %mem.cont1419 ], !dbg !1197
  %423 = phi float [ 0.000000e+00, %399 ], [ %408, %.loopexit ], [ %420, %mem.cont1419 ], !dbg !1188
  %424 = getelementptr inbounds float, ptr %cusan_newGEP170, i64 %422, !dbg !1197
  %cusan_origPtrInt443 = ptrtoint ptr %cusan_newGEP170 to i64, !dbg !1205
  %cusan_gepPtrInt444 = ptrtoint ptr %424 to i64, !dbg !1205
  %cusan_isLocalShifted445 = lshr i64 %cusan_origPtrInt443, 48, !dbg !1205
  %cusan_isLocal446 = and i64 %cusan_isLocalShifted445, 1, !dbg !1205
  %cusan_dynOff447 = mul i64 %cusan_isLocal446, 8, !dbg !1205
  %cusan_dynOff448 = add i64 %cusan_dynOff447, 41, !dbg !1205
  %cusan_tagPart449 = lshr i64 %cusan_origPtrInt443, %cusan_dynOff448, !dbg !1205
  %cusan_tag450 = and i64 %cusan_tagPart449, 63, !dbg !1205
  %cusan_shiftBaseSize451 = add i64 %cusan_tag450, 3, !dbg !1205
  %cusan_leastBits452 = xor i64 %cusan_origPtrInt443, %cusan_gepPtrInt444, !dbg !1205
  %cusan_isInvalid453 = lshr i64 %cusan_leastBits452, %cusan_shiftBaseSize451, !dbg !1205
  %cusan_isInvalidCmp454 = icmp ugt i64 %cusan_isInvalid453, 0, !dbg !1205
  %cusan_isInvalidZExt455 = zext i1 %cusan_isInvalidCmp454 to i64, !dbg !1205
  %cusan_isInvalidShifted456 = shl i64 %cusan_isInvalidZExt455, 63, !dbg !1205
  %cusan_newGEPInt457 = or i64 %cusan_gepPtrInt444, %cusan_isInvalidShifted456, !dbg !1205
  %cusan_newGEP458 = inttoptr i64 %cusan_newGEPInt457 to ptr, !dbg !1205
  %cusan_ptrInt1420 = ptrtoint ptr %cusan_newGEP458 to i64, !dbg !1205
  %cusan_isInvalidPtr1421 = icmp uge i64 %cusan_ptrInt1420, -9223372036854775808, !dbg !1205
  %cusan_rawPtrInt1422 = and i64 %cusan_ptrInt1420, -1152640029630136321, !dbg !1205
  %cusan_rawPtr1423 = inttoptr i64 %cusan_rawPtrInt1422 to ptr, !dbg !1205
  %cusan_isLocalShifted1424 = lshr i64 %cusan_ptrInt1420, 48, !dbg !1205
  %cusan_isLocal1425 = and i64 %cusan_isLocalShifted1424, 1, !dbg !1205
  %cusan_dynOff1426 = mul i64 %cusan_isLocal1425, 8, !dbg !1205
  %cusan_dynOff1427 = add i64 %cusan_dynOff1426, 41, !dbg !1205
  %cusan_ptrEpoch1428 = lshr i64 %cusan_ptrInt1420, 54, !dbg !1205
  %cusan_ptrEpochCast1429 = trunc i64 %cusan_ptrEpoch1428 to i8, !dbg !1205
  %cusan_isEpochInvalid1430 = icmp ugt i8 %cusan_ptrEpochCast1429, %cusan_epochRem, !dbg !1205
  %cusan_isLocali11431 = trunc i64 %cusan_isLocal1425 to i1, !dbg !1205
  %cusan_isEpochInvalidOrPtr1432 = and i1 %cusan_isEpochInvalid1430, %cusan_isLocali11431, !dbg !1205
  %cusan_tagPart1433 = lshr i64 %cusan_ptrInt1420, %cusan_dynOff1427, !dbg !1205
  %cusan_tag1434 = and i64 %cusan_tagPart1433, 63, !dbg !1205
  %cusan_alignMask1435 = shl i64 8, %cusan_tag1434, !dbg !1205
  %cusan_alignMask1436 = sub i64 %cusan_alignMask1435, 1, !dbg !1205
  %cusan_alignMask1437 = xor i64 %cusan_alignMask1436, -1, !dbg !1205
  %cusan_alignedPtrInt1438 = and i64 %cusan_rawPtrInt1422, %cusan_alignMask1437, !dbg !1205
  %cusan_alignedPtr1439 = inttoptr i64 %cusan_alignedPtrInt1438 to ptr, !dbg !1205
  %cusan_exactSize1440 = load i64, ptr %cusan_alignedPtr1439, align 8, !dbg !1205
  %cusan_bound1441 = add i64 %cusan_rawPtrInt1422, 4, !dbg !1205
  %cusan_sizeBound1442 = add i64 %cusan_alignedPtrInt1438, %cusan_exactSize1440, !dbg !1205
  %cusan_isInvalid1443 = icmp ugt i64 %cusan_bound1441, %cusan_sizeBound1442, !dbg !1205
  %cusan_accessOff1444 = sub i64 %cusan_rawPtrInt1422, %cusan_alignedPtrInt1438, !dbg !1205
  %cusan_isInvalidLeft1445 = icmp slt i64 %cusan_accessOff1444, 8, !dbg !1205
  %cusan_isInvalid1446 = or i1 %cusan_isInvalid1443, %cusan_isInvalidLeft1445, !dbg !1205
  %cusan_isInvalidFinal1447 = or i1 %cusan_isInvalid1446, %cusan_isInvalidPtr1421, !dbg !1205
  %cusan_isInvalidOrEpoch1448 = or i1 %cusan_isInvalidFinal1447, %cusan_isEpochInvalidOrPtr1432, !dbg !1205
  br i1 %cusan_isInvalidOrEpoch1448, label %cusan_warn1449, label %mem.cont1450, !dbg !1205, !prof !15

mem.cont1450:                                     ; preds = %cusan_warn1449, %421
  store float %423, ptr %cusan_rawPtr1423, align 4, !dbg !1205, !tbaa !22, !cusan_instrumented !13
  %425 = add i32 %398, %50, !dbg !1206
  %426 = icmp slt i32 %425, %9, !dbg !1174
  br i1 %426, label %397, label %.loopexit6.loopexit, !dbg !1175, !llvm.loop !1207

.preheader:                                       ; preds = %.preheader.preheader, %mem.cont1574
  %427 = phi i32 [ %448, %mem.cont1574 ], [ 0, %.preheader.preheader ]
  %428 = phi float [ %447, %mem.cont1574 ], [ 0.000000e+00, %.preheader.preheader ]
  %429 = mul nsw i32 %427, %7, !dbg !1199
  %430 = sext i32 %429 to i64, !dbg !1200
  %431 = zext nneg i32 %427 to i64, !dbg !1201
  %432 = getelementptr inbounds nuw float, ptr %30, i64 %431, !dbg !1201
  %cusan_origPtrInt459 = ptrtoint ptr %30 to i64, !dbg !1201
  %cusan_gepPtrInt460 = ptrtoint ptr %432 to i64, !dbg !1201
  %cusan_isLocalShifted461 = lshr i64 %cusan_origPtrInt459, 48, !dbg !1201
  %cusan_isLocal462 = and i64 %cusan_isLocalShifted461, 1, !dbg !1201
  %cusan_dynOff463 = mul i64 %cusan_isLocal462, 8, !dbg !1201
  %cusan_dynOff464 = add i64 %cusan_dynOff463, 41, !dbg !1201
  %cusan_tagPart465 = lshr i64 %cusan_origPtrInt459, %cusan_dynOff464, !dbg !1201
  %cusan_tag466 = and i64 %cusan_tagPart465, 63, !dbg !1201
  %cusan_shiftBaseSize467 = add i64 %cusan_tag466, 3, !dbg !1201
  %cusan_leastBits468 = xor i64 %cusan_origPtrInt459, %cusan_gepPtrInt460, !dbg !1201
  %cusan_isInvalid469 = lshr i64 %cusan_leastBits468, %cusan_shiftBaseSize467, !dbg !1201
  %cusan_isInvalidCmp470 = icmp ugt i64 %cusan_isInvalid469, 0, !dbg !1201
  %cusan_isInvalidZExt471 = zext i1 %cusan_isInvalidCmp470 to i64, !dbg !1201
  %cusan_isInvalidShifted472 = shl i64 %cusan_isInvalidZExt471, 63, !dbg !1201
  %cusan_newGEPInt473 = or i64 %cusan_gepPtrInt460, %cusan_isInvalidShifted472, !dbg !1201
  %cusan_newGEP474 = inttoptr i64 %cusan_newGEPInt473 to ptr, !dbg !1201
  %cusan_ptrInt1451 = ptrtoint ptr %cusan_newGEP474 to i64, !dbg !1201
  %cusan_isInvalidPtr1452 = icmp uge i64 %cusan_ptrInt1451, -9223372036854775808, !dbg !1201
  %cusan_rawPtrInt1453 = and i64 %cusan_ptrInt1451, -1152640029630136321, !dbg !1201
  %cusan_rawPtr1454 = inttoptr i64 %cusan_rawPtrInt1453 to ptr, !dbg !1201
  %cusan_isLocalShifted1455 = lshr i64 %cusan_ptrInt1451, 48, !dbg !1201
  %cusan_isLocal1456 = and i64 %cusan_isLocalShifted1455, 1, !dbg !1201
  %cusan_dynOff1457 = mul i64 %cusan_isLocal1456, 8, !dbg !1201
  %cusan_dynOff1458 = add i64 %cusan_dynOff1457, 41, !dbg !1201
  %cusan_ptrEpoch1459 = lshr i64 %cusan_ptrInt1451, 54, !dbg !1201
  %cusan_ptrEpochCast1460 = trunc i64 %cusan_ptrEpoch1459 to i8, !dbg !1201
  %cusan_isEpochInvalid1461 = icmp ugt i8 %cusan_ptrEpochCast1460, %cusan_epochRem, !dbg !1201
  %cusan_isLocali11462 = trunc i64 %cusan_isLocal1456 to i1, !dbg !1201
  %cusan_isEpochInvalidOrPtr1463 = and i1 %cusan_isEpochInvalid1461, %cusan_isLocali11462, !dbg !1201
  %cusan_tagPart1464 = lshr i64 %cusan_ptrInt1451, %cusan_dynOff1458, !dbg !1201
  %cusan_tag1465 = and i64 %cusan_tagPart1464, 63, !dbg !1201
  %cusan_alignMask1466 = shl i64 8, %cusan_tag1465, !dbg !1201
  %cusan_alignMask1467 = sub i64 %cusan_alignMask1466, 1, !dbg !1201
  %cusan_alignMask1468 = xor i64 %cusan_alignMask1467, -1, !dbg !1201
  %cusan_alignedPtrInt1469 = and i64 %cusan_rawPtrInt1453, %cusan_alignMask1468, !dbg !1201
  %cusan_alignedPtr1470 = inttoptr i64 %cusan_alignedPtrInt1469 to ptr, !dbg !1201
  %cusan_exactSize1471 = load i64, ptr %cusan_alignedPtr1470, align 8, !dbg !1201
  %cusan_bound1472 = add i64 %cusan_rawPtrInt1453, 4, !dbg !1201
  %cusan_sizeBound1473 = add i64 %cusan_alignedPtrInt1469, %cusan_exactSize1471, !dbg !1201
  %cusan_isInvalid1474 = icmp ugt i64 %cusan_bound1472, %cusan_sizeBound1473, !dbg !1201
  %cusan_accessOff1475 = sub i64 %cusan_rawPtrInt1453, %cusan_alignedPtrInt1469, !dbg !1201
  %cusan_isInvalidLeft1476 = icmp slt i64 %cusan_accessOff1475, 8, !dbg !1201
  %cusan_isInvalid1477 = or i1 %cusan_isInvalid1474, %cusan_isInvalidLeft1476, !dbg !1201
  %cusan_isInvalidFinal1478 = or i1 %cusan_isInvalid1477, %cusan_isInvalidPtr1452, !dbg !1201
  %cusan_isInvalidOrEpoch1479 = or i1 %cusan_isInvalidFinal1478, %cusan_isEpochInvalidOrPtr1463, !dbg !1201
  br i1 %cusan_isInvalidOrEpoch1479, label %cusan_warn1480, label %mem.cont1481, !dbg !1201, !prof !15

mem.cont1481:                                     ; preds = %cusan_warn1480, %.preheader
  %433 = load float, ptr %cusan_rawPtr1454, align 4, !dbg !1201, !tbaa !22, !cusan_instrumented !13
  %434 = getelementptr float, ptr %407, i64 %430, !dbg !1202
  %cusan_origPtrInt475 = ptrtoint ptr %407 to i64, !dbg !1202
  %cusan_gepPtrInt476 = ptrtoint ptr %434 to i64, !dbg !1202
  %cusan_isLocalShifted477 = lshr i64 %cusan_origPtrInt475, 48, !dbg !1202
  %cusan_isLocal478 = and i64 %cusan_isLocalShifted477, 1, !dbg !1202
  %cusan_dynOff479 = mul i64 %cusan_isLocal478, 8, !dbg !1202
  %cusan_dynOff480 = add i64 %cusan_dynOff479, 41, !dbg !1202
  %cusan_tagPart481 = lshr i64 %cusan_origPtrInt475, %cusan_dynOff480, !dbg !1202
  %cusan_tag482 = and i64 %cusan_tagPart481, 63, !dbg !1202
  %cusan_shiftBaseSize483 = add i64 %cusan_tag482, 3, !dbg !1202
  %cusan_leastBits484 = xor i64 %cusan_origPtrInt475, %cusan_gepPtrInt476, !dbg !1202
  %cusan_isInvalid485 = lshr i64 %cusan_leastBits484, %cusan_shiftBaseSize483, !dbg !1202
  %cusan_isInvalidCmp486 = icmp ugt i64 %cusan_isInvalid485, 0, !dbg !1202
  %cusan_isInvalidZExt487 = zext i1 %cusan_isInvalidCmp486 to i64, !dbg !1202
  %cusan_isInvalidShifted488 = shl i64 %cusan_isInvalidZExt487, 63, !dbg !1202
  %cusan_newGEPInt489 = or i64 %cusan_gepPtrInt476, %cusan_isInvalidShifted488, !dbg !1202
  %cusan_newGEP490 = inttoptr i64 %cusan_newGEPInt489 to ptr, !dbg !1202
  %cusan_ptrInt1482 = ptrtoint ptr %cusan_newGEP490 to i64, !dbg !1202
  %cusan_isInvalidPtr1483 = icmp uge i64 %cusan_ptrInt1482, -9223372036854775808, !dbg !1202
  %cusan_rawPtrInt1484 = and i64 %cusan_ptrInt1482, -1152640029630136321, !dbg !1202
  %cusan_rawPtr1485 = inttoptr i64 %cusan_rawPtrInt1484 to ptr, !dbg !1202
  %cusan_isLocalShifted1486 = lshr i64 %cusan_ptrInt1482, 48, !dbg !1202
  %cusan_isLocal1487 = and i64 %cusan_isLocalShifted1486, 1, !dbg !1202
  %cusan_dynOff1488 = mul i64 %cusan_isLocal1487, 8, !dbg !1202
  %cusan_dynOff1489 = add i64 %cusan_dynOff1488, 41, !dbg !1202
  %cusan_ptrEpoch1490 = lshr i64 %cusan_ptrInt1482, 54, !dbg !1202
  %cusan_ptrEpochCast1491 = trunc i64 %cusan_ptrEpoch1490 to i8, !dbg !1202
  %cusan_isEpochInvalid1492 = icmp ugt i8 %cusan_ptrEpochCast1491, %cusan_epochRem, !dbg !1202
  %cusan_isLocali11493 = trunc i64 %cusan_isLocal1487 to i1, !dbg !1202
  %cusan_isEpochInvalidOrPtr1494 = and i1 %cusan_isEpochInvalid1492, %cusan_isLocali11493, !dbg !1202
  %cusan_tagPart1495 = lshr i64 %cusan_ptrInt1482, %cusan_dynOff1489, !dbg !1202
  %cusan_tag1496 = and i64 %cusan_tagPart1495, 63, !dbg !1202
  %cusan_alignMask1497 = shl i64 8, %cusan_tag1496, !dbg !1202
  %cusan_alignMask1498 = sub i64 %cusan_alignMask1497, 1, !dbg !1202
  %cusan_alignMask1499 = xor i64 %cusan_alignMask1498, -1, !dbg !1202
  %cusan_alignedPtrInt1500 = and i64 %cusan_rawPtrInt1484, %cusan_alignMask1499, !dbg !1202
  %cusan_alignedPtr1501 = inttoptr i64 %cusan_alignedPtrInt1500 to ptr, !dbg !1202
  %cusan_exactSize1502 = load i64, ptr %cusan_alignedPtr1501, align 8, !dbg !1202
  %cusan_bound1503 = add i64 %cusan_rawPtrInt1484, 4, !dbg !1202
  %cusan_sizeBound1504 = add i64 %cusan_alignedPtrInt1500, %cusan_exactSize1502, !dbg !1202
  %cusan_isInvalid1505 = icmp ugt i64 %cusan_bound1503, %cusan_sizeBound1504, !dbg !1202
  %cusan_accessOff1506 = sub i64 %cusan_rawPtrInt1484, %cusan_alignedPtrInt1500, !dbg !1202
  %cusan_isInvalidLeft1507 = icmp slt i64 %cusan_accessOff1506, 8, !dbg !1202
  %cusan_isInvalid1508 = or i1 %cusan_isInvalid1505, %cusan_isInvalidLeft1507, !dbg !1202
  %cusan_isInvalidFinal1509 = or i1 %cusan_isInvalid1508, %cusan_isInvalidPtr1483, !dbg !1202
  %cusan_isInvalidOrEpoch1510 = or i1 %cusan_isInvalidFinal1509, %cusan_isEpochInvalidOrPtr1494, !dbg !1202
  br i1 %cusan_isInvalidOrEpoch1510, label %cusan_warn1511, label %mem.cont1512, !dbg !1202, !prof !15

mem.cont1512:                                     ; preds = %cusan_warn1511, %mem.cont1481
  %435 = load float, ptr %cusan_rawPtr1485, align 4, !dbg !1202, !tbaa !22, !cusan_instrumented !13
  %436 = fmul contract float %433, %435, !dbg !1203
  %437 = fadd contract float %428, %436, !dbg !1204
  %438 = or disjoint i32 %427, 1, !dbg !1209
  %439 = mul nsw i32 %438, %7, !dbg !1199
  %440 = sext i32 %439 to i64, !dbg !1200
  %441 = zext nneg i32 %438 to i64, !dbg !1201
  %442 = getelementptr inbounds nuw float, ptr %cusan_newGEP58, i64 %441, !dbg !1201
  %cusan_origPtrInt491 = ptrtoint ptr %cusan_newGEP58 to i64, !dbg !1201
  %cusan_gepPtrInt492 = ptrtoint ptr %442 to i64, !dbg !1201
  %cusan_isLocalShifted493 = lshr i64 %cusan_origPtrInt491, 48, !dbg !1201
  %cusan_isLocal494 = and i64 %cusan_isLocalShifted493, 1, !dbg !1201
  %cusan_dynOff495 = mul i64 %cusan_isLocal494, 8, !dbg !1201
  %cusan_dynOff496 = add i64 %cusan_dynOff495, 41, !dbg !1201
  %cusan_tagPart497 = lshr i64 %cusan_origPtrInt491, %cusan_dynOff496, !dbg !1201
  %cusan_tag498 = and i64 %cusan_tagPart497, 63, !dbg !1201
  %cusan_shiftBaseSize499 = add i64 %cusan_tag498, 3, !dbg !1201
  %cusan_leastBits500 = xor i64 %cusan_origPtrInt491, %cusan_gepPtrInt492, !dbg !1201
  %cusan_isInvalid501 = lshr i64 %cusan_leastBits500, %cusan_shiftBaseSize499, !dbg !1201
  %cusan_isInvalidCmp502 = icmp ugt i64 %cusan_isInvalid501, 0, !dbg !1201
  %cusan_isInvalidZExt503 = zext i1 %cusan_isInvalidCmp502 to i64, !dbg !1201
  %cusan_isInvalidShifted504 = shl i64 %cusan_isInvalidZExt503, 63, !dbg !1201
  %cusan_newGEPInt505 = or i64 %cusan_gepPtrInt492, %cusan_isInvalidShifted504, !dbg !1201
  %cusan_newGEP506 = inttoptr i64 %cusan_newGEPInt505 to ptr, !dbg !1201
  %cusan_ptrInt1513 = ptrtoint ptr %cusan_newGEP506 to i64, !dbg !1201
  %cusan_isInvalidPtr1514 = icmp uge i64 %cusan_ptrInt1513, -9223372036854775808, !dbg !1201
  %cusan_rawPtrInt1515 = and i64 %cusan_ptrInt1513, -1152640029630136321, !dbg !1201
  %cusan_rawPtr1516 = inttoptr i64 %cusan_rawPtrInt1515 to ptr, !dbg !1201
  %cusan_isLocalShifted1517 = lshr i64 %cusan_ptrInt1513, 48, !dbg !1201
  %cusan_isLocal1518 = and i64 %cusan_isLocalShifted1517, 1, !dbg !1201
  %cusan_dynOff1519 = mul i64 %cusan_isLocal1518, 8, !dbg !1201
  %cusan_dynOff1520 = add i64 %cusan_dynOff1519, 41, !dbg !1201
  %cusan_ptrEpoch1521 = lshr i64 %cusan_ptrInt1513, 54, !dbg !1201
  %cusan_ptrEpochCast1522 = trunc i64 %cusan_ptrEpoch1521 to i8, !dbg !1201
  %cusan_isEpochInvalid1523 = icmp ugt i8 %cusan_ptrEpochCast1522, %cusan_epochRem, !dbg !1201
  %cusan_isLocali11524 = trunc i64 %cusan_isLocal1518 to i1, !dbg !1201
  %cusan_isEpochInvalidOrPtr1525 = and i1 %cusan_isEpochInvalid1523, %cusan_isLocali11524, !dbg !1201
  %cusan_tagPart1526 = lshr i64 %cusan_ptrInt1513, %cusan_dynOff1520, !dbg !1201
  %cusan_tag1527 = and i64 %cusan_tagPart1526, 63, !dbg !1201
  %cusan_alignMask1528 = shl i64 8, %cusan_tag1527, !dbg !1201
  %cusan_alignMask1529 = sub i64 %cusan_alignMask1528, 1, !dbg !1201
  %cusan_alignMask1530 = xor i64 %cusan_alignMask1529, -1, !dbg !1201
  %cusan_alignedPtrInt1531 = and i64 %cusan_rawPtrInt1515, %cusan_alignMask1530, !dbg !1201
  %cusan_alignedPtr1532 = inttoptr i64 %cusan_alignedPtrInt1531 to ptr, !dbg !1201
  %cusan_exactSize1533 = load i64, ptr %cusan_alignedPtr1532, align 8, !dbg !1201
  %cusan_bound1534 = add i64 %cusan_rawPtrInt1515, 4, !dbg !1201
  %cusan_sizeBound1535 = add i64 %cusan_alignedPtrInt1531, %cusan_exactSize1533, !dbg !1201
  %cusan_isInvalid1536 = icmp ugt i64 %cusan_bound1534, %cusan_sizeBound1535, !dbg !1201
  %cusan_accessOff1537 = sub i64 %cusan_rawPtrInt1515, %cusan_alignedPtrInt1531, !dbg !1201
  %cusan_isInvalidLeft1538 = icmp slt i64 %cusan_accessOff1537, 8, !dbg !1201
  %cusan_isInvalid1539 = or i1 %cusan_isInvalid1536, %cusan_isInvalidLeft1538, !dbg !1201
  %cusan_isInvalidFinal1540 = or i1 %cusan_isInvalid1539, %cusan_isInvalidPtr1514, !dbg !1201
  %cusan_isInvalidOrEpoch1541 = or i1 %cusan_isInvalidFinal1540, %cusan_isEpochInvalidOrPtr1525, !dbg !1201
  br i1 %cusan_isInvalidOrEpoch1541, label %cusan_warn1542, label %mem.cont1543, !dbg !1201, !prof !15

mem.cont1543:                                     ; preds = %cusan_warn1542, %mem.cont1512
  %443 = load float, ptr %cusan_rawPtr1516, align 4, !dbg !1201, !tbaa !22, !cusan_instrumented !13
  %444 = getelementptr float, ptr %cusan_newGEP410, i64 %440, !dbg !1202
  %cusan_origPtrInt507 = ptrtoint ptr %cusan_newGEP410 to i64, !dbg !1202
  %cusan_gepPtrInt508 = ptrtoint ptr %444 to i64, !dbg !1202
  %cusan_isLocalShifted509 = lshr i64 %cusan_origPtrInt507, 48, !dbg !1202
  %cusan_isLocal510 = and i64 %cusan_isLocalShifted509, 1, !dbg !1202
  %cusan_dynOff511 = mul i64 %cusan_isLocal510, 8, !dbg !1202
  %cusan_dynOff512 = add i64 %cusan_dynOff511, 41, !dbg !1202
  %cusan_tagPart513 = lshr i64 %cusan_origPtrInt507, %cusan_dynOff512, !dbg !1202
  %cusan_tag514 = and i64 %cusan_tagPart513, 63, !dbg !1202
  %cusan_shiftBaseSize515 = add i64 %cusan_tag514, 3, !dbg !1202
  %cusan_leastBits516 = xor i64 %cusan_origPtrInt507, %cusan_gepPtrInt508, !dbg !1202
  %cusan_isInvalid517 = lshr i64 %cusan_leastBits516, %cusan_shiftBaseSize515, !dbg !1202
  %cusan_isInvalidCmp518 = icmp ugt i64 %cusan_isInvalid517, 0, !dbg !1202
  %cusan_isInvalidZExt519 = zext i1 %cusan_isInvalidCmp518 to i64, !dbg !1202
  %cusan_isInvalidShifted520 = shl i64 %cusan_isInvalidZExt519, 63, !dbg !1202
  %cusan_newGEPInt521 = or i64 %cusan_gepPtrInt508, %cusan_isInvalidShifted520, !dbg !1202
  %cusan_newGEP522 = inttoptr i64 %cusan_newGEPInt521 to ptr, !dbg !1202
  %cusan_ptrInt1544 = ptrtoint ptr %cusan_newGEP522 to i64, !dbg !1202
  %cusan_isInvalidPtr1545 = icmp uge i64 %cusan_ptrInt1544, -9223372036854775808, !dbg !1202
  %cusan_rawPtrInt1546 = and i64 %cusan_ptrInt1544, -1152640029630136321, !dbg !1202
  %cusan_rawPtr1547 = inttoptr i64 %cusan_rawPtrInt1546 to ptr, !dbg !1202
  %cusan_isLocalShifted1548 = lshr i64 %cusan_ptrInt1544, 48, !dbg !1202
  %cusan_isLocal1549 = and i64 %cusan_isLocalShifted1548, 1, !dbg !1202
  %cusan_dynOff1550 = mul i64 %cusan_isLocal1549, 8, !dbg !1202
  %cusan_dynOff1551 = add i64 %cusan_dynOff1550, 41, !dbg !1202
  %cusan_ptrEpoch1552 = lshr i64 %cusan_ptrInt1544, 54, !dbg !1202
  %cusan_ptrEpochCast1553 = trunc i64 %cusan_ptrEpoch1552 to i8, !dbg !1202
  %cusan_isEpochInvalid1554 = icmp ugt i8 %cusan_ptrEpochCast1553, %cusan_epochRem, !dbg !1202
  %cusan_isLocali11555 = trunc i64 %cusan_isLocal1549 to i1, !dbg !1202
  %cusan_isEpochInvalidOrPtr1556 = and i1 %cusan_isEpochInvalid1554, %cusan_isLocali11555, !dbg !1202
  %cusan_tagPart1557 = lshr i64 %cusan_ptrInt1544, %cusan_dynOff1551, !dbg !1202
  %cusan_tag1558 = and i64 %cusan_tagPart1557, 63, !dbg !1202
  %cusan_alignMask1559 = shl i64 8, %cusan_tag1558, !dbg !1202
  %cusan_alignMask1560 = sub i64 %cusan_alignMask1559, 1, !dbg !1202
  %cusan_alignMask1561 = xor i64 %cusan_alignMask1560, -1, !dbg !1202
  %cusan_alignedPtrInt1562 = and i64 %cusan_rawPtrInt1546, %cusan_alignMask1561, !dbg !1202
  %cusan_alignedPtr1563 = inttoptr i64 %cusan_alignedPtrInt1562 to ptr, !dbg !1202
  %cusan_exactSize1564 = load i64, ptr %cusan_alignedPtr1563, align 8, !dbg !1202
  %cusan_bound1565 = add i64 %cusan_rawPtrInt1546, 4, !dbg !1202
  %cusan_sizeBound1566 = add i64 %cusan_alignedPtrInt1562, %cusan_exactSize1564, !dbg !1202
  %cusan_isInvalid1567 = icmp ugt i64 %cusan_bound1565, %cusan_sizeBound1566, !dbg !1202
  %cusan_accessOff1568 = sub i64 %cusan_rawPtrInt1546, %cusan_alignedPtrInt1562, !dbg !1202
  %cusan_isInvalidLeft1569 = icmp slt i64 %cusan_accessOff1568, 8, !dbg !1202
  %cusan_isInvalid1570 = or i1 %cusan_isInvalid1567, %cusan_isInvalidLeft1569, !dbg !1202
  %cusan_isInvalidFinal1571 = or i1 %cusan_isInvalid1570, %cusan_isInvalidPtr1545, !dbg !1202
  %cusan_isInvalidOrEpoch1572 = or i1 %cusan_isInvalidFinal1571, %cusan_isEpochInvalidOrPtr1556, !dbg !1202
  br i1 %cusan_isInvalidOrEpoch1572, label %cusan_warn1573, label %mem.cont1574, !dbg !1202, !prof !15

mem.cont1574:                                     ; preds = %cusan_warn1573, %mem.cont1543
  %445 = load float, ptr %cusan_rawPtr1547, align 4, !dbg !1202, !tbaa !22, !cusan_instrumented !13
  %446 = fmul contract float %443, %445, !dbg !1203
  %447 = fadd contract float %437, %446, !dbg !1204
  %448 = add nuw i32 %427, 2, !dbg !1209
  %449 = icmp eq i32 %448, %328, !dbg !1196
  br i1 %449, label %.loopexit.loopexit, label %.preheader, !dbg !1196, !llvm.loop !1210

cusan_warn:                                       ; preds = %11
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !766, !cusan_instrumented !13
  br label %mem.cont, !dbg !766

cusan_warn536:                                    ; preds = %51
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !786, !cusan_instrumented !13
  br label %mem.cont537, !dbg !786

cusan_warn543:                                    ; preds = %99
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !848, !cusan_instrumented !13
  br label %mem.cont544, !dbg !848

cusan_warn548:                                    ; preds = %104
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !854, !cusan_instrumented !13
  br label %mem.cont549, !dbg !854

cusan_warn553:                                    ; preds = %mem.cont549
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !858, !cusan_instrumented !13
  br label %mem.cont554, !dbg !858

cusan_warn558:                                    ; preds = %mem.cont554
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !862, !cusan_instrumented !13
  br label %mem.cont559, !dbg !862

cusan_warn563:                                    ; preds = %mem.cont559
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !866, !cusan_instrumented !13
  br label %mem.cont564, !dbg !866

cusan_warn568:                                    ; preds = %mem.cont564
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !870, !cusan_instrumented !13
  br label %mem.cont569, !dbg !870

cusan_warn573:                                    ; preds = %mem.cont569
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !874, !cusan_instrumented !13
  br label %mem.cont574, !dbg !874

cusan_warn578:                                    ; preds = %mem.cont574
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !878, !cusan_instrumented !13
  br label %mem.cont579, !dbg !878

cusan_warn583:                                    ; preds = %mem.cont579
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !882, !cusan_instrumented !13
  br label %mem.cont584, !dbg !882

cusan_warn588:                                    ; preds = %mem.cont584
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !886, !cusan_instrumented !13
  br label %mem.cont589, !dbg !886

cusan_warn593:                                    ; preds = %mem.cont589
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !890, !cusan_instrumented !13
  br label %mem.cont594, !dbg !890

cusan_warn598:                                    ; preds = %mem.cont594
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !894, !cusan_instrumented !13
  br label %mem.cont599, !dbg !894

cusan_warn603:                                    ; preds = %mem.cont599
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !898, !cusan_instrumented !13
  br label %mem.cont604, !dbg !898

cusan_warn608:                                    ; preds = %mem.cont604
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !902, !cusan_instrumented !13
  br label %mem.cont609, !dbg !902

cusan_warn613:                                    ; preds = %mem.cont609
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !906, !cusan_instrumented !13
  br label %mem.cont614, !dbg !906

cusan_warn618:                                    ; preds = %mem.cont614
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !910, !cusan_instrumented !13
  br label %mem.cont619, !dbg !910

cusan_warn623:                                    ; preds = %mem.cont619
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !914, !cusan_instrumented !13
  br label %mem.cont624, !dbg !914

cusan_warn628:                                    ; preds = %mem.cont624
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !918, !cusan_instrumented !13
  br label %mem.cont629, !dbg !918

cusan_warn633:                                    ; preds = %mem.cont629
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !922, !cusan_instrumented !13
  br label %mem.cont634, !dbg !922

cusan_warn638:                                    ; preds = %mem.cont634
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !926, !cusan_instrumented !13
  br label %mem.cont639, !dbg !926

cusan_warn643:                                    ; preds = %mem.cont639
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !930, !cusan_instrumented !13
  br label %mem.cont644, !dbg !930

cusan_warn648:                                    ; preds = %mem.cont644
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !934, !cusan_instrumented !13
  br label %mem.cont649, !dbg !934

cusan_warn653:                                    ; preds = %mem.cont649
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !938, !cusan_instrumented !13
  br label %mem.cont654, !dbg !938

cusan_warn658:                                    ; preds = %mem.cont654
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !942, !cusan_instrumented !13
  br label %mem.cont659, !dbg !942

cusan_warn663:                                    ; preds = %mem.cont659
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !946, !cusan_instrumented !13
  br label %mem.cont664, !dbg !946

cusan_warn668:                                    ; preds = %mem.cont664
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !950, !cusan_instrumented !13
  br label %mem.cont669, !dbg !950

cusan_warn673:                                    ; preds = %mem.cont669
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !954, !cusan_instrumented !13
  br label %mem.cont674, !dbg !954

cusan_warn678:                                    ; preds = %mem.cont674
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !958, !cusan_instrumented !13
  br label %mem.cont679, !dbg !958

cusan_warn683:                                    ; preds = %mem.cont679
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !962, !cusan_instrumented !13
  br label %mem.cont684, !dbg !962

cusan_warn688:                                    ; preds = %mem.cont684
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !966, !cusan_instrumented !13
  br label %mem.cont689, !dbg !966

cusan_warn693:                                    ; preds = %mem.cont689
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !970, !cusan_instrumented !13
  br label %mem.cont694, !dbg !970

cusan_warn698:                                    ; preds = %mem.cont694
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !974, !cusan_instrumented !13
  br label %mem.cont699, !dbg !974

cusan_warn729:                                    ; preds = %.preheader11
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !980, !cusan_instrumented !13
  br label %mem.cont730, !dbg !980

cusan_warn736:                                    ; preds = %220
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1019, !cusan_instrumented !13
  br label %mem.cont737, !dbg !1019

cusan_warn741:                                    ; preds = %224
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1025, !cusan_instrumented !13
  br label %mem.cont742, !dbg !1025

cusan_warn746:                                    ; preds = %mem.cont742
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1029, !cusan_instrumented !13
  br label %mem.cont747, !dbg !1029

cusan_warn751:                                    ; preds = %mem.cont747
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1033, !cusan_instrumented !13
  br label %mem.cont752, !dbg !1033

cusan_warn756:                                    ; preds = %mem.cont752
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1037, !cusan_instrumented !13
  br label %mem.cont757, !dbg !1037

cusan_warn761:                                    ; preds = %mem.cont757
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1041, !cusan_instrumented !13
  br label %mem.cont762, !dbg !1041

cusan_warn766:                                    ; preds = %mem.cont762
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1045, !cusan_instrumented !13
  br label %mem.cont767, !dbg !1045

cusan_warn771:                                    ; preds = %mem.cont767
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1049, !cusan_instrumented !13
  br label %mem.cont772, !dbg !1049

cusan_warn776:                                    ; preds = %mem.cont772
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1053, !cusan_instrumented !13
  br label %mem.cont777, !dbg !1053

cusan_warn781:                                    ; preds = %mem.cont777
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1057, !cusan_instrumented !13
  br label %mem.cont782, !dbg !1057

cusan_warn786:                                    ; preds = %mem.cont782
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1061, !cusan_instrumented !13
  br label %mem.cont787, !dbg !1061

cusan_warn791:                                    ; preds = %mem.cont787
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1065, !cusan_instrumented !13
  br label %mem.cont792, !dbg !1065

cusan_warn796:                                    ; preds = %mem.cont792
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1069, !cusan_instrumented !13
  br label %mem.cont797, !dbg !1069

cusan_warn801:                                    ; preds = %mem.cont797
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1073, !cusan_instrumented !13
  br label %mem.cont802, !dbg !1073

cusan_warn806:                                    ; preds = %mem.cont802
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1077, !cusan_instrumented !13
  br label %mem.cont807, !dbg !1077

cusan_warn811:                                    ; preds = %mem.cont807
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1081, !cusan_instrumented !13
  br label %mem.cont812, !dbg !1081

cusan_warn816:                                    ; preds = %mem.cont812
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1085, !cusan_instrumented !13
  br label %mem.cont817, !dbg !1085

cusan_warn821:                                    ; preds = %mem.cont817
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1089, !cusan_instrumented !13
  br label %mem.cont822, !dbg !1089

cusan_warn826:                                    ; preds = %mem.cont822
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1093, !cusan_instrumented !13
  br label %mem.cont827, !dbg !1093

cusan_warn831:                                    ; preds = %mem.cont827
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1097, !cusan_instrumented !13
  br label %mem.cont832, !dbg !1097

cusan_warn836:                                    ; preds = %mem.cont832
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1101, !cusan_instrumented !13
  br label %mem.cont837, !dbg !1101

cusan_warn841:                                    ; preds = %mem.cont837
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1105, !cusan_instrumented !13
  br label %mem.cont842, !dbg !1105

cusan_warn846:                                    ; preds = %mem.cont842
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1109, !cusan_instrumented !13
  br label %mem.cont847, !dbg !1109

cusan_warn851:                                    ; preds = %mem.cont847
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1113, !cusan_instrumented !13
  br label %mem.cont852, !dbg !1113

cusan_warn856:                                    ; preds = %mem.cont852
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1117, !cusan_instrumented !13
  br label %mem.cont857, !dbg !1117

cusan_warn861:                                    ; preds = %mem.cont857
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1121, !cusan_instrumented !13
  br label %mem.cont862, !dbg !1121

cusan_warn866:                                    ; preds = %mem.cont862
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1125, !cusan_instrumented !13
  br label %mem.cont867, !dbg !1125

cusan_warn871:                                    ; preds = %mem.cont867
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1129, !cusan_instrumented !13
  br label %mem.cont872, !dbg !1129

cusan_warn876:                                    ; preds = %mem.cont872
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1133, !cusan_instrumented !13
  br label %mem.cont877, !dbg !1133

cusan_warn881:                                    ; preds = %mem.cont877
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1137, !cusan_instrumented !13
  br label %mem.cont882, !dbg !1137

cusan_warn886:                                    ; preds = %mem.cont882
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1141, !cusan_instrumented !13
  br label %mem.cont887, !dbg !1141

cusan_warn891:                                    ; preds = %mem.cont887
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1145, !cusan_instrumented !13
  br label %mem.cont892, !dbg !1145

cusan_warn922:                                    ; preds = %.preheader9
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1151, !cusan_instrumented !13
  br label %mem.cont923, !dbg !1151

cusan_warn953:                                    ; preds = %mem.cont923
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1155, !cusan_instrumented !13
  br label %mem.cont954, !dbg !1155

cusan_warn984:                                    ; preds = %.preheader7
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1167, !cusan_instrumented !13
  br label %mem.cont985, !dbg !1167

cusan_warn1015:                                   ; preds = %mem.cont985
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1167, !cusan_instrumented !13
  br label %mem.cont1016, !dbg !1167

cusan_warn1046:                                   ; preds = %.preheader13
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1180, !cusan_instrumented !13
  br label %mem.cont1047, !dbg !1180

cusan_warn1077:                                   ; preds = %mem.cont1047
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1181, !cusan_instrumented !13
  br label %mem.cont1078, !dbg !1181

cusan_warn1108:                                   ; preds = %.loopexit14
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1190, !cusan_instrumented !13
  br label %mem.cont1109, !dbg !1190

cusan_warn1139:                                   ; preds = %.preheader15
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1180, !cusan_instrumented !13
  br label %mem.cont1140, !dbg !1180

cusan_warn1170:                                   ; preds = %mem.cont1140
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1181, !cusan_instrumented !13
  br label %mem.cont1171, !dbg !1181

cusan_warn1201:                                   ; preds = %mem.cont1171
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1180, !cusan_instrumented !13
  br label %mem.cont1202, !dbg !1180

cusan_warn1232:                                   ; preds = %mem.cont1202
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1181, !cusan_instrumented !13
  br label %mem.cont1233, !dbg !1181

cusan_warn1263:                                   ; preds = %mem.cont1233
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1180, !cusan_instrumented !13
  br label %mem.cont1264, !dbg !1180

cusan_warn1294:                                   ; preds = %mem.cont1264
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1181, !cusan_instrumented !13
  br label %mem.cont1295, !dbg !1181

cusan_warn1325:                                   ; preds = %mem.cont1295
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1180, !cusan_instrumented !13
  br label %mem.cont1326, !dbg !1180

cusan_warn1356:                                   ; preds = %mem.cont1326
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1181, !cusan_instrumented !13
  br label %mem.cont1357, !dbg !1181

cusan_warn1387:                                   ; preds = %411
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1201, !cusan_instrumented !13
  br label %mem.cont1388, !dbg !1201

cusan_warn1418:                                   ; preds = %mem.cont1388
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1202, !cusan_instrumented !13
  br label %mem.cont1419, !dbg !1202

cusan_warn1449:                                   ; preds = %421
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1205, !cusan_instrumented !13
  br label %mem.cont1450, !dbg !1205

cusan_warn1480:                                   ; preds = %.preheader
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1201, !cusan_instrumented !13
  br label %mem.cont1481, !dbg !1201

cusan_warn1511:                                   ; preds = %mem.cont1481
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1202, !cusan_instrumented !13
  br label %mem.cont1512, !dbg !1202

cusan_warn1542:                                   ; preds = %mem.cont1512
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1201, !cusan_instrumented !13
  br label %mem.cont1543, !dbg !1201

cusan_warn1573:                                   ; preds = %mem.cont1543
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1202, !cusan_instrumented !13
  br label %mem.cont1574, !dbg !1202
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z32f_silu_elementwise_mul_w3_kernelPfS_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #5 !dbg !1212 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1213
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !1213
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !1213
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !1213
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !1213
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !1213
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !1213
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !1213
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !1213
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !1213
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !1213
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !1213
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !1213
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !1213
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !1213
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !1213
  %6 = add i32 %5, %4, !dbg !1213
  %7 = add i32 %cusan_tid_x, %6, !dbg !1213
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !1213
  %9 = mul i32 %cusan_blk_z, %8, !dbg !1213
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !1213
  %11 = add i32 %10, %9, !dbg !1213
  %12 = add i32 %cusan_blk_x, %11, !dbg !1213
  %13 = mul i32 %12, %blockSize, !dbg !1213
  %14 = add i32 %7, %13, !dbg !1213
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !1213
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !1213
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !1213
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !1213
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !1213
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !1213
  %15 = add i64 %cusan_lowerV, 1, !dbg !1213
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !1213
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !1213
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !1213
  %cusan_isInvalid18 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !1213
  br i1 %cusan_isInvalid18, label %cusan_warn, label %mem.cont, !dbg !1213, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !1213
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !1213
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !1213
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !1213
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !1215
  %18 = mul i32 %16, %17, !dbg !1217
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1218
  %20 = add i32 %18, %19, !dbg !1220
  %21 = icmp slt i32 %20, %2, !dbg !1221
  br i1 %21, label %22, label %45, !dbg !1221

22:                                               ; preds = %mem.cont
  %23 = sext i32 %20 to i64, !dbg !1222
  %24 = getelementptr inbounds float, ptr %0, i64 %23, !dbg !1222
  %cusan_origPtrInt = ptrtoint ptr %0 to i64, !dbg !1222
  %cusan_gepPtrInt = ptrtoint ptr %24 to i64, !dbg !1222
  %cusan_isLocalShifted = lshr i64 %cusan_origPtrInt, 48, !dbg !1222
  %cusan_isLocal = and i64 %cusan_isLocalShifted, 1, !dbg !1222
  %cusan_dynOff = mul i64 %cusan_isLocal, 8, !dbg !1222
  %cusan_dynOff1 = add i64 %cusan_dynOff, 41, !dbg !1222
  %cusan_tagPart = lshr i64 %cusan_origPtrInt, %cusan_dynOff1, !dbg !1222
  %cusan_tag = and i64 %cusan_tagPart, 63, !dbg !1222
  %cusan_shiftBaseSize = add i64 %cusan_tag, 3, !dbg !1222
  %cusan_leastBits = xor i64 %cusan_origPtrInt, %cusan_gepPtrInt, !dbg !1222
  %cusan_isInvalid = lshr i64 %cusan_leastBits, %cusan_shiftBaseSize, !dbg !1222
  %cusan_isInvalidCmp = icmp ugt i64 %cusan_isInvalid, 0, !dbg !1222
  %cusan_isInvalidZExt = zext i1 %cusan_isInvalidCmp to i64, !dbg !1222
  %cusan_isInvalidShifted = shl i64 %cusan_isInvalidZExt, 63, !dbg !1222
  %cusan_newGEPInt = or i64 %cusan_gepPtrInt, %cusan_isInvalidShifted, !dbg !1222
  %cusan_newGEP = inttoptr i64 %cusan_newGEPInt to ptr, !dbg !1222
  %cusan_ptrInt = ptrtoint ptr %24 to i64, !dbg !1222
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !1222
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !1222
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !1222
  %cusan_isLocalShifted19 = lshr i64 %cusan_ptrInt, 48, !dbg !1222
  %cusan_isLocal20 = and i64 %cusan_isLocalShifted19, 1, !dbg !1222
  %cusan_dynOff21 = mul i64 %cusan_isLocal20, 8, !dbg !1222
  %cusan_dynOff22 = add i64 %cusan_dynOff21, 41, !dbg !1222
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !1222
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !1222
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !1222
  %cusan_isLocali1 = trunc i64 %cusan_isLocal20 to i1, !dbg !1222
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !1222
  %cusan_tagPart23 = lshr i64 %cusan_ptrInt, %cusan_dynOff22, !dbg !1222
  %cusan_tag24 = and i64 %cusan_tagPart23, 63, !dbg !1222
  %cusan_alignMask = shl i64 8, %cusan_tag24, !dbg !1222
  %cusan_alignMask25 = sub i64 %cusan_alignMask, 1, !dbg !1222
  %cusan_alignMask26 = xor i64 %cusan_alignMask25, -1, !dbg !1222
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask26, !dbg !1222
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !1222
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !1222
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !1222
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !1222
  %cusan_isInvalid27 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !1222
  %cusan_accessOff28 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !1222
  %cusan_isInvalidLeft29 = icmp slt i64 %cusan_accessOff28, 8, !dbg !1222
  %cusan_isInvalid30 = or i1 %cusan_isInvalid27, %cusan_isInvalidLeft29, !dbg !1222
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid30, %cusan_isInvalidPtr, !dbg !1222
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !1222
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn31, label %mem.cont32, !dbg !1222, !prof !15

mem.cont32:                                       ; preds = %cusan_warn31, %22
  %25 = load float, ptr %cusan_rawPtr, align 4, !dbg !1222, !tbaa !22, !cusan_instrumented !13
  %26 = fneg contract float %25, !dbg !1223
  %27 = tail call float @llvm.fma.f32(float %26, float 0x3F777313A0000000, float 5.000000e-01), !dbg !1224
  %28 = tail call float @llvm.nvvm.saturate.f(float %27) #14, !dbg !1224
  %29 = tail call float @llvm.nvvm.fma.rm.f(float %28, float 2.520000e+02, float 0x4168000020000000) #14, !dbg !1224
  %30 = fadd float %29, 0xC168000FE0000000, !dbg !1224
  %31 = fneg float %30, !dbg !1224
  %32 = tail call float @llvm.fma.f32(float %26, float 0x3FF7154760000000, float %31), !dbg !1224
  %33 = tail call float @llvm.fma.f32(float %26, float 0x3E54AE0C00000000, float %32), !dbg !1224
  %34 = bitcast float %29 to i32, !dbg !1224
  %35 = shl i32 %34, 23, !dbg !1224
  %36 = bitcast i32 %35 to float, !dbg !1224
  %37 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %33) #14, !dbg !1224
  %38 = fmul float %37, %36, !dbg !1224
  %39 = fadd contract float %38, 1.000000e+00, !dbg !1226
  %40 = fdiv contract float 1.000000e+00, %39, !dbg !1227
  %41 = fmul contract float %25, %40, !dbg !1228
  %42 = getelementptr inbounds float, ptr %1, i64 %23, !dbg !1229
  %cusan_origPtrInt2 = ptrtoint ptr %1 to i64, !dbg !1229
  %cusan_gepPtrInt3 = ptrtoint ptr %42 to i64, !dbg !1229
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !1229
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !1229
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !1229
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !1229
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !1229
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !1229
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !1229
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !1229
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !1229
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !1229
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !1229
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !1229
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !1229
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !1229
  %cusan_ptrInt33 = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !1229
  %cusan_isInvalidPtr34 = icmp uge i64 %cusan_ptrInt33, -9223372036854775808, !dbg !1229
  %cusan_rawPtrInt35 = and i64 %cusan_ptrInt33, -1152640029630136321, !dbg !1229
  %cusan_rawPtr36 = inttoptr i64 %cusan_rawPtrInt35 to ptr, !dbg !1229
  %cusan_isLocalShifted37 = lshr i64 %cusan_ptrInt33, 48, !dbg !1229
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !1229
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !1229
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !1229
  %cusan_ptrEpoch41 = lshr i64 %cusan_ptrInt33, 54, !dbg !1229
  %cusan_ptrEpochCast42 = trunc i64 %cusan_ptrEpoch41 to i8, !dbg !1229
  %cusan_isEpochInvalid43 = icmp ugt i8 %cusan_ptrEpochCast42, %cusan_epochRem, !dbg !1229
  %cusan_isLocali144 = trunc i64 %cusan_isLocal38 to i1, !dbg !1229
  %cusan_isEpochInvalidOrPtr45 = and i1 %cusan_isEpochInvalid43, %cusan_isLocali144, !dbg !1229
  %cusan_tagPart46 = lshr i64 %cusan_ptrInt33, %cusan_dynOff40, !dbg !1229
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !1229
  %cusan_alignMask48 = shl i64 8, %cusan_tag47, !dbg !1229
  %cusan_alignMask49 = sub i64 %cusan_alignMask48, 1, !dbg !1229
  %cusan_alignMask50 = xor i64 %cusan_alignMask49, -1, !dbg !1229
  %cusan_alignedPtrInt51 = and i64 %cusan_rawPtrInt35, %cusan_alignMask50, !dbg !1229
  %cusan_alignedPtr52 = inttoptr i64 %cusan_alignedPtrInt51 to ptr, !dbg !1229
  %cusan_exactSize53 = load i64, ptr %cusan_alignedPtr52, align 8, !dbg !1229
  %cusan_bound54 = add i64 %cusan_rawPtrInt35, 4, !dbg !1229
  %cusan_sizeBound55 = add i64 %cusan_alignedPtrInt51, %cusan_exactSize53, !dbg !1229
  %cusan_isInvalid56 = icmp ugt i64 %cusan_bound54, %cusan_sizeBound55, !dbg !1229
  %cusan_accessOff57 = sub i64 %cusan_rawPtrInt35, %cusan_alignedPtrInt51, !dbg !1229
  %cusan_isInvalidLeft58 = icmp slt i64 %cusan_accessOff57, 8, !dbg !1229
  %cusan_isInvalid59 = or i1 %cusan_isInvalid56, %cusan_isInvalidLeft58, !dbg !1229
  %cusan_isInvalidFinal60 = or i1 %cusan_isInvalid59, %cusan_isInvalidPtr34, !dbg !1229
  %cusan_isInvalidOrEpoch61 = or i1 %cusan_isInvalidFinal60, %cusan_isEpochInvalidOrPtr45, !dbg !1229
  br i1 %cusan_isInvalidOrEpoch61, label %cusan_warn62, label %mem.cont63, !dbg !1229, !prof !15

mem.cont63:                                       ; preds = %cusan_warn62, %mem.cont32
  %43 = load float, ptr %cusan_rawPtr36, align 4, !dbg !1229, !tbaa !22, !cusan_instrumented !13
  %44 = fmul contract float %43, %41, !dbg !1230
  %cusan_ptrInt64 = ptrtoint ptr %cusan_newGEP to i64, !dbg !1231
  %cusan_isInvalidPtr65 = icmp uge i64 %cusan_ptrInt64, -9223372036854775808, !dbg !1231
  %cusan_rawPtrInt66 = and i64 %cusan_ptrInt64, -1152640029630136321, !dbg !1231
  %cusan_rawPtr67 = inttoptr i64 %cusan_rawPtrInt66 to ptr, !dbg !1231
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt64, 48, !dbg !1231
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !1231
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !1231
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !1231
  %cusan_ptrEpoch72 = lshr i64 %cusan_ptrInt64, 54, !dbg !1231
  %cusan_ptrEpochCast73 = trunc i64 %cusan_ptrEpoch72 to i8, !dbg !1231
  %cusan_isEpochInvalid74 = icmp ugt i8 %cusan_ptrEpochCast73, %cusan_epochRem, !dbg !1231
  %cusan_isLocali175 = trunc i64 %cusan_isLocal69 to i1, !dbg !1231
  %cusan_isEpochInvalidOrPtr76 = and i1 %cusan_isEpochInvalid74, %cusan_isLocali175, !dbg !1231
  %cusan_tagPart77 = lshr i64 %cusan_ptrInt64, %cusan_dynOff71, !dbg !1231
  %cusan_tag78 = and i64 %cusan_tagPart77, 63, !dbg !1231
  %cusan_alignMask79 = shl i64 8, %cusan_tag78, !dbg !1231
  %cusan_alignMask80 = sub i64 %cusan_alignMask79, 1, !dbg !1231
  %cusan_alignMask81 = xor i64 %cusan_alignMask80, -1, !dbg !1231
  %cusan_alignedPtrInt82 = and i64 %cusan_rawPtrInt66, %cusan_alignMask81, !dbg !1231
  %cusan_alignedPtr83 = inttoptr i64 %cusan_alignedPtrInt82 to ptr, !dbg !1231
  %cusan_exactSize84 = load i64, ptr %cusan_alignedPtr83, align 8, !dbg !1231
  %cusan_bound85 = add i64 %cusan_rawPtrInt66, 4, !dbg !1231
  %cusan_sizeBound86 = add i64 %cusan_alignedPtrInt82, %cusan_exactSize84, !dbg !1231
  %cusan_isInvalid87 = icmp ugt i64 %cusan_bound85, %cusan_sizeBound86, !dbg !1231
  %cusan_accessOff88 = sub i64 %cusan_rawPtrInt66, %cusan_alignedPtrInt82, !dbg !1231
  %cusan_isInvalidLeft89 = icmp slt i64 %cusan_accessOff88, 8, !dbg !1231
  %cusan_isInvalid90 = or i1 %cusan_isInvalid87, %cusan_isInvalidLeft89, !dbg !1231
  %cusan_isInvalidFinal91 = or i1 %cusan_isInvalid90, %cusan_isInvalidPtr65, !dbg !1231
  %cusan_isInvalidOrEpoch92 = or i1 %cusan_isInvalidFinal91, %cusan_isEpochInvalidOrPtr76, !dbg !1231
  br i1 %cusan_isInvalidOrEpoch92, label %cusan_warn93, label %mem.cont94, !dbg !1231, !prof !15

mem.cont94:                                       ; preds = %cusan_warn93, %mem.cont63
  store float %44, ptr %cusan_rawPtr67, align 4, !dbg !1231, !tbaa !22, !cusan_instrumented !13
  br label %45, !dbg !1232

45:                                               ; preds = %mem.cont94, %mem.cont
  ret void, !dbg !1233

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1213, !cusan_instrumented !13
  br label %mem.cont, !dbg !1213

cusan_warn31:                                     ; preds = %22
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1222, !cusan_instrumented !13
  br label %mem.cont32, !dbg !1222

cusan_warn62:                                     ; preds = %mem.cont32
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1229, !cusan_instrumented !13
  br label %mem.cont63, !dbg !1229

cusan_warn93:                                     ; preds = %mem.cont63
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1231, !cusan_instrumented !13
  br label %mem.cont94, !dbg !1231
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z12accum_kernelPfS_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #5 !dbg !1234 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1235
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !1235
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !1235
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !1235
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !1235
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !1235
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !1235
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !1235
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !1235
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !1235
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !1235
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !1235
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !1235
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !1235
  %4 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !1235
  %5 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !1235
  %6 = add i32 %5, %4, !dbg !1235
  %7 = add i32 %cusan_tid_x, %6, !dbg !1235
  %8 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !1235
  %9 = mul i32 %cusan_blk_z, %8, !dbg !1235
  %10 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !1235
  %11 = add i32 %10, %9, !dbg !1235
  %12 = add i32 %cusan_blk_x, %11, !dbg !1235
  %13 = mul i32 %12, %blockSize, !dbg !1235
  %14 = add i32 %7, %13, !dbg !1235
  %cusan_epochIdx = urem i32 %14, 524288, !dbg !1235
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !1235
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !1235
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !1235
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !1235
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !1235
  %15 = add i64 %cusan_lowerV, 1, !dbg !1235
  %cusan_isInvalidRight = icmp ugt i64 %15, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !1235
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !1235
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !1235
  %cusan_isInvalid18 = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !1235
  br i1 %cusan_isInvalid18, label %cusan_warn, label %mem.cont, !dbg !1235, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %3
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !1235
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !1235
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !1235
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !1235
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !1237
  %18 = mul i32 %16, %17, !dbg !1239
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1240
  %20 = add i32 %18, %19, !dbg !1242
  %21 = icmp slt i32 %20, %2, !dbg !1243
  br i1 %21, label %22, label %29, !dbg !1243

22:                                               ; preds = %mem.cont
  %23 = sext i32 %20 to i64
  %24 = getelementptr inbounds float, ptr %0, i64 %23
  %cusan_origPtrInt = ptrtoint ptr %0 to i64
  %cusan_gepPtrInt = ptrtoint ptr %24 to i64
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
  %25 = getelementptr inbounds float, ptr %1, i64 %23
  %cusan_origPtrInt2 = ptrtoint ptr %1 to i64, !dbg !1244
  %cusan_gepPtrInt3 = ptrtoint ptr %25 to i64, !dbg !1244
  %cusan_isLocalShifted4 = lshr i64 %cusan_origPtrInt2, 48, !dbg !1244
  %cusan_isLocal5 = and i64 %cusan_isLocalShifted4, 1, !dbg !1244
  %cusan_dynOff6 = mul i64 %cusan_isLocal5, 8, !dbg !1244
  %cusan_dynOff7 = add i64 %cusan_dynOff6, 41, !dbg !1244
  %cusan_tagPart8 = lshr i64 %cusan_origPtrInt2, %cusan_dynOff7, !dbg !1244
  %cusan_tag9 = and i64 %cusan_tagPart8, 63, !dbg !1244
  %cusan_shiftBaseSize10 = add i64 %cusan_tag9, 3, !dbg !1244
  %cusan_leastBits11 = xor i64 %cusan_origPtrInt2, %cusan_gepPtrInt3, !dbg !1244
  %cusan_isInvalid12 = lshr i64 %cusan_leastBits11, %cusan_shiftBaseSize10, !dbg !1244
  %cusan_isInvalidCmp13 = icmp ugt i64 %cusan_isInvalid12, 0, !dbg !1244
  %cusan_isInvalidZExt14 = zext i1 %cusan_isInvalidCmp13 to i64, !dbg !1244
  %cusan_isInvalidShifted15 = shl i64 %cusan_isInvalidZExt14, 63, !dbg !1244
  %cusan_newGEPInt16 = or i64 %cusan_gepPtrInt3, %cusan_isInvalidShifted15, !dbg !1244
  %cusan_newGEP17 = inttoptr i64 %cusan_newGEPInt16 to ptr, !dbg !1244
  %cusan_ptrInt = ptrtoint ptr %cusan_newGEP17 to i64, !dbg !1244
  %cusan_isInvalidPtr = icmp uge i64 %cusan_ptrInt, -9223372036854775808, !dbg !1244
  %cusan_rawPtrInt = and i64 %cusan_ptrInt, -1152640029630136321, !dbg !1244
  %cusan_rawPtr = inttoptr i64 %cusan_rawPtrInt to ptr, !dbg !1244
  %cusan_isLocalShifted19 = lshr i64 %cusan_ptrInt, 48, !dbg !1244
  %cusan_isLocal20 = and i64 %cusan_isLocalShifted19, 1, !dbg !1244
  %cusan_dynOff21 = mul i64 %cusan_isLocal20, 8, !dbg !1244
  %cusan_dynOff22 = add i64 %cusan_dynOff21, 41, !dbg !1244
  %cusan_ptrEpoch = lshr i64 %cusan_ptrInt, 54, !dbg !1244
  %cusan_ptrEpochCast = trunc i64 %cusan_ptrEpoch to i8, !dbg !1244
  %cusan_isEpochInvalid = icmp ugt i8 %cusan_ptrEpochCast, %cusan_epochRem, !dbg !1244
  %cusan_isLocali1 = trunc i64 %cusan_isLocal20 to i1, !dbg !1244
  %cusan_isEpochInvalidOrPtr = and i1 %cusan_isEpochInvalid, %cusan_isLocali1, !dbg !1244
  %cusan_tagPart23 = lshr i64 %cusan_ptrInt, %cusan_dynOff22, !dbg !1244
  %cusan_tag24 = and i64 %cusan_tagPart23, 63, !dbg !1244
  %cusan_alignMask = shl i64 8, %cusan_tag24, !dbg !1244
  %cusan_alignMask25 = sub i64 %cusan_alignMask, 1, !dbg !1244
  %cusan_alignMask26 = xor i64 %cusan_alignMask25, -1, !dbg !1244
  %cusan_alignedPtrInt = and i64 %cusan_rawPtrInt, %cusan_alignMask26, !dbg !1244
  %cusan_alignedPtr = inttoptr i64 %cusan_alignedPtrInt to ptr, !dbg !1244
  %cusan_exactSize = load i64, ptr %cusan_alignedPtr, align 8, !dbg !1244
  %cusan_bound = add i64 %cusan_rawPtrInt, 4, !dbg !1244
  %cusan_sizeBound = add i64 %cusan_alignedPtrInt, %cusan_exactSize, !dbg !1244
  %cusan_isInvalid27 = icmp ugt i64 %cusan_bound, %cusan_sizeBound, !dbg !1244
  %cusan_accessOff28 = sub i64 %cusan_rawPtrInt, %cusan_alignedPtrInt, !dbg !1244
  %cusan_isInvalidLeft29 = icmp slt i64 %cusan_accessOff28, 8, !dbg !1244
  %cusan_isInvalid30 = or i1 %cusan_isInvalid27, %cusan_isInvalidLeft29, !dbg !1244
  %cusan_isInvalidFinal = or i1 %cusan_isInvalid30, %cusan_isInvalidPtr, !dbg !1244
  %cusan_isInvalidOrEpoch = or i1 %cusan_isInvalidFinal, %cusan_isEpochInvalidOrPtr, !dbg !1244
  br i1 %cusan_isInvalidOrEpoch, label %cusan_warn31, label %mem.cont32, !dbg !1244, !prof !15

mem.cont32:                                       ; preds = %cusan_warn31, %22
  %26 = load float, ptr %cusan_rawPtr, align 4, !dbg !1244, !tbaa !22, !cusan_instrumented !13
  %cusan_ptrInt33 = ptrtoint ptr %24 to i64, !dbg !1245
  %cusan_isInvalidPtr34 = icmp uge i64 %cusan_ptrInt33, -9223372036854775808, !dbg !1245
  %cusan_rawPtrInt35 = and i64 %cusan_ptrInt33, -1152640029630136321, !dbg !1245
  %cusan_rawPtr36 = inttoptr i64 %cusan_rawPtrInt35 to ptr, !dbg !1245
  %cusan_isLocalShifted37 = lshr i64 %cusan_ptrInt33, 48, !dbg !1245
  %cusan_isLocal38 = and i64 %cusan_isLocalShifted37, 1, !dbg !1245
  %cusan_dynOff39 = mul i64 %cusan_isLocal38, 8, !dbg !1245
  %cusan_dynOff40 = add i64 %cusan_dynOff39, 41, !dbg !1245
  %cusan_ptrEpoch41 = lshr i64 %cusan_ptrInt33, 54, !dbg !1245
  %cusan_ptrEpochCast42 = trunc i64 %cusan_ptrEpoch41 to i8, !dbg !1245
  %cusan_isEpochInvalid43 = icmp ugt i8 %cusan_ptrEpochCast42, %cusan_epochRem, !dbg !1245
  %cusan_isLocali144 = trunc i64 %cusan_isLocal38 to i1, !dbg !1245
  %cusan_isEpochInvalidOrPtr45 = and i1 %cusan_isEpochInvalid43, %cusan_isLocali144, !dbg !1245
  %cusan_tagPart46 = lshr i64 %cusan_ptrInt33, %cusan_dynOff40, !dbg !1245
  %cusan_tag47 = and i64 %cusan_tagPart46, 63, !dbg !1245
  %cusan_alignMask48 = shl i64 8, %cusan_tag47, !dbg !1245
  %cusan_alignMask49 = sub i64 %cusan_alignMask48, 1, !dbg !1245
  %cusan_alignMask50 = xor i64 %cusan_alignMask49, -1, !dbg !1245
  %cusan_alignedPtrInt51 = and i64 %cusan_rawPtrInt35, %cusan_alignMask50, !dbg !1245
  %cusan_alignedPtr52 = inttoptr i64 %cusan_alignedPtrInt51 to ptr, !dbg !1245
  %cusan_exactSize53 = load i64, ptr %cusan_alignedPtr52, align 8, !dbg !1245
  %cusan_bound54 = add i64 %cusan_rawPtrInt35, 4, !dbg !1245
  %cusan_sizeBound55 = add i64 %cusan_alignedPtrInt51, %cusan_exactSize53, !dbg !1245
  %cusan_isInvalid56 = icmp ugt i64 %cusan_bound54, %cusan_sizeBound55, !dbg !1245
  %cusan_accessOff57 = sub i64 %cusan_rawPtrInt35, %cusan_alignedPtrInt51, !dbg !1245
  %cusan_isInvalidLeft58 = icmp slt i64 %cusan_accessOff57, 8, !dbg !1245
  %cusan_isInvalid59 = or i1 %cusan_isInvalid56, %cusan_isInvalidLeft58, !dbg !1245
  %cusan_isInvalidFinal60 = or i1 %cusan_isInvalid59, %cusan_isInvalidPtr34, !dbg !1245
  %cusan_isInvalidOrEpoch61 = or i1 %cusan_isInvalidFinal60, %cusan_isEpochInvalidOrPtr45, !dbg !1245
  br i1 %cusan_isInvalidOrEpoch61, label %cusan_warn62, label %mem.cont63, !dbg !1245, !prof !15

mem.cont63:                                       ; preds = %cusan_warn62, %mem.cont32
  %27 = load float, ptr %cusan_rawPtr36, align 4, !dbg !1245, !tbaa !22, !cusan_instrumented !13
  %28 = fadd contract float %26, %27, !dbg !1245
  %cusan_ptrInt64 = ptrtoint ptr %cusan_newGEP to i64, !dbg !1245
  %cusan_isInvalidPtr65 = icmp uge i64 %cusan_ptrInt64, -9223372036854775808, !dbg !1245
  %cusan_rawPtrInt66 = and i64 %cusan_ptrInt64, -1152640029630136321, !dbg !1245
  %cusan_rawPtr67 = inttoptr i64 %cusan_rawPtrInt66 to ptr, !dbg !1245
  %cusan_isLocalShifted68 = lshr i64 %cusan_ptrInt64, 48, !dbg !1245
  %cusan_isLocal69 = and i64 %cusan_isLocalShifted68, 1, !dbg !1245
  %cusan_dynOff70 = mul i64 %cusan_isLocal69, 8, !dbg !1245
  %cusan_dynOff71 = add i64 %cusan_dynOff70, 41, !dbg !1245
  %cusan_ptrEpoch72 = lshr i64 %cusan_ptrInt64, 54, !dbg !1245
  %cusan_ptrEpochCast73 = trunc i64 %cusan_ptrEpoch72 to i8, !dbg !1245
  %cusan_isEpochInvalid74 = icmp ugt i8 %cusan_ptrEpochCast73, %cusan_epochRem, !dbg !1245
  %cusan_isLocali175 = trunc i64 %cusan_isLocal69 to i1, !dbg !1245
  %cusan_isEpochInvalidOrPtr76 = and i1 %cusan_isEpochInvalid74, %cusan_isLocali175, !dbg !1245
  %cusan_tagPart77 = lshr i64 %cusan_ptrInt64, %cusan_dynOff71, !dbg !1245
  %cusan_tag78 = and i64 %cusan_tagPart77, 63, !dbg !1245
  %cusan_alignMask79 = shl i64 8, %cusan_tag78, !dbg !1245
  %cusan_alignMask80 = sub i64 %cusan_alignMask79, 1, !dbg !1245
  %cusan_alignMask81 = xor i64 %cusan_alignMask80, -1, !dbg !1245
  %cusan_alignedPtrInt82 = and i64 %cusan_rawPtrInt66, %cusan_alignMask81, !dbg !1245
  %cusan_alignedPtr83 = inttoptr i64 %cusan_alignedPtrInt82 to ptr, !dbg !1245
  %cusan_exactSize84 = load i64, ptr %cusan_alignedPtr83, align 8, !dbg !1245
  %cusan_bound85 = add i64 %cusan_rawPtrInt66, 4, !dbg !1245
  %cusan_sizeBound86 = add i64 %cusan_alignedPtrInt82, %cusan_exactSize84, !dbg !1245
  %cusan_isInvalid87 = icmp ugt i64 %cusan_bound85, %cusan_sizeBound86, !dbg !1245
  %cusan_accessOff88 = sub i64 %cusan_rawPtrInt66, %cusan_alignedPtrInt82, !dbg !1245
  %cusan_isInvalidLeft89 = icmp slt i64 %cusan_accessOff88, 8, !dbg !1245
  %cusan_isInvalid90 = or i1 %cusan_isInvalid87, %cusan_isInvalidLeft89, !dbg !1245
  %cusan_isInvalidFinal91 = or i1 %cusan_isInvalid90, %cusan_isInvalidPtr65, !dbg !1245
  %cusan_isInvalidOrEpoch92 = or i1 %cusan_isInvalidFinal91, %cusan_isEpochInvalidOrPtr76, !dbg !1245
  br i1 %cusan_isInvalidOrEpoch92, label %cusan_warn93, label %mem.cont94, !dbg !1245, !prof !15

mem.cont94:                                       ; preds = %cusan_warn93, %mem.cont63
  store float %28, ptr %cusan_rawPtr67, align 4, !dbg !1245, !tbaa !22, !cusan_instrumented !13
  br label %29, !dbg !1246

29:                                               ; preds = %mem.cont94, %mem.cont
  ret void, !dbg !1247

cusan_warn:                                       ; preds = %3
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1235, !cusan_instrumented !13
  br label %mem.cont, !dbg !1235

cusan_warn31:                                     ; preds = %22
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1244, !cusan_instrumented !13
  br label %mem.cont32, !dbg !1244

cusan_warn62:                                     ; preds = %mem.cont32
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1245, !cusan_instrumented !13
  br label %mem.cont63, !dbg !1245

cusan_warn93:                                     ; preds = %mem.cont63
  store volatile i8 1, ptr @cusan_dummy, align 1, !dbg !1245, !cusan_instrumented !13
  br label %mem.cont94, !dbg !1245
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define hidden ptx_kernel void @_ZN3cub32CUB_200700___CUDA_ARCH_LIST___NS11EmptyKernelIvEEvv() local_unnamed_addr #7 comdat !dbg !1248 {
  %cusan_tid_x = call i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1250
  %cusan_tid_y = call i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !1250
  %cusan_tid_z = call i32 @llvm.nvvm.read.ptx.sreg.tid.z(), !dbg !1250
  %cusan_ntid_x = call i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !1250
  %cusan_ntid_y = call i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !1250
  %cusan_ntid_z = call i32 @llvm.nvvm.read.ptx.sreg.ntid.z(), !dbg !1250
  %cusan_blk_x = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !1250
  %cusan_blk_y = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !1250
  %cusan_blk_z = call i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !1250
  %cusan_nblk_x = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !1250
  %cusan_nblk_y = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !1250
  %cusan_nblk_z = call i32 @llvm.nvvm.read.ptx.sreg.nctaid.z(), !dbg !1250
  %ntidx_ntidy = mul i32 %cusan_ntid_x, %cusan_ntid_y, !dbg !1250
  %blockSize = mul i32 %ntidx_ntidy, %cusan_ntid_z, !dbg !1250
  %1 = mul i32 %cusan_tid_z, %ntidx_ntidy, !dbg !1250
  %2 = mul i32 %cusan_tid_y, %cusan_ntid_x, !dbg !1250
  %3 = add i32 %2, %1, !dbg !1250
  %4 = add i32 %cusan_tid_x, %3, !dbg !1250
  %5 = mul i32 %cusan_nblk_x, %cusan_nblk_y, !dbg !1250
  %6 = mul i32 %cusan_blk_z, %5, !dbg !1250
  %7 = mul i32 %cusan_blk_y, %cusan_nblk_x, !dbg !1250
  %8 = add i32 %7, %6, !dbg !1250
  %9 = add i32 %cusan_blk_x, %8, !dbg !1250
  %10 = mul i32 %9, %blockSize, !dbg !1250
  %11 = add i32 %4, %10, !dbg !1250
  %cusan_epochIdx = urem i32 %11, 524288, !dbg !1250
  %cusan_epochPtr = getelementptr [524288 x i8], ptr @epoch_array, i32 0, i32 %cusan_epochIdx, !dbg !1250
  %cusan_epochLoad = load i8, ptr %cusan_epochPtr, align 1, !dbg !1250
  %cusan_epochInc = add i8 %cusan_epochLoad, 1, !dbg !1250
  %cusan_epochRem = urem i8 %cusan_epochInc, 64, !dbg !1250
  %cusan_lowerV = ptrtoint ptr %cusan_epochPtr to i64, !dbg !1250
  %12 = add i64 %cusan_lowerV, 1, !dbg !1250
  %cusan_isInvalidRight = icmp ugt i64 %12, add (i64 ptrtoint (ptr @epoch_array to i64), i64 524288), !dbg !1250
  %cusan_accessOff = sub i64 %cusan_lowerV, ptrtoint (ptr @epoch_array to i64), !dbg !1250
  %cusan_isInvalidLeft = icmp slt i64 %cusan_accessOff, 0, !dbg !1250
  %cusan_isInvalid = or i1 %cusan_isInvalidRight, %cusan_isInvalidLeft, !dbg !1250
  br i1 %cusan_isInvalid, label %cusan_warn, label %mem.cont, !dbg !1250, !prof !15

mem.cont:                                         ; preds = %cusan_warn, %0
  store volatile i8 %cusan_epochRem, ptr %cusan_epochPtr, align 1, !dbg !1250
  %cusan_epoch64 = zext i8 %cusan_epochRem to i64, !dbg !1250
  %cusan_epochShifted = shl i64 %cusan_epoch64, 54, !dbg !1250
  ret void, !dbg !1250

cusan_warn:                                       ; preds = %0
  store volatile i8 2, ptr @cusan_dummy, align 1, !dbg !1250, !cusan_instrumented !13
  br label %mem.cont, !dbg !1250
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.f2i.rn(float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.mul.rn.f(float, float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.saturate.f(float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rm.f(float, float, float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.add.rn.f(float, float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.round.f(float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #9

; Function Attrs: alwaysinline
define void @cusan_exact_warning(i64 %0, i64 %1, i64 %2, i64 %3, i1 %4, i1 %5, i1 %6) local_unnamed_addr #10 {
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
define void @cusan_dummy_warning() local_unnamed_addr #10 {
cusan_dummy_warning_bb:
  %cusan_vaBuf = alloca [0 x i64], align 8
  %0 = call i32 @vprintf(ptr nonnull @cusan_fmt1, ptr nonnull %cusan_vaBuf)
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.z() #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 64) i32 @llvm.nvvm.read.ptx.sreg.tid.z() #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65) i32 @llvm.nvvm.read.ptx.sreg.ntid.z() #11

attributes #0 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { convergent nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #4 = { norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #9 = { mustprogress nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #10 = { alwaysinline }
attributes #11 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { convergent nounwind memory(none) }
attributes #13 = { convergent nounwind }
attributes #14 = { nounwind }
attributes #15 = { nounwind memory(none) }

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
!7 = !DIFile(filename: "run.cu", directory: "/home/john/nvidia/llama2.cu")
!8 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!9 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!10 = !{i32 2, i32 0}
!11 = distinct !DISubprogram(name: "rmsnorm_kernel", scope: !7, file: !7, line: 303, type: !12, scopeLine: 303, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!12 = !DISubroutineType(types: !13)
!13 = !{}
!14 = !DILocation(line: 306, column: 23, scope: !11)
!15 = !{!"branch_weights", i32 0, i32 1}
!16 = !DILocation(line: 306, column: 5, scope: !11)
!17 = !DILocation(line: 0, scope: !11)
!18 = !DILocation(line: 307, column: 33, scope: !11)
!19 = !DILocation(line: 308, column: 15, scope: !11)
!20 = !DILocation(line: 307, column: 29, scope: !11)
!21 = !DILocation(line: 309, column: 19, scope: !11)
!22 = !{!23, !23, i64 0}
!23 = !{!"float", !24, i64 0}
!24 = !{!"omnipotent char", !25, i64 0}
!25 = !{!"Simple C++ TBAA"}
!26 = !DILocation(line: 309, column: 24, scope: !11)
!27 = !DILocation(line: 309, column: 16, scope: !11)
!28 = !DILocation(line: 309, column: 13, scope: !11)
!29 = !DILocation(line: 388, column: 3, scope: !30, inlinedAt: !32)
!30 = distinct !DISubprogram(name: "LaneId", scope: !31, file: !31, line: 385, type: !12, scopeLine: 386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!31 = !DIFile(filename: "/opt/cuda/include/cub/util_ptx.cuh", directory: "")
!32 = distinct !DILocation(line: 124, column: 17, scope: !33, inlinedAt: !35)
!33 = distinct !DISubprogram(name: "BlockReduceWarpReductions", scope: !34, file: !34, line: 120, type: !12, scopeLine: 125, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!34 = !DIFile(filename: "/opt/cuda/include/cub/block/specializations/block_reduce_warp_reductions.cuh", directory: "")
!35 = distinct !DILocation(line: 125, column: 3, scope: !36, inlinedAt: !37)
!36 = distinct !DISubprogram(name: "BlockReduceWarpReductions", scope: !34, file: !34, line: 120, type: !12, scopeLine: 125, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!37 = distinct !DILocation(line: 517, column: 12, scope: !38, inlinedAt: !40)
!38 = distinct !DISubprogram(name: "Sum", scope: !39, file: !39, line: 515, type: !12, scopeLine: 516, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!39 = !DIFile(filename: "/opt/cuda/include/cub/block/block_reduce.cuh", directory: "")
!40 = distinct !DILocation(line: 313, column: 28, scope: !11)
!41 = !{i64 20485537}
!42 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !45)
!43 = distinct !DISubprogram(name: "ReduceStep", scope: !44, file: !44, line: 223, type: !12, scopeLine: 224, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!44 = !DIFile(filename: "/opt/cuda/include/cub/warp/specializations/warp_reduce_shfl.cuh", directory: "")
!45 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !47)
!46 = distinct !DISubprogram(name: "ReduceStep<float, cuda::std::__4::plus<void> >", scope: !44, file: !44, line: 511, type: !12, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!47 = distinct !DILocation(line: 534, column: 13, scope: !48, inlinedAt: !49)
!48 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 0>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = distinct !DILocation(line: 601, column: 5, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "ReduceImpl<cuda::std::__4::plus<void> >", scope: !44, file: !44, line: 594, type: !12, scopeLine: 595, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!51 = distinct !DILocation(line: 672, column: 12, scope: !52, inlinedAt: !53)
!52 = distinct !DISubprogram(name: "Reduce<true, cuda::std::__4::plus<void> >", scope: !44, file: !44, line: 670, type: !12, scopeLine: 671, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!53 = distinct !DILocation(line: 220, column: 36, scope: !54, inlinedAt: !55)
!54 = distinct !DISubprogram(name: "Sum<true>", scope: !34, file: !34, line: 210, type: !12, scopeLine: 211, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!55 = distinct !DILocation(line: 517, column: 55, scope: !38, inlinedAt: !40)
!56 = !{i64 22664935}
!57 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !58)
!58 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !59)
!59 = distinct !DILocation(line: 534, column: 13, scope: !60, inlinedAt: !61)
!60 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 1>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!61 = distinct !DILocation(line: 536, column: 5, scope: !48, inlinedAt: !49)
!62 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !63)
!63 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !64)
!64 = distinct !DILocation(line: 534, column: 13, scope: !65, inlinedAt: !66)
!65 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 2>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!66 = distinct !DILocation(line: 536, column: 5, scope: !60, inlinedAt: !61)
!67 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !68)
!68 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !69)
!69 = distinct !DILocation(line: 534, column: 13, scope: !70, inlinedAt: !71)
!70 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 3>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!71 = distinct !DILocation(line: 536, column: 5, scope: !65, inlinedAt: !66)
!72 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !73)
!73 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !74)
!74 = distinct !DILocation(line: 534, column: 13, scope: !75, inlinedAt: !76)
!75 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 4>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!76 = distinct !DILocation(line: 536, column: 5, scope: !70, inlinedAt: !71)
!77 = !DILocation(line: 182, column: 17, scope: !78, inlinedAt: !79)
!78 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void> >", scope: !34, file: !34, line: 179, type: !12, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!79 = distinct !DILocation(line: 223, column: 12, scope: !54, inlinedAt: !55)
!80 = !DILocation(line: 123, column: 47, scope: !33, inlinedAt: !35)
!81 = !DILocation(line: 219, column: 35, scope: !54, inlinedAt: !55)
!82 = !DILocation(line: 62, column: 8, scope: !83, inlinedAt: !85)
!83 = distinct !DISubprogram(name: "uninitialized_copy_single<float, float &, 0>", scope: !84, file: !84, line: 59, type: !12, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!84 = !DIFile(filename: "/opt/cuda/include/cub/detail/uninitialized_copy.cuh", directory: "")
!85 = distinct !DILocation(line: 184, column: 7, scope: !78, inlinedAt: !79)
!86 = !DILocation(line: 185, column: 5, scope: !78, inlinedAt: !79)
!87 = !DILocation(line: 240, column: 3, scope: !88, inlinedAt: !89)
!88 = distinct !DISubprogram(name: "CTA_SYNC", scope: !31, file: !31, line: 238, type: !12, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!89 = distinct !DILocation(line: 187, column: 5, scope: !78, inlinedAt: !79)
!90 = !DILocation(line: 190, column: 20, scope: !78, inlinedAt: !79)
!91 = !DILocation(line: 143, column: 24, scope: !92, inlinedAt: !93)
!92 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 1>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!93 = distinct !DILocation(line: 192, column: 24, scope: !78, inlinedAt: !79)
!94 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !97)
!95 = distinct !DISubprogram(name: "operator()<float &, float &>", scope: !96, file: !96, line: 49, type: !12, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!96 = !DIFile(filename: "/opt/cuda/include/cuda/std/__functional/operations.h", directory: "")
!97 = distinct !DILocation(line: 144, column: 24, scope: !92, inlinedAt: !93)
!98 = !DILocation(line: 143, column: 24, scope: !99, inlinedAt: !100)
!99 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 2>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!100 = distinct !DILocation(line: 146, column: 12, scope: !92, inlinedAt: !93)
!101 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !102)
!102 = distinct !DILocation(line: 144, column: 24, scope: !99, inlinedAt: !100)
!103 = !DILocation(line: 143, column: 24, scope: !104, inlinedAt: !105)
!104 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 3>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!105 = distinct !DILocation(line: 146, column: 12, scope: !99, inlinedAt: !100)
!106 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !107)
!107 = distinct !DILocation(line: 144, column: 24, scope: !104, inlinedAt: !105)
!108 = !DILocation(line: 143, column: 24, scope: !109, inlinedAt: !110)
!109 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 4>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!110 = distinct !DILocation(line: 146, column: 12, scope: !104, inlinedAt: !105)
!111 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !112)
!112 = distinct !DILocation(line: 144, column: 24, scope: !109, inlinedAt: !110)
!113 = !DILocation(line: 143, column: 24, scope: !114, inlinedAt: !115)
!114 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 5>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!115 = distinct !DILocation(line: 146, column: 12, scope: !109, inlinedAt: !110)
!116 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !117)
!117 = distinct !DILocation(line: 144, column: 24, scope: !114, inlinedAt: !115)
!118 = !DILocation(line: 143, column: 24, scope: !119, inlinedAt: !120)
!119 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 6>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!120 = distinct !DILocation(line: 146, column: 12, scope: !114, inlinedAt: !115)
!121 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !122)
!122 = distinct !DILocation(line: 144, column: 24, scope: !119, inlinedAt: !120)
!123 = !DILocation(line: 143, column: 24, scope: !124, inlinedAt: !125)
!124 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 7>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!125 = distinct !DILocation(line: 146, column: 12, scope: !119, inlinedAt: !120)
!126 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !127)
!127 = distinct !DILocation(line: 144, column: 24, scope: !124, inlinedAt: !125)
!128 = !DILocation(line: 143, column: 24, scope: !129, inlinedAt: !130)
!129 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 8>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!130 = distinct !DILocation(line: 146, column: 12, scope: !124, inlinedAt: !125)
!131 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !132)
!132 = distinct !DILocation(line: 144, column: 24, scope: !129, inlinedAt: !130)
!133 = !DILocation(line: 143, column: 24, scope: !134, inlinedAt: !135)
!134 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 9>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!135 = distinct !DILocation(line: 146, column: 12, scope: !129, inlinedAt: !130)
!136 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !137)
!137 = distinct !DILocation(line: 144, column: 24, scope: !134, inlinedAt: !135)
!138 = !DILocation(line: 143, column: 24, scope: !139, inlinedAt: !140)
!139 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 10>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!140 = distinct !DILocation(line: 146, column: 12, scope: !134, inlinedAt: !135)
!141 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !142)
!142 = distinct !DILocation(line: 144, column: 24, scope: !139, inlinedAt: !140)
!143 = !DILocation(line: 143, column: 24, scope: !144, inlinedAt: !145)
!144 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 11>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!145 = distinct !DILocation(line: 146, column: 12, scope: !139, inlinedAt: !140)
!146 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !147)
!147 = distinct !DILocation(line: 144, column: 24, scope: !144, inlinedAt: !145)
!148 = !DILocation(line: 143, column: 24, scope: !149, inlinedAt: !150)
!149 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 12>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!150 = distinct !DILocation(line: 146, column: 12, scope: !144, inlinedAt: !145)
!151 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !152)
!152 = distinct !DILocation(line: 144, column: 24, scope: !149, inlinedAt: !150)
!153 = !DILocation(line: 143, column: 24, scope: !154, inlinedAt: !155)
!154 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 13>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!155 = distinct !DILocation(line: 146, column: 12, scope: !149, inlinedAt: !150)
!156 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !157)
!157 = distinct !DILocation(line: 144, column: 24, scope: !154, inlinedAt: !155)
!158 = !DILocation(line: 143, column: 24, scope: !159, inlinedAt: !160)
!159 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 14>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!160 = distinct !DILocation(line: 146, column: 12, scope: !154, inlinedAt: !155)
!161 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !162)
!162 = distinct !DILocation(line: 144, column: 24, scope: !159, inlinedAt: !160)
!163 = !DILocation(line: 143, column: 24, scope: !164, inlinedAt: !165)
!164 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 15>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!165 = distinct !DILocation(line: 146, column: 12, scope: !159, inlinedAt: !160)
!166 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !167)
!167 = distinct !DILocation(line: 144, column: 24, scope: !164, inlinedAt: !165)
!168 = !DILocation(line: 143, column: 24, scope: !169, inlinedAt: !170)
!169 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 16>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!170 = distinct !DILocation(line: 146, column: 12, scope: !164, inlinedAt: !165)
!171 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !172)
!172 = distinct !DILocation(line: 144, column: 24, scope: !169, inlinedAt: !170)
!173 = !DILocation(line: 143, column: 24, scope: !174, inlinedAt: !175)
!174 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 17>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!175 = distinct !DILocation(line: 146, column: 12, scope: !169, inlinedAt: !170)
!176 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !177)
!177 = distinct !DILocation(line: 144, column: 24, scope: !174, inlinedAt: !175)
!178 = !DILocation(line: 143, column: 24, scope: !179, inlinedAt: !180)
!179 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 18>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!180 = distinct !DILocation(line: 146, column: 12, scope: !174, inlinedAt: !175)
!181 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !182)
!182 = distinct !DILocation(line: 144, column: 24, scope: !179, inlinedAt: !180)
!183 = !DILocation(line: 143, column: 24, scope: !184, inlinedAt: !185)
!184 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 19>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!185 = distinct !DILocation(line: 146, column: 12, scope: !179, inlinedAt: !180)
!186 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !187)
!187 = distinct !DILocation(line: 144, column: 24, scope: !184, inlinedAt: !185)
!188 = !DILocation(line: 143, column: 24, scope: !189, inlinedAt: !190)
!189 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 20>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!190 = distinct !DILocation(line: 146, column: 12, scope: !184, inlinedAt: !185)
!191 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !192)
!192 = distinct !DILocation(line: 144, column: 24, scope: !189, inlinedAt: !190)
!193 = !DILocation(line: 143, column: 24, scope: !194, inlinedAt: !195)
!194 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 21>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!195 = distinct !DILocation(line: 146, column: 12, scope: !189, inlinedAt: !190)
!196 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !197)
!197 = distinct !DILocation(line: 144, column: 24, scope: !194, inlinedAt: !195)
!198 = !DILocation(line: 143, column: 24, scope: !199, inlinedAt: !200)
!199 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 22>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!200 = distinct !DILocation(line: 146, column: 12, scope: !194, inlinedAt: !195)
!201 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !202)
!202 = distinct !DILocation(line: 144, column: 24, scope: !199, inlinedAt: !200)
!203 = !DILocation(line: 143, column: 24, scope: !204, inlinedAt: !205)
!204 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 23>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!205 = distinct !DILocation(line: 146, column: 12, scope: !199, inlinedAt: !200)
!206 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !207)
!207 = distinct !DILocation(line: 144, column: 24, scope: !204, inlinedAt: !205)
!208 = !DILocation(line: 143, column: 24, scope: !209, inlinedAt: !210)
!209 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 24>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!210 = distinct !DILocation(line: 146, column: 12, scope: !204, inlinedAt: !205)
!211 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !212)
!212 = distinct !DILocation(line: 144, column: 24, scope: !209, inlinedAt: !210)
!213 = !DILocation(line: 143, column: 24, scope: !214, inlinedAt: !215)
!214 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 25>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!215 = distinct !DILocation(line: 146, column: 12, scope: !209, inlinedAt: !210)
!216 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !217)
!217 = distinct !DILocation(line: 144, column: 24, scope: !214, inlinedAt: !215)
!218 = !DILocation(line: 143, column: 24, scope: !219, inlinedAt: !220)
!219 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 26>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!220 = distinct !DILocation(line: 146, column: 12, scope: !214, inlinedAt: !215)
!221 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !222)
!222 = distinct !DILocation(line: 144, column: 24, scope: !219, inlinedAt: !220)
!223 = !DILocation(line: 143, column: 24, scope: !224, inlinedAt: !225)
!224 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 27>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!225 = distinct !DILocation(line: 146, column: 12, scope: !219, inlinedAt: !220)
!226 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !227)
!227 = distinct !DILocation(line: 144, column: 24, scope: !224, inlinedAt: !225)
!228 = !DILocation(line: 143, column: 24, scope: !229, inlinedAt: !230)
!229 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 28>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!230 = distinct !DILocation(line: 146, column: 12, scope: !224, inlinedAt: !225)
!231 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !232)
!232 = distinct !DILocation(line: 144, column: 24, scope: !229, inlinedAt: !230)
!233 = !DILocation(line: 143, column: 24, scope: !234, inlinedAt: !235)
!234 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 29>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!235 = distinct !DILocation(line: 146, column: 12, scope: !229, inlinedAt: !230)
!236 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !237)
!237 = distinct !DILocation(line: 144, column: 24, scope: !234, inlinedAt: !235)
!238 = !DILocation(line: 143, column: 24, scope: !239, inlinedAt: !240)
!239 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 30>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!240 = distinct !DILocation(line: 146, column: 12, scope: !234, inlinedAt: !235)
!241 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !242)
!242 = distinct !DILocation(line: 144, column: 24, scope: !239, inlinedAt: !240)
!243 = !DILocation(line: 143, column: 24, scope: !244, inlinedAt: !245)
!244 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 31>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!245 = distinct !DILocation(line: 146, column: 12, scope: !239, inlinedAt: !240)
!246 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !247)
!247 = distinct !DILocation(line: 144, column: 24, scope: !244, inlinedAt: !245)
!248 = !DILocation(line: 193, column: 5, scope: !78, inlinedAt: !79)
!249 = !DILocation(line: 317, column: 21, scope: !11)
!250 = !DILocation(line: 306, column: 45, scope: !11)
!251 = distinct !{!251, !16, !252, !253}
!252 = !DILocation(line: 310, column: 5, scope: !11)
!253 = !{!"llvm.loop.mustprogress"}
!254 = !DILocation(line: 318, column: 44, scope: !255, inlinedAt: !257)
!255 = distinct !DISubprogram(name: "sqrtf", scope: !256, file: !256, line: 318, type: !12, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!256 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!257 = distinct !DILocation(line: 320, column: 21, scope: !11)
!258 = !DILocation(line: 320, column: 19, scope: !11)
!259 = !DILocation(line: 321, column: 19, scope: !11)
!260 = !DILocation(line: 322, column: 5, scope: !11)
!261 = !DILocation(line: 323, column: 5, scope: !11)
!262 = !DILocation(line: 324, column: 10, scope: !11)
!263 = !DILocation(line: 327, column: 5, scope: !11)
!264 = !DILocation(line: 327, column: 45, scope: !11)
!265 = !DILocation(line: 328, column: 33, scope: !11)
!266 = !DILocation(line: 329, column: 15, scope: !11)
!267 = !DILocation(line: 328, column: 29, scope: !11)
!268 = !DILocation(line: 330, column: 20, scope: !11)
!269 = !DILocation(line: 330, column: 38, scope: !11)
!270 = !DILocation(line: 330, column: 36, scope: !11)
!271 = !DILocation(line: 330, column: 30, scope: !11)
!272 = !DILocation(line: 330, column: 13, scope: !11)
!273 = !DILocation(line: 330, column: 18, scope: !11)
!274 = !DILocation(line: 331, column: 9, scope: !11)
!275 = !DILocation(line: 333, column: 1, scope: !11)
!276 = distinct !{!276, !263, !277, !253}
!277 = !DILocation(line: 332, column: 5, scope: !11)
!278 = distinct !DISubprogram(name: "softmax_gpu", scope: !7, file: !7, line: 356, type: !12, scopeLine: 356, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!279 = !DILocation(line: 53, column: 3, scope: !280, inlinedAt: !282)
!280 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !281, file: !281, line: 53, type: !12, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!281 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!282 = distinct !DILocation(line: 357, column: 15, scope: !278)
!283 = !DILocation(line: 79, column: 3, scope: !284, inlinedAt: !285)
!284 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !281, file: !281, line: 79, type: !12, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!285 = distinct !DILocation(line: 358, column: 16, scope: !278)
!286 = !DILocation(line: 361, column: 25, scope: !278)
!287 = !DILocation(line: 361, column: 21, scope: !278)
!288 = !DILocation(line: 361, column: 34, scope: !278)
!289 = !DILocation(line: 362, scope: !278)
!290 = !DILocation(line: 362, column: 32, scope: !278)
!291 = !DILocation(line: 362, column: 5, scope: !278)
!292 = !DILocation(line: 123, column: 47, scope: !33, inlinedAt: !293)
!293 = distinct !DILocation(line: 125, column: 3, scope: !36, inlinedAt: !294)
!294 = distinct !DILocation(line: 356, column: 12, scope: !295, inlinedAt: !296)
!295 = distinct !DISubprogram(name: "Reduce<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !39, file: !39, line: 354, type: !12, scopeLine: 355, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!296 = distinct !DILocation(line: 370, column: 33, scope: !278)
!297 = !DILocation(line: 0, scope: !278)
!298 = !DILocation(line: 388, column: 3, scope: !30, inlinedAt: !299)
!299 = distinct !DILocation(line: 124, column: 17, scope: !33, inlinedAt: !293)
!300 = !DILocation(line: 249, column: 35, scope: !301, inlinedAt: !302)
!301 = distinct !DISubprogram(name: "Reduce<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !34, file: !34, line: 241, type: !12, scopeLine: 242, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!302 = distinct !DILocation(line: 356, column: 55, scope: !295, inlinedAt: !296)
!303 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !305)
!304 = distinct !DISubprogram(name: "ShuffleDown<32, float>", scope: !31, file: !31, line: 603, type: !12, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!305 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !307)
!306 = distinct !DISubprogram(name: "ReduceStep<float, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !44, file: !44, line: 450, type: !12, scopeLine: 451, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!307 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !309)
!308 = distinct !DISubprogram(name: "ReduceStep<float, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !44, file: !44, line: 511, type: !12, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!309 = distinct !DILocation(line: 534, column: 13, scope: !310, inlinedAt: !311)
!310 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 0>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!311 = distinct !DILocation(line: 601, column: 5, scope: !312, inlinedAt: !313)
!312 = distinct !DISubprogram(name: "ReduceImpl<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !44, file: !44, line: 594, type: !12, scopeLine: 595, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!313 = distinct !DILocation(line: 672, column: 12, scope: !314, inlinedAt: !315)
!314 = distinct !DISubprogram(name: "Reduce<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !44, file: !44, line: 670, type: !12, scopeLine: 671, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!315 = distinct !DILocation(line: 250, column: 36, scope: !301, inlinedAt: !302)
!316 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !318)
!317 = distinct !DISubprogram(name: "SHFL_DOWN_SYNC", scope: !31, file: !31, line: 307, type: !12, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!318 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !305)
!319 = !{i64 20483525}
!320 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !305)
!321 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !307)
!322 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !323)
!323 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !324)
!324 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !325)
!325 = distinct !DILocation(line: 534, column: 13, scope: !326, inlinedAt: !327)
!326 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 1>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!327 = distinct !DILocation(line: 536, column: 5, scope: !310, inlinedAt: !311)
!328 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !329)
!329 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !323)
!330 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !323)
!331 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !324)
!332 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !333)
!333 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !334)
!334 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !335)
!335 = distinct !DILocation(line: 534, column: 13, scope: !336, inlinedAt: !337)
!336 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 2>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!337 = distinct !DILocation(line: 536, column: 5, scope: !326, inlinedAt: !327)
!338 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !339)
!339 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !333)
!340 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !333)
!341 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !334)
!342 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !343)
!343 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !344)
!344 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !345)
!345 = distinct !DILocation(line: 534, column: 13, scope: !346, inlinedAt: !347)
!346 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 3>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!347 = distinct !DILocation(line: 536, column: 5, scope: !336, inlinedAt: !337)
!348 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !349)
!349 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !343)
!350 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !343)
!351 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !344)
!352 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !353)
!353 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !354)
!354 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !355)
!355 = distinct !DILocation(line: 534, column: 13, scope: !356, inlinedAt: !357)
!356 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 4>", scope: !44, file: !44, line: 532, type: !12, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!357 = distinct !DILocation(line: 536, column: 5, scope: !346, inlinedAt: !347)
!358 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !359)
!359 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !353)
!360 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !353)
!361 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !354)
!362 = !DILocation(line: 182, column: 17, scope: !363, inlinedAt: !364)
!363 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !34, file: !34, line: 179, type: !12, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!364 = distinct !DILocation(line: 253, column: 12, scope: !301, inlinedAt: !302)
!365 = !DILocation(line: 62, column: 8, scope: !83, inlinedAt: !366)
!366 = distinct !DILocation(line: 184, column: 7, scope: !363, inlinedAt: !364)
!367 = !DILocation(line: 185, column: 5, scope: !363, inlinedAt: !364)
!368 = !DILocation(line: 240, column: 3, scope: !88, inlinedAt: !369)
!369 = distinct !DILocation(line: 187, column: 5, scope: !363, inlinedAt: !364)
!370 = !DILocation(line: 190, column: 20, scope: !363, inlinedAt: !364)
!371 = !DILocation(line: 143, column: 24, scope: !372, inlinedAt: !373)
!372 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 1>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!373 = distinct !DILocation(line: 192, column: 24, scope: !363, inlinedAt: !364)
!374 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !377)
!375 = distinct !DISubprogram(name: "operator()<float &, float &>", scope: !376, file: !376, line: 152, type: !12, scopeLine: 153, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!376 = !DIFile(filename: "/opt/cuda/include/cub/thread/thread_operators.cuh", directory: "")
!377 = distinct !DILocation(line: 144, column: 24, scope: !372, inlinedAt: !373)
!378 = !DILocation(line: 143, column: 24, scope: !379, inlinedAt: !380)
!379 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 2>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!380 = distinct !DILocation(line: 146, column: 12, scope: !372, inlinedAt: !373)
!381 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !382)
!382 = distinct !DILocation(line: 144, column: 24, scope: !379, inlinedAt: !380)
!383 = !DILocation(line: 143, column: 24, scope: !384, inlinedAt: !385)
!384 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 3>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!385 = distinct !DILocation(line: 146, column: 12, scope: !379, inlinedAt: !380)
!386 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !387)
!387 = distinct !DILocation(line: 144, column: 24, scope: !384, inlinedAt: !385)
!388 = !DILocation(line: 143, column: 24, scope: !389, inlinedAt: !390)
!389 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 4>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!390 = distinct !DILocation(line: 146, column: 12, scope: !384, inlinedAt: !385)
!391 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !392)
!392 = distinct !DILocation(line: 144, column: 24, scope: !389, inlinedAt: !390)
!393 = !DILocation(line: 143, column: 24, scope: !394, inlinedAt: !395)
!394 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 5>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!395 = distinct !DILocation(line: 146, column: 12, scope: !389, inlinedAt: !390)
!396 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !397)
!397 = distinct !DILocation(line: 144, column: 24, scope: !394, inlinedAt: !395)
!398 = !DILocation(line: 143, column: 24, scope: !399, inlinedAt: !400)
!399 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 6>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!400 = distinct !DILocation(line: 146, column: 12, scope: !394, inlinedAt: !395)
!401 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !402)
!402 = distinct !DILocation(line: 144, column: 24, scope: !399, inlinedAt: !400)
!403 = !DILocation(line: 143, column: 24, scope: !404, inlinedAt: !405)
!404 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 7>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!405 = distinct !DILocation(line: 146, column: 12, scope: !399, inlinedAt: !400)
!406 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !407)
!407 = distinct !DILocation(line: 144, column: 24, scope: !404, inlinedAt: !405)
!408 = !DILocation(line: 143, column: 24, scope: !409, inlinedAt: !410)
!409 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 8>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!410 = distinct !DILocation(line: 146, column: 12, scope: !404, inlinedAt: !405)
!411 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !412)
!412 = distinct !DILocation(line: 144, column: 24, scope: !409, inlinedAt: !410)
!413 = !DILocation(line: 143, column: 24, scope: !414, inlinedAt: !415)
!414 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 9>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!415 = distinct !DILocation(line: 146, column: 12, scope: !409, inlinedAt: !410)
!416 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !417)
!417 = distinct !DILocation(line: 144, column: 24, scope: !414, inlinedAt: !415)
!418 = !DILocation(line: 143, column: 24, scope: !419, inlinedAt: !420)
!419 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 10>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!420 = distinct !DILocation(line: 146, column: 12, scope: !414, inlinedAt: !415)
!421 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !422)
!422 = distinct !DILocation(line: 144, column: 24, scope: !419, inlinedAt: !420)
!423 = !DILocation(line: 143, column: 24, scope: !424, inlinedAt: !425)
!424 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 11>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!425 = distinct !DILocation(line: 146, column: 12, scope: !419, inlinedAt: !420)
!426 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !427)
!427 = distinct !DILocation(line: 144, column: 24, scope: !424, inlinedAt: !425)
!428 = !DILocation(line: 143, column: 24, scope: !429, inlinedAt: !430)
!429 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 12>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!430 = distinct !DILocation(line: 146, column: 12, scope: !424, inlinedAt: !425)
!431 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !432)
!432 = distinct !DILocation(line: 144, column: 24, scope: !429, inlinedAt: !430)
!433 = !DILocation(line: 143, column: 24, scope: !434, inlinedAt: !435)
!434 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 13>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!435 = distinct !DILocation(line: 146, column: 12, scope: !429, inlinedAt: !430)
!436 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !437)
!437 = distinct !DILocation(line: 144, column: 24, scope: !434, inlinedAt: !435)
!438 = !DILocation(line: 143, column: 24, scope: !439, inlinedAt: !440)
!439 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 14>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!440 = distinct !DILocation(line: 146, column: 12, scope: !434, inlinedAt: !435)
!441 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !442)
!442 = distinct !DILocation(line: 144, column: 24, scope: !439, inlinedAt: !440)
!443 = !DILocation(line: 143, column: 24, scope: !444, inlinedAt: !445)
!444 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 15>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!445 = distinct !DILocation(line: 146, column: 12, scope: !439, inlinedAt: !440)
!446 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !447)
!447 = distinct !DILocation(line: 144, column: 24, scope: !444, inlinedAt: !445)
!448 = !DILocation(line: 143, column: 24, scope: !449, inlinedAt: !450)
!449 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 16>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!450 = distinct !DILocation(line: 146, column: 12, scope: !444, inlinedAt: !445)
!451 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !452)
!452 = distinct !DILocation(line: 144, column: 24, scope: !449, inlinedAt: !450)
!453 = !DILocation(line: 143, column: 24, scope: !454, inlinedAt: !455)
!454 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 17>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!455 = distinct !DILocation(line: 146, column: 12, scope: !449, inlinedAt: !450)
!456 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !457)
!457 = distinct !DILocation(line: 144, column: 24, scope: !454, inlinedAt: !455)
!458 = !DILocation(line: 143, column: 24, scope: !459, inlinedAt: !460)
!459 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 18>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!460 = distinct !DILocation(line: 146, column: 12, scope: !454, inlinedAt: !455)
!461 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !462)
!462 = distinct !DILocation(line: 144, column: 24, scope: !459, inlinedAt: !460)
!463 = !DILocation(line: 143, column: 24, scope: !464, inlinedAt: !465)
!464 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 19>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!465 = distinct !DILocation(line: 146, column: 12, scope: !459, inlinedAt: !460)
!466 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !467)
!467 = distinct !DILocation(line: 144, column: 24, scope: !464, inlinedAt: !465)
!468 = !DILocation(line: 143, column: 24, scope: !469, inlinedAt: !470)
!469 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 20>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!470 = distinct !DILocation(line: 146, column: 12, scope: !464, inlinedAt: !465)
!471 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !472)
!472 = distinct !DILocation(line: 144, column: 24, scope: !469, inlinedAt: !470)
!473 = !DILocation(line: 143, column: 24, scope: !474, inlinedAt: !475)
!474 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 21>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!475 = distinct !DILocation(line: 146, column: 12, scope: !469, inlinedAt: !470)
!476 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !477)
!477 = distinct !DILocation(line: 144, column: 24, scope: !474, inlinedAt: !475)
!478 = !DILocation(line: 143, column: 24, scope: !479, inlinedAt: !480)
!479 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 22>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!480 = distinct !DILocation(line: 146, column: 12, scope: !474, inlinedAt: !475)
!481 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !482)
!482 = distinct !DILocation(line: 144, column: 24, scope: !479, inlinedAt: !480)
!483 = !DILocation(line: 143, column: 24, scope: !484, inlinedAt: !485)
!484 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 23>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!485 = distinct !DILocation(line: 146, column: 12, scope: !479, inlinedAt: !480)
!486 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !487)
!487 = distinct !DILocation(line: 144, column: 24, scope: !484, inlinedAt: !485)
!488 = !DILocation(line: 143, column: 24, scope: !489, inlinedAt: !490)
!489 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 24>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!490 = distinct !DILocation(line: 146, column: 12, scope: !484, inlinedAt: !485)
!491 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !492)
!492 = distinct !DILocation(line: 144, column: 24, scope: !489, inlinedAt: !490)
!493 = !DILocation(line: 143, column: 24, scope: !494, inlinedAt: !495)
!494 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 25>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!495 = distinct !DILocation(line: 146, column: 12, scope: !489, inlinedAt: !490)
!496 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !497)
!497 = distinct !DILocation(line: 144, column: 24, scope: !494, inlinedAt: !495)
!498 = !DILocation(line: 143, column: 24, scope: !499, inlinedAt: !500)
!499 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 26>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!500 = distinct !DILocation(line: 146, column: 12, scope: !494, inlinedAt: !495)
!501 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !502)
!502 = distinct !DILocation(line: 144, column: 24, scope: !499, inlinedAt: !500)
!503 = !DILocation(line: 143, column: 24, scope: !504, inlinedAt: !505)
!504 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 27>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!505 = distinct !DILocation(line: 146, column: 12, scope: !499, inlinedAt: !500)
!506 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !507)
!507 = distinct !DILocation(line: 144, column: 24, scope: !504, inlinedAt: !505)
!508 = !DILocation(line: 143, column: 24, scope: !509, inlinedAt: !510)
!509 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 28>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!510 = distinct !DILocation(line: 146, column: 12, scope: !504, inlinedAt: !505)
!511 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !512)
!512 = distinct !DILocation(line: 144, column: 24, scope: !509, inlinedAt: !510)
!513 = !DILocation(line: 143, column: 24, scope: !514, inlinedAt: !515)
!514 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 29>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!515 = distinct !DILocation(line: 146, column: 12, scope: !509, inlinedAt: !510)
!516 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !517)
!517 = distinct !DILocation(line: 144, column: 24, scope: !514, inlinedAt: !515)
!518 = !DILocation(line: 143, column: 24, scope: !519, inlinedAt: !520)
!519 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 30>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!520 = distinct !DILocation(line: 146, column: 12, scope: !514, inlinedAt: !515)
!521 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !522)
!522 = distinct !DILocation(line: 144, column: 24, scope: !519, inlinedAt: !520)
!523 = !DILocation(line: 143, column: 24, scope: !524, inlinedAt: !525)
!524 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 31>", scope: !34, file: !34, line: 138, type: !12, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!525 = distinct !DILocation(line: 146, column: 12, scope: !519, inlinedAt: !520)
!526 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !527)
!527 = distinct !DILocation(line: 144, column: 24, scope: !524, inlinedAt: !525)
!528 = !DILocation(line: 193, column: 5, scope: !363, inlinedAt: !364)
!529 = !DILocation(line: 371, column: 21, scope: !278)
!530 = !DILocation(line: 363, column: 13, scope: !278)
!531 = !DILocation(line: 363, column: 18, scope: !278)
!532 = distinct !{!532, !291, !533, !253}
!533 = !DILocation(line: 366, column: 5, scope: !278)
!534 = !DILocation(line: 372, column: 20, scope: !278)
!535 = !DILocation(line: 373, column: 5, scope: !278)
!536 = !DILocation(line: 374, column: 5, scope: !278)
!537 = !DILocation(line: 375, column: 15, scope: !278)
!538 = !DILocation(line: 379, column: 5, scope: !278)
!539 = !DILocation(line: 388, column: 3, scope: !30, inlinedAt: !540)
!540 = distinct !DILocation(line: 124, column: 17, scope: !33, inlinedAt: !541)
!541 = distinct !DILocation(line: 125, column: 3, scope: !36, inlinedAt: !542)
!542 = distinct !DILocation(line: 517, column: 12, scope: !38, inlinedAt: !543)
!543 = distinct !DILocation(line: 383, column: 29, scope: !278)
!544 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !545)
!545 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !546)
!546 = distinct !DILocation(line: 534, column: 13, scope: !48, inlinedAt: !547)
!547 = distinct !DILocation(line: 601, column: 5, scope: !50, inlinedAt: !548)
!548 = distinct !DILocation(line: 672, column: 12, scope: !52, inlinedAt: !549)
!549 = distinct !DILocation(line: 220, column: 36, scope: !54, inlinedAt: !550)
!550 = distinct !DILocation(line: 517, column: 55, scope: !38, inlinedAt: !543)
!551 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !552)
!552 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !553)
!553 = distinct !DILocation(line: 534, column: 13, scope: !60, inlinedAt: !554)
!554 = distinct !DILocation(line: 536, column: 5, scope: !48, inlinedAt: !547)
!555 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !556)
!556 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !557)
!557 = distinct !DILocation(line: 534, column: 13, scope: !65, inlinedAt: !558)
!558 = distinct !DILocation(line: 536, column: 5, scope: !60, inlinedAt: !554)
!559 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !560)
!560 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !561)
!561 = distinct !DILocation(line: 534, column: 13, scope: !70, inlinedAt: !562)
!562 = distinct !DILocation(line: 536, column: 5, scope: !65, inlinedAt: !558)
!563 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !564)
!564 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !565)
!565 = distinct !DILocation(line: 534, column: 13, scope: !75, inlinedAt: !566)
!566 = distinct !DILocation(line: 536, column: 5, scope: !70, inlinedAt: !562)
!567 = !DILocation(line: 182, column: 17, scope: !78, inlinedAt: !568)
!568 = distinct !DILocation(line: 223, column: 12, scope: !54, inlinedAt: !550)
!569 = !DILocation(line: 62, column: 8, scope: !83, inlinedAt: !570)
!570 = distinct !DILocation(line: 184, column: 7, scope: !78, inlinedAt: !568)
!571 = !DILocation(line: 185, column: 5, scope: !78, inlinedAt: !568)
!572 = !DILocation(line: 240, column: 3, scope: !88, inlinedAt: !573)
!573 = distinct !DILocation(line: 187, column: 5, scope: !78, inlinedAt: !568)
!574 = !DILocation(line: 190, column: 20, scope: !78, inlinedAt: !568)
!575 = !DILocation(line: 143, column: 24, scope: !92, inlinedAt: !576)
!576 = distinct !DILocation(line: 192, column: 24, scope: !78, inlinedAt: !568)
!577 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !578)
!578 = distinct !DILocation(line: 144, column: 24, scope: !92, inlinedAt: !576)
!579 = !DILocation(line: 143, column: 24, scope: !99, inlinedAt: !580)
!580 = distinct !DILocation(line: 146, column: 12, scope: !92, inlinedAt: !576)
!581 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !582)
!582 = distinct !DILocation(line: 144, column: 24, scope: !99, inlinedAt: !580)
!583 = !DILocation(line: 143, column: 24, scope: !104, inlinedAt: !584)
!584 = distinct !DILocation(line: 146, column: 12, scope: !99, inlinedAt: !580)
!585 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !586)
!586 = distinct !DILocation(line: 144, column: 24, scope: !104, inlinedAt: !584)
!587 = !DILocation(line: 143, column: 24, scope: !109, inlinedAt: !588)
!588 = distinct !DILocation(line: 146, column: 12, scope: !104, inlinedAt: !584)
!589 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !590)
!590 = distinct !DILocation(line: 144, column: 24, scope: !109, inlinedAt: !588)
!591 = !DILocation(line: 143, column: 24, scope: !114, inlinedAt: !592)
!592 = distinct !DILocation(line: 146, column: 12, scope: !109, inlinedAt: !588)
!593 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !594)
!594 = distinct !DILocation(line: 144, column: 24, scope: !114, inlinedAt: !592)
!595 = !DILocation(line: 143, column: 24, scope: !119, inlinedAt: !596)
!596 = distinct !DILocation(line: 146, column: 12, scope: !114, inlinedAt: !592)
!597 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !598)
!598 = distinct !DILocation(line: 144, column: 24, scope: !119, inlinedAt: !596)
!599 = !DILocation(line: 143, column: 24, scope: !124, inlinedAt: !600)
!600 = distinct !DILocation(line: 146, column: 12, scope: !119, inlinedAt: !596)
!601 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !602)
!602 = distinct !DILocation(line: 144, column: 24, scope: !124, inlinedAt: !600)
!603 = !DILocation(line: 143, column: 24, scope: !129, inlinedAt: !604)
!604 = distinct !DILocation(line: 146, column: 12, scope: !124, inlinedAt: !600)
!605 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !606)
!606 = distinct !DILocation(line: 144, column: 24, scope: !129, inlinedAt: !604)
!607 = !DILocation(line: 143, column: 24, scope: !134, inlinedAt: !608)
!608 = distinct !DILocation(line: 146, column: 12, scope: !129, inlinedAt: !604)
!609 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !610)
!610 = distinct !DILocation(line: 144, column: 24, scope: !134, inlinedAt: !608)
!611 = !DILocation(line: 143, column: 24, scope: !139, inlinedAt: !612)
!612 = distinct !DILocation(line: 146, column: 12, scope: !134, inlinedAt: !608)
!613 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !614)
!614 = distinct !DILocation(line: 144, column: 24, scope: !139, inlinedAt: !612)
!615 = !DILocation(line: 143, column: 24, scope: !144, inlinedAt: !616)
!616 = distinct !DILocation(line: 146, column: 12, scope: !139, inlinedAt: !612)
!617 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !618)
!618 = distinct !DILocation(line: 144, column: 24, scope: !144, inlinedAt: !616)
!619 = !DILocation(line: 143, column: 24, scope: !149, inlinedAt: !620)
!620 = distinct !DILocation(line: 146, column: 12, scope: !144, inlinedAt: !616)
!621 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !622)
!622 = distinct !DILocation(line: 144, column: 24, scope: !149, inlinedAt: !620)
!623 = !DILocation(line: 143, column: 24, scope: !154, inlinedAt: !624)
!624 = distinct !DILocation(line: 146, column: 12, scope: !149, inlinedAt: !620)
!625 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !626)
!626 = distinct !DILocation(line: 144, column: 24, scope: !154, inlinedAt: !624)
!627 = !DILocation(line: 143, column: 24, scope: !159, inlinedAt: !628)
!628 = distinct !DILocation(line: 146, column: 12, scope: !154, inlinedAt: !624)
!629 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !630)
!630 = distinct !DILocation(line: 144, column: 24, scope: !159, inlinedAt: !628)
!631 = !DILocation(line: 143, column: 24, scope: !164, inlinedAt: !632)
!632 = distinct !DILocation(line: 146, column: 12, scope: !159, inlinedAt: !628)
!633 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !634)
!634 = distinct !DILocation(line: 144, column: 24, scope: !164, inlinedAt: !632)
!635 = !DILocation(line: 143, column: 24, scope: !169, inlinedAt: !636)
!636 = distinct !DILocation(line: 146, column: 12, scope: !164, inlinedAt: !632)
!637 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !638)
!638 = distinct !DILocation(line: 144, column: 24, scope: !169, inlinedAt: !636)
!639 = !DILocation(line: 143, column: 24, scope: !174, inlinedAt: !640)
!640 = distinct !DILocation(line: 146, column: 12, scope: !169, inlinedAt: !636)
!641 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !642)
!642 = distinct !DILocation(line: 144, column: 24, scope: !174, inlinedAt: !640)
!643 = !DILocation(line: 143, column: 24, scope: !179, inlinedAt: !644)
!644 = distinct !DILocation(line: 146, column: 12, scope: !174, inlinedAt: !640)
!645 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !646)
!646 = distinct !DILocation(line: 144, column: 24, scope: !179, inlinedAt: !644)
!647 = !DILocation(line: 143, column: 24, scope: !184, inlinedAt: !648)
!648 = distinct !DILocation(line: 146, column: 12, scope: !179, inlinedAt: !644)
!649 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !650)
!650 = distinct !DILocation(line: 144, column: 24, scope: !184, inlinedAt: !648)
!651 = !DILocation(line: 143, column: 24, scope: !189, inlinedAt: !652)
!652 = distinct !DILocation(line: 146, column: 12, scope: !184, inlinedAt: !648)
!653 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !654)
!654 = distinct !DILocation(line: 144, column: 24, scope: !189, inlinedAt: !652)
!655 = !DILocation(line: 143, column: 24, scope: !194, inlinedAt: !656)
!656 = distinct !DILocation(line: 146, column: 12, scope: !189, inlinedAt: !652)
!657 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !658)
!658 = distinct !DILocation(line: 144, column: 24, scope: !194, inlinedAt: !656)
!659 = !DILocation(line: 143, column: 24, scope: !199, inlinedAt: !660)
!660 = distinct !DILocation(line: 146, column: 12, scope: !194, inlinedAt: !656)
!661 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !662)
!662 = distinct !DILocation(line: 144, column: 24, scope: !199, inlinedAt: !660)
!663 = !DILocation(line: 143, column: 24, scope: !204, inlinedAt: !664)
!664 = distinct !DILocation(line: 146, column: 12, scope: !199, inlinedAt: !660)
!665 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !666)
!666 = distinct !DILocation(line: 144, column: 24, scope: !204, inlinedAt: !664)
!667 = !DILocation(line: 143, column: 24, scope: !209, inlinedAt: !668)
!668 = distinct !DILocation(line: 146, column: 12, scope: !204, inlinedAt: !664)
!669 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !670)
!670 = distinct !DILocation(line: 144, column: 24, scope: !209, inlinedAt: !668)
!671 = !DILocation(line: 143, column: 24, scope: !214, inlinedAt: !672)
!672 = distinct !DILocation(line: 146, column: 12, scope: !209, inlinedAt: !668)
!673 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !674)
!674 = distinct !DILocation(line: 144, column: 24, scope: !214, inlinedAt: !672)
!675 = !DILocation(line: 143, column: 24, scope: !219, inlinedAt: !676)
!676 = distinct !DILocation(line: 146, column: 12, scope: !214, inlinedAt: !672)
!677 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !678)
!678 = distinct !DILocation(line: 144, column: 24, scope: !219, inlinedAt: !676)
!679 = !DILocation(line: 143, column: 24, scope: !224, inlinedAt: !680)
!680 = distinct !DILocation(line: 146, column: 12, scope: !219, inlinedAt: !676)
!681 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !682)
!682 = distinct !DILocation(line: 144, column: 24, scope: !224, inlinedAt: !680)
!683 = !DILocation(line: 143, column: 24, scope: !229, inlinedAt: !684)
!684 = distinct !DILocation(line: 146, column: 12, scope: !224, inlinedAt: !680)
!685 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !686)
!686 = distinct !DILocation(line: 144, column: 24, scope: !229, inlinedAt: !684)
!687 = !DILocation(line: 143, column: 24, scope: !234, inlinedAt: !688)
!688 = distinct !DILocation(line: 146, column: 12, scope: !229, inlinedAt: !684)
!689 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !690)
!690 = distinct !DILocation(line: 144, column: 24, scope: !234, inlinedAt: !688)
!691 = !DILocation(line: 143, column: 24, scope: !239, inlinedAt: !692)
!692 = distinct !DILocation(line: 146, column: 12, scope: !234, inlinedAt: !688)
!693 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !694)
!694 = distinct !DILocation(line: 144, column: 24, scope: !239, inlinedAt: !692)
!695 = !DILocation(line: 143, column: 24, scope: !244, inlinedAt: !696)
!696 = distinct !DILocation(line: 146, column: 12, scope: !239, inlinedAt: !692)
!697 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !698)
!698 = distinct !DILocation(line: 144, column: 24, scope: !244, inlinedAt: !696)
!699 = !DILocation(line: 193, column: 5, scope: !78, inlinedAt: !568)
!700 = !DILocation(line: 384, column: 21, scope: !278)
!701 = !DILocation(line: 380, column: 21, scope: !278)
!702 = !DILocation(line: 380, column: 26, scope: !278)
!703 = !DILocation(line: 113, column: 43, scope: !704, inlinedAt: !705)
!704 = distinct !DISubprogram(name: "expf", scope: !256, file: !256, line: 113, type: !12, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!705 = distinct !DILocation(line: 380, column: 16, scope: !278)
!706 = !DILocation(line: 380, column: 14, scope: !278)
!707 = !DILocation(line: 381, column: 13, scope: !278)
!708 = !DILocation(line: 379, column: 35, scope: !278)
!709 = !DILocation(line: 379, column: 25, scope: !278)
!710 = distinct !{!710, !538, !711, !253}
!711 = !DILocation(line: 382, column: 5, scope: !278)
!712 = !DILocation(line: 385, column: 20, scope: !278)
!713 = !DILocation(line: 386, column: 5, scope: !278)
!714 = !DILocation(line: 387, column: 5, scope: !278)
!715 = !DILocation(line: 388, column: 11, scope: !278)
!716 = !DILocation(line: 391, column: 5, scope: !278)
!717 = !DILocation(line: 394, column: 1, scope: !278)
!718 = !DILocation(line: 392, column: 9, scope: !278)
!719 = !DILocation(line: 392, column: 14, scope: !278)
!720 = !DILocation(line: 391, column: 35, scope: !278)
!721 = !DILocation(line: 391, column: 25, scope: !278)
!722 = distinct !{!722, !716, !723, !253}
!723 = !DILocation(line: 393, column: 5, scope: !278)
!724 = distinct !DISubprogram(name: "RoPe_rotation_kernel", scope: !7, file: !7, line: 448, type: !12, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!725 = !DILocation(line: 53, column: 3, scope: !280, inlinedAt: !726)
!726 = distinct !DILocation(line: 449, column: 13, scope: !724)
!727 = !DILocation(line: 449, column: 25, scope: !724)
!728 = !DILocation(line: 450, column: 22, scope: !724)
!729 = !DILocation(line: 451, column: 40, scope: !724)
!730 = !DILocation(line: 451, column: 58, scope: !724)
!731 = !DILocation(line: 451, column: 49, scope: !724)
!732 = !DILocation(line: 235, column: 54, scope: !733, inlinedAt: !734)
!733 = distinct !DISubprogram(name: "powf", scope: !256, file: !256, line: 235, type: !12, scopeLine: 235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!734 = distinct !DILocation(line: 451, column: 25, scope: !724)
!735 = !{i32 21684}
!736 = !DILocation(line: 451, column: 23, scope: !724)
!737 = !DILocation(line: 452, column: 17, scope: !724)
!738 = !DILocation(line: 452, column: 21, scope: !724)
!739 = !DILocation(line: 88, column: 10, scope: !740, inlinedAt: !741)
!740 = distinct !DISubprogram(name: "cosf", scope: !256, file: !256, line: 87, type: !12, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!741 = distinct !DILocation(line: 453, column: 17, scope: !724)
!742 = !{i64 94819642536032}
!743 = !{i32 33516, i32 33520, i32 33565, i32 33610}
!744 = distinct !{!744, !745}
!745 = !{!"llvm.loop.unroll.count", i32 1}
!746 = !DILocation(line: 311, column: 10, scope: !747, inlinedAt: !748)
!747 = distinct !DISubprogram(name: "sinf", scope: !256, file: !256, line: 310, type: !12, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!748 = distinct !DILocation(line: 454, column: 17, scope: !724)
!749 = !{i64 94819642536160}
!750 = distinct !{!750, !745}
!751 = !DILocation(line: 455, column: 18, scope: !724)
!752 = !DILocation(line: 458, column: 20, scope: !724)
!753 = !DILocation(line: 459, column: 20, scope: !724)
!754 = !DILocation(line: 460, column: 23, scope: !724)
!755 = !DILocation(line: 460, column: 34, scope: !724)
!756 = !DILocation(line: 460, column: 29, scope: !724)
!757 = !DILocation(line: 460, column: 18, scope: !724)
!758 = !DILocation(line: 461, column: 23, scope: !724)
!759 = !DILocation(line: 461, column: 34, scope: !724)
!760 = !DILocation(line: 461, column: 29, scope: !724)
!761 = !DILocation(line: 461, column: 18, scope: !724)
!762 = !DILocation(line: 456, column: 5, scope: !724)
!763 = !DILocation(line: 0, scope: !724)
!764 = !DILocation(line: 463, column: 1, scope: !724)
!765 = distinct !DISubprogram(name: "multi_head_attention_kernel", scope: !7, file: !7, line: 489, type: !12, scopeLine: 489, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!766 = !DILocation(line: 66, column: 3, scope: !767, inlinedAt: !768)
!767 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !281, file: !281, line: 66, type: !12, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!768 = distinct !DILocation(line: 490, column: 13, scope: !765)
!769 = !DILocation(line: 492, column: 23, scope: !765)
!770 = !DILocation(line: 492, column: 19, scope: !765)
!771 = !DILocation(line: 494, column: 27, scope: !765)
!772 = !DILocation(line: 494, column: 23, scope: !765)
!773 = !DILocation(line: 53, column: 3, scope: !280, inlinedAt: !774)
!774 = distinct !DILocation(line: 497, column: 18, scope: !765)
!775 = !DILocation(line: 497, column: 33, scope: !765)
!776 = !DILocation(line: 497, column: 5, scope: !765)
!777 = !DILocation(line: 79, column: 3, scope: !284, inlinedAt: !778)
!778 = distinct !DILocation(line: 358, column: 16, scope: !278, inlinedAt: !779)
!779 = distinct !DILocation(line: 513, column: 5, scope: !765)
!780 = !DILocation(line: 510, column: 5, scope: !765)
!781 = !{!782}
!782 = distinct !{!782, !783, !"_Z11softmax_gpuPfi: argument 0"}
!783 = distinct !{!783, !"_Z11softmax_gpuPfi"}
!784 = !DILocation(line: 513, column: 5, scope: !765)
!785 = !DILocation(line: 361, column: 21, scope: !278, inlinedAt: !779)
!786 = !DILocation(line: 361, column: 34, scope: !278, inlinedAt: !779)
!787 = !DILocation(line: 362, scope: !278, inlinedAt: !779)
!788 = !DILocation(line: 362, column: 32, scope: !278, inlinedAt: !779)
!789 = !DILocation(line: 362, column: 5, scope: !278, inlinedAt: !779)
!790 = !DILocation(line: 123, column: 47, scope: !33, inlinedAt: !791)
!791 = distinct !DILocation(line: 125, column: 3, scope: !36, inlinedAt: !792)
!792 = distinct !DILocation(line: 356, column: 12, scope: !295, inlinedAt: !793)
!793 = distinct !DILocation(line: 370, column: 33, scope: !278, inlinedAt: !779)
!794 = !DILocation(line: 0, scope: !278, inlinedAt: !779)
!795 = !DILocation(line: 388, column: 3, scope: !30, inlinedAt: !796)
!796 = distinct !DILocation(line: 124, column: 17, scope: !33, inlinedAt: !791)
!797 = !DILocation(line: 249, column: 35, scope: !301, inlinedAt: !798)
!798 = distinct !DILocation(line: 356, column: 55, scope: !295, inlinedAt: !793)
!799 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !800)
!800 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !801)
!801 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !802)
!802 = distinct !DILocation(line: 534, column: 13, scope: !310, inlinedAt: !803)
!803 = distinct !DILocation(line: 601, column: 5, scope: !312, inlinedAt: !804)
!804 = distinct !DILocation(line: 672, column: 12, scope: !314, inlinedAt: !805)
!805 = distinct !DILocation(line: 250, column: 36, scope: !301, inlinedAt: !798)
!806 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !807)
!807 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !800)
!808 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !800)
!809 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !801)
!810 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !811)
!811 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !812)
!812 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !813)
!813 = distinct !DILocation(line: 534, column: 13, scope: !326, inlinedAt: !814)
!814 = distinct !DILocation(line: 536, column: 5, scope: !310, inlinedAt: !803)
!815 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !816)
!816 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !811)
!817 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !811)
!818 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !812)
!819 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !820)
!820 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !821)
!821 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !822)
!822 = distinct !DILocation(line: 534, column: 13, scope: !336, inlinedAt: !823)
!823 = distinct !DILocation(line: 536, column: 5, scope: !326, inlinedAt: !814)
!824 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !825)
!825 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !820)
!826 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !820)
!827 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !821)
!828 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !829)
!829 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !830)
!830 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !831)
!831 = distinct !DILocation(line: 534, column: 13, scope: !346, inlinedAt: !832)
!832 = distinct !DILocation(line: 536, column: 5, scope: !336, inlinedAt: !823)
!833 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !834)
!834 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !829)
!835 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !829)
!836 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !830)
!837 = !DILocation(line: 620, column: 51, scope: !304, inlinedAt: !838)
!838 = distinct !DILocation(line: 454, column: 15, scope: !306, inlinedAt: !839)
!839 = distinct !DILocation(line: 513, column: 12, scope: !308, inlinedAt: !840)
!840 = distinct !DILocation(line: 534, column: 13, scope: !356, inlinedAt: !841)
!841 = distinct !DILocation(line: 536, column: 5, scope: !346, inlinedAt: !832)
!842 = !DILocation(line: 309, column: 3, scope: !317, inlinedAt: !843)
!843 = distinct !DILocation(line: 620, column: 21, scope: !304, inlinedAt: !838)
!844 = !DILocation(line: 621, column: 19, scope: !304, inlinedAt: !838)
!845 = !DILocation(line: 457, column: 26, scope: !306, inlinedAt: !839)
!846 = !DILocation(line: 182, column: 17, scope: !363, inlinedAt: !847)
!847 = distinct !DILocation(line: 253, column: 12, scope: !301, inlinedAt: !798)
!848 = !DILocation(line: 62, column: 8, scope: !83, inlinedAt: !849)
!849 = distinct !DILocation(line: 184, column: 7, scope: !363, inlinedAt: !847)
!850 = !DILocation(line: 185, column: 5, scope: !363, inlinedAt: !847)
!851 = !DILocation(line: 240, column: 3, scope: !88, inlinedAt: !852)
!852 = distinct !DILocation(line: 187, column: 5, scope: !363, inlinedAt: !847)
!853 = !DILocation(line: 190, column: 20, scope: !363, inlinedAt: !847)
!854 = !DILocation(line: 143, column: 24, scope: !372, inlinedAt: !855)
!855 = distinct !DILocation(line: 192, column: 24, scope: !363, inlinedAt: !847)
!856 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !857)
!857 = distinct !DILocation(line: 144, column: 24, scope: !372, inlinedAt: !855)
!858 = !DILocation(line: 143, column: 24, scope: !379, inlinedAt: !859)
!859 = distinct !DILocation(line: 146, column: 12, scope: !372, inlinedAt: !855)
!860 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !861)
!861 = distinct !DILocation(line: 144, column: 24, scope: !379, inlinedAt: !859)
!862 = !DILocation(line: 143, column: 24, scope: !384, inlinedAt: !863)
!863 = distinct !DILocation(line: 146, column: 12, scope: !379, inlinedAt: !859)
!864 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !865)
!865 = distinct !DILocation(line: 144, column: 24, scope: !384, inlinedAt: !863)
!866 = !DILocation(line: 143, column: 24, scope: !389, inlinedAt: !867)
!867 = distinct !DILocation(line: 146, column: 12, scope: !384, inlinedAt: !863)
!868 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !869)
!869 = distinct !DILocation(line: 144, column: 24, scope: !389, inlinedAt: !867)
!870 = !DILocation(line: 143, column: 24, scope: !394, inlinedAt: !871)
!871 = distinct !DILocation(line: 146, column: 12, scope: !389, inlinedAt: !867)
!872 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !873)
!873 = distinct !DILocation(line: 144, column: 24, scope: !394, inlinedAt: !871)
!874 = !DILocation(line: 143, column: 24, scope: !399, inlinedAt: !875)
!875 = distinct !DILocation(line: 146, column: 12, scope: !394, inlinedAt: !871)
!876 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !877)
!877 = distinct !DILocation(line: 144, column: 24, scope: !399, inlinedAt: !875)
!878 = !DILocation(line: 143, column: 24, scope: !404, inlinedAt: !879)
!879 = distinct !DILocation(line: 146, column: 12, scope: !399, inlinedAt: !875)
!880 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !881)
!881 = distinct !DILocation(line: 144, column: 24, scope: !404, inlinedAt: !879)
!882 = !DILocation(line: 143, column: 24, scope: !409, inlinedAt: !883)
!883 = distinct !DILocation(line: 146, column: 12, scope: !404, inlinedAt: !879)
!884 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !885)
!885 = distinct !DILocation(line: 144, column: 24, scope: !409, inlinedAt: !883)
!886 = !DILocation(line: 143, column: 24, scope: !414, inlinedAt: !887)
!887 = distinct !DILocation(line: 146, column: 12, scope: !409, inlinedAt: !883)
!888 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !889)
!889 = distinct !DILocation(line: 144, column: 24, scope: !414, inlinedAt: !887)
!890 = !DILocation(line: 143, column: 24, scope: !419, inlinedAt: !891)
!891 = distinct !DILocation(line: 146, column: 12, scope: !414, inlinedAt: !887)
!892 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !893)
!893 = distinct !DILocation(line: 144, column: 24, scope: !419, inlinedAt: !891)
!894 = !DILocation(line: 143, column: 24, scope: !424, inlinedAt: !895)
!895 = distinct !DILocation(line: 146, column: 12, scope: !419, inlinedAt: !891)
!896 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !897)
!897 = distinct !DILocation(line: 144, column: 24, scope: !424, inlinedAt: !895)
!898 = !DILocation(line: 143, column: 24, scope: !429, inlinedAt: !899)
!899 = distinct !DILocation(line: 146, column: 12, scope: !424, inlinedAt: !895)
!900 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !901)
!901 = distinct !DILocation(line: 144, column: 24, scope: !429, inlinedAt: !899)
!902 = !DILocation(line: 143, column: 24, scope: !434, inlinedAt: !903)
!903 = distinct !DILocation(line: 146, column: 12, scope: !429, inlinedAt: !899)
!904 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !905)
!905 = distinct !DILocation(line: 144, column: 24, scope: !434, inlinedAt: !903)
!906 = !DILocation(line: 143, column: 24, scope: !439, inlinedAt: !907)
!907 = distinct !DILocation(line: 146, column: 12, scope: !434, inlinedAt: !903)
!908 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !909)
!909 = distinct !DILocation(line: 144, column: 24, scope: !439, inlinedAt: !907)
!910 = !DILocation(line: 143, column: 24, scope: !444, inlinedAt: !911)
!911 = distinct !DILocation(line: 146, column: 12, scope: !439, inlinedAt: !907)
!912 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !913)
!913 = distinct !DILocation(line: 144, column: 24, scope: !444, inlinedAt: !911)
!914 = !DILocation(line: 143, column: 24, scope: !449, inlinedAt: !915)
!915 = distinct !DILocation(line: 146, column: 12, scope: !444, inlinedAt: !911)
!916 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !917)
!917 = distinct !DILocation(line: 144, column: 24, scope: !449, inlinedAt: !915)
!918 = !DILocation(line: 143, column: 24, scope: !454, inlinedAt: !919)
!919 = distinct !DILocation(line: 146, column: 12, scope: !449, inlinedAt: !915)
!920 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !921)
!921 = distinct !DILocation(line: 144, column: 24, scope: !454, inlinedAt: !919)
!922 = !DILocation(line: 143, column: 24, scope: !459, inlinedAt: !923)
!923 = distinct !DILocation(line: 146, column: 12, scope: !454, inlinedAt: !919)
!924 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !925)
!925 = distinct !DILocation(line: 144, column: 24, scope: !459, inlinedAt: !923)
!926 = !DILocation(line: 143, column: 24, scope: !464, inlinedAt: !927)
!927 = distinct !DILocation(line: 146, column: 12, scope: !459, inlinedAt: !923)
!928 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !929)
!929 = distinct !DILocation(line: 144, column: 24, scope: !464, inlinedAt: !927)
!930 = !DILocation(line: 143, column: 24, scope: !469, inlinedAt: !931)
!931 = distinct !DILocation(line: 146, column: 12, scope: !464, inlinedAt: !927)
!932 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !933)
!933 = distinct !DILocation(line: 144, column: 24, scope: !469, inlinedAt: !931)
!934 = !DILocation(line: 143, column: 24, scope: !474, inlinedAt: !935)
!935 = distinct !DILocation(line: 146, column: 12, scope: !469, inlinedAt: !931)
!936 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !937)
!937 = distinct !DILocation(line: 144, column: 24, scope: !474, inlinedAt: !935)
!938 = !DILocation(line: 143, column: 24, scope: !479, inlinedAt: !939)
!939 = distinct !DILocation(line: 146, column: 12, scope: !474, inlinedAt: !935)
!940 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !941)
!941 = distinct !DILocation(line: 144, column: 24, scope: !479, inlinedAt: !939)
!942 = !DILocation(line: 143, column: 24, scope: !484, inlinedAt: !943)
!943 = distinct !DILocation(line: 146, column: 12, scope: !479, inlinedAt: !939)
!944 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !945)
!945 = distinct !DILocation(line: 144, column: 24, scope: !484, inlinedAt: !943)
!946 = !DILocation(line: 143, column: 24, scope: !489, inlinedAt: !947)
!947 = distinct !DILocation(line: 146, column: 12, scope: !484, inlinedAt: !943)
!948 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !949)
!949 = distinct !DILocation(line: 144, column: 24, scope: !489, inlinedAt: !947)
!950 = !DILocation(line: 143, column: 24, scope: !494, inlinedAt: !951)
!951 = distinct !DILocation(line: 146, column: 12, scope: !489, inlinedAt: !947)
!952 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !953)
!953 = distinct !DILocation(line: 144, column: 24, scope: !494, inlinedAt: !951)
!954 = !DILocation(line: 143, column: 24, scope: !499, inlinedAt: !955)
!955 = distinct !DILocation(line: 146, column: 12, scope: !494, inlinedAt: !951)
!956 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !957)
!957 = distinct !DILocation(line: 144, column: 24, scope: !499, inlinedAt: !955)
!958 = !DILocation(line: 143, column: 24, scope: !504, inlinedAt: !959)
!959 = distinct !DILocation(line: 146, column: 12, scope: !499, inlinedAt: !955)
!960 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !961)
!961 = distinct !DILocation(line: 144, column: 24, scope: !504, inlinedAt: !959)
!962 = !DILocation(line: 143, column: 24, scope: !509, inlinedAt: !963)
!963 = distinct !DILocation(line: 146, column: 12, scope: !504, inlinedAt: !959)
!964 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !965)
!965 = distinct !DILocation(line: 144, column: 24, scope: !509, inlinedAt: !963)
!966 = !DILocation(line: 143, column: 24, scope: !514, inlinedAt: !967)
!967 = distinct !DILocation(line: 146, column: 12, scope: !509, inlinedAt: !963)
!968 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !969)
!969 = distinct !DILocation(line: 144, column: 24, scope: !514, inlinedAt: !967)
!970 = !DILocation(line: 143, column: 24, scope: !519, inlinedAt: !971)
!971 = distinct !DILocation(line: 146, column: 12, scope: !514, inlinedAt: !967)
!972 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !973)
!973 = distinct !DILocation(line: 144, column: 24, scope: !519, inlinedAt: !971)
!974 = !DILocation(line: 143, column: 24, scope: !524, inlinedAt: !975)
!975 = distinct !DILocation(line: 146, column: 12, scope: !519, inlinedAt: !971)
!976 = !DILocation(line: 154, column: 12, scope: !375, inlinedAt: !977)
!977 = distinct !DILocation(line: 144, column: 24, scope: !524, inlinedAt: !975)
!978 = !DILocation(line: 193, column: 5, scope: !363, inlinedAt: !847)
!979 = !DILocation(line: 371, column: 21, scope: !278, inlinedAt: !779)
!980 = !DILocation(line: 363, column: 13, scope: !278, inlinedAt: !779)
!981 = !DILocation(line: 363, column: 18, scope: !278, inlinedAt: !779)
!982 = distinct !{!982, !789, !983, !253}
!983 = !DILocation(line: 366, column: 5, scope: !278, inlinedAt: !779)
!984 = !DILocation(line: 372, column: 20, scope: !278, inlinedAt: !779)
!985 = !DILocation(line: 373, column: 5, scope: !278, inlinedAt: !779)
!986 = !DILocation(line: 374, column: 5, scope: !278, inlinedAt: !779)
!987 = !DILocation(line: 375, column: 15, scope: !278, inlinedAt: !779)
!988 = !DILocation(line: 379, column: 5, scope: !278, inlinedAt: !779)
!989 = !DILocation(line: 388, column: 3, scope: !30, inlinedAt: !990)
!990 = distinct !DILocation(line: 124, column: 17, scope: !33, inlinedAt: !991)
!991 = distinct !DILocation(line: 125, column: 3, scope: !36, inlinedAt: !992)
!992 = distinct !DILocation(line: 517, column: 12, scope: !38, inlinedAt: !993)
!993 = distinct !DILocation(line: 383, column: 29, scope: !278, inlinedAt: !779)
!994 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !995)
!995 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !996)
!996 = distinct !DILocation(line: 534, column: 13, scope: !48, inlinedAt: !997)
!997 = distinct !DILocation(line: 601, column: 5, scope: !50, inlinedAt: !998)
!998 = distinct !DILocation(line: 672, column: 12, scope: !52, inlinedAt: !999)
!999 = distinct !DILocation(line: 220, column: 36, scope: !54, inlinedAt: !1000)
!1000 = distinct !DILocation(line: 517, column: 55, scope: !38, inlinedAt: !993)
!1001 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !1002)
!1002 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !1003)
!1003 = distinct !DILocation(line: 534, column: 13, scope: !60, inlinedAt: !1004)
!1004 = distinct !DILocation(line: 536, column: 5, scope: !48, inlinedAt: !997)
!1005 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !1006)
!1006 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !1007)
!1007 = distinct !DILocation(line: 534, column: 13, scope: !65, inlinedAt: !1008)
!1008 = distinct !DILocation(line: 536, column: 5, scope: !60, inlinedAt: !1004)
!1009 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !1010)
!1010 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !1011)
!1011 = distinct !DILocation(line: 534, column: 13, scope: !70, inlinedAt: !1012)
!1012 = distinct !DILocation(line: 536, column: 5, scope: !65, inlinedAt: !1008)
!1013 = !DILocation(line: 229, column: 5, scope: !43, inlinedAt: !1014)
!1014 = distinct !DILocation(line: 513, column: 12, scope: !46, inlinedAt: !1015)
!1015 = distinct !DILocation(line: 534, column: 13, scope: !75, inlinedAt: !1016)
!1016 = distinct !DILocation(line: 536, column: 5, scope: !70, inlinedAt: !1012)
!1017 = !DILocation(line: 182, column: 17, scope: !78, inlinedAt: !1018)
!1018 = distinct !DILocation(line: 223, column: 12, scope: !54, inlinedAt: !1000)
!1019 = !DILocation(line: 62, column: 8, scope: !83, inlinedAt: !1020)
!1020 = distinct !DILocation(line: 184, column: 7, scope: !78, inlinedAt: !1018)
!1021 = !DILocation(line: 185, column: 5, scope: !78, inlinedAt: !1018)
!1022 = !DILocation(line: 240, column: 3, scope: !88, inlinedAt: !1023)
!1023 = distinct !DILocation(line: 187, column: 5, scope: !78, inlinedAt: !1018)
!1024 = !DILocation(line: 190, column: 20, scope: !78, inlinedAt: !1018)
!1025 = !DILocation(line: 143, column: 24, scope: !92, inlinedAt: !1026)
!1026 = distinct !DILocation(line: 192, column: 24, scope: !78, inlinedAt: !1018)
!1027 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1028)
!1028 = distinct !DILocation(line: 144, column: 24, scope: !92, inlinedAt: !1026)
!1029 = !DILocation(line: 143, column: 24, scope: !99, inlinedAt: !1030)
!1030 = distinct !DILocation(line: 146, column: 12, scope: !92, inlinedAt: !1026)
!1031 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1032)
!1032 = distinct !DILocation(line: 144, column: 24, scope: !99, inlinedAt: !1030)
!1033 = !DILocation(line: 143, column: 24, scope: !104, inlinedAt: !1034)
!1034 = distinct !DILocation(line: 146, column: 12, scope: !99, inlinedAt: !1030)
!1035 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1036)
!1036 = distinct !DILocation(line: 144, column: 24, scope: !104, inlinedAt: !1034)
!1037 = !DILocation(line: 143, column: 24, scope: !109, inlinedAt: !1038)
!1038 = distinct !DILocation(line: 146, column: 12, scope: !104, inlinedAt: !1034)
!1039 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1040)
!1040 = distinct !DILocation(line: 144, column: 24, scope: !109, inlinedAt: !1038)
!1041 = !DILocation(line: 143, column: 24, scope: !114, inlinedAt: !1042)
!1042 = distinct !DILocation(line: 146, column: 12, scope: !109, inlinedAt: !1038)
!1043 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1044)
!1044 = distinct !DILocation(line: 144, column: 24, scope: !114, inlinedAt: !1042)
!1045 = !DILocation(line: 143, column: 24, scope: !119, inlinedAt: !1046)
!1046 = distinct !DILocation(line: 146, column: 12, scope: !114, inlinedAt: !1042)
!1047 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1048)
!1048 = distinct !DILocation(line: 144, column: 24, scope: !119, inlinedAt: !1046)
!1049 = !DILocation(line: 143, column: 24, scope: !124, inlinedAt: !1050)
!1050 = distinct !DILocation(line: 146, column: 12, scope: !119, inlinedAt: !1046)
!1051 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1052)
!1052 = distinct !DILocation(line: 144, column: 24, scope: !124, inlinedAt: !1050)
!1053 = !DILocation(line: 143, column: 24, scope: !129, inlinedAt: !1054)
!1054 = distinct !DILocation(line: 146, column: 12, scope: !124, inlinedAt: !1050)
!1055 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1056)
!1056 = distinct !DILocation(line: 144, column: 24, scope: !129, inlinedAt: !1054)
!1057 = !DILocation(line: 143, column: 24, scope: !134, inlinedAt: !1058)
!1058 = distinct !DILocation(line: 146, column: 12, scope: !129, inlinedAt: !1054)
!1059 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1060)
!1060 = distinct !DILocation(line: 144, column: 24, scope: !134, inlinedAt: !1058)
!1061 = !DILocation(line: 143, column: 24, scope: !139, inlinedAt: !1062)
!1062 = distinct !DILocation(line: 146, column: 12, scope: !134, inlinedAt: !1058)
!1063 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1064)
!1064 = distinct !DILocation(line: 144, column: 24, scope: !139, inlinedAt: !1062)
!1065 = !DILocation(line: 143, column: 24, scope: !144, inlinedAt: !1066)
!1066 = distinct !DILocation(line: 146, column: 12, scope: !139, inlinedAt: !1062)
!1067 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1068)
!1068 = distinct !DILocation(line: 144, column: 24, scope: !144, inlinedAt: !1066)
!1069 = !DILocation(line: 143, column: 24, scope: !149, inlinedAt: !1070)
!1070 = distinct !DILocation(line: 146, column: 12, scope: !144, inlinedAt: !1066)
!1071 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1072)
!1072 = distinct !DILocation(line: 144, column: 24, scope: !149, inlinedAt: !1070)
!1073 = !DILocation(line: 143, column: 24, scope: !154, inlinedAt: !1074)
!1074 = distinct !DILocation(line: 146, column: 12, scope: !149, inlinedAt: !1070)
!1075 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1076)
!1076 = distinct !DILocation(line: 144, column: 24, scope: !154, inlinedAt: !1074)
!1077 = !DILocation(line: 143, column: 24, scope: !159, inlinedAt: !1078)
!1078 = distinct !DILocation(line: 146, column: 12, scope: !154, inlinedAt: !1074)
!1079 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1080)
!1080 = distinct !DILocation(line: 144, column: 24, scope: !159, inlinedAt: !1078)
!1081 = !DILocation(line: 143, column: 24, scope: !164, inlinedAt: !1082)
!1082 = distinct !DILocation(line: 146, column: 12, scope: !159, inlinedAt: !1078)
!1083 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1084)
!1084 = distinct !DILocation(line: 144, column: 24, scope: !164, inlinedAt: !1082)
!1085 = !DILocation(line: 143, column: 24, scope: !169, inlinedAt: !1086)
!1086 = distinct !DILocation(line: 146, column: 12, scope: !164, inlinedAt: !1082)
!1087 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1088)
!1088 = distinct !DILocation(line: 144, column: 24, scope: !169, inlinedAt: !1086)
!1089 = !DILocation(line: 143, column: 24, scope: !174, inlinedAt: !1090)
!1090 = distinct !DILocation(line: 146, column: 12, scope: !169, inlinedAt: !1086)
!1091 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1092)
!1092 = distinct !DILocation(line: 144, column: 24, scope: !174, inlinedAt: !1090)
!1093 = !DILocation(line: 143, column: 24, scope: !179, inlinedAt: !1094)
!1094 = distinct !DILocation(line: 146, column: 12, scope: !174, inlinedAt: !1090)
!1095 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1096)
!1096 = distinct !DILocation(line: 144, column: 24, scope: !179, inlinedAt: !1094)
!1097 = !DILocation(line: 143, column: 24, scope: !184, inlinedAt: !1098)
!1098 = distinct !DILocation(line: 146, column: 12, scope: !179, inlinedAt: !1094)
!1099 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1100)
!1100 = distinct !DILocation(line: 144, column: 24, scope: !184, inlinedAt: !1098)
!1101 = !DILocation(line: 143, column: 24, scope: !189, inlinedAt: !1102)
!1102 = distinct !DILocation(line: 146, column: 12, scope: !184, inlinedAt: !1098)
!1103 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1104)
!1104 = distinct !DILocation(line: 144, column: 24, scope: !189, inlinedAt: !1102)
!1105 = !DILocation(line: 143, column: 24, scope: !194, inlinedAt: !1106)
!1106 = distinct !DILocation(line: 146, column: 12, scope: !189, inlinedAt: !1102)
!1107 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1108)
!1108 = distinct !DILocation(line: 144, column: 24, scope: !194, inlinedAt: !1106)
!1109 = !DILocation(line: 143, column: 24, scope: !199, inlinedAt: !1110)
!1110 = distinct !DILocation(line: 146, column: 12, scope: !194, inlinedAt: !1106)
!1111 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1112)
!1112 = distinct !DILocation(line: 144, column: 24, scope: !199, inlinedAt: !1110)
!1113 = !DILocation(line: 143, column: 24, scope: !204, inlinedAt: !1114)
!1114 = distinct !DILocation(line: 146, column: 12, scope: !199, inlinedAt: !1110)
!1115 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1116)
!1116 = distinct !DILocation(line: 144, column: 24, scope: !204, inlinedAt: !1114)
!1117 = !DILocation(line: 143, column: 24, scope: !209, inlinedAt: !1118)
!1118 = distinct !DILocation(line: 146, column: 12, scope: !204, inlinedAt: !1114)
!1119 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1120)
!1120 = distinct !DILocation(line: 144, column: 24, scope: !209, inlinedAt: !1118)
!1121 = !DILocation(line: 143, column: 24, scope: !214, inlinedAt: !1122)
!1122 = distinct !DILocation(line: 146, column: 12, scope: !209, inlinedAt: !1118)
!1123 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1124)
!1124 = distinct !DILocation(line: 144, column: 24, scope: !214, inlinedAt: !1122)
!1125 = !DILocation(line: 143, column: 24, scope: !219, inlinedAt: !1126)
!1126 = distinct !DILocation(line: 146, column: 12, scope: !214, inlinedAt: !1122)
!1127 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1128)
!1128 = distinct !DILocation(line: 144, column: 24, scope: !219, inlinedAt: !1126)
!1129 = !DILocation(line: 143, column: 24, scope: !224, inlinedAt: !1130)
!1130 = distinct !DILocation(line: 146, column: 12, scope: !219, inlinedAt: !1126)
!1131 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1132)
!1132 = distinct !DILocation(line: 144, column: 24, scope: !224, inlinedAt: !1130)
!1133 = !DILocation(line: 143, column: 24, scope: !229, inlinedAt: !1134)
!1134 = distinct !DILocation(line: 146, column: 12, scope: !224, inlinedAt: !1130)
!1135 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1136)
!1136 = distinct !DILocation(line: 144, column: 24, scope: !229, inlinedAt: !1134)
!1137 = !DILocation(line: 143, column: 24, scope: !234, inlinedAt: !1138)
!1138 = distinct !DILocation(line: 146, column: 12, scope: !229, inlinedAt: !1134)
!1139 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1140)
!1140 = distinct !DILocation(line: 144, column: 24, scope: !234, inlinedAt: !1138)
!1141 = !DILocation(line: 143, column: 24, scope: !239, inlinedAt: !1142)
!1142 = distinct !DILocation(line: 146, column: 12, scope: !234, inlinedAt: !1138)
!1143 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1144)
!1144 = distinct !DILocation(line: 144, column: 24, scope: !239, inlinedAt: !1142)
!1145 = !DILocation(line: 143, column: 24, scope: !244, inlinedAt: !1146)
!1146 = distinct !DILocation(line: 146, column: 12, scope: !239, inlinedAt: !1142)
!1147 = !DILocation(line: 53, column: 42, scope: !95, inlinedAt: !1148)
!1148 = distinct !DILocation(line: 144, column: 24, scope: !244, inlinedAt: !1146)
!1149 = !DILocation(line: 193, column: 5, scope: !78, inlinedAt: !1018)
!1150 = !DILocation(line: 384, column: 21, scope: !278, inlinedAt: !779)
!1151 = !DILocation(line: 380, column: 21, scope: !278, inlinedAt: !779)
!1152 = !DILocation(line: 380, column: 26, scope: !278, inlinedAt: !779)
!1153 = !DILocation(line: 113, column: 43, scope: !704, inlinedAt: !1154)
!1154 = distinct !DILocation(line: 380, column: 16, scope: !278, inlinedAt: !779)
!1155 = !DILocation(line: 380, column: 14, scope: !278, inlinedAt: !779)
!1156 = !DILocation(line: 381, column: 13, scope: !278, inlinedAt: !779)
!1157 = !DILocation(line: 379, column: 35, scope: !278, inlinedAt: !779)
!1158 = !DILocation(line: 379, column: 25, scope: !278, inlinedAt: !779)
!1159 = distinct !{!1159, !988, !1160, !253}
!1160 = !DILocation(line: 382, column: 5, scope: !278, inlinedAt: !779)
!1161 = !DILocation(line: 385, column: 20, scope: !278, inlinedAt: !779)
!1162 = !DILocation(line: 386, column: 5, scope: !278, inlinedAt: !779)
!1163 = !DILocation(line: 387, column: 5, scope: !278, inlinedAt: !779)
!1164 = !DILocation(line: 388, column: 11, scope: !278, inlinedAt: !779)
!1165 = !DILocation(line: 391, column: 5, scope: !278, inlinedAt: !779)
!1166 = !DILocation(line: 392, column: 9, scope: !278, inlinedAt: !779)
!1167 = !DILocation(line: 392, column: 14, scope: !278, inlinedAt: !779)
!1168 = !DILocation(line: 391, column: 35, scope: !278, inlinedAt: !779)
!1169 = !DILocation(line: 391, column: 25, scope: !278, inlinedAt: !779)
!1170 = distinct !{!1170, !1165, !1171, !253}
!1171 = !DILocation(line: 393, column: 5, scope: !278, inlinedAt: !779)
!1172 = !DILocation(line: 514, column: 5, scope: !765)
!1173 = !DILocation(line: 520, column: 21, scope: !765)
!1174 = !DILocation(line: 521, column: 33, scope: !765)
!1175 = !DILocation(line: 521, column: 5, scope: !765)
!1176 = !DILocation(line: 499, column: 41, scope: !765)
!1177 = !DILocation(line: 499, column: 37, scope: !765)
!1178 = !DILocation(line: 499, column: 50, scope: !765)
!1179 = !DILocation(line: 502, column: 9, scope: !765)
!1180 = !DILocation(line: 503, column: 22, scope: !765)
!1181 = !DILocation(line: 503, column: 29, scope: !765)
!1182 = !DILocation(line: 503, column: 27, scope: !765)
!1183 = !DILocation(line: 503, column: 19, scope: !765)
!1184 = !DILocation(line: 502, column: 41, scope: !765)
!1185 = distinct !{!1185, !1186}
!1186 = !{!"llvm.loop.unroll.disable"}
!1187 = !DILocation(line: 505, column: 15, scope: !765)
!1188 = !DILocation(line: 0, scope: !765)
!1189 = !DILocation(line: 507, column: 9, scope: !765)
!1190 = !DILocation(line: 507, column: 16, scope: !765)
!1191 = !DILocation(line: 497, column: 43, scope: !765)
!1192 = distinct !{!1192, !776, !1193, !253}
!1193 = !DILocation(line: 508, column: 5, scope: !765)
!1194 = distinct !{!1194, !1179, !1195, !253}
!1195 = !DILocation(line: 504, column: 9, scope: !765)
!1196 = !DILocation(line: 523, column: 9, scope: !765)
!1197 = !DILocation(line: 530, column: 9, scope: !765)
!1198 = !DILocation(line: 532, column: 1, scope: !765)
!1199 = !DILocation(line: 525, column: 47, scope: !765)
!1200 = !DILocation(line: 525, column: 43, scope: !765)
!1201 = !DILocation(line: 527, column: 23, scope: !765)
!1202 = !DILocation(line: 528, column: 24, scope: !765)
!1203 = !DILocation(line: 528, column: 22, scope: !765)
!1204 = !DILocation(line: 528, column: 17, scope: !765)
!1205 = !DILocation(line: 530, column: 15, scope: !765)
!1206 = !DILocation(line: 521, column: 48, scope: !765)
!1207 = distinct !{!1207, !1175, !1208, !253}
!1208 = !DILocation(line: 531, column: 5, scope: !765)
!1209 = !DILocation(line: 523, column: 36, scope: !765)
!1210 = distinct !{!1210, !1196, !1211, !253}
!1211 = !DILocation(line: 529, column: 9, scope: !765)
!1212 = distinct !DISubprogram(name: "f_silu_elementwise_mul_w3_kernel", scope: !7, file: !7, line: 580, type: !12, scopeLine: 580, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!1213 = !DILocation(line: 66, column: 3, scope: !767, inlinedAt: !1214)
!1214 = distinct !DILocation(line: 581, column: 13, scope: !1212)
!1215 = !DILocation(line: 79, column: 3, scope: !284, inlinedAt: !1216)
!1216 = distinct !DILocation(line: 581, column: 26, scope: !1212)
!1217 = !DILocation(line: 581, column: 24, scope: !1212)
!1218 = !DILocation(line: 53, column: 3, scope: !280, inlinedAt: !1219)
!1219 = distinct !DILocation(line: 581, column: 39, scope: !1212)
!1220 = !DILocation(line: 581, column: 37, scope: !1212)
!1221 = !DILocation(line: 582, column: 11, scope: !1212)
!1222 = !DILocation(line: 583, column: 21, scope: !1212)
!1223 = !DILocation(line: 585, column: 37, scope: !1212)
!1224 = !DILocation(line: 113, column: 43, scope: !704, inlinedAt: !1225)
!1225 = distinct !DILocation(line: 585, column: 32, scope: !1212)
!1226 = !DILocation(line: 585, column: 30, scope: !1212)
!1227 = !DILocation(line: 585, column: 22, scope: !1212)
!1228 = !DILocation(line: 585, column: 13, scope: !1212)
!1229 = !DILocation(line: 587, column: 16, scope: !1212)
!1230 = !DILocation(line: 587, column: 13, scope: !1212)
!1231 = !DILocation(line: 588, column: 16, scope: !1212)
!1232 = !DILocation(line: 589, column: 5, scope: !1212)
!1233 = !DILocation(line: 590, column: 1, scope: !1212)
!1234 = distinct !DISubprogram(name: "accum_kernel", scope: !7, file: !7, line: 608, type: !12, scopeLine: 608, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!1235 = !DILocation(line: 66, column: 3, scope: !767, inlinedAt: !1236)
!1236 = distinct !DILocation(line: 609, column: 13, scope: !1234)
!1237 = !DILocation(line: 79, column: 3, scope: !284, inlinedAt: !1238)
!1238 = distinct !DILocation(line: 609, column: 26, scope: !1234)
!1239 = !DILocation(line: 609, column: 24, scope: !1234)
!1240 = !DILocation(line: 53, column: 3, scope: !280, inlinedAt: !1241)
!1241 = distinct !DILocation(line: 609, column: 39, scope: !1234)
!1242 = !DILocation(line: 609, column: 37, scope: !1234)
!1243 = !DILocation(line: 610, column: 11, scope: !1234)
!1244 = !DILocation(line: 611, column: 17, scope: !1234)
!1245 = !DILocation(line: 611, column: 14, scope: !1234)
!1246 = !DILocation(line: 612, column: 5, scope: !1234)
!1247 = !DILocation(line: 613, column: 1, scope: !1234)
!1248 = distinct !DISubprogram(name: "EmptyKernel<void>", scope: !1249, file: !1249, line: 90, type: !12, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!1249 = !DIFile(filename: "/opt/cuda/include/cub/util_device.cuh", directory: "")
!1250 = !DILocation(line: 91, column: 2, scope: !1248)
