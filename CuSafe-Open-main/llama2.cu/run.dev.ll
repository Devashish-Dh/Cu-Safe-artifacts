; ModuleID = 'run.cu'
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

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z14rmsnorm_kernelPfS_S_ii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !17 {
  %6 = icmp sgt i32 %4, 0, !dbg !20
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x()
  br i1 %6, label %8, label %30, !dbg !21

8:                                                ; preds = %5
  %9 = and i32 %4, 1, !dbg !21
  %10 = icmp eq i32 %4, 1, !dbg !21
  br i1 %10, label %16, label %11, !dbg !21

11:                                               ; preds = %8
  %12 = and i32 %4, 2147483646, !dbg !21
  %13 = or i32 %7, 1024, !dbg !21
  br label %110, !dbg !21

14:                                               ; preds = %134
  %15 = shl nsw i32 %136, 10, !dbg !22
  br label %16, !dbg !23

16:                                               ; preds = %14, %8
  %17 = phi float [ poison, %8 ], [ %135, %14 ]
  %18 = phi float [ 0.000000e+00, %8 ], [ %135, %14 ]
  %19 = phi i32 [ 0, %8 ], [ %15, %14 ]
  %20 = icmp eq i32 %9, 0, !dbg !23
  br i1 %20, label %30, label %21, !dbg !23

21:                                               ; preds = %16
  %22 = or disjoint i32 %19, %7, !dbg !24
  %23 = icmp slt i32 %22, %3, !dbg !23
  br i1 %23, label %24, label %30, !dbg !23

24:                                               ; preds = %21
  %25 = zext nneg i32 %22 to i64
  %26 = getelementptr inbounds nuw float, ptr %1, i64 %25
  %27 = load float, ptr %26, align 4, !dbg !25, !tbaa !26
  %28 = fmul contract float %27, %27, !dbg !30
  %29 = fadd contract float %18, %28, !dbg !31
  br label %30, !dbg !32

30:                                               ; preds = %16, %24, %21, %5
  %31 = phi float [ 0.000000e+00, %5 ], [ %17, %16 ], [ %29, %24 ], [ %18, %21 ], !dbg !33
  %32 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #11, !dbg !34, !srcloc !46
  %33 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %31, i32 1, i32 31, float %31, i32 -1) #12, !dbg !47, !srcloc !61
  %34 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %33, i32 2, i32 31, float %33, i32 -1) #12, !dbg !62, !srcloc !61
  %35 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %34, i32 4, i32 31, float %34, i32 -1) #12, !dbg !67, !srcloc !61
  %36 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %35, i32 8, i32 31, float %35, i32 -1) #12, !dbg !72, !srcloc !61
  %37 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %36, i32 16, i32 31, float %36, i32 -1) #12, !dbg !77, !srcloc !61
  %38 = icmp eq i32 %32, 0, !dbg !82
  br i1 %38, label %39, label %43, !dbg !82

39:                                               ; preds = %30
  %40 = lshr i32 %7, 5, !dbg !85
  %41 = zext nneg i32 %40 to i64, !dbg !86
  %42 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 32), i64 %41
  store float %37, ptr %42, align 4, !dbg !87, !tbaa !26
  br label %43, !dbg !91

43:                                               ; preds = %39, %30
  tail call void @llvm.nvvm.barrier0(), !dbg !92
  %44 = icmp eq i32 %7, 0, !dbg !95
  br i1 %44, label %45, label %108, !dbg !95

45:                                               ; preds = %43
  %46 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 36), align 4, !dbg !96, !tbaa !26
  %47 = fadd contract float %37, %46, !dbg !99
  %48 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 40), align 4, !dbg !103, !tbaa !26
  %49 = fadd contract float %47, %48, !dbg !106
  %50 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 44), align 4, !dbg !108, !tbaa !26
  %51 = fadd contract float %49, %50, !dbg !111
  %52 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 48), align 4, !dbg !113, !tbaa !26
  %53 = fadd contract float %51, %52, !dbg !116
  %54 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 52), align 4, !dbg !118, !tbaa !26
  %55 = fadd contract float %53, %54, !dbg !121
  %56 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 56), align 4, !dbg !123, !tbaa !26
  %57 = fadd contract float %55, %56, !dbg !126
  %58 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 60), align 4, !dbg !128, !tbaa !26
  %59 = fadd contract float %57, %58, !dbg !131
  %60 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 64), align 4, !dbg !133, !tbaa !26
  %61 = fadd contract float %59, %60, !dbg !136
  %62 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 68), align 4, !dbg !138, !tbaa !26
  %63 = fadd contract float %61, %62, !dbg !141
  %64 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 72), align 4, !dbg !143, !tbaa !26
  %65 = fadd contract float %63, %64, !dbg !146
  %66 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 76), align 4, !dbg !148, !tbaa !26
  %67 = fadd contract float %65, %66, !dbg !151
  %68 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 80), align 4, !dbg !153, !tbaa !26
  %69 = fadd contract float %67, %68, !dbg !156
  %70 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 84), align 4, !dbg !158, !tbaa !26
  %71 = fadd contract float %69, %70, !dbg !161
  %72 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 88), align 4, !dbg !163, !tbaa !26
  %73 = fadd contract float %71, %72, !dbg !166
  %74 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 92), align 4, !dbg !168, !tbaa !26
  %75 = fadd contract float %73, %74, !dbg !171
  %76 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 96), align 4, !dbg !173, !tbaa !26
  %77 = fadd contract float %75, %76, !dbg !176
  %78 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 100), align 4, !dbg !178, !tbaa !26
  %79 = fadd contract float %77, %78, !dbg !181
  %80 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 104), align 4, !dbg !183, !tbaa !26
  %81 = fadd contract float %79, %80, !dbg !186
  %82 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 108), align 4, !dbg !188, !tbaa !26
  %83 = fadd contract float %81, %82, !dbg !191
  %84 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 112), align 4, !dbg !193, !tbaa !26
  %85 = fadd contract float %83, %84, !dbg !196
  %86 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 116), align 4, !dbg !198, !tbaa !26
  %87 = fadd contract float %85, %86, !dbg !201
  %88 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 120), align 4, !dbg !203, !tbaa !26
  %89 = fadd contract float %87, %88, !dbg !206
  %90 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 124), align 4, !dbg !208, !tbaa !26
  %91 = fadd contract float %89, %90, !dbg !211
  %92 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 128), align 4, !dbg !213, !tbaa !26
  %93 = fadd contract float %91, %92, !dbg !216
  %94 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 132), align 4, !dbg !218, !tbaa !26
  %95 = fadd contract float %93, %94, !dbg !221
  %96 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 136), align 4, !dbg !223, !tbaa !26
  %97 = fadd contract float %95, %96, !dbg !226
  %98 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 140), align 4, !dbg !228, !tbaa !26
  %99 = fadd contract float %97, %98, !dbg !231
  %100 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 144), align 4, !dbg !233, !tbaa !26
  %101 = fadd contract float %99, %100, !dbg !236
  %102 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 148), align 4, !dbg !238, !tbaa !26
  %103 = fadd contract float %101, %102, !dbg !241
  %104 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 152), align 4, !dbg !243, !tbaa !26
  %105 = fadd contract float %103, %104, !dbg !246
  %106 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE4temp to ptr), i64 156), align 4, !dbg !248, !tbaa !26
  %107 = fadd contract float %105, %106, !dbg !251
  br label %108, !dbg !253

108:                                              ; preds = %43, %45
  %109 = phi float [ %107, %45 ], [ %37, %43 ]
  br i1 %44, label %139, label %145, !dbg !254

110:                                              ; preds = %134, %11
  %111 = phi float [ 0.000000e+00, %11 ], [ %135, %134 ]
  %112 = phi i32 [ 0, %11 ], [ %136, %134 ]
  %113 = phi i32 [ 0, %11 ], [ %137, %134 ]
  %114 = shl nsw i32 %112, 10, !dbg !22
  %115 = or disjoint i32 %114, %7, !dbg !24
  %116 = icmp slt i32 %115, %3, !dbg !23
  br i1 %116, label %117, label %123, !dbg !23

117:                                              ; preds = %110
  %118 = zext nneg i32 %115 to i64
  %119 = getelementptr inbounds nuw float, ptr %1, i64 %118
  %120 = load float, ptr %119, align 4, !dbg !25, !tbaa !26
  %121 = fmul contract float %120, %120, !dbg !30
  %122 = fadd contract float %111, %121, !dbg !31
  br label %123, !dbg !32

123:                                              ; preds = %117, %110
  %124 = phi float [ %122, %117 ], [ %111, %110 ], !dbg !33
  %125 = shl i32 %112, 10, !dbg !22
  %126 = or i32 %125, %13
  %127 = icmp slt i32 %126, %3, !dbg !23
  br i1 %127, label %128, label %134, !dbg !23

128:                                              ; preds = %123
  %129 = zext nneg i32 %126 to i64
  %130 = getelementptr inbounds nuw float, ptr %1, i64 %129
  %131 = load float, ptr %130, align 4, !dbg !25, !tbaa !26
  %132 = fmul contract float %131, %131, !dbg !30
  %133 = fadd contract float %124, %132, !dbg !31
  br label %134, !dbg !32

134:                                              ; preds = %128, %123
  %135 = phi float [ %133, %128 ], [ %124, %123 ], !dbg !33
  %136 = add nuw nsw i32 %112, 2, !dbg !255
  %137 = add i32 %113, 2, !dbg !21
  %138 = icmp eq i32 %137, %12, !dbg !21
  br i1 %138, label %14, label %110, !dbg !21, !llvm.loop !256

139:                                              ; preds = %108
  %140 = sitofp i32 %3 to float
  %141 = fdiv contract float %109, %140
  %142 = fadd contract float %141, 0x3EE4F8B580000000
  %143 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %142) #13, !dbg !259
  %144 = fdiv contract float 1.000000e+00, %143, !dbg !263
  store float %144, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE9shared_ss to ptr), align 4, !dbg !264, !tbaa !26
  br label %145, !dbg !265

145:                                              ; preds = %139, %108
  tail call void @llvm.nvvm.barrier0(), !dbg !266
  %146 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ14rmsnorm_kernelPfS_S_iiE9shared_ss to ptr), align 4, !dbg !267, !tbaa !26
  br i1 %6, label %147, label %170, !dbg !268

147:                                              ; preds = %145
  %148 = and i32 %4, 1, !dbg !268
  %149 = icmp eq i32 %4, 1, !dbg !268
  br i1 %149, label %155, label %150, !dbg !268

150:                                              ; preds = %147
  %151 = and i32 %4, 2147483646, !dbg !268
  %152 = or i32 %7, 1024, !dbg !268
  br label %171, !dbg !268

153:                                              ; preds = %199
  %154 = shl nsw i32 %200, 10, !dbg !269
  br label %155, !dbg !270

155:                                              ; preds = %153, %147
  %156 = phi i32 [ 0, %147 ], [ %154, %153 ]
  %157 = icmp eq i32 %148, 0, !dbg !270
  br i1 %157, label %170, label %158, !dbg !270

158:                                              ; preds = %155
  %159 = or disjoint i32 %156, %7, !dbg !271
  %160 = icmp slt i32 %159, %3, !dbg !270
  br i1 %160, label %161, label %170, !dbg !270

161:                                              ; preds = %158
  %162 = zext nneg i32 %159 to i64, !dbg !272
  %163 = getelementptr inbounds nuw float, ptr %2, i64 %162, !dbg !272
  %164 = load float, ptr %163, align 4, !dbg !272, !tbaa !26
  %165 = getelementptr inbounds nuw float, ptr %1, i64 %162, !dbg !273
  %166 = load float, ptr %165, align 4, !dbg !273, !tbaa !26
  %167 = fmul contract float %146, %166, !dbg !274
  %168 = fmul contract float %164, %167, !dbg !275
  %169 = getelementptr inbounds nuw float, ptr %0, i64 %162, !dbg !276
  store float %168, ptr %169, align 4, !dbg !277, !tbaa !26
  br label %170, !dbg !278

170:                                              ; preds = %155, %161, %158, %145
  ret void, !dbg !279

171:                                              ; preds = %199, %150
  %172 = phi i32 [ 0, %150 ], [ %200, %199 ]
  %173 = phi i32 [ 0, %150 ], [ %201, %199 ]
  %174 = shl nsw i32 %172, 10, !dbg !269
  %175 = or disjoint i32 %174, %7, !dbg !271
  %176 = icmp slt i32 %175, %3, !dbg !270
  br i1 %176, label %177, label %186, !dbg !270

177:                                              ; preds = %171
  %178 = zext nneg i32 %175 to i64, !dbg !272
  %179 = getelementptr inbounds nuw float, ptr %2, i64 %178, !dbg !272
  %180 = load float, ptr %179, align 4, !dbg !272, !tbaa !26
  %181 = getelementptr inbounds nuw float, ptr %1, i64 %178, !dbg !273
  %182 = load float, ptr %181, align 4, !dbg !273, !tbaa !26
  %183 = fmul contract float %146, %182, !dbg !274
  %184 = fmul contract float %180, %183, !dbg !275
  %185 = getelementptr inbounds nuw float, ptr %0, i64 %178, !dbg !276
  store float %184, ptr %185, align 4, !dbg !277, !tbaa !26
  br label %186, !dbg !278

186:                                              ; preds = %177, %171
  %187 = shl i32 %172, 10, !dbg !269
  %188 = or i32 %187, %152
  %189 = icmp slt i32 %188, %3, !dbg !270
  br i1 %189, label %190, label %199, !dbg !270

190:                                              ; preds = %186
  %191 = zext nneg i32 %188 to i64, !dbg !272
  %192 = getelementptr inbounds nuw float, ptr %2, i64 %191, !dbg !272
  %193 = load float, ptr %192, align 4, !dbg !272, !tbaa !26
  %194 = getelementptr inbounds nuw float, ptr %1, i64 %191, !dbg !273
  %195 = load float, ptr %194, align 4, !dbg !273, !tbaa !26
  %196 = fmul contract float %146, %195, !dbg !274
  %197 = fmul contract float %193, %196, !dbg !275
  %198 = getelementptr inbounds nuw float, ptr %0, i64 %191, !dbg !276
  store float %197, ptr %198, align 4, !dbg !277, !tbaa !26
  br label %199, !dbg !278

199:                                              ; preds = %190, %186
  %200 = add nuw nsw i32 %172, 2, !dbg !280
  %201 = add i32 %173, 2, !dbg !268
  %202 = icmp eq i32 %201, %151, !dbg !268
  br i1 %202, label %153, label %171, !dbg !268, !llvm.loop !281
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #1

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: convergent nounwind
define dso_local void @_Z11softmax_gpuPfi(ptr noalias noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !283 {
  %3 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !284
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !288
  %5 = icmp slt i32 %3, %1, !dbg !291
  br i1 %5, label %6, label %10, !dbg !292

6:                                                ; preds = %2
  %7 = zext nneg i32 %3 to i64
  %8 = getelementptr inbounds nuw float, ptr %0, i64 %7
  %9 = load float, ptr %8, align 4, !dbg !293, !tbaa !26
  br label %10, !dbg !292

10:                                               ; preds = %2, %6
  %11 = phi contract float [ %9, %6 ], [ 0.000000e+00, %2 ], !dbg !292
  %12 = add nuw nsw i32 %3, %4, !dbg !294
  %13 = icmp slt i32 %12, %1, !dbg !295
  br i1 %13, label %155, label %14, !dbg !296

14:                                               ; preds = %155, %10
  %15 = phi float [ %11, %10 ], [ %162, %155 ], !dbg !297
  %16 = lshr i32 %3, 5, !dbg !298
  %17 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #11, !dbg !303, !srcloc !46
  %18 = zext nneg i32 %16 to i64, !dbg !305
  %19 = bitcast float %15 to i32, !dbg !308
  %20 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %19, i32 1, i32 31, i32 -1) #12, !dbg !321, !srcloc !324
  %21 = bitcast i32 %20 to float, !dbg !325
  %22 = icmp sgt i32 %17, 30, !dbg !326
  %23 = fcmp contract olt float %15, %21
  %24 = select contract i1 %23, float %21, float %15
  %25 = select i1 %22, float %15, float %24, !dbg !326
  %26 = bitcast float %25 to i32, !dbg !327
  %27 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %26, i32 2, i32 31, i32 -1) #12, !dbg !333, !srcloc !324
  %28 = bitcast i32 %27 to float, !dbg !335
  %29 = icmp sgt i32 %17, 29, !dbg !336
  %30 = fcmp contract olt float %25, %28
  %31 = select contract i1 %30, float %28, float %25
  %32 = select i1 %29, float %25, float %31, !dbg !336
  %33 = bitcast float %32 to i32, !dbg !337
  %34 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %33, i32 4, i32 31, i32 -1) #12, !dbg !343, !srcloc !324
  %35 = bitcast i32 %34 to float, !dbg !345
  %36 = icmp sgt i32 %17, 27, !dbg !346
  %37 = fcmp contract olt float %32, %35
  %38 = select contract i1 %37, float %35, float %32
  %39 = select i1 %36, float %32, float %38, !dbg !346
  %40 = bitcast float %39 to i32, !dbg !347
  %41 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %40, i32 8, i32 31, i32 -1) #12, !dbg !353, !srcloc !324
  %42 = bitcast i32 %41 to float, !dbg !355
  %43 = icmp sgt i32 %17, 23, !dbg !356
  %44 = fcmp contract olt float %39, %42
  %45 = select contract i1 %44, float %42, float %39
  %46 = select i1 %43, float %39, float %45, !dbg !356
  %47 = bitcast float %46 to i32, !dbg !357
  %48 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %47, i32 16, i32 31, i32 -1) #12, !dbg !363, !srcloc !324
  %49 = bitcast i32 %48 to float, !dbg !365
  %50 = icmp sgt i32 %17, 15, !dbg !366
  %51 = fcmp contract olt float %46, %49
  %52 = select contract i1 %51, float %49, float %46
  %53 = select i1 %50, float %46, float %52, !dbg !366
  %54 = icmp eq i32 %17, 0, !dbg !367
  br i1 %54, label %55, label %57, !dbg !367

55:                                               ; preds = %14
  %56 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 32), i64 %18
  store float %52, ptr %56, align 4, !dbg !370, !tbaa !26
  br label %57, !dbg !372

57:                                               ; preds = %55, %14
  tail call void @llvm.nvvm.barrier0(), !dbg !373
  %58 = icmp eq i32 %3, 0, !dbg !375
  br i1 %58, label %59, label %153, !dbg !375

59:                                               ; preds = %57
  %60 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36), align 4, !dbg !376, !tbaa !26
  %61 = fcmp contract ogt float %60, %53, !dbg !379
  %62 = select contract i1 %61, float %60, float %53, !dbg !379
  %63 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40), align 4, !dbg !383, !tbaa !26
  %64 = fcmp contract ogt float %63, %62, !dbg !386
  %65 = select contract i1 %64, float %63, float %62, !dbg !386
  %66 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44), align 4, !dbg !388, !tbaa !26
  %67 = fcmp contract ogt float %66, %65, !dbg !391
  %68 = select contract i1 %67, float %66, float %65, !dbg !391
  %69 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48), align 4, !dbg !393, !tbaa !26
  %70 = fcmp contract ogt float %69, %68, !dbg !396
  %71 = select contract i1 %70, float %69, float %68, !dbg !396
  %72 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52), align 4, !dbg !398, !tbaa !26
  %73 = fcmp contract ogt float %72, %71, !dbg !401
  %74 = select contract i1 %73, float %72, float %71, !dbg !401
  %75 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56), align 4, !dbg !403, !tbaa !26
  %76 = fcmp contract ogt float %75, %74, !dbg !406
  %77 = select contract i1 %76, float %75, float %74, !dbg !406
  %78 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60), align 4, !dbg !408, !tbaa !26
  %79 = fcmp contract ogt float %78, %77, !dbg !411
  %80 = select contract i1 %79, float %78, float %77, !dbg !411
  %81 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64), align 4, !dbg !413, !tbaa !26
  %82 = fcmp contract ogt float %81, %80, !dbg !416
  %83 = select contract i1 %82, float %81, float %80, !dbg !416
  %84 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68), align 4, !dbg !418, !tbaa !26
  %85 = fcmp contract ogt float %84, %83, !dbg !421
  %86 = select contract i1 %85, float %84, float %83, !dbg !421
  %87 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72), align 4, !dbg !423, !tbaa !26
  %88 = fcmp contract ogt float %87, %86, !dbg !426
  %89 = select contract i1 %88, float %87, float %86, !dbg !426
  %90 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76), align 4, !dbg !428, !tbaa !26
  %91 = fcmp contract ogt float %90, %89, !dbg !431
  %92 = select contract i1 %91, float %90, float %89, !dbg !431
  %93 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80), align 4, !dbg !433, !tbaa !26
  %94 = fcmp contract ogt float %93, %92, !dbg !436
  %95 = select contract i1 %94, float %93, float %92, !dbg !436
  %96 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84), align 4, !dbg !438, !tbaa !26
  %97 = fcmp contract ogt float %96, %95, !dbg !441
  %98 = select contract i1 %97, float %96, float %95, !dbg !441
  %99 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88), align 4, !dbg !443, !tbaa !26
  %100 = fcmp contract ogt float %99, %98, !dbg !446
  %101 = select contract i1 %100, float %99, float %98, !dbg !446
  %102 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92), align 4, !dbg !448, !tbaa !26
  %103 = fcmp contract ogt float %102, %101, !dbg !451
  %104 = select contract i1 %103, float %102, float %101, !dbg !451
  %105 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96), align 4, !dbg !453, !tbaa !26
  %106 = fcmp contract ogt float %105, %104, !dbg !456
  %107 = select contract i1 %106, float %105, float %104, !dbg !456
  %108 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100), align 4, !dbg !458, !tbaa !26
  %109 = fcmp contract ogt float %108, %107, !dbg !461
  %110 = select contract i1 %109, float %108, float %107, !dbg !461
  %111 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104), align 4, !dbg !463, !tbaa !26
  %112 = fcmp contract ogt float %111, %110, !dbg !466
  %113 = select contract i1 %112, float %111, float %110, !dbg !466
  %114 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108), align 4, !dbg !468, !tbaa !26
  %115 = fcmp contract ogt float %114, %113, !dbg !471
  %116 = select contract i1 %115, float %114, float %113, !dbg !471
  %117 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112), align 4, !dbg !473, !tbaa !26
  %118 = fcmp contract ogt float %117, %116, !dbg !476
  %119 = select contract i1 %118, float %117, float %116, !dbg !476
  %120 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116), align 4, !dbg !478, !tbaa !26
  %121 = fcmp contract ogt float %120, %119, !dbg !481
  %122 = select contract i1 %121, float %120, float %119, !dbg !481
  %123 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120), align 4, !dbg !483, !tbaa !26
  %124 = fcmp contract ogt float %123, %122, !dbg !486
  %125 = select contract i1 %124, float %123, float %122, !dbg !486
  %126 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124), align 4, !dbg !488, !tbaa !26
  %127 = fcmp contract ogt float %126, %125, !dbg !491
  %128 = select contract i1 %127, float %126, float %125, !dbg !491
  %129 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128), align 4, !dbg !493, !tbaa !26
  %130 = fcmp contract ogt float %129, %128, !dbg !496
  %131 = select contract i1 %130, float %129, float %128, !dbg !496
  %132 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132), align 4, !dbg !498, !tbaa !26
  %133 = fcmp contract ogt float %132, %131, !dbg !501
  %134 = select contract i1 %133, float %132, float %131, !dbg !501
  %135 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136), align 4, !dbg !503, !tbaa !26
  %136 = fcmp contract ogt float %135, %134, !dbg !506
  %137 = select contract i1 %136, float %135, float %134, !dbg !506
  %138 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140), align 4, !dbg !508, !tbaa !26
  %139 = fcmp contract ogt float %138, %137, !dbg !511
  %140 = select contract i1 %139, float %138, float %137, !dbg !511
  %141 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144), align 4, !dbg !513, !tbaa !26
  %142 = fcmp contract ogt float %141, %140, !dbg !516
  %143 = select contract i1 %142, float %141, float %140, !dbg !516
  %144 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148), align 4, !dbg !518, !tbaa !26
  %145 = fcmp contract ogt float %144, %143, !dbg !521
  %146 = select contract i1 %145, float %144, float %143, !dbg !521
  %147 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152), align 4, !dbg !523, !tbaa !26
  %148 = fcmp contract ogt float %147, %146, !dbg !526
  %149 = select contract i1 %148, float %147, float %146, !dbg !526
  %150 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156), align 4, !dbg !528, !tbaa !26
  %151 = fcmp contract ogt float %150, %149, !dbg !531
  %152 = select contract i1 %151, float %150, float %149, !dbg !531
  br label %153, !dbg !533

