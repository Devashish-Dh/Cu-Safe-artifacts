; ModuleID = 'srad.cu'
source_filename = "srad.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5north = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5south = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4east = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4west = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE7south_c = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE6east_c = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE13c_cuda_result = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE4temp = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z11srad_cuda_1PfS_S_S_S_S_iif(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef writeonly captures(none) %5, i32 noundef %6, i32 noundef %7, float noundef %8) local_unnamed_addr #0 !dbg !13 {
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !17
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !21
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !24
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !27
  %14 = shl nsw i32 %6, 4, !dbg !30
  %15 = mul i32 %14, %11, !dbg !31
  %16 = shl nsw i32 %10, 4, !dbg !32
  %17 = add nsw i32 %15, %16, !dbg !33
  %18 = mul nsw i32 %6, %13, !dbg !34
  %19 = add nsw i32 %17, %18, !dbg !35
  %20 = add nsw i32 %19, %12, !dbg !36
  %21 = add i32 %17, %12, !dbg !37
  %22 = sub i32 %21, %6, !dbg !38
  %23 = add i32 %21, %14, !dbg !39
  %24 = sext i32 %22 to i64, !dbg !40
  %25 = getelementptr inbounds float, ptr %4, i64 %24, !dbg !40
  %26 = load float, ptr %25, align 4, !dbg !40, !tbaa !41
  %27 = zext nneg i32 %13 to i64, !dbg !45
  %28 = zext nneg i32 %12 to i64, !dbg !45
  %29 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5north to ptr), i64 0, i64 %27, i64 %28, !dbg !45
  store float %26, ptr %29, align 4, !dbg !46, !tbaa !41
  %30 = sext i32 %23 to i64, !dbg !47
  %31 = getelementptr inbounds float, ptr %4, i64 %30, !dbg !47
  %32 = load float, ptr %31, align 4, !dbg !47, !tbaa !41
  %33 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE5south to ptr), i64 0, i64 %27, i64 %28, !dbg !48
  store float %32, ptr %33, align 4, !dbg !49, !tbaa !41
  %34 = icmp eq i32 %11, 0, !dbg !50
  br i1 %34, label %35, label %40, !dbg !50

35:                                               ; preds = %9
  %36 = add nuw nsw i32 %16, %12, !dbg !51
  %37 = zext nneg i32 %36 to i64, !dbg !52
  %38 = getelementptr inbounds nuw float, ptr %4, i64 %37, !dbg !52
  %39 = load float, ptr %38, align 4, !dbg !52, !tbaa !41
  store float %39, ptr %29, align 4, !dbg !53, !tbaa !41
  br label %52, !dbg !54

40:                                               ; preds = %9
  %41 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !55
  %42 = add nsw i32 %41, -1, !dbg !58
  %43 = icmp eq i32 %11, %42, !dbg !59
  br i1 %43, label %44, label %52, !dbg !59

44:                                               ; preds = %40
  %45 = mul nsw i32 %6, 15
  %46 = add nuw i32 %16, %12
  %47 = add i32 %46, %45
  %48 = add i32 %47, %15
  %49 = zext i32 %48 to i64
  %50 = getelementptr inbounds nuw float, ptr %4, i64 %49
  %51 = load float, ptr %50, align 4, !dbg !60, !tbaa !41
  store float %51, ptr %33, align 4, !dbg !61, !tbaa !41
  br label %52, !dbg !62

52:                                               ; preds = %40, %44, %35
  tail call void @llvm.nvvm.barrier0(), !dbg !63
  %53 = sext i32 %19 to i64, !dbg !64
  %54 = getelementptr float, ptr %4, i64 %53, !dbg !64
  %55 = getelementptr i8, ptr %54, i64 -4, !dbg !64
  %56 = load float, ptr %55, align 4, !dbg !64, !tbaa !41
  %57 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4west to ptr), i64 0, i64 %27, i64 %28, !dbg !65
  store float %56, ptr %57, align 4, !dbg !66, !tbaa !41
  %58 = getelementptr i8, ptr %54, i64 64, !dbg !67
  %59 = load float, ptr %58, align 4, !dbg !67, !tbaa !41
  %60 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4east to ptr), i64 0, i64 %27, i64 %28, !dbg !68
  store float %59, ptr %60, align 4, !dbg !69, !tbaa !41
  %61 = icmp eq i32 %10, 0, !dbg !70
  br i1 %61, label %62, label %67, !dbg !70

62:                                               ; preds = %52
  %63 = add nsw i32 %15, %18, !dbg !71
  %64 = sext i32 %63 to i64, !dbg !72
  %65 = getelementptr inbounds float, ptr %4, i64 %64, !dbg !72
  %66 = load float, ptr %65, align 4, !dbg !72, !tbaa !41
  store float %66, ptr %57, align 4, !dbg !73, !tbaa !41
  br label %79, !dbg !74

67:                                               ; preds = %52
  %68 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !75
  %69 = add nsw i32 %68, -1, !dbg !78
  %70 = icmp eq i32 %10, %69, !dbg !79
  br i1 %70, label %71, label %79, !dbg !79

71:                                               ; preds = %67
  %72 = shl i32 %68, 4
  %73 = add i32 %72, -1
  %74 = add i32 %73, %18
  %75 = add i32 %74, %15
  %76 = zext i32 %75 to i64
  %77 = getelementptr inbounds nuw float, ptr %4, i64 %76
  %78 = load float, ptr %77, align 4, !dbg !80, !tbaa !41
  store float %78, ptr %60, align 4, !dbg !81, !tbaa !41
  br label %79, !dbg !82

