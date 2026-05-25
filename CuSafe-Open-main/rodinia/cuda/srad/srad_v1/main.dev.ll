; ModuleID = 'main.cu'
source_filename = "main.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ6reduceliiPfS_E6d_psum = internal unnamed_addr addrspace(3) global [512 x float] undef, align 4
@_ZZ6reduceliiPfS_E7d_psum2 = internal unnamed_addr addrspace(3) global [512 x float] undef, align 4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z7extractlPf(i64 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !17 {
  %3 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !21
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !25
  %5 = shl nsw i32 %3, 9, !dbg !28
  %6 = add nuw nsw i32 %5, %4, !dbg !29
  %7 = zext nneg i32 %6 to i64, !dbg !30
  %8 = icmp sgt i64 %0, %7, !dbg !31
  br i1 %8, label %9, label %25, !dbg !31

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw float, ptr %1, i64 %7, !dbg !32
  %11 = load float, ptr %10, align 4, !dbg !32, !tbaa !33
  %12 = fdiv contract float %11, 2.550000e+02, !dbg !37
  %13 = tail call float @llvm.fma.f32(float %12, float 0x3F777313A0000000, float 5.000000e-01), !dbg !38
  %14 = tail call float @llvm.nvvm.saturate.f(float %13) #6, !dbg !38
  %15 = tail call float @llvm.nvvm.fma.rm.f(float %14, float 2.520000e+02, float 0x4168000020000000) #6, !dbg !38
  %16 = fadd float %15, 0xC168000FE0000000, !dbg !38
  %17 = fneg float %16, !dbg !38
  %18 = tail call float @llvm.fma.f32(float %12, float 0x3FF7154760000000, float %17), !dbg !38
  %19 = tail call float @llvm.fma.f32(float %12, float 0x3E54AE0C00000000, float %18), !dbg !38
  %20 = bitcast float %15 to i32, !dbg !38
  %21 = shl i32 %20, 23, !dbg !38
  %22 = bitcast i32 %21 to float, !dbg !38
  %23 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %19) #6, !dbg !38
  %24 = fmul float %23, %22, !dbg !38
  store float %24, ptr %10, align 4, !dbg !45, !tbaa !33
  br label %25, !dbg !46

25:                                               ; preds = %9, %2
  ret void, !dbg !47
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z7preparelPfS_S_(i64 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #0 !dbg !48 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !50
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !52
  %7 = shl nsw i32 %5, 9, !dbg !54
  %8 = add nuw nsw i32 %7, %6, !dbg !55
  %9 = zext nneg i32 %8 to i64, !dbg !56
  %10 = icmp sgt i64 %0, %9, !dbg !57
  br i1 %10, label %11, label %17, !dbg !57

11:                                               ; preds = %4
  %12 = getelementptr inbounds nuw float, ptr %1, i64 %9, !dbg !58
  %13 = load float, ptr %12, align 4, !dbg !58, !tbaa !33
  %14 = getelementptr inbounds nuw float, ptr %2, i64 %9, !dbg !59
  store float %13, ptr %14, align 4, !dbg !60, !tbaa !33
  %15 = fmul contract float %13, %13, !dbg !61
  %16 = getelementptr inbounds nuw float, ptr %3, i64 %9, !dbg !62
  store float %15, ptr %16, align 4, !dbg !63, !tbaa !33
  br label %17, !dbg !64

17:                                               ; preds = %11, %4
  ret void, !dbg !65
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z6reduceliiPfS_(i64 noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef captures(none) %3, ptr noundef captures(none) %4) local_unnamed_addr #1 !dbg !66 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !68
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !70
  %8 = shl nsw i32 %6, 9, !dbg !72
  %9 = add nuw nsw i32 %8, %7, !dbg !73
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !74
  %11 = shl i32 %10, 9, !dbg !77
  %12 = sub i32 %1, %11, !dbg !78
  %13 = add i32 %12, 512, !dbg !79
  %14 = icmp slt i32 %9, %1, !dbg !80
  br i1 %14, label %15, label %25, !dbg !80

15:                                               ; preds = %5
  %16 = zext nneg i32 %7 to i64
  %17 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %16
  %18 = mul nsw i32 %2, %9
  %19 = sext i32 %18 to i64
  %20 = getelementptr inbounds float, ptr %4, i64 %19
  %21 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %16
  %22 = getelementptr inbounds float, ptr %3, i64 %19
  %23 = load float, ptr %22, align 4, !dbg !81, !tbaa !33
  store float %23, ptr %21, align 4, !dbg !82, !tbaa !33
  %24 = load float, ptr %20, align 4, !dbg !83, !tbaa !33
  store float %24, ptr %17, align 4, !dbg !84, !tbaa !33
  br label %25, !dbg !85

25:                                               ; preds = %15, %5
  tail call void @llvm.nvvm.barrier0(), !dbg !86
  %26 = icmp eq i32 %1, %11, !dbg !87
  br i1 %26, label %27, label %167, !dbg !87

27:                                               ; preds = %25
  %28 = add nuw nsw i32 %7, 1
  %29 = zext nneg i32 %7 to i64
  %30 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %29
  %31 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %29
  %32 = and i32 %7, 1, !dbg !88
  %33 = icmp eq i32 %32, 0, !dbg !88
  br i1 %33, label %45, label %34, !dbg !88

34:                                               ; preds = %27
  %35 = load float, ptr %30, align 4, !dbg !89, !tbaa !33
  %36 = add nsw i32 %7, -1, !dbg !90
  %37 = zext nneg i32 %36 to i64, !dbg !91
  %38 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %37, !dbg !91
  %39 = load float, ptr %38, align 4, !dbg !91, !tbaa !33
  %40 = fadd contract float %35, %39, !dbg !92
  store float %40, ptr %30, align 4, !dbg !93, !tbaa !33
  %41 = load float, ptr %31, align 4, !dbg !94, !tbaa !33
  %42 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %37, !dbg !95
  %43 = load float, ptr %42, align 4, !dbg !95, !tbaa !33
  %44 = fadd contract float %41, %43, !dbg !96
  store float %44, ptr %31, align 4, !dbg !97, !tbaa !33
  br label %45, !dbg !98

45:                                               ; preds = %34, %27
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %46 = and i32 %28, 3, !dbg !88
  %47 = icmp eq i32 %46, 0, !dbg !88
  br i1 %47, label %48, label %59, !dbg !88

48:                                               ; preds = %45
  %49 = load float, ptr %30, align 4, !dbg !89, !tbaa !33
  %50 = add nsw i32 %7, -2, !dbg !90
  %51 = sext i32 %50 to i64, !dbg !91
  %52 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %51, !dbg !91
  %53 = load float, ptr %52, align 4, !dbg !91, !tbaa !33
  %54 = fadd contract float %49, %53, !dbg !92
  store float %54, ptr %30, align 4, !dbg !93, !tbaa !33
  %55 = load float, ptr %31, align 4, !dbg !94, !tbaa !33
  %56 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %51, !dbg !95
  %57 = load float, ptr %56, align 4, !dbg !95, !tbaa !33
  %58 = fadd contract float %55, %57, !dbg !96
  store float %58, ptr %31, align 4, !dbg !97, !tbaa !33
  br label %59, !dbg !98

59:                                               ; preds = %48, %45
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %60 = and i32 %28, 7, !dbg !88
  %61 = icmp eq i32 %60, 0, !dbg !88
  br i1 %61, label %62, label %73, !dbg !88

62:                                               ; preds = %59
  %63 = load float, ptr %30, align 4, !dbg !89, !tbaa !33
  %64 = add nsw i32 %7, -4, !dbg !90
  %65 = sext i32 %64 to i64, !dbg !91
  %66 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %65, !dbg !91
  %67 = load float, ptr %66, align 4, !dbg !91, !tbaa !33
  %68 = fadd contract float %63, %67, !dbg !92
  store float %68, ptr %30, align 4, !dbg !93, !tbaa !33
  %69 = load float, ptr %31, align 4, !dbg !94, !tbaa !33
  %70 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %65, !dbg !95
  %71 = load float, ptr %70, align 4, !dbg !95, !tbaa !33
  %72 = fadd contract float %69, %71, !dbg !96
  store float %72, ptr %31, align 4, !dbg !97, !tbaa !33
  br label %73, !dbg !98

73:                                               ; preds = %62, %59
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %74 = and i32 %28, 15, !dbg !88
  %75 = icmp eq i32 %74, 0, !dbg !88
  br i1 %75, label %76, label %87, !dbg !88

76:                                               ; preds = %73
  %77 = load float, ptr %30, align 4, !dbg !89, !tbaa !33
  %78 = add nsw i32 %7, -8, !dbg !90
  %79 = sext i32 %78 to i64, !dbg !91
  %80 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %79, !dbg !91
  %81 = load float, ptr %80, align 4, !dbg !91, !tbaa !33
  %82 = fadd contract float %77, %81, !dbg !92
  store float %82, ptr %30, align 4, !dbg !93, !tbaa !33
  %83 = load float, ptr %31, align 4, !dbg !94, !tbaa !33
  %84 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %79, !dbg !95
  %85 = load float, ptr %84, align 4, !dbg !95, !tbaa !33
  %86 = fadd contract float %83, %85, !dbg !96
  store float %86, ptr %31, align 4, !dbg !97, !tbaa !33
  br label %87, !dbg !98

87:                                               ; preds = %76, %73
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %88 = and i32 %28, 31, !dbg !88
  %89 = icmp eq i32 %88, 0, !dbg !88
  br i1 %89, label %90, label %101, !dbg !88

90:                                               ; preds = %87
  %91 = load float, ptr %30, align 4, !dbg !89, !tbaa !33
  %92 = add nsw i32 %7, -16, !dbg !90
  %93 = sext i32 %92 to i64, !dbg !91
  %94 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %93, !dbg !91
  %95 = load float, ptr %94, align 4, !dbg !91, !tbaa !33
  %96 = fadd contract float %91, %95, !dbg !92
  store float %96, ptr %30, align 4, !dbg !93, !tbaa !33
  %97 = load float, ptr %31, align 4, !dbg !94, !tbaa !33
  %98 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %93, !dbg !95
  %99 = load float, ptr %98, align 4, !dbg !95, !tbaa !33
  %100 = fadd contract float %97, %99, !dbg !96
  store float %100, ptr %31, align 4, !dbg !97, !tbaa !33
  br label %101, !dbg !98

101:                                              ; preds = %90, %87
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %102 = and i32 %28, 63, !dbg !88
  %103 = icmp eq i32 %102, 0, !dbg !88
  br i1 %103, label %104, label %115, !dbg !88

104:                                              ; preds = %101
  %105 = load float, ptr %30, align 4, !dbg !89, !tbaa !33
  %106 = add nsw i32 %7, -32, !dbg !90
  %107 = sext i32 %106 to i64, !dbg !91
  %108 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %107, !dbg !91
  %109 = load float, ptr %108, align 4, !dbg !91, !tbaa !33
  %110 = fadd contract float %105, %109, !dbg !92
  store float %110, ptr %30, align 4, !dbg !93, !tbaa !33
  %111 = load float, ptr %31, align 4, !dbg !94, !tbaa !33
  %112 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %107, !dbg !95
  %113 = load float, ptr %112, align 4, !dbg !95, !tbaa !33
  %114 = fadd contract float %111, %113, !dbg !96
  store float %114, ptr %31, align 4, !dbg !97, !tbaa !33
  br label %115, !dbg !98

115:                                              ; preds = %104, %101
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %116 = and i32 %28, 127, !dbg !88
  %117 = icmp eq i32 %116, 0, !dbg !88
  br i1 %117, label %118, label %129, !dbg !88

118:                                              ; preds = %115
  %119 = load float, ptr %30, align 4, !dbg !89, !tbaa !33
  %120 = add nsw i32 %7, -64, !dbg !90
  %121 = sext i32 %120 to i64, !dbg !91
  %122 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %121, !dbg !91
  %123 = load float, ptr %122, align 4, !dbg !91, !tbaa !33
  %124 = fadd contract float %119, %123, !dbg !92
  store float %124, ptr %30, align 4, !dbg !93, !tbaa !33
  %125 = load float, ptr %31, align 4, !dbg !94, !tbaa !33
  %126 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %121, !dbg !95
  %127 = load float, ptr %126, align 4, !dbg !95, !tbaa !33
  %128 = fadd contract float %125, %127, !dbg !96
  store float %128, ptr %31, align 4, !dbg !97, !tbaa !33
  br label %129, !dbg !98

129:                                              ; preds = %118, %115
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %130 = and i32 %28, 255, !dbg !88
  %131 = icmp eq i32 %130, 0, !dbg !88
  br i1 %131, label %132, label %143, !dbg !88

132:                                              ; preds = %129
  %133 = load float, ptr %30, align 4, !dbg !89, !tbaa !33
  %134 = add nsw i32 %7, -128, !dbg !90
  %135 = sext i32 %134 to i64, !dbg !91
  %136 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %135, !dbg !91
  %137 = load float, ptr %136, align 4, !dbg !91, !tbaa !33
  %138 = fadd contract float %133, %137, !dbg !92
  store float %138, ptr %30, align 4, !dbg !93, !tbaa !33
  %139 = load float, ptr %31, align 4, !dbg !94, !tbaa !33
  %140 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %135, !dbg !95
  %141 = load float, ptr %140, align 4, !dbg !95, !tbaa !33
  %142 = fadd contract float %139, %141, !dbg !96
  store float %142, ptr %31, align 4, !dbg !97, !tbaa !33
  br label %143, !dbg !98

143:                                              ; preds = %132, %129
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %144 = and i32 %28, 511, !dbg !88
  %145 = icmp eq i32 %144, 0, !dbg !88
  br i1 %145, label %146, label %157, !dbg !88

146:                                              ; preds = %143
  %147 = load float, ptr %30, align 4, !dbg !89, !tbaa !33
  %148 = add nsw i32 %7, -256, !dbg !90
  %149 = sext i32 %148 to i64, !dbg !91
  %150 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %149, !dbg !91
  %151 = load float, ptr %150, align 4, !dbg !91, !tbaa !33
  %152 = fadd contract float %147, %151, !dbg !92
  store float %152, ptr %30, align 4, !dbg !93, !tbaa !33
  %153 = load float, ptr %31, align 4, !dbg !94, !tbaa !33
  %154 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %149, !dbg !95
  %155 = load float, ptr %154, align 4, !dbg !95, !tbaa !33
  %156 = fadd contract float %153, %155, !dbg !96
  store float %156, ptr %31, align 4, !dbg !97, !tbaa !33
  br label %157, !dbg !98

157:                                              ; preds = %146, %143
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %158 = icmp eq i32 %7, 511, !dbg !100
  br i1 %158, label %159, label %398, !dbg !100

159:                                              ; preds = %157
  %160 = mul nsw i32 %2, %6
  %161 = shl nsw i32 %160, 9
  %162 = sext i32 %161 to i64
  %163 = getelementptr inbounds float, ptr %4, i64 %162
  %164 = getelementptr inbounds float, ptr %3, i64 %162
  %165 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 2044), align 4, !dbg !101, !tbaa !33
  store float %165, ptr %164, align 4, !dbg !102, !tbaa !33
  %166 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 2044), align 4, !dbg !103, !tbaa !33
  store float %166, ptr %163, align 4, !dbg !104, !tbaa !33
  br label %398, !dbg !105