153:                                              ; preds = %57, %59
  %154 = phi float [ %152, %59 ], [ %53, %57 ]
  br i1 %58, label %165, label %166, !dbg !534

155:                                              ; preds = %10, %155
  %156 = phi i32 [ %163, %155 ], [ %12, %10 ]
  %157 = phi float [ %162, %155 ], [ %11, %10 ]
  %158 = zext nneg i32 %156 to i64, !dbg !535
  %159 = getelementptr inbounds nuw float, ptr %0, i64 %158, !dbg !535
  %160 = load float, ptr %159, align 4, !dbg !535, !tbaa !26
  %161 = fcmp contract ogt float %160, %157, !dbg !536
  %162 = select i1 %161, float %160, float %157, !dbg !536
  %163 = add nuw nsw i32 %156, %4, !dbg !294
  %164 = icmp slt i32 %163, %1, !dbg !295
  br i1 %164, label %155, label %14, !dbg !296, !llvm.loop !537

165:                                              ; preds = %153
  store float %154, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !539, !tbaa !26
  br label %166, !dbg !540

166:                                              ; preds = %165, %153
  tail call void @llvm.nvvm.barrier0(), !dbg !541
  %167 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !542, !tbaa !26
  br i1 %5, label %245, label %168, !dbg !543

168:                                              ; preds = %245, %166
  %169 = phi float [ 0.000000e+00, %166 ], [ %264, %245 ], !dbg !297
  %170 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #11, !dbg !544, !srcloc !46
  %171 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %169, i32 1, i32 31, float %169, i32 -1) #12, !dbg !549, !srcloc !61
  %172 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %171, i32 2, i32 31, float %171, i32 -1) #12, !dbg !556, !srcloc !61
  %173 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %172, i32 4, i32 31, float %172, i32 -1) #12, !dbg !560, !srcloc !61
  %174 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %173, i32 8, i32 31, float %173, i32 -1) #12, !dbg !564, !srcloc !61
  %175 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %174, i32 16, i32 31, float %174, i32 -1) #12, !dbg !568, !srcloc !61
  %176 = icmp eq i32 %170, 0, !dbg !572
  br i1 %176, label %177, label %179, !dbg !572

177:                                              ; preds = %168
  %178 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 32), i64 %18
  store float %175, ptr %178, align 4, !dbg !574, !tbaa !26
  br label %179, !dbg !576

179:                                              ; preds = %177, %168
  tail call void @llvm.nvvm.barrier0(), !dbg !577
  br i1 %58, label %180, label %243, !dbg !579

180:                                              ; preds = %179
  %181 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36), align 4, !dbg !580, !tbaa !26
  %182 = fadd contract float %175, %181, !dbg !582
  %183 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40), align 4, !dbg !584, !tbaa !26
  %184 = fadd contract float %182, %183, !dbg !586
  %185 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44), align 4, !dbg !588, !tbaa !26
  %186 = fadd contract float %184, %185, !dbg !590
  %187 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48), align 4, !dbg !592, !tbaa !26
  %188 = fadd contract float %186, %187, !dbg !594
  %189 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52), align 4, !dbg !596, !tbaa !26
  %190 = fadd contract float %188, %189, !dbg !598
  %191 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56), align 4, !dbg !600, !tbaa !26
  %192 = fadd contract float %190, %191, !dbg !602
  %193 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60), align 4, !dbg !604, !tbaa !26
  %194 = fadd contract float %192, %193, !dbg !606
  %195 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64), align 4, !dbg !608, !tbaa !26
  %196 = fadd contract float %194, %195, !dbg !610
  %197 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68), align 4, !dbg !612, !tbaa !26
  %198 = fadd contract float %196, %197, !dbg !614
  %199 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72), align 4, !dbg !616, !tbaa !26
  %200 = fadd contract float %198, %199, !dbg !618
  %201 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76), align 4, !dbg !620, !tbaa !26
  %202 = fadd contract float %200, %201, !dbg !622
  %203 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80), align 4, !dbg !624, !tbaa !26
  %204 = fadd contract float %202, %203, !dbg !626
  %205 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84), align 4, !dbg !628, !tbaa !26
  %206 = fadd contract float %204, %205, !dbg !630
  %207 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88), align 4, !dbg !632, !tbaa !26
  %208 = fadd contract float %206, %207, !dbg !634
  %209 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92), align 4, !dbg !636, !tbaa !26
  %210 = fadd contract float %208, %209, !dbg !638
  %211 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96), align 4, !dbg !640, !tbaa !26
  %212 = fadd contract float %210, %211, !dbg !642
  %213 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100), align 4, !dbg !644, !tbaa !26
  %214 = fadd contract float %212, %213, !dbg !646
  %215 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104), align 4, !dbg !648, !tbaa !26
  %216 = fadd contract float %214, %215, !dbg !650
  %217 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108), align 4, !dbg !652, !tbaa !26
  %218 = fadd contract float %216, %217, !dbg !654
  %219 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112), align 4, !dbg !656, !tbaa !26
  %220 = fadd contract float %218, %219, !dbg !658
  %221 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116), align 4, !dbg !660, !tbaa !26
  %222 = fadd contract float %220, %221, !dbg !662
  %223 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120), align 4, !dbg !664, !tbaa !26
  %224 = fadd contract float %222, %223, !dbg !666
  %225 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124), align 4, !dbg !668, !tbaa !26
  %226 = fadd contract float %224, %225, !dbg !670
  %227 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128), align 4, !dbg !672, !tbaa !26
  %228 = fadd contract float %226, %227, !dbg !674
  %229 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132), align 4, !dbg !676, !tbaa !26
  %230 = fadd contract float %228, %229, !dbg !678
  %231 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136), align 4, !dbg !680, !tbaa !26
  %232 = fadd contract float %230, %231, !dbg !682
  %233 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140), align 4, !dbg !684, !tbaa !26
  %234 = fadd contract float %232, %233, !dbg !686
  %235 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144), align 4, !dbg !688, !tbaa !26
  %236 = fadd contract float %234, %235, !dbg !690
  %237 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148), align 4, !dbg !692, !tbaa !26
  %238 = fadd contract float %236, %237, !dbg !694
  %239 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152), align 4, !dbg !696, !tbaa !26
  %240 = fadd contract float %238, %239, !dbg !698
  %241 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156), align 4, !dbg !700, !tbaa !26
  %242 = fadd contract float %240, %241, !dbg !702
  br label %243, !dbg !704

243:                                              ; preds = %179, %180
  %244 = phi float [ %242, %180 ], [ %175, %179 ]
  br i1 %58, label %267, label %268, !dbg !705

245:                                              ; preds = %166, %245
  %246 = phi i32 [ %265, %245 ], [ %3, %166 ]
  %247 = phi float [ %264, %245 ], [ 0.000000e+00, %166 ]
  %248 = zext nneg i32 %246 to i64, !dbg !706
  %249 = getelementptr inbounds nuw float, ptr %0, i64 %248, !dbg !706
  %250 = load float, ptr %249, align 4, !dbg !706, !tbaa !26
  %251 = fsub contract float %250, %167, !dbg !707
  %252 = tail call float @llvm.fma.f32(float %251, float 0x3F777313A0000000, float 5.000000e-01), !dbg !708
  %253 = tail call float @llvm.nvvm.saturate.f(float %252) #13, !dbg !708
  %254 = tail call float @llvm.nvvm.fma.rm.f(float %253, float 2.520000e+02, float 0x4168000020000000) #13, !dbg !708
  %255 = fadd float %254, 0xC168000FE0000000, !dbg !708
  %256 = fneg float %255, !dbg !708
  %257 = tail call float @llvm.fma.f32(float %251, float 0x3FF7154760000000, float %256), !dbg !708
  %258 = tail call float @llvm.fma.f32(float %251, float 0x3E54AE0C00000000, float %257), !dbg !708
  %259 = bitcast float %254 to i32, !dbg !708
  %260 = shl i32 %259, 23, !dbg !708
  %261 = bitcast i32 %260 to float, !dbg !708
  %262 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %258) #13, !dbg !708
  %263 = fmul float %262, %261, !dbg !708
  store float %263, ptr %249, align 4, !dbg !711, !tbaa !26
  %264 = fadd contract float %247, %263, !dbg !712
  %265 = add nuw nsw i32 %246, %4, !dbg !713
  %266 = icmp slt i32 %265, %1, !dbg !714
  br i1 %266, label %245, label %168, !dbg !543, !llvm.loop !715

267:                                              ; preds = %243
  store float %244, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !717, !tbaa !26
  br label %268, !dbg !718

268:                                              ; preds = %267, %243
  tail call void @llvm.nvvm.barrier0(), !dbg !719
  %269 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !720, !tbaa !26
  br i1 %5, label %271, label %270, !dbg !721

270:                                              ; preds = %271, %268
  ret void, !dbg !722

271:                                              ; preds = %268, %271
  %272 = phi i32 [ %277, %271 ], [ %3, %268 ]
  %273 = zext nneg i32 %272 to i64, !dbg !723
  %274 = getelementptr inbounds nuw float, ptr %0, i64 %273, !dbg !723
  %275 = load float, ptr %274, align 4, !dbg !724, !tbaa !26
  %276 = fdiv contract float %275, %269, !dbg !724
  store float %276, ptr %274, align 4, !dbg !724, !tbaa !26
  %277 = add nuw nsw i32 %272, %4, !dbg !725
  %278 = icmp slt i32 %277, %1, !dbg !726
  br i1 %278, label %271, label %270, !dbg !721, !llvm.loop !727
}

; Function Attrs: norecurse nounwind memory(readwrite, inaccessiblemem: none)
define dso_local ptx_kernel void @_Z20RoPe_rotation_kerneliPfS_ii(i32 noundef %0, ptr noundef captures(none) %1, ptr noundef captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #4 !dbg !729 {
  %6 = alloca [7 x i32], align 4
  %7 = alloca [7 x i32], align 4
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !730
  %9 = shl nuw nsw i32 %8, 1, !dbg !732
  %10 = srem i32 %9, %4, !dbg !733
  %11 = uitofp nneg i32 %10 to float, !dbg !734
  %12 = sitofp i32 %4 to float, !dbg !735
  %13 = fdiv contract float %11, %12, !dbg !736
  %14 = tail call float @llvm.nvvm.fabs.f32(float 1.000000e+04), !dbg !737
  %15 = fcmp olt float %14, 0x3810000000000000, !dbg !737
  %16 = fmul float %14, 0x4170000000000000, !dbg !737
  %17 = select i1 %15, float %16, float %14, !dbg !737
  %18 = select i1 %15, float -2.400000e+01, float 0.000000e+00, !dbg !737
  %19 = bitcast float %17 to i32, !dbg !737
  %20 = add i32 %19, -1060439283, !dbg !737
  %21 = and i32 %20, -8388608, !dbg !737
  %22 = sub i32 %19, %21, !dbg !737
  %23 = bitcast i32 %22 to float, !dbg !737
  %24 = sitofp i32 %21 to float, !dbg !737
  %25 = tail call float @llvm.fma.f32(float %24, float 0x3E80000000000000, float %18), !dbg !737
  %26 = fadd float %23, -1.000000e+00, !dbg !737
  %27 = fadd float %23, 1.000000e+00, !dbg !737
  %28 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %27) #14, !dbg !737, !srcloc !740
  %29 = fmul float %26, 2.000000e+00, !dbg !737
  %30 = fmul float %29, %28, !dbg !737
  %31 = fmul float %30, %30, !dbg !737
  %32 = fsub float %26, %30, !dbg !737
  %33 = fmul float %32, 2.000000e+00, !dbg !737
  %34 = fneg float %30, !dbg !737
  %35 = tail call float @llvm.fma.f32(float %34, float %26, float %33), !dbg !737
  %36 = tail call float @llvm.nvvm.mul.rn.f(float %28, float %35) #13, !dbg !737
  %37 = tail call float @llvm.fma.f32(float %31, float 0x3F45865C80000000, float 0x3F6A5CFB60000000), !dbg !737
  %38 = tail call float @llvm.fma.f32(float %37, float %31, float 0x3F92776E60000000), !dbg !737
  %39 = tail call float @llvm.fma.f32(float %38, float %31, float 0x3FBEC709E0000000), !dbg !737
  %40 = tail call float @llvm.nvvm.mul.rn.f(float %39, float %31) #13, !dbg !737
  %41 = tail call float @llvm.fma.f32(float %30, float 0x3FF7154760000000, float %25), !dbg !737
  %42 = fsub float %25, %41, !dbg !737
  %43 = tail call float @llvm.fma.f32(float %30, float 0x3FF7154760000000, float %42), !dbg !737
  %44 = tail call float @llvm.fma.f32(float %36, float 0x3FF7154760000000, float %43), !dbg !737
  %45 = tail call float @llvm.fma.f32(float %30, float 0x3E54ABC680000000, float %44), !dbg !737
  %46 = fmul float %40, 3.000000e+00, !dbg !737
  %47 = tail call float @llvm.fma.f32(float %46, float %36, float %45), !dbg !737
  %48 = tail call float @llvm.fma.f32(float %40, float %30, float %47), !dbg !737
  %49 = tail call float @llvm.nvvm.add.rn.f(float %41, float %48) #13, !dbg !737
  %50 = fneg float %41, !dbg !737
  %51 = tail call float @llvm.nvvm.add.rn.f(float %49, float %50) #13, !dbg !737
  %52 = fneg float %51, !dbg !737
  %53 = tail call float @llvm.nvvm.add.rn.f(float %48, float %52) #13, !dbg !737
  %54 = tail call float @llvm.nvvm.mul.rn.f(float %49, float %13) #13, !dbg !737
  %55 = fneg float %54, !dbg !737
  %56 = tail call float @llvm.fma.f32(float %49, float %13, float %55), !dbg !737
  %57 = tail call float @llvm.fma.f32(float %53, float %13, float %56), !dbg !737
  %58 = tail call float @llvm.nvvm.round.f(float %54) #13, !dbg !737
  %59 = fsub float %54, %58, !dbg !737
  %60 = fadd float %59, %57, !dbg !737
  %61 = tail call float @llvm.fma.f32(float %60, float 0x3F23F971C0000000, float 0x3F55F0BDA0000000), !dbg !737
  %62 = tail call float @llvm.fma.f32(float %61, float %60, float 0x3F83B30AC0000000), !dbg !737
  %63 = tail call float @llvm.fma.f32(float %62, float %60, float 0x3FAC6AF760000000), !dbg !737
  %64 = tail call float @llvm.fma.f32(float %63, float %60, float 0x3FCEBFBD80000000), !dbg !737
  %65 = tail call float @llvm.fma.f32(float %64, float %60, float 0x3FE62E4300000000), !dbg !737
  %66 = tail call float @llvm.fma.f32(float %65, float %60, float 1.000000e+00), !dbg !737
  %67 = fptosi float %58 to i32, !dbg !737
  %68 = fcmp ogt float %58, 0.000000e+00, !dbg !737
  %69 = select i1 %68, i32 0, i32 -2097152000, !dbg !737
  %70 = add nsw i32 %69, 2130706432, !dbg !737
  %71 = bitcast i32 %70 to float, !dbg !737
  %72 = fmul float %66, %71, !dbg !737
  %73 = shl i32 %67, 23, !dbg !737
  %74 = sub i32 %73, %69, !dbg !737
  %75 = bitcast i32 %74 to float, !dbg !737
  %76 = fmul float %72, %75, !dbg !737
  %77 = tail call float @llvm.nvvm.fabs.f32(float %54), !dbg !737
  %78 = fcmp ogt float %77, 1.520000e+02, !dbg !737
  %79 = fcmp olt float %54, 0.000000e+00, !dbg !737
  %80 = select i1 %79, float 0.000000e+00, float 0x7FF0000000000000, !dbg !737
  %81 = select i1 %78, float %80, float %76, !dbg !737
  %82 = fcmp oeq float %13, 0.000000e+00, !dbg !737
  br i1 %82, label %95, label %83, !dbg !737

83:                                               ; preds = %5
  %84 = fcmp uno float %14, 0.000000e+00, !dbg !737
  %85 = tail call float @llvm.nvvm.fabs.f32(float %13), !dbg !737
  %86 = fcmp uno float %85, 0.000000e+00, !dbg !737
  %87 = select i1 %84, i1 true, i1 %86, !dbg !737
  br i1 %87, label %88, label %90, !dbg !737

88:                                               ; preds = %83
  %89 = tail call float @llvm.nvvm.add.rn.f(float 1.000000e+04, float %13) #13, !dbg !737
  br label %95, !dbg !737

90:                                               ; preds = %83
  %91 = fcmp oeq float %14, 0x7FF0000000000000, !dbg !737
  br i1 %91, label %92, label %95, !dbg !737

92:                                               ; preds = %90
  %93 = fcmp olt float %13, 0.000000e+00
  %94 = select i1 %93, float 0x3F23880000000000, float 2.000000e+04
  br label %95, !dbg !737

95:                                               ; preds = %5, %88, %90, %92
  %96 = phi float [ 1.000000e+00, %5 ], [ %89, %88 ], [ %94, %92 ], [ %81, %90 ], !dbg !737
  %97 = fdiv contract float 1.000000e+00, %96, !dbg !741
  %98 = sitofp i32 %0 to float, !dbg !742
  %99 = fmul contract float %97, %98, !dbg !743
  call void @llvm.lifetime.start.p0(i64 28, ptr nonnull %6), !dbg !744
  %100 = fmul float %99, 0x3FE45F3060000000, !dbg !744
  %101 = tail call i32 @llvm.nvvm.f2i.rn(float %100) #13, !dbg !744
  %102 = sitofp i32 %101 to float, !dbg !744
  %103 = tail call float @llvm.fma.f32(float %102, float 0xBFF921FB40000000, float %99), !dbg !744
  %104 = tail call float @llvm.fma.f32(float %102, float 0xBE74442D00000000, float %103), !dbg !744
  %105 = tail call float @llvm.fma.f32(float %102, float 0xBCF84698A0000000, float %104), !dbg !744
  %106 = tail call float @llvm.nvvm.fabs.f32(float %99), !dbg !744
  %107 = fcmp ult float %106, 1.056150e+05, !dbg !744
  br i1 %107, label %176, label %108, !dbg !744

108:                                              ; preds = %95
  %109 = fcmp oeq float %106, 0x7FF0000000000000, !dbg !744
  br i1 %109, label %110, label %112, !dbg !744

110:                                              ; preds = %108
  %111 = tail call float @llvm.nvvm.mul.rn.f(float %99, float 0.000000e+00) #13, !dbg !744
  br label %176, !dbg !744

112:                                              ; preds = %108
  %113 = bitcast float %99 to i32, !dbg !744
  %114 = shl i32 %113, 8, !dbg !744
  %115 = or i32 %114, -2147483648, !dbg !744
  br label %116, !dbg !744

116:                                              ; preds = %112, %116
  %117 = phi i32 [ 0, %112 ], [ %126, %116 ]
  %118 = phi i32 [ 0, %112 ], [ %124, %116 ]
  %119 = zext nneg i32 %117 to i64, !dbg !744
  %120 = getelementptr inbounds nuw [6 x i32], ptr addrspace(1) @__cudart_i2opi_f, i64 0, i64 %119, !dbg !744
  %121 = load i32, ptr addrspace(1) %120, align 4, !dbg !744
  %122 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 %121, i32 %115, i32 %118) #14, !dbg !744, !srcloc !747
  %123 = extractvalue { i32, i32 } %122, 0, !dbg !744
  %124 = extractvalue { i32, i32 } %122, 1, !dbg !744
  %125 = getelementptr inbounds nuw [7 x i32], ptr %6, i64 0, i64 %119, !dbg !744
  store i32 %123, ptr %125, align 4, !dbg !744
  %126 = add nuw nsw i32 %117, 1, !dbg !744
  %127 = icmp eq i32 %126, 6, !dbg !744
  br i1 %127, label %128, label %116, !dbg !744, !llvm.loop !748

128:                                              ; preds = %116
  %129 = lshr i32 %113, 23, !dbg !744
  %130 = and i32 %129, 224, !dbg !744
  %131 = add nsw i32 %130, -128, !dbg !744
  %132 = lshr exact i32 %131, 5, !dbg !744
  %133 = getelementptr inbounds nuw i8, ptr %6, i64 24, !dbg !744
  store i32 %124, ptr %133, align 4, !dbg !744
  %134 = sub nsw i32 6, %132, !dbg !744
  %135 = sext i32 %134 to i64, !dbg !744
  %136 = getelementptr inbounds [7 x i32], ptr %6, i64 0, i64 %135, !dbg !744
  %137 = load i32, ptr %136, align 4, !dbg !744
  %138 = sub nsw i32 5, %132, !dbg !744
  %139 = sext i32 %138 to i64, !dbg !744
  %140 = getelementptr inbounds [7 x i32], ptr %6, i64 0, i64 %139, !dbg !744
  %141 = load i32, ptr %140, align 4, !dbg !744
  %142 = freeze i32 %141, !dbg !744
  %143 = and i32 %113, 260046848, !dbg !744
  %144 = icmp eq i32 %143, 0, !dbg !744
  br i1 %144, label %151, label %145, !dbg !744

145:                                              ; preds = %128
  %146 = sub nsw i32 4, %132, !dbg !744
  %147 = sext i32 %146 to i64
  %148 = getelementptr inbounds [7 x i32], ptr %6, i64 0, i64 %147
  %149 = load i32, ptr %148, align 4, !dbg !744
  %150 = tail call i32 @llvm.fshl.i32(i32 %142, i32 %149, i32 %129), !dbg !744
  br label %151, !dbg !744