79:                                               ; preds = %67, %71, %62
  tail call void @llvm.nvvm.barrier0(), !dbg !83
  %80 = sext i32 %20 to i64, !dbg !84
  %81 = getelementptr inbounds float, ptr %4, i64 %80, !dbg !84
  %82 = load float, ptr %81, align 4, !dbg !84, !tbaa !41
  %83 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %27, !dbg !85
  %84 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %27, i64 %28, !dbg !85
  store float %82, ptr %84, align 4, !dbg !86, !tbaa !41
  tail call void @llvm.nvvm.barrier0(), !dbg !87
  %85 = load float, ptr %84, align 4, !dbg !88, !tbaa !41
  %86 = icmp eq i32 %13, 0, !dbg !89
  %87 = icmp eq i32 %12, 0
  %88 = or i32 %13, %12, !dbg !90
  %89 = icmp eq i32 %88, 0, !dbg !90
  br i1 %89, label %90, label %93, !dbg !90

90:                                               ; preds = %79
  %91 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 64), i64 0, i64 %28, !dbg !91
  %92 = getelementptr inbounds nuw i8, ptr %83, i64 4, !dbg !92
  br label %153, !dbg !93

93:                                               ; preds = %79
  %94 = icmp eq i32 %12, 15
  %95 = and i1 %86, %94, !dbg !94
  br i1 %95, label %96, label %99, !dbg !94

96:                                               ; preds = %93
  %97 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 64), i64 0, i64 %28, !dbg !95
  %98 = getelementptr inbounds nuw i8, ptr %83, i64 56, !dbg !96
  br label %153, !dbg !97

99:                                               ; preds = %93
  %100 = icmp eq i32 %13, 15, !dbg !98
  %101 = and i1 %100, %94, !dbg !99
  br i1 %101, label %102, label %105, !dbg !99

102:                                              ; preds = %99
  %103 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 896), i64 0, i64 %28, !dbg !100
  %104 = getelementptr inbounds nuw i8, ptr %83, i64 56, !dbg !101
  br label %153, !dbg !102

105:                                              ; preds = %99
  %106 = and i1 %100, %87, !dbg !103
  br i1 %106, label %107, label %110, !dbg !103

107:                                              ; preds = %105
  %108 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 896), i64 0, i64 %28, !dbg !104
  %109 = getelementptr inbounds nuw i8, ptr %83, i64 4, !dbg !105
  br label %153, !dbg !106

110:                                              ; preds = %105
  br i1 %86, label %111, label %119, !dbg !107

111:                                              ; preds = %110
  %112 = getelementptr inbounds nuw [16 x float], ptr getelementptr inbounds nuw (i8, ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 64), i64 0, i64 %28, !dbg !108
  %113 = add nsw i32 %12, -1, !dbg !109
  %114 = sext i32 %113 to i64, !dbg !110
  %115 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %27, i64 %114, !dbg !110
  %116 = add nuw nsw i32 %12, 1, !dbg !111
  %117 = zext nneg i32 %116 to i64, !dbg !112
  %118 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %27, i64 %117, !dbg !112
  br label %153, !dbg !113

119:                                              ; preds = %110
  br i1 %94, label %120, label %128, !dbg !114

120:                                              ; preds = %119
  %121 = add nsw i32 %13, -1, !dbg !115
  %122 = zext nneg i32 %121 to i64, !dbg !116
  %123 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %122, i64 %28, !dbg !116
  %124 = add nuw nsw i32 %13, 1, !dbg !117
  %125 = zext nneg i32 %124 to i64, !dbg !118
  %126 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %125, i64 %28, !dbg !118
  %127 = getelementptr inbounds nuw i8, ptr %83, i64 56, !dbg !119
  br label %153, !dbg !120

128:                                              ; preds = %119
  br i1 %100, label %129, label %137, !dbg !121

129:                                              ; preds = %128
  %130 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 14, i64 %28, !dbg !122
  %131 = add nsw i32 %12, -1, !dbg !123
  %132 = sext i32 %131 to i64, !dbg !124
  %133 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %27, i64 %132, !dbg !124
  %134 = add nuw nsw i32 %12, 1, !dbg !125
  %135 = zext nneg i32 %134 to i64, !dbg !126
  %136 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %27, i64 %135, !dbg !126
  br label %153, !dbg !127

137:                                              ; preds = %128
  %138 = add nsw i32 %13, -1, !dbg !128
  %139 = zext nneg i32 %138 to i64, !dbg !128
  %140 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %139, i64 %28, !dbg !128
  %141 = add nuw nsw i32 %13, 1, !dbg !128
  %142 = zext nneg i32 %141 to i64, !dbg !128
  %143 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %142, i64 %28, !dbg !128
  br i1 %87, label %144, label %146, !dbg !129

144:                                              ; preds = %137
  %145 = getelementptr inbounds nuw i8, ptr %83, i64 4, !dbg !130
  br label %153, !dbg !131

146:                                              ; preds = %137
  %147 = add nsw i32 %12, -1, !dbg !132
  %148 = zext nneg i32 %147 to i64, !dbg !133
  %149 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %27, i64 %148, !dbg !133
  %150 = add nuw nsw i32 %12, 1, !dbg !134
  %151 = zext nneg i32 %150 to i64, !dbg !135
  %152 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE4temp to ptr), i64 0, i64 %27, i64 %151, !dbg !135
  br label %153