167:                                              ; preds = %25
  %168 = add nsw i32 %10, -1, !dbg !106
  %169 = icmp eq i32 %6, %168, !dbg !107
  br i1 %169, label %170, label %190, !dbg !107

170:                                              ; preds = %167
  %171 = icmp slt i32 %13, 2, !dbg !108
  %172 = select i1 %171, i32 0, i32 2, !dbg !108
  %173 = icmp slt i32 %13, 4, !dbg !108
  %174 = select i1 %173, i32 %172, i32 4, !dbg !108
  %175 = icmp slt i32 %13, 8, !dbg !108
  %176 = select i1 %175, i32 %174, i32 8, !dbg !108
  %177 = icmp slt i32 %13, 16, !dbg !108
  %178 = select i1 %177, i32 %176, i32 16, !dbg !108
  %179 = icmp slt i32 %13, 32, !dbg !108
  %180 = select i1 %179, i32 %178, i32 32, !dbg !108
  %181 = icmp slt i32 %13, 64, !dbg !108
  %182 = select i1 %181, i32 %180, i32 64, !dbg !108
  %183 = icmp slt i32 %13, 128, !dbg !108
  %184 = select i1 %183, i32 %182, i32 128, !dbg !108
  %185 = icmp slt i32 %13, 256, !dbg !108
  %186 = select i1 %185, i32 %184, i32 256, !dbg !108
  %187 = icmp ugt i32 %12, 2147483135, !dbg !108
  %188 = select i1 %187, i32 %186, i32 512, !dbg !108
  %189 = icmp eq i32 %188, 0, !dbg !109
  br i1 %189, label %357, label %330, !dbg !110

190:                                              ; preds = %167
  %191 = add nuw nsw i32 %7, 1
  %192 = zext nneg i32 %7 to i64
  %193 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %192
  %194 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %192
  %195 = and i32 %7, 1, !dbg !111
  %196 = icmp eq i32 %195, 0, !dbg !111
  br i1 %196, label %208, label %197, !dbg !111