151:                                              ; preds = %145, %128
  %152 = phi i32 [ %150, %145 ], [ %142, %128 ], !dbg !744
  %153 = tail call i32 @llvm.fshl.i32(i32 %137, i32 %142, i32 %129), !dbg !744
  %154 = lshr i32 %153, 30, !dbg !744
  %155 = tail call i32 @llvm.fshl.i32(i32 %153, i32 %152, i32 2), !dbg !744
  %156 = shl i32 %152, 2, !dbg !744
  %157 = lshr i32 %155, 31, !dbg !744
  %158 = add nuw nsw i32 %157, %154, !dbg !744
  %159 = sub nsw i32 0, %158, !dbg !744
  %160 = icmp slt i32 %113, 0, !dbg !744
  %161 = select i1 %160, i32 %159, i32 %158, !dbg !744
  %162 = xor i32 %155, %113, !dbg !744
  %163 = ashr i32 %155, 31, !dbg !744
  %164 = xor i32 %163, %155, !dbg !744
  %165 = xor i32 %163, %156, !dbg !744
  %166 = zext i32 %164 to i64, !dbg !744
  %167 = shl nuw i64 %166, 32, !dbg !744
  %168 = zext i32 %165 to i64, !dbg !744
  %169 = or disjoint i64 %167, %168, !dbg !744
  %170 = sitofp i64 %169 to double, !dbg !744
  %171 = fmul double %170, 0x3BF921FB54442D19, !dbg !744
  %172 = fptrunc double %171 to float, !dbg !744
  %173 = fneg float %172, !dbg !744
  %174 = icmp slt i32 %162, 0, !dbg !744
  %175 = select i1 %174, float %173, float %172, !dbg !744
  br label %176, !dbg !744

176:                                              ; preds = %95, %110, %151
  %177 = phi i32 [ %101, %95 ], [ 0, %110 ], [ %161, %151 ], !dbg !744
  %178 = phi float [ %105, %95 ], [ %111, %110 ], [ %175, %151 ], !dbg !744
  %179 = add i32 %177, 1, !dbg !744
  %180 = tail call float @llvm.nvvm.mul.rn.f(float %178, float %178) #13, !dbg !744
  %181 = and i32 %177, 1, !dbg !744
  %182 = icmp eq i32 %181, 0, !dbg !744
  %183 = select i1 %182, float 1.000000e+00, float %178, !dbg !744
  %184 = tail call float @llvm.fma.f32(float %180, float %183, float 0.000000e+00), !dbg !744
  %185 = tail call float @llvm.fma.f32(float %180, float 0x3EF9758000000000, float 0xBF56C0FDA0000000), !dbg !744
  %186 = select i1 %182, float %185, float 0xBF29A82A60000000, !dbg !744
  %187 = select i1 %182, float 0x3FA5555760000000, float 0x3F8110BC80000000, !dbg !744
  %188 = tail call float @llvm.fma.f32(float %186, float %180, float %187), !dbg !744
  %189 = select i1 %182, float 0xBFDFFFFFE0000000, float 0xBFC5555500000000, !dbg !744
  %190 = tail call float @llvm.fma.f32(float %188, float %180, float %189), !dbg !744
  %191 = tail call float @llvm.fma.f32(float %190, float %184, float %183), !dbg !744
  %192 = and i32 %179, 2, !dbg !744
  %193 = icmp eq i32 %192, 0, !dbg !744
  %194 = fsub float 0.000000e+00, %191, !dbg !744
  %195 = select i1 %193, float %191, float %194, !dbg !744
  call void @llvm.lifetime.end.p0(i64 28, ptr nonnull %6), !dbg !744
  call void @llvm.lifetime.start.p0(i64 28, ptr nonnull %7), !dbg !750
  br i1 %107, label %264, label %196, !dbg !750

196:                                              ; preds = %176
  %197 = fcmp oeq float %106, 0x7FF0000000000000, !dbg !750
  br i1 %197, label %198, label %200, !dbg !750

198:                                              ; preds = %196
  %199 = tail call float @llvm.nvvm.mul.rn.f(float %99, float 0.000000e+00) #13, !dbg !750
  br label %264, !dbg !750

200:                                              ; preds = %196
  %201 = bitcast float %99 to i32, !dbg !750
  %202 = shl i32 %201, 8, !dbg !750
  %203 = or i32 %202, -2147483648, !dbg !750
  br label %204, !dbg !750

204:                                              ; preds = %200, %204
  %205 = phi i32 [ 0, %200 ], [ %214, %204 ]
  %206 = phi i32 [ 0, %200 ], [ %212, %204 ]
  %207 = zext nneg i32 %205 to i64, !dbg !750
  %208 = getelementptr inbounds nuw [6 x i32], ptr addrspace(1) @__cudart_i2opi_f, i64 0, i64 %207, !dbg !750
  %209 = load i32, ptr addrspace(1) %208, align 4, !dbg !750
  %210 = tail call { i32, i32 } asm "{\0A\09mad.lo.cc.u32   $0, $2, $3, $4;\0A\09madc.hi.u32     $1, $2, $3,  0;\0A\09}", "=r,=r,r,r,r"(i32 %209, i32 %203, i32 %206) #14, !dbg !750, !srcloc !747
  %211 = extractvalue { i32, i32 } %210, 0, !dbg !750
  %212 = extractvalue { i32, i32 } %210, 1, !dbg !750
  %213 = getelementptr inbounds nuw [7 x i32], ptr %7, i64 0, i64 %207, !dbg !750
  store i32 %211, ptr %213, align 4, !dbg !750
  %214 = add nuw nsw i32 %205, 1, !dbg !750
  %215 = icmp eq i32 %214, 6, !dbg !750
  br i1 %215, label %216, label %204, !dbg !750, !llvm.loop !753

216:                                              ; preds = %204
  %217 = lshr i32 %201, 23, !dbg !750
  %218 = and i32 %217, 224, !dbg !750
  %219 = add nsw i32 %218, -128, !dbg !750
  %220 = lshr exact i32 %219, 5, !dbg !750
  %221 = getelementptr inbounds nuw i8, ptr %7, i64 24, !dbg !750
  store i32 %212, ptr %221, align 4, !dbg !750
  %222 = sub nsw i32 6, %220, !dbg !750
  %223 = sext i32 %222 to i64, !dbg !750
  %224 = getelementptr inbounds [7 x i32], ptr %7, i64 0, i64 %223, !dbg !750
  %225 = load i32, ptr %224, align 4, !dbg !750
  %226 = sub nsw i32 5, %220, !dbg !750
  %227 = sext i32 %226 to i64, !dbg !750
  %228 = getelementptr inbounds [7 x i32], ptr %7, i64 0, i64 %227, !dbg !750
  %229 = load i32, ptr %228, align 4, !dbg !750
  %230 = freeze i32 %229, !dbg !750
  %231 = and i32 %201, 260046848, !dbg !750
  %232 = icmp eq i32 %231, 0, !dbg !750
  br i1 %232, label %239, label %233, !dbg !750

233:                                              ; preds = %216
  %234 = sub nsw i32 4, %220, !dbg !750
  %235 = sext i32 %234 to i64
  %236 = getelementptr inbounds [7 x i32], ptr %7, i64 0, i64 %235
  %237 = load i32, ptr %236, align 4, !dbg !750
  %238 = tail call i32 @llvm.fshl.i32(i32 %230, i32 %237, i32 %217), !dbg !750
  br label %239, !dbg !750

239:                                              ; preds = %233, %216
  %240 = phi i32 [ %238, %233 ], [ %230, %216 ], !dbg !750
  %241 = tail call i32 @llvm.fshl.i32(i32 %225, i32 %230, i32 %217), !dbg !750
  %242 = lshr i32 %241, 30, !dbg !750
  %243 = tail call i32 @llvm.fshl.i32(i32 %241, i32 %240, i32 2), !dbg !750
  %244 = shl i32 %240, 2, !dbg !750
  %245 = lshr i32 %243, 31, !dbg !750
  %246 = add nuw nsw i32 %245, %242, !dbg !750
  %247 = sub nsw i32 0, %246, !dbg !750
  %248 = icmp slt i32 %201, 0, !dbg !750
  %249 = select i1 %248, i32 %247, i32 %246, !dbg !750
  %250 = xor i32 %243, %201, !dbg !750
  %251 = ashr i32 %243, 31, !dbg !750
  %252 = xor i32 %251, %243, !dbg !750
  %253 = xor i32 %251, %244, !dbg !750
  %254 = zext i32 %252 to i64, !dbg !750
  %255 = shl nuw i64 %254, 32, !dbg !750
  %256 = zext i32 %253 to i64, !dbg !750
  %257 = or disjoint i64 %255, %256, !dbg !750
  %258 = sitofp i64 %257 to double, !dbg !750
  %259 = fmul double %258, 0x3BF921FB54442D19, !dbg !750
  %260 = fptrunc double %259 to float, !dbg !750
  %261 = fneg float %260, !dbg !750
  %262 = icmp slt i32 %250, 0, !dbg !750
  %263 = select i1 %262, float %261, float %260, !dbg !750
  br label %264, !dbg !750

264:                                              ; preds = %176, %198, %239
  %265 = phi i32 [ %101, %176 ], [ 0, %198 ], [ %249, %239 ], !dbg !750
  %266 = phi float [ %105, %176 ], [ %199, %198 ], [ %263, %239 ], !dbg !750
  %267 = tail call float @llvm.nvvm.mul.rn.f(float %266, float %266) #13, !dbg !750
  %268 = and i32 %265, 1, !dbg !750
  %269 = icmp eq i32 %268, 0, !dbg !750
  %270 = select i1 %269, float %266, float 1.000000e+00, !dbg !750
  %271 = tail call float @llvm.fma.f32(float %267, float %270, float 0.000000e+00), !dbg !750
  %272 = tail call float @llvm.fma.f32(float %267, float 0x3EF9758000000000, float 0xBF56C0FDA0000000), !dbg !750
  %273 = select i1 %269, float 0xBF29A82A60000000, float %272, !dbg !750
  %274 = select i1 %269, float 0x3F8110BC80000000, float 0x3FA5555760000000, !dbg !750
  %275 = tail call float @llvm.fma.f32(float %273, float %267, float %274), !dbg !750
  %276 = select i1 %269, float 0xBFC5555500000000, float 0xBFDFFFFFE0000000, !dbg !750
  %277 = tail call float @llvm.fma.f32(float %275, float %267, float %276), !dbg !750
  %278 = tail call float @llvm.fma.f32(float %277, float %271, float %270), !dbg !750
  %279 = and i32 %265, 2, !dbg !750
  %280 = icmp eq i32 %279, 0, !dbg !750
  %281 = fsub float 0.000000e+00, %278, !dbg !750
  %282 = select i1 %280, float %278, float %281, !dbg !750
  call void @llvm.lifetime.end.p0(i64 28, ptr nonnull %7), !dbg !750
  %283 = icmp slt i32 %9, %3, !dbg !754
  %284 = zext nneg i32 %9 to i64
  %285 = getelementptr inbounds nuw float, ptr %1, i64 %284, !dbg !755
  %286 = load float, ptr %285, align 4, !dbg !755, !tbaa !26
  %287 = getelementptr i8, ptr %285, i64 4, !dbg !756
  %288 = load float, ptr %287, align 4, !dbg !756, !tbaa !26
  %289 = fmul contract float %195, %286, !dbg !757
  %290 = fmul contract float %282, %288, !dbg !758
  %291 = fsub contract float %289, %290, !dbg !759
  store float %291, ptr %285, align 4, !dbg !760, !tbaa !26
  %292 = fmul contract float %282, %286, !dbg !761
  %293 = fmul contract float %195, %288, !dbg !762
  %294 = fadd contract float %292, %293, !dbg !763
  store float %294, ptr %287, align 4, !dbg !764, !tbaa !26
  br i1 %283, label %295, label %306, !dbg !765

295:                                              ; preds = %264
  %296 = getelementptr inbounds nuw float, ptr %2, i64 %284
  %297 = getelementptr i8, ptr %296, i64 4
  %298 = load float, ptr %296, align 4, !tbaa !26
  %299 = load float, ptr %297, align 4, !tbaa !26
  %300 = fmul contract float %195, %298, !dbg !757
  %301 = fmul contract float %282, %299, !dbg !758
  %302 = fsub contract float %300, %301, !dbg !759
  %303 = fmul contract float %282, %298, !dbg !761
  %304 = fmul contract float %195, %299, !dbg !762
  %305 = fadd contract float %303, %304, !dbg !763
  store float %302, ptr %296, align 4, !dbg !766, !tbaa !26
  store float %305, ptr %297, align 4, !dbg !766, !tbaa !26
  br label %306, !dbg !767

306:                                              ; preds = %295, %264
  ret void, !dbg !767
}

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z27multi_head_attention_kerneliiPfS_S_S_S_iiii(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3, ptr noundef writeonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #0 !dbg !768 {
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !769
  %13 = mul nsw i32 %9, %12, !dbg !772
  %14 = sext i32 %13 to i64, !dbg !773
  %15 = getelementptr inbounds float, ptr %2, i64 %14, !dbg !773
  %16 = mul nsw i32 %1, %12, !dbg !774
  %17 = sext i32 %16 to i64, !dbg !775
  %18 = getelementptr inbounds float, ptr %3, i64 %17, !dbg !775
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !776
  %20 = icmp sgt i32 %19, %0, !dbg !778
  br i1 %20, label %21, label %23, !dbg !779

21:                                               ; preds = %11
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !780
  br label %38, !dbg !779

23:                                               ; preds = %11
  %24 = sext i32 %10 to i64
  %25 = getelementptr inbounds float, ptr %5, i64 %24
  %26 = sdiv i32 %12, %8
  %27 = mul nsw i32 %26, %9
  %28 = sext i32 %27 to i64
  %29 = getelementptr float, ptr %25, i64 %28, !dbg !779
  %30 = icmp sgt i32 %9, 0
  %31 = sitofp i32 %9 to float
  %32 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %31) #13
  %33 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x()
  %34 = and i32 %9, 3
  %35 = icmp ult i32 %9, 4
  %36 = and i32 %9, 2147483644
  %37 = icmp eq i32 %34, 0
  br label %324, !dbg !779

38:                                               ; preds = %348, %21
  %39 = phi i32 [ %22, %21 ], [ %33, %348 ], !dbg !780
  tail call void @llvm.nvvm.barrier0(), !dbg !783
  tail call void @llvm.experimental.noalias.scope.decl(metadata !784), !dbg !787
  br i1 %20, label %44, label %40, !dbg !788

40:                                               ; preds = %38
  %41 = zext nneg i32 %19 to i64
  %42 = getelementptr inbounds nuw float, ptr %18, i64 %41
  %43 = load float, ptr %42, align 4, !dbg !789, !tbaa !26, !alias.scope !784
  br label %44, !dbg !788

44:                                               ; preds = %40, %38
  %45 = phi contract float [ %43, %40 ], [ 0.000000e+00, %38 ], !dbg !788
  %46 = add nuw nsw i32 %19, %39, !dbg !790
  %47 = icmp sgt i32 %46, %0, !dbg !791
  br i1 %47, label %48, label %189, !dbg !792

48:                                               ; preds = %189, %44
  %49 = phi float [ %45, %44 ], [ %196, %189 ], !dbg !793
  %50 = lshr i32 %19, 5, !dbg !794
  %51 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #11, !dbg !798, !srcloc !46
  %52 = zext nneg i32 %50 to i64, !dbg !800
  %53 = bitcast float %49 to i32, !dbg !802
  %54 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %53, i32 1, i32 31, i32 -1) #12, !dbg !809, !noalias !784, !srcloc !324
  %55 = bitcast i32 %54 to float, !dbg !811
  %56 = icmp sgt i32 %51, 30, !dbg !812
  %57 = fcmp contract olt float %49, %55
  %58 = select contract i1 %57, float %55, float %49
  %59 = select i1 %56, float %49, float %58, !dbg !812
  %60 = bitcast float %59 to i32, !dbg !813
  %61 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %60, i32 2, i32 31, i32 -1) #12, !dbg !818, !noalias !784, !srcloc !324
  %62 = bitcast i32 %61 to float, !dbg !820
  %63 = icmp sgt i32 %51, 29, !dbg !821
  %64 = fcmp contract olt float %59, %62
  %65 = select contract i1 %64, float %62, float %59
  %66 = select i1 %63, float %59, float %65, !dbg !821
  %67 = bitcast float %66 to i32, !dbg !822
  %68 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %67, i32 4, i32 31, i32 -1) #12, !dbg !827, !noalias !784, !srcloc !324
  %69 = bitcast i32 %68 to float, !dbg !829
  %70 = icmp sgt i32 %51, 27, !dbg !830
  %71 = fcmp contract olt float %66, %69
  %72 = select contract i1 %71, float %69, float %66
  %73 = select i1 %70, float %66, float %72, !dbg !830
  %74 = bitcast float %73 to i32, !dbg !831
  %75 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %74, i32 8, i32 31, i32 -1) #12, !dbg !836, !noalias !784, !srcloc !324
  %76 = bitcast i32 %75 to float, !dbg !838
  %77 = icmp sgt i32 %51, 23, !dbg !839
  %78 = fcmp contract olt float %73, %76
  %79 = select contract i1 %78, float %76, float %73
  %80 = select i1 %77, float %73, float %79, !dbg !839
  %81 = bitcast float %80 to i32, !dbg !840
  %82 = tail call noundef i32 asm sideeffect "shfl.sync.down.b32 $0, $1, $2, $3, $4;", "=r,r,r,r,r"(i32 %81, i32 16, i32 31, i32 -1) #12, !dbg !845, !noalias !784, !srcloc !324
  %83 = bitcast i32 %82 to float, !dbg !847
  %84 = icmp sgt i32 %51, 15, !dbg !848
  %85 = fcmp contract olt float %80, %83
  %86 = select contract i1 %85, float %83, float %80
  %87 = select i1 %84, float %80, float %86, !dbg !848
  %88 = icmp eq i32 %51, 0, !dbg !849
  br i1 %88, label %89, label %91, !dbg !849

89:                                               ; preds = %48
  %90 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 32), i64 %52
  store float %86, ptr %90, align 4, !dbg !851, !tbaa !26, !noalias !784
  br label %91, !dbg !853

91:                                               ; preds = %89, %48
  tail call void @llvm.nvvm.barrier0(), !dbg !854, !noalias !784
  %92 = icmp eq i32 %19, 0, !dbg !856
  br i1 %92, label %93, label %187, !dbg !856

93:                                               ; preds = %91
  %94 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36), align 4, !dbg !857, !tbaa !26, !noalias !784
  %95 = fcmp contract ogt float %94, %87, !dbg !859
  %96 = select contract i1 %95, float %94, float %87, !dbg !859
  %97 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40), align 4, !dbg !861, !tbaa !26, !noalias !784
  %98 = fcmp contract ogt float %97, %96, !dbg !863
  %99 = select contract i1 %98, float %97, float %96, !dbg !863
  %100 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44), align 4, !dbg !865, !tbaa !26, !noalias !784
  %101 = fcmp contract ogt float %100, %99, !dbg !867
  %102 = select contract i1 %101, float %100, float %99, !dbg !867
  %103 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48), align 4, !dbg !869, !tbaa !26, !noalias !784
  %104 = fcmp contract ogt float %103, %102, !dbg !871
  %105 = select contract i1 %104, float %103, float %102, !dbg !871
  %106 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52), align 4, !dbg !873, !tbaa !26, !noalias !784
  %107 = fcmp contract ogt float %106, %105, !dbg !875
  %108 = select contract i1 %107, float %106, float %105, !dbg !875
  %109 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56), align 4, !dbg !877, !tbaa !26, !noalias !784
  %110 = fcmp contract ogt float %109, %108, !dbg !879
  %111 = select contract i1 %110, float %109, float %108, !dbg !879
  %112 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60), align 4, !dbg !881, !tbaa !26, !noalias !784
  %113 = fcmp contract ogt float %112, %111, !dbg !883
  %114 = select contract i1 %113, float %112, float %111, !dbg !883
  %115 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64), align 4, !dbg !885, !tbaa !26, !noalias !784
  %116 = fcmp contract ogt float %115, %114, !dbg !887
  %117 = select contract i1 %116, float %115, float %114, !dbg !887
  %118 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68), align 4, !dbg !889, !tbaa !26, !noalias !784
  %119 = fcmp contract ogt float %118, %117, !dbg !891
  %120 = select contract i1 %119, float %118, float %117, !dbg !891
  %121 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72), align 4, !dbg !893, !tbaa !26, !noalias !784
  %122 = fcmp contract ogt float %121, %120, !dbg !895
  %123 = select contract i1 %122, float %121, float %120, !dbg !895
  %124 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76), align 4, !dbg !897, !tbaa !26, !noalias !784
  %125 = fcmp contract ogt float %124, %123, !dbg !899
  %126 = select contract i1 %125, float %124, float %123, !dbg !899
  %127 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80), align 4, !dbg !901, !tbaa !26, !noalias !784
  %128 = fcmp contract ogt float %127, %126, !dbg !903
  %129 = select contract i1 %128, float %127, float %126, !dbg !903
  %130 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84), align 4, !dbg !905, !tbaa !26, !noalias !784
  %131 = fcmp contract ogt float %130, %129, !dbg !907
  %132 = select contract i1 %131, float %130, float %129, !dbg !907
  %133 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88), align 4, !dbg !909, !tbaa !26, !noalias !784
  %134 = fcmp contract ogt float %133, %132, !dbg !911
  %135 = select contract i1 %134, float %133, float %132, !dbg !911
  %136 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92), align 4, !dbg !913, !tbaa !26, !noalias !784
  %137 = fcmp contract ogt float %136, %135, !dbg !915
  %138 = select contract i1 %137, float %136, float %135, !dbg !915
  %139 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96), align 4, !dbg !917, !tbaa !26, !noalias !784
  %140 = fcmp contract ogt float %139, %138, !dbg !919
  %141 = select contract i1 %140, float %139, float %138, !dbg !919
  %142 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100), align 4, !dbg !921, !tbaa !26, !noalias !784
  %143 = fcmp contract ogt float %142, %141, !dbg !923
  %144 = select contract i1 %143, float %142, float %141, !dbg !923
  %145 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104), align 4, !dbg !925, !tbaa !26, !noalias !784
  %146 = fcmp contract ogt float %145, %144, !dbg !927
  %147 = select contract i1 %146, float %145, float %144, !dbg !927
  %148 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108), align 4, !dbg !929, !tbaa !26, !noalias !784
  %149 = fcmp contract ogt float %148, %147, !dbg !931
  %150 = select contract i1 %149, float %148, float %147, !dbg !931
  %151 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112), align 4, !dbg !933, !tbaa !26, !noalias !784
  %152 = fcmp contract ogt float %151, %150, !dbg !935
  %153 = select contract i1 %152, float %151, float %150, !dbg !935
  %154 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116), align 4, !dbg !937, !tbaa !26, !noalias !784
  %155 = fcmp contract ogt float %154, %153, !dbg !939
  %156 = select contract i1 %155, float %154, float %153, !dbg !939
  %157 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120), align 4, !dbg !941, !tbaa !26, !noalias !784
  %158 = fcmp contract ogt float %157, %156, !dbg !943
  %159 = select contract i1 %158, float %157, float %156, !dbg !943
  %160 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124), align 4, !dbg !945, !tbaa !26, !noalias !784
  %161 = fcmp contract ogt float %160, %159, !dbg !947
  %162 = select contract i1 %161, float %160, float %159, !dbg !947
  %163 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128), align 4, !dbg !949, !tbaa !26, !noalias !784
  %164 = fcmp contract ogt float %163, %162, !dbg !951
  %165 = select contract i1 %164, float %163, float %162, !dbg !951
  %166 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132), align 4, !dbg !953, !tbaa !26, !noalias !784
  %167 = fcmp contract ogt float %166, %165, !dbg !955
  %168 = select contract i1 %167, float %166, float %165, !dbg !955
  %169 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136), align 4, !dbg !957, !tbaa !26, !noalias !784
  %170 = fcmp contract ogt float %169, %168, !dbg !959
  %171 = select contract i1 %170, float %169, float %168, !dbg !959
  %172 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140), align 4, !dbg !961, !tbaa !26, !noalias !784
  %173 = fcmp contract ogt float %172, %171, !dbg !963
  %174 = select contract i1 %173, float %172, float %171, !dbg !963
  %175 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144), align 4, !dbg !965, !tbaa !26, !noalias !784
  %176 = fcmp contract ogt float %175, %174, !dbg !967
  %177 = select contract i1 %176, float %175, float %174, !dbg !967
  %178 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148), align 4, !dbg !969, !tbaa !26, !noalias !784
  %179 = fcmp contract ogt float %178, %177, !dbg !971
  %180 = select contract i1 %179, float %178, float %177, !dbg !971
  %181 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152), align 4, !dbg !973, !tbaa !26, !noalias !784
  %182 = fcmp contract ogt float %181, %180, !dbg !975
  %183 = select contract i1 %182, float %181, float %180, !dbg !975
  %184 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156), align 4, !dbg !977, !tbaa !26, !noalias !784
  %185 = fcmp contract ogt float %184, %183, !dbg !979
  %186 = select contract i1 %185, float %184, float %183, !dbg !979
  br label %187, !dbg !981