153:                                              ; preds = %96, %107, %120, %144, %146, %129, %111, %102, %90
  %154 = phi ptr [ %91, %90 ], [ %97, %96 ], [ %33, %102 ], [ %33, %107 ], [ %112, %111 ], [ %126, %120 ], [ %33, %129 ], [ %143, %144 ], [ %143, %146 ]
  %155 = phi ptr [ %92, %90 ], [ %60, %96 ], [ %60, %102 ], [ %109, %107 ], [ %118, %111 ], [ %60, %120 ], [ %136, %129 ], [ %145, %144 ], [ %152, %146 ]
  %156 = phi ptr [ %57, %90 ], [ %98, %96 ], [ %104, %102 ], [ %57, %107 ], [ %115, %111 ], [ %127, %120 ], [ %133, %129 ], [ %57, %144 ], [ %149, %146 ]
  %157 = phi ptr [ %29, %90 ], [ %29, %96 ], [ %103, %102 ], [ %108, %107 ], [ %29, %111 ], [ %123, %120 ], [ %130, %129 ], [ %140, %144 ], [ %140, %146 ]
  %158 = load float, ptr %157, align 4, !dbg !128, !tbaa !41
  %159 = fsub contract float %158, %85, !dbg !128
  %160 = load float, ptr %156, align 4, !dbg !128, !tbaa !41
  %161 = fsub contract float %160, %85, !dbg !128
  %162 = load float, ptr %155, align 4, !dbg !128, !tbaa !41
  %163 = fsub contract float %162, %85, !dbg !128
  %164 = load float, ptr %154, align 4, !dbg !128, !tbaa !41
  %165 = fsub contract float %164, %85, !dbg !128
  %166 = fmul contract float %159, %159, !dbg !136
  %167 = fmul contract float %165, %165, !dbg !137
  %168 = fadd contract float %166, %167, !dbg !138
  %169 = fmul contract float %161, %161, !dbg !139
  %170 = fadd contract float %169, %168, !dbg !140
  %171 = fmul contract float %163, %163, !dbg !141
  %172 = fadd contract float %171, %170, !dbg !142
  %173 = fmul contract float %85, %85, !dbg !143
  %174 = fdiv contract float %172, %173, !dbg !144
  %175 = fadd contract float %159, %165, !dbg !145
  %176 = fadd contract float %161, %175, !dbg !146
  %177 = fadd contract float %163, %176, !dbg !147
  %178 = fdiv contract float %177, %85, !dbg !148
  %179 = fpext contract float %174 to double, !dbg !149
  %180 = fmul contract double %179, 5.000000e-01, !dbg !150
  %181 = fmul contract float %178, %178, !dbg !151
  %182 = fpext contract float %181 to double, !dbg !152
  %183 = fmul contract double %182, 6.250000e-02, !dbg !153
  %184 = fsub contract double %180, %183, !dbg !154
  %185 = fptrunc contract double %184 to float, !dbg !155
  %186 = fpext contract float %178 to double, !dbg !156
  %187 = fmul contract double %186, 2.500000e-01, !dbg !157
  %188 = fadd contract double %187, 1.000000e+00, !dbg !158
  %189 = fptrunc contract double %188 to float, !dbg !159
  %190 = fmul contract float %189, %189, !dbg !160
  %191 = fdiv contract float %185, %190, !dbg !161
  %192 = fsub contract float %191, %8, !dbg !162
  %193 = fadd contract float %8, 1.000000e+00, !dbg !163
  %194 = fmul contract float %8, %193, !dbg !164
  %195 = fdiv contract float %192, %194, !dbg !165
  %196 = fpext contract float %195 to double, !dbg !166
  %197 = fadd contract double %196, 1.000000e+00, !dbg !167
  %198 = fdiv contract double 1.000000e+00, %197, !dbg !168
  %199 = fptrunc contract double %198 to float, !dbg !169
  %200 = fcmp contract olt float %199, 0.000000e+00, !dbg !170
  br i1 %200, label %201, label %203, !dbg !170

201:                                              ; preds = %153
  %202 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr), i64 0, i64 %27, i64 %28, !dbg !171
  store float 0.000000e+00, ptr %202, align 4, !dbg !172, !tbaa !41
  br label %208, !dbg !173

203:                                              ; preds = %153
  %204 = fcmp contract ogt float %199, 1.000000e+00, !dbg !174
  %205 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr), i64 0, i64 %27, i64 %28, !dbg !128
  br i1 %204, label %206, label %207, !dbg !174

206:                                              ; preds = %203
  store float 1.000000e+00, ptr %205, align 4, !dbg !175, !tbaa !41
  br label %208, !dbg !176

207:                                              ; preds = %203
  store float %199, ptr %205, align 4, !dbg !177, !tbaa !41
  br label %208

