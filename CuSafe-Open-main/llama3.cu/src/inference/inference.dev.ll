; ModuleID = 'src/inference/inference.cu'
source_filename = "src/inference/inference.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.__half2 = type { %struct.__half, %struct.__half }
%struct.__half = type { i16 }
%struct.c_half4 = type { %struct.__half, %struct.__half, %struct.__half, %struct.__half }

@_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem = internal unnamed_addr addrspace(3) global [1024 x float] undef, align 4
@_shared_mem = external dso_local local_unnamed_addr addrspace(3) global [0 x %struct.__half2], align 4
@shared_mem = external dso_local local_unnamed_addr addrspace(3) global [0 x float], align 4
@__cudart_i2opi_f = internal unnamed_addr addrspace(1) constant [6 x i32] [i32 1011060801, i32 -614296167, i32 -181084736, i32 -64530479, i32 1313084713, i32 -1560706194], align 4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z27kernel_tokens_to_embeddingsP6__halfPiS0_i(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3) local_unnamed_addr #0 !dbg !21 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !24
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !28
  %7 = mul i32 %5, %6, !dbg !31
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !32
  %9 = add i32 %7, %8, !dbg !35
  %10 = shl nsw i32 %3, 12, !dbg !36
  %11 = icmp slt i32 %9, %10, !dbg !37
  br i1 %11, label %12, label %27, !dbg !37

12:                                               ; preds = %4
  %13 = sdiv i32 %9, 4096, !dbg !38
  %14 = mul i32 %13, 4096, !dbg !39
  %15 = sub i32 %9, %14, !dbg !39
  %16 = sext i32 %13 to i64, !dbg !40
  %17 = getelementptr i32, ptr %1, i64 %16, !dbg !40
  %18 = getelementptr i8, ptr %17, i64 4, !dbg !40
  %19 = load i32, ptr %18, align 4, !dbg !40, !tbaa !41
  %20 = shl nsw i32 %19, 12, !dbg !45
  %21 = add nsw i32 %20, %15, !dbg !46
  %22 = sext i32 %21 to i64, !dbg !47
  %23 = getelementptr inbounds %struct.__half, ptr %2, i64 %22, !dbg !47
  %24 = sext i32 %9 to i64, !dbg !48
  %25 = getelementptr inbounds %struct.__half, ptr %0, i64 %24, !dbg !48
  %26 = load i16, ptr %23, align 2, !dbg !49, !tbaa !50
  store i16 %26, ptr %25, align 2, !dbg !49, !tbaa !50
  br label %27

27:                                               ; preds = %4, %12
  ret void, !dbg !52
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z23kernel_compute_rms_normP6__halfS0_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #2 !dbg !53 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !54
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !56
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !59
  %7 = mul nuw nsw i32 %5, %6, !dbg !61
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !62
  %9 = add nuw nsw i32 %7, %8, !dbg !64
  %10 = icmp sge i32 %4, %2, !dbg !65
  %11 = icmp samesign ugt i32 %9, 1023
  %12 = or i1 %11, %10, !dbg !65
  br i1 %12, label %133, label %13, !dbg !65

13:                                               ; preds = %3
  %14 = shl nsw i32 %4, 10, !dbg !66
  %15 = or disjoint i32 %9, %14, !dbg !67
  %16 = zext nneg i32 %15 to i64, !dbg !68
  %17 = getelementptr inbounds nuw %struct.c_half4, ptr %0, i64 %16, !dbg !68
  %18 = load i16, ptr %17, align 2, !dbg !68, !tbaa !50
  %19 = getelementptr inbounds nuw i8, ptr %17, i64 2, !dbg !68
  %20 = load i16, ptr %19, align 2, !dbg !68, !tbaa !50
  %21 = getelementptr inbounds nuw i8, ptr %17, i64 4, !dbg !68
  %22 = load i16, ptr %21, align 2, !dbg !68, !tbaa !50
  %23 = getelementptr inbounds nuw i8, ptr %17, i64 6, !dbg !68
  %24 = load i16, ptr %23, align 2, !dbg !68, !tbaa !50
  %25 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %18) #12, !dbg !69, !srcloc !73
  %26 = fmul contract float %25, %25, !dbg !74
  %27 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %20) #12, !dbg !75, !srcloc !73
  %28 = fmul contract float %27, %27, !dbg !77
  %29 = fadd contract float %26, %28, !dbg !78
  %30 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %22) #12, !dbg !79, !srcloc !73
  %31 = fmul contract float %30, %30, !dbg !81
  %32 = fadd contract float %29, %31, !dbg !82
  %33 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %24) #12, !dbg !83, !srcloc !73
  %34 = fmul contract float %33, %33, !dbg !85
  %35 = fadd contract float %32, %34, !dbg !86
  %36 = zext nneg i32 %9 to i64, !dbg !87
  %37 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %36, !dbg !87
  store float %35, ptr %37, align 4, !dbg !88, !tbaa !89
  tail call void @llvm.nvvm.barrier0(), !dbg !91
  %38 = icmp samesign ult i32 %9, 512, !dbg !92
  br i1 %38, label %39, label %46, !dbg !92

39:                                               ; preds = %13
  %40 = or disjoint i32 %9, 512
  %41 = zext nneg i32 %40 to i64
  %42 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %41
  %43 = load float, ptr %42, align 4, !dbg !93, !tbaa !89
  %44 = load float, ptr %37, align 4, !dbg !94, !tbaa !89
  %45 = fadd contract float %43, %44, !dbg !94
  store float %45, ptr %37, align 4, !dbg !94, !tbaa !89
  br label %46, !dbg !95

46:                                               ; preds = %39, %13
  tail call void @llvm.nvvm.barrier0(), !dbg !96
  %47 = icmp samesign ult i32 %9, 256, !dbg !92
  br i1 %47, label %48, label %55, !dbg !92

48:                                               ; preds = %46
  %49 = or disjoint i32 %9, 256
  %50 = zext nneg i32 %49 to i64
  %51 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %50
  %52 = load float, ptr %51, align 4, !dbg !93, !tbaa !89
  %53 = load float, ptr %37, align 4, !dbg !94, !tbaa !89
  %54 = fadd contract float %52, %53, !dbg !94
  store float %54, ptr %37, align 4, !dbg !94, !tbaa !89
  br label %55, !dbg !95

55:                                               ; preds = %48, %46
  tail call void @llvm.nvvm.barrier0(), !dbg !96
  %56 = icmp samesign ult i32 %9, 128, !dbg !92
  br i1 %56, label %57, label %64, !dbg !92

57:                                               ; preds = %55
  %58 = or disjoint i32 %9, 128
  %59 = zext nneg i32 %58 to i64
  %60 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %59
  %61 = load float, ptr %60, align 4, !dbg !93, !tbaa !89
  %62 = load float, ptr %37, align 4, !dbg !94, !tbaa !89
  %63 = fadd contract float %61, %62, !dbg !94
  store float %63, ptr %37, align 4, !dbg !94, !tbaa !89
  br label %64, !dbg !95

64:                                               ; preds = %57, %55
  tail call void @llvm.nvvm.barrier0(), !dbg !96
  %65 = icmp samesign ult i32 %9, 64, !dbg !92
  br i1 %65, label %66, label %73, !dbg !92

66:                                               ; preds = %64
  %67 = or disjoint i32 %9, 64
  %68 = zext nneg i32 %67 to i64
  %69 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %68
  %70 = load float, ptr %69, align 4, !dbg !93, !tbaa !89
  %71 = load float, ptr %37, align 4, !dbg !94, !tbaa !89
  %72 = fadd contract float %70, %71, !dbg !94
  store float %72, ptr %37, align 4, !dbg !94, !tbaa !89
  br label %73, !dbg !95

73:                                               ; preds = %66, %64
  tail call void @llvm.nvvm.barrier0(), !dbg !96
  %74 = icmp samesign ult i32 %9, 32, !dbg !92
  br i1 %74, label %75, label %82, !dbg !92

75:                                               ; preds = %73
  %76 = or disjoint i32 %9, 32
  %77 = zext nneg i32 %76 to i64
  %78 = getelementptr inbounds nuw [1024 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), i64 0, i64 %77
  %79 = load float, ptr %78, align 4, !dbg !93, !tbaa !89
  %80 = load float, ptr %37, align 4, !dbg !94, !tbaa !89
  %81 = fadd contract float %79, %80, !dbg !94
  store float %81, ptr %37, align 4, !dbg !94, !tbaa !89
  br label %82, !dbg !95

82:                                               ; preds = %75, %73
  tail call void @llvm.nvvm.barrier0(), !dbg !96
  br i1 %74, label %83, label %97, !dbg !97

83:                                               ; preds = %82
  %84 = load float, ptr %37, align 4, !dbg !98, !tbaa !89
  %85 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %84, i32 16, i32 31), !dbg !99
  %86 = fadd contract float %84, %85, !dbg !103
  %87 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %86, i32 8, i32 31), !dbg !99
  %88 = fadd contract float %86, %87, !dbg !103
  %89 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %88, i32 4, i32 31), !dbg !99
  %90 = fadd contract float %88, %89, !dbg !103
  %91 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %90, i32 2, i32 31), !dbg !99
  %92 = fadd contract float %90, %91, !dbg !103
  %93 = tail call contract noundef float @llvm.nvvm.shfl.sync.down.f32(i32 -1, float %92, i32 1, i32 31), !dbg !99
  %94 = icmp eq i32 %9, 0, !dbg !104
  br i1 %94, label %95, label %97, !dbg !104

95:                                               ; preds = %83
  %96 = fadd contract float %92, %93, !dbg !103
  store float %96, ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), align 4, !dbg !105, !tbaa !89
  br label %97, !dbg !106

97:                                               ; preds = %83, %95, %82
  tail call void @llvm.nvvm.barrier0(), !dbg !107
  %98 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ23kernel_compute_rms_normP6__halfS0_iE10shared_mem to ptr), align 4, !dbg !108, !tbaa !89
  %99 = fmul contract float %98, 0x3F30000000000000, !dbg !109
  %100 = fpext contract float %99 to double, !dbg !110
  %101 = fadd contract double %100, 1.000000e-05, !dbg !111
  %102 = fptrunc contract double %101 to float, !dbg !112
  %103 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %102) #13, !dbg !113
  %104 = getelementptr inbounds nuw %struct.c_half4, ptr %1, i64 %36, !dbg !117
  %105 = load i64, ptr %104, align 2, !dbg !117
  %106 = trunc i64 %105 to i16, !dbg !117
  %107 = lshr i64 %105, 16, !dbg !117
  %108 = trunc i64 %107 to i16, !dbg !117
  %109 = lshr i64 %105, 32, !dbg !117
  %110 = trunc i64 %109 to i16, !dbg !117
  %111 = lshr i64 %105, 48, !dbg !117
  %112 = trunc nuw i64 %111 to i16, !dbg !117
  %113 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %18) #12, !dbg !118, !srcloc !73
  %114 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %106) #12, !dbg !120, !srcloc !73
  %115 = fmul contract float %113, %114, !dbg !122
  %116 = fdiv contract float %115, %103, !dbg !123
  %117 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %116) #12, !dbg !124, !srcloc !127
  %118 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %20) #12, !dbg !128, !srcloc !73
  %119 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %108) #12, !dbg !130, !srcloc !73
  %120 = fmul contract float %118, %119, !dbg !132
  %121 = fdiv contract float %120, %103, !dbg !133
  %122 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %121) #12, !dbg !134, !srcloc !127
  %123 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %22) #12, !dbg !136, !srcloc !73
  %124 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %110) #12, !dbg !138, !srcloc !73
  %125 = fmul contract float %123, %124, !dbg !140
  %126 = fdiv contract float %125, %103, !dbg !141
  %127 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %126) #12, !dbg !142, !srcloc !127
  %128 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %24) #12, !dbg !144, !srcloc !73
  %129 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %112) #12, !dbg !146, !srcloc !73
  %130 = fmul contract float %128, %129, !dbg !148
  %131 = fdiv contract float %130, %103, !dbg !149
  %132 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %131) #12, !dbg !150, !srcloc !127
  store i16 %117, ptr %17, align 2, !dbg !152, !tbaa !50
  store i16 %122, ptr %19, align 2, !dbg !152, !tbaa !50
  store i16 %127, ptr %21, align 2, !dbg !152, !tbaa !50
  store i16 %132, ptr %23, align 2, !dbg !152, !tbaa !50
  br label %133

133:                                              ; preds = %3, %97
  ret void, !dbg !153
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #3

; Function Attrs: convergent mustprogress norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z15kernel_add_normP6__halfS0_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #4 !dbg !154 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !155
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !158
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !160
  %7 = mul i32 %5, %6, !dbg !162
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !163
  %9 = add i32 %7, %8, !dbg !165
  %10 = icmp sge i32 %4, %2, !dbg !166
  %11 = icmp sgt i32 %9, 4095
  %12 = or i1 %11, %10, !dbg !166
  br i1 %12, label %25, label %13, !dbg !166

13:                                               ; preds = %3
  %14 = shl nuw nsw i32 %4, 12, !dbg !167
  %15 = add nsw i32 %9, %14, !dbg !168
  %16 = sext i32 %15 to i64, !dbg !169
  %17 = getelementptr inbounds %struct.__half, ptr %0, i64 %16, !dbg !169
  %18 = load i16, ptr %17, align 2, !dbg !169, !tbaa !50
  %19 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %18) #12, !dbg !170, !srcloc !73
  %20 = getelementptr inbounds %struct.__half, ptr %1, i64 %16, !dbg !172
  %21 = load i16, ptr %20, align 2, !dbg !172, !tbaa !50
  %22 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %21) #12, !dbg !173, !srcloc !73
  %23 = fadd contract float %19, %22, !dbg !175
  %24 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %23) #12, !dbg !176, !srcloc !127
  store i16 %24, ptr %17, align 2, !dbg !178, !tbaa !50
  br label %25

25:                                               ; preds = %3, %13
  ret void, !dbg !179
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z26kernel_standard_tiled_gemmP6__halfS0_S0_iiii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #5 !dbg !180 {
  %8 = mul nsw i32 %6, %6, !dbg !181
  %9 = zext nneg i32 %8 to i64, !dbg !182
  %10 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %9, !dbg !182
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !183
  %12 = mul i32 %6, %11, !dbg !185
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !186
  %14 = add i32 %12, %13, !dbg !188
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !189
  %16 = mul i32 %6, %15, !dbg !191
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !192
  %18 = add i32 %16, %17, !dbg !194
  %19 = add nsw i32 %5, 1, !dbg !195
  %20 = sdiv i32 %19, 2, !dbg !196
  %21 = add i32 %6, -1
  %22 = add i32 %21, %20
  %23 = sdiv i32 %22, %6
  %24 = icmp sgt i32 %23, 0, !dbg !197
  br i1 %24, label %25, label %42, !dbg !198

25:                                               ; preds = %7
  %26 = add i32 %16, %13, !dbg !199
  %27 = icmp slt i32 %14, %3
  %28 = mul i32 %6, %13
  %29 = add i32 %28, %17
  %30 = zext i32 %29 to i64
  %31 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %30
  %32 = mul nsw i32 %14, %20
  %33 = add i32 %32, %17
  %34 = icmp slt i32 %18, %4
  %35 = mul i32 %6, %17
  %36 = add i32 %35, %13
  %37 = zext i32 %36 to i64
  %38 = getelementptr inbounds nuw %struct.__half2, ptr %10, i64 %37
  %39 = mul nsw i32 %26, %20
  %40 = add i32 %39, %17
  %41 = icmp sgt i32 %6, 0
  br label %47, !dbg !198

42:                                               ; preds = %70, %7
  %43 = phi float [ 0.000000e+00, %7 ], [ %71, %70 ], !dbg !200
  %44 = icmp slt i32 %14, %3, !dbg !201
  %45 = icmp slt i32 %18, %4
  %46 = and i1 %44, %45, !dbg !202
  br i1 %46, label %100, label %106, !dbg !202

47:                                               ; preds = %25, %70
  %48 = phi float [ 0.000000e+00, %25 ], [ %71, %70 ]
  %49 = phi i32 [ 0, %25 ], [ %72, %70 ]
  br i1 %27, label %50, label %56, !dbg !203

50:                                               ; preds = %47
  %51 = mul nsw i32 %49, %6, !dbg !204
  %52 = add i32 %33, %51, !dbg !205
  %53 = sext i32 %52 to i64, !dbg !206
  %54 = getelementptr inbounds %struct.__half2, ptr %1, i64 %53, !dbg !206
  %55 = load i32, ptr %54, align 4, !dbg !207, !tbaa !41
  br label %58, !dbg !210

56:                                               ; preds = %47
  %57 = tail call i32 asm "{.reg .f16 low;\0A  cvt.rn.f16.f32 low, $1;\0A  mov.b32 $0, {low,low};}\0A", "=r,f"(float 0.000000e+00) #12, !dbg !211, !srcloc !214
  br label %58

58:                                               ; preds = %56, %50
  %59 = phi i32 [ %57, %56 ], [ %55, %50 ], !dbg !215
  store i32 %59, ptr %31, align 4, !dbg !215, !tbaa !41
  br i1 %34, label %60, label %66, !dbg !216

60:                                               ; preds = %58
  %61 = mul nsw i32 %49, %6, !dbg !217
  %62 = add i32 %40, %61, !dbg !218
  %63 = sext i32 %62 to i64, !dbg !219
  %64 = getelementptr inbounds %struct.__half2, ptr %2, i64 %63, !dbg !219
  %65 = load i32, ptr %64, align 4, !dbg !220, !tbaa !41
  br label %68, !dbg !222