187:                                              ; preds = %93, %91
  %188 = phi float [ %186, %93 ], [ %87, %91 ]
  br i1 %92, label %199, label %200, !dbg !982

189:                                              ; preds = %44, %189
  %190 = phi i32 [ %197, %189 ], [ %46, %44 ]
  %191 = phi float [ %196, %189 ], [ %45, %44 ]
  %192 = zext nneg i32 %190 to i64, !dbg !983
  %193 = getelementptr inbounds nuw float, ptr %18, i64 %192, !dbg !983
  %194 = load float, ptr %193, align 4, !dbg !983, !tbaa !26, !alias.scope !784
  %195 = fcmp contract ogt float %194, %191, !dbg !984
  %196 = select i1 %195, float %194, float %191, !dbg !984
  %197 = add nuw nsw i32 %190, %39, !dbg !790
  %198 = icmp sgt i32 %197, %0, !dbg !791
  br i1 %198, label %48, label %189, !dbg !792, !llvm.loop !985

199:                                              ; preds = %187
  store float %188, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !987, !tbaa !26, !noalias !784
  br label %200, !dbg !988

200:                                              ; preds = %199, %187
  tail call void @llvm.nvvm.barrier0(), !dbg !989, !noalias !784
  %201 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !990, !tbaa !26, !noalias !784
  br i1 %20, label %202, label %279, !dbg !991

202:                                              ; preds = %279, %200
  %203 = phi float [ 0.000000e+00, %200 ], [ %298, %279 ], !dbg !793
  %204 = tail call noundef i32 asm "mov.u32 $0, %laneid;", "=r"() #11, !dbg !992, !srcloc !46
  %205 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %203, i32 1, i32 31, float %203, i32 -1) #12, !dbg !997, !noalias !784, !srcloc !61
  %206 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %205, i32 2, i32 31, float %205, i32 -1) #12, !dbg !1004, !noalias !784, !srcloc !61
  %207 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %206, i32 4, i32 31, float %206, i32 -1) #12, !dbg !1008, !noalias !784, !srcloc !61
  %208 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %207, i32 8, i32 31, float %207, i32 -1) #12, !dbg !1012, !noalias !784, !srcloc !61
  %209 = tail call contract noundef float asm sideeffect "{  .reg .f32 r0;  .reg .pred p;  shfl.sync.down.b32 r0|p, $1, $2, $3, $5;  @p add.f32 r0, r0, $4;  mov.f32 $0, r0;}", "=f,f,r,r,f,r"(float %208, i32 16, i32 31, float %208, i32 -1) #12, !dbg !1016, !noalias !784, !srcloc !61
  %210 = icmp eq i32 %204, 0, !dbg !1020
  br i1 %210, label %211, label %213, !dbg !1020

211:                                              ; preds = %202
  %212 = getelementptr inbounds nuw float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 32), i64 %52
  store float %209, ptr %212, align 4, !dbg !1022, !tbaa !26, !noalias !784
  br label %213, !dbg !1024

213:                                              ; preds = %211, %202
  tail call void @llvm.nvvm.barrier0(), !dbg !1025, !noalias !784
  br i1 %92, label %214, label %277, !dbg !1027

214:                                              ; preds = %213
  %215 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 36), align 4, !dbg !1028, !tbaa !26, !noalias !784
  %216 = fadd contract float %209, %215, !dbg !1030
  %217 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 40), align 4, !dbg !1032, !tbaa !26, !noalias !784
  %218 = fadd contract float %216, %217, !dbg !1034
  %219 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 44), align 4, !dbg !1036, !tbaa !26, !noalias !784
  %220 = fadd contract float %218, %219, !dbg !1038
  %221 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 48), align 4, !dbg !1040, !tbaa !26, !noalias !784
  %222 = fadd contract float %220, %221, !dbg !1042
  %223 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 52), align 4, !dbg !1044, !tbaa !26, !noalias !784
  %224 = fadd contract float %222, %223, !dbg !1046
  %225 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 56), align 4, !dbg !1048, !tbaa !26, !noalias !784
  %226 = fadd contract float %224, %225, !dbg !1050
  %227 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 60), align 4, !dbg !1052, !tbaa !26, !noalias !784
  %228 = fadd contract float %226, %227, !dbg !1054
  %229 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 64), align 4, !dbg !1056, !tbaa !26, !noalias !784
  %230 = fadd contract float %228, %229, !dbg !1058
  %231 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 68), align 4, !dbg !1060, !tbaa !26, !noalias !784
  %232 = fadd contract float %230, %231, !dbg !1062
  %233 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 72), align 4, !dbg !1064, !tbaa !26, !noalias !784
  %234 = fadd contract float %232, %233, !dbg !1066
  %235 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 76), align 4, !dbg !1068, !tbaa !26, !noalias !784
  %236 = fadd contract float %234, %235, !dbg !1070
  %237 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 80), align 4, !dbg !1072, !tbaa !26, !noalias !784
  %238 = fadd contract float %236, %237, !dbg !1074
  %239 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 84), align 4, !dbg !1076, !tbaa !26, !noalias !784
  %240 = fadd contract float %238, %239, !dbg !1078
  %241 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 88), align 4, !dbg !1080, !tbaa !26, !noalias !784
  %242 = fadd contract float %240, %241, !dbg !1082
  %243 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 92), align 4, !dbg !1084, !tbaa !26, !noalias !784
  %244 = fadd contract float %242, %243, !dbg !1086
  %245 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 96), align 4, !dbg !1088, !tbaa !26, !noalias !784
  %246 = fadd contract float %244, %245, !dbg !1090
  %247 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 100), align 4, !dbg !1092, !tbaa !26, !noalias !784
  %248 = fadd contract float %246, %247, !dbg !1094
  %249 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 104), align 4, !dbg !1096, !tbaa !26, !noalias !784
  %250 = fadd contract float %248, %249, !dbg !1098
  %251 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 108), align 4, !dbg !1100, !tbaa !26, !noalias !784
  %252 = fadd contract float %250, %251, !dbg !1102
  %253 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 112), align 4, !dbg !1104, !tbaa !26, !noalias !784
  %254 = fadd contract float %252, %253, !dbg !1106
  %255 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 116), align 4, !dbg !1108, !tbaa !26, !noalias !784
  %256 = fadd contract float %254, %255, !dbg !1110
  %257 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 120), align 4, !dbg !1112, !tbaa !26, !noalias !784
  %258 = fadd contract float %256, %257, !dbg !1114
  %259 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 124), align 4, !dbg !1116, !tbaa !26, !noalias !784
  %260 = fadd contract float %258, %259, !dbg !1118
  %261 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 128), align 4, !dbg !1120, !tbaa !26, !noalias !784
  %262 = fadd contract float %260, %261, !dbg !1122
  %263 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 132), align 4, !dbg !1124, !tbaa !26, !noalias !784
  %264 = fadd contract float %262, %263, !dbg !1126
  %265 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 136), align 4, !dbg !1128, !tbaa !26, !noalias !784
  %266 = fadd contract float %264, %265, !dbg !1130
  %267 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 140), align 4, !dbg !1132, !tbaa !26, !noalias !784
  %268 = fadd contract float %266, %267, !dbg !1134
  %269 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 144), align 4, !dbg !1136, !tbaa !26, !noalias !784
  %270 = fadd contract float %268, %269, !dbg !1138
  %271 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 148), align 4, !dbg !1140, !tbaa !26, !noalias !784
  %272 = fadd contract float %270, %271, !dbg !1142
  %273 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 152), align 4, !dbg !1144, !tbaa !26, !noalias !784
  %274 = fadd contract float %272, %273, !dbg !1146
  %275 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE4temp to ptr), i64 156), align 4, !dbg !1148, !tbaa !26, !noalias !784
  %276 = fadd contract float %274, %275, !dbg !1150
  br label %277, !dbg !1152

277:                                              ; preds = %214, %213
  %278 = phi float [ %276, %214 ], [ %209, %213 ]
  br i1 %92, label %301, label %302, !dbg !1153

279:                                              ; preds = %200, %279
  %280 = phi i32 [ %299, %279 ], [ %19, %200 ]
  %281 = phi float [ %298, %279 ], [ 0.000000e+00, %200 ]
  %282 = zext nneg i32 %280 to i64, !dbg !1154
  %283 = getelementptr inbounds nuw float, ptr %18, i64 %282, !dbg !1154
  %284 = load float, ptr %283, align 4, !dbg !1154, !tbaa !26, !alias.scope !784
  %285 = fsub contract float %284, %201, !dbg !1155
  %286 = tail call float @llvm.fma.f32(float %285, float 0x3F777313A0000000, float 5.000000e-01), !dbg !1156
  %287 = tail call float @llvm.nvvm.saturate.f(float %286) #13, !dbg !1156
  %288 = tail call float @llvm.nvvm.fma.rm.f(float %287, float 2.520000e+02, float 0x4168000020000000) #13, !dbg !1156
  %289 = fadd float %288, 0xC168000FE0000000, !dbg !1156
  %290 = fneg float %289, !dbg !1156
  %291 = tail call float @llvm.fma.f32(float %285, float 0x3FF7154760000000, float %290), !dbg !1156
  %292 = tail call float @llvm.fma.f32(float %285, float 0x3E54AE0C00000000, float %291), !dbg !1156
  %293 = bitcast float %288 to i32, !dbg !1156
  %294 = shl i32 %293, 23, !dbg !1156
  %295 = bitcast i32 %294 to float, !dbg !1156
  %296 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %292) #13, !dbg !1156
  %297 = fmul float %296, %295, !dbg !1156
  store float %297, ptr %283, align 4, !dbg !1158, !tbaa !26, !alias.scope !784
  %298 = fadd contract float %281, %297, !dbg !1159
  %299 = add nuw nsw i32 %280, %39, !dbg !1160
  %300 = icmp sgt i32 %299, %0, !dbg !1161
  br i1 %300, label %202, label %279, !dbg !991, !llvm.loop !1162

301:                                              ; preds = %277
  store float %278, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !1164, !tbaa !26, !noalias !784
  br label %302, !dbg !1165

302:                                              ; preds = %301, %277
  tail call void @llvm.nvvm.barrier0(), !dbg !1166, !noalias !784
  %303 = load float, ptr addrspacecast (ptr addrspace(3) @_ZZ11softmax_gpuPfiE10shared_val to ptr), align 4, !dbg !1167, !tbaa !26, !noalias !784
  br i1 %20, label %312, label %304, !dbg !1168

304:                                              ; preds = %302, %304
  %305 = phi i32 [ %310, %304 ], [ %19, %302 ]
  %306 = zext nneg i32 %305 to i64, !dbg !1169
  %307 = getelementptr inbounds nuw float, ptr %18, i64 %306, !dbg !1169
  %308 = load float, ptr %307, align 4, !dbg !1170, !tbaa !26, !alias.scope !784
  %309 = fdiv contract float %308, %303, !dbg !1170
  store float %309, ptr %307, align 4, !dbg !1170, !tbaa !26, !alias.scope !784
  %310 = add nuw nsw i32 %305, %39, !dbg !1171
  %311 = icmp sgt i32 %310, %0, !dbg !1172
  br i1 %311, label %312, label %304, !dbg !1168, !llvm.loop !1173

312:                                              ; preds = %304, %302
  tail call void @llvm.nvvm.barrier0(), !dbg !1175
  %313 = getelementptr inbounds float, ptr %4, i64 %14, !dbg !1176
  %314 = icmp slt i32 %19, %9, !dbg !1177
  br i1 %314, label %315, label %404, !dbg !1178

315:                                              ; preds = %312
  %316 = icmp slt i32 %0, 0
  %317 = sext i32 %10 to i64
  %318 = getelementptr inbounds float, ptr %6, i64 %317
  %319 = add i32 %0, 1, !dbg !1178
  %320 = icmp eq i32 %0, 0
  %321 = and i32 %319, -2
  %322 = and i32 %0, 1
  %323 = icmp eq i32 %322, 0
  br label %393, !dbg !1178

324:                                              ; preds = %23, %348
  %325 = phi i32 [ %19, %23 ], [ %353, %348 ]
  %326 = mul nsw i32 %325, %7, !dbg !1179
  %327 = sext i32 %326 to i64, !dbg !1180
  %328 = getelementptr float, ptr %29, i64 %327, !dbg !1181
  br i1 %30, label %329, label %348, !dbg !1182

329:                                              ; preds = %324
  br i1 %35, label %330, label %355, !dbg !1182

330:                                              ; preds = %355, %329
  %331 = phi float [ poison, %329 ], [ %389, %355 ]
  %332 = phi float [ 0.000000e+00, %329 ], [ %389, %355 ]
  %333 = phi i32 [ 0, %329 ], [ %390, %355 ]
  br i1 %37, label %348, label %334, !dbg !1182

334:                                              ; preds = %330, %334
  %335 = phi float [ %344, %334 ], [ %332, %330 ]
  %336 = phi i32 [ %345, %334 ], [ %333, %330 ]
  %337 = phi i32 [ %346, %334 ], [ 0, %330 ]
  %338 = zext nneg i32 %336 to i64, !dbg !1183
  %339 = getelementptr inbounds nuw float, ptr %15, i64 %338, !dbg !1183
  %340 = load float, ptr %339, align 4, !dbg !1183, !tbaa !26
  %341 = getelementptr inbounds nuw float, ptr %328, i64 %338, !dbg !1184
  %342 = load float, ptr %341, align 4, !dbg !1184, !tbaa !26
  %343 = fmul contract float %340, %342, !dbg !1185
  %344 = fadd contract float %335, %343, !dbg !1186
  %345 = add nuw nsw i32 %336, 1, !dbg !1187
  %346 = add i32 %337, 1, !dbg !1182
  %347 = icmp eq i32 %346, %34, !dbg !1182
  br i1 %347, label %348, label %334, !dbg !1182, !llvm.loop !1188

348:                                              ; preds = %330, %334, %324
  %349 = phi float [ 0.000000e+00, %324 ], [ %331, %330 ], [ %344, %334 ], !dbg !1190
  %350 = fdiv contract float %349, %32, !dbg !1191
  %351 = sext i32 %325 to i64, !dbg !1192
  %352 = getelementptr inbounds float, ptr %18, i64 %351, !dbg !1192
  store float %350, ptr %352, align 4, !dbg !1193, !tbaa !26
  %353 = add i32 %325, %33, !dbg !1194
  %354 = icmp sgt i32 %353, %0, !dbg !778
  br i1 %354, label %38, label %324, !dbg !779, !llvm.loop !1195

355:                                              ; preds = %329, %355
  %356 = phi float [ %389, %355 ], [ 0.000000e+00, %329 ]
  %357 = phi i32 [ %390, %355 ], [ 0, %329 ]
  %358 = phi i32 [ %391, %355 ], [ 0, %329 ]
  %359 = zext nneg i32 %357 to i64, !dbg !1183
  %360 = getelementptr inbounds nuw float, ptr %15, i64 %359, !dbg !1183
  %361 = load float, ptr %360, align 4, !dbg !1183, !tbaa !26
  %362 = getelementptr inbounds nuw float, ptr %328, i64 %359, !dbg !1184
  %363 = load float, ptr %362, align 4, !dbg !1184, !tbaa !26
  %364 = fmul contract float %361, %363, !dbg !1185
  %365 = fadd contract float %356, %364, !dbg !1186
  %366 = or disjoint i32 %357, 1, !dbg !1187
  %367 = zext nneg i32 %366 to i64, !dbg !1183
  %368 = getelementptr inbounds nuw float, ptr %15, i64 %367, !dbg !1183
  %369 = load float, ptr %368, align 4, !dbg !1183, !tbaa !26
  %370 = getelementptr inbounds nuw float, ptr %328, i64 %367, !dbg !1184
  %371 = load float, ptr %370, align 4, !dbg !1184, !tbaa !26
  %372 = fmul contract float %369, %371, !dbg !1185
  %373 = fadd contract float %365, %372, !dbg !1186
  %374 = or disjoint i32 %357, 2, !dbg !1187
  %375 = zext nneg i32 %374 to i64, !dbg !1183
  %376 = getelementptr inbounds nuw float, ptr %15, i64 %375, !dbg !1183
  %377 = load float, ptr %376, align 4, !dbg !1183, !tbaa !26
  %378 = getelementptr inbounds nuw float, ptr %328, i64 %375, !dbg !1184
  %379 = load float, ptr %378, align 4, !dbg !1184, !tbaa !26
  %380 = fmul contract float %377, %379, !dbg !1185
  %381 = fadd contract float %373, %380, !dbg !1186
  %382 = or disjoint i32 %357, 3, !dbg !1187
  %383 = zext nneg i32 %382 to i64, !dbg !1183
  %384 = getelementptr inbounds nuw float, ptr %15, i64 %383, !dbg !1183
  %385 = load float, ptr %384, align 4, !dbg !1183, !tbaa !26
  %386 = getelementptr inbounds nuw float, ptr %328, i64 %383, !dbg !1184
  %387 = load float, ptr %386, align 4, !dbg !1184, !tbaa !26
  %388 = fmul contract float %385, %387, !dbg !1185
  %389 = fadd contract float %381, %388, !dbg !1186
  %390 = add nuw nsw i32 %357, 4, !dbg !1187
  %391 = add i32 %358, 4, !dbg !1182
  %392 = icmp eq i32 %391, %36, !dbg !1182
  br i1 %392, label %330, label %355, !dbg !1182, !llvm.loop !1197

393:                                              ; preds = %315, %419
  %394 = phi i32 [ %19, %315 ], [ %423, %419 ]
  br i1 %316, label %395, label %397, !dbg !1199

395:                                              ; preds = %393
  %396 = sext i32 %394 to i64, !dbg !1200
  br label %419, !dbg !1199

397:                                              ; preds = %393
  %398 = sdiv i32 %12, %8
  %399 = mul nsw i32 %398, %9
  %400 = sext i32 %399 to i64
  %401 = getelementptr float, ptr %318, i64 %400, !dbg !1199
  %402 = sext i32 %394 to i64
  %403 = getelementptr float, ptr %401, i64 %402, !dbg !1199
  br i1 %320, label %405, label %425, !dbg !1199

404:                                              ; preds = %419, %312
  ret void, !dbg !1201

405:                                              ; preds = %425, %397
  %406 = phi float [ poison, %397 ], [ %447, %425 ]
  %407 = phi i32 [ 0, %397 ], [ %448, %425 ]
  %408 = phi float [ 0.000000e+00, %397 ], [ %447, %425 ]
  br i1 %323, label %409, label %419, !dbg !1199

409:                                              ; preds = %405
  %410 = mul nsw i32 %407, %7, !dbg !1202
  %411 = sext i32 %410 to i64, !dbg !1203
  %412 = zext nneg i32 %407 to i64, !dbg !1204
  %413 = getelementptr inbounds nuw float, ptr %18, i64 %412, !dbg !1204
  %414 = load float, ptr %413, align 4, !dbg !1204, !tbaa !26
  %415 = getelementptr float, ptr %403, i64 %411, !dbg !1205
  %416 = load float, ptr %415, align 4, !dbg !1205, !tbaa !26
  %417 = fmul contract float %414, %416, !dbg !1206
  %418 = fadd contract float %408, %417, !dbg !1207
  br label %419, !dbg !1200

419:                                              ; preds = %409, %405, %395
  %420 = phi i64 [ %396, %395 ], [ %402, %405 ], [ %402, %409 ], !dbg !1200
  %421 = phi float [ 0.000000e+00, %395 ], [ %406, %405 ], [ %418, %409 ], !dbg !1190
  %422 = getelementptr inbounds float, ptr %313, i64 %420, !dbg !1200
  store float %421, ptr %422, align 4, !dbg !1208, !tbaa !26
  %423 = add i32 %394, %39, !dbg !1209
  %424 = icmp slt i32 %423, %9, !dbg !1177
  br i1 %424, label %393, label %404, !dbg !1178, !llvm.loop !1210

425:                                              ; preds = %397, %425
  %426 = phi i32 [ %448, %425 ], [ 0, %397 ]
  %427 = phi float [ %447, %425 ], [ 0.000000e+00, %397 ]
  %428 = phi i32 [ %449, %425 ], [ 0, %397 ]
  %429 = mul nsw i32 %426, %7, !dbg !1202
  %430 = sext i32 %429 to i64, !dbg !1203
  %431 = zext nneg i32 %426 to i64, !dbg !1204
  %432 = getelementptr inbounds nuw float, ptr %18, i64 %431, !dbg !1204
  %433 = load float, ptr %432, align 4, !dbg !1204, !tbaa !26
  %434 = getelementptr float, ptr %403, i64 %430, !dbg !1205
  %435 = load float, ptr %434, align 4, !dbg !1205, !tbaa !26
  %436 = fmul contract float %433, %435, !dbg !1206
  %437 = fadd contract float %427, %436, !dbg !1207
  %438 = or disjoint i32 %426, 1, !dbg !1212
  %439 = mul nsw i32 %438, %7, !dbg !1202
  %440 = sext i32 %439 to i64, !dbg !1203
  %441 = zext nneg i32 %438 to i64, !dbg !1204
  %442 = getelementptr inbounds nuw float, ptr %18, i64 %441, !dbg !1204
  %443 = load float, ptr %442, align 4, !dbg !1204, !tbaa !26
  %444 = getelementptr float, ptr %403, i64 %440, !dbg !1205
  %445 = load float, ptr %444, align 4, !dbg !1205, !tbaa !26
  %446 = fmul contract float %443, %445, !dbg !1206
  %447 = fadd contract float %437, %446, !dbg !1207
  %448 = add nuw i32 %426, 2, !dbg !1212
  %449 = add i32 %428, 2, !dbg !1199
  %450 = icmp eq i32 %449, %321, !dbg !1199
  br i1 %450, label %405, label %425, !dbg !1199, !llvm.loop !1213
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z32f_silu_elementwise_mul_w3_kernelPfS_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #5 !dbg !1215 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !1216
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !1218
  %6 = mul i32 %4, %5, !dbg !1220
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1221
  %8 = add i32 %6, %7, !dbg !1223
  %9 = icmp slt i32 %8, %2, !dbg !1224
  br i1 %9, label %10, label %33, !dbg !1224