208:                                              ; preds = %206, %207, %201
  tail call void @llvm.nvvm.barrier0(), !dbg !178
  %209 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_1PfS_S_S_S_S_iifE11temp_result to ptr), i64 0, i64 %27, i64 %28, !dbg !179
  %210 = load float, ptr %209, align 4, !dbg !179, !tbaa !41
  %211 = getelementptr inbounds float, ptr %5, i64 %80, !dbg !180
  store float %210, ptr %211, align 4, !dbg !181, !tbaa !41
  %212 = getelementptr inbounds float, ptr %0, i64 %80, !dbg !182
  store float %163, ptr %212, align 4, !dbg !183, !tbaa !41
  %213 = getelementptr inbounds float, ptr %1, i64 %80, !dbg !184
  store float %161, ptr %213, align 4, !dbg !185, !tbaa !41
  %214 = getelementptr inbounds float, ptr %3, i64 %80, !dbg !186
  store float %165, ptr %214, align 4, !dbg !187, !tbaa !41
  %215 = getelementptr inbounds float, ptr %2, i64 %80, !dbg !188
  store float %159, ptr %215, align 4, !dbg !189, !tbaa !41
  ret void, !dbg !190
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z11srad_cuda_2PfS_S_S_S_S_iiff(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4, ptr noundef readonly captures(none) %5, i32 noundef %6, i32 noundef %7, float noundef %8, float noundef %9) local_unnamed_addr #0 !dbg !191 {
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !192
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !194
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !196
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !198
  %15 = shl nsw i32 %6, 4, !dbg !200
  %16 = mul i32 %15, %12, !dbg !201
  %17 = shl nsw i32 %11, 4, !dbg !202
  %18 = add nsw i32 %16, %17, !dbg !203
  %19 = mul nsw i32 %6, %14, !dbg !204
  %20 = add nsw i32 %18, %19, !dbg !205
  %21 = add nsw i32 %20, %13, !dbg !206
  %22 = add i32 %15, %13, !dbg !207
  %23 = add i32 %22, %18, !dbg !208
  %24 = sext i32 %21 to i64, !dbg !209
  %25 = getelementptr inbounds float, ptr %4, i64 %24, !dbg !209
  %26 = load float, ptr %25, align 4, !dbg !209, !tbaa !41
  %27 = zext nneg i32 %14 to i64, !dbg !210
  %28 = zext nneg i32 %13 to i64, !dbg !210
  %29 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE4temp to ptr), i64 0, i64 %27, i64 %28, !dbg !210
  store float %26, ptr %29, align 4, !dbg !211, !tbaa !41
  tail call void @llvm.nvvm.barrier0(), !dbg !212
  %30 = sext i32 %23 to i64, !dbg !213
  %31 = getelementptr inbounds float, ptr %5, i64 %30, !dbg !213
  %32 = load float, ptr %31, align 4, !dbg !213, !tbaa !41
  %33 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE7south_c to ptr), i64 0, i64 %27, i64 %28, !dbg !214
  store float %32, ptr %33, align 4, !dbg !215, !tbaa !41
  %34 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.y(), !dbg !216
  %35 = add nsw i32 %34, -1, !dbg !218
  %36 = icmp eq i32 %12, %35, !dbg !219
  br i1 %36, label %37, label %45, !dbg !219

37:                                               ; preds = %10
  %38 = mul nsw i32 %6, 15
  %39 = add nuw i32 %17, %13
  %40 = add i32 %39, %38
  %41 = add i32 %40, %16
  %42 = zext i32 %41 to i64
  %43 = getelementptr inbounds nuw float, ptr %5, i64 %42
  %44 = load float, ptr %43, align 4, !dbg !220, !tbaa !41
  store float %44, ptr %33, align 4, !dbg !221, !tbaa !41
  br label %45, !dbg !222

45:                                               ; preds = %37, %10
  tail call void @llvm.nvvm.barrier0(), !dbg !223
  %46 = sext i32 %20 to i64, !dbg !224
  %47 = getelementptr float, ptr %5, i64 %46, !dbg !224
  %48 = getelementptr i8, ptr %47, i64 64, !dbg !224
  %49 = load float, ptr %48, align 4, !dbg !224, !tbaa !41
  %50 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE6east_c to ptr), i64 0, i64 %27, i64 %28, !dbg !225
  store float %49, ptr %50, align 4, !dbg !226, !tbaa !41
  %51 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !227
  %52 = add nsw i32 %51, -1, !dbg !229
  %53 = icmp eq i32 %11, %52, !dbg !230
  br i1 %53, label %54, label %62, !dbg !230

54:                                               ; preds = %45
  %55 = shl i32 %51, 4
  %56 = add i32 %55, -1
  %57 = add i32 %56, %19
  %58 = add i32 %57, %16
  %59 = zext i32 %58 to i64
  %60 = getelementptr inbounds nuw float, ptr %5, i64 %59
  %61 = load float, ptr %60, align 4, !dbg !231, !tbaa !41
  store float %61, ptr %50, align 4, !dbg !232, !tbaa !41
  br label %62, !dbg !233

62:                                               ; preds = %54, %45
  tail call void @llvm.nvvm.barrier0(), !dbg !234
  %63 = getelementptr inbounds float, ptr %5, i64 %24, !dbg !235
  %64 = load float, ptr %63, align 4, !dbg !235, !tbaa !41
  %65 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %27, i64 %28, !dbg !236
  store float %64, ptr %65, align 4, !dbg !237, !tbaa !41
  tail call void @llvm.nvvm.barrier0(), !dbg !238
  %66 = load float, ptr %65, align 4, !dbg !239, !tbaa !41
  %67 = icmp eq i32 %14, 15, !dbg !240
  %68 = icmp eq i32 %13, 15
  %69 = and i1 %67, %68, !dbg !241
  br i1 %69, label %87, label %70, !dbg !241