66:                                               ; preds = %58
  %67 = tail call i32 asm "{.reg .f16 low;\0A  cvt.rn.f16.f32 low, $1;\0A  mov.b32 $0, {low,low};}\0A", "=r,f"(float 0.000000e+00) #12, !dbg !223, !srcloc !214
  br label %68

68:                                               ; preds = %66, %60
  %69 = phi i32 [ %67, %66 ], [ %65, %60 ], !dbg !215
  store i32 %69, ptr %38, align 4, !dbg !215, !tbaa !41
  tail call void @llvm.nvvm.barrier0(), !dbg !225
  br i1 %41, label %74, label %70, !dbg !226

70:                                               ; preds = %74, %68
  %71 = phi float [ %48, %68 ], [ %97, %74 ], !dbg !215
  tail call void @llvm.nvvm.barrier0(), !dbg !227
  %72 = add nuw nsw i32 %49, 1, !dbg !228
  %73 = icmp eq i32 %72, %23, !dbg !197
  br i1 %73, label %42, label %47, !dbg !198, !llvm.loop !229

74:                                               ; preds = %68, %74
  %75 = phi float [ %97, %74 ], [ %48, %68 ]
  %76 = phi i32 [ %98, %74 ], [ 0, %68 ]
  %77 = add i32 %76, %28, !dbg !232
  %78 = zext i32 %77 to i64, !dbg !233
  %79 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %78, !dbg !233
  %80 = load i32, ptr %79, align 4, !dbg !234, !tbaa !41
  %81 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %80) #12, !dbg !240, !srcloc !243
  %82 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %81) #12, !dbg !244, !srcloc !73
  %83 = mul nuw nsw i32 %76, %6, !dbg !246
  %84 = add nuw i32 %83, %17, !dbg !247
  %85 = zext i32 %84 to i64, !dbg !248
  %86 = getelementptr inbounds nuw %struct.__half2, ptr %10, i64 %85, !dbg !248
  %87 = load i32, ptr %86, align 4, !dbg !249, !tbaa !41
  %88 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %87) #12, !dbg !252, !srcloc !243
  %89 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %88) #12, !dbg !254, !srcloc !73
  %90 = fmul contract float %82, %89, !dbg !256
  %91 = fadd contract float %75, %90, !dbg !257
  %92 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %80) #12, !dbg !258, !srcloc !261
  %93 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %92) #12, !dbg !262, !srcloc !73
  %94 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %87) #12, !dbg !264, !srcloc !261
  %95 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %94) #12, !dbg !266, !srcloc !73
  %96 = fmul contract float %93, %95, !dbg !268
  %97 = fadd contract float %91, %96, !dbg !269
  %98 = add nuw nsw i32 %76, 1, !dbg !270
  %99 = icmp eq i32 %98, %6, !dbg !271
  br i1 %99, label %70, label %74, !dbg !226, !llvm.loop !272

100:                                              ; preds = %42
  %101 = mul nsw i32 %14, %4
  %102 = add nsw i32 %101, %18
  %103 = sext i32 %102 to i64
  %104 = getelementptr inbounds %struct.__half, ptr %0, i64 %103
  %105 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %43) #12, !dbg !274, !srcloc !127
  store i16 %105, ptr %104, align 2, !dbg !276, !tbaa !50
  br label %106, !dbg !277

106:                                              ; preds = %100, %42
  ret void, !dbg !278
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local noundef float @_Z4SiLUf(float noundef %0) local_unnamed_addr #6 !dbg !279 {
  %2 = fneg contract float %0, !dbg !280
  %3 = tail call float @llvm.fma.f32(float %2, float 0x3F777313A0000000, float 5.000000e-01), !dbg !281
  %4 = tail call float @llvm.nvvm.saturate.f(float %3) #13, !dbg !281
  %5 = tail call float @llvm.nvvm.fma.rm.f(float %4, float 2.520000e+02, float 0x4168000020000000) #13, !dbg !281
  %6 = fadd float %5, 0xC168000FE0000000, !dbg !281
  %7 = fneg float %6, !dbg !281
  %8 = tail call float @llvm.fma.f32(float %2, float 0x3FF7154760000000, float %7), !dbg !281
  %9 = tail call float @llvm.fma.f32(float %2, float 0x3E54AE0C00000000, float %8), !dbg !281
  %10 = bitcast float %5 to i32, !dbg !281
  %11 = shl i32 %10, 23, !dbg !281
  %12 = bitcast i32 %11 to float, !dbg !281
  %13 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %9) #13, !dbg !281
  %14 = fmul float %13, %12, !dbg !281
  %15 = fadd contract float %14, 1.000000e+00, !dbg !284
  %16 = fdiv contract float %0, %15, !dbg !285
  ret float %16, !dbg !286
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z37kernel_standard_tiled_gemm_ffn_swigluP6__halfS0_S0_S0_iiii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #5 !dbg !287 {
  %9 = mul nsw i32 %7, %7, !dbg !288
  %10 = zext nneg i32 %9 to i64, !dbg !289
  %11 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %10, !dbg !289
  %12 = shl nsw i32 %7, 1, !dbg !290
  %13 = mul nsw i32 %12, %7, !dbg !291
  %14 = sext i32 %13 to i64, !dbg !292
  %15 = getelementptr inbounds %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %14, !dbg !292
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !293
  %17 = mul i32 %7, %16, !dbg !295
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !296
  %19 = add i32 %17, %18, !dbg !298
  %20 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !299
  %21 = mul i32 %7, %20, !dbg !301
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !302
  %23 = add i32 %21, %22, !dbg !304
  %24 = add nsw i32 %6, 1, !dbg !305
  %25 = sdiv i32 %24, 2, !dbg !306
  %26 = add i32 %7, -1
  %27 = add i32 %26, %25
  %28 = sdiv i32 %27, %7
  %29 = icmp sgt i32 %28, 0, !dbg !307
  br i1 %29, label %30, label %48, !dbg !308

30:                                               ; preds = %8
  %31 = add i32 %21, %18, !dbg !309
  %32 = icmp slt i32 %19, %4
  %33 = mul i32 %7, %18
  %34 = add i32 %33, %22
  %35 = zext i32 %34 to i64
  %36 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %35
  %37 = mul nsw i32 %19, %25
  %38 = add i32 %37, %22
  %39 = icmp slt i32 %23, %5
  %40 = mul i32 %7, %22
  %41 = add i32 %40, %18
  %42 = zext i32 %41 to i64
  %43 = getelementptr inbounds nuw %struct.__half2, ptr %11, i64 %42
  %44 = getelementptr inbounds nuw %struct.__half2, ptr %15, i64 %42
  %45 = mul nsw i32 %31, %25
  %46 = add i32 %45, %22
  %47 = icmp sgt i32 %7, 0
  br label %54, !dbg !308

48:                                               ; preds = %80, %8
  %49 = phi float [ 0.000000e+00, %8 ], [ %81, %80 ], !dbg !310
  %50 = phi float [ 0.000000e+00, %8 ], [ %82, %80 ], !dbg !311
  %51 = icmp slt i32 %19, %4, !dbg !312
  %52 = icmp slt i32 %23, %5
  %53 = and i1 %51, %52, !dbg !313
  br i1 %53, label %122, label %144, !dbg !313

54:                                               ; preds = %30, %80
  %55 = phi float [ 0.000000e+00, %30 ], [ %82, %80 ]
  %56 = phi float [ 0.000000e+00, %30 ], [ %81, %80 ]
  %57 = phi i32 [ 0, %30 ], [ %83, %80 ]
  br i1 %32, label %58, label %64, !dbg !314

58:                                               ; preds = %54
  %59 = mul nsw i32 %57, %7, !dbg !315
  %60 = add i32 %38, %59, !dbg !316
  %61 = sext i32 %60 to i64, !dbg !317
  %62 = getelementptr inbounds %struct.__half2, ptr %1, i64 %61, !dbg !317
  %63 = load i32, ptr %62, align 4, !dbg !318, !tbaa !41
  br label %66, !dbg !320

64:                                               ; preds = %54
  %65 = tail call i32 asm "{.reg .f16 low;\0A  cvt.rn.f16.f32 low, $1;\0A  mov.b32 $0, {low,low};}\0A", "=r,f"(float 0.000000e+00) #12, !dbg !321, !srcloc !214
  br label %66

66:                                               ; preds = %64, %58
  %67 = phi i32 [ %65, %64 ], [ %63, %58 ], !dbg !323
  store i32 %67, ptr %36, align 4, !dbg !323, !tbaa !41
  br i1 %39, label %68, label %76, !dbg !324

68:                                               ; preds = %66
  %69 = mul nsw i32 %57, %7, !dbg !325
  %70 = add i32 %46, %69, !dbg !326
  %71 = sext i32 %70 to i64, !dbg !327
  %72 = getelementptr inbounds %struct.__half2, ptr %2, i64 %71, !dbg !327
  %73 = load i32, ptr %72, align 4, !dbg !328, !tbaa !41
  store i32 %73, ptr %43, align 4, !dbg !328, !tbaa !41
  %74 = getelementptr inbounds %struct.__half2, ptr %3, i64 %71, !dbg !330
  %75 = load i32, ptr %74, align 4, !dbg !331, !tbaa !41
  br label %78, !dbg !333

76:                                               ; preds = %66
  %77 = tail call i32 asm "{.reg .f16 low;\0A  cvt.rn.f16.f32 low, $1;\0A  mov.b32 $0, {low,low};}\0A", "=r,f"(float 0.000000e+00) #12, !dbg !334, !srcloc !214
  store i32 %77, ptr %43, align 4, !dbg !336, !tbaa !41
  br label %78

78:                                               ; preds = %76, %68
  %79 = phi i32 [ %77, %76 ], [ %75, %68 ], !dbg !323
  store i32 %79, ptr %44, align 4, !dbg !323, !tbaa !41
  tail call void @llvm.nvvm.barrier0(), !dbg !339
  br i1 %47, label %85, label %80, !dbg !340

80:                                               ; preds = %85, %78
  %81 = phi float [ %56, %78 ], [ %119, %85 ], !dbg !323
  %82 = phi float [ %55, %78 ], [ %109, %85 ], !dbg !323
  tail call void @llvm.nvvm.barrier0(), !dbg !341
  %83 = add nuw nsw i32 %57, 1, !dbg !342
  %84 = icmp eq i32 %83, %28, !dbg !307
  br i1 %84, label %48, label %54, !dbg !308, !llvm.loop !343

85:                                               ; preds = %78, %85
  %86 = phi float [ %109, %85 ], [ %55, %78 ]
  %87 = phi i32 [ %120, %85 ], [ 0, %78 ]
  %88 = phi float [ %119, %85 ], [ %56, %78 ]
  %89 = add i32 %87, %33, !dbg !345
  %90 = zext i32 %89 to i64, !dbg !346
  %91 = getelementptr inbounds nuw %struct.__half2, ptr addrspacecast (ptr addrspace(3) @_shared_mem to ptr), i64 %90, !dbg !346
  %92 = load i32, ptr %91, align 4, !dbg !347, !tbaa !41
  %93 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %92) #12, !dbg !350, !srcloc !243
  %94 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %93) #12, !dbg !352, !srcloc !73
  %95 = mul nuw nsw i32 %87, %7, !dbg !354
  %96 = add nuw i32 %95, %22, !dbg !355
  %97 = zext i32 %96 to i64, !dbg !356
  %98 = getelementptr inbounds nuw %struct.__half2, ptr %11, i64 %97, !dbg !356
  %99 = load i32, ptr %98, align 4, !dbg !357, !tbaa !41
  %100 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %99) #12, !dbg !360, !srcloc !243
  %101 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %100) #12, !dbg !362, !srcloc !73
  %102 = fmul contract float %94, %101, !dbg !364
  %103 = fadd contract float %86, %102, !dbg !365
  %104 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %92) #12, !dbg !366, !srcloc !261
  %105 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %104) #12, !dbg !368, !srcloc !73
  %106 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %99) #12, !dbg !370, !srcloc !261
  %107 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %106) #12, !dbg !372, !srcloc !73
  %108 = fmul contract float %105, %107, !dbg !374
  %109 = fadd contract float %103, %108, !dbg !375
  %110 = getelementptr inbounds nuw %struct.__half2, ptr %15, i64 %97, !dbg !376
  %111 = load i32, ptr %110, align 4, !dbg !377, !tbaa !41
  %112 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %111) #12, !dbg !380, !srcloc !243
  %113 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %112) #12, !dbg !382, !srcloc !73
  %114 = fmul contract float %94, %113, !dbg !384
  %115 = fadd contract float %88, %114, !dbg !385
  %116 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %111) #12, !dbg !386, !srcloc !261
  %117 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %116) #12, !dbg !388, !srcloc !73
  %118 = fmul contract float %105, %117, !dbg !390
  %119 = fadd contract float %115, %118, !dbg !391
  %120 = add nuw nsw i32 %87, 1, !dbg !392
  %121 = icmp eq i32 %120, %7, !dbg !393
  br i1 %121, label %80, label %85, !dbg !340, !llvm.loop !394

122:                                              ; preds = %48
  %123 = fneg contract float %49, !dbg !396
  %124 = tail call float @llvm.fma.f32(float %123, float 0x3F777313A0000000, float 5.000000e-01), !dbg !398
  %125 = tail call float @llvm.nvvm.saturate.f(float %124) #13, !dbg !398
  %126 = tail call float @llvm.nvvm.fma.rm.f(float %125, float 2.520000e+02, float 0x4168000020000000) #13, !dbg !398
  %127 = fadd float %126, 0xC168000FE0000000, !dbg !398
  %128 = fneg float %127, !dbg !398
  %129 = tail call float @llvm.fma.f32(float %123, float 0x3FF7154760000000, float %128), !dbg !398
  %130 = tail call float @llvm.fma.f32(float %123, float 0x3E54AE0C00000000, float %129), !dbg !398
  %131 = bitcast float %126 to i32, !dbg !398
  %132 = shl i32 %131, 23, !dbg !398
  %133 = bitcast i32 %132 to float, !dbg !398
  %134 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %130) #13, !dbg !398
  %135 = fmul float %134, %133, !dbg !398
  %136 = fadd contract float %135, 1.000000e+00, !dbg !400
  %137 = fdiv contract float %49, %136, !dbg !401
  %138 = fmul contract float %50, %137, !dbg !402
  %139 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %138) #12, !dbg !403, !srcloc !127
  %140 = mul nsw i32 %19, %5, !dbg !405
  %141 = add nsw i32 %140, %23, !dbg !406
  %142 = sext i32 %141 to i64, !dbg !407
  %143 = getelementptr inbounds %struct.__half, ptr %0, i64 %142, !dbg !407
  store i16 %139, ptr %143, align 2, !dbg !408, !tbaa !50
  br label %144, !dbg !409

144:                                              ; preds = %122, %48
  ret void, !dbg !410
}

; Function Attrs: convergent norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z19kernel_rope_scalingP6__halfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #7 !dbg !411 {
  %4 = alloca [7 x i32], align 4
  %5 = alloca [7 x i32], align 4
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !412
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !414
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !416
  %9 = mul i32 %7, %8, !dbg !418
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !419
  %11 = add i32 %9, %10, !dbg !421
  %12 = icmp slt i32 %11, %1, !dbg !422
  %13 = icmp slt i32 %6, %2
  %14 = and i1 %12, %13, !dbg !422
  br i1 %14, label %15, label %307, !dbg !422