10:                                               ; preds = %3
  %11 = sext i32 %8 to i64, !dbg !1225
  %12 = getelementptr inbounds float, ptr %0, i64 %11, !dbg !1225
  %13 = load float, ptr %12, align 4, !dbg !1225, !tbaa !26
  %14 = fneg contract float %13, !dbg !1226
  %15 = tail call float @llvm.fma.f32(float %14, float 0x3F777313A0000000, float 5.000000e-01), !dbg !1227
  %16 = tail call float @llvm.nvvm.saturate.f(float %15) #13, !dbg !1227
  %17 = tail call float @llvm.nvvm.fma.rm.f(float %16, float 2.520000e+02, float 0x4168000020000000) #13, !dbg !1227
  %18 = fadd float %17, 0xC168000FE0000000, !dbg !1227
  %19 = fneg float %18, !dbg !1227
  %20 = tail call float @llvm.fma.f32(float %14, float 0x3FF7154760000000, float %19), !dbg !1227
  %21 = tail call float @llvm.fma.f32(float %14, float 0x3E54AE0C00000000, float %20), !dbg !1227
  %22 = bitcast float %17 to i32, !dbg !1227
  %23 = shl i32 %22, 23, !dbg !1227
  %24 = bitcast i32 %23 to float, !dbg !1227
  %25 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %21) #13, !dbg !1227
  %26 = fmul float %25, %24, !dbg !1227
  %27 = fadd contract float %26, 1.000000e+00, !dbg !1229
  %28 = fdiv contract float 1.000000e+00, %27, !dbg !1230
  %29 = fmul contract float %13, %28, !dbg !1231
  %30 = getelementptr inbounds float, ptr %1, i64 %11, !dbg !1232
  %31 = load float, ptr %30, align 4, !dbg !1232, !tbaa !26
  %32 = fmul contract float %31, %29, !dbg !1233
  store float %32, ptr %12, align 4, !dbg !1234, !tbaa !26
  br label %33, !dbg !1235

33:                                               ; preds = %10, %3
  ret void, !dbg !1236
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z12accum_kernelPfS_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #5 !dbg !1237 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !1238
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !1240
  %6 = mul i32 %4, %5, !dbg !1242
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1243
  %8 = add i32 %6, %7, !dbg !1245
  %9 = icmp slt i32 %8, %2, !dbg !1246
  br i1 %9, label %10, label %17, !dbg !1246

10:                                               ; preds = %3
  %11 = sext i32 %8 to i64
  %12 = getelementptr inbounds float, ptr %0, i64 %11
  %13 = getelementptr inbounds float, ptr %1, i64 %11
  %14 = load float, ptr %13, align 4, !dbg !1247, !tbaa !26
  %15 = load float, ptr %12, align 4, !dbg !1248, !tbaa !26
  %16 = fadd contract float %14, %15, !dbg !1248
  store float %16, ptr %12, align 4, !dbg !1248, !tbaa !26
  br label %17, !dbg !1249

17:                                               ; preds = %10, %3
  ret void, !dbg !1250
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #6

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #6

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define hidden ptx_kernel void @_ZN3cub32CUB_200700___CUDA_ARCH_LIST___NS11EmptyKernelIvEEvv() local_unnamed_addr #7 comdat !dbg !1251 {
  ret void, !dbg !1253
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

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #9

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.fshl.i32(i32, i32, i32) #9

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite)
declare void @llvm.experimental.noalias.scope.decl(metadata) #10