197:                                              ; preds = %190
  %198 = load float, ptr %193, align 4, !dbg !112, !tbaa !33
  %199 = add nsw i32 %7, -1, !dbg !113
  %200 = zext nneg i32 %199 to i64, !dbg !114
  %201 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %200, !dbg !114
  %202 = load float, ptr %201, align 4, !dbg !114, !tbaa !33
  %203 = fadd contract float %198, %202, !dbg !115
  store float %203, ptr %193, align 4, !dbg !116, !tbaa !33
  %204 = load float, ptr %194, align 4, !dbg !117, !tbaa !33
  %205 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %200, !dbg !118
  %206 = load float, ptr %205, align 4, !dbg !118, !tbaa !33
  %207 = fadd contract float %204, %206, !dbg !119
  store float %207, ptr %194, align 4, !dbg !120, !tbaa !33
  br label %208, !dbg !121

208:                                              ; preds = %197, %190
  tail call void @llvm.nvvm.barrier0(), !dbg !122
  %209 = and i32 %191, 3, !dbg !111
  %210 = icmp eq i32 %209, 0, !dbg !111
  br i1 %210, label %211, label %222, !dbg !111

211:                                              ; preds = %208
  %212 = load float, ptr %193, align 4, !dbg !112, !tbaa !33
  %213 = add nsw i32 %7, -2, !dbg !113
  %214 = sext i32 %213 to i64, !dbg !114
  %215 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %214, !dbg !114
  %216 = load float, ptr %215, align 4, !dbg !114, !tbaa !33
  %217 = fadd contract float %212, %216, !dbg !115
  store float %217, ptr %193, align 4, !dbg !116, !tbaa !33
  %218 = load float, ptr %194, align 4, !dbg !117, !tbaa !33
  %219 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %214, !dbg !118
  %220 = load float, ptr %219, align 4, !dbg !118, !tbaa !33
  %221 = fadd contract float %218, %220, !dbg !119
  store float %221, ptr %194, align 4, !dbg !120, !tbaa !33
  br label %222, !dbg !121

222:                                              ; preds = %211, %208
  tail call void @llvm.nvvm.barrier0(), !dbg !122
  %223 = and i32 %191, 7, !dbg !111
  %224 = icmp eq i32 %223, 0, !dbg !111
  br i1 %224, label %225, label %236, !dbg !111

225:                                              ; preds = %222
  %226 = load float, ptr %193, align 4, !dbg !112, !tbaa !33
  %227 = add nsw i32 %7, -4, !dbg !113
  %228 = sext i32 %227 to i64, !dbg !114
  %229 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %228, !dbg !114
  %230 = load float, ptr %229, align 4, !dbg !114, !tbaa !33
  %231 = fadd contract float %226, %230, !dbg !115
  store float %231, ptr %193, align 4, !dbg !116, !tbaa !33
  %232 = load float, ptr %194, align 4, !dbg !117, !tbaa !33
  %233 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %228, !dbg !118
  %234 = load float, ptr %233, align 4, !dbg !118, !tbaa !33
  %235 = fadd contract float %232, %234, !dbg !119
  store float %235, ptr %194, align 4, !dbg !120, !tbaa !33
  br label %236, !dbg !121

236:                                              ; preds = %225, %222
  tail call void @llvm.nvvm.barrier0(), !dbg !122
  %237 = and i32 %191, 15, !dbg !111
  %238 = icmp eq i32 %237, 0, !dbg !111
  br i1 %238, label %239, label %250, !dbg !111

239:                                              ; preds = %236
  %240 = load float, ptr %193, align 4, !dbg !112, !tbaa !33
  %241 = add nsw i32 %7, -8, !dbg !113
  %242 = sext i32 %241 to i64, !dbg !114
  %243 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %242, !dbg !114
  %244 = load float, ptr %243, align 4, !dbg !114, !tbaa !33
  %245 = fadd contract float %240, %244, !dbg !115
  store float %245, ptr %193, align 4, !dbg !116, !tbaa !33
  %246 = load float, ptr %194, align 4, !dbg !117, !tbaa !33
  %247 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %242, !dbg !118
  %248 = load float, ptr %247, align 4, !dbg !118, !tbaa !33
  %249 = fadd contract float %246, %248, !dbg !119
  store float %249, ptr %194, align 4, !dbg !120, !tbaa !33
  br label %250, !dbg !121

250:                                              ; preds = %239, %236
  tail call void @llvm.nvvm.barrier0(), !dbg !122
  %251 = and i32 %191, 31, !dbg !111
  %252 = icmp eq i32 %251, 0, !dbg !111
  br i1 %252, label %253, label %264, !dbg !111

253:                                              ; preds = %250
  %254 = load float, ptr %193, align 4, !dbg !112, !tbaa !33
  %255 = add nsw i32 %7, -16, !dbg !113
  %256 = sext i32 %255 to i64, !dbg !114
  %257 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %256, !dbg !114
  %258 = load float, ptr %257, align 4, !dbg !114, !tbaa !33
  %259 = fadd contract float %254, %258, !dbg !115
  store float %259, ptr %193, align 4, !dbg !116, !tbaa !33
  %260 = load float, ptr %194, align 4, !dbg !117, !tbaa !33
  %261 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %256, !dbg !118
  %262 = load float, ptr %261, align 4, !dbg !118, !tbaa !33
  %263 = fadd contract float %260, %262, !dbg !119
  store float %263, ptr %194, align 4, !dbg !120, !tbaa !33
  br label %264, !dbg !121

264:                                              ; preds = %253, %250
  tail call void @llvm.nvvm.barrier0(), !dbg !122
  %265 = and i32 %191, 63, !dbg !111
  %266 = icmp eq i32 %265, 0, !dbg !111
  br i1 %266, label %267, label %278, !dbg !111

267:                                              ; preds = %264
  %268 = load float, ptr %193, align 4, !dbg !112, !tbaa !33
  %269 = add nsw i32 %7, -32, !dbg !113
  %270 = sext i32 %269 to i64, !dbg !114
  %271 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %270, !dbg !114
  %272 = load float, ptr %271, align 4, !dbg !114, !tbaa !33
  %273 = fadd contract float %268, %272, !dbg !115
  store float %273, ptr %193, align 4, !dbg !116, !tbaa !33
  %274 = load float, ptr %194, align 4, !dbg !117, !tbaa !33
  %275 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %270, !dbg !118
  %276 = load float, ptr %275, align 4, !dbg !118, !tbaa !33
  %277 = fadd contract float %274, %276, !dbg !119
  store float %277, ptr %194, align 4, !dbg !120, !tbaa !33
  br label %278, !dbg !121

278:                                              ; preds = %267, %264
  tail call void @llvm.nvvm.barrier0(), !dbg !122
  %279 = and i32 %191, 127, !dbg !111
  %280 = icmp eq i32 %279, 0, !dbg !111
  br i1 %280, label %281, label %292, !dbg !111

281:                                              ; preds = %278
  %282 = load float, ptr %193, align 4, !dbg !112, !tbaa !33
  %283 = add nsw i32 %7, -64, !dbg !113
  %284 = sext i32 %283 to i64, !dbg !114
  %285 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %284, !dbg !114
  %286 = load float, ptr %285, align 4, !dbg !114, !tbaa !33
  %287 = fadd contract float %282, %286, !dbg !115
  store float %287, ptr %193, align 4, !dbg !116, !tbaa !33
  %288 = load float, ptr %194, align 4, !dbg !117, !tbaa !33
  %289 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %284, !dbg !118
  %290 = load float, ptr %289, align 4, !dbg !118, !tbaa !33
  %291 = fadd contract float %288, %290, !dbg !119
  store float %291, ptr %194, align 4, !dbg !120, !tbaa !33
  br label %292, !dbg !121

292:                                              ; preds = %281, %278
  tail call void @llvm.nvvm.barrier0(), !dbg !122
  %293 = and i32 %191, 255, !dbg !111
  %294 = icmp eq i32 %293, 0, !dbg !111
  br i1 %294, label %295, label %306, !dbg !111

295:                                              ; preds = %292
  %296 = load float, ptr %193, align 4, !dbg !112, !tbaa !33
  %297 = add nsw i32 %7, -128, !dbg !113
  %298 = sext i32 %297 to i64, !dbg !114
  %299 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %298, !dbg !114
  %300 = load float, ptr %299, align 4, !dbg !114, !tbaa !33
  %301 = fadd contract float %296, %300, !dbg !115
  store float %301, ptr %193, align 4, !dbg !116, !tbaa !33
  %302 = load float, ptr %194, align 4, !dbg !117, !tbaa !33
  %303 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %298, !dbg !118
  %304 = load float, ptr %303, align 4, !dbg !118, !tbaa !33
  %305 = fadd contract float %302, %304, !dbg !119
  store float %305, ptr %194, align 4, !dbg !120, !tbaa !33
  br label %306, !dbg !121