15:                                               ; preds = %3
  %16 = mul nsw i32 %1, %6, !dbg !423
  %17 = add nsw i32 %16, %11, !dbg !424
  %18 = sext i32 %17 to i64, !dbg !425
  %19 = getelementptr inbounds %struct.__half2, ptr %0, i64 %18, !dbg !425
  %20 = load i32, ptr %19, align 4, !dbg !426, !tbaa !41
  %21 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, low;}", "=h,r"(i32 %20) #12, !dbg !429, !srcloc !243
  %22 = tail call i16 asm "{.reg .f16 low,high;\0A mov.b32 {low,high}, $1;\0A mov.b16 $0, high;}", "=h,r"(i32 %20) #12, !dbg !431, !srcloc !261
  %23 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %21) #12, !dbg !433, !srcloc !73
  %24 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %22) #12, !dbg !435, !srcloc !73
  %25 = srem i32 %11, 64, !dbg !437
  %26 = sitofp i32 %25 to float, !dbg !438
  %27 = fmul contract float %26, 2.000000e+00, !dbg !439
  %28 = fmul contract float %27, 7.812500e-03, !dbg !440
  %29 = tail call float @llvm.nvvm.fabs.f32(float 5.000000e+05), !dbg !441
  %30 = fcmp olt float %29, 0x3810000000000000, !dbg !441
  %31 = fmul float %29, 0x4170000000000000, !dbg !441
  %32 = select i1 %30, float %31, float %29, !dbg !441
  %33 = select i1 %30, float -2.400000e+01, float 0.000000e+00, !dbg !441
  %34 = bitcast float %32 to i32, !dbg !441
  %35 = add i32 %34, -1060439283, !dbg !441
  %36 = and i32 %35, -8388608, !dbg !441
  %37 = sub i32 %34, %36, !dbg !441
  %38 = bitcast i32 %37 to float, !dbg !441
  %39 = sitofp i32 %36 to float, !dbg !441
  %40 = tail call float @llvm.fma.f32(float %39, float 0x3E80000000000000, float %33), !dbg !441
  %41 = fadd float %38, -1.000000e+00, !dbg !441
  %42 = fadd float %38, 1.000000e+00, !dbg !441
  %43 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %42) #14, !dbg !441, !srcloc !444
  %44 = fmul float %41, 2.000000e+00, !dbg !441
  %45 = fmul float %44, %43, !dbg !441
  %46 = fmul float %45, %45, !dbg !441
  %47 = fsub float %41, %45, !dbg !441
  %48 = fmul float %47, 2.000000e+00, !dbg !441
  %49 = fneg float %45, !dbg !441
  %50 = tail call float @llvm.fma.f32(float %49, float %41, float %48), !dbg !441
  %51 = tail call float @llvm.nvvm.mul.rn.f(float %43, float %50) #13, !dbg !441
  %52 = tail call float @llvm.fma.f32(float %46, float 0x3F45865C80000000, float 0x3F6A5CFB60000000), !dbg !441
  %53 = tail call float @llvm.fma.f32(float %52, float %46, float 0x3F92776E60000000), !dbg !441
  %54 = tail call float @llvm.fma.f32(float %53, float %46, float 0x3FBEC709E0000000), !dbg !441
  %55 = tail call float @llvm.nvvm.mul.rn.f(float %54, float %46) #13, !dbg !441
  %56 = tail call float @llvm.fma.f32(float %45, float 0x3FF7154760000000, float %40), !dbg !441
  %57 = fsub float %40, %56, !dbg !441
  %58 = tail call float @llvm.fma.f32(float %45, float 0x3FF7154760000000, float %57), !dbg !441
  %59 = tail call float @llvm.fma.f32(float %51, float 0x3FF7154760000000, float %58), !dbg !441
  %60 = tail call float @llvm.fma.f32(float %45, float 0x3E54ABC680000000, float %59), !dbg !441
  %61 = fmul float %55, 3.000000e+00, !dbg !441
  %62 = tail call float @llvm.fma.f32(float %61, float %51, float %60), !dbg !441
  %63 = tail call float @llvm.fma.f32(float %55, float %45, float %62), !dbg !441
  %64 = tail call float @llvm.nvvm.add.rn.f(float %56, float %63) #13, !dbg !441
  %65 = fneg float %56, !dbg !441
  %66 = tail call float @llvm.nvvm.add.rn.f(float %64, float %65) #13, !dbg !441
  %67 = fneg float %66, !dbg !441
  %68 = tail call float @llvm.nvvm.add.rn.f(float %63, float %67) #13, !dbg !441
  %69 = tail call float @llvm.nvvm.mul.rn.f(float %64, float %28) #13, !dbg !441
  %70 = fneg float %69, !dbg !441
  %71 = tail call float @llvm.fma.f32(float %64, float %28, float %70), !dbg !441
  %72 = tail call float @llvm.fma.f32(float %68, float %28, float %71), !dbg !441
  %73 = tail call float @llvm.nvvm.round.f(float %69) #13, !dbg !441
  %74 = fsub float %69, %73, !dbg !441
  %75 = fadd float %74, %72, !dbg !441
  %76 = tail call float @llvm.fma.f32(float %75, float 0x3F23F971C0000000, float 0x3F55F0BDA0000000), !dbg !441
  %77 = tail call float @llvm.fma.f32(float %76, float %75, float 0x3F83B30AC0000000), !dbg !441
  %78 = tail call float @llvm.fma.f32(float %77, float %75, float 0x3FAC6AF760000000), !dbg !441
  %79 = tail call float @llvm.fma.f32(float %78, float %75, float 0x3FCEBFBD80000000), !dbg !441
  %80 = tail call float @llvm.fma.f32(float %79, float %75, float 0x3FE62E4300000000), !dbg !441
  %81 = tail call float @llvm.fma.f32(float %80, float %75, float 1.000000e+00), !dbg !441
  %82 = fptosi float %73 to i32, !dbg !441
  %83 = fcmp ogt float %73, 0.000000e+00, !dbg !441
  %84 = select i1 %83, i32 0, i32 -2097152000, !dbg !441
  %85 = add nsw i32 %84, 2130706432, !dbg !441
  %86 = bitcast i32 %85 to float, !dbg !441
  %87 = fmul float %81, %86, !dbg !441
  %88 = shl i32 %82, 23, !dbg !441
  %89 = sub i32 %88, %84, !dbg !441
  %90 = bitcast i32 %89 to float, !dbg !441
  %91 = fmul float %87, %90, !dbg !441
  %92 = tail call float @llvm.nvvm.fabs.f32(float %69), !dbg !441
  %93 = fcmp ogt float %92, 1.520000e+02, !dbg !441
  %94 = fcmp olt float %69, 0.000000e+00, !dbg !441
  %95 = select i1 %94, float 0.000000e+00, float 0x7FF0000000000000, !dbg !441
  %96 = select i1 %93, float %95, float %91, !dbg !441
  %97 = fcmp oeq float %28, 0.000000e+00, !dbg !441
  br i1 %97, label %110, label %98, !dbg !441

98:                                               ; preds = %15
  %99 = fcmp uno float %29, 0.000000e+00, !dbg !441
  %100 = tail call float @llvm.nvvm.fabs.f32(float %28), !dbg !441
  %101 = fcmp uno float %100, 0.000000e+00, !dbg !441
  %102 = select i1 %99, i1 true, i1 %101, !dbg !441
  br i1 %102, label %103, label %105, !dbg !441

103:                                              ; preds = %98
  %104 = tail call float @llvm.nvvm.add.rn.f(float 5.000000e+05, float %28) #13, !dbg !441
  br label %110, !dbg !441

105:                                              ; preds = %98
  %106 = fcmp oeq float %29, 0x7FF0000000000000, !dbg !441
  br i1 %106, label %107, label %110, !dbg !441

107:                                              ; preds = %105
  %108 = fcmp olt float %28, 0.000000e+00
  %109 = select i1 %108, float 0x3EDE848000000000, float 1.000000e+06
  br label %110, !dbg !441

110:                                              ; preds = %15, %103, %105, %107
  %111 = phi float [ 1.000000e+00, %15 ], [ %104, %103 ], [ %109, %107 ], [ %96, %105 ], !dbg !441
  %112 = fdiv contract float 1.000000e+00, %111, !dbg !445
  %113 = uitofp nneg i32 %6 to float, !dbg !446
  %114 = fmul contract float %112, %113, !dbg !447
  call void @llvm.lifetime.start.p0(i64 28, ptr nonnull %4), !dbg !448
  %115 = fmul float %114, 0x3FE45F3060000000, !dbg !448
  %116 = tail call i32 @llvm.nvvm.f2i.rn(float %115) #13, !dbg !448
  %117 = sitofp i32 %116 to float, !dbg !448
  %118 = tail call float @llvm.fma.f32(float %117, float 0xBFF921FB40000000, float %114), !dbg !448
  %119 = tail call float @llvm.fma.f32(float %117, float 0xBE74442D00000000, float %118), !dbg !448
  %120 = tail call float @llvm.fma.f32(float %117, float 0xBCF84698A0000000, float %119), !dbg !448
  %121 = tail call float @llvm.nvvm.fabs.f32(float %114), !dbg !448
  %122 = fcmp ult float %121, 1.056150e+05, !dbg !448
  br i1 %122, label %191, label %123, !dbg !448

123:                                              ; preds = %110
  %124 = fcmp oeq float %121, 0x7FF0000000000000, !dbg !448
  br i1 %124, label %125, label %127, !dbg !448

125:                                              ; preds = %123
  %126 = tail call float @llvm.nvvm.mul.rn.f(float %114, float 0.000000e+00) #13, !dbg !448
  br label %191, !dbg !448

127:                                              ; preds = %123
  %128 = bitcast float %114 to i32, !dbg !448
  %129 = shl i32 %128, 8, !dbg !448
  %130 = or i32 %129, -2147483648, !dbg !448
  br label %131, !dbg !448

131:                                              ; preds = %127, %131
  %132 = phi i32 [ 0, %127 ], [ %141, %131 ]
  %133 = phi i32 [ 0, %127 ], [ %139, %131 ]
  %134 = zext nneg i32 %132 to i64, !dbg !448
  %135 = getelementptr inbounds nuw [6 x i32], ptr addrspace(1) @__cudart_i2opi_f, i64 0, i64 %134, !dbg !448
  %136 = load i32, ptr addrspace(1) %135, align 4, !dbg !448
  %137 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 %136, i32 %130, i32 %133) #14, !dbg !448, !srcloc !451
  %138 = extractvalue { i32, i32 } %137, 0, !dbg !448
  %139 = extractvalue { i32, i32 } %137, 1, !dbg !448
  %140 = getelementptr inbounds nuw [7 x i32], ptr %4, i64 0, i64 %134, !dbg !448
  store i32 %138, ptr %140, align 4, !dbg !448
  %141 = add nuw nsw i32 %132, 1, !dbg !448
  %142 = icmp eq i32 %141, 6, !dbg !448
  br i1 %142, label %143, label %131, !dbg !448, !llvm.loop !452

143:                                              ; preds = %131
  %144 = lshr i32 %128, 23, !dbg !448
  %145 = and i32 %144, 224, !dbg !448
  %146 = add nsw i32 %145, -128, !dbg !448
  %147 = lshr exact i32 %146, 5, !dbg !448
  %148 = getelementptr inbounds nuw i8, ptr %4, i64 24, !dbg !448
  store i32 %139, ptr %148, align 4, !dbg !448
  %149 = sub nsw i32 6, %147, !dbg !448
  %150 = sext i32 %149 to i64, !dbg !448
  %151 = getelementptr inbounds [7 x i32], ptr %4, i64 0, i64 %150, !dbg !448
  %152 = load i32, ptr %151, align 4, !dbg !448
  %153 = sub nsw i32 5, %147, !dbg !448
  %154 = sext i32 %153 to i64, !dbg !448
  %155 = getelementptr inbounds [7 x i32], ptr %4, i64 0, i64 %154, !dbg !448
  %156 = load i32, ptr %155, align 4, !dbg !448
  %157 = freeze i32 %156, !dbg !448
  %158 = and i32 %128, 260046848, !dbg !448
  %159 = icmp eq i32 %158, 0, !dbg !448
  br i1 %159, label %166, label %160, !dbg !448

160:                                              ; preds = %143
  %161 = sub nsw i32 4, %147, !dbg !448
  %162 = sext i32 %161 to i64
  %163 = getelementptr inbounds [7 x i32], ptr %4, i64 0, i64 %162
  %164 = load i32, ptr %163, align 4, !dbg !448
  %165 = tail call i32 @llvm.fshl.i32(i32 %157, i32 %164, i32 %144), !dbg !448
  br label %166, !dbg !448

166:                                              ; preds = %160, %143
  %167 = phi i32 [ %165, %160 ], [ %157, %143 ], !dbg !448
  %168 = tail call i32 @llvm.fshl.i32(i32 %152, i32 %157, i32 %144), !dbg !448
  %169 = lshr i32 %168, 30, !dbg !448
  %170 = tail call i32 @llvm.fshl.i32(i32 %168, i32 %167, i32 2), !dbg !448
  %171 = shl i32 %167, 2, !dbg !448
  %172 = lshr i32 %170, 31, !dbg !448
  %173 = add nuw nsw i32 %172, %169, !dbg !448
  %174 = sub nsw i32 0, %173, !dbg !448
  %175 = icmp slt i32 %128, 0, !dbg !448
  %176 = select i1 %175, i32 %174, i32 %173, !dbg !448
  %177 = xor i32 %170, %128, !dbg !448
  %178 = ashr i32 %170, 31, !dbg !448
  %179 = xor i32 %178, %170, !dbg !448
  %180 = xor i32 %178, %171, !dbg !448
  %181 = zext i32 %179 to i64, !dbg !448
  %182 = shl nuw i64 %181, 32, !dbg !448
  %183 = zext i32 %180 to i64, !dbg !448
  %184 = or disjoint i64 %182, %183, !dbg !448
  %185 = sitofp i64 %184 to double, !dbg !448
  %186 = fmul double %185, 0x3BF921FB54442D19, !dbg !448
  %187 = fptrunc double %186 to float, !dbg !448
  %188 = fneg float %187, !dbg !448
  %189 = icmp slt i32 %177, 0, !dbg !448
  %190 = select i1 %189, float %188, float %187, !dbg !448
  br label %191, !dbg !448

191:                                              ; preds = %110, %125, %166
  %192 = phi i32 [ %116, %110 ], [ 0, %125 ], [ %176, %166 ], !dbg !448
  %193 = phi float [ %120, %110 ], [ %126, %125 ], [ %190, %166 ], !dbg !448
  %194 = add i32 %192, 1, !dbg !448
  %195 = tail call float @llvm.nvvm.mul.rn.f(float %193, float %193) #13, !dbg !448
  %196 = and i32 %192, 1, !dbg !448
  %197 = icmp eq i32 %196, 0, !dbg !448
  %198 = select i1 %197, float 1.000000e+00, float %193, !dbg !448
  %199 = tail call float @llvm.fma.f32(float %195, float %198, float 0.000000e+00), !dbg !448
  %200 = tail call float @llvm.fma.f32(float %195, float 0x3EF9758000000000, float 0xBF56C0FDA0000000), !dbg !448
  %201 = select i1 %197, float %200, float 0xBF29A82A60000000, !dbg !448
  %202 = select i1 %197, float 0x3FA5555760000000, float 0x3F8110BC80000000, !dbg !448
  %203 = tail call float @llvm.fma.f32(float %201, float %195, float %202), !dbg !448
  %204 = select i1 %197, float 0xBFDFFFFFE0000000, float 0xBFC5555500000000, !dbg !448
  %205 = tail call float @llvm.fma.f32(float %203, float %195, float %204), !dbg !448
  %206 = tail call float @llvm.fma.f32(float %205, float %199, float %198), !dbg !448
  %207 = and i32 %194, 2, !dbg !448
  %208 = icmp eq i32 %207, 0, !dbg !448
  %209 = fsub float 0.000000e+00, %206, !dbg !448
  %210 = select i1 %208, float %206, float %209, !dbg !448
  call void @llvm.lifetime.end.p0(i64 28, ptr nonnull %4), !dbg !448
  call void @llvm.lifetime.start.p0(i64 28, ptr nonnull %5), !dbg !454
  br i1 %122, label %279, label %211, !dbg !454

211:                                              ; preds = %191
  %212 = fcmp oeq float %121, 0x7FF0000000000000, !dbg !454
  br i1 %212, label %213, label %215, !dbg !454

213:                                              ; preds = %211
  %214 = tail call float @llvm.nvvm.mul.rn.f(float %114, float 0.000000e+00) #13, !dbg !454
  br label %279, !dbg !454

215:                                              ; preds = %211
  %216 = bitcast float %114 to i32, !dbg !454
  %217 = shl i32 %216, 8, !dbg !454
  %218 = or i32 %217, -2147483648, !dbg !454
  br label %219, !dbg !454

219:                                              ; preds = %215, %219
  %220 = phi i32 [ 0, %215 ], [ %229, %219 ]
  %221 = phi i32 [ 0, %215 ], [ %227, %219 ]
  %222 = zext nneg i32 %220 to i64, !dbg !454
  %223 = getelementptr inbounds nuw [6 x i32], ptr addrspace(1) @__cudart_i2opi_f, i64 0, i64 %222, !dbg !454
  %224 = load i32, ptr addrspace(1) %223, align 4, !dbg !454
  %225 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 %224, i32 %218, i32 %221) #14, !dbg !454, !srcloc !451
  %226 = extractvalue { i32, i32 } %225, 0, !dbg !454
  %227 = extractvalue { i32, i32 } %225, 1, !dbg !454
  %228 = getelementptr inbounds nuw [7 x i32], ptr %5, i64 0, i64 %222, !dbg !454
  store i32 %226, ptr %228, align 4, !dbg !454
  %229 = add nuw nsw i32 %220, 1, !dbg !454
  %230 = icmp eq i32 %229, 6, !dbg !454
  br i1 %230, label %231, label %219, !dbg !454, !llvm.loop !457

231:                                              ; preds = %219
  %232 = lshr i32 %216, 23, !dbg !454
  %233 = and i32 %232, 224, !dbg !454
  %234 = add nsw i32 %233, -128, !dbg !454
  %235 = lshr exact i32 %234, 5, !dbg !454
  %236 = getelementptr inbounds nuw i8, ptr %5, i64 24, !dbg !454
  store i32 %227, ptr %236, align 4, !dbg !454
  %237 = sub nsw i32 6, %235, !dbg !454
  %238 = sext i32 %237 to i64, !dbg !454
  %239 = getelementptr inbounds [7 x i32], ptr %5, i64 0, i64 %238, !dbg !454
  %240 = load i32, ptr %239, align 4, !dbg !454
  %241 = sub nsw i32 5, %235, !dbg !454
  %242 = sext i32 %241 to i64, !dbg !454
  %243 = getelementptr inbounds [7 x i32], ptr %5, i64 0, i64 %242, !dbg !454
  %244 = load i32, ptr %243, align 4, !dbg !454
  %245 = freeze i32 %244, !dbg !454
  %246 = and i32 %216, 260046848, !dbg !454
  %247 = icmp eq i32 %246, 0, !dbg !454
  br i1 %247, label %254, label %248, !dbg !454

248:                                              ; preds = %231
  %249 = sub nsw i32 4, %235, !dbg !454
  %250 = sext i32 %249 to i64
  %251 = getelementptr inbounds [7 x i32], ptr %5, i64 0, i64 %250
  %252 = load i32, ptr %251, align 4, !dbg !454
  %253 = tail call i32 @llvm.fshl.i32(i32 %245, i32 %252, i32 %232), !dbg !454
  br label %254, !dbg !454