70:                                               ; preds = %62
  br i1 %68, label %71, label %75, !dbg !242

71:                                               ; preds = %70
  %72 = add nuw nsw i32 %14, 1, !dbg !243
  %73 = zext nneg i32 %72 to i64, !dbg !244
  %74 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %73, i64 %28, !dbg !244
  br label %87, !dbg !245

75:                                               ; preds = %70
  br i1 %67, label %76, label %80, !dbg !246

76:                                               ; preds = %75
  %77 = add nuw nsw i32 %13, 1, !dbg !247
  %78 = zext nneg i32 %77 to i64, !dbg !248
  %79 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %27, i64 %78, !dbg !248
  br label %87, !dbg !249

80:                                               ; preds = %75
  %81 = add nuw nsw i32 %14, 1, !dbg !250
  %82 = zext nneg i32 %81 to i64, !dbg !251
  %83 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %82, i64 %28, !dbg !251
  %84 = add nuw nsw i32 %13, 1, !dbg !252
  %85 = zext nneg i32 %84 to i64, !dbg !253
  %86 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE11c_cuda_temp to ptr), i64 0, i64 %27, i64 %85, !dbg !253
  br label %87

87:                                               ; preds = %62, %71, %80, %76
  %88 = phi ptr [ %74, %71 ], [ %33, %76 ], [ %83, %80 ], [ %33, %62 ]
  %89 = phi ptr [ %50, %71 ], [ %79, %76 ], [ %86, %80 ], [ %50, %62 ]
  %90 = load float, ptr %89, align 4, !dbg !254, !tbaa !41
  %91 = load float, ptr %88, align 4, !dbg !254, !tbaa !41
  %92 = getelementptr inbounds float, ptr %2, i64 %24, !dbg !255
  %93 = load float, ptr %92, align 4, !dbg !255, !tbaa !41
  %94 = fmul contract float %66, %93, !dbg !256
  %95 = getelementptr inbounds float, ptr %3, i64 %24, !dbg !257
  %96 = load float, ptr %95, align 4, !dbg !257, !tbaa !41
  %97 = fmul contract float %91, %96, !dbg !258
  %98 = fadd contract float %94, %97, !dbg !259
  %99 = getelementptr inbounds float, ptr %1, i64 %24, !dbg !260
  %100 = load float, ptr %99, align 4, !dbg !260, !tbaa !41
  %101 = fmul contract float %66, %100, !dbg !261
  %102 = fadd contract float %98, %101, !dbg !262
  %103 = getelementptr inbounds float, ptr %0, i64 %24, !dbg !263
  %104 = load float, ptr %103, align 4, !dbg !263, !tbaa !41
  %105 = fmul contract float %90, %104, !dbg !264
  %106 = fadd contract float %102, %105, !dbg !265
  %107 = load float, ptr %29, align 4, !dbg !266, !tbaa !41
  %108 = fpext contract float %107 to double, !dbg !266
  %109 = fpext contract float %8 to double, !dbg !267
  %110 = fmul contract double %109, 2.500000e-01, !dbg !268
  %111 = fpext contract float %106 to double, !dbg !269
  %112 = fmul contract double %110, %111, !dbg !270
  %113 = fadd contract double %112, %108, !dbg !271
  %114 = fptrunc contract double %113 to float, !dbg !266
  %115 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ11srad_cuda_2PfS_S_S_S_S_iiffE13c_cuda_result to ptr), i64 0, i64 %27, i64 %28, !dbg !272
  store float %114, ptr %115, align 4, !dbg !273, !tbaa !41
  tail call void @llvm.nvvm.barrier0(), !dbg !274
  %116 = load float, ptr %115, align 4, !dbg !275, !tbaa !41
  store float %116, ptr %25, align 4, !dbg !276, !tbaa !41
  ret void, !dbg !277
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 65536) i32 @llvm.nvvm.read.ptx.sreg.nctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #2