306:                                              ; preds = %295, %292
  tail call void @llvm.nvvm.barrier0(), !dbg !122
  %307 = and i32 %191, 511, !dbg !111
  %308 = icmp eq i32 %307, 0, !dbg !111
  br i1 %308, label %309, label %320, !dbg !111

309:                                              ; preds = %306
  %310 = load float, ptr %193, align 4, !dbg !112, !tbaa !33
  %311 = add nsw i32 %7, -256, !dbg !113
  %312 = sext i32 %311 to i64, !dbg !114
  %313 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %312, !dbg !114
  %314 = load float, ptr %313, align 4, !dbg !114, !tbaa !33
  %315 = fadd contract float %310, %314, !dbg !115
  store float %315, ptr %193, align 4, !dbg !116, !tbaa !33
  %316 = load float, ptr %194, align 4, !dbg !117, !tbaa !33
  %317 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %312, !dbg !118
  %318 = load float, ptr %317, align 4, !dbg !118, !tbaa !33
  %319 = fadd contract float %316, %318, !dbg !119
  store float %319, ptr %194, align 4, !dbg !120, !tbaa !33
  br label %320, !dbg !121

320:                                              ; preds = %309, %306
  tail call void @llvm.nvvm.barrier0(), !dbg !122
  %321 = icmp eq i32 %7, 511, !dbg !123
  br i1 %321, label %322, label %398, !dbg !123

322:                                              ; preds = %320
  %323 = mul nsw i32 %2, %6
  %324 = shl nsw i32 %323, 9
  %325 = sext i32 %324 to i64
  %326 = getelementptr inbounds float, ptr %4, i64 %325
  %327 = getelementptr inbounds float, ptr %3, i64 %325
  %328 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 2044), align 4, !dbg !124, !tbaa !33
  store float %328, ptr %327, align 4, !dbg !125, !tbaa !33
  %329 = load float, ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 2044), align 4, !dbg !126, !tbaa !33
  store float %329, ptr %326, align 4, !dbg !127, !tbaa !33
  br label %398, !dbg !128

330:                                              ; preds = %170
  %331 = add nuw nsw i32 %7, 1
  %332 = icmp samesign ult i32 %7, %188
  %333 = zext nneg i32 %7 to i64
  %334 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %333
  %335 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %333
  br label %336, !dbg !110

336:                                              ; preds = %330, %354
  %337 = phi i32 [ 2, %330 ], [ %355, %354 ]
  %338 = add i32 %337, 2047, !dbg !129
  %339 = and i32 %338, %331, !dbg !129
  %340 = icmp eq i32 %339, 0, !dbg !129
  %341 = and i1 %340, %332, !dbg !130
  br i1 %341, label %342, label %354, !dbg !130

342:                                              ; preds = %336
  %343 = load float, ptr %334, align 4, !dbg !131, !tbaa !33
  %344 = lshr exact i32 %337, 1, !dbg !132
  %345 = sub nsw i32 %7, %344, !dbg !133
  %346 = sext i32 %345 to i64, !dbg !134
  %347 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %346, !dbg !134
  %348 = load float, ptr %347, align 4, !dbg !134, !tbaa !33
  %349 = fadd contract float %343, %348, !dbg !135
  store float %349, ptr %334, align 4, !dbg !136, !tbaa !33
  %350 = load float, ptr %335, align 4, !dbg !137, !tbaa !33
  %351 = getelementptr inbounds [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %346, !dbg !138
  %352 = load float, ptr %351, align 4, !dbg !138, !tbaa !33
  %353 = fadd contract float %350, %352, !dbg !139
  store float %353, ptr %335, align 4, !dbg !140, !tbaa !33
  br label %354, !dbg !141

354:                                              ; preds = %342, %336
  tail call void @llvm.nvvm.barrier0(), !dbg !142
  %355 = shl nsw i32 %337, 1, !dbg !143
  %356 = icmp samesign ugt i32 %355, %188, !dbg !109
  br i1 %356, label %357, label %336, !dbg !110, !llvm.loop !144

357:                                              ; preds = %354, %170
  %358 = add nsw i32 %188, -1, !dbg !147
  %359 = icmp eq i32 %7, %358, !dbg !148
  br i1 %359, label %360, label %398, !dbg !148

360:                                              ; preds = %357
  %361 = add nsw i32 %13, %8
  %362 = icmp slt i32 %188, %13, !dbg !149
  br i1 %362, label %369, label %363, !dbg !150

363:                                              ; preds = %360
  %364 = zext nneg i32 %7 to i64
  %365 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %364
  %366 = load float, ptr %365, align 4, !dbg !151, !tbaa !33
  %367 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %364
  %368 = load float, ptr %367, align 4, !dbg !152, !tbaa !33
  br label %390, !dbg !150

369:                                              ; preds = %360
  %370 = add nuw nsw i32 %188, %8, !dbg !153
  %371 = zext nneg i32 %7 to i64
  %372 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E6d_psum to ptr), i64 0, i64 %371
  %373 = getelementptr inbounds nuw [512 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ6reduceliiPfS_E7d_psum2 to ptr), i64 0, i64 %371
  %374 = load float, ptr %372, align 4, !tbaa !33
  %375 = load float, ptr %373, align 4, !tbaa !33
  br label %376, !dbg !150

376:                                              ; preds = %369, %376
  %377 = phi float [ %375, %369 ], [ %386, %376 ], !dbg !154
  %378 = phi float [ %374, %369 ], [ %383, %376 ], !dbg !155
  %379 = phi i32 [ %370, %369 ], [ %387, %376 ]
  %380 = zext nneg i32 %379 to i64, !dbg !154
  %381 = getelementptr inbounds nuw float, ptr %3, i64 %380, !dbg !154
  %382 = load float, ptr %381, align 4, !dbg !154, !tbaa !33
  %383 = fadd contract float %378, %382, !dbg !156
  %384 = getelementptr inbounds nuw float, ptr %4, i64 %380, !dbg !157
  %385 = load float, ptr %384, align 4, !dbg !157, !tbaa !33
  %386 = fadd contract float %377, %385, !dbg !158
  %387 = add nuw nsw i32 %379, 1, !dbg !159
  %388 = icmp slt i32 %387, %361, !dbg !149
  br i1 %388, label %376, label %389, !dbg !150, !llvm.loop !160

389:                                              ; preds = %376
  store float %383, ptr %372, align 4, !dbg !162, !tbaa !33
  store float %386, ptr %373, align 4, !dbg !163, !tbaa !33
  br label %390, !dbg !150

390:                                              ; preds = %363, %389
  %391 = phi float [ %368, %363 ], [ %386, %389 ], !dbg !152
  %392 = phi float [ %366, %363 ], [ %383, %389 ], !dbg !151
  %393 = mul nsw i32 %2, %6, !dbg !164
  %394 = shl nsw i32 %393, 9, !dbg !165
  %395 = sext i32 %394 to i64, !dbg !166
  %396 = getelementptr inbounds float, ptr %3, i64 %395, !dbg !166
  store float %392, ptr %396, align 4, !dbg !167, !tbaa !33
  %397 = getelementptr inbounds float, ptr %4, i64 %395, !dbg !168
  store float %391, ptr %397, align 4, !dbg !169, !tbaa !33
  br label %398, !dbg !170

398:                                              ; preds = %322, %320, %390, %357, %157, %159
  ret void, !dbg !171
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z4sradfiilPiS_S_S_PfS0_S0_S0_fS0_S0_(float noundef %0, i32 noundef %1, i32 noundef %2, i64 noundef %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef writeonly captures(none) %8, ptr noundef writeonly captures(none) %9, ptr noundef writeonly captures(none) %10, ptr noundef writeonly captures(none) %11, float noundef %12, ptr noundef writeonly captures(none) %13, ptr noundef readonly captures(none) %14) local_unnamed_addr #0 !dbg !172 {
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !174
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !176
  %18 = shl nsw i32 %16, 9, !dbg !178
  %19 = add nuw nsw i32 %18, %17, !dbg !179
  %20 = zext nneg i32 %19 to i64, !dbg !180
  %21 = icmp sgt i64 %3, %20, !dbg !181
  br i1 %21, label %22, label %112, !dbg !181