254:                                              ; preds = %248, %231
  %255 = phi i32 [ %253, %248 ], [ %245, %231 ], !dbg !454
  %256 = tail call i32 @llvm.fshl.i32(i32 %240, i32 %245, i32 %232), !dbg !454
  %257 = lshr i32 %256, 30, !dbg !454
  %258 = tail call i32 @llvm.fshl.i32(i32 %256, i32 %255, i32 2), !dbg !454
  %259 = shl i32 %255, 2, !dbg !454
  %260 = lshr i32 %258, 31, !dbg !454
  %261 = add nuw nsw i32 %260, %257, !dbg !454
  %262 = sub nsw i32 0, %261, !dbg !454
  %263 = icmp slt i32 %216, 0, !dbg !454
  %264 = select i1 %263, i32 %262, i32 %261, !dbg !454
  %265 = xor i32 %258, %216, !dbg !454
  %266 = ashr i32 %258, 31, !dbg !454
  %267 = xor i32 %266, %258, !dbg !454
  %268 = xor i32 %266, %259, !dbg !454
  %269 = zext i32 %267 to i64, !dbg !454
  %270 = shl nuw i64 %269, 32, !dbg !454
  %271 = zext i32 %268 to i64, !dbg !454
  %272 = or disjoint i64 %270, %271, !dbg !454
  %273 = sitofp i64 %272 to double, !dbg !454
  %274 = fmul double %273, 0x3BF921FB54442D19, !dbg !454
  %275 = fptrunc double %274 to float, !dbg !454
  %276 = fneg float %275, !dbg !454
  %277 = icmp slt i32 %265, 0, !dbg !454
  %278 = select i1 %277, float %276, float %275, !dbg !454
  br label %279, !dbg !454

279:                                              ; preds = %191, %213, %254
  %280 = phi i32 [ %116, %191 ], [ 0, %213 ], [ %264, %254 ], !dbg !454
  %281 = phi float [ %120, %191 ], [ %214, %213 ], [ %278, %254 ], !dbg !454
  %282 = tail call float @llvm.nvvm.mul.rn.f(float %281, float %281) #13, !dbg !454
  %283 = and i32 %280, 1, !dbg !454
  %284 = icmp eq i32 %283, 0, !dbg !454
  %285 = select i1 %284, float %281, float 1.000000e+00, !dbg !454
  %286 = tail call float @llvm.fma.f32(float %282, float %285, float 0.000000e+00), !dbg !454
  %287 = tail call float @llvm.fma.f32(float %282, float 0x3EF9758000000000, float 0xBF56C0FDA0000000), !dbg !454
  %288 = select i1 %284, float 0xBF29A82A60000000, float %287, !dbg !454
  %289 = select i1 %284, float 0x3F8110BC80000000, float 0x3FA5555760000000, !dbg !454
  %290 = tail call float @llvm.fma.f32(float %288, float %282, float %289), !dbg !454
  %291 = select i1 %284, float 0xBFC5555500000000, float 0xBFDFFFFFE0000000, !dbg !454
  %292 = tail call float @llvm.fma.f32(float %290, float %282, float %291), !dbg !454
  %293 = tail call float @llvm.fma.f32(float %292, float %286, float %285), !dbg !454
  %294 = and i32 %280, 2, !dbg !454
  %295 = icmp eq i32 %294, 0, !dbg !454
  %296 = fsub float 0.000000e+00, %293, !dbg !454
  %297 = select i1 %295, float %293, float %296, !dbg !454
  call void @llvm.lifetime.end.p0(i64 28, ptr nonnull %5), !dbg !454
  %298 = fmul contract float %23, %210, !dbg !458
  %299 = fmul contract float %24, %297, !dbg !459
  %300 = fsub contract float %298, %299, !dbg !460
  %301 = fmul contract float %23, %297, !dbg !461
  %302 = fmul contract float %24, %210, !dbg !462
  %303 = fadd contract float %302, %301, !dbg !463
  %304 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %300) #12, !dbg !464, !srcloc !127
  %305 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %303) #12, !dbg !466, !srcloc !127
  %306 = tail call i32 asm "{  mov.b32 $0, {$1,$2};}\0A", "=r,h,h"(i16 %304, i16 %305) #12, !dbg !468, !srcloc !471
  store i32 %306, ptr %19, align 4, !dbg !472, !tbaa !41
  br label %307

307:                                              ; preds = %3, %279
  ret void, !dbg !474
}

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z55kernel_compute_masked_gmq_attention_scores_tiled_matmulPfP6__halfS1_iiiii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #2 !dbg !475 {
  %9 = mul nsw i32 %6, %6, !dbg !476
  %10 = zext nneg i32 %9 to i64, !dbg !477
  %11 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %10, !dbg !477
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !478
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !481
  %14 = mul i32 %6, %13, !dbg !483
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !484
  %16 = add i32 %14, %15, !dbg !486
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !487
  %18 = mul i32 %6, %17, !dbg !489
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !490
  %20 = add i32 %18, %19, !dbg !492
  %21 = add i32 %5, -1
  %22 = add i32 %21, %6
  %23 = sdiv i32 %22, %6
  %24 = icmp sgt i32 %23, 0, !dbg !493
  br i1 %24, label %25, label %48, !dbg !494

25:                                               ; preds = %8
  %26 = sdiv i32 %7, 4, !dbg !495
  %27 = lshr i32 %12, 2, !dbg !496
  %28 = icmp slt i32 %16, %3
  %29 = mul i32 %6, %15
  %30 = add i32 %29, %19
  %31 = zext i32 %30 to i64
  %32 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %31
  %33 = mul i32 %16, %7
  %34 = add i32 %33, %12
  %35 = mul i32 %34, %5
  %36 = add i32 %35, %19
  %37 = icmp slt i32 %20, %4
  %38 = getelementptr inbounds nuw float, ptr %11, i64 %31
  %39 = mul i32 %20, %26
  %40 = add i32 %39, %27
  %41 = mul i32 %40, %5
  %42 = add i32 %41, %15
  %43 = icmp sgt i32 %6, 0
  %44 = and i32 %6, 1
  %45 = icmp eq i32 %6, 1
  %46 = and i32 %6, 2147483646
  %47 = icmp eq i32 %44, 0
  br label %53, !dbg !494

48:                                               ; preds = %97, %8
  %49 = phi float [ 0.000000e+00, %8 ], [ %98, %97 ], !dbg !497
  %50 = icmp slt i32 %16, %3, !dbg !498
  %51 = icmp slt i32 %20, %4
  %52 = and i1 %50, %51, !dbg !499
  br i1 %52, label %131, label %141, !dbg !499

53:                                               ; preds = %25, %97
  %54 = phi float [ 0.000000e+00, %25 ], [ %98, %97 ]
  %55 = phi i32 [ 0, %25 ], [ %99, %97 ]
  br i1 %28, label %56, label %66, !dbg !500

56:                                               ; preds = %53
  %57 = mul nsw i32 %55, %6, !dbg !501
  %58 = add i32 %57, %19, !dbg !502
  %59 = icmp ult i32 %58, %5, !dbg !503
  br i1 %59, label %60, label %66, !dbg !500

60:                                               ; preds = %56
  %61 = add i32 %36, %57, !dbg !504
  %62 = sext i32 %61 to i64, !dbg !505
  %63 = getelementptr inbounds %struct.__half, ptr %1, i64 %62, !dbg !505
  %64 = load i16, ptr %63, align 2, !dbg !505, !tbaa !50
  %65 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %64) #12, !dbg !506, !srcloc !73
  br label %66, !dbg !508

66:                                               ; preds = %53, %56, %60
  %67 = phi float [ %65, %60 ], [ 0.000000e+00, %56 ], [ 0.000000e+00, %53 ], !dbg !509
  store float %67, ptr %32, align 4, !dbg !509, !tbaa !89
  br i1 %37, label %68, label %78, !dbg !510

68:                                               ; preds = %66
  %69 = mul nsw i32 %55, %6, !dbg !511
  %70 = add i32 %69, %15, !dbg !512
  %71 = icmp ult i32 %70, %5, !dbg !513
  br i1 %71, label %72, label %78, !dbg !510

72:                                               ; preds = %68
  %73 = add i32 %42, %69, !dbg !514
  %74 = sext i32 %73 to i64, !dbg !515
  %75 = getelementptr inbounds %struct.__half, ptr %2, i64 %74, !dbg !515
  %76 = load i16, ptr %75, align 2, !dbg !515, !tbaa !50
  %77 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %76) #12, !dbg !516, !srcloc !73
  br label %78, !dbg !518

78:                                               ; preds = %66, %68, %72
  %79 = phi float [ %77, %72 ], [ 0.000000e+00, %68 ], [ 0.000000e+00, %66 ], !dbg !509
  store float %79, ptr %38, align 4, !dbg !509, !tbaa !89
  tail call void @llvm.nvvm.barrier0(), !dbg !519
  br i1 %43, label %80, label %97, !dbg !520

80:                                               ; preds = %78
  br i1 %45, label %81, label %101, !dbg !520

81:                                               ; preds = %101, %80
  %82 = phi float [ poison, %80 ], [ %127, %101 ]
  %83 = phi i32 [ 0, %80 ], [ %128, %101 ]
  %84 = phi float [ %54, %80 ], [ %127, %101 ]
  br i1 %47, label %97, label %85, !dbg !520

85:                                               ; preds = %81
  %86 = add i32 %83, %29, !dbg !521
  %87 = zext i32 %86 to i64, !dbg !522
  %88 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %87, !dbg !522
  %89 = load float, ptr %88, align 4, !dbg !522, !tbaa !89
  %90 = mul nuw nsw i32 %83, %6, !dbg !523
  %91 = add nuw i32 %90, %19, !dbg !524
  %92 = zext i32 %91 to i64, !dbg !525
  %93 = getelementptr inbounds nuw float, ptr %11, i64 %92, !dbg !525
  %94 = load float, ptr %93, align 4, !dbg !525, !tbaa !89
  %95 = fmul contract float %89, %94, !dbg !526
  %96 = fadd contract float %84, %95, !dbg !527
  br label %97, !dbg !528

97:                                               ; preds = %85, %81, %78
  %98 = phi float [ %54, %78 ], [ %82, %81 ], [ %96, %85 ], !dbg !509
  tail call void @llvm.nvvm.barrier0(), !dbg !528
  %99 = add nuw nsw i32 %55, 1, !dbg !529
  %100 = icmp eq i32 %99, %23, !dbg !493
  br i1 %100, label %48, label %53, !dbg !494, !llvm.loop !530

101:                                              ; preds = %80, %101
  %102 = phi i32 [ %128, %101 ], [ 0, %80 ]
  %103 = phi float [ %127, %101 ], [ %54, %80 ]
  %104 = phi i32 [ %129, %101 ], [ 0, %80 ]
  %105 = add i32 %102, %29, !dbg !521
  %106 = zext i32 %105 to i64, !dbg !522
  %107 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %106, !dbg !522
  %108 = load float, ptr %107, align 4, !dbg !522, !tbaa !89
  %109 = mul nuw nsw i32 %102, %6, !dbg !523
  %110 = add nuw i32 %109, %19, !dbg !524
  %111 = zext i32 %110 to i64, !dbg !525
  %112 = getelementptr inbounds nuw float, ptr %11, i64 %111, !dbg !525
  %113 = load float, ptr %112, align 4, !dbg !525, !tbaa !89
  %114 = fmul contract float %108, %113, !dbg !526
  %115 = fadd contract float %103, %114, !dbg !527
  %116 = or disjoint i32 %102, 1, !dbg !532
  %117 = add i32 %116, %29, !dbg !521
  %118 = zext i32 %117 to i64, !dbg !522
  %119 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %118, !dbg !522
  %120 = load float, ptr %119, align 4, !dbg !522, !tbaa !89
  %121 = mul nuw nsw i32 %116, %6, !dbg !523
  %122 = add nuw i32 %121, %19, !dbg !524
  %123 = zext i32 %122 to i64, !dbg !525
  %124 = getelementptr inbounds nuw float, ptr %11, i64 %123, !dbg !525
  %125 = load float, ptr %124, align 4, !dbg !525, !tbaa !89
  %126 = fmul contract float %120, %125, !dbg !526
  %127 = fadd contract float %115, %126, !dbg !527
  %128 = add nuw nsw i32 %102, 2, !dbg !532
  %129 = add i32 %104, 2, !dbg !520
  %130 = icmp eq i32 %129, %46, !dbg !520
  br i1 %130, label %81, label %101, !dbg !520, !llvm.loop !533

131:                                              ; preds = %48
  %132 = mul nsw i32 %3, %12
  %133 = add i32 %16, %132
  %134 = mul i32 %133, %4
  %135 = add nsw i32 %134, %20
  %136 = sext i32 %135 to i64
  %137 = getelementptr inbounds float, ptr %0, i64 %136
  %138 = sitofp i32 %5 to float
  %139 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %138) #13, !dbg !535
  %140 = fdiv contract float %49, %139, !dbg !537
  store float %140, ptr %137, align 4, !dbg !538, !tbaa !89
  br label %141, !dbg !539

141:                                              ; preds = %131, %48
  ret void, !dbg !540
}

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z22kernel_masking_softmaxPfi(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !541 {
  %3 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !542
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !544
  %5 = icmp sge i32 %3, %1, !dbg !546
  %6 = icmp samesign ugt i32 %4, 31
  %7 = or i1 %6, %5, !dbg !546
  br i1 %7, label %145, label %8, !dbg !546

8:                                                ; preds = %2
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x()
  %10 = add nsw i32 %9, -1
  %11 = add nuw i32 %10, %1
  %12 = udiv i32 %11, %9
  %13 = icmp ugt i32 %9, %11, !dbg !547
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  br i1 %13, label %20, label %15, !dbg !548

15:                                               ; preds = %8
  %16 = mul nsw i32 %1, %4
  %17 = add nuw i32 %16, %3
  %18 = mul i32 %17, %1
  %19 = tail call i32 @llvm.umax.i32(i32 %12, i32 1)
  br label %25, !dbg !548

20:                                               ; preds = %48, %8
  %21 = phi float [ 0xC7EFFFFFE0000000, %8 ], [ %49, %48 ], !dbg !549
  %22 = zext nneg i32 %14 to i64, !dbg !550
  %23 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), i64 %22, !dbg !550
  store float %21, ptr %23, align 4, !dbg !551, !tbaa !89
  tail call void @llvm.nvvm.barrier0(), !dbg !552
  %24 = icmp samesign ult i32 %9, 2, !dbg !553
  br i1 %24, label %52, label %56, !dbg !554

25:                                               ; preds = %15, %48
  %26 = phi float [ 0xC7EFFFFFE0000000, %15 ], [ %49, %48 ]
  %27 = phi i32 [ 0, %15 ], [ %50, %48 ]
  %28 = mul i32 %27, %9, !dbg !555
  %29 = add i32 %28, %14, !dbg !556
  %30 = icmp slt i32 %29, %1, !dbg !557
  br i1 %30, label %31, label %45, !dbg !557

31:                                               ; preds = %25
  %32 = icmp sgt i32 %29, %3, !dbg !558
  br i1 %32, label %42, label %33, !dbg !558

33:                                               ; preds = %31
  %34 = add nsw i32 %29, %18, !dbg !559
  %35 = sext i32 %34 to i64, !dbg !560
  %36 = getelementptr inbounds float, ptr %0, i64 %35, !dbg !560
  %37 = load float, ptr %36, align 4, !dbg !560, !tbaa !89
  %38 = sext i32 %29 to i64, !dbg !561
  %39 = getelementptr inbounds float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %38, !dbg !561
  store float %37, ptr %39, align 4, !dbg !562, !tbaa !89
  %40 = fcmp contract ogt float %37, %26, !dbg !563
  %41 = select i1 %40, float %37, float %26, !dbg !563
  br label %48, !dbg !564

42:                                               ; preds = %31
  %43 = sext i32 %29 to i64, !dbg !565
  %44 = getelementptr inbounds float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %43, !dbg !565
  store float 0xC7EFFFFFE0000000, ptr %44, align 4, !dbg !566, !tbaa !89
  br label %48

45:                                               ; preds = %25
  %46 = sext i32 %29 to i64, !dbg !567
  %47 = getelementptr inbounds float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %46, !dbg !567
  store float 0xC7EFFFFFE0000000, ptr %47, align 4, !dbg !568, !tbaa !89
  br label %48

48:                                               ; preds = %33, %42, %45
  %49 = phi float [ %41, %33 ], [ %26, %42 ], [ %26, %45 ], !dbg !549
  tail call void @llvm.nvvm.barrier0(), !dbg !569
  %50 = add nuw i32 %27, 1, !dbg !570
  %51 = icmp eq i32 %50, %19, !dbg !547
  br i1 %51, label %20, label %25, !dbg !548, !llvm.loop !571

52:                                               ; preds = %67, %20
  %53 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), align 4, !dbg !573, !tbaa !89
  tail call void @llvm.nvvm.barrier0(), !dbg !574
  br i1 %13, label %69, label %54, !dbg !575

54:                                               ; preds = %52
  %55 = tail call i32 @llvm.umax.i32(i32 %12, i32 1)
  br label %71, !dbg !575

56:                                               ; preds = %20, %67
  %57 = phi i32 [ %58, %67 ], [ %9, %20 ]
  %58 = lshr i32 %57, 1, !dbg !576
  %59 = icmp samesign ult i32 %14, %58, !dbg !577
  br i1 %59, label %60, label %67, !dbg !577

60:                                               ; preds = %56
  %61 = add nuw nsw i32 %58, %14
  %62 = zext nneg i32 %61 to i64
  %63 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), i64 %62
  %64 = load float, ptr %23, align 4, !dbg !578, !tbaa !89
  %65 = load float, ptr %63, align 4, !dbg !579, !tbaa !89
  %66 = tail call noundef float @llvm.maxnum.f32(float %64, float %65), !dbg !580
  store float %66, ptr %23, align 4, !dbg !583, !tbaa !89
  br label %67, !dbg !584