attributes #0 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { convergent nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #4 = { norecurse nounwind memory(readwrite, inaccessiblemem: none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #6 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #7 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #8 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #9 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #10 = { nocallback nofree nosync nounwind willreturn memory(inaccessiblemem: readwrite) }
attributes #11 = { convergent nounwind memory(none) }
attributes #12 = { convergent nounwind }
attributes #13 = { nounwind }
attributes #14 = { nounwind memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10, !11, !12, !13}
!llvm.ident = !{!14, !15}
!nvvmir.version = !{!16}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "run.cu", directory: "/home/john/nvidia/llama2.cu")
!8 = !{ptr @_Z14rmsnorm_kernelPfS_S_ii}
!9 = !{ptr @_Z20RoPe_rotation_kerneliPfS_ii}
!10 = !{ptr @_Z27multi_head_attention_kerneliiPfS_S_S_S_iiii}
!11 = !{ptr @_Z32f_silu_elementwise_mul_w3_kernelPfS_i}
!12 = !{ptr @_Z12accum_kernelPfS_i}
!13 = !{ptr @_ZN3cub32CUB_200700___CUDA_ARCH_LIST___NS11EmptyKernelIvEEvv}
!14 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!15 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!16 = !{i32 2, i32 0}
!17 = distinct !DISubprogram(name: "rmsnorm_kernel", scope: !7, file: !7, line: 303, type: !18, scopeLine: 303, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DISubroutineType(types: !19)
!19 = !{}
!20 = !DILocation(line: 306, column: 23, scope: !17)
!21 = !DILocation(line: 306, column: 5, scope: !17)
!22 = !DILocation(line: 307, column: 33, scope: !17)
!23 = !DILocation(line: 308, column: 15, scope: !17)
!24 = !DILocation(line: 307, column: 29, scope: !17)
!25 = !DILocation(line: 309, column: 19, scope: !17)
!26 = !{!27, !27, i64 0}
!27 = !{!"float", !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !DILocation(line: 309, column: 24, scope: !17)
!31 = !DILocation(line: 309, column: 16, scope: !17)
!32 = !DILocation(line: 309, column: 13, scope: !17)
!33 = !DILocation(line: 0, scope: !17)
!34 = !DILocation(line: 388, column: 3, scope: !35, inlinedAt: !37)
!35 = distinct !DISubprogram(name: "LaneId", scope: !36, file: !36, line: 385, type: !18, scopeLine: 386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = !DIFile(filename: "/opt/cuda/include/cub/util_ptx.cuh", directory: "")
!37 = distinct !DILocation(line: 124, column: 17, scope: !38, inlinedAt: !40)
!38 = distinct !DISubprogram(name: "BlockReduceWarpReductions", scope: !39, file: !39, line: 120, type: !18, scopeLine: 125, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!39 = !DIFile(filename: "/opt/cuda/include/cub/block/specializations/block_reduce_warp_reductions.cuh", directory: "")
!40 = distinct !DILocation(line: 125, column: 3, scope: !41, inlinedAt: !42)
!41 = distinct !DISubprogram(name: "BlockReduceWarpReductions", scope: !39, file: !39, line: 120, type: !18, scopeLine: 125, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!42 = distinct !DILocation(line: 517, column: 12, scope: !43, inlinedAt: !45)
!43 = distinct !DISubprogram(name: "Sum", scope: !44, file: !44, line: 515, type: !18, scopeLine: 516, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!44 = !DIFile(filename: "/opt/cuda/include/cub/block/block_reduce.cuh", directory: "")
!45 = distinct !DILocation(line: 313, column: 28, scope: !17)
!46 = !{i64 20485537}
!47 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !50)
!48 = distinct !DISubprogram(name: "ReduceStep", scope: !49, file: !49, line: 223, type: !18, scopeLine: 224, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = !DIFile(filename: "/opt/cuda/include/cub/warp/specializations/warp_reduce_shfl.cuh", directory: "")
!50 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !52)
!51 = distinct !DISubprogram(name: "ReduceStep<float, cuda::std::__4::plus<void> >", scope: !49, file: !49, line: 511, type: !18, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!52 = distinct !DILocation(line: 534, column: 13, scope: !53, inlinedAt: !54)
!53 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 0>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!54 = distinct !DILocation(line: 601, column: 5, scope: !55, inlinedAt: !56)
!55 = distinct !DISubprogram(name: "ReduceImpl<cuda::std::__4::plus<void> >", scope: !49, file: !49, line: 594, type: !18, scopeLine: 595, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!56 = distinct !DILocation(line: 672, column: 12, scope: !57, inlinedAt: !58)
!57 = distinct !DISubprogram(name: "Reduce<true, cuda::std::__4::plus<void> >", scope: !49, file: !49, line: 670, type: !18, scopeLine: 671, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!58 = distinct !DILocation(line: 220, column: 36, scope: !59, inlinedAt: !60)
!59 = distinct !DISubprogram(name: "Sum<true>", scope: !39, file: !39, line: 210, type: !18, scopeLine: 211, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!60 = distinct !DILocation(line: 517, column: 55, scope: !43, inlinedAt: !45)
!61 = !{i64 22664935}
!62 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !63)
!63 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !64)
!64 = distinct !DILocation(line: 534, column: 13, scope: !65, inlinedAt: !66)
!65 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 1>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!66 = distinct !DILocation(line: 536, column: 5, scope: !53, inlinedAt: !54)
!67 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !68)
!68 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !69)
!69 = distinct !DILocation(line: 534, column: 13, scope: !70, inlinedAt: !71)
!70 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 2>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!71 = distinct !DILocation(line: 536, column: 5, scope: !65, inlinedAt: !66)
!72 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !73)
!73 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !74)
!74 = distinct !DILocation(line: 534, column: 13, scope: !75, inlinedAt: !76)
!75 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 3>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!76 = distinct !DILocation(line: 536, column: 5, scope: !70, inlinedAt: !71)
!77 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !78)
!78 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !79)
!79 = distinct !DILocation(line: 534, column: 13, scope: !80, inlinedAt: !81)
!80 = distinct !DISubprogram(name: "ReduceStep<cuda::std::__4::plus<void>, 4>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!81 = distinct !DILocation(line: 536, column: 5, scope: !75, inlinedAt: !76)
!82 = !DILocation(line: 182, column: 17, scope: !83, inlinedAt: !84)
!83 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void> >", scope: !39, file: !39, line: 179, type: !18, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!84 = distinct !DILocation(line: 223, column: 12, scope: !59, inlinedAt: !60)
!85 = !DILocation(line: 123, column: 47, scope: !38, inlinedAt: !40)
!86 = !DILocation(line: 219, column: 35, scope: !59, inlinedAt: !60)
!87 = !DILocation(line: 62, column: 8, scope: !88, inlinedAt: !90)
!88 = distinct !DISubprogram(name: "uninitialized_copy_single<float, float &, 0>", scope: !89, file: !89, line: 59, type: !18, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!89 = !DIFile(filename: "/opt/cuda/include/cub/detail/uninitialized_copy.cuh", directory: "")
!90 = distinct !DILocation(line: 184, column: 7, scope: !83, inlinedAt: !84)
!91 = !DILocation(line: 185, column: 5, scope: !83, inlinedAt: !84)
!92 = !DILocation(line: 240, column: 3, scope: !93, inlinedAt: !94)
!93 = distinct !DISubprogram(name: "CTA_SYNC", scope: !36, file: !36, line: 238, type: !18, scopeLine: 239, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!94 = distinct !DILocation(line: 187, column: 5, scope: !83, inlinedAt: !84)
!95 = !DILocation(line: 190, column: 20, scope: !83, inlinedAt: !84)
!96 = !DILocation(line: 143, column: 24, scope: !97, inlinedAt: !98)
!97 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 1>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!98 = distinct !DILocation(line: 192, column: 24, scope: !83, inlinedAt: !84)
!99 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !102)
!100 = distinct !DISubprogram(name: "operator()<float &, float &>", scope: !101, file: !101, line: 49, type: !18, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!101 = !DIFile(filename: "/opt/cuda/include/cuda/std/__functional/operations.h", directory: "")
!102 = distinct !DILocation(line: 144, column: 24, scope: !97, inlinedAt: !98)
!103 = !DILocation(line: 143, column: 24, scope: !104, inlinedAt: !105)
!104 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 2>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!105 = distinct !DILocation(line: 146, column: 12, scope: !97, inlinedAt: !98)
!106 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !107)
!107 = distinct !DILocation(line: 144, column: 24, scope: !104, inlinedAt: !105)
!108 = !DILocation(line: 143, column: 24, scope: !109, inlinedAt: !110)
!109 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 3>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!110 = distinct !DILocation(line: 146, column: 12, scope: !104, inlinedAt: !105)
!111 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !112)
!112 = distinct !DILocation(line: 144, column: 24, scope: !109, inlinedAt: !110)
!113 = !DILocation(line: 143, column: 24, scope: !114, inlinedAt: !115)
!114 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 4>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!115 = distinct !DILocation(line: 146, column: 12, scope: !109, inlinedAt: !110)
!116 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !117)
!117 = distinct !DILocation(line: 144, column: 24, scope: !114, inlinedAt: !115)
!118 = !DILocation(line: 143, column: 24, scope: !119, inlinedAt: !120)
!119 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 5>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!120 = distinct !DILocation(line: 146, column: 12, scope: !114, inlinedAt: !115)
!121 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !122)
!122 = distinct !DILocation(line: 144, column: 24, scope: !119, inlinedAt: !120)
!123 = !DILocation(line: 143, column: 24, scope: !124, inlinedAt: !125)
!124 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 6>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!125 = distinct !DILocation(line: 146, column: 12, scope: !119, inlinedAt: !120)
!126 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !127)
!127 = distinct !DILocation(line: 144, column: 24, scope: !124, inlinedAt: !125)
!128 = !DILocation(line: 143, column: 24, scope: !129, inlinedAt: !130)
!129 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 7>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!130 = distinct !DILocation(line: 146, column: 12, scope: !124, inlinedAt: !125)
!131 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !132)
!132 = distinct !DILocation(line: 144, column: 24, scope: !129, inlinedAt: !130)
!133 = !DILocation(line: 143, column: 24, scope: !134, inlinedAt: !135)
!134 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 8>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!135 = distinct !DILocation(line: 146, column: 12, scope: !129, inlinedAt: !130)
!136 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !137)
!137 = distinct !DILocation(line: 144, column: 24, scope: !134, inlinedAt: !135)
!138 = !DILocation(line: 143, column: 24, scope: !139, inlinedAt: !140)
!139 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 9>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!140 = distinct !DILocation(line: 146, column: 12, scope: !134, inlinedAt: !135)
!141 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !142)
!142 = distinct !DILocation(line: 144, column: 24, scope: !139, inlinedAt: !140)
!143 = !DILocation(line: 143, column: 24, scope: !144, inlinedAt: !145)
!144 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 10>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!145 = distinct !DILocation(line: 146, column: 12, scope: !139, inlinedAt: !140)
!146 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !147)
!147 = distinct !DILocation(line: 144, column: 24, scope: !144, inlinedAt: !145)
!148 = !DILocation(line: 143, column: 24, scope: !149, inlinedAt: !150)
!149 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 11>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!150 = distinct !DILocation(line: 146, column: 12, scope: !144, inlinedAt: !145)
!151 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !152)
!152 = distinct !DILocation(line: 144, column: 24, scope: !149, inlinedAt: !150)
!153 = !DILocation(line: 143, column: 24, scope: !154, inlinedAt: !155)
!154 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 12>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!155 = distinct !DILocation(line: 146, column: 12, scope: !149, inlinedAt: !150)
!156 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !157)
!157 = distinct !DILocation(line: 144, column: 24, scope: !154, inlinedAt: !155)
!158 = !DILocation(line: 143, column: 24, scope: !159, inlinedAt: !160)
!159 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 13>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!160 = distinct !DILocation(line: 146, column: 12, scope: !154, inlinedAt: !155)
!161 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !162)
!162 = distinct !DILocation(line: 144, column: 24, scope: !159, inlinedAt: !160)
!163 = !DILocation(line: 143, column: 24, scope: !164, inlinedAt: !165)
!164 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 14>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!165 = distinct !DILocation(line: 146, column: 12, scope: !159, inlinedAt: !160)
!166 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !167)
!167 = distinct !DILocation(line: 144, column: 24, scope: !164, inlinedAt: !165)
!168 = !DILocation(line: 143, column: 24, scope: !169, inlinedAt: !170)
!169 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 15>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!170 = distinct !DILocation(line: 146, column: 12, scope: !164, inlinedAt: !165)
!171 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !172)
!172 = distinct !DILocation(line: 144, column: 24, scope: !169, inlinedAt: !170)
!173 = !DILocation(line: 143, column: 24, scope: !174, inlinedAt: !175)
!174 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 16>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!175 = distinct !DILocation(line: 146, column: 12, scope: !169, inlinedAt: !170)
!176 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !177)
!177 = distinct !DILocation(line: 144, column: 24, scope: !174, inlinedAt: !175)
!178 = !DILocation(line: 143, column: 24, scope: !179, inlinedAt: !180)
!179 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 17>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!180 = distinct !DILocation(line: 146, column: 12, scope: !174, inlinedAt: !175)
!181 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !182)
!182 = distinct !DILocation(line: 144, column: 24, scope: !179, inlinedAt: !180)
!183 = !DILocation(line: 143, column: 24, scope: !184, inlinedAt: !185)
!184 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 18>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!185 = distinct !DILocation(line: 146, column: 12, scope: !179, inlinedAt: !180)
!186 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !187)
!187 = distinct !DILocation(line: 144, column: 24, scope: !184, inlinedAt: !185)
!188 = !DILocation(line: 143, column: 24, scope: !189, inlinedAt: !190)
!189 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 19>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!190 = distinct !DILocation(line: 146, column: 12, scope: !184, inlinedAt: !185)
!191 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !192)
!192 = distinct !DILocation(line: 144, column: 24, scope: !189, inlinedAt: !190)
!193 = !DILocation(line: 143, column: 24, scope: !194, inlinedAt: !195)
!194 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 20>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!195 = distinct !DILocation(line: 146, column: 12, scope: !189, inlinedAt: !190)
!196 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !197)
!197 = distinct !DILocation(line: 144, column: 24, scope: !194, inlinedAt: !195)
!198 = !DILocation(line: 143, column: 24, scope: !199, inlinedAt: !200)
!199 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 21>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!200 = distinct !DILocation(line: 146, column: 12, scope: !194, inlinedAt: !195)
!201 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !202)
!202 = distinct !DILocation(line: 144, column: 24, scope: !199, inlinedAt: !200)
!203 = !DILocation(line: 143, column: 24, scope: !204, inlinedAt: !205)
!204 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 22>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!205 = distinct !DILocation(line: 146, column: 12, scope: !199, inlinedAt: !200)
!206 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !207)
!207 = distinct !DILocation(line: 144, column: 24, scope: !204, inlinedAt: !205)
!208 = !DILocation(line: 143, column: 24, scope: !209, inlinedAt: !210)
!209 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 23>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!210 = distinct !DILocation(line: 146, column: 12, scope: !204, inlinedAt: !205)
!211 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !212)
!212 = distinct !DILocation(line: 144, column: 24, scope: !209, inlinedAt: !210)
!213 = !DILocation(line: 143, column: 24, scope: !214, inlinedAt: !215)
!214 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 24>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!215 = distinct !DILocation(line: 146, column: 12, scope: !209, inlinedAt: !210)
!216 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !217)
!217 = distinct !DILocation(line: 144, column: 24, scope: !214, inlinedAt: !215)
!218 = !DILocation(line: 143, column: 24, scope: !219, inlinedAt: !220)
!219 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 25>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!220 = distinct !DILocation(line: 146, column: 12, scope: !214, inlinedAt: !215)
!221 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !222)
!222 = distinct !DILocation(line: 144, column: 24, scope: !219, inlinedAt: !220)
!223 = !DILocation(line: 143, column: 24, scope: !224, inlinedAt: !225)
!224 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 26>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!225 = distinct !DILocation(line: 146, column: 12, scope: !219, inlinedAt: !220)
!226 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !227)
!227 = distinct !DILocation(line: 144, column: 24, scope: !224, inlinedAt: !225)
!228 = !DILocation(line: 143, column: 24, scope: !229, inlinedAt: !230)
!229 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 27>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!230 = distinct !DILocation(line: 146, column: 12, scope: !224, inlinedAt: !225)
!231 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !232)
!232 = distinct !DILocation(line: 144, column: 24, scope: !229, inlinedAt: !230)
!233 = !DILocation(line: 143, column: 24, scope: !234, inlinedAt: !235)
!234 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 28>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!235 = distinct !DILocation(line: 146, column: 12, scope: !229, inlinedAt: !230)
!236 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !237)
!237 = distinct !DILocation(line: 144, column: 24, scope: !234, inlinedAt: !235)
!238 = !DILocation(line: 143, column: 24, scope: !239, inlinedAt: !240)
!239 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 29>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!240 = distinct !DILocation(line: 146, column: 12, scope: !234, inlinedAt: !235)
!241 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !242)
!242 = distinct !DILocation(line: 144, column: 24, scope: !239, inlinedAt: !240)
!243 = !DILocation(line: 143, column: 24, scope: !244, inlinedAt: !245)
!244 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 30>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!245 = distinct !DILocation(line: 146, column: 12, scope: !239, inlinedAt: !240)
!246 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !247)
!247 = distinct !DILocation(line: 144, column: 24, scope: !244, inlinedAt: !245)
!248 = !DILocation(line: 143, column: 24, scope: !249, inlinedAt: !250)
!249 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cuda::std::__4::plus<void>, 31>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!250 = distinct !DILocation(line: 146, column: 12, scope: !244, inlinedAt: !245)
!251 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !252)
!252 = distinct !DILocation(line: 144, column: 24, scope: !249, inlinedAt: !250)
!253 = !DILocation(line: 193, column: 5, scope: !83, inlinedAt: !84)
!254 = !DILocation(line: 317, column: 21, scope: !17)
!255 = !DILocation(line: 306, column: 45, scope: !17)
!256 = distinct !{!256, !21, !257, !258}
!257 = !DILocation(line: 310, column: 5, scope: !17)
!258 = !{!"llvm.loop.mustprogress"}
!259 = !DILocation(line: 318, column: 44, scope: !260, inlinedAt: !262)
!260 = distinct !DISubprogram(name: "sqrtf", scope: !261, file: !261, line: 318, type: !18, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!261 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!262 = distinct !DILocation(line: 320, column: 21, scope: !17)
!263 = !DILocation(line: 320, column: 19, scope: !17)
!264 = !DILocation(line: 321, column: 19, scope: !17)
!265 = !DILocation(line: 322, column: 5, scope: !17)
!266 = !DILocation(line: 323, column: 5, scope: !17)
!267 = !DILocation(line: 324, column: 10, scope: !17)
!268 = !DILocation(line: 327, column: 5, scope: !17)
!269 = !DILocation(line: 328, column: 33, scope: !17)
!270 = !DILocation(line: 329, column: 15, scope: !17)
!271 = !DILocation(line: 328, column: 29, scope: !17)
!272 = !DILocation(line: 330, column: 20, scope: !17)
!273 = !DILocation(line: 330, column: 38, scope: !17)
!274 = !DILocation(line: 330, column: 36, scope: !17)
!275 = !DILocation(line: 330, column: 30, scope: !17)
!276 = !DILocation(line: 330, column: 13, scope: !17)
!277 = !DILocation(line: 330, column: 18, scope: !17)
!278 = !DILocation(line: 331, column: 9, scope: !17)
!279 = !DILocation(line: 333, column: 1, scope: !17)
!280 = !DILocation(line: 327, column: 45, scope: !17)
!281 = distinct !{!281, !268, !282, !258}
!282 = !DILocation(line: 332, column: 5, scope: !17)
!283 = distinct !DISubprogram(name: "softmax_gpu", scope: !7, file: !7, line: 356, type: !18, scopeLine: 356, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!284 = !DILocation(line: 53, column: 3, scope: !285, inlinedAt: !287)
!285 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !286, file: !286, line: 53, type: !18, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!286 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!287 = distinct !DILocation(line: 357, column: 15, scope: !283)
!288 = !DILocation(line: 79, column: 3, scope: !289, inlinedAt: !290)
!289 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !286, file: !286, line: 79, type: !18, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!290 = distinct !DILocation(line: 358, column: 16, scope: !283)
!291 = !DILocation(line: 361, column: 25, scope: !283)
!292 = !DILocation(line: 361, column: 21, scope: !283)
!293 = !DILocation(line: 361, column: 34, scope: !283)
!294 = !DILocation(line: 362, scope: !283)
!295 = !DILocation(line: 362, column: 32, scope: !283)
!296 = !DILocation(line: 362, column: 5, scope: !283)
!297 = !DILocation(line: 0, scope: !283)
!298 = !DILocation(line: 123, column: 47, scope: !38, inlinedAt: !299)
!299 = distinct !DILocation(line: 125, column: 3, scope: !41, inlinedAt: !300)
!300 = distinct !DILocation(line: 356, column: 12, scope: !301, inlinedAt: !302)
!301 = distinct !DISubprogram(name: "Reduce<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !44, file: !44, line: 354, type: !18, scopeLine: 355, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!302 = distinct !DILocation(line: 370, column: 33, scope: !283)
!303 = !DILocation(line: 388, column: 3, scope: !35, inlinedAt: !304)
!304 = distinct !DILocation(line: 124, column: 17, scope: !38, inlinedAt: !299)
!305 = !DILocation(line: 249, column: 35, scope: !306, inlinedAt: !307)
!306 = distinct !DISubprogram(name: "Reduce<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !39, file: !39, line: 241, type: !18, scopeLine: 242, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!307 = distinct !DILocation(line: 356, column: 55, scope: !301, inlinedAt: !302)
!308 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !310)
!309 = distinct !DISubprogram(name: "ShuffleDown<32, float>", scope: !36, file: !36, line: 603, type: !18, scopeLine: 604, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!310 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !312)
!311 = distinct !DISubprogram(name: "ReduceStep<float, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !49, file: !49, line: 450, type: !18, scopeLine: 451, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!312 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !314)
!313 = distinct !DISubprogram(name: "ReduceStep<float, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !49, file: !49, line: 511, type: !18, scopeLine: 512, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!314 = distinct !DILocation(line: 534, column: 13, scope: !315, inlinedAt: !316)
!315 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 0>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!316 = distinct !DILocation(line: 601, column: 5, scope: !317, inlinedAt: !318)
!317 = distinct !DISubprogram(name: "ReduceImpl<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !49, file: !49, line: 594, type: !18, scopeLine: 595, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!318 = distinct !DILocation(line: 672, column: 12, scope: !319, inlinedAt: !320)
!319 = distinct !DISubprogram(name: "Reduce<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !49, file: !49, line: 670, type: !18, scopeLine: 671, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!320 = distinct !DILocation(line: 250, column: 36, scope: !306, inlinedAt: !307)
!321 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !323)
!322 = distinct !DISubprogram(name: "SHFL_DOWN_SYNC", scope: !36, file: !36, line: 307, type: !18, scopeLine: 308, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!323 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !310)
!324 = !{i64 20483525}
!325 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !310)
!326 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !312)
!327 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !328)
!328 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !329)
!329 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !330)
!330 = distinct !DILocation(line: 534, column: 13, scope: !331, inlinedAt: !332)
!331 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 1>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!332 = distinct !DILocation(line: 536, column: 5, scope: !315, inlinedAt: !316)
!333 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !334)
!334 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !328)
!335 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !328)
!336 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !329)
!337 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !338)
!338 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !339)
!339 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !340)
!340 = distinct !DILocation(line: 534, column: 13, scope: !341, inlinedAt: !342)
!341 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 2>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!342 = distinct !DILocation(line: 536, column: 5, scope: !331, inlinedAt: !332)
!343 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !344)
!344 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !338)
!345 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !338)
!346 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !339)
!347 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !348)
!348 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !349)
!349 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !350)
!350 = distinct !DILocation(line: 534, column: 13, scope: !351, inlinedAt: !352)
!351 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 3>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!352 = distinct !DILocation(line: 536, column: 5, scope: !341, inlinedAt: !342)
!353 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !354)
!354 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !348)
!355 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !348)
!356 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !349)
!357 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !358)
!358 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !359)
!359 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !360)
!360 = distinct !DILocation(line: 534, column: 13, scope: !361, inlinedAt: !362)
!361 = distinct !DISubprogram(name: "ReduceStep<cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 4>", scope: !49, file: !49, line: 532, type: !18, scopeLine: 533, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!362 = distinct !DILocation(line: 536, column: 5, scope: !351, inlinedAt: !352)
!363 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !364)
!364 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !358)
!365 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !358)
!366 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !359)
!367 = !DILocation(line: 182, column: 17, scope: !368, inlinedAt: !369)
!368 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max>", scope: !39, file: !39, line: 179, type: !18, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!369 = distinct !DILocation(line: 253, column: 12, scope: !306, inlinedAt: !307)
!370 = !DILocation(line: 62, column: 8, scope: !88, inlinedAt: !371)
!371 = distinct !DILocation(line: 184, column: 7, scope: !368, inlinedAt: !369)
!372 = !DILocation(line: 185, column: 5, scope: !368, inlinedAt: !369)
!373 = !DILocation(line: 240, column: 3, scope: !93, inlinedAt: !374)
!374 = distinct !DILocation(line: 187, column: 5, scope: !368, inlinedAt: !369)
!375 = !DILocation(line: 190, column: 20, scope: !368, inlinedAt: !369)
!376 = !DILocation(line: 143, column: 24, scope: !377, inlinedAt: !378)
!377 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 1>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!378 = distinct !DILocation(line: 192, column: 24, scope: !368, inlinedAt: !369)
!379 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !382)
!380 = distinct !DISubprogram(name: "operator()<float &, float &>", scope: !381, file: !381, line: 152, type: !18, scopeLine: 153, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!381 = !DIFile(filename: "/opt/cuda/include/cub/thread/thread_operators.cuh", directory: "")
!382 = distinct !DILocation(line: 144, column: 24, scope: !377, inlinedAt: !378)
!383 = !DILocation(line: 143, column: 24, scope: !384, inlinedAt: !385)
!384 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 2>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!385 = distinct !DILocation(line: 146, column: 12, scope: !377, inlinedAt: !378)
!386 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !387)
!387 = distinct !DILocation(line: 144, column: 24, scope: !384, inlinedAt: !385)
!388 = !DILocation(line: 143, column: 24, scope: !389, inlinedAt: !390)
!389 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 3>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!390 = distinct !DILocation(line: 146, column: 12, scope: !384, inlinedAt: !385)
!391 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !392)
!392 = distinct !DILocation(line: 144, column: 24, scope: !389, inlinedAt: !390)
!393 = !DILocation(line: 143, column: 24, scope: !394, inlinedAt: !395)
!394 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 4>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!395 = distinct !DILocation(line: 146, column: 12, scope: !389, inlinedAt: !390)
!396 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !397)
!397 = distinct !DILocation(line: 144, column: 24, scope: !394, inlinedAt: !395)
!398 = !DILocation(line: 143, column: 24, scope: !399, inlinedAt: !400)
!399 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 5>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!400 = distinct !DILocation(line: 146, column: 12, scope: !394, inlinedAt: !395)
!401 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !402)
!402 = distinct !DILocation(line: 144, column: 24, scope: !399, inlinedAt: !400)
!403 = !DILocation(line: 143, column: 24, scope: !404, inlinedAt: !405)
!404 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 6>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!405 = distinct !DILocation(line: 146, column: 12, scope: !399, inlinedAt: !400)
!406 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !407)
!407 = distinct !DILocation(line: 144, column: 24, scope: !404, inlinedAt: !405)
!408 = !DILocation(line: 143, column: 24, scope: !409, inlinedAt: !410)
!409 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 7>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!410 = distinct !DILocation(line: 146, column: 12, scope: !404, inlinedAt: !405)
!411 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !412)
!412 = distinct !DILocation(line: 144, column: 24, scope: !409, inlinedAt: !410)
!413 = !DILocation(line: 143, column: 24, scope: !414, inlinedAt: !415)
!414 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 8>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!415 = distinct !DILocation(line: 146, column: 12, scope: !409, inlinedAt: !410)
!416 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !417)
!417 = distinct !DILocation(line: 144, column: 24, scope: !414, inlinedAt: !415)
!418 = !DILocation(line: 143, column: 24, scope: !419, inlinedAt: !420)
!419 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 9>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!420 = distinct !DILocation(line: 146, column: 12, scope: !414, inlinedAt: !415)
!421 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !422)
!422 = distinct !DILocation(line: 144, column: 24, scope: !419, inlinedAt: !420)
!423 = !DILocation(line: 143, column: 24, scope: !424, inlinedAt: !425)
!424 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 10>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!425 = distinct !DILocation(line: 146, column: 12, scope: !419, inlinedAt: !420)
!426 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !427)
!427 = distinct !DILocation(line: 144, column: 24, scope: !424, inlinedAt: !425)
!428 = !DILocation(line: 143, column: 24, scope: !429, inlinedAt: !430)
!429 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 11>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!430 = distinct !DILocation(line: 146, column: 12, scope: !424, inlinedAt: !425)
!431 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !432)
!432 = distinct !DILocation(line: 144, column: 24, scope: !429, inlinedAt: !430)
!433 = !DILocation(line: 143, column: 24, scope: !434, inlinedAt: !435)
!434 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 12>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!435 = distinct !DILocation(line: 146, column: 12, scope: !429, inlinedAt: !430)
!436 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !437)
!437 = distinct !DILocation(line: 144, column: 24, scope: !434, inlinedAt: !435)
!438 = !DILocation(line: 143, column: 24, scope: !439, inlinedAt: !440)
!439 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 13>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!440 = distinct !DILocation(line: 146, column: 12, scope: !434, inlinedAt: !435)
!441 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !442)
!442 = distinct !DILocation(line: 144, column: 24, scope: !439, inlinedAt: !440)
!443 = !DILocation(line: 143, column: 24, scope: !444, inlinedAt: !445)
!444 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 14>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!445 = distinct !DILocation(line: 146, column: 12, scope: !439, inlinedAt: !440)
!446 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !447)
!447 = distinct !DILocation(line: 144, column: 24, scope: !444, inlinedAt: !445)
!448 = !DILocation(line: 143, column: 24, scope: !449, inlinedAt: !450)
!449 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 15>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!450 = distinct !DILocation(line: 146, column: 12, scope: !444, inlinedAt: !445)
!451 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !452)
!452 = distinct !DILocation(line: 144, column: 24, scope: !449, inlinedAt: !450)
!453 = !DILocation(line: 143, column: 24, scope: !454, inlinedAt: !455)
!454 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 16>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!455 = distinct !DILocation(line: 146, column: 12, scope: !449, inlinedAt: !450)
!456 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !457)
!457 = distinct !DILocation(line: 144, column: 24, scope: !454, inlinedAt: !455)
!458 = !DILocation(line: 143, column: 24, scope: !459, inlinedAt: !460)
!459 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 17>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!460 = distinct !DILocation(line: 146, column: 12, scope: !454, inlinedAt: !455)
!461 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !462)
!462 = distinct !DILocation(line: 144, column: 24, scope: !459, inlinedAt: !460)
!463 = !DILocation(line: 143, column: 24, scope: !464, inlinedAt: !465)
!464 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 18>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!465 = distinct !DILocation(line: 146, column: 12, scope: !459, inlinedAt: !460)
!466 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !467)
!467 = distinct !DILocation(line: 144, column: 24, scope: !464, inlinedAt: !465)
!468 = !DILocation(line: 143, column: 24, scope: !469, inlinedAt: !470)
!469 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 19>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!470 = distinct !DILocation(line: 146, column: 12, scope: !464, inlinedAt: !465)
!471 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !472)
!472 = distinct !DILocation(line: 144, column: 24, scope: !469, inlinedAt: !470)
!473 = !DILocation(line: 143, column: 24, scope: !474, inlinedAt: !475)
!474 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 20>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!475 = distinct !DILocation(line: 146, column: 12, scope: !469, inlinedAt: !470)
!476 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !477)
!477 = distinct !DILocation(line: 144, column: 24, scope: !474, inlinedAt: !475)
!478 = !DILocation(line: 143, column: 24, scope: !479, inlinedAt: !480)
!479 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 21>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!480 = distinct !DILocation(line: 146, column: 12, scope: !474, inlinedAt: !475)
!481 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !482)
!482 = distinct !DILocation(line: 144, column: 24, scope: !479, inlinedAt: !480)
!483 = !DILocation(line: 143, column: 24, scope: !484, inlinedAt: !485)
!484 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 22>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!485 = distinct !DILocation(line: 146, column: 12, scope: !479, inlinedAt: !480)
!486 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !487)
!487 = distinct !DILocation(line: 144, column: 24, scope: !484, inlinedAt: !485)
!488 = !DILocation(line: 143, column: 24, scope: !489, inlinedAt: !490)
!489 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 23>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!490 = distinct !DILocation(line: 146, column: 12, scope: !484, inlinedAt: !485)
!491 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !492)
!492 = distinct !DILocation(line: 144, column: 24, scope: !489, inlinedAt: !490)
!493 = !DILocation(line: 143, column: 24, scope: !494, inlinedAt: !495)
!494 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 24>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!495 = distinct !DILocation(line: 146, column: 12, scope: !489, inlinedAt: !490)
!496 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !497)
!497 = distinct !DILocation(line: 144, column: 24, scope: !494, inlinedAt: !495)
!498 = !DILocation(line: 143, column: 24, scope: !499, inlinedAt: !500)
!499 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 25>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!500 = distinct !DILocation(line: 146, column: 12, scope: !494, inlinedAt: !495)
!501 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !502)
!502 = distinct !DILocation(line: 144, column: 24, scope: !499, inlinedAt: !500)
!503 = !DILocation(line: 143, column: 24, scope: !504, inlinedAt: !505)
!504 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 26>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!505 = distinct !DILocation(line: 146, column: 12, scope: !499, inlinedAt: !500)
!506 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !507)
!507 = distinct !DILocation(line: 144, column: 24, scope: !504, inlinedAt: !505)
!508 = !DILocation(line: 143, column: 24, scope: !509, inlinedAt: !510)
!509 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 27>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!510 = distinct !DILocation(line: 146, column: 12, scope: !504, inlinedAt: !505)
!511 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !512)
!512 = distinct !DILocation(line: 144, column: 24, scope: !509, inlinedAt: !510)
!513 = !DILocation(line: 143, column: 24, scope: !514, inlinedAt: !515)
!514 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 28>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!515 = distinct !DILocation(line: 146, column: 12, scope: !509, inlinedAt: !510)
!516 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !517)
!517 = distinct !DILocation(line: 144, column: 24, scope: !514, inlinedAt: !515)
!518 = !DILocation(line: 143, column: 24, scope: !519, inlinedAt: !520)
!519 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 29>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!520 = distinct !DILocation(line: 146, column: 12, scope: !514, inlinedAt: !515)
!521 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !522)
!522 = distinct !DILocation(line: 144, column: 24, scope: !519, inlinedAt: !520)
!523 = !DILocation(line: 143, column: 24, scope: !524, inlinedAt: !525)
!524 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 30>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!525 = distinct !DILocation(line: 146, column: 12, scope: !519, inlinedAt: !520)
!526 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !527)
!527 = distinct !DILocation(line: 144, column: 24, scope: !524, inlinedAt: !525)
!528 = !DILocation(line: 143, column: 24, scope: !529, inlinedAt: !530)
!529 = distinct !DISubprogram(name: "ApplyWarpAggregates<true, cub::CUB_200700___CUDA_ARCH_LIST___NS::Max, 31>", scope: !39, file: !39, line: 138, type: !18, scopeLine: 140, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!530 = distinct !DILocation(line: 146, column: 12, scope: !524, inlinedAt: !525)
!531 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !532)
!532 = distinct !DILocation(line: 144, column: 24, scope: !529, inlinedAt: !530)
!533 = !DILocation(line: 193, column: 5, scope: !368, inlinedAt: !369)
!534 = !DILocation(line: 371, column: 21, scope: !283)
!535 = !DILocation(line: 363, column: 13, scope: !283)
!536 = !DILocation(line: 363, column: 18, scope: !283)
!537 = distinct !{!537, !296, !538, !258}
!538 = !DILocation(line: 366, column: 5, scope: !283)
!539 = !DILocation(line: 372, column: 20, scope: !283)
!540 = !DILocation(line: 373, column: 5, scope: !283)
!541 = !DILocation(line: 374, column: 5, scope: !283)
!542 = !DILocation(line: 375, column: 15, scope: !283)
!543 = !DILocation(line: 379, column: 5, scope: !283)
!544 = !DILocation(line: 388, column: 3, scope: !35, inlinedAt: !545)
!545 = distinct !DILocation(line: 124, column: 17, scope: !38, inlinedAt: !546)
!546 = distinct !DILocation(line: 125, column: 3, scope: !41, inlinedAt: !547)
!547 = distinct !DILocation(line: 517, column: 12, scope: !43, inlinedAt: !548)
!548 = distinct !DILocation(line: 383, column: 29, scope: !283)
!549 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !550)
!550 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !551)
!551 = distinct !DILocation(line: 534, column: 13, scope: !53, inlinedAt: !552)
!552 = distinct !DILocation(line: 601, column: 5, scope: !55, inlinedAt: !553)
!553 = distinct !DILocation(line: 672, column: 12, scope: !57, inlinedAt: !554)
!554 = distinct !DILocation(line: 220, column: 36, scope: !59, inlinedAt: !555)
!555 = distinct !DILocation(line: 517, column: 55, scope: !43, inlinedAt: !548)
!556 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !557)
!557 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !558)
!558 = distinct !DILocation(line: 534, column: 13, scope: !65, inlinedAt: !559)
!559 = distinct !DILocation(line: 536, column: 5, scope: !53, inlinedAt: !552)
!560 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !561)
!561 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !562)
!562 = distinct !DILocation(line: 534, column: 13, scope: !70, inlinedAt: !563)
!563 = distinct !DILocation(line: 536, column: 5, scope: !65, inlinedAt: !559)
!564 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !565)
!565 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !566)
!566 = distinct !DILocation(line: 534, column: 13, scope: !75, inlinedAt: !567)
!567 = distinct !DILocation(line: 536, column: 5, scope: !70, inlinedAt: !563)
!568 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !569)
!569 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !570)
!570 = distinct !DILocation(line: 534, column: 13, scope: !80, inlinedAt: !571)
!571 = distinct !DILocation(line: 536, column: 5, scope: !75, inlinedAt: !567)
!572 = !DILocation(line: 182, column: 17, scope: !83, inlinedAt: !573)
!573 = distinct !DILocation(line: 223, column: 12, scope: !59, inlinedAt: !555)
!574 = !DILocation(line: 62, column: 8, scope: !88, inlinedAt: !575)
!575 = distinct !DILocation(line: 184, column: 7, scope: !83, inlinedAt: !573)
!576 = !DILocation(line: 185, column: 5, scope: !83, inlinedAt: !573)
!577 = !DILocation(line: 240, column: 3, scope: !93, inlinedAt: !578)
!578 = distinct !DILocation(line: 187, column: 5, scope: !83, inlinedAt: !573)
!579 = !DILocation(line: 190, column: 20, scope: !83, inlinedAt: !573)
!580 = !DILocation(line: 143, column: 24, scope: !97, inlinedAt: !581)
!581 = distinct !DILocation(line: 192, column: 24, scope: !83, inlinedAt: !573)
!582 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !583)
!583 = distinct !DILocation(line: 144, column: 24, scope: !97, inlinedAt: !581)
!584 = !DILocation(line: 143, column: 24, scope: !104, inlinedAt: !585)
!585 = distinct !DILocation(line: 146, column: 12, scope: !97, inlinedAt: !581)
!586 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !587)
!587 = distinct !DILocation(line: 144, column: 24, scope: !104, inlinedAt: !585)
!588 = !DILocation(line: 143, column: 24, scope: !109, inlinedAt: !589)
!589 = distinct !DILocation(line: 146, column: 12, scope: !104, inlinedAt: !585)
!590 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !591)
!591 = distinct !DILocation(line: 144, column: 24, scope: !109, inlinedAt: !589)
!592 = !DILocation(line: 143, column: 24, scope: !114, inlinedAt: !593)
!593 = distinct !DILocation(line: 146, column: 12, scope: !109, inlinedAt: !589)
!594 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !595)
!595 = distinct !DILocation(line: 144, column: 24, scope: !114, inlinedAt: !593)
!596 = !DILocation(line: 143, column: 24, scope: !119, inlinedAt: !597)
!597 = distinct !DILocation(line: 146, column: 12, scope: !114, inlinedAt: !593)
!598 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !599)
!599 = distinct !DILocation(line: 144, column: 24, scope: !119, inlinedAt: !597)
!600 = !DILocation(line: 143, column: 24, scope: !124, inlinedAt: !601)
!601 = distinct !DILocation(line: 146, column: 12, scope: !119, inlinedAt: !597)
!602 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !603)
!603 = distinct !DILocation(line: 144, column: 24, scope: !124, inlinedAt: !601)
!604 = !DILocation(line: 143, column: 24, scope: !129, inlinedAt: !605)
!605 = distinct !DILocation(line: 146, column: 12, scope: !124, inlinedAt: !601)
!606 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !607)
!607 = distinct !DILocation(line: 144, column: 24, scope: !129, inlinedAt: !605)
!608 = !DILocation(line: 143, column: 24, scope: !134, inlinedAt: !609)
!609 = distinct !DILocation(line: 146, column: 12, scope: !129, inlinedAt: !605)
!610 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !611)
!611 = distinct !DILocation(line: 144, column: 24, scope: !134, inlinedAt: !609)
!612 = !DILocation(line: 143, column: 24, scope: !139, inlinedAt: !613)
!613 = distinct !DILocation(line: 146, column: 12, scope: !134, inlinedAt: !609)
!614 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !615)
!615 = distinct !DILocation(line: 144, column: 24, scope: !139, inlinedAt: !613)
!616 = !DILocation(line: 143, column: 24, scope: !144, inlinedAt: !617)
!617 = distinct !DILocation(line: 146, column: 12, scope: !139, inlinedAt: !613)
!618 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !619)
!619 = distinct !DILocation(line: 144, column: 24, scope: !144, inlinedAt: !617)
!620 = !DILocation(line: 143, column: 24, scope: !149, inlinedAt: !621)
!621 = distinct !DILocation(line: 146, column: 12, scope: !144, inlinedAt: !617)
!622 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !623)
!623 = distinct !DILocation(line: 144, column: 24, scope: !149, inlinedAt: !621)
!624 = !DILocation(line: 143, column: 24, scope: !154, inlinedAt: !625)
!625 = distinct !DILocation(line: 146, column: 12, scope: !149, inlinedAt: !621)
!626 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !627)
!627 = distinct !DILocation(line: 144, column: 24, scope: !154, inlinedAt: !625)
!628 = !DILocation(line: 143, column: 24, scope: !159, inlinedAt: !629)
!629 = distinct !DILocation(line: 146, column: 12, scope: !154, inlinedAt: !625)
!630 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !631)
!631 = distinct !DILocation(line: 144, column: 24, scope: !159, inlinedAt: !629)
!632 = !DILocation(line: 143, column: 24, scope: !164, inlinedAt: !633)
!633 = distinct !DILocation(line: 146, column: 12, scope: !159, inlinedAt: !629)
!634 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !635)
!635 = distinct !DILocation(line: 144, column: 24, scope: !164, inlinedAt: !633)
!636 = !DILocation(line: 143, column: 24, scope: !169, inlinedAt: !637)
!637 = distinct !DILocation(line: 146, column: 12, scope: !164, inlinedAt: !633)
!638 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !639)
!639 = distinct !DILocation(line: 144, column: 24, scope: !169, inlinedAt: !637)
!640 = !DILocation(line: 143, column: 24, scope: !174, inlinedAt: !641)
!641 = distinct !DILocation(line: 146, column: 12, scope: !169, inlinedAt: !637)
!642 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !643)
!643 = distinct !DILocation(line: 144, column: 24, scope: !174, inlinedAt: !641)
!644 = !DILocation(line: 143, column: 24, scope: !179, inlinedAt: !645)
!645 = distinct !DILocation(line: 146, column: 12, scope: !174, inlinedAt: !641)
!646 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !647)
!647 = distinct !DILocation(line: 144, column: 24, scope: !179, inlinedAt: !645)
!648 = !DILocation(line: 143, column: 24, scope: !184, inlinedAt: !649)
!649 = distinct !DILocation(line: 146, column: 12, scope: !179, inlinedAt: !645)
!650 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !651)
!651 = distinct !DILocation(line: 144, column: 24, scope: !184, inlinedAt: !649)
!652 = !DILocation(line: 143, column: 24, scope: !189, inlinedAt: !653)
!653 = distinct !DILocation(line: 146, column: 12, scope: !184, inlinedAt: !649)
!654 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !655)
!655 = distinct !DILocation(line: 144, column: 24, scope: !189, inlinedAt: !653)
!656 = !DILocation(line: 143, column: 24, scope: !194, inlinedAt: !657)
!657 = distinct !DILocation(line: 146, column: 12, scope: !189, inlinedAt: !653)
!658 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !659)
!659 = distinct !DILocation(line: 144, column: 24, scope: !194, inlinedAt: !657)
!660 = !DILocation(line: 143, column: 24, scope: !199, inlinedAt: !661)
!661 = distinct !DILocation(line: 146, column: 12, scope: !194, inlinedAt: !657)
!662 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !663)
!663 = distinct !DILocation(line: 144, column: 24, scope: !199, inlinedAt: !661)
!664 = !DILocation(line: 143, column: 24, scope: !204, inlinedAt: !665)
!665 = distinct !DILocation(line: 146, column: 12, scope: !199, inlinedAt: !661)
!666 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !667)
!667 = distinct !DILocation(line: 144, column: 24, scope: !204, inlinedAt: !665)
!668 = !DILocation(line: 143, column: 24, scope: !209, inlinedAt: !669)
!669 = distinct !DILocation(line: 146, column: 12, scope: !204, inlinedAt: !665)
!670 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !671)
!671 = distinct !DILocation(line: 144, column: 24, scope: !209, inlinedAt: !669)
!672 = !DILocation(line: 143, column: 24, scope: !214, inlinedAt: !673)
!673 = distinct !DILocation(line: 146, column: 12, scope: !209, inlinedAt: !669)
!674 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !675)
!675 = distinct !DILocation(line: 144, column: 24, scope: !214, inlinedAt: !673)
!676 = !DILocation(line: 143, column: 24, scope: !219, inlinedAt: !677)
!677 = distinct !DILocation(line: 146, column: 12, scope: !214, inlinedAt: !673)
!678 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !679)
!679 = distinct !DILocation(line: 144, column: 24, scope: !219, inlinedAt: !677)
!680 = !DILocation(line: 143, column: 24, scope: !224, inlinedAt: !681)
!681 = distinct !DILocation(line: 146, column: 12, scope: !219, inlinedAt: !677)
!682 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !683)
!683 = distinct !DILocation(line: 144, column: 24, scope: !224, inlinedAt: !681)
!684 = !DILocation(line: 143, column: 24, scope: !229, inlinedAt: !685)
!685 = distinct !DILocation(line: 146, column: 12, scope: !224, inlinedAt: !681)
!686 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !687)
!687 = distinct !DILocation(line: 144, column: 24, scope: !229, inlinedAt: !685)
!688 = !DILocation(line: 143, column: 24, scope: !234, inlinedAt: !689)
!689 = distinct !DILocation(line: 146, column: 12, scope: !229, inlinedAt: !685)
!690 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !691)
!691 = distinct !DILocation(line: 144, column: 24, scope: !234, inlinedAt: !689)
!692 = !DILocation(line: 143, column: 24, scope: !239, inlinedAt: !693)
!693 = distinct !DILocation(line: 146, column: 12, scope: !234, inlinedAt: !689)
!694 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !695)
!695 = distinct !DILocation(line: 144, column: 24, scope: !239, inlinedAt: !693)
!696 = !DILocation(line: 143, column: 24, scope: !244, inlinedAt: !697)
!697 = distinct !DILocation(line: 146, column: 12, scope: !239, inlinedAt: !693)
!698 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !699)
!699 = distinct !DILocation(line: 144, column: 24, scope: !244, inlinedAt: !697)
!700 = !DILocation(line: 143, column: 24, scope: !249, inlinedAt: !701)
!701 = distinct !DILocation(line: 146, column: 12, scope: !244, inlinedAt: !697)
!702 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !703)
!703 = distinct !DILocation(line: 144, column: 24, scope: !249, inlinedAt: !701)
!704 = !DILocation(line: 193, column: 5, scope: !83, inlinedAt: !573)
!705 = !DILocation(line: 384, column: 21, scope: !283)
!706 = !DILocation(line: 380, column: 21, scope: !283)
!707 = !DILocation(line: 380, column: 26, scope: !283)
!708 = !DILocation(line: 113, column: 43, scope: !709, inlinedAt: !710)
!709 = distinct !DISubprogram(name: "expf", scope: !261, file: !261, line: 113, type: !18, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!710 = distinct !DILocation(line: 380, column: 16, scope: !283)
!711 = !DILocation(line: 380, column: 14, scope: !283)
!712 = !DILocation(line: 381, column: 13, scope: !283)
!713 = !DILocation(line: 379, column: 35, scope: !283)
!714 = !DILocation(line: 379, column: 25, scope: !283)
!715 = distinct !{!715, !543, !716, !258}
!716 = !DILocation(line: 382, column: 5, scope: !283)
!717 = !DILocation(line: 385, column: 20, scope: !283)
!718 = !DILocation(line: 386, column: 5, scope: !283)
!719 = !DILocation(line: 387, column: 5, scope: !283)
!720 = !DILocation(line: 388, column: 11, scope: !283)
!721 = !DILocation(line: 391, column: 5, scope: !283)
!722 = !DILocation(line: 394, column: 1, scope: !283)
!723 = !DILocation(line: 392, column: 9, scope: !283)
!724 = !DILocation(line: 392, column: 14, scope: !283)
!725 = !DILocation(line: 391, column: 35, scope: !283)
!726 = !DILocation(line: 391, column: 25, scope: !283)
!727 = distinct !{!727, !721, !728, !258}
!728 = !DILocation(line: 393, column: 5, scope: !283)
!729 = distinct !DISubprogram(name: "RoPe_rotation_kernel", scope: !7, file: !7, line: 448, type: !18, scopeLine: 448, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!730 = !DILocation(line: 53, column: 3, scope: !285, inlinedAt: !731)
!731 = distinct !DILocation(line: 449, column: 13, scope: !729)
!732 = !DILocation(line: 449, column: 25, scope: !729)
!733 = !DILocation(line: 450, column: 22, scope: !729)
!734 = !DILocation(line: 451, column: 40, scope: !729)
!735 = !DILocation(line: 451, column: 58, scope: !729)
!736 = !DILocation(line: 451, column: 49, scope: !729)
!737 = !DILocation(line: 235, column: 54, scope: !738, inlinedAt: !739)
!738 = distinct !DISubprogram(name: "powf", scope: !261, file: !261, line: 235, type: !18, scopeLine: 235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!739 = distinct !DILocation(line: 451, column: 25, scope: !729)
!740 = !{i32 21684}
!741 = !DILocation(line: 451, column: 23, scope: !729)
!742 = !DILocation(line: 452, column: 17, scope: !729)
!743 = !DILocation(line: 452, column: 21, scope: !729)
!744 = !DILocation(line: 88, column: 10, scope: !745, inlinedAt: !746)
!745 = distinct !DISubprogram(name: "cosf", scope: !261, file: !261, line: 87, type: !18, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!746 = distinct !DILocation(line: 453, column: 17, scope: !729)
!747 = !{i32 33516, i32 33520, i32 33565, i32 33610}
!748 = distinct !{!748, !749}
!749 = !{!"llvm.loop.unroll.count", i32 1}
!750 = !DILocation(line: 311, column: 10, scope: !751, inlinedAt: !752)
!751 = distinct !DISubprogram(name: "sinf", scope: !261, file: !261, line: 310, type: !18, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!752 = distinct !DILocation(line: 454, column: 17, scope: !729)
!753 = distinct !{!753, !749}
!754 = !DILocation(line: 455, column: 18, scope: !729)
!755 = !DILocation(line: 458, column: 20, scope: !729)
!756 = !DILocation(line: 459, column: 20, scope: !729)
!757 = !DILocation(line: 460, column: 23, scope: !729)
!758 = !DILocation(line: 460, column: 34, scope: !729)
!759 = !DILocation(line: 460, column: 29, scope: !729)
!760 = !DILocation(line: 460, column: 18, scope: !729)
!761 = !DILocation(line: 461, column: 23, scope: !729)
!762 = !DILocation(line: 461, column: 34, scope: !729)
!763 = !DILocation(line: 461, column: 29, scope: !729)
!764 = !DILocation(line: 461, column: 18, scope: !729)
!765 = !DILocation(line: 456, column: 5, scope: !729)
!766 = !DILocation(line: 0, scope: !729)
!767 = !DILocation(line: 463, column: 1, scope: !729)
!768 = distinct !DISubprogram(name: "multi_head_attention_kernel", scope: !7, file: !7, line: 489, type: !18, scopeLine: 489, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!769 = !DILocation(line: 66, column: 3, scope: !770, inlinedAt: !771)
!770 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !286, file: !286, line: 66, type: !18, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!771 = distinct !DILocation(line: 490, column: 13, scope: !768)
!772 = !DILocation(line: 492, column: 23, scope: !768)
!773 = !DILocation(line: 492, column: 19, scope: !768)
!774 = !DILocation(line: 494, column: 27, scope: !768)
!775 = !DILocation(line: 494, column: 23, scope: !768)
!776 = !DILocation(line: 53, column: 3, scope: !285, inlinedAt: !777)
!777 = distinct !DILocation(line: 497, column: 18, scope: !768)
!778 = !DILocation(line: 497, column: 33, scope: !768)
!779 = !DILocation(line: 497, column: 5, scope: !768)
!780 = !DILocation(line: 79, column: 3, scope: !289, inlinedAt: !781)
!781 = distinct !DILocation(line: 358, column: 16, scope: !283, inlinedAt: !782)
!782 = distinct !DILocation(line: 513, column: 5, scope: !768)
!783 = !DILocation(line: 510, column: 5, scope: !768)
!784 = !{!785}
!785 = distinct !{!785, !786, !"_Z11softmax_gpuPfi: argument 0"}
!786 = distinct !{!786, !"_Z11softmax_gpuPfi"}
!787 = !DILocation(line: 513, column: 5, scope: !768)
!788 = !DILocation(line: 361, column: 21, scope: !283, inlinedAt: !782)
!789 = !DILocation(line: 361, column: 34, scope: !283, inlinedAt: !782)
!790 = !DILocation(line: 362, scope: !283, inlinedAt: !782)
!791 = !DILocation(line: 362, column: 32, scope: !283, inlinedAt: !782)
!792 = !DILocation(line: 362, column: 5, scope: !283, inlinedAt: !782)
!793 = !DILocation(line: 0, scope: !283, inlinedAt: !782)
!794 = !DILocation(line: 123, column: 47, scope: !38, inlinedAt: !795)
!795 = distinct !DILocation(line: 125, column: 3, scope: !41, inlinedAt: !796)
!796 = distinct !DILocation(line: 356, column: 12, scope: !301, inlinedAt: !797)
!797 = distinct !DILocation(line: 370, column: 33, scope: !283, inlinedAt: !782)
!798 = !DILocation(line: 388, column: 3, scope: !35, inlinedAt: !799)
!799 = distinct !DILocation(line: 124, column: 17, scope: !38, inlinedAt: !795)
!800 = !DILocation(line: 249, column: 35, scope: !306, inlinedAt: !801)
!801 = distinct !DILocation(line: 356, column: 55, scope: !301, inlinedAt: !797)
!802 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !803)
!803 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !804)
!804 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !805)
!805 = distinct !DILocation(line: 534, column: 13, scope: !315, inlinedAt: !806)
!806 = distinct !DILocation(line: 601, column: 5, scope: !317, inlinedAt: !807)
!807 = distinct !DILocation(line: 672, column: 12, scope: !319, inlinedAt: !808)
!808 = distinct !DILocation(line: 250, column: 36, scope: !306, inlinedAt: !801)
!809 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !810)
!810 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !803)
!811 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !803)
!812 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !804)
!813 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !814)
!814 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !815)
!815 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !816)
!816 = distinct !DILocation(line: 534, column: 13, scope: !331, inlinedAt: !817)
!817 = distinct !DILocation(line: 536, column: 5, scope: !315, inlinedAt: !806)
!818 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !819)
!819 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !814)
!820 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !814)
!821 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !815)
!822 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !823)
!823 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !824)
!824 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !825)
!825 = distinct !DILocation(line: 534, column: 13, scope: !341, inlinedAt: !826)
!826 = distinct !DILocation(line: 536, column: 5, scope: !331, inlinedAt: !817)
!827 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !828)
!828 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !823)
!829 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !823)
!830 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !824)
!831 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !832)
!832 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !833)
!833 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !834)
!834 = distinct !DILocation(line: 534, column: 13, scope: !351, inlinedAt: !835)
!835 = distinct !DILocation(line: 536, column: 5, scope: !341, inlinedAt: !826)
!836 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !837)
!837 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !832)
!838 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !832)
!839 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !833)
!840 = !DILocation(line: 620, column: 51, scope: !309, inlinedAt: !841)
!841 = distinct !DILocation(line: 454, column: 15, scope: !311, inlinedAt: !842)
!842 = distinct !DILocation(line: 513, column: 12, scope: !313, inlinedAt: !843)
!843 = distinct !DILocation(line: 534, column: 13, scope: !361, inlinedAt: !844)
!844 = distinct !DILocation(line: 536, column: 5, scope: !351, inlinedAt: !835)
!845 = !DILocation(line: 309, column: 3, scope: !322, inlinedAt: !846)
!846 = distinct !DILocation(line: 620, column: 21, scope: !309, inlinedAt: !841)
!847 = !DILocation(line: 621, column: 19, scope: !309, inlinedAt: !841)
!848 = !DILocation(line: 457, column: 26, scope: !311, inlinedAt: !842)
!849 = !DILocation(line: 182, column: 17, scope: !368, inlinedAt: !850)
!850 = distinct !DILocation(line: 253, column: 12, scope: !306, inlinedAt: !801)
!851 = !DILocation(line: 62, column: 8, scope: !88, inlinedAt: !852)
!852 = distinct !DILocation(line: 184, column: 7, scope: !368, inlinedAt: !850)
!853 = !DILocation(line: 185, column: 5, scope: !368, inlinedAt: !850)
!854 = !DILocation(line: 240, column: 3, scope: !93, inlinedAt: !855)
!855 = distinct !DILocation(line: 187, column: 5, scope: !368, inlinedAt: !850)
!856 = !DILocation(line: 190, column: 20, scope: !368, inlinedAt: !850)
!857 = !DILocation(line: 143, column: 24, scope: !377, inlinedAt: !858)
!858 = distinct !DILocation(line: 192, column: 24, scope: !368, inlinedAt: !850)
!859 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !860)
!860 = distinct !DILocation(line: 144, column: 24, scope: !377, inlinedAt: !858)
!861 = !DILocation(line: 143, column: 24, scope: !384, inlinedAt: !862)
!862 = distinct !DILocation(line: 146, column: 12, scope: !377, inlinedAt: !858)
!863 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !864)
!864 = distinct !DILocation(line: 144, column: 24, scope: !384, inlinedAt: !862)
!865 = !DILocation(line: 143, column: 24, scope: !389, inlinedAt: !866)
!866 = distinct !DILocation(line: 146, column: 12, scope: !384, inlinedAt: !862)
!867 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !868)
!868 = distinct !DILocation(line: 144, column: 24, scope: !389, inlinedAt: !866)
!869 = !DILocation(line: 143, column: 24, scope: !394, inlinedAt: !870)
!870 = distinct !DILocation(line: 146, column: 12, scope: !389, inlinedAt: !866)
!871 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !872)
!872 = distinct !DILocation(line: 144, column: 24, scope: !394, inlinedAt: !870)
!873 = !DILocation(line: 143, column: 24, scope: !399, inlinedAt: !874)
!874 = distinct !DILocation(line: 146, column: 12, scope: !394, inlinedAt: !870)
!875 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !876)
!876 = distinct !DILocation(line: 144, column: 24, scope: !399, inlinedAt: !874)
!877 = !DILocation(line: 143, column: 24, scope: !404, inlinedAt: !878)
!878 = distinct !DILocation(line: 146, column: 12, scope: !399, inlinedAt: !874)
!879 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !880)
!880 = distinct !DILocation(line: 144, column: 24, scope: !404, inlinedAt: !878)
!881 = !DILocation(line: 143, column: 24, scope: !409, inlinedAt: !882)
!882 = distinct !DILocation(line: 146, column: 12, scope: !404, inlinedAt: !878)
!883 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !884)
!884 = distinct !DILocation(line: 144, column: 24, scope: !409, inlinedAt: !882)
!885 = !DILocation(line: 143, column: 24, scope: !414, inlinedAt: !886)
!886 = distinct !DILocation(line: 146, column: 12, scope: !409, inlinedAt: !882)
!887 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !888)
!888 = distinct !DILocation(line: 144, column: 24, scope: !414, inlinedAt: !886)
!889 = !DILocation(line: 143, column: 24, scope: !419, inlinedAt: !890)
!890 = distinct !DILocation(line: 146, column: 12, scope: !414, inlinedAt: !886)
!891 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !892)
!892 = distinct !DILocation(line: 144, column: 24, scope: !419, inlinedAt: !890)
!893 = !DILocation(line: 143, column: 24, scope: !424, inlinedAt: !894)
!894 = distinct !DILocation(line: 146, column: 12, scope: !419, inlinedAt: !890)
!895 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !896)
!896 = distinct !DILocation(line: 144, column: 24, scope: !424, inlinedAt: !894)
!897 = !DILocation(line: 143, column: 24, scope: !429, inlinedAt: !898)
!898 = distinct !DILocation(line: 146, column: 12, scope: !424, inlinedAt: !894)
!899 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !900)
!900 = distinct !DILocation(line: 144, column: 24, scope: !429, inlinedAt: !898)
!901 = !DILocation(line: 143, column: 24, scope: !434, inlinedAt: !902)
!902 = distinct !DILocation(line: 146, column: 12, scope: !429, inlinedAt: !898)
!903 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !904)
!904 = distinct !DILocation(line: 144, column: 24, scope: !434, inlinedAt: !902)
!905 = !DILocation(line: 143, column: 24, scope: !439, inlinedAt: !906)
!906 = distinct !DILocation(line: 146, column: 12, scope: !434, inlinedAt: !902)
!907 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !908)
!908 = distinct !DILocation(line: 144, column: 24, scope: !439, inlinedAt: !906)
!909 = !DILocation(line: 143, column: 24, scope: !444, inlinedAt: !910)
!910 = distinct !DILocation(line: 146, column: 12, scope: !439, inlinedAt: !906)
!911 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !912)
!912 = distinct !DILocation(line: 144, column: 24, scope: !444, inlinedAt: !910)
!913 = !DILocation(line: 143, column: 24, scope: !449, inlinedAt: !914)
!914 = distinct !DILocation(line: 146, column: 12, scope: !444, inlinedAt: !910)
!915 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !916)
!916 = distinct !DILocation(line: 144, column: 24, scope: !449, inlinedAt: !914)
!917 = !DILocation(line: 143, column: 24, scope: !454, inlinedAt: !918)
!918 = distinct !DILocation(line: 146, column: 12, scope: !449, inlinedAt: !914)
!919 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !920)
!920 = distinct !DILocation(line: 144, column: 24, scope: !454, inlinedAt: !918)
!921 = !DILocation(line: 143, column: 24, scope: !459, inlinedAt: !922)
!922 = distinct !DILocation(line: 146, column: 12, scope: !454, inlinedAt: !918)
!923 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !924)
!924 = distinct !DILocation(line: 144, column: 24, scope: !459, inlinedAt: !922)
!925 = !DILocation(line: 143, column: 24, scope: !464, inlinedAt: !926)
!926 = distinct !DILocation(line: 146, column: 12, scope: !459, inlinedAt: !922)
!927 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !928)
!928 = distinct !DILocation(line: 144, column: 24, scope: !464, inlinedAt: !926)
!929 = !DILocation(line: 143, column: 24, scope: !469, inlinedAt: !930)
!930 = distinct !DILocation(line: 146, column: 12, scope: !464, inlinedAt: !926)
!931 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !932)
!932 = distinct !DILocation(line: 144, column: 24, scope: !469, inlinedAt: !930)
!933 = !DILocation(line: 143, column: 24, scope: !474, inlinedAt: !934)
!934 = distinct !DILocation(line: 146, column: 12, scope: !469, inlinedAt: !930)
!935 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !936)
!936 = distinct !DILocation(line: 144, column: 24, scope: !474, inlinedAt: !934)
!937 = !DILocation(line: 143, column: 24, scope: !479, inlinedAt: !938)
!938 = distinct !DILocation(line: 146, column: 12, scope: !474, inlinedAt: !934)
!939 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !940)
!940 = distinct !DILocation(line: 144, column: 24, scope: !479, inlinedAt: !938)
!941 = !DILocation(line: 143, column: 24, scope: !484, inlinedAt: !942)
!942 = distinct !DILocation(line: 146, column: 12, scope: !479, inlinedAt: !938)
!943 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !944)
!944 = distinct !DILocation(line: 144, column: 24, scope: !484, inlinedAt: !942)
!945 = !DILocation(line: 143, column: 24, scope: !489, inlinedAt: !946)
!946 = distinct !DILocation(line: 146, column: 12, scope: !484, inlinedAt: !942)
!947 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !948)
!948 = distinct !DILocation(line: 144, column: 24, scope: !489, inlinedAt: !946)
!949 = !DILocation(line: 143, column: 24, scope: !494, inlinedAt: !950)
!950 = distinct !DILocation(line: 146, column: 12, scope: !489, inlinedAt: !946)
!951 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !952)
!952 = distinct !DILocation(line: 144, column: 24, scope: !494, inlinedAt: !950)
!953 = !DILocation(line: 143, column: 24, scope: !499, inlinedAt: !954)
!954 = distinct !DILocation(line: 146, column: 12, scope: !494, inlinedAt: !950)
!955 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !956)
!956 = distinct !DILocation(line: 144, column: 24, scope: !499, inlinedAt: !954)
!957 = !DILocation(line: 143, column: 24, scope: !504, inlinedAt: !958)
!958 = distinct !DILocation(line: 146, column: 12, scope: !499, inlinedAt: !954)
!959 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !960)
!960 = distinct !DILocation(line: 144, column: 24, scope: !504, inlinedAt: !958)
!961 = !DILocation(line: 143, column: 24, scope: !509, inlinedAt: !962)
!962 = distinct !DILocation(line: 146, column: 12, scope: !504, inlinedAt: !958)
!963 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !964)
!964 = distinct !DILocation(line: 144, column: 24, scope: !509, inlinedAt: !962)
!965 = !DILocation(line: 143, column: 24, scope: !514, inlinedAt: !966)
!966 = distinct !DILocation(line: 146, column: 12, scope: !509, inlinedAt: !962)
!967 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !968)
!968 = distinct !DILocation(line: 144, column: 24, scope: !514, inlinedAt: !966)
!969 = !DILocation(line: 143, column: 24, scope: !519, inlinedAt: !970)
!970 = distinct !DILocation(line: 146, column: 12, scope: !514, inlinedAt: !966)
!971 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !972)
!972 = distinct !DILocation(line: 144, column: 24, scope: !519, inlinedAt: !970)
!973 = !DILocation(line: 143, column: 24, scope: !524, inlinedAt: !974)
!974 = distinct !DILocation(line: 146, column: 12, scope: !519, inlinedAt: !970)
!975 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !976)
!976 = distinct !DILocation(line: 144, column: 24, scope: !524, inlinedAt: !974)
!977 = !DILocation(line: 143, column: 24, scope: !529, inlinedAt: !978)
!978 = distinct !DILocation(line: 146, column: 12, scope: !524, inlinedAt: !974)
!979 = !DILocation(line: 154, column: 12, scope: !380, inlinedAt: !980)
!980 = distinct !DILocation(line: 144, column: 24, scope: !529, inlinedAt: !978)
!981 = !DILocation(line: 193, column: 5, scope: !368, inlinedAt: !850)
!982 = !DILocation(line: 371, column: 21, scope: !283, inlinedAt: !782)
!983 = !DILocation(line: 363, column: 13, scope: !283, inlinedAt: !782)
!984 = !DILocation(line: 363, column: 18, scope: !283, inlinedAt: !782)
!985 = distinct !{!985, !792, !986, !258}
!986 = !DILocation(line: 366, column: 5, scope: !283, inlinedAt: !782)
!987 = !DILocation(line: 372, column: 20, scope: !283, inlinedAt: !782)
!988 = !DILocation(line: 373, column: 5, scope: !283, inlinedAt: !782)
!989 = !DILocation(line: 374, column: 5, scope: !283, inlinedAt: !782)
!990 = !DILocation(line: 375, column: 15, scope: !283, inlinedAt: !782)
!991 = !DILocation(line: 379, column: 5, scope: !283, inlinedAt: !782)
!992 = !DILocation(line: 388, column: 3, scope: !35, inlinedAt: !993)
!993 = distinct !DILocation(line: 124, column: 17, scope: !38, inlinedAt: !994)
!994 = distinct !DILocation(line: 125, column: 3, scope: !41, inlinedAt: !995)
!995 = distinct !DILocation(line: 517, column: 12, scope: !43, inlinedAt: !996)
!996 = distinct !DILocation(line: 383, column: 29, scope: !283, inlinedAt: !782)
!997 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !998)
!998 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !999)
!999 = distinct !DILocation(line: 534, column: 13, scope: !53, inlinedAt: !1000)
!1000 = distinct !DILocation(line: 601, column: 5, scope: !55, inlinedAt: !1001)
!1001 = distinct !DILocation(line: 672, column: 12, scope: !57, inlinedAt: !1002)
!1002 = distinct !DILocation(line: 220, column: 36, scope: !59, inlinedAt: !1003)
!1003 = distinct !DILocation(line: 517, column: 55, scope: !43, inlinedAt: !996)
!1004 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !1005)
!1005 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !1006)
!1006 = distinct !DILocation(line: 534, column: 13, scope: !65, inlinedAt: !1007)
!1007 = distinct !DILocation(line: 536, column: 5, scope: !53, inlinedAt: !1000)
!1008 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !1009)
!1009 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !1010)
!1010 = distinct !DILocation(line: 534, column: 13, scope: !70, inlinedAt: !1011)
!1011 = distinct !DILocation(line: 536, column: 5, scope: !65, inlinedAt: !1007)
!1012 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !1013)
!1013 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !1014)
!1014 = distinct !DILocation(line: 534, column: 13, scope: !75, inlinedAt: !1015)
!1015 = distinct !DILocation(line: 536, column: 5, scope: !70, inlinedAt: !1011)
!1016 = !DILocation(line: 229, column: 5, scope: !48, inlinedAt: !1017)
!1017 = distinct !DILocation(line: 513, column: 12, scope: !51, inlinedAt: !1018)
!1018 = distinct !DILocation(line: 534, column: 13, scope: !80, inlinedAt: !1019)
!1019 = distinct !DILocation(line: 536, column: 5, scope: !75, inlinedAt: !1015)
!1020 = !DILocation(line: 182, column: 17, scope: !83, inlinedAt: !1021)
!1021 = distinct !DILocation(line: 223, column: 12, scope: !59, inlinedAt: !1003)
!1022 = !DILocation(line: 62, column: 8, scope: !88, inlinedAt: !1023)
!1023 = distinct !DILocation(line: 184, column: 7, scope: !83, inlinedAt: !1021)
!1024 = !DILocation(line: 185, column: 5, scope: !83, inlinedAt: !1021)
!1025 = !DILocation(line: 240, column: 3, scope: !93, inlinedAt: !1026)
!1026 = distinct !DILocation(line: 187, column: 5, scope: !83, inlinedAt: !1021)
!1027 = !DILocation(line: 190, column: 20, scope: !83, inlinedAt: !1021)
!1028 = !DILocation(line: 143, column: 24, scope: !97, inlinedAt: !1029)
!1029 = distinct !DILocation(line: 192, column: 24, scope: !83, inlinedAt: !1021)
!1030 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1031)
!1031 = distinct !DILocation(line: 144, column: 24, scope: !97, inlinedAt: !1029)
!1032 = !DILocation(line: 143, column: 24, scope: !104, inlinedAt: !1033)
!1033 = distinct !DILocation(line: 146, column: 12, scope: !97, inlinedAt: !1029)
!1034 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1035)
!1035 = distinct !DILocation(line: 144, column: 24, scope: !104, inlinedAt: !1033)
!1036 = !DILocation(line: 143, column: 24, scope: !109, inlinedAt: !1037)
!1037 = distinct !DILocation(line: 146, column: 12, scope: !104, inlinedAt: !1033)
!1038 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1039)
!1039 = distinct !DILocation(line: 144, column: 24, scope: !109, inlinedAt: !1037)
!1040 = !DILocation(line: 143, column: 24, scope: !114, inlinedAt: !1041)
!1041 = distinct !DILocation(line: 146, column: 12, scope: !109, inlinedAt: !1037)
!1042 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1043)
!1043 = distinct !DILocation(line: 144, column: 24, scope: !114, inlinedAt: !1041)
!1044 = !DILocation(line: 143, column: 24, scope: !119, inlinedAt: !1045)
!1045 = distinct !DILocation(line: 146, column: 12, scope: !114, inlinedAt: !1041)
!1046 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1047)
!1047 = distinct !DILocation(line: 144, column: 24, scope: !119, inlinedAt: !1045)
!1048 = !DILocation(line: 143, column: 24, scope: !124, inlinedAt: !1049)
!1049 = distinct !DILocation(line: 146, column: 12, scope: !119, inlinedAt: !1045)
!1050 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1051)
!1051 = distinct !DILocation(line: 144, column: 24, scope: !124, inlinedAt: !1049)
!1052 = !DILocation(line: 143, column: 24, scope: !129, inlinedAt: !1053)
!1053 = distinct !DILocation(line: 146, column: 12, scope: !124, inlinedAt: !1049)
!1054 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1055)
!1055 = distinct !DILocation(line: 144, column: 24, scope: !129, inlinedAt: !1053)
!1056 = !DILocation(line: 143, column: 24, scope: !134, inlinedAt: !1057)
!1057 = distinct !DILocation(line: 146, column: 12, scope: !129, inlinedAt: !1053)
!1058 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1059)
!1059 = distinct !DILocation(line: 144, column: 24, scope: !134, inlinedAt: !1057)
!1060 = !DILocation(line: 143, column: 24, scope: !139, inlinedAt: !1061)
!1061 = distinct !DILocation(line: 146, column: 12, scope: !134, inlinedAt: !1057)
!1062 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1063)
!1063 = distinct !DILocation(line: 144, column: 24, scope: !139, inlinedAt: !1061)
!1064 = !DILocation(line: 143, column: 24, scope: !144, inlinedAt: !1065)
!1065 = distinct !DILocation(line: 146, column: 12, scope: !139, inlinedAt: !1061)
!1066 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1067)
!1067 = distinct !DILocation(line: 144, column: 24, scope: !144, inlinedAt: !1065)
!1068 = !DILocation(line: 143, column: 24, scope: !149, inlinedAt: !1069)
!1069 = distinct !DILocation(line: 146, column: 12, scope: !144, inlinedAt: !1065)
!1070 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1071)
!1071 = distinct !DILocation(line: 144, column: 24, scope: !149, inlinedAt: !1069)
!1072 = !DILocation(line: 143, column: 24, scope: !154, inlinedAt: !1073)
!1073 = distinct !DILocation(line: 146, column: 12, scope: !149, inlinedAt: !1069)
!1074 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1075)
!1075 = distinct !DILocation(line: 144, column: 24, scope: !154, inlinedAt: !1073)
!1076 = !DILocation(line: 143, column: 24, scope: !159, inlinedAt: !1077)
!1077 = distinct !DILocation(line: 146, column: 12, scope: !154, inlinedAt: !1073)
!1078 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1079)
!1079 = distinct !DILocation(line: 144, column: 24, scope: !159, inlinedAt: !1077)
!1080 = !DILocation(line: 143, column: 24, scope: !164, inlinedAt: !1081)
!1081 = distinct !DILocation(line: 146, column: 12, scope: !159, inlinedAt: !1077)
!1082 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1083)
!1083 = distinct !DILocation(line: 144, column: 24, scope: !164, inlinedAt: !1081)
!1084 = !DILocation(line: 143, column: 24, scope: !169, inlinedAt: !1085)
!1085 = distinct !DILocation(line: 146, column: 12, scope: !164, inlinedAt: !1081)
!1086 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1087)
!1087 = distinct !DILocation(line: 144, column: 24, scope: !169, inlinedAt: !1085)
!1088 = !DILocation(line: 143, column: 24, scope: !174, inlinedAt: !1089)
!1089 = distinct !DILocation(line: 146, column: 12, scope: !169, inlinedAt: !1085)
!1090 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1091)
!1091 = distinct !DILocation(line: 144, column: 24, scope: !174, inlinedAt: !1089)
!1092 = !DILocation(line: 143, column: 24, scope: !179, inlinedAt: !1093)
!1093 = distinct !DILocation(line: 146, column: 12, scope: !174, inlinedAt: !1089)
!1094 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1095)
!1095 = distinct !DILocation(line: 144, column: 24, scope: !179, inlinedAt: !1093)
!1096 = !DILocation(line: 143, column: 24, scope: !184, inlinedAt: !1097)
!1097 = distinct !DILocation(line: 146, column: 12, scope: !179, inlinedAt: !1093)
!1098 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1099)
!1099 = distinct !DILocation(line: 144, column: 24, scope: !184, inlinedAt: !1097)
!1100 = !DILocation(line: 143, column: 24, scope: !189, inlinedAt: !1101)
!1101 = distinct !DILocation(line: 146, column: 12, scope: !184, inlinedAt: !1097)
!1102 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1103)
!1103 = distinct !DILocation(line: 144, column: 24, scope: !189, inlinedAt: !1101)
!1104 = !DILocation(line: 143, column: 24, scope: !194, inlinedAt: !1105)
!1105 = distinct !DILocation(line: 146, column: 12, scope: !189, inlinedAt: !1101)
!1106 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1107)
!1107 = distinct !DILocation(line: 144, column: 24, scope: !194, inlinedAt: !1105)
!1108 = !DILocation(line: 143, column: 24, scope: !199, inlinedAt: !1109)
!1109 = distinct !DILocation(line: 146, column: 12, scope: !194, inlinedAt: !1105)
!1110 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1111)
!1111 = distinct !DILocation(line: 144, column: 24, scope: !199, inlinedAt: !1109)
!1112 = !DILocation(line: 143, column: 24, scope: !204, inlinedAt: !1113)
!1113 = distinct !DILocation(line: 146, column: 12, scope: !199, inlinedAt: !1109)
!1114 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1115)
!1115 = distinct !DILocation(line: 144, column: 24, scope: !204, inlinedAt: !1113)
!1116 = !DILocation(line: 143, column: 24, scope: !209, inlinedAt: !1117)
!1117 = distinct !DILocation(line: 146, column: 12, scope: !204, inlinedAt: !1113)
!1118 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1119)
!1119 = distinct !DILocation(line: 144, column: 24, scope: !209, inlinedAt: !1117)
!1120 = !DILocation(line: 143, column: 24, scope: !214, inlinedAt: !1121)
!1121 = distinct !DILocation(line: 146, column: 12, scope: !209, inlinedAt: !1117)
!1122 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1123)
!1123 = distinct !DILocation(line: 144, column: 24, scope: !214, inlinedAt: !1121)
!1124 = !DILocation(line: 143, column: 24, scope: !219, inlinedAt: !1125)
!1125 = distinct !DILocation(line: 146, column: 12, scope: !214, inlinedAt: !1121)
!1126 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1127)
!1127 = distinct !DILocation(line: 144, column: 24, scope: !219, inlinedAt: !1125)
!1128 = !DILocation(line: 143, column: 24, scope: !224, inlinedAt: !1129)
!1129 = distinct !DILocation(line: 146, column: 12, scope: !219, inlinedAt: !1125)
!1130 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1131)
!1131 = distinct !DILocation(line: 144, column: 24, scope: !224, inlinedAt: !1129)
!1132 = !DILocation(line: 143, column: 24, scope: !229, inlinedAt: !1133)
!1133 = distinct !DILocation(line: 146, column: 12, scope: !224, inlinedAt: !1129)
!1134 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1135)
!1135 = distinct !DILocation(line: 144, column: 24, scope: !229, inlinedAt: !1133)
!1136 = !DILocation(line: 143, column: 24, scope: !234, inlinedAt: !1137)
!1137 = distinct !DILocation(line: 146, column: 12, scope: !229, inlinedAt: !1133)
!1138 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1139)
!1139 = distinct !DILocation(line: 144, column: 24, scope: !234, inlinedAt: !1137)
!1140 = !DILocation(line: 143, column: 24, scope: !239, inlinedAt: !1141)
!1141 = distinct !DILocation(line: 146, column: 12, scope: !234, inlinedAt: !1137)
!1142 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1143)
!1143 = distinct !DILocation(line: 144, column: 24, scope: !239, inlinedAt: !1141)
!1144 = !DILocation(line: 143, column: 24, scope: !244, inlinedAt: !1145)
!1145 = distinct !DILocation(line: 146, column: 12, scope: !239, inlinedAt: !1141)
!1146 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1147)
!1147 = distinct !DILocation(line: 144, column: 24, scope: !244, inlinedAt: !1145)
!1148 = !DILocation(line: 143, column: 24, scope: !249, inlinedAt: !1149)
!1149 = distinct !DILocation(line: 146, column: 12, scope: !244, inlinedAt: !1145)
!1150 = !DILocation(line: 53, column: 42, scope: !100, inlinedAt: !1151)
!1151 = distinct !DILocation(line: 144, column: 24, scope: !249, inlinedAt: !1149)
!1152 = !DILocation(line: 193, column: 5, scope: !83, inlinedAt: !1021)
!1153 = !DILocation(line: 384, column: 21, scope: !283, inlinedAt: !782)
!1154 = !DILocation(line: 380, column: 21, scope: !283, inlinedAt: !782)
!1155 = !DILocation(line: 380, column: 26, scope: !283, inlinedAt: !782)
!1156 = !DILocation(line: 113, column: 43, scope: !709, inlinedAt: !1157)
!1157 = distinct !DILocation(line: 380, column: 16, scope: !283, inlinedAt: !782)
!1158 = !DILocation(line: 380, column: 14, scope: !283, inlinedAt: !782)
!1159 = !DILocation(line: 381, column: 13, scope: !283, inlinedAt: !782)
!1160 = !DILocation(line: 379, column: 35, scope: !283, inlinedAt: !782)
!1161 = !DILocation(line: 379, column: 25, scope: !283, inlinedAt: !782)
!1162 = distinct !{!1162, !991, !1163, !258}
!1163 = !DILocation(line: 382, column: 5, scope: !283, inlinedAt: !782)
!1164 = !DILocation(line: 385, column: 20, scope: !283, inlinedAt: !782)
!1165 = !DILocation(line: 386, column: 5, scope: !283, inlinedAt: !782)
!1166 = !DILocation(line: 387, column: 5, scope: !283, inlinedAt: !782)
!1167 = !DILocation(line: 388, column: 11, scope: !283, inlinedAt: !782)
!1168 = !DILocation(line: 391, column: 5, scope: !283, inlinedAt: !782)
!1169 = !DILocation(line: 392, column: 9, scope: !283, inlinedAt: !782)
!1170 = !DILocation(line: 392, column: 14, scope: !283, inlinedAt: !782)
!1171 = !DILocation(line: 391, column: 35, scope: !283, inlinedAt: !782)
!1172 = !DILocation(line: 391, column: 25, scope: !283, inlinedAt: !782)
!1173 = distinct !{!1173, !1168, !1174, !258}
!1174 = !DILocation(line: 393, column: 5, scope: !283, inlinedAt: !782)
!1175 = !DILocation(line: 514, column: 5, scope: !768)
!1176 = !DILocation(line: 520, column: 21, scope: !768)
!1177 = !DILocation(line: 521, column: 33, scope: !768)
!1178 = !DILocation(line: 521, column: 5, scope: !768)
!1179 = !DILocation(line: 499, column: 41, scope: !768)
!1180 = !DILocation(line: 499, column: 37, scope: !768)
!1181 = !DILocation(line: 499, column: 50, scope: !768)
!1182 = !DILocation(line: 502, column: 9, scope: !768)
!1183 = !DILocation(line: 503, column: 22, scope: !768)
!1184 = !DILocation(line: 503, column: 29, scope: !768)
!1185 = !DILocation(line: 503, column: 27, scope: !768)
!1186 = !DILocation(line: 503, column: 19, scope: !768)
!1187 = !DILocation(line: 502, column: 41, scope: !768)
!1188 = distinct !{!1188, !1189}
!1189 = !{!"llvm.loop.unroll.disable"}
!1190 = !DILocation(line: 0, scope: !768)
!1191 = !DILocation(line: 505, column: 15, scope: !768)
!1192 = !DILocation(line: 507, column: 9, scope: !768)
!1193 = !DILocation(line: 507, column: 16, scope: !768)
!1194 = !DILocation(line: 497, column: 43, scope: !768)
!1195 = distinct !{!1195, !779, !1196, !258}
!1196 = !DILocation(line: 508, column: 5, scope: !768)
!1197 = distinct !{!1197, !1182, !1198, !258}
!1198 = !DILocation(line: 504, column: 9, scope: !768)
!1199 = !DILocation(line: 523, column: 9, scope: !768)
!1200 = !DILocation(line: 530, column: 9, scope: !768)
!1201 = !DILocation(line: 532, column: 1, scope: !768)
!1202 = !DILocation(line: 525, column: 47, scope: !768)
!1203 = !DILocation(line: 525, column: 43, scope: !768)
!1204 = !DILocation(line: 527, column: 23, scope: !768)
!1205 = !DILocation(line: 528, column: 24, scope: !768)
!1206 = !DILocation(line: 528, column: 22, scope: !768)
!1207 = !DILocation(line: 528, column: 17, scope: !768)
!1208 = !DILocation(line: 530, column: 15, scope: !768)
!1209 = !DILocation(line: 521, column: 48, scope: !768)
!1210 = distinct !{!1210, !1178, !1211, !258}
!1211 = !DILocation(line: 531, column: 5, scope: !768)
!1212 = !DILocation(line: 523, column: 36, scope: !768)
!1213 = distinct !{!1213, !1199, !1214, !258}
!1214 = !DILocation(line: 529, column: 9, scope: !768)
!1215 = distinct !DISubprogram(name: "f_silu_elementwise_mul_w3_kernel", scope: !7, file: !7, line: 580, type: !18, scopeLine: 580, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!1216 = !DILocation(line: 66, column: 3, scope: !770, inlinedAt: !1217)
!1217 = distinct !DILocation(line: 581, column: 13, scope: !1215)
!1218 = !DILocation(line: 79, column: 3, scope: !289, inlinedAt: !1219)
!1219 = distinct !DILocation(line: 581, column: 26, scope: !1215)
!1220 = !DILocation(line: 581, column: 24, scope: !1215)
!1221 = !DILocation(line: 53, column: 3, scope: !285, inlinedAt: !1222)
!1222 = distinct !DILocation(line: 581, column: 39, scope: !1215)
!1223 = !DILocation(line: 581, column: 37, scope: !1215)
!1224 = !DILocation(line: 582, column: 11, scope: !1215)
!1225 = !DILocation(line: 583, column: 21, scope: !1215)
!1226 = !DILocation(line: 585, column: 37, scope: !1215)
!1227 = !DILocation(line: 113, column: 43, scope: !709, inlinedAt: !1228)
!1228 = distinct !DILocation(line: 585, column: 32, scope: !1215)
!1229 = !DILocation(line: 585, column: 30, scope: !1215)
!1230 = !DILocation(line: 585, column: 22, scope: !1215)
!1231 = !DILocation(line: 585, column: 13, scope: !1215)
!1232 = !DILocation(line: 587, column: 16, scope: !1215)
!1233 = !DILocation(line: 587, column: 13, scope: !1215)
!1234 = !DILocation(line: 588, column: 16, scope: !1215)
!1235 = !DILocation(line: 589, column: 5, scope: !1215)
!1236 = !DILocation(line: 590, column: 1, scope: !1215)
!1237 = distinct !DISubprogram(name: "accum_kernel", scope: !7, file: !7, line: 608, type: !18, scopeLine: 608, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!1238 = !DILocation(line: 66, column: 3, scope: !770, inlinedAt: !1239)
!1239 = distinct !DILocation(line: 609, column: 13, scope: !1237)
!1240 = !DILocation(line: 79, column: 3, scope: !289, inlinedAt: !1241)
!1241 = distinct !DILocation(line: 609, column: 26, scope: !1237)
!1242 = !DILocation(line: 609, column: 24, scope: !1237)
!1243 = !DILocation(line: 53, column: 3, scope: !285, inlinedAt: !1244)
!1244 = distinct !DILocation(line: 609, column: 39, scope: !1237)
!1245 = !DILocation(line: 609, column: 37, scope: !1237)
!1246 = !DILocation(line: 610, column: 11, scope: !1237)
!1247 = !DILocation(line: 611, column: 17, scope: !1237)
!1248 = !DILocation(line: 611, column: 14, scope: !1237)
!1249 = !DILocation(line: 612, column: 5, scope: !1237)
!1250 = !DILocation(line: 613, column: 1, scope: !1237)
!1251 = distinct !DISubprogram(name: "EmptyKernel<void>", scope: !1252, file: !1252, line: 90, type: !18, scopeLine: 91, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!1252 = !DIFile(filename: "/opt/cuda/include/cub/util_device.cuh", directory: "")
!1253 = !DILocation(line: 91, column: 2, scope: !1251)