22:                                               ; preds = %15
  %23 = add nuw nsw i32 %19, 1, !dbg !182
  %24 = sdiv i32 %23, %1, !dbg !183
  %25 = mul i32 %24, %1, !dbg !184
  %26 = sub i32 %23, %25, !dbg !184
  %27 = icmp eq i32 %26, 0, !dbg !185
  %28 = select i1 %27, i32 %1, i32 %26, !dbg !185
  %29 = sext i1 %27 to i32, !dbg !185
  %30 = add nsw i32 %24, %29, !dbg !185
  %31 = add nsw i32 %28, -1, !dbg !186
  %32 = getelementptr inbounds nuw float, ptr %14, i64 %20, !dbg !187
  %33 = load float, ptr %32, align 4, !dbg !187, !tbaa !33
  %34 = sext i32 %31 to i64, !dbg !188
  %35 = getelementptr inbounds i32, ptr %4, i64 %34, !dbg !188
  %36 = load i32, ptr %35, align 4, !dbg !188, !tbaa !189
  %37 = mul nsw i32 %30, %1, !dbg !191
  %38 = add nsw i32 %37, %36, !dbg !192
  %39 = sext i32 %38 to i64, !dbg !193
  %40 = getelementptr inbounds float, ptr %14, i64 %39, !dbg !193
  %41 = load float, ptr %40, align 4, !dbg !193, !tbaa !33
  %42 = fsub contract float %41, %33, !dbg !194
  %43 = getelementptr inbounds i32, ptr %5, i64 %34, !dbg !195
  %44 = load i32, ptr %43, align 4, !dbg !195, !tbaa !189
  %45 = add nsw i32 %44, %37, !dbg !196
  %46 = sext i32 %45 to i64, !dbg !197
  %47 = getelementptr inbounds float, ptr %14, i64 %46, !dbg !197
  %48 = load float, ptr %47, align 4, !dbg !197, !tbaa !33
  %49 = fsub contract float %48, %33, !dbg !198
  %50 = sext i32 %30 to i64, !dbg !199
  %51 = getelementptr inbounds i32, ptr %7, i64 %50, !dbg !199
  %52 = load i32, ptr %51, align 4, !dbg !199, !tbaa !189
  %53 = mul nsw i32 %52, %1, !dbg !200
  %54 = add nsw i32 %53, %31, !dbg !201
  %55 = sext i32 %54 to i64, !dbg !202
  %56 = getelementptr inbounds float, ptr %14, i64 %55, !dbg !202
  %57 = load float, ptr %56, align 4, !dbg !202, !tbaa !33
  %58 = fsub contract float %57, %33, !dbg !203
  %59 = getelementptr inbounds i32, ptr %6, i64 %50, !dbg !204
  %60 = load i32, ptr %59, align 4, !dbg !204, !tbaa !189
  %61 = mul nsw i32 %60, %1, !dbg !205
  %62 = add nsw i32 %61, %31, !dbg !206
  %63 = sext i32 %62 to i64, !dbg !207
  %64 = getelementptr inbounds float, ptr %14, i64 %63, !dbg !207
  %65 = load float, ptr %64, align 4, !dbg !207, !tbaa !33
  %66 = fsub contract float %65, %33, !dbg !208
  %67 = fmul contract float %42, %42, !dbg !209
  %68 = fmul contract float %49, %49, !dbg !210
  %69 = fadd contract float %67, %68, !dbg !211
  %70 = fmul contract float %58, %58, !dbg !212
  %71 = fadd contract float %69, %70, !dbg !213
  %72 = fmul contract float %66, %66, !dbg !214
  %73 = fadd contract float %71, %72, !dbg !215
  %74 = fmul contract float %33, %33, !dbg !216
  %75 = fdiv contract float %73, %74, !dbg !217
  %76 = fadd contract float %42, %49, !dbg !218
  %77 = fadd contract float %76, %58, !dbg !219
  %78 = fadd contract float %77, %66, !dbg !220
  %79 = fdiv contract float %78, %33, !dbg !221
  %80 = fpext contract float %75 to double, !dbg !222
  %81 = fmul contract double %80, 5.000000e-01, !dbg !223
  %82 = fmul contract float %79, %79, !dbg !224
  %83 = fpext contract float %82 to double, !dbg !225
  %84 = fmul contract double %83, 6.250000e-02, !dbg !226
  %85 = fsub contract double %81, %84, !dbg !227
  %86 = fptrunc contract double %85 to float, !dbg !228
  %87 = fpext contract float %79 to double, !dbg !229
  %88 = fmul contract double %87, 2.500000e-01, !dbg !230
  %89 = fadd contract double %88, 1.000000e+00, !dbg !231
  %90 = fptrunc contract double %89 to float, !dbg !232
  %91 = fmul contract float %90, %90, !dbg !233
  %92 = fdiv contract float %86, %91, !dbg !234
  %93 = fsub contract float %92, %12, !dbg !235
  %94 = fadd contract float %12, 1.000000e+00, !dbg !236
  %95 = fmul contract float %12, %94, !dbg !237
  %96 = fdiv contract float %93, %95, !dbg !238
  %97 = fpext contract float %96 to double, !dbg !239
  %98 = fadd contract double %97, 1.000000e+00, !dbg !240
  %99 = fdiv contract double 1.000000e+00, %98, !dbg !241
  %100 = fptrunc contract double %99 to float, !dbg !242
  %101 = fcmp contract olt float %100, 0.000000e+00, !dbg !243
  br i1 %101, label %105, label %102, !dbg !243

102:                                              ; preds = %22
  %103 = fcmp contract ogt float %100, 1.000000e+00, !dbg !244
  br i1 %103, label %104, label %105, !dbg !244

104:                                              ; preds = %102
  br label %105, !dbg !245

105:                                              ; preds = %22, %102, %104
  %106 = phi float [ 1.000000e+00, %104 ], [ %100, %102 ], [ 0.000000e+00, %22 ], !dbg !186
  %107 = getelementptr inbounds nuw float, ptr %8, i64 %20, !dbg !246
  store float %42, ptr %107, align 4, !dbg !247, !tbaa !33
  %108 = getelementptr inbounds nuw float, ptr %9, i64 %20, !dbg !248
  store float %49, ptr %108, align 4, !dbg !249, !tbaa !33
  %109 = getelementptr inbounds nuw float, ptr %11, i64 %20, !dbg !250
  store float %58, ptr %109, align 4, !dbg !251, !tbaa !33
  %110 = getelementptr inbounds nuw float, ptr %10, i64 %20, !dbg !252
  store float %66, ptr %110, align 4, !dbg !253, !tbaa !33
  %111 = getelementptr inbounds nuw float, ptr %13, i64 %20, !dbg !254
  store float %106, ptr %111, align 4, !dbg !255, !tbaa !33
  br label %112, !dbg !256

112:                                              ; preds = %105, %15
  ret void, !dbg !257
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z5srad2fiilPiS_S_S_PfS0_S0_S0_S0_S0_(float noundef %0, i32 noundef %1, i32 noundef %2, i64 noundef %3, ptr noundef readnone captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readnone captures(none) %7, ptr noundef readonly captures(none) %8, ptr noundef readonly captures(none) %9, ptr noundef readonly captures(none) %10, ptr noundef readonly captures(none) %11, ptr noundef readonly captures(none) %12, ptr noundef captures(none) %13) local_unnamed_addr #0 !dbg !258 {
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !260
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !262
  %17 = shl nsw i32 %15, 9, !dbg !264
  %18 = add nuw nsw i32 %17, %16, !dbg !265
  %19 = zext nneg i32 %18 to i64, !dbg !266
  %20 = icmp sgt i64 %3, %19, !dbg !267
  br i1 %20, label %21, label %73, !dbg !267