67:                                               ; preds = %60, %56
  tail call void @llvm.nvvm.barrier0(), !dbg !585
  %68 = icmp samesign ult i32 %57, 4, !dbg !553
  br i1 %68, label %52, label %56, !dbg !554, !llvm.loop !586

69:                                               ; preds = %101, %52
  %70 = phi float [ 0.000000e+00, %52 ], [ %102, %101 ], !dbg !549
  store float %70, ptr %23, align 4, !dbg !588, !tbaa !89
  tail call void @llvm.nvvm.barrier0(), !dbg !589
  br i1 %24, label %105, label %112, !dbg !590

71:                                               ; preds = %54, %101
  %72 = phi i32 [ %103, %101 ], [ 0, %54 ]
  %73 = phi float [ %102, %101 ], [ 0.000000e+00, %54 ]
  %74 = mul i32 %72, %9, !dbg !591
  %75 = add i32 %74, %14, !dbg !592
  %76 = icmp slt i32 %75, %1, !dbg !593
  br i1 %76, label %77, label %98, !dbg !593

77:                                               ; preds = %71
  %78 = icmp sgt i32 %75, %3, !dbg !594
  %79 = sext i32 %75 to i64, !dbg !549
  %80 = getelementptr inbounds float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %79, !dbg !549
  br i1 %78, label %97, label %81, !dbg !594

81:                                               ; preds = %77
  %82 = load float, ptr %80, align 4, !dbg !595, !tbaa !89
  %83 = fsub contract float %82, %53, !dbg !596
  %84 = tail call float @llvm.fma.f32(float %83, float 0x3F777313A0000000, float 5.000000e-01), !dbg !597
  %85 = tail call float @llvm.nvvm.saturate.f(float %84) #13, !dbg !597
  %86 = tail call float @llvm.nvvm.fma.rm.f(float %85, float 2.520000e+02, float 0x4168000020000000) #13, !dbg !597
  %87 = fadd float %86, 0xC168000FE0000000, !dbg !597
  %88 = fneg float %87, !dbg !597
  %89 = tail call float @llvm.fma.f32(float %83, float 0x3FF7154760000000, float %88), !dbg !597
  %90 = tail call float @llvm.fma.f32(float %83, float 0x3E54AE0C00000000, float %89), !dbg !597
  %91 = bitcast float %86 to i32, !dbg !597
  %92 = shl i32 %91, 23, !dbg !597
  %93 = bitcast i32 %92 to float, !dbg !597
  %94 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %90) #13, !dbg !597
  %95 = fmul float %94, %93, !dbg !597
  store float %95, ptr %80, align 4, !dbg !599, !tbaa !89
  %96 = fadd contract float %73, %95, !dbg !600
  br label %101, !dbg !601

97:                                               ; preds = %77
  store float 0.000000e+00, ptr %80, align 4, !dbg !602, !tbaa !89
  br label %101

98:                                               ; preds = %71
  %99 = sext i32 %75 to i64, !dbg !603
  %100 = getelementptr inbounds float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %99, !dbg !603
  store float 0.000000e+00, ptr %100, align 4, !dbg !604, !tbaa !89
  br label %101

101:                                              ; preds = %81, %97, %98
  %102 = phi float [ %96, %81 ], [ %73, %97 ], [ %73, %98 ], !dbg !549
  tail call void @llvm.nvvm.barrier0(), !dbg !605
  %103 = add nuw i32 %72, 1, !dbg !606
  %104 = icmp eq i32 %103, %55, !dbg !607
  br i1 %104, label %69, label %71, !dbg !575, !llvm.loop !608

105:                                              ; preds = %123, %69
  %106 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), align 4, !dbg !610, !tbaa !89
  tail call void @llvm.nvvm.barrier0(), !dbg !611
  br i1 %13, label %145, label %107, !dbg !612

107:                                              ; preds = %105
  %108 = mul nsw i32 %1, %4
  %109 = add i32 %108, %3
  %110 = mul i32 %109, %1
  %111 = tail call i32 @llvm.umax.i32(i32 %12, i32 1)
  br label %125, !dbg !612

112:                                              ; preds = %69, %123
  %113 = phi i32 [ %114, %123 ], [ %9, %69 ]
  %114 = lshr i32 %113, 1, !dbg !613
  %115 = icmp samesign ult i32 %14, %114, !dbg !614
  br i1 %115, label %116, label %123, !dbg !614

116:                                              ; preds = %112
  %117 = add nuw nsw i32 %114, %14
  %118 = zext nneg i32 %117 to i64
  %119 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 8192), i64 %118
  %120 = load float, ptr %119, align 4, !dbg !615, !tbaa !89
  %121 = load float, ptr %23, align 4, !dbg !616, !tbaa !89
  %122 = fadd contract float %120, %121, !dbg !616
  store float %122, ptr %23, align 4, !dbg !616, !tbaa !89
  br label %123, !dbg !617

123:                                              ; preds = %116, %112
  tail call void @llvm.nvvm.barrier0(), !dbg !618
  %124 = icmp samesign ult i32 %113, 4, !dbg !619
  br i1 %124, label %105, label %112, !dbg !590, !llvm.loop !620

125:                                              ; preds = %107, %142
  %126 = phi i32 [ 0, %107 ], [ %143, %142 ]
  %127 = mul i32 %126, %9, !dbg !622
  %128 = add i32 %127, %14, !dbg !623
  %129 = icmp slt i32 %128, %1, !dbg !624
  br i1 %129, label %130, label %142, !dbg !624

130:                                              ; preds = %125
  %131 = icmp sgt i32 %128, %3, !dbg !625
  br i1 %131, label %137, label %132, !dbg !625

132:                                              ; preds = %130
  %133 = sext i32 %128 to i64, !dbg !626
  %134 = getelementptr inbounds float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %133, !dbg !626
  %135 = load float, ptr %134, align 4, !dbg !626, !tbaa !89
  %136 = fdiv contract float %135, %106, !dbg !627
  br label %137, !dbg !628

137:                                              ; preds = %130, %132
  %138 = phi float [ %136, %132 ], [ 0.000000e+00, %130 ]
  %139 = add nsw i32 %128, %110, !dbg !549
  %140 = sext i32 %139 to i64, !dbg !549
  %141 = getelementptr inbounds float, ptr %0, i64 %140, !dbg !549
  store float %138, ptr %141, align 4, !dbg !549, !tbaa !89
  br label %142, !dbg !629

142:                                              ; preds = %137, %125
  tail call void @llvm.nvvm.barrier0(), !dbg !629
  %143 = add nuw i32 %126, 1, !dbg !630
  %144 = icmp eq i32 %143, %111, !dbg !631
  br i1 %144, label %145, label %125, !dbg !612, !llvm.loop !632

145:                                              ; preds = %142, %105, %2
  ret void, !dbg !634
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z63kernel_compute_resolved_value_from_attention_score_tiled_matmulP6__halfPfS0_iiiii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #5 !dbg !635 {
  %9 = mul nsw i32 %7, %7, !dbg !636
  %10 = zext nneg i32 %9 to i64, !dbg !637
  %11 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %10, !dbg !637
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.z(), !dbg !638
  %13 = lshr i32 %12, 2, !dbg !640
  %14 = sdiv i32 %6, 4, !dbg !641
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !642
  %16 = mul i32 %7, %15, !dbg !644
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !645
  %18 = add i32 %16, %17, !dbg !647
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !648
  %20 = mul i32 %7, %19, !dbg !650
  %21 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !651
  %22 = add i32 %20, %21, !dbg !653
  %23 = add i32 %5, -1
  %24 = add i32 %23, %7
  %25 = sdiv i32 %24, %7
  %26 = icmp sgt i32 %25, 0, !dbg !654
  br i1 %26, label %27, label %44, !dbg !655

27:                                               ; preds = %8
  %28 = icmp slt i32 %18, %3
  %29 = mul i32 %7, %17
  %30 = add i32 %29, %21
  %31 = zext i32 %30 to i64
  %32 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %31
  %33 = mul nsw i32 %3, %12
  %34 = add i32 %18, %33
  %35 = mul i32 %34, %5
  %36 = add i32 %21, %35, !dbg !655
  %37 = icmp slt i32 %22, %4
  %38 = getelementptr inbounds nuw float, ptr %11, i64 %31
  %39 = icmp sgt i32 %7, 0
  %40 = and i32 %7, 1
  %41 = icmp eq i32 %7, 1
  %42 = and i32 %7, 2147483646
  %43 = icmp eq i32 %40, 0
  br label %49, !dbg !655

44:                                               ; preds = %99, %8
  %45 = phi float [ 0.000000e+00, %8 ], [ %100, %99 ], !dbg !656
  %46 = icmp slt i32 %18, %3, !dbg !657
  %47 = icmp slt i32 %22, %4
  %48 = and i1 %46, %47, !dbg !658
  br i1 %48, label %143, label %151, !dbg !658

49:                                               ; preds = %27, %99
  %50 = phi float [ 0.000000e+00, %27 ], [ %100, %99 ]
  %51 = phi i32 [ 0, %27 ], [ %101, %99 ]
  br i1 %28, label %52, label %61, !dbg !659

52:                                               ; preds = %49
  %53 = mul nsw i32 %51, %7, !dbg !660
  %54 = add i32 %53, %21, !dbg !661
  %55 = icmp ult i32 %54, %5, !dbg !662
  br i1 %55, label %56, label %61, !dbg !659

56:                                               ; preds = %52
  %57 = add i32 %53, %36
  %58 = sext i32 %57 to i64, !dbg !663
  %59 = getelementptr inbounds float, ptr %1, i64 %58, !dbg !663
  %60 = load float, ptr %59, align 4, !dbg !663, !tbaa !89
  br label %61, !dbg !664

61:                                               ; preds = %49, %52, %56
  %62 = phi float [ %60, %56 ], [ 0.000000e+00, %52 ], [ 0.000000e+00, %49 ], !dbg !665
  store float %62, ptr %32, align 4, !dbg !665, !tbaa !89
  br i1 %37, label %63, label %76, !dbg !666

63:                                               ; preds = %61
  %64 = mul nsw i32 %51, %7, !dbg !667
  %65 = add i32 %64, %17, !dbg !668
  %66 = icmp ult i32 %65, %5, !dbg !669
  br i1 %66, label %67, label %76, !dbg !666

67:                                               ; preds = %63
  %68 = mul i32 %65, %14, !dbg !670
  %69 = add i32 %68, %13, !dbg !671
  %70 = mul i32 %69, %4, !dbg !671
  %71 = add i32 %70, %22, !dbg !671
  %72 = sext i32 %71 to i64, !dbg !672
  %73 = getelementptr inbounds %struct.__half, ptr %2, i64 %72, !dbg !672
  %74 = load i16, ptr %73, align 2, !dbg !672, !tbaa !50
  %75 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %74) #12, !dbg !673, !srcloc !73
  br label %76, !dbg !675

76:                                               ; preds = %61, %63, %67
  %77 = phi float [ %75, %67 ], [ 0.000000e+00, %63 ], [ 0.000000e+00, %61 ], !dbg !665
  store float %77, ptr %38, align 4, !dbg !665, !tbaa !89
  tail call void @llvm.nvvm.barrier0(), !dbg !676
  br i1 %39, label %78, label %99, !dbg !677

78:                                               ; preds = %76
  %79 = mul nuw nsw i32 %51, %7
  br i1 %41, label %80, label %103, !dbg !677

80:                                               ; preds = %138, %78
  %81 = phi float [ poison, %78 ], [ %139, %138 ]
  %82 = phi float [ %50, %78 ], [ %139, %138 ]
  %83 = phi i32 [ 0, %78 ], [ %140, %138 ]
  br i1 %43, label %99, label %84, !dbg !678

84:                                               ; preds = %80
  %85 = add nuw nsw i32 %83, %79, !dbg !679
  %86 = icmp slt i32 %85, %5, !dbg !678
  br i1 %86, label %87, label %99, !dbg !678

87:                                               ; preds = %84
  %88 = add i32 %83, %29, !dbg !680
  %89 = zext i32 %88 to i64, !dbg !681
  %90 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %89, !dbg !681
  %91 = load float, ptr %90, align 4, !dbg !681, !tbaa !89
  %92 = mul nuw nsw i32 %83, %7, !dbg !682
  %93 = add nuw i32 %92, %21, !dbg !683
  %94 = zext i32 %93 to i64, !dbg !684
  %95 = getelementptr inbounds nuw float, ptr %11, i64 %94, !dbg !684
  %96 = load float, ptr %95, align 4, !dbg !684, !tbaa !89
  %97 = fmul contract float %91, %96, !dbg !685
  %98 = fadd contract float %82, %97, !dbg !686
  br label %99, !dbg !687

99:                                               ; preds = %80, %87, %84, %76
  %100 = phi float [ %50, %76 ], [ %81, %80 ], [ %98, %87 ], [ %82, %84 ], !dbg !665
  tail call void @llvm.nvvm.barrier0(), !dbg !688
  %101 = add nuw nsw i32 %51, 1, !dbg !689
  %102 = icmp eq i32 %101, %25, !dbg !654
  br i1 %102, label %44, label %49, !dbg !655, !llvm.loop !690

103:                                              ; preds = %78, %138
  %104 = phi float [ %139, %138 ], [ %50, %78 ]
  %105 = phi i32 [ %140, %138 ], [ 0, %78 ]
  %106 = phi i32 [ %141, %138 ], [ 0, %78 ]
  %107 = add nuw nsw i32 %105, %79, !dbg !679
  %108 = icmp slt i32 %107, %5, !dbg !678
  br i1 %108, label %109, label %121, !dbg !678

109:                                              ; preds = %103
  %110 = add i32 %105, %29, !dbg !680
  %111 = zext i32 %110 to i64, !dbg !681
  %112 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %111, !dbg !681
  %113 = load float, ptr %112, align 4, !dbg !681, !tbaa !89
  %114 = mul nuw nsw i32 %105, %7, !dbg !682
  %115 = add nuw i32 %114, %21, !dbg !683
  %116 = zext i32 %115 to i64, !dbg !684
  %117 = getelementptr inbounds nuw float, ptr %11, i64 %116, !dbg !684
  %118 = load float, ptr %117, align 4, !dbg !684, !tbaa !89
  %119 = fmul contract float %113, %118, !dbg !685
  %120 = fadd contract float %104, %119, !dbg !686
  br label %121, !dbg !687

121:                                              ; preds = %103, %109
  %122 = phi float [ %120, %109 ], [ %104, %103 ], !dbg !665
  %123 = or disjoint i32 %105, 1, !dbg !692
  %124 = add nuw nsw i32 %123, %79, !dbg !679
  %125 = icmp slt i32 %124, %5, !dbg !678
  br i1 %125, label %126, label %138, !dbg !678

126:                                              ; preds = %121
  %127 = add i32 %123, %29, !dbg !680
  %128 = zext i32 %127 to i64, !dbg !681
  %129 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @shared_mem to ptr), i64 %128, !dbg !681
  %130 = load float, ptr %129, align 4, !dbg !681, !tbaa !89
  %131 = mul nuw nsw i32 %123, %7, !dbg !682
  %132 = add nuw i32 %131, %21, !dbg !683
  %133 = zext i32 %132 to i64, !dbg !684
  %134 = getelementptr inbounds nuw float, ptr %11, i64 %133, !dbg !684
  %135 = load float, ptr %134, align 4, !dbg !684, !tbaa !89
  %136 = fmul contract float %130, %135, !dbg !685
  %137 = fadd contract float %122, %136, !dbg !686
  br label %138, !dbg !687

138:                                              ; preds = %126, %121
  %139 = phi float [ %137, %126 ], [ %122, %121 ], !dbg !665
  %140 = add nuw nsw i32 %105, 2, !dbg !692
  %141 = add i32 %106, 2, !dbg !677
  %142 = icmp eq i32 %141, %42, !dbg !677
  br i1 %142, label %80, label %103, !dbg !677, !llvm.loop !693

143:                                              ; preds = %44
  %144 = mul nsw i32 %18, %6
  %145 = add i32 %144, %12
  %146 = mul i32 %145, %4
  %147 = add nsw i32 %146, %22
  %148 = sext i32 %147 to i64
  %149 = getelementptr inbounds %struct.__half, ptr %0, i64 %148
  %150 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %45) #12, !dbg !695, !srcloc !127
  store i16 %150, ptr %149, align 2, !dbg !697, !tbaa !50
  br label %151, !dbg !698

151:                                              ; preds = %143, %44
  ret void, !dbg !699
}

; Function Attrs: convergent mustprogress norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21kernel_compute_swigluP6__halfS0_S0_ii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #4 !dbg !700 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !701
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !703
  %8 = mul i32 %6, %7, !dbg !705
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !706
  %10 = add i32 %8, %9, !dbg !708
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !709
  %12 = icmp slt i32 %11, %4, !dbg !711
  %13 = icmp slt i32 %10, %3
  %14 = and i1 %13, %12, !dbg !711
  br i1 %14, label %15, label %43, !dbg !711