attributes #0 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent nocallback nounwind }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9}
!llvm.ident = !{!10, !11}
!nvvmir.version = !{!12}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "srad.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v2")
!8 = !{ptr @_Z11srad_cuda_1PfS_S_S_S_S_iif}
!9 = !{ptr @_Z11srad_cuda_2PfS_S_S_S_S_iiff}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "srad_cuda_1", scope: !14, file: !14, line: 5, type: !15, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DIFile(filename: "./srad_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/srad/srad_v2")
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 66, type: !15, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!20 = distinct !DILocation(line: 19, column: 12, scope: !13)
!21 = !DILocation(line: 67, column: 3, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 67, type: !15, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!23 = distinct !DILocation(line: 20, column: 12, scope: !13)
!24 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 23, column: 12, scope: !13)
!27 = !DILocation(line: 54, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 54, type: !15, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 24, column: 12, scope: !13)
!30 = !DILocation(line: 27, column: 22, scope: !13)
!31 = !DILocation(line: 27, column: 35, scope: !13)
!32 = !DILocation(line: 27, column: 53, scope: !13)
!33 = !DILocation(line: 27, column: 40, scope: !13)
!34 = !DILocation(line: 27, column: 65, scope: !13)
!35 = !DILocation(line: 27, column: 58, scope: !13)
!36 = !DILocation(line: 27, column: 70, scope: !13)
!37 = !DILocation(line: 28, column: 58, scope: !13)
!38 = !DILocation(line: 28, column: 63, scope: !13)
!39 = !DILocation(line: 29, column: 78, scope: !13)
!40 = !DILocation(line: 45, column: 19, scope: !13)
!41 = !{!42, !42, i64 0}
!42 = !{!"float", !43, i64 0}
!43 = !{!"omnipotent char", !44, i64 0}
!44 = !{!"Simple C++ TBAA"}
!45 = !DILocation(line: 45, column: 3, scope: !13)
!46 = !DILocation(line: 45, column: 17, scope: !13)
!47 = !DILocation(line: 46, column: 19, scope: !13)
!48 = !DILocation(line: 46, column: 3, scope: !13)
!49 = !DILocation(line: 46, column: 17, scope: !13)
!50 = !DILocation(line: 47, column: 11, scope: !13)
!51 = !DILocation(line: 48, column: 42, scope: !13)
!52 = !DILocation(line: 48, column: 19, scope: !13)
!53 = !DILocation(line: 48, column: 17, scope: !13)
!54 = !DILocation(line: 49, column: 3, scope: !13)
!55 = !DILocation(line: 93, column: 3, scope: !56, inlinedAt: !57)
!56 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 93, type: !15, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!57 = distinct !DILocation(line: 50, column: 19, scope: !13)
!58 = !DILocation(line: 50, column: 29, scope: !13)
!59 = !DILocation(line: 50, column: 16, scope: !13)
!60 = !DILocation(line: 51, column: 19, scope: !13)
!61 = !DILocation(line: 51, column: 17, scope: !13)
!62 = !DILocation(line: 52, column: 3, scope: !13)
!63 = !DILocation(line: 53, column: 4, scope: !13)
!64 = !DILocation(line: 55, column: 18, scope: !13)
!65 = !DILocation(line: 55, column: 3, scope: !13)
!66 = !DILocation(line: 55, column: 16, scope: !13)
!67 = !DILocation(line: 56, column: 18, scope: !13)
!68 = !DILocation(line: 56, column: 3, scope: !13)
!69 = !DILocation(line: 56, column: 16, scope: !13)
!70 = !DILocation(line: 58, column: 11, scope: !13)
!71 = !DILocation(line: 59, column: 48, scope: !13)
!72 = !DILocation(line: 59, column: 18, scope: !13)
!73 = !DILocation(line: 59, column: 16, scope: !13)
!74 = !DILocation(line: 60, column: 3, scope: !13)
!75 = !DILocation(line: 92, column: 3, scope: !76, inlinedAt: !77)
!76 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 92, type: !15, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!77 = distinct !DILocation(line: 61, column: 19, scope: !13)
!78 = !DILocation(line: 61, column: 29, scope: !13)
!79 = !DILocation(line: 61, column: 16, scope: !13)
!80 = !DILocation(line: 62, column: 18, scope: !13)
!81 = !DILocation(line: 62, column: 16, scope: !13)
!82 = !DILocation(line: 63, column: 3, scope: !13)
!83 = !DILocation(line: 65, column: 3, scope: !13)
!84 = !DILocation(line: 69, column: 23, scope: !13)
!85 = !DILocation(line: 69, column: 3, scope: !13)
!86 = !DILocation(line: 69, column: 21, scope: !13)
!87 = !DILocation(line: 71, column: 3, scope: !13)
!88 = !DILocation(line: 73, column: 9, scope: !13)
!89 = !DILocation(line: 75, column: 12, scope: !13)
!90 = !DILocation(line: 75, column: 17, scope: !13)
!91 = !DILocation(line: 77, column: 10, scope: !13)
!92 = !DILocation(line: 79, column: 10, scope: !13)
!93 = !DILocation(line: 80, column: 4, scope: !13)
!94 = !DILocation(line: 81, column: 22, scope: !13)
!95 = !DILocation(line: 83, column: 10, scope: !13)
!96 = !DILocation(line: 84, column: 10, scope: !13)
!97 = !DILocation(line: 86, column: 4, scope: !13)
!98 = !DILocation(line: 87, column: 17, scope: !13)
!99 = !DILocation(line: 87, column: 34, scope: !13)
!100 = !DILocation(line: 88, column: 7, scope: !13)
!101 = !DILocation(line: 90, column: 10, scope: !13)
!102 = !DILocation(line: 92, column: 4, scope: !13)
!103 = !DILocation(line: 93, column: 34, scope: !13)
!104 = !DILocation(line: 94, column: 7, scope: !13)
!105 = !DILocation(line: 97, column: 10, scope: !13)
!106 = !DILocation(line: 98, column: 4, scope: !13)
!107 = !DILocation(line: 100, column: 17, scope: !13)
!108 = !DILocation(line: 102, column: 10, scope: !13)
!109 = !DILocation(line: 103, column: 21, scope: !13)
!110 = !DILocation(line: 103, column: 10, scope: !13)
!111 = !DILocation(line: 104, column: 21, scope: !13)
!112 = !DILocation(line: 104, column: 10, scope: !13)
!113 = !DILocation(line: 105, column: 4, scope: !13)
!114 = !DILocation(line: 106, column: 17, scope: !13)
!115 = !DILocation(line: 107, column: 14, scope: !13)
!116 = !DILocation(line: 107, column: 7, scope: !13)
!117 = !DILocation(line: 108, column: 17, scope: !13)
!118 = !DILocation(line: 108, column: 10, scope: !13)
!119 = !DILocation(line: 109, column: 10, scope: !13)
!120 = !DILocation(line: 111, column: 4, scope: !13)
!121 = !DILocation(line: 112, column: 17, scope: !13)
!122 = !DILocation(line: 113, column: 7, scope: !13)
!123 = !DILocation(line: 115, column: 21, scope: !13)
!124 = !DILocation(line: 115, column: 10, scope: !13)
!125 = !DILocation(line: 116, column: 21, scope: !13)
!126 = !DILocation(line: 116, column: 10, scope: !13)
!127 = !DILocation(line: 117, column: 4, scope: !13)
!128 = !DILocation(line: 0, scope: !13)
!129 = !DILocation(line: 118, column: 17, scope: !13)
!130 = !DILocation(line: 122, column: 10, scope: !13)
!131 = !DILocation(line: 123, column: 4, scope: !13)
!132 = !DILocation(line: 127, column: 21, scope: !13)
!133 = !DILocation(line: 127, column: 10, scope: !13)
!134 = !DILocation(line: 128, column: 21, scope: !13)
!135 = !DILocation(line: 128, column: 10, scope: !13)
!136 = !DILocation(line: 132, column: 14, scope: !13)
!137 = !DILocation(line: 132, column: 22, scope: !13)
!138 = !DILocation(line: 132, column: 18, scope: !13)
!139 = !DILocation(line: 132, column: 30, scope: !13)
!140 = !DILocation(line: 132, column: 26, scope: !13)
!141 = !DILocation(line: 132, column: 38, scope: !13)
!142 = !DILocation(line: 132, column: 34, scope: !13)
!143 = !DILocation(line: 132, column: 50, scope: !13)
!144 = !DILocation(line: 132, column: 44, scope: !13)
!145 = !DILocation(line: 134, column: 13, scope: !13)
!146 = !DILocation(line: 134, column: 17, scope: !13)
!147 = !DILocation(line: 134, column: 21, scope: !13)
!148 = !DILocation(line: 134, column: 27, scope: !13)
!149 = !DILocation(line: 136, column: 14, scope: !13)
!150 = !DILocation(line: 136, column: 13, scope: !13)
!151 = !DILocation(line: 136, column: 34, scope: !13)
!152 = !DILocation(line: 136, column: 32, scope: !13)
!153 = !DILocation(line: 136, column: 31, scope: !13)
!154 = !DILocation(line: 136, column: 18, scope: !13)
!155 = !DILocation(line: 136, column: 9, scope: !13)
!156 = !DILocation(line: 137, column: 18, scope: !13)
!157 = !DILocation(line: 137, column: 17, scope: !13)
!158 = !DILocation(line: 137, column: 11, scope: !13)
!159 = !DILocation(line: 137, column: 9, scope: !13)
!160 = !DILocation(line: 138, column: 17, scope: !13)
!161 = !DILocation(line: 138, column: 12, scope: !13)
!162 = !DILocation(line: 141, column: 13, scope: !13)
!163 = !DILocation(line: 141, column: 34, scope: !13)
!164 = !DILocation(line: 141, column: 30, scope: !13)
!165 = !DILocation(line: 141, column: 21, scope: !13)
!166 = !DILocation(line: 142, column: 17, scope: !13)
!167 = !DILocation(line: 142, column: 16, scope: !13)
!168 = !DILocation(line: 142, column: 10, scope: !13)
!169 = !DILocation(line: 142, column: 6, scope: !13)
!170 = !DILocation(line: 145, column: 8, scope: !13)
!171 = !DILocation(line: 145, column: 13, scope: !13)
!172 = !DILocation(line: 145, column: 33, scope: !13)
!173 = !DILocation(line: 145, column: 37, scope: !13)
!174 = !DILocation(line: 146, column: 13, scope: !13)
!175 = !DILocation(line: 146, column: 39, scope: !13)
!176 = !DILocation(line: 146, column: 43, scope: !13)
!177 = !DILocation(line: 147, column: 28, scope: !13)
!178 = !DILocation(line: 149, column: 5, scope: !13)
!179 = !DILocation(line: 151, column: 21, scope: !13)
!180 = !DILocation(line: 151, column: 5, scope: !13)
!181 = !DILocation(line: 151, column: 19, scope: !13)
!182 = !DILocation(line: 152, column: 2, scope: !13)
!183 = !DILocation(line: 152, column: 13, scope: !13)
!184 = !DILocation(line: 153, column: 2, scope: !13)
!185 = !DILocation(line: 153, column: 13, scope: !13)
!186 = !DILocation(line: 154, column: 2, scope: !13)
!187 = !DILocation(line: 154, column: 13, scope: !13)
!188 = !DILocation(line: 155, column: 2, scope: !13)
!189 = !DILocation(line: 155, column: 13, scope: !13)
!190 = !DILocation(line: 157, column: 1, scope: !13)
!191 = distinct !DISubprogram(name: "srad_cuda_2", scope: !14, file: !14, line: 160, type: !15, scopeLine: 172, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!192 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !193)
!193 = distinct !DILocation(line: 174, column: 11, scope: !191)
!194 = !DILocation(line: 67, column: 3, scope: !22, inlinedAt: !195)
!195 = distinct !DILocation(line: 175, column: 14, scope: !191)
!196 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !197)
!197 = distinct !DILocation(line: 178, column: 14, scope: !191)
!198 = !DILocation(line: 54, column: 3, scope: !28, inlinedAt: !199)
!199 = distinct !DILocation(line: 179, column: 14, scope: !191)
!200 = !DILocation(line: 182, column: 24, scope: !191)
!201 = !DILocation(line: 182, column: 37, scope: !191)
!202 = !DILocation(line: 182, column: 55, scope: !191)
!203 = !DILocation(line: 182, column: 42, scope: !191)
!204 = !DILocation(line: 182, column: 67, scope: !191)
!205 = !DILocation(line: 182, column: 60, scope: !191)
!206 = !DILocation(line: 182, column: 72, scope: !191)
!207 = !DILocation(line: 183, column: 57, scope: !191)
!208 = !DILocation(line: 183, column: 77, scope: !191)
!209 = !DILocation(line: 196, column: 22, scope: !191)
!210 = !DILocation(line: 196, column: 2, scope: !191)
!211 = !DILocation(line: 196, column: 20, scope: !191)
!212 = !DILocation(line: 198, column: 5, scope: !191)
!213 = !DILocation(line: 200, column: 20, scope: !191)
!214 = !DILocation(line: 200, column: 2, scope: !191)
!215 = !DILocation(line: 200, column: 18, scope: !191)
!216 = !DILocation(line: 93, column: 3, scope: !56, inlinedAt: !217)
!217 = distinct !DILocation(line: 202, column: 13, scope: !191)
!218 = !DILocation(line: 202, column: 23, scope: !191)
!219 = !DILocation(line: 202, column: 10, scope: !191)
!220 = !DILocation(line: 203, column: 20, scope: !191)
!221 = !DILocation(line: 203, column: 18, scope: !191)
!222 = !DILocation(line: 204, column: 2, scope: !191)
!223 = !DILocation(line: 205, column: 2, scope: !191)
!224 = !DILocation(line: 208, column: 19, scope: !191)
!225 = !DILocation(line: 208, column: 2, scope: !191)
!226 = !DILocation(line: 208, column: 17, scope: !191)
!227 = !DILocation(line: 92, column: 3, scope: !76, inlinedAt: !228)
!228 = distinct !DILocation(line: 210, column: 13, scope: !191)
!229 = !DILocation(line: 210, column: 23, scope: !191)
!230 = !DILocation(line: 210, column: 10, scope: !191)
!231 = !DILocation(line: 211, column: 19, scope: !191)
!232 = !DILocation(line: 211, column: 17, scope: !191)
!233 = !DILocation(line: 212, column: 2, scope: !191)
!234 = !DILocation(line: 214, column: 5, scope: !191)
!235 = !DILocation(line: 216, column: 32, scope: !191)
!236 = !DILocation(line: 216, column: 5, scope: !191)
!237 = !DILocation(line: 216, column: 30, scope: !191)
!238 = !DILocation(line: 218, column: 5, scope: !191)
!239 = !DILocation(line: 220, column: 7, scope: !191)
!240 = !DILocation(line: 222, column: 12, scope: !191)
!241 = !DILocation(line: 222, column: 29, scope: !191)
!242 = !DILocation(line: 228, column: 17, scope: !191)
!243 = !DILocation(line: 230, column: 25, scope: !191)
!244 = !DILocation(line: 230, column: 11, scope: !191)
!245 = !DILocation(line: 233, column: 4, scope: !191)
!246 = !DILocation(line: 234, column: 17, scope: !191)
!247 = !DILocation(line: 238, column: 29, scope: !191)
!248 = !DILocation(line: 238, column: 11, scope: !191)
!249 = !DILocation(line: 239, column: 4, scope: !191)
!250 = !DILocation(line: 242, column: 25, scope: !191)
!251 = !DILocation(line: 242, column: 11, scope: !191)
!252 = !DILocation(line: 244, column: 29, scope: !191)
!253 = !DILocation(line: 244, column: 11, scope: !191)
!254 = !DILocation(line: 0, scope: !191)
!255 = !DILocation(line: 248, column: 17, scope: !191)
!256 = !DILocation(line: 248, column: 15, scope: !191)
!257 = !DILocation(line: 248, column: 35, scope: !191)
!258 = !DILocation(line: 248, column: 33, scope: !191)
!259 = !DILocation(line: 248, column: 28, scope: !191)
!260 = !DILocation(line: 248, column: 53, scope: !191)
!261 = !DILocation(line: 248, column: 51, scope: !191)
!262 = !DILocation(line: 248, column: 46, scope: !191)
!263 = !DILocation(line: 248, column: 71, scope: !191)
!264 = !DILocation(line: 248, column: 69, scope: !191)
!265 = !DILocation(line: 248, column: 64, scope: !191)
!266 = !DILocation(line: 251, column: 28, scope: !191)
!267 = !DILocation(line: 251, column: 50, scope: !191)
!268 = !DILocation(line: 251, column: 48, scope: !191)
!269 = !DILocation(line: 251, column: 59, scope: !191)
!270 = !DILocation(line: 251, column: 57, scope: !191)
!271 = !DILocation(line: 251, column: 41, scope: !191)
!272 = !DILocation(line: 251, column: 4, scope: !191)
!273 = !DILocation(line: 251, column: 26, scope: !191)
!274 = !DILocation(line: 253, column: 4, scope: !191)
!275 = !DILocation(line: 255, column: 20, scope: !191)
!276 = !DILocation(line: 255, column: 18, scope: !191)
!277 = !DILocation(line: 257, column: 1, scope: !191)