21:                                               ; preds = %14
  %22 = add nuw nsw i32 %18, 1, !dbg !268
  %23 = sdiv i32 %22, %1, !dbg !269
  %24 = mul i32 %23, %1, !dbg !270
  %25 = sub i32 %22, %24, !dbg !270
  %26 = icmp eq i32 %25, 0, !dbg !271
  %27 = select i1 %26, i32 %1, i32 %25, !dbg !271
  %28 = sext i1 %26 to i32, !dbg !271
  %29 = add nsw i32 %23, %28, !dbg !271
  %30 = add nsw i32 %27, -1, !dbg !272
  %31 = getelementptr inbounds nuw float, ptr %12, i64 %19, !dbg !273
  %32 = load float, ptr %31, align 4, !dbg !273, !tbaa !33
  %33 = sext i32 %30 to i64, !dbg !274
  %34 = getelementptr inbounds i32, ptr %5, i64 %33, !dbg !274
  %35 = load i32, ptr %34, align 4, !dbg !274, !tbaa !189
  %36 = mul nsw i32 %29, %1, !dbg !275
  %37 = add nsw i32 %36, %35, !dbg !276
  %38 = sext i32 %37 to i64, !dbg !277
  %39 = getelementptr inbounds float, ptr %12, i64 %38, !dbg !277
  %40 = load float, ptr %39, align 4, !dbg !277, !tbaa !33
  %41 = sext i32 %29 to i64, !dbg !278
  %42 = getelementptr inbounds i32, ptr %6, i64 %41, !dbg !278
  %43 = load i32, ptr %42, align 4, !dbg !278, !tbaa !189
  %44 = mul nsw i32 %43, %1, !dbg !279
  %45 = add nsw i32 %44, %30, !dbg !280
  %46 = sext i32 %45 to i64, !dbg !281
  %47 = getelementptr inbounds float, ptr %12, i64 %46, !dbg !281
  %48 = load float, ptr %47, align 4, !dbg !281, !tbaa !33
  %49 = getelementptr inbounds nuw float, ptr %8, i64 %19, !dbg !282
  %50 = load float, ptr %49, align 4, !dbg !282, !tbaa !33
  %51 = fmul contract float %32, %50, !dbg !283
  %52 = getelementptr inbounds nuw float, ptr %9, i64 %19, !dbg !284
  %53 = load float, ptr %52, align 4, !dbg !284, !tbaa !33
  %54 = fmul contract float %40, %53, !dbg !285
  %55 = fadd contract float %51, %54, !dbg !286
  %56 = getelementptr inbounds nuw float, ptr %11, i64 %19, !dbg !287
  %57 = load float, ptr %56, align 4, !dbg !287, !tbaa !33
  %58 = fmul contract float %32, %57, !dbg !288
  %59 = fadd contract float %55, %58, !dbg !289
  %60 = getelementptr inbounds nuw float, ptr %10, i64 %19, !dbg !290
  %61 = load float, ptr %60, align 4, !dbg !290, !tbaa !33
  %62 = fmul contract float %48, %61, !dbg !291
  %63 = fadd contract float %59, %62, !dbg !292
  %64 = getelementptr inbounds nuw float, ptr %13, i64 %19, !dbg !293
  %65 = load float, ptr %64, align 4, !dbg !293, !tbaa !33
  %66 = fpext contract float %65 to double, !dbg !293
  %67 = fpext contract float %0 to double, !dbg !294
  %68 = fmul contract double %67, 2.500000e-01, !dbg !295
  %69 = fpext contract float %63 to double, !dbg !296
  %70 = fmul contract double %68, %69, !dbg !297
  %71 = fadd contract double %70, %66, !dbg !298
  %72 = fptrunc contract double %71 to float, !dbg !293
  store float %72, ptr %64, align 4, !dbg !299, !tbaa !33
  br label %73, !dbg !300

73:                                               ; preds = %21, %14
  ret void, !dbg !301
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z8compresslPf(i64 noundef %0, ptr noundef captures(none) %1) local_unnamed_addr #0 !dbg !302 {
  %3 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !304
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !306
  %5 = shl nsw i32 %3, 9, !dbg !308
  %6 = add nuw nsw i32 %5, %4, !dbg !309
  %7 = zext nneg i32 %6 to i64, !dbg !310
  %8 = icmp sgt i64 %0, %7, !dbg !311
  br i1 %8, label %9, label %41, !dbg !311

9:                                                ; preds = %2
  %10 = getelementptr inbounds nuw float, ptr %1, i64 %7, !dbg !312
  %11 = load float, ptr %10, align 4, !dbg !312, !tbaa !33
  %12 = fcmp olt float %11, 0x3810000000000000, !dbg !313
  %13 = fmul float %11, 0x4160000000000000, !dbg !313
  %14 = select i1 %12, float %13, float %11, !dbg !313
  %15 = select i1 %12, float -2.300000e+01, float 0.000000e+00, !dbg !313
  %16 = bitcast float %14 to i32, !dbg !313
  %17 = add i32 %16, -1059760811, !dbg !313
  %18 = and i32 %17, -8388608, !dbg !313
  %19 = sub i32 %16, %18, !dbg !313
  %20 = bitcast i32 %19 to float, !dbg !313
  %21 = sitofp i32 %18 to float, !dbg !313
  %22 = tail call float @llvm.fma.f32(float %21, float 0x3E80000000000000, float %15), !dbg !313
  %23 = fadd float %20, -1.000000e+00, !dbg !313
  %24 = tail call float @llvm.fma.f32(float %23, float 0xBFC0AA04E0000000, float 0x3FC2073EC0000000), !dbg !313
  %25 = tail call float @llvm.fma.f32(float %24, float %23, float 0xBFBF19B980000000), !dbg !313
  %26 = tail call float @llvm.fma.f32(float %25, float %23, float 0x3FC1E52AA0000000), !dbg !313
  %27 = tail call float @llvm.fma.f32(float %26, float %23, float 0xBFC55B1720000000), !dbg !313
  %28 = tail call float @llvm.fma.f32(float %27, float %23, float 0x3FC99DA160000000), !dbg !313
  %29 = tail call float @llvm.fma.f32(float %28, float %23, float 0xBFCFFFE440000000), !dbg !313
  %30 = tail call float @llvm.fma.f32(float %29, float %23, float 0x3FD5554F00000000), !dbg !313
  %31 = tail call float @llvm.fma.f32(float %30, float %23, float -5.000000e-01), !dbg !313
  %32 = fmul float %23, %31, !dbg !313
  %33 = tail call float @llvm.fma.f32(float %32, float %23, float %23), !dbg !313
  %34 = tail call float @llvm.fma.f32(float %22, float 0x3FE62E4300000000, float %33), !dbg !313
  %35 = icmp ugt i32 %16, 2139095039, !dbg !313
  %36 = tail call float @llvm.fma.f32(float %14, float 0x7FF0000000000000, float 0x7FF0000000000000), !dbg !313
  %37 = select i1 %35, float %36, float %34, !dbg !313
  %38 = fcmp oeq float %14, 0.000000e+00, !dbg !313
  %39 = fmul contract float %37, 2.550000e+02, !dbg !318
  %40 = select i1 %38, float 0xFFF0000000000000, float %39, !dbg !313
  store float %40, ptr %10, align 4, !dbg !319, !tbaa !33
  br label %41, !dbg !320