15:                                               ; preds = %5
  %16 = mul nsw i32 %3, %11, !dbg !712
  %17 = add nsw i32 %16, %10, !dbg !713
  %18 = sext i32 %17 to i64, !dbg !714
  %19 = getelementptr inbounds %struct.__half, ptr %1, i64 %18, !dbg !714
  %20 = load i16, ptr %19, align 2, !dbg !714, !tbaa !50
  %21 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %20) #12, !dbg !715, !srcloc !73
  %22 = getelementptr inbounds %struct.__half, ptr %2, i64 %18, !dbg !717
  %23 = load i16, ptr %22, align 2, !dbg !717, !tbaa !50
  %24 = tail call contract noundef float asm "{  cvt.f32.f16 $0, $1;}\0A", "=f,h"(i16 %23) #12, !dbg !718, !srcloc !73
  %25 = fneg contract float %21, !dbg !720
  %26 = tail call float @llvm.fma.f32(float %25, float 0x3F777313A0000000, float 5.000000e-01), !dbg !722
  %27 = tail call float @llvm.nvvm.saturate.f(float %26) #13, !dbg !722
  %28 = tail call float @llvm.nvvm.fma.rm.f(float %27, float 2.520000e+02, float 0x4168000020000000) #13, !dbg !722
  %29 = fadd float %28, 0xC168000FE0000000, !dbg !722
  %30 = fneg float %29, !dbg !722
  %31 = tail call float @llvm.fma.f32(float %25, float 0x3FF7154760000000, float %30), !dbg !722
  %32 = tail call float @llvm.fma.f32(float %25, float 0x3E54AE0C00000000, float %31), !dbg !722
  %33 = bitcast float %28 to i32, !dbg !722
  %34 = shl i32 %33, 23, !dbg !722
  %35 = bitcast i32 %34 to float, !dbg !722
  %36 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %32) #13, !dbg !722
  %37 = fmul float %36, %35, !dbg !722
  %38 = fadd contract float %37, 1.000000e+00, !dbg !724
  %39 = fdiv contract float %21, %38, !dbg !725
  %40 = fmul contract float %24, %39, !dbg !726
  %41 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %40) #12, !dbg !727, !srcloc !127
  %42 = getelementptr inbounds %struct.__half, ptr %0, i64 %18, !dbg !729
  store i16 %41, ptr %42, align 2, !dbg !730, !tbaa !50
  br label %43

43:                                               ; preds = %5, %15
  ret void, !dbg !731
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #8