41:                                               ; preds = %9, %2
  ret void, !dbg !321
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.saturate.f(float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rm.f(float, float, float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #5

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #5 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #6 = { nounwind }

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
!7 = !DIFile(filename: "main.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!8 = !{ptr @_Z7extractlPf}
!9 = !{ptr @_Z7preparelPfS_S_}
!10 = !{ptr @_Z6reduceliiPfS_}
!11 = !{ptr @_Z4sradfiilPiS_S_S_PfS0_S0_S0_fS0_S0_}
!12 = !{ptr @_Z5srad2fiilPiS_S_S_PfS0_S0_S0_S0_S0_}
!13 = !{ptr @_Z8compresslPf}
!14 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!15 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!16 = !{i32 2, i32 0}
!17 = distinct !DISubprogram(name: "extract", scope: !18, file: !18, line: 2, type: !19, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "./extract_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!19 = !DISubroutineType(types: !20)
!20 = !{}
!21 = !DILocation(line: 66, column: 3, scope: !22, inlinedAt: !24)
!22 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !23, file: !23, line: 66, type: !19, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!23 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!24 = distinct !DILocation(line: 6, column: 11, scope: !17)
!25 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !23, file: !23, line: 53, type: !19, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!27 = distinct !DILocation(line: 7, column: 11, scope: !17)
!28 = !DILocation(line: 8, column: 14, scope: !17)
!29 = !DILocation(line: 8, column: 30, scope: !17)
!30 = !DILocation(line: 11, column: 5, scope: !17)
!31 = !DILocation(line: 11, column: 7, scope: !17)
!32 = !DILocation(line: 13, column: 17, scope: !17)
!33 = !{!34, !34, i64 0}
!34 = !{!"float", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C++ TBAA"}
!37 = !DILocation(line: 13, column: 24, scope: !17)
!38 = !DILocation(line: 113, column: 43, scope: !39, inlinedAt: !41)
!39 = distinct !DISubprogram(name: "expf", scope: !40, file: !40, line: 113, type: !19, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!40 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!41 = distinct !DILocation(line: 52, column: 42, scope: !42, inlinedAt: !44)
!42 = distinct !DISubprogram(name: "exp", scope: !43, file: !43, line: 52, type: !19, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!43 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!44 = distinct !DILocation(line: 13, column: 13, scope: !17)
!45 = !DILocation(line: 13, column: 11, scope: !17)
!46 = !DILocation(line: 15, column: 2, scope: !17)
!47 = !DILocation(line: 17, column: 1, scope: !17)
!48 = distinct !DISubprogram(name: "prepare", scope: !49, file: !49, line: 2, type: !19, scopeLine: 5, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = !DIFile(filename: "./prepare_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!50 = !DILocation(line: 66, column: 3, scope: !22, inlinedAt: !51)
!51 = distinct !DILocation(line: 8, column: 11, scope: !48)
!52 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !53)
!53 = distinct !DILocation(line: 9, column: 11, scope: !48)
!54 = !DILocation(line: 10, column: 14, scope: !48)
!55 = !DILocation(line: 10, column: 30, scope: !48)
!56 = !DILocation(line: 13, column: 5, scope: !48)
!57 = !DILocation(line: 13, column: 7, scope: !48)
!58 = !DILocation(line: 15, column: 16, scope: !48)
!59 = !DILocation(line: 15, column: 3, scope: !48)
!60 = !DILocation(line: 15, column: 14, scope: !48)
!61 = !DILocation(line: 16, column: 24, scope: !48)
!62 = !DILocation(line: 16, column: 3, scope: !48)
!63 = !DILocation(line: 16, column: 15, scope: !48)
!64 = !DILocation(line: 18, column: 2, scope: !48)
!65 = !DILocation(line: 20, column: 1, scope: !48)
!66 = distinct !DISubprogram(name: "reduce", scope: !67, file: !67, line: 2, type: !19, scopeLine: 6, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!67 = !DIFile(filename: "./reduce_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!68 = !DILocation(line: 66, column: 3, scope: !22, inlinedAt: !69)
!69 = distinct !DILocation(line: 9, column: 14, scope: !66)
!70 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !71)
!71 = distinct !DILocation(line: 10, column: 11, scope: !66)
!72 = !DILocation(line: 11, column: 14, scope: !66)
!73 = !DILocation(line: 11, column: 30, scope: !66)
!74 = !DILocation(line: 92, column: 3, scope: !75, inlinedAt: !76)
!75 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !23, file: !23, line: 92, type: !19, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!76 = distinct !DILocation(line: 12, column: 27, scope: !66)
!77 = !DILocation(line: 12, column: 36, scope: !66)
!78 = !DILocation(line: 12, column: 51, scope: !66)
!79 = !DILocation(line: 12, column: 25, scope: !66)
!80 = !DILocation(line: 23, column: 7, scope: !66)
!81 = !DILocation(line: 25, column: 16, scope: !66)
!82 = !DILocation(line: 25, column: 14, scope: !66)
!83 = !DILocation(line: 26, column: 17, scope: !66)
!84 = !DILocation(line: 26, column: 15, scope: !66)
!85 = !DILocation(line: 28, column: 2, scope: !66)
!86 = !DILocation(line: 31, column: 5, scope: !66)
!87 = !DILocation(line: 35, column: 8, scope: !66)
!88 = !DILocation(line: 39, column: 18, scope: !66)
!89 = !DILocation(line: 40, column: 18, scope: !66)
!90 = !DILocation(line: 40, column: 40, scope: !66)
!91 = !DILocation(line: 40, column: 31, scope: !66)
!92 = !DILocation(line: 40, column: 29, scope: !66)
!93 = !DILocation(line: 40, column: 16, scope: !66)
!94 = !DILocation(line: 41, column: 19, scope: !66)
!95 = !DILocation(line: 41, column: 33, scope: !66)
!96 = !DILocation(line: 41, column: 31, scope: !66)
!97 = !DILocation(line: 41, column: 17, scope: !66)
!98 = !DILocation(line: 42, column: 4, scope: !66)
!99 = !DILocation(line: 44, column: 4, scope: !66)
!100 = !DILocation(line: 47, column: 8, scope: !66)
!101 = !DILocation(line: 48, column: 38, scope: !66)
!102 = !DILocation(line: 48, column: 36, scope: !66)
!103 = !DILocation(line: 49, column: 39, scope: !66)
!104 = !DILocation(line: 49, column: 37, scope: !66)
!105 = !DILocation(line: 50, column: 3, scope: !66)
!106 = !DILocation(line: 55, column: 23, scope: !66)
!107 = !DILocation(line: 55, column: 9, scope: !66)
!108 = !DILocation(line: 76, column: 11, scope: !66)
!109 = !DILocation(line: 81, column: 14, scope: !66)
!110 = !DILocation(line: 81, column: 4, scope: !66)
!111 = !DILocation(line: 59, column: 19, scope: !66)
!112 = !DILocation(line: 60, column: 19, scope: !66)
!113 = !DILocation(line: 60, column: 41, scope: !66)
!114 = !DILocation(line: 60, column: 32, scope: !66)
!115 = !DILocation(line: 60, column: 30, scope: !66)
!116 = !DILocation(line: 60, column: 17, scope: !66)
!117 = !DILocation(line: 61, column: 20, scope: !66)
!118 = !DILocation(line: 61, column: 34, scope: !66)
!119 = !DILocation(line: 61, column: 32, scope: !66)
!120 = !DILocation(line: 61, column: 18, scope: !66)
!121 = !DILocation(line: 62, column: 5, scope: !66)
!122 = !DILocation(line: 64, column: 5, scope: !66)
!123 = !DILocation(line: 67, column: 9, scope: !66)
!124 = !DILocation(line: 68, column: 39, scope: !66)
!125 = !DILocation(line: 68, column: 37, scope: !66)
!126 = !DILocation(line: 69, column: 40, scope: !66)
!127 = !DILocation(line: 69, column: 38, scope: !66)
!128 = !DILocation(line: 70, column: 4, scope: !66)
!129 = !DILocation(line: 83, column: 19, scope: !66)
!130 = !DILocation(line: 83, column: 24, scope: !66)
!131 = !DILocation(line: 84, column: 19, scope: !66)
!132 = !DILocation(line: 84, column: 43, scope: !66)
!133 = !DILocation(line: 84, column: 41, scope: !66)
!134 = !DILocation(line: 84, column: 32, scope: !66)
!135 = !DILocation(line: 84, column: 30, scope: !66)
!136 = !DILocation(line: 84, column: 17, scope: !66)
!137 = !DILocation(line: 85, column: 20, scope: !66)
!138 = !DILocation(line: 85, column: 34, scope: !66)
!139 = !DILocation(line: 85, column: 32, scope: !66)
!140 = !DILocation(line: 85, column: 18, scope: !66)
!141 = !DILocation(line: 86, column: 5, scope: !66)
!142 = !DILocation(line: 88, column: 5, scope: !66)
!143 = !DILocation(line: 81, column: 23, scope: !66)
!144 = distinct !{!144, !110, !145, !146}
!145 = !DILocation(line: 89, column: 4, scope: !66)
!146 = !{!"llvm.loop.mustprogress"}
!147 = !DILocation(line: 91, column: 14, scope: !66)
!148 = !DILocation(line: 91, column: 9, scope: !66)
!149 = !DILocation(line: 93, column: 36, scope: !66)
!150 = !DILocation(line: 93, column: 5, scope: !66)
!151 = !DILocation(line: 98, column: 39, scope: !66)
!152 = !DILocation(line: 99, column: 40, scope: !66)
!153 = !DILocation(line: 93, column: 30, scope: !66)
!154 = !DILocation(line: 94, column: 32, scope: !66)
!155 = !DILocation(line: 94, column: 19, scope: !66)
!156 = !DILocation(line: 94, column: 30, scope: !66)
!157 = !DILocation(line: 95, column: 34, scope: !66)
!158 = !DILocation(line: 95, column: 32, scope: !66)
!159 = !DILocation(line: 93, column: 62, scope: !66)
!160 = distinct !{!160, !150, !161, !146}
!161 = !DILocation(line: 96, column: 5, scope: !66)
!162 = !DILocation(line: 94, scope: !66)
!163 = !DILocation(line: 95, scope: !66)
!164 = !DILocation(line: 98, column: 14, scope: !66)
!165 = !DILocation(line: 98, column: 20, scope: !66)
!166 = !DILocation(line: 98, column: 5, scope: !66)
!167 = !DILocation(line: 98, column: 37, scope: !66)
!168 = !DILocation(line: 99, column: 5, scope: !66)
!169 = !DILocation(line: 99, column: 38, scope: !66)
!170 = !DILocation(line: 100, column: 4, scope: !66)
!171 = !DILocation(line: 104, column: 1, scope: !66)
!172 = distinct !DISubprogram(name: "srad", scope: !173, file: !173, line: 4, type: !19, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!173 = !DIFile(filename: "./srad_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!174 = !DILocation(line: 66, column: 3, scope: !22, inlinedAt: !175)
!175 = distinct !DILocation(line: 21, column: 14, scope: !172)
!176 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !177)
!177 = distinct !DILocation(line: 22, column: 11, scope: !172)
!178 = !DILocation(line: 23, column: 13, scope: !172)
!179 = !DILocation(line: 23, column: 28, scope: !172)
!180 = !DILocation(line: 41, column: 5, scope: !172)
!181 = !DILocation(line: 41, column: 7, scope: !172)
!182 = !DILocation(line: 34, column: 11, scope: !172)
!183 = !DILocation(line: 35, column: 15, scope: !172)
!184 = !DILocation(line: 34, column: 15, scope: !172)
!185 = !DILocation(line: 36, column: 19, scope: !172)
!186 = !DILocation(line: 0, scope: !172)
!187 = !DILocation(line: 44, column: 10, scope: !172)
!188 = !DILocation(line: 47, column: 18, scope: !172)
!189 = !{!190, !190, i64 0}
!190 = !{!"int", !35, i64 0}
!191 = !DILocation(line: 47, column: 34, scope: !172)
!192 = !DILocation(line: 47, column: 28, scope: !172)
!193 = !DILocation(line: 47, column: 14, scope: !172)
!194 = !DILocation(line: 47, column: 40, scope: !172)
!195 = !DILocation(line: 48, column: 18, scope: !172)
!196 = !DILocation(line: 48, column: 28, scope: !172)
!197 = !DILocation(line: 48, column: 14, scope: !172)
!198 = !DILocation(line: 48, column: 40, scope: !172)
!199 = !DILocation(line: 49, column: 29, scope: !172)
!200 = !DILocation(line: 49, column: 28, scope: !172)
!201 = !DILocation(line: 49, column: 22, scope: !172)
!202 = !DILocation(line: 49, column: 14, scope: !172)
!203 = !DILocation(line: 49, column: 40, scope: !172)
!204 = !DILocation(line: 50, column: 29, scope: !172)
!205 = !DILocation(line: 50, column: 28, scope: !172)
!206 = !DILocation(line: 50, column: 22, scope: !172)
!207 = !DILocation(line: 50, column: 14, scope: !172)
!208 = !DILocation(line: 50, column: 40, scope: !172)
!209 = !DILocation(line: 53, column: 19, scope: !172)
!210 = !DILocation(line: 53, column: 39, scope: !172)
!211 = !DILocation(line: 53, column: 29, scope: !172)
!212 = !DILocation(line: 53, column: 59, scope: !172)
!213 = !DILocation(line: 53, column: 49, scope: !172)
!214 = !DILocation(line: 53, column: 79, scope: !172)
!215 = !DILocation(line: 53, column: 69, scope: !172)
!216 = !DILocation(line: 53, column: 97, scope: !172)
!217 = !DILocation(line: 53, column: 90, scope: !172)
!218 = !DILocation(line: 56, column: 19, scope: !172)
!219 = !DILocation(line: 56, column: 30, scope: !172)
!220 = !DILocation(line: 56, column: 41, scope: !172)
!221 = !DILocation(line: 56, column: 53, scope: !172)
!222 = !DILocation(line: 59, column: 17, scope: !172)
!223 = !DILocation(line: 59, column: 16, scope: !172)
!224 = !DILocation(line: 59, column: 41, scope: !172)
!225 = !DILocation(line: 59, column: 37, scope: !172)
!226 = !DILocation(line: 59, column: 36, scope: !172)
!227 = !DILocation(line: 59, column: 23, scope: !172)
!228 = !DILocation(line: 59, column: 12, scope: !172)
!229 = !DILocation(line: 60, column: 22, scope: !172)
!230 = !DILocation(line: 60, column: 21, scope: !172)
!231 = !DILocation(line: 60, column: 14, scope: !172)
!232 = !DILocation(line: 60, column: 12, scope: !172)
!233 = !DILocation(line: 61, column: 24, scope: !172)
!234 = !DILocation(line: 61, column: 17, scope: !172)
!235 = !DILocation(line: 64, column: 18, scope: !172)
!236 = !DILocation(line: 64, column: 43, scope: !172)
!237 = !DILocation(line: 64, column: 39, scope: !172)
!238 = !DILocation(line: 64, column: 28, scope: !172)
!239 = !DILocation(line: 65, column: 24, scope: !172)
!240 = !DILocation(line: 65, column: 23, scope: !172)
!241 = !DILocation(line: 65, column: 17, scope: !172)
!242 = !DILocation(line: 65, column: 13, scope: !172)
!243 = !DILocation(line: 68, column: 15, scope: !172)
!244 = !DILocation(line: 71, column: 20, scope: !172)
!245 = !DILocation(line: 73, column: 3, scope: !172)
!246 = !DILocation(line: 76, column: 3, scope: !172)
!247 = !DILocation(line: 76, column: 12, scope: !172)
!248 = !DILocation(line: 77, column: 3, scope: !172)
!249 = !DILocation(line: 77, column: 12, scope: !172)
!250 = !DILocation(line: 78, column: 3, scope: !172)
!251 = !DILocation(line: 78, column: 12, scope: !172)
!252 = !DILocation(line: 79, column: 3, scope: !172)
!253 = !DILocation(line: 79, column: 12, scope: !172)
!254 = !DILocation(line: 80, column: 3, scope: !172)
!255 = !DILocation(line: 80, column: 11, scope: !172)
!256 = !DILocation(line: 82, column: 2, scope: !172)
!257 = !DILocation(line: 84, column: 1, scope: !172)
!258 = distinct !DISubprogram(name: "srad2", scope: !259, file: !259, line: 4, type: !19, scopeLine: 17, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!259 = !DIFile(filename: "./srad2_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!260 = !DILocation(line: 66, column: 3, scope: !22, inlinedAt: !261)
!261 = distinct !DILocation(line: 20, column: 14, scope: !258)
!262 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !263)
!263 = distinct !DILocation(line: 21, column: 11, scope: !258)
!264 = !DILocation(line: 22, column: 13, scope: !258)
!265 = !DILocation(line: 22, column: 28, scope: !258)
!266 = !DILocation(line: 38, column: 5, scope: !258)
!267 = !DILocation(line: 38, column: 7, scope: !258)
!268 = !DILocation(line: 31, column: 11, scope: !258)
!269 = !DILocation(line: 32, column: 15, scope: !258)
!270 = !DILocation(line: 31, column: 15, scope: !258)
!271 = !DILocation(line: 33, column: 19, scope: !258)
!272 = !DILocation(line: 0, scope: !258)
!273 = !DILocation(line: 41, column: 10, scope: !258)
!274 = !DILocation(line: 42, column: 14, scope: !258)
!275 = !DILocation(line: 42, column: 30, scope: !258)
!276 = !DILocation(line: 42, column: 24, scope: !258)
!277 = !DILocation(line: 42, column: 10, scope: !258)
!278 = !DILocation(line: 44, column: 27, scope: !258)
!279 = !DILocation(line: 44, column: 25, scope: !258)
!280 = !DILocation(line: 44, column: 18, scope: !258)
!281 = !DILocation(line: 44, column: 10, scope: !258)
!282 = !DILocation(line: 47, column: 14, scope: !258)
!283 = !DILocation(line: 47, column: 13, scope: !258)
!284 = !DILocation(line: 47, column: 30, scope: !258)
!285 = !DILocation(line: 47, column: 29, scope: !258)
!286 = !DILocation(line: 47, column: 23, scope: !258)
!287 = !DILocation(line: 47, column: 46, scope: !258)
!288 = !DILocation(line: 47, column: 45, scope: !258)
!289 = !DILocation(line: 47, column: 39, scope: !258)
!290 = !DILocation(line: 47, column: 62, scope: !258)
!291 = !DILocation(line: 47, column: 61, scope: !258)
!292 = !DILocation(line: 47, column: 55, scope: !258)
!293 = !DILocation(line: 50, column: 13, scope: !258)
!294 = !DILocation(line: 50, column: 28, scope: !258)
!295 = !DILocation(line: 50, column: 27, scope: !258)
!296 = !DILocation(line: 50, column: 37, scope: !258)
!297 = !DILocation(line: 50, column: 36, scope: !258)
!298 = !DILocation(line: 50, column: 21, scope: !258)
!299 = !DILocation(line: 50, column: 11, scope: !258)
!300 = !DILocation(line: 52, column: 2, scope: !258)
!301 = !DILocation(line: 54, column: 1, scope: !258)
!302 = distinct !DISubprogram(name: "compress", scope: !303, file: !303, line: 2, type: !19, scopeLine: 3, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!303 = !DIFile(filename: "./compress_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v1")
!304 = !DILocation(line: 66, column: 3, scope: !22, inlinedAt: !305)
!305 = distinct !DILocation(line: 6, column: 11, scope: !302)
!306 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !307)
!307 = distinct !DILocation(line: 7, column: 11, scope: !302)
!308 = !DILocation(line: 8, column: 14, scope: !302)
!309 = !DILocation(line: 8, column: 30, scope: !302)
!310 = !DILocation(line: 11, column: 5, scope: !302)
!311 = !DILocation(line: 11, column: 7, scope: !302)
!312 = !DILocation(line: 13, column: 17, scope: !302)
!313 = !DILocation(line: 187, column: 10, scope: !314, inlinedAt: !315)
!314 = distinct !DISubprogram(name: "logf", scope: !40, file: !40, line: 186, type: !19, scopeLine: 186, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!315 = distinct !DILocation(line: 158, column: 42, scope: !316, inlinedAt: !317)
!316 = distinct !DISubprogram(name: "log", scope: !43, file: !43, line: 158, type: !19, scopeLine: 158, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!317 = distinct !DILocation(line: 13, column: 13, scope: !302)
!318 = !DILocation(line: 13, column: 25, scope: !302)
!319 = !DILocation(line: 13, column: 11, scope: !302)
!320 = !DILocation(line: 15, column: 2, scope: !302)
!321 = !DILocation(line: 17, column: 1, scope: !302)