; Function Attrs: convergent nocallback nounwind memory(inaccessiblemem: readwrite)
declare float @llvm.nvvm.shfl.sync.down.f32(i32, float, i32, i32) #9

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.z() #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #10

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.f2i.rn(float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.mul.rn.f(float, float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.saturate.f(float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rm.f(float, float, float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #10

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.add.rn.f(float, float) #8

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.round.f(float) #8

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.maxnum.f32(float, float) #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umax.i32(i32, i32) #11

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { convergent nocallback nounwind }
attributes #4 = { convergent mustprogress norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #5 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #7 = { convergent norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #9 = { convergent nocallback nounwind memory(inaccessiblemem: readwrite) }
attributes #10 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #11 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { convergent nounwind memory(none) }
attributes #13 = { nounwind }
attributes #14 = { nounwind memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17}
!llvm.ident = !{!18, !19}
!nvvmir.version = !{!20}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "src/inference/inference.cu", directory: "/home/john/nvidia/llama3.cu")
!8 = !{ptr @_Z27kernel_tokens_to_embeddingsP6__halfPiS0_i}
!9 = !{ptr @_Z23kernel_compute_rms_normP6__halfS0_i}
!10 = !{ptr @_Z15kernel_add_normP6__halfS0_i}
!11 = !{ptr @_Z26kernel_standard_tiled_gemmP6__halfS0_S0_iiii}
!12 = !{ptr @_Z37kernel_standard_tiled_gemm_ffn_swigluP6__halfS0_S0_S0_iiii}
!13 = !{ptr @_Z19kernel_rope_scalingP6__halfii}
!14 = !{ptr @_Z55kernel_compute_masked_gmq_attention_scores_tiled_matmulPfP6__halfS1_iiiii}
!15 = !{ptr @_Z22kernel_masking_softmaxPfi}
!16 = !{ptr @_Z63kernel_compute_resolved_value_from_attention_score_tiled_matmulP6__halfPfS0_iiiii}
!17 = !{ptr @_Z21kernel_compute_swigluP6__halfS0_S0_ii}
!18 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!19 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!20 = !{i32 2, i32 0}
!21 = distinct !DISubprogram(name: "kernel_tokens_to_embeddings", scope: !7, file: !7, line: 208, type: !22, scopeLine: 208, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = !DISubroutineType(types: !23)
!23 = !{}
!24 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !27)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !26, file: !26, line: 66, type: !22, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!27 = distinct !DILocation(line: 209, column: 15, scope: !21)
!28 = !DILocation(line: 79, column: 3, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !26, file: !26, line: 79, type: !22, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!30 = distinct !DILocation(line: 209, column: 28, scope: !21)
!31 = !DILocation(line: 209, column: 26, scope: !21)
!32 = !DILocation(line: 53, column: 3, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !26, file: !26, line: 53, type: !22, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!34 = distinct !DILocation(line: 209, column: 41, scope: !21)
!35 = !DILocation(line: 209, column: 39, scope: !21)
!36 = !DILocation(line: 211, column: 37, scope: !21)
!37 = !DILocation(line: 213, column: 13, scope: !21)
!38 = !DILocation(line: 215, column: 25, scope: !21)
!39 = !DILocation(line: 216, column: 25, scope: !21)
!40 = !DILocation(line: 219, column: 16, scope: !21)
!41 = !{!42, !42, i64 0}
!42 = !{!"int", !43, i64 0}
!43 = !{!"omnipotent char", !44, i64 0}
!44 = !{!"Simple C++ TBAA"}
!45 = !DILocation(line: 219, column: 38, scope: !21)
!46 = !DILocation(line: 219, column: 46, scope: !21)
!47 = !DILocation(line: 219, column: 9, scope: !21)
!48 = !DILocation(line: 218, column: 5, scope: !21)
!49 = !DILocation(line: 218, column: 39, scope: !21)
!50 = !{!51, !51, i64 0}
!51 = !{!"short", !43, i64 0}
!52 = !DILocation(line: 222, column: 1, scope: !21)
!53 = distinct !DISubprogram(name: "kernel_compute_rms_norm", scope: !7, file: !7, line: 291, type: !22, scopeLine: 291, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!54 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !55)
!55 = distinct !DILocation(line: 294, column: 21, scope: !53)
!56 = !DILocation(line: 54, column: 3, scope: !57, inlinedAt: !58)
!57 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !26, file: !26, line: 54, type: !22, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!58 = distinct !DILocation(line: 295, column: 24, scope: !53)
!59 = !DILocation(line: 79, column: 3, scope: !29, inlinedAt: !60)
!60 = distinct !DILocation(line: 295, column: 38, scope: !53)
!61 = !DILocation(line: 295, column: 36, scope: !53)
!62 = !DILocation(line: 53, column: 3, scope: !33, inlinedAt: !63)
!63 = distinct !DILocation(line: 295, column: 51, scope: !53)
!64 = !DILocation(line: 295, column: 49, scope: !53)
!65 = !DILocation(line: 297, column: 19, scope: !53)
!66 = !DILocation(line: 307, column: 45, scope: !53)
!67 = !DILocation(line: 307, column: 52, scope: !53)
!68 = !DILocation(line: 307, column: 20, scope: !53)
!69 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !72)
!70 = distinct !DISubprogram(name: "__half2float", scope: !71, file: !71, line: 705, type: !22, scopeLine: 706, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!71 = !DIFile(filename: "/opt/cuda/include/cuda_fp16.hpp", directory: "")
!72 = distinct !DILocation(line: 308, column: 32, scope: !53)
!73 = !{i64 2156907311}
!74 = !DILocation(line: 308, column: 53, scope: !53)
!75 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !76)
!76 = distinct !DILocation(line: 309, column: 32, scope: !53)
!77 = !DILocation(line: 309, column: 53, scope: !53)
!78 = !DILocation(line: 308, column: 76, scope: !53)
!79 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !80)
!80 = distinct !DILocation(line: 310, column: 32, scope: !53)
!81 = !DILocation(line: 310, column: 53, scope: !53)
!82 = !DILocation(line: 309, column: 76, scope: !53)
!83 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !84)
!84 = distinct !DILocation(line: 311, column: 32, scope: !53)
!85 = !DILocation(line: 311, column: 53, scope: !53)
!86 = !DILocation(line: 310, column: 76, scope: !53)
!87 = !DILocation(line: 308, column: 5, scope: !53)
!88 = !DILocation(line: 308, column: 30, scope: !53)
!89 = !{!90, !90, i64 0}
!90 = !{!"float", !43, i64 0}
!91 = !DILocation(line: 312, column: 5, scope: !53)
!92 = !DILocation(line: 320, column: 26, scope: !53)
!93 = !DILocation(line: 321, column: 41, scope: !53)
!94 = !DILocation(line: 321, column: 38, scope: !53)
!95 = !DILocation(line: 322, column: 9, scope: !53)
!96 = !DILocation(line: 323, column: 9, scope: !53)
!97 = !DILocation(line: 336, column: 22, scope: !53)
!98 = !DILocation(line: 337, column: 21, scope: !53)
!99 = !DILocation(line: 179, column: 1, scope: !100, inlinedAt: !102)
!100 = distinct !DISubprogram(name: "__shfl_down_sync", scope: !101, file: !101, line: 179, type: !22, scopeLine: 179, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!101 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_intrinsics.h", directory: "/home/john")
!102 = distinct !DILocation(line: 339, column: 20, scope: !53)
!103 = !DILocation(line: 339, column: 17, scope: !53)
!104 = !DILocation(line: 341, column: 26, scope: !53)
!105 = !DILocation(line: 341, column: 46, scope: !53)
!106 = !DILocation(line: 341, column: 32, scope: !53)
!107 = !DILocation(line: 343, column: 5, scope: !53)
!108 = !DILocation(line: 349, column: 31, scope: !53)
!109 = !DILocation(line: 349, column: 45, scope: !53)
!110 = !DILocation(line: 349, column: 30, scope: !53)
!111 = !DILocation(line: 349, column: 28, scope: !53)
!112 = !DILocation(line: 349, column: 23, scope: !53)
!113 = !DILocation(line: 318, column: 44, scope: !114, inlinedAt: !116)
!114 = distinct !DISubprogram(name: "sqrtf", scope: !115, file: !115, line: 318, type: !22, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!115 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!116 = distinct !DILocation(line: 349, column: 17, scope: !53)
!117 = !DILocation(line: 350, column: 25, scope: !53)
!118 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !119)
!119 = distinct !DILocation(line: 353, column: 27, scope: !53)
!120 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !121)
!121 = distinct !DILocation(line: 353, column: 50, scope: !53)
!122 = !DILocation(line: 353, column: 48, scope: !53)
!123 = !DILocation(line: 353, column: 76, scope: !53)
!124 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !126)
!125 = distinct !DISubprogram(name: "__float2half", scope: !71, file: !71, line: 546, type: !22, scopeLine: 547, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!126 = distinct !DILocation(line: 353, column: 14, scope: !53)
!127 = !{i64 2156842571}
!128 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !129)
!129 = distinct !DILocation(line: 354, column: 27, scope: !53)
!130 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !131)
!131 = distinct !DILocation(line: 354, column: 50, scope: !53)
!132 = !DILocation(line: 354, column: 48, scope: !53)
!133 = !DILocation(line: 354, column: 76, scope: !53)
!134 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !135)
!135 = distinct !DILocation(line: 354, column: 14, scope: !53)
!136 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !137)
!137 = distinct !DILocation(line: 355, column: 27, scope: !53)
!138 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !139)
!139 = distinct !DILocation(line: 355, column: 50, scope: !53)
!140 = !DILocation(line: 355, column: 48, scope: !53)
!141 = !DILocation(line: 355, column: 76, scope: !53)
!142 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !143)
!143 = distinct !DILocation(line: 355, column: 14, scope: !53)
!144 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !145)
!145 = distinct !DILocation(line: 356, column: 27, scope: !53)
!146 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !147)
!147 = distinct !DILocation(line: 356, column: 50, scope: !53)
!148 = !DILocation(line: 356, column: 48, scope: !53)
!149 = !DILocation(line: 356, column: 76, scope: !53)
!150 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !151)
!151 = distinct !DILocation(line: 356, column: 14, scope: !53)
!152 = !DILocation(line: 358, column: 53, scope: !53)
!153 = !DILocation(line: 361, column: 1, scope: !53)
!154 = distinct !DISubprogram(name: "kernel_add_norm", scope: !7, file: !7, line: 374, type: !22, scopeLine: 374, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!155 = !DILocation(line: 67, column: 3, scope: !156, inlinedAt: !157)
!156 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !26, file: !26, line: 67, type: !22, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!157 = distinct !DILocation(line: 375, column: 21, scope: !154)
!158 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !159)
!159 = distinct !DILocation(line: 376, column: 21, scope: !154)
!160 = !DILocation(line: 79, column: 3, scope: !29, inlinedAt: !161)
!161 = distinct !DILocation(line: 376, column: 34, scope: !154)
!162 = !DILocation(line: 376, column: 32, scope: !154)
!163 = !DILocation(line: 53, column: 3, scope: !33, inlinedAt: !164)
!164 = distinct !DILocation(line: 376, column: 47, scope: !154)
!165 = !DILocation(line: 376, column: 45, scope: !154)
!166 = !DILocation(line: 378, column: 19, scope: !154)
!167 = !DILocation(line: 381, column: 28, scope: !154)
!168 = !DILocation(line: 381, column: 35, scope: !154)
!169 = !DILocation(line: 382, column: 28, scope: !154)
!170 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !171)
!171 = distinct !DILocation(line: 382, column: 15, scope: !154)
!172 = !DILocation(line: 383, column: 28, scope: !154)
!173 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !174)
!174 = distinct !DILocation(line: 383, column: 15, scope: !154)
!175 = !DILocation(line: 384, column: 32, scope: !154)
!176 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !177)
!177 = distinct !DILocation(line: 384, column: 17, scope: !154)
!178 = !DILocation(line: 384, column: 15, scope: !154)
!179 = !DILocation(line: 387, column: 1, scope: !154)
!180 = distinct !DISubprogram(name: "kernel_standard_tiled_gemm", scope: !7, file: !7, line: 390, type: !22, scopeLine: 391, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!181 = !DILocation(line: 405, column: 46, scope: !180)
!182 = !DILocation(line: 405, column: 34, scope: !180)
!183 = !DILocation(line: 67, column: 3, scope: !156, inlinedAt: !184)
!184 = distinct !DILocation(line: 407, column: 15, scope: !180)
!185 = !DILocation(line: 407, column: 26, scope: !180)
!186 = !DILocation(line: 54, column: 3, scope: !57, inlinedAt: !187)
!187 = distinct !DILocation(line: 407, column: 40, scope: !180)
!188 = !DILocation(line: 407, column: 38, scope: !180)
!189 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !190)
!190 = distinct !DILocation(line: 408, column: 15, scope: !180)
!191 = !DILocation(line: 408, column: 26, scope: !180)
!192 = !DILocation(line: 53, column: 3, scope: !33, inlinedAt: !193)
!193 = distinct !DILocation(line: 408, column: 40, scope: !180)
!194 = !DILocation(line: 408, column: 38, scope: !180)
!195 = !DILocation(line: 414, column: 22, scope: !180)
!196 = !DILocation(line: 414, column: 27, scope: !180)
!197 = !DILocation(line: 415, column: 23, scope: !180)
!198 = !DILocation(line: 415, column: 5, scope: !180)
!199 = !DILocation(line: 410, column: 52, scope: !180)
!200 = !DILocation(line: 413, column: 11, scope: !180)
!201 = !DILocation(line: 441, column: 13, scope: !180)
!202 = !DILocation(line: 441, column: 17, scope: !180)
!203 = !DILocation(line: 417, column: 17, scope: !180)
!204 = !DILocation(line: 418, column: 43, scope: !180)
!205 = !DILocation(line: 418, column: 55, scope: !180)
!206 = !DILocation(line: 419, column: 62, scope: !180)
!207 = !DILocation(line: 274, column: 1, scope: !208, inlinedAt: !209)
!208 = distinct !DISubprogram(name: "operator=", scope: !71, file: !71, line: 273, type: !22, scopeLine: 273, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!209 = distinct !DILocation(line: 419, column: 60, scope: !180)
!210 = !DILocation(line: 420, column: 9, scope: !180)
!211 = !DILocation(line: 631, column: 1, scope: !212, inlinedAt: !213)
!212 = distinct !DISubprogram(name: "__float2half2_rn", scope: !71, file: !71, line: 628, type: !22, scopeLine: 629, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!213 = distinct !DILocation(line: 421, column: 62, scope: !180)
!214 = !{i64 2156885843, i64 2156885872, i64 2156885910}
!215 = !DILocation(line: 0, scope: !180)
!216 = !DILocation(line: 425, column: 17, scope: !180)
!217 = !DILocation(line: 426, column: 57, scope: !180)
!218 = !DILocation(line: 426, column: 69, scope: !180)
!219 = !DILocation(line: 427, column: 62, scope: !180)
!220 = !DILocation(line: 274, column: 1, scope: !208, inlinedAt: !221)
!221 = distinct !DILocation(line: 427, column: 60, scope: !180)
!222 = !DILocation(line: 428, column: 9, scope: !180)
!223 = !DILocation(line: 631, column: 1, scope: !212, inlinedAt: !224)
!224 = distinct !DILocation(line: 429, column: 62, scope: !180)
!225 = !DILocation(line: 431, column: 9, scope: !180)
!226 = !DILocation(line: 433, column: 9, scope: !180)
!227 = !DILocation(line: 437, column: 9, scope: !180)
!228 = !DILocation(line: 415, column: 64, scope: !180)
!229 = distinct !{!229, !198, !230, !231}
!230 = !DILocation(line: 438, column: 5, scope: !180)
!231 = !{!"llvm.loop.mustprogress"}
!232 = !DILocation(line: 434, column: 78, scope: !180)
!233 = !DILocation(line: 434, column: 46, scope: !180)
!234 = !DILocation(line: 5122, column: 1, scope: !235, inlinedAt: !237)
!235 = distinct !DISubprogram(name: "__half2", scope: !236, file: !236, line: 5121, type: !22, scopeLine: 5121, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!236 = !DIFile(filename: "/opt/cuda/include/cuda_fp16.h", directory: "")
!237 = distinct !DILocation(line: 5121, column: 53, scope: !238, inlinedAt: !239)
!238 = distinct !DISubprogram(name: "__half2", scope: !236, file: !236, line: 5121, type: !22, scopeLine: 5121, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!239 = distinct !DILocation(line: 434, column: 46, scope: !180)
!240 = !DILocation(line: 1492, column: 1, scope: !241, inlinedAt: !242)
!241 = distinct !DISubprogram(name: "__low2half", scope: !71, file: !71, line: 1489, type: !22, scopeLine: 1490, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!242 = distinct !DILocation(line: 434, column: 35, scope: !180)
!243 = !{i64 2157269731, i64 2157269765, i64 2157269802}
!244 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !245)
!245 = distinct !DILocation(line: 434, column: 22, scope: !180)
!246 = !DILocation(line: 434, column: 121, scope: !180)
!247 = !DILocation(line: 434, column: 133, scope: !180)
!248 = !DILocation(line: 434, column: 111, scope: !180)
!249 = !DILocation(line: 5122, column: 1, scope: !235, inlinedAt: !250)
!250 = distinct !DILocation(line: 5121, column: 53, scope: !238, inlinedAt: !251)
!251 = distinct !DILocation(line: 434, column: 111, scope: !180)
!252 = !DILocation(line: 1492, column: 1, scope: !241, inlinedAt: !253)
!253 = distinct !DILocation(line: 434, column: 100, scope: !180)
!254 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !255)
!255 = distinct !DILocation(line: 434, column: 87, scope: !180)
!256 = !DILocation(line: 434, column: 85, scope: !180)
!257 = !DILocation(line: 434, column: 19, scope: !180)
!258 = !DILocation(line: 1543, column: 1, scope: !259, inlinedAt: !260)
!259 = distinct !DISubprogram(name: "__high2half", scope: !71, file: !71, line: 1540, type: !22, scopeLine: 1541, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!260 = distinct !DILocation(line: 435, column: 35, scope: !180)
!261 = !{i64 2157306165, i64 2157306199, i64 2157306236}
!262 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !263)
!263 = distinct !DILocation(line: 435, column: 22, scope: !180)
!264 = !DILocation(line: 1543, column: 1, scope: !259, inlinedAt: !265)
!265 = distinct !DILocation(line: 435, column: 101, scope: !180)
!266 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !267)
!267 = distinct !DILocation(line: 435, column: 88, scope: !180)
!268 = !DILocation(line: 435, column: 86, scope: !180)
!269 = !DILocation(line: 435, column: 19, scope: !180)
!270 = !DILocation(line: 433, column: 40, scope: !180)
!271 = !DILocation(line: 433, column: 27, scope: !180)
!272 = distinct !{!272, !226, !273, !231}
!273 = !DILocation(line: 436, column: 9, scope: !180)
!274 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !275)
!275 = distinct !DILocation(line: 442, column: 28, scope: !180)
!276 = !DILocation(line: 442, column: 26, scope: !180)
!277 = !DILocation(line: 443, column: 5, scope: !180)
!278 = !DILocation(line: 446, column: 1, scope: !180)
!279 = distinct !DISubprogram(name: "SiLU", scope: !7, file: !7, line: 448, type: !22, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!280 = !DILocation(line: 449, column: 26, scope: !279)
!281 = !DILocation(line: 113, column: 43, scope: !282, inlinedAt: !283)
!282 = distinct !DISubprogram(name: "expf", scope: !115, file: !115, line: 113, type: !22, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!283 = distinct !DILocation(line: 449, column: 21, scope: !279)
!284 = !DILocation(line: 449, column: 19, scope: !279)
!285 = !DILocation(line: 449, column: 14, scope: !279)
!286 = !DILocation(line: 449, column: 5, scope: !279)
!287 = distinct !DISubprogram(name: "kernel_standard_tiled_gemm_ffn_swiglu", scope: !7, file: !7, line: 452, type: !22, scopeLine: 453, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!288 = !DILocation(line: 467, column: 47, scope: !287)
!289 = !DILocation(line: 467, column: 35, scope: !287)
!290 = !DILocation(line: 468, column: 41, scope: !287)
!291 = !DILocation(line: 468, column: 53, scope: !287)
!292 = !DILocation(line: 468, column: 37, scope: !287)
!293 = !DILocation(line: 67, column: 3, scope: !156, inlinedAt: !294)
!294 = distinct !DILocation(line: 470, column: 15, scope: !287)
!295 = !DILocation(line: 470, column: 26, scope: !287)
!296 = !DILocation(line: 54, column: 3, scope: !57, inlinedAt: !297)
!297 = distinct !DILocation(line: 470, column: 40, scope: !287)
!298 = !DILocation(line: 470, column: 38, scope: !287)
!299 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !300)
!300 = distinct !DILocation(line: 471, column: 15, scope: !287)
!301 = !DILocation(line: 471, column: 26, scope: !287)
!302 = !DILocation(line: 53, column: 3, scope: !33, inlinedAt: !303)
!303 = distinct !DILocation(line: 471, column: 40, scope: !287)
!304 = !DILocation(line: 471, column: 38, scope: !287)
!305 = !DILocation(line: 478, column: 22, scope: !287)
!306 = !DILocation(line: 478, column: 27, scope: !287)
!307 = !DILocation(line: 479, column: 23, scope: !287)
!308 = !DILocation(line: 479, column: 5, scope: !287)
!309 = !DILocation(line: 473, column: 52, scope: !287)
!310 = !DILocation(line: 477, column: 11, scope: !287)
!311 = !DILocation(line: 476, column: 11, scope: !287)
!312 = !DILocation(line: 511, column: 13, scope: !287)
!313 = !DILocation(line: 511, column: 17, scope: !287)
!314 = !DILocation(line: 481, column: 17, scope: !287)
!315 = !DILocation(line: 482, column: 43, scope: !287)
!316 = !DILocation(line: 482, column: 55, scope: !287)
!317 = !DILocation(line: 483, column: 62, scope: !287)
!318 = !DILocation(line: 274, column: 1, scope: !208, inlinedAt: !319)
!319 = distinct !DILocation(line: 483, column: 60, scope: !287)
!320 = !DILocation(line: 484, column: 9, scope: !287)
!321 = !DILocation(line: 631, column: 1, scope: !212, inlinedAt: !322)
!322 = distinct !DILocation(line: 485, column: 62, scope: !287)
!323 = !DILocation(line: 0, scope: !287)
!324 = !DILocation(line: 489, column: 17, scope: !287)
!325 = !DILocation(line: 490, column: 57, scope: !287)
!326 = !DILocation(line: 490, column: 69, scope: !287)
!327 = !DILocation(line: 492, column: 63, scope: !287)
!328 = !DILocation(line: 274, column: 1, scope: !208, inlinedAt: !329)
!329 = distinct !DILocation(line: 492, column: 61, scope: !287)
!330 = !DILocation(line: 493, column: 65, scope: !287)
!331 = !DILocation(line: 274, column: 1, scope: !208, inlinedAt: !332)
!332 = distinct !DILocation(line: 493, column: 63, scope: !287)
!333 = !DILocation(line: 494, column: 9, scope: !287)
!334 = !DILocation(line: 631, column: 1, scope: !212, inlinedAt: !335)
!335 = distinct !DILocation(line: 495, column: 63, scope: !287)
!336 = !DILocation(line: 264, column: 1, scope: !337, inlinedAt: !338)
!337 = distinct !DISubprogram(name: "operator=", scope: !71, file: !71, line: 263, type: !22, scopeLine: 263, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!338 = distinct !DILocation(line: 495, column: 61, scope: !287)
!339 = !DILocation(line: 498, column: 9, scope: !287)
!340 = !DILocation(line: 500, column: 9, scope: !287)
!341 = !DILocation(line: 507, column: 9, scope: !287)
!342 = !DILocation(line: 479, column: 64, scope: !287)
!343 = distinct !{!343, !308, !344, !231}
!344 = !DILocation(line: 508, column: 5, scope: !287)
!345 = !DILocation(line: 501, column: 81, scope: !287)
!346 = !DILocation(line: 501, column: 49, scope: !287)
!347 = !DILocation(line: 5122, column: 1, scope: !235, inlinedAt: !348)
!348 = distinct !DILocation(line: 5121, column: 53, scope: !238, inlinedAt: !349)
!349 = distinct !DILocation(line: 501, column: 49, scope: !287)
!350 = !DILocation(line: 1492, column: 1, scope: !241, inlinedAt: !351)
!351 = distinct !DILocation(line: 501, column: 38, scope: !287)
!352 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !353)
!353 = distinct !DILocation(line: 501, column: 25, scope: !287)
!354 = !DILocation(line: 501, column: 125, scope: !287)
!355 = !DILocation(line: 501, column: 137, scope: !287)
!356 = !DILocation(line: 501, column: 114, scope: !287)
!357 = !DILocation(line: 5122, column: 1, scope: !235, inlinedAt: !358)
!358 = distinct !DILocation(line: 5121, column: 53, scope: !238, inlinedAt: !359)
!359 = distinct !DILocation(line: 501, column: 114, scope: !287)
!360 = !DILocation(line: 1492, column: 1, scope: !241, inlinedAt: !361)
!361 = distinct !DILocation(line: 501, column: 103, scope: !287)
!362 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !363)
!363 = distinct !DILocation(line: 501, column: 90, scope: !287)
!364 = !DILocation(line: 501, column: 88, scope: !287)
!365 = !DILocation(line: 501, column: 22, scope: !287)
!366 = !DILocation(line: 1543, column: 1, scope: !259, inlinedAt: !367)
!367 = distinct !DILocation(line: 502, column: 38, scope: !287)
!368 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !369)
!369 = distinct !DILocation(line: 502, column: 25, scope: !287)
!370 = !DILocation(line: 1543, column: 1, scope: !259, inlinedAt: !371)
!371 = distinct !DILocation(line: 502, column: 104, scope: !287)
!372 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !373)
!373 = distinct !DILocation(line: 502, column: 91, scope: !287)
!374 = !DILocation(line: 502, column: 89, scope: !287)
!375 = !DILocation(line: 502, column: 22, scope: !287)
!376 = !DILocation(line: 504, column: 116, scope: !287)
!377 = !DILocation(line: 5122, column: 1, scope: !235, inlinedAt: !378)
!378 = distinct !DILocation(line: 5121, column: 53, scope: !238, inlinedAt: !379)
!379 = distinct !DILocation(line: 504, column: 116, scope: !287)
!380 = !DILocation(line: 1492, column: 1, scope: !241, inlinedAt: !381)
!381 = distinct !DILocation(line: 504, column: 105, scope: !287)
!382 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !383)
!383 = distinct !DILocation(line: 504, column: 92, scope: !287)
!384 = !DILocation(line: 504, column: 90, scope: !287)
!385 = !DILocation(line: 504, column: 24, scope: !287)
!386 = !DILocation(line: 1543, column: 1, scope: !259, inlinedAt: !387)
!387 = distinct !DILocation(line: 505, column: 106, scope: !287)
!388 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !389)
!389 = distinct !DILocation(line: 505, column: 93, scope: !287)
!390 = !DILocation(line: 505, column: 91, scope: !287)
!391 = !DILocation(line: 505, column: 24, scope: !287)
!392 = !DILocation(line: 500, column: 40, scope: !287)
!393 = !DILocation(line: 500, column: 27, scope: !287)
!394 = distinct !{!394, !340, !395, !231}
!395 = !DILocation(line: 506, column: 9, scope: !287)
!396 = !DILocation(line: 449, column: 26, scope: !279, inlinedAt: !397)
!397 = distinct !DILocation(line: 512, column: 41, scope: !287)
!398 = !DILocation(line: 113, column: 43, scope: !282, inlinedAt: !399)
!399 = distinct !DILocation(line: 449, column: 21, scope: !279, inlinedAt: !397)
!400 = !DILocation(line: 449, column: 19, scope: !279, inlinedAt: !397)
!401 = !DILocation(line: 449, column: 14, scope: !279, inlinedAt: !397)
!402 = !DILocation(line: 512, column: 58, scope: !287)
!403 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !404)
!404 = distinct !DILocation(line: 512, column: 28, scope: !287)
!405 = !DILocation(line: 512, column: 15, scope: !287)
!406 = !DILocation(line: 512, column: 19, scope: !287)
!407 = !DILocation(line: 512, column: 9, scope: !287)
!408 = !DILocation(line: 512, column: 26, scope: !287)
!409 = !DILocation(line: 513, column: 5, scope: !287)
!410 = !DILocation(line: 516, column: 1, scope: !287)
!411 = distinct !DISubprogram(name: "kernel_rope_scaling", scope: !7, file: !7, line: 633, type: !22, scopeLine: 633, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!412 = !DILocation(line: 67, column: 3, scope: !156, inlinedAt: !413)
!413 = distinct !DILocation(line: 644, column: 21, scope: !411)
!414 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !415)
!415 = distinct !DILocation(line: 645, column: 21, scope: !411)
!416 = !DILocation(line: 79, column: 3, scope: !29, inlinedAt: !417)
!417 = distinct !DILocation(line: 645, column: 34, scope: !411)
!418 = !DILocation(line: 645, column: 32, scope: !411)
!419 = !DILocation(line: 53, column: 3, scope: !33, inlinedAt: !420)
!420 = distinct !DILocation(line: 645, column: 47, scope: !411)
!421 = !DILocation(line: 645, column: 45, scope: !411)
!422 = !DILocation(line: 648, column: 19, scope: !411)
!423 = !DILocation(line: 655, column: 45, scope: !411)
!424 = !DILocation(line: 655, column: 70, scope: !411)
!425 = !DILocation(line: 655, column: 22, scope: !411)
!426 = !DILocation(line: 5122, column: 1, scope: !235, inlinedAt: !427)
!427 = distinct !DILocation(line: 5121, column: 53, scope: !238, inlinedAt: !428)
!428 = distinct !DILocation(line: 655, column: 22, scope: !411)
!429 = !DILocation(line: 1492, column: 1, scope: !241, inlinedAt: !430)
!430 = distinct !DILocation(line: 658, column: 21, scope: !411)
!431 = !DILocation(line: 1543, column: 1, scope: !259, inlinedAt: !432)
!432 = distinct !DILocation(line: 659, column: 20, scope: !411)
!433 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !434)
!434 = distinct !DILocation(line: 662, column: 18, scope: !411)
!435 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !436)
!436 = distinct !DILocation(line: 663, column: 17, scope: !411)
!437 = !DILocation(line: 666, column: 66, scope: !411)
!438 = !DILocation(line: 666, column: 55, scope: !411)
!439 = !DILocation(line: 666, column: 46, scope: !411)
!440 = !DILocation(line: 666, column: 72, scope: !411)
!441 = !DILocation(line: 235, column: 54, scope: !442, inlinedAt: !443)
!442 = distinct !DISubprogram(name: "powf", scope: !115, file: !115, line: 235, type: !22, scopeLine: 235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!443 = distinct !DILocation(line: 666, column: 25, scope: !411)
!444 = !{i32 21684}
!445 = !DILocation(line: 666, column: 23, scope: !411)
!446 = !DILocation(line: 667, column: 26, scope: !411)
!447 = !DILocation(line: 667, column: 36, scope: !411)
!448 = !DILocation(line: 88, column: 10, scope: !449, inlinedAt: !450)
!449 = distinct !DISubprogram(name: "cosf", scope: !115, file: !115, line: 87, type: !22, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!450 = distinct !DILocation(line: 670, column: 22, scope: !411)
!451 = !{i32 33516, i32 33520, i32 33565, i32 33610}
!452 = distinct !{!452, !453}
!453 = !{!"llvm.loop.unroll.count", i32 1}
!454 = !DILocation(line: 311, column: 10, scope: !455, inlinedAt: !456)
!455 = distinct !DISubprogram(name: "sinf", scope: !115, file: !115, line: 310, type: !22, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!456 = distinct !DILocation(line: 671, column: 22, scope: !411)
!457 = distinct !{!457, !453}
!458 = !DILocation(line: 674, column: 32, scope: !411)
!459 = !DILocation(line: 674, column: 52, scope: !411)
!460 = !DILocation(line: 674, column: 40, scope: !411)
!461 = !DILocation(line: 675, column: 31, scope: !411)
!462 = !DILocation(line: 675, column: 51, scope: !411)
!463 = !DILocation(line: 675, column: 39, scope: !411)
!464 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !465)
!465 = distinct !DILocation(line: 678, column: 25, scope: !411)
!466 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !467)
!467 = distinct !DILocation(line: 679, column: 24, scope: !411)
!468 = !DILocation(line: 1555, column: 1, scope: !469, inlinedAt: !470)
!469 = distinct !DISubprogram(name: "__halves2half2", scope: !71, file: !71, line: 1552, type: !22, scopeLine: 1553, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!470 = distinct !DILocation(line: 682, column: 25, scope: !411)
!471 = !{i64 2157318307}
!472 = !DILocation(line: 274, column: 1, scope: !208, inlinedAt: !473)
!473 = distinct !DILocation(line: 685, column: 66, scope: !411)
!474 = !DILocation(line: 688, column: 1, scope: !411)
!475 = distinct !DISubprogram(name: "kernel_compute_masked_gmq_attention_scores_tiled_matmul", scope: !7, file: !7, line: 726, type: !22, scopeLine: 728, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!476 = !DILocation(line: 739, column: 46, scope: !475)
!477 = !DILocation(line: 739, column: 33, scope: !475)
!478 = !DILocation(line: 68, column: 3, scope: !479, inlinedAt: !480)
!479 = distinct !DISubprogram(name: "__fetch_builtin_z", scope: !26, file: !26, line: 68, type: !22, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!480 = distinct !DILocation(line: 741, column: 22, scope: !475)
!481 = !DILocation(line: 67, column: 3, scope: !156, inlinedAt: !482)
!482 = distinct !DILocation(line: 745, column: 15, scope: !475)
!483 = !DILocation(line: 745, column: 26, scope: !475)
!484 = !DILocation(line: 54, column: 3, scope: !57, inlinedAt: !485)
!485 = distinct !DILocation(line: 745, column: 40, scope: !475)
!486 = !DILocation(line: 745, column: 38, scope: !475)
!487 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !488)
!488 = distinct !DILocation(line: 746, column: 15, scope: !475)
!489 = !DILocation(line: 746, column: 26, scope: !475)
!490 = !DILocation(line: 53, column: 3, scope: !33, inlinedAt: !491)
!491 = distinct !DILocation(line: 746, column: 40, scope: !475)
!492 = !DILocation(line: 746, column: 38, scope: !475)
!493 = !DILocation(line: 749, column: 23, scope: !475)
!494 = !DILocation(line: 749, column: 5, scope: !475)
!495 = !DILocation(line: 743, column: 27, scope: !475)
!496 = !DILocation(line: 742, column: 34, scope: !475)
!497 = !DILocation(line: 748, column: 11, scope: !475)
!498 = !DILocation(line: 773, column: 13, scope: !475)
!499 = !DILocation(line: 773, column: 17, scope: !475)
!500 = !DILocation(line: 750, column: 21, scope: !475)
!501 = !DILocation(line: 750, column: 27, scope: !475)
!502 = !DILocation(line: 750, column: 39, scope: !475)
!503 = !DILocation(line: 750, column: 54, scope: !475)
!504 = !DILocation(line: 751, column: 79, scope: !475)
!505 = !DILocation(line: 752, column: 75, scope: !475)
!506 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !507)
!507 = distinct !DILocation(line: 752, column: 62, scope: !475)
!508 = !DILocation(line: 753, column: 9, scope: !475)
!509 = !DILocation(line: 0, scope: !475)
!510 = !DILocation(line: 757, column: 21, scope: !475)
!511 = !DILocation(line: 757, column: 27, scope: !475)
!512 = !DILocation(line: 757, column: 39, scope: !475)
!513 = !DILocation(line: 757, column: 54, scope: !475)
!514 = !DILocation(line: 758, column: 82, scope: !475)
!515 = !DILocation(line: 759, column: 75, scope: !475)
!516 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !517)
!517 = distinct !DILocation(line: 759, column: 62, scope: !475)
!518 = !DILocation(line: 760, column: 9, scope: !475)
!519 = !DILocation(line: 763, column: 9, scope: !475)
!520 = !DILocation(line: 766, column: 9, scope: !475)
!521 = !DILocation(line: 767, column: 54, scope: !475)
!522 = !DILocation(line: 767, column: 22, scope: !475)
!523 = !DILocation(line: 767, column: 71, scope: !475)
!524 = !DILocation(line: 767, column: 83, scope: !475)
!525 = !DILocation(line: 767, column: 61, scope: !475)
!526 = !DILocation(line: 767, column: 59, scope: !475)
!527 = !DILocation(line: 767, column: 19, scope: !475)
!528 = !DILocation(line: 769, column: 9, scope: !475)
!529 = !DILocation(line: 749, column: 58, scope: !475)
!530 = distinct !{!530, !494, !531, !231}
!531 = !DILocation(line: 770, column: 5, scope: !475)
!532 = !DILocation(line: 766, column: 40, scope: !475)
!533 = distinct !{!533, !520, !534, !231}
!534 = !DILocation(line: 768, column: 9, scope: !475)
!535 = !DILocation(line: 318, column: 44, scope: !114, inlinedAt: !536)
!536 = distinct !DILocation(line: 774, column: 72, scope: !475)
!537 = !DILocation(line: 774, column: 70, scope: !475)
!538 = !DILocation(line: 774, column: 62, scope: !475)
!539 = !DILocation(line: 775, column: 5, scope: !475)
!540 = !DILocation(line: 778, column: 1, scope: !475)
!541 = distinct !DISubprogram(name: "kernel_masking_softmax", scope: !7, file: !7, line: 780, type: !22, scopeLine: 780, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!542 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !543)
!543 = distinct !DILocation(line: 785, column: 23, scope: !541)
!544 = !DILocation(line: 67, column: 3, scope: !156, inlinedAt: !545)
!545 = distinct !DILocation(line: 786, column: 20, scope: !541)
!546 = !DILocation(line: 788, column: 21, scope: !541)
!547 = !DILocation(line: 794, column: 23, scope: !541)
!548 = !DILocation(line: 794, column: 5, scope: !541)
!549 = !DILocation(line: 0, scope: !541)
!550 = !DILocation(line: 816, column: 5, scope: !541)
!551 = !DILocation(line: 816, column: 25, scope: !541)
!552 = !DILocation(line: 817, column: 5, scope: !541)
!553 = !DILocation(line: 819, column: 46, scope: !541)
!554 = !DILocation(line: 819, column: 5, scope: !541)
!555 = !DILocation(line: 795, column: 25, scope: !541)
!556 = !DILocation(line: 795, column: 38, scope: !541)
!557 = !DILocation(line: 797, column: 25, scope: !541)
!558 = !DILocation(line: 798, column: 29, scope: !541)
!559 = !DILocation(line: 800, column: 75, scope: !541)
!560 = !DILocation(line: 799, column: 31, scope: !541)
!561 = !DILocation(line: 802, column: 17, scope: !541)
!562 = !DILocation(line: 802, column: 34, scope: !541)
!563 = !DILocation(line: 804, column: 27, scope: !541)
!564 = !DILocation(line: 807, column: 13, scope: !541)
!565 = !DILocation(line: 808, column: 17, scope: !541)
!566 = !DILocation(line: 808, column: 34, scope: !541)
!567 = !DILocation(line: 811, column: 13, scope: !541)
!568 = !DILocation(line: 811, column: 30, scope: !541)
!569 = !DILocation(line: 813, column: 9, scope: !541)
!570 = !DILocation(line: 794, column: 69, scope: !541)
!571 = distinct !{!571, !548, !572, !231}
!572 = !DILocation(line: 814, column: 5, scope: !541)
!573 = !DILocation(line: 826, column: 24, scope: !541)
!574 = !DILocation(line: 827, column: 5, scope: !541)
!575 = !DILocation(line: 830, column: 5, scope: !541)
!576 = !DILocation(line: 819, scope: !541)
!577 = !DILocation(line: 820, column: 25, scope: !541)
!578 = !DILocation(line: 821, column: 41, scope: !541)
!579 = !DILocation(line: 821, column: 62, scope: !541)
!580 = !DILocation(line: 136, column: 55, scope: !581, inlinedAt: !582)
!581 = distinct !DISubprogram(name: "fmaxf", scope: !115, file: !115, line: 136, type: !22, scopeLine: 136, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!582 = distinct !DILocation(line: 821, column: 35, scope: !541)
!583 = !DILocation(line: 821, column: 33, scope: !541)
!584 = !DILocation(line: 822, column: 9, scope: !541)
!585 = !DILocation(line: 823, column: 9, scope: !541)
!586 = distinct !{!586, !554, !587, !231}
!587 = !DILocation(line: 824, column: 5, scope: !541)
!588 = !DILocation(line: 849, column: 25, scope: !541)
!589 = !DILocation(line: 850, column: 5, scope: !541)
!590 = !DILocation(line: 852, column: 5, scope: !541)
!591 = !DILocation(line: 831, column: 25, scope: !541)
!592 = !DILocation(line: 831, column: 38, scope: !541)
!593 = !DILocation(line: 833, column: 25, scope: !541)
!594 = !DILocation(line: 834, column: 29, scope: !541)
!595 = !DILocation(line: 836, column: 42, scope: !541)
!596 = !DILocation(line: 836, column: 59, scope: !541)
!597 = !DILocation(line: 113, column: 43, scope: !282, inlinedAt: !598)
!598 = distinct !DILocation(line: 837, column: 35, scope: !541)
!599 = !DILocation(line: 838, column: 34, scope: !541)
!600 = !DILocation(line: 839, column: 25, scope: !541)
!601 = !DILocation(line: 840, column: 13, scope: !541)
!602 = !DILocation(line: 841, column: 34, scope: !541)
!603 = !DILocation(line: 844, column: 13, scope: !541)
!604 = !DILocation(line: 844, column: 30, scope: !541)
!605 = !DILocation(line: 846, column: 9, scope: !541)
!606 = !DILocation(line: 830, column: 69, scope: !541)
!607 = !DILocation(line: 830, column: 23, scope: !541)
!608 = distinct !{!608, !575, !609, !231}
!609 = !DILocation(line: 847, column: 5, scope: !541)
!610 = !DILocation(line: 859, column: 25, scope: !541)
!611 = !DILocation(line: 860, column: 5, scope: !541)
!612 = !DILocation(line: 862, column: 5, scope: !541)
!613 = !DILocation(line: 852, scope: !541)
!614 = !DILocation(line: 853, column: 25, scope: !541)
!615 = !DILocation(line: 854, column: 36, scope: !541)
!616 = !DILocation(line: 854, column: 33, scope: !541)
!617 = !DILocation(line: 855, column: 9, scope: !541)
!618 = !DILocation(line: 856, column: 9, scope: !541)
!619 = !DILocation(line: 852, column: 46, scope: !541)
!620 = distinct !{!620, !590, !621, !231}
!621 = !DILocation(line: 857, column: 5, scope: !541)
!622 = !DILocation(line: 863, column: 25, scope: !541)
!623 = !DILocation(line: 863, column: 38, scope: !541)
!624 = !DILocation(line: 865, column: 25, scope: !541)
!625 = !DILocation(line: 866, column: 29, scope: !541)
!626 = !DILocation(line: 869, column: 49, scope: !541)
!627 = !DILocation(line: 869, column: 66, scope: !541)
!628 = !DILocation(line: 870, column: 13, scope: !541)
!629 = !DILocation(line: 876, column: 9, scope: !541)
!630 = !DILocation(line: 862, column: 69, scope: !541)
!631 = !DILocation(line: 862, column: 23, scope: !541)
!632 = distinct !{!632, !612, !633, !231}
!633 = !DILocation(line: 877, column: 5, scope: !541)
!634 = !DILocation(line: 880, column: 1, scope: !541)
!635 = distinct !DISubprogram(name: "kernel_compute_resolved_value_from_attention_score_tiled_matmul", scope: !7, file: !7, line: 882, type: !22, scopeLine: 884, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!636 = !DILocation(line: 895, column: 45, scope: !635)
!637 = !DILocation(line: 895, column: 33, scope: !635)
!638 = !DILocation(line: 68, column: 3, scope: !479, inlinedAt: !639)
!639 = distinct !DILocation(line: 897, column: 22, scope: !635)
!640 = !DILocation(line: 898, column: 34, scope: !635)
!641 = !DILocation(line: 899, column: 27, scope: !635)
!642 = !DILocation(line: 67, column: 3, scope: !156, inlinedAt: !643)
!643 = distinct !DILocation(line: 901, column: 15, scope: !635)
!644 = !DILocation(line: 901, column: 26, scope: !635)
!645 = !DILocation(line: 54, column: 3, scope: !57, inlinedAt: !646)
!646 = distinct !DILocation(line: 901, column: 40, scope: !635)
!647 = !DILocation(line: 901, column: 38, scope: !635)
!648 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !649)
!649 = distinct !DILocation(line: 902, column: 15, scope: !635)
!650 = !DILocation(line: 902, column: 26, scope: !635)
!651 = !DILocation(line: 53, column: 3, scope: !33, inlinedAt: !652)
!652 = distinct !DILocation(line: 902, column: 40, scope: !635)
!653 = !DILocation(line: 902, column: 38, scope: !635)
!654 = !DILocation(line: 905, column: 23, scope: !635)
!655 = !DILocation(line: 905, column: 5, scope: !635)
!656 = !DILocation(line: 904, column: 11, scope: !635)
!657 = !DILocation(line: 933, column: 13, scope: !635)
!658 = !DILocation(line: 933, column: 17, scope: !635)
!659 = !DILocation(line: 907, column: 21, scope: !635)
!660 = !DILocation(line: 907, column: 27, scope: !635)
!661 = !DILocation(line: 907, column: 39, scope: !635)
!662 = !DILocation(line: 907, column: 54, scope: !635)
!663 = !DILocation(line: 909, column: 70, scope: !635)
!664 = !DILocation(line: 910, column: 9, scope: !635)
!665 = !DILocation(line: 0, scope: !635)
!666 = !DILocation(line: 915, column: 21, scope: !635)
!667 = !DILocation(line: 915, column: 27, scope: !635)
!668 = !DILocation(line: 915, column: 39, scope: !635)
!669 = !DILocation(line: 915, column: 54, scope: !635)
!670 = !DILocation(line: 916, column: 56, scope: !635)
!671 = !DILocation(line: 916, column: 105, scope: !635)
!672 = !DILocation(line: 917, column: 75, scope: !635)
!673 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !674)
!674 = distinct !DILocation(line: 917, column: 62, scope: !635)
!675 = !DILocation(line: 918, column: 9, scope: !635)
!676 = !DILocation(line: 921, column: 9, scope: !635)
!677 = !DILocation(line: 924, column: 9, scope: !635)
!678 = !DILocation(line: 925, column: 37, scope: !635)
!679 = !DILocation(line: 925, column: 32, scope: !635)
!680 = !DILocation(line: 926, column: 66, scope: !635)
!681 = !DILocation(line: 926, column: 26, scope: !635)
!682 = !DILocation(line: 926, column: 83, scope: !635)
!683 = !DILocation(line: 926, column: 95, scope: !635)
!684 = !DILocation(line: 926, column: 73, scope: !635)
!685 = !DILocation(line: 926, column: 71, scope: !635)
!686 = !DILocation(line: 926, column: 23, scope: !635)
!687 = !DILocation(line: 927, column: 13, scope: !635)
!688 = !DILocation(line: 929, column: 9, scope: !635)
!689 = !DILocation(line: 905, column: 58, scope: !635)
!690 = distinct !{!690, !655, !691, !231}
!691 = !DILocation(line: 930, column: 5, scope: !635)
!692 = !DILocation(line: 924, column: 40, scope: !635)
!693 = distinct !{!693, !677, !694, !231}
!694 = !DILocation(line: 928, column: 9, scope: !635)
!695 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !696)
!696 = distinct !DILocation(line: 935, column: 30, scope: !635)
!697 = !DILocation(line: 935, column: 28, scope: !635)
!698 = !DILocation(line: 936, column: 5, scope: !635)
!699 = !DILocation(line: 937, column: 1, scope: !635)
!700 = distinct !DISubprogram(name: "kernel_compute_swiglu", scope: !7, file: !7, line: 969, type: !22, scopeLine: 971, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!701 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !702)
!702 = distinct !DILocation(line: 974, column: 21, scope: !700)
!703 = !DILocation(line: 79, column: 3, scope: !29, inlinedAt: !704)
!704 = distinct !DILocation(line: 974, column: 34, scope: !700)
!705 = !DILocation(line: 974, column: 32, scope: !700)
!706 = !DILocation(line: 53, column: 3, scope: !33, inlinedAt: !707)
!707 = distinct !DILocation(line: 974, column: 47, scope: !700)
!708 = !DILocation(line: 974, column: 45, scope: !700)
!709 = !DILocation(line: 67, column: 3, scope: !156, inlinedAt: !710)
!710 = distinct !DILocation(line: 975, column: 21, scope: !700)
!711 = !DILocation(line: 977, column: 19, scope: !700)
!712 = !DILocation(line: 980, column: 27, scope: !700)
!713 = !DILocation(line: 980, column: 39, scope: !700)
!714 = !DILocation(line: 982, column: 35, scope: !700)
!715 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !716)
!716 = distinct !DILocation(line: 982, column: 22, scope: !700)
!717 = !DILocation(line: 983, column: 33, scope: !700)
!718 = !DILocation(line: 708, column: 1, scope: !70, inlinedAt: !719)
!719 = distinct !DILocation(line: 983, column: 20, scope: !700)
!720 = !DILocation(line: 449, column: 26, scope: !279, inlinedAt: !721)
!721 = distinct !DILocation(line: 985, column: 34, scope: !700)
!722 = !DILocation(line: 113, column: 43, scope: !282, inlinedAt: !723)
!723 = distinct !DILocation(line: 449, column: 21, scope: !279, inlinedAt: !721)
!724 = !DILocation(line: 449, column: 19, scope: !279, inlinedAt: !721)
!725 = !DILocation(line: 449, column: 14, scope: !279, inlinedAt: !721)
!726 = !DILocation(line: 985, column: 49, scope: !700)
!727 = !DILocation(line: 549, column: 1, scope: !125, inlinedAt: !728)
!728 = distinct !DILocation(line: 985, column: 21, scope: !700)
!729 = !DILocation(line: 985, column: 5, scope: !700)
!730 = !DILocation(line: 985, column: 19, scope: !700)
!731 = !DILocation(line: 988, column: 1, scope: !700)
