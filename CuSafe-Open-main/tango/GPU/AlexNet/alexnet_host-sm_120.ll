; ModuleID = 'alexnet_host.cu'
source_filename = "alexnet_host.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@kernelTemplate = dso_local local_unnamed_addr addrspace(4) externally_initialized constant [25 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4, i32 29, i32 30, i32 31, i32 32, i32 33, i32 58, i32 59, i32 60, i32 61, i32 62, i32 87, i32 88, i32 89, i32 90, i32 91, i32 116, i32 117, i32 118, i32 119, i32 120], align 4
@kernelTemplate2 = dso_local local_unnamed_addr addrspace(4) externally_initialized constant [25 x i32] [i32 0, i32 1, i32 2, i32 3, i32 4, i32 13, i32 14, i32 15, i32 16, i32 17, i32 26, i32 27, i32 28, i32 29, i32 30, i32 39, i32 40, i32 41, i32 42, i32 43, i32 52, i32 53, i32 54, i32 55, i32 56], align 4

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17executeFirstLayerPfS_S_S_ii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !20 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !24
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !28
  %9 = add i32 %4, %8, !dbg !31
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !32
  %11 = add i32 %5, %10, !dbg !35
  %12 = mul nsw i32 %9, 2724, !dbg !36
  %13 = mul nsw i32 %11, 12, !dbg !37
  %14 = add i32 %13, %12
  %15 = mul nuw nsw i32 %7, 363
  %16 = add i32 %13, %12
  %17 = or disjoint i32 %16, 1
  %18 = add nuw i32 %15, 121, !dbg !38
  %19 = add i32 %13, %12
  %20 = or disjoint i32 %19, 2
  %21 = add nuw i32 %15, 242, !dbg !38
  br label %22, !dbg !39

22:                                               ; preds = %6, %43
  %23 = phi i32 [ 0, %6 ], [ %44, %43 ]
  %24 = phi float [ 0.000000e+00, %6 ], [ %80, %43 ]
  %25 = mul nuw nsw i32 %23, 681
  %26 = mul nuw nsw i32 %23, 11
  %27 = add nuw nsw i32 %26, %15
  %28 = add nuw i32 %26, %18
  %29 = add nuw i32 %26, %21
  br label %46, !dbg !40

30:                                               ; preds = %43
  %31 = zext nneg i32 %7 to i64, !dbg !41
  %32 = getelementptr inbounds nuw float, ptr %0, i64 %31, !dbg !41
  %33 = load float, ptr %32, align 4, !dbg !41, !tbaa !42
  %34 = fadd contract float %80, %33, !dbg !46
  %35 = fcmp contract olt float %34, 0.000000e+00, !dbg !47
  %36 = select i1 %35, float 0.000000e+00, float %34, !dbg !47
  %37 = mul nuw nsw i32 %7, 3025, !dbg !48
  %38 = mul nsw i32 %9, 55, !dbg !49
  %39 = add nsw i32 %38, %37, !dbg !50
  %40 = add nsw i32 %39, %11, !dbg !51
  %41 = sext i32 %40 to i64, !dbg !52
  %42 = getelementptr inbounds float, ptr %3, i64 %41, !dbg !52
  store float %36, ptr %42, align 4, !dbg !53, !tbaa !42
  ret void, !dbg !54

43:                                               ; preds = %46
  %44 = add nuw nsw i32 %23, 1, !dbg !55
  %45 = icmp eq i32 %44, 11, !dbg !56
  br i1 %45, label %30, label %22, !dbg !39, !llvm.loop !57

46:                                               ; preds = %22, %46
  %47 = phi i32 [ 0, %22 ], [ %81, %46 ]
  %48 = phi float [ %24, %22 ], [ %80, %46 ]
  %49 = mul nuw nsw i32 %47, 3, !dbg !61
  %50 = add nuw nsw i32 %49, %25, !dbg !62
  %51 = add i32 %14, %50, !dbg !63
  %52 = sext i32 %51 to i64, !dbg !64
  %53 = getelementptr inbounds float, ptr %1, i64 %52, !dbg !64
  %54 = load float, ptr %53, align 4, !dbg !64, !tbaa !42
  %55 = add nuw nsw i32 %27, %47, !dbg !65
  %56 = zext nneg i32 %55 to i64, !dbg !66
  %57 = getelementptr inbounds nuw float, ptr %2, i64 %56, !dbg !66
  %58 = load float, ptr %57, align 4, !dbg !66, !tbaa !42
  %59 = fmul contract float %54, %58, !dbg !67
  %60 = add i32 %17, %50, !dbg !68
  %61 = sext i32 %60 to i64, !dbg !69
  %62 = getelementptr inbounds float, ptr %1, i64 %61, !dbg !69
  %63 = load float, ptr %62, align 4, !dbg !69, !tbaa !42
  %64 = add nuw nsw i32 %28, %47, !dbg !70
  %65 = zext nneg i32 %64 to i64, !dbg !71
  %66 = getelementptr inbounds nuw float, ptr %2, i64 %65, !dbg !71
  %67 = load float, ptr %66, align 4, !dbg !71, !tbaa !42
  %68 = fmul contract float %63, %67, !dbg !72
  %69 = fadd contract float %59, %68, !dbg !73
  %70 = add i32 %20, %50, !dbg !74
  %71 = sext i32 %70 to i64, !dbg !75
  %72 = getelementptr inbounds float, ptr %1, i64 %71, !dbg !75
  %73 = load float, ptr %72, align 4, !dbg !75, !tbaa !42
  %74 = add nuw nsw i32 %29, %47, !dbg !76
  %75 = zext nneg i32 %74 to i64, !dbg !77
  %76 = getelementptr inbounds nuw float, ptr %2, i64 %75, !dbg !77
  %77 = load float, ptr %76, align 4, !dbg !77, !tbaa !42
  %78 = fmul contract float %73, %77, !dbg !78
  %79 = fadd contract float %69, %78, !dbg !79
  %80 = fadd contract float %48, %79, !dbg !80
  %81 = add nuw nsw i32 %47, 1, !dbg !81
  %82 = icmp eq i32 %81, 11, !dbg !82
  br i1 %82, label %43, label %46, !dbg !40, !llvm.loop !83
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executepoolingCudaPfS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #0 !dbg !85 {
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !86
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !88
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !90
  %13 = mul nsw i32 %6, %12, !dbg !92
  %14 = icmp sgt i32 %5, 0, !dbg !93
  br i1 %14, label %15, label %25, !dbg !94

15:                                               ; preds = %9
  %16 = mul i32 %6, %11, !dbg !95
  %17 = mul nsw i32 %7, %10
  %18 = add i32 %16, %17, !dbg !94
  br label %19, !dbg !94

19:                                               ; preds = %15, %33
  %20 = phi i32 [ 0, %15 ], [ %34, %33 ]
  %21 = phi float [ 0.000000e+00, %15 ], [ %44, %33 ]
  %22 = add i32 %20, %18
  %23 = mul i32 %22, %8
  %24 = add i32 %23, %13
  br label %36, !dbg !96

25:                                               ; preds = %33, %9
  %26 = phi float [ 0.000000e+00, %9 ], [ %44, %33 ], !dbg !97
  %27 = mul nsw i32 %3, %10, !dbg !98
  %28 = add i32 %27, %11, !dbg !99
  %29 = mul i32 %28, %4, !dbg !99
  %30 = add nsw i32 %29, %12, !dbg !100
  %31 = sext i32 %30 to i64, !dbg !101
  %32 = getelementptr inbounds float, ptr %1, i64 %31, !dbg !101
  store float %26, ptr %32, align 4, !dbg !102, !tbaa !42
  ret void, !dbg !103

33:                                               ; preds = %36
  %34 = add nuw nsw i32 %20, 1, !dbg !104
  %35 = icmp eq i32 %34, %5, !dbg !93
  br i1 %35, label %25, label %19, !dbg !94, !llvm.loop !105

36:                                               ; preds = %19, %36
  %37 = phi i32 [ 0, %19 ], [ %45, %36 ]
  %38 = phi float [ %21, %19 ], [ %44, %36 ]
  %39 = add i32 %24, %37, !dbg !107
  %40 = sext i32 %39 to i64, !dbg !108
  %41 = getelementptr inbounds float, ptr %0, i64 %40, !dbg !108
  %42 = load float, ptr %41, align 4, !dbg !108, !tbaa !42
  %43 = fcmp contract olt float %38, %42, !dbg !109
  %44 = select i1 %43, float %42, float %38, !dbg !109
  %45 = add nuw nsw i32 %37, 1, !dbg !110
  %46 = icmp eq i32 %45, %5, !dbg !111
  br i1 %46, label %33, label %36, !dbg !96, !llvm.loop !112
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z24execute3DconvolutionCudaPfS_S_S_iiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #0 !dbg !114 {
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !115
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !117
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !119
  %16 = icmp slt i32 %14, %9, !dbg !121
  %17 = sub i32 %14, %9, !dbg !121
  %18 = select i1 %16, i32 %17, i32 0, !dbg !121
  %19 = add i32 %18, %8, !dbg !121
  %20 = icmp slt i32 %15, %9, !dbg !122
  %21 = sub i32 %15, %9, !dbg !122
  %22 = select i1 %20, i32 %21, i32 0, !dbg !122
  %23 = add i32 %22, %8, !dbg !122
  %24 = sub nsw i32 %6, %9, !dbg !123
  %25 = icmp slt i32 %15, %24, !dbg !124
  %26 = sub i32 %6, %15, !dbg !124
  %27 = add i32 %26, %9, !dbg !124
  %28 = select i1 %25, i32 %23, i32 %27, !dbg !124
  %29 = sub nsw i32 %5, %9, !dbg !125
  %30 = icmp slt i32 %14, %29, !dbg !126
  %31 = sub i32 %5, %14, !dbg !126
  %32 = add i32 %31, %9, !dbg !126
  %33 = select i1 %30, i32 %19, i32 %32, !dbg !126
  %34 = icmp sgt i32 %10, 0, !dbg !127
  br i1 %34, label %35, label %48, !dbg !128

35:                                               ; preds = %12
  %36 = icmp sgt i32 %33, 0
  %37 = icmp sgt i32 %28, 0
  %38 = sub i32 %14, %9
  %39 = sub i32 %15, %9
  %40 = mul i32 %10, %13
  br label %41, !dbg !128

41:                                               ; preds = %35, %73
  %42 = phi float [ 0.000000e+00, %35 ], [ %74, %73 ]
  %43 = phi i32 [ 0, %35 ], [ %75, %73 ]
  br i1 %36, label %44, label %73, !dbg !129

44:                                               ; preds = %41
  %45 = mul nsw i32 %43, %5
  %46 = add i32 %43, %40
  %47 = mul i32 %46, %8
  br label %62, !dbg !129

48:                                               ; preds = %73, %12
  %49 = phi float [ 0.000000e+00, %12 ], [ %74, %73 ], !dbg !130
  %50 = zext nneg i32 %13 to i64, !dbg !131
  %51 = getelementptr inbounds nuw float, ptr %0, i64 %50, !dbg !131
  %52 = load float, ptr %51, align 4, !dbg !131, !tbaa !42
  %53 = fadd contract float %49, %52, !dbg !132
  %54 = fcmp contract olt float %53, 0.000000e+00, !dbg !133
  %55 = select i1 %54, float 0.000000e+00, float %53, !dbg !133
  %56 = mul nsw i32 %5, %13, !dbg !134
  %57 = add i32 %56, %14, !dbg !135
  %58 = mul i32 %57, %6, !dbg !135
  %59 = add nsw i32 %58, %15, !dbg !136
  %60 = sext i32 %59 to i64, !dbg !137
  %61 = getelementptr inbounds float, ptr %3, i64 %60, !dbg !137
  store float %55, ptr %61, align 4, !dbg !138, !tbaa !42
  ret void, !dbg !139

62:                                               ; preds = %44, %77
  %63 = phi float [ %42, %44 ], [ %78, %77 ]
  %64 = phi i32 [ 0, %44 ], [ %79, %77 ]
  br i1 %37, label %65, label %77, !dbg !140

65:                                               ; preds = %62
  %66 = add i32 %38, %64
  %67 = icmp sgt i32 %66, -1
  %68 = icmp slt i32 %66, %5
  %69 = add i32 %66, %45
  %70 = mul i32 %69, %6
  %71 = add i32 %47, %64
  %72 = mul i32 %71, %8
  br label %81, !dbg !140

73:                                               ; preds = %77, %41
  %74 = phi float [ %42, %41 ], [ %78, %77 ], !dbg !130
  %75 = add nuw nsw i32 %43, 1, !dbg !141
  %76 = icmp eq i32 %75, %10, !dbg !127
  br i1 %76, label %48, label %41, !dbg !128, !llvm.loop !142

77:                                               ; preds = %101, %62
  %78 = phi float [ %63, %62 ], [ %102, %101 ], !dbg !144
  %79 = add nuw nsw i32 %64, 1, !dbg !145
  %80 = icmp eq i32 %79, %33, !dbg !146
  br i1 %80, label %73, label %62, !dbg !129, !llvm.loop !147

81:                                               ; preds = %65, %101
  %82 = phi float [ %63, %65 ], [ %102, %101 ]
  %83 = phi i32 [ 0, %65 ], [ %103, %101 ]
  %84 = add i32 %39, %83, !dbg !149
  br i1 %67, label %85, label %101, !dbg !150

85:                                               ; preds = %81
  %86 = icmp sgt i32 %84, -1
  %87 = icmp slt i32 %84, %6
  %88 = and i1 %86, %87, !dbg !151
  %89 = and i1 %68, %88, !dbg !151
  br i1 %89, label %90, label %101, !dbg !151

90:                                               ; preds = %85
  %91 = add nsw i32 %84, %70, !dbg !152
  %92 = add i32 %83, %72, !dbg !153
  %93 = sext i32 %91 to i64, !dbg !154
  %94 = getelementptr inbounds float, ptr %1, i64 %93, !dbg !154
  %95 = load float, ptr %94, align 4, !dbg !154, !tbaa !42
  %96 = sext i32 %92 to i64, !dbg !155
  %97 = getelementptr inbounds float, ptr %2, i64 %96, !dbg !155
  %98 = load float, ptr %97, align 4, !dbg !155, !tbaa !42
  %99 = fmul contract float %95, %98, !dbg !156
  %100 = fadd contract float %82, %99, !dbg !157
  br label %101, !dbg !158

101:                                              ; preds = %90, %85, %81
  %102 = phi float [ %100, %90 ], [ %82, %85 ], [ %82, %81 ], !dbg !144
  %103 = add nuw nsw i32 %83, 1, !dbg !159
  %104 = icmp eq i32 %103, %28, !dbg !160
  br i1 %104, label %77, label %81, !dbg !140, !llvm.loop !161
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z30execute3Dconvolutiongroup2CudaPfS_S_S_iiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #0 !dbg !163 {
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !164
  %14 = add i32 %4, %13, !dbg !166
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !167
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !169
  %17 = icmp slt i32 %15, %5, !dbg !171
  %18 = icmp slt i32 %16, %6
  %19 = and i1 %17, %18, !dbg !172
  br i1 %19, label %20, label %91, !dbg !172

20:                                               ; preds = %12
  %21 = shl nsw i32 %10, 1
  %22 = icmp slt i32 %10, %21, !dbg !173
  br i1 %22, label %23, label %36, !dbg !174

23:                                               ; preds = %20
  %24 = icmp sgt i32 %8, 0
  %25 = sub nsw i32 %15, %9
  %26 = sub nsw i32 %16, %9
  %27 = add i32 %14, -1
  %28 = mul i32 %10, %27
  br label %29, !dbg !174

29:                                               ; preds = %23, %60
  %30 = phi float [ 0.000000e+00, %23 ], [ %61, %60 ]
  %31 = phi i32 [ %10, %23 ], [ %62, %60 ]
  br i1 %24, label %32, label %60, !dbg !175

32:                                               ; preds = %29
  %33 = mul nsw i32 %31, %5
  %34 = add i32 %28, %31
  %35 = mul i32 %34, %8
  br label %50, !dbg !175

36:                                               ; preds = %60, %20
  %37 = phi float [ 0.000000e+00, %20 ], [ %61, %60 ], !dbg !176
  %38 = sext i32 %14 to i64, !dbg !177
  %39 = getelementptr inbounds float, ptr %0, i64 %38, !dbg !177
  %40 = load float, ptr %39, align 4, !dbg !177, !tbaa !42
  %41 = fadd contract float %37, %40, !dbg !178
  %42 = fcmp contract olt float %41, 0.000000e+00, !dbg !179
  %43 = select i1 %42, float 0.000000e+00, float %41, !dbg !179
  %44 = mul nsw i32 %14, %5, !dbg !180
  %45 = add i32 %44, %15, !dbg !181
  %46 = mul i32 %45, %6, !dbg !181
  %47 = add nsw i32 %46, %16, !dbg !182
  %48 = sext i32 %47 to i64, !dbg !183
  %49 = getelementptr inbounds float, ptr %3, i64 %48, !dbg !183
  store float %43, ptr %49, align 4, !dbg !184, !tbaa !42
  br label %91, !dbg !185

50:                                               ; preds = %32, %64
  %51 = phi float [ %30, %32 ], [ %88, %64 ]
  %52 = phi i32 [ 0, %32 ], [ %65, %64 ]
  %53 = add nsw i32 %52, %25
  %54 = icmp sgt i32 %53, -1
  %55 = icmp slt i32 %53, %5
  %56 = add i32 %53, %33
  %57 = mul i32 %56, %6
  %58 = add i32 %35, %52
  %59 = mul i32 %58, %8
  br label %67, !dbg !186

60:                                               ; preds = %64, %29
  %61 = phi float [ %30, %29 ], [ %88, %64 ], !dbg !176
  %62 = add nsw i32 %31, 1, !dbg !187
  %63 = icmp eq i32 %62, %21, !dbg !173
  br i1 %63, label %36, label %29, !dbg !174, !llvm.loop !188

64:                                               ; preds = %87
  %65 = add nuw nsw i32 %52, 1, !dbg !190
  %66 = icmp eq i32 %65, %8, !dbg !191
  br i1 %66, label %60, label %50, !dbg !175, !llvm.loop !192

67:                                               ; preds = %50, %87
  %68 = phi float [ %51, %50 ], [ %88, %87 ]
  %69 = phi i32 [ 0, %50 ], [ %89, %87 ]
  %70 = add nsw i32 %69, %26, !dbg !194
  br i1 %54, label %71, label %87, !dbg !195

71:                                               ; preds = %67
  %72 = icmp sgt i32 %70, -1
  %73 = icmp slt i32 %70, %6
  %74 = and i1 %72, %73, !dbg !196
  %75 = select i1 %55, i1 %74, i1 false, !dbg !196
  br i1 %75, label %76, label %87, !dbg !196

76:                                               ; preds = %71
  %77 = add nsw i32 %70, %57, !dbg !197
  %78 = add i32 %69, %59, !dbg !198
  %79 = sext i32 %77 to i64, !dbg !199
  %80 = getelementptr inbounds float, ptr %1, i64 %79, !dbg !199
  %81 = load float, ptr %80, align 4, !dbg !199, !tbaa !42
  %82 = sext i32 %78 to i64, !dbg !200
  %83 = getelementptr inbounds float, ptr %2, i64 %82, !dbg !200
  %84 = load float, ptr %83, align 4, !dbg !200, !tbaa !42
  %85 = fmul contract float %81, %84, !dbg !201
  %86 = fadd contract float %68, %85, !dbg !202
  br label %87, !dbg !203

87:                                               ; preds = %76, %71, %67
  %88 = phi float [ %86, %76 ], [ %68, %71 ], [ %68, %67 ], !dbg !204
  %89 = add nuw nsw i32 %69, 1, !dbg !205
  %90 = icmp eq i32 %89, %8, !dbg !206
  br i1 %90, label %64, label %67, !dbg !186, !llvm.loop !207

91:                                               ; preds = %12, %36
  ret void, !dbg !185
}

; Function Attrs: norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z24executelrnNormCuda_splitPfffiiiiS_ii(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef writeonly captures(none) %7, i32 noundef %8, i32 noundef %9) local_unnamed_addr #1 !dbg !209 {
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !210
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !212
  %13 = add i32 %8, %12, !dbg !214
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !215
  %15 = add i32 %9, %14, !dbg !217
  %16 = tail call i32 @llvm.smax.i32(i32 %11, i32 3), !dbg !218
  %17 = add nuw nsw i32 %11, 2, !dbg !219
  %18 = tail call i32 @llvm.smin.i32(i32 %17, i32 %4), !dbg !220
  %19 = add nsw i32 %16, -3, !dbg !221
  %20 = add nsw i32 %18, -1
  %21 = icmp slt i32 %19, %20, !dbg !222
  br i1 %21, label %148, label %22, !dbg !223

22:                                               ; preds = %148, %10
  %23 = phi float [ 0.000000e+00, %10 ], [ %160, %148 ], !dbg !224
  %24 = mul nsw i32 %5, %11, !dbg !225
  %25 = add i32 %13, %24, !dbg !226
  %26 = mul i32 %25, %6, !dbg !226
  %27 = add nsw i32 %26, %15, !dbg !227
  %28 = sext i32 %27 to i64, !dbg !228
  %29 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !228
  %30 = load float, ptr %29, align 4, !dbg !228, !tbaa !42
  %31 = sitofp i32 %3 to float, !dbg !229
  %32 = fdiv contract float %1, %31, !dbg !230
  %33 = fmul contract float %32, %23, !dbg !231
  %34 = fadd contract float %33, 1.000000e+00, !dbg !232
  %35 = fmul float %2, 5.000000e-01, !dbg !233
  %36 = tail call float @llvm.trunc.f32(float %35), !dbg !233
  %37 = fmul float %36, 2.000000e+00, !dbg !233
  %38 = fsub float %2, %37, !dbg !233
  %39 = tail call float @llvm.nvvm.fabs.f32(float %38), !dbg !233
  %40 = fcmp une float %39, 1.000000e+00, !dbg !233
  %41 = tail call float @llvm.nvvm.fabs.f32(float %34), !dbg !233
  %42 = fcmp olt float %41, 0x3810000000000000, !dbg !233
  %43 = fmul float %41, 0x4170000000000000, !dbg !233
  %44 = select i1 %42, float %43, float %41, !dbg !233
  %45 = select i1 %42, float -2.400000e+01, float 0.000000e+00, !dbg !233
  %46 = bitcast float %44 to i32, !dbg !233
  %47 = add i32 %46, -1060439283, !dbg !233
  %48 = and i32 %47, -8388608, !dbg !233
  %49 = sub i32 %46, %48, !dbg !233
  %50 = bitcast i32 %49 to float, !dbg !233
  %51 = sitofp i32 %48 to float, !dbg !233
  %52 = tail call float @llvm.fma.f32(float %51, float 0x3E80000000000000, float %45), !dbg !233
  %53 = fadd float %50, -1.000000e+00, !dbg !233
  %54 = fadd float %50, 1.000000e+00, !dbg !233
  %55 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %54) #5, !dbg !233, !srcloc !240
  %56 = fmul float %53, 2.000000e+00, !dbg !233
  %57 = fmul float %56, %55, !dbg !233
  %58 = fmul float %57, %57, !dbg !233
  %59 = fsub float %53, %57, !dbg !233
  %60 = fmul float %59, 2.000000e+00, !dbg !233
  %61 = fneg float %57, !dbg !233
  %62 = tail call float @llvm.fma.f32(float %61, float %53, float %60), !dbg !233
  %63 = tail call float @llvm.nvvm.mul.rn.f(float %55, float %62) #6, !dbg !233
  %64 = tail call float @llvm.fma.f32(float %58, float 0x3F45865C80000000, float 0x3F6A5CFB60000000), !dbg !233
  %65 = tail call float @llvm.fma.f32(float %64, float %58, float 0x3F92776E60000000), !dbg !233
  %66 = tail call float @llvm.fma.f32(float %65, float %58, float 0x3FBEC709E0000000), !dbg !233
  %67 = tail call float @llvm.nvvm.mul.rn.f(float %66, float %58) #6, !dbg !233
  %68 = tail call float @llvm.fma.f32(float %57, float 0x3FF7154760000000, float %52), !dbg !233
  %69 = fsub float %52, %68, !dbg !233
  %70 = tail call float @llvm.fma.f32(float %57, float 0x3FF7154760000000, float %69), !dbg !233
  %71 = tail call float @llvm.fma.f32(float %63, float 0x3FF7154760000000, float %70), !dbg !233
  %72 = tail call float @llvm.fma.f32(float %57, float 0x3E54ABC680000000, float %71), !dbg !233
  %73 = fmul float %67, 3.000000e+00, !dbg !233
  %74 = tail call float @llvm.fma.f32(float %73, float %63, float %72), !dbg !233
  %75 = tail call float @llvm.fma.f32(float %67, float %57, float %74), !dbg !233
  %76 = tail call float @llvm.nvvm.add.rn.f(float %68, float %75) #6, !dbg !233
  %77 = fneg float %68, !dbg !233
  %78 = tail call float @llvm.nvvm.add.rn.f(float %76, float %77) #6, !dbg !233
  %79 = fneg float %78, !dbg !233
  %80 = tail call float @llvm.nvvm.add.rn.f(float %75, float %79) #6, !dbg !233
  %81 = tail call float @llvm.nvvm.mul.rn.f(float %76, float %2) #6, !dbg !233
  %82 = fneg float %81, !dbg !233
  %83 = tail call float @llvm.fma.f32(float %76, float %2, float %82), !dbg !233
  %84 = tail call float @llvm.fma.f32(float %80, float %2, float %83), !dbg !233
  %85 = tail call float @llvm.nvvm.round.f(float %81) #6, !dbg !233
  %86 = fsub float %81, %85, !dbg !233
  %87 = fadd float %86, %84, !dbg !233
  %88 = tail call float @llvm.fma.f32(float %87, float 0x3F23F971C0000000, float 0x3F55F0BDA0000000), !dbg !233
  %89 = tail call float @llvm.fma.f32(float %88, float %87, float 0x3F83B30AC0000000), !dbg !233
  %90 = tail call float @llvm.fma.f32(float %89, float %87, float 0x3FAC6AF760000000), !dbg !233
  %91 = tail call float @llvm.fma.f32(float %90, float %87, float 0x3FCEBFBD80000000), !dbg !233
  %92 = tail call float @llvm.fma.f32(float %91, float %87, float 0x3FE62E4300000000), !dbg !233
  %93 = tail call float @llvm.fma.f32(float %92, float %87, float 1.000000e+00), !dbg !233
  %94 = fptosi float %85 to i32, !dbg !233
  %95 = fcmp ogt float %85, 0.000000e+00, !dbg !233
  %96 = select i1 %95, i32 0, i32 -2097152000, !dbg !233
  %97 = add nsw i32 %96, 2130706432, !dbg !233
  %98 = bitcast i32 %97 to float, !dbg !233
  %99 = fmul float %93, %98, !dbg !233
  %100 = shl i32 %94, 23, !dbg !233
  %101 = sub i32 %100, %96, !dbg !233
  %102 = bitcast i32 %101 to float, !dbg !233
  %103 = fmul float %99, %102, !dbg !233
  %104 = tail call float @llvm.nvvm.fabs.f32(float %81), !dbg !233
  %105 = fcmp ogt float %104, 1.520000e+02, !dbg !233
  %106 = fcmp olt float %81, 0.000000e+00, !dbg !233
  %107 = select i1 %106, float 0.000000e+00, float 0x7FF0000000000000, !dbg !233
  %108 = select i1 %105, float %107, float %103, !dbg !233
  %109 = fcmp oeq float %34, 1.000000e+00, !dbg !233
  %110 = fcmp oeq float %2, 0.000000e+00, !dbg !233
  %111 = or i1 %110, %109, !dbg !233
  br i1 %111, label %144, label %112, !dbg !233

112:                                              ; preds = %22
  %113 = fcmp uno float %41, 0.000000e+00, !dbg !233
  br i1 %113, label %117, label %114, !dbg !233

114:                                              ; preds = %112
  %115 = tail call float @llvm.nvvm.fabs.f32(float %2), !dbg !233
  %116 = fcmp uno float %115, 0.000000e+00, !dbg !233
  br i1 %116, label %117, label %119, !dbg !233

117:                                              ; preds = %114, %112
  %118 = tail call float @llvm.nvvm.add.rn.f(float %34, float %2) #6, !dbg !233
  br label %144, !dbg !233

119:                                              ; preds = %114
  %120 = fcmp oeq float %34, 0.000000e+00, !dbg !233
  %121 = fcmp oeq float %41, 0x7FF0000000000000, !dbg !233
  %122 = select i1 %120, i1 true, i1 %121, !dbg !233
  br i1 %122, label %123, label %132, !dbg !233

123:                                              ; preds = %119
  %124 = fadd float %34, %34, !dbg !233
  %125 = bitcast float %124 to i32, !dbg !233
  %126 = fcmp olt float %2, 0.000000e+00, !dbg !233
  %127 = xor i32 %125, 2139095040, !dbg !233
  %128 = select i1 %126, i32 %127, i32 %125, !dbg !233
  %129 = and i32 %128, 2147483647, !dbg !233
  %130 = select i1 %40, i32 %129, i32 %128, !dbg !233
  %131 = bitcast i32 %130 to float, !dbg !233
  br label %144, !dbg !233

132:                                              ; preds = %119
  %133 = fcmp oeq float %34, -1.000000e+00, !dbg !233
  %134 = fcmp oeq float %115, 0x7FF0000000000000, !dbg !233
  %135 = and i1 %134, %133, !dbg !233
  br i1 %135, label %144, label %136, !dbg !233

136:                                              ; preds = %132
  %137 = fcmp olt float %34, 0.000000e+00, !dbg !233
  br i1 %137, label %138, label %144, !dbg !233

138:                                              ; preds = %136
  %139 = fneg float %108, !dbg !233
  %140 = select i1 %40, float %108, float %139, !dbg !233
  %141 = tail call float @llvm.floor.f32(float %2), !dbg !233
  %142 = fcmp une float %2, %141, !dbg !233
  %143 = select i1 %142, float 0x7FFFFFFFE0000000, float %140, !dbg !233
  br label %144, !dbg !233

144:                                              ; preds = %22, %117, %123, %132, %136, %138
  %145 = phi float [ 1.000000e+00, %22 ], [ %118, %117 ], [ %131, %123 ], [ %143, %138 ], [ %108, %136 ], [ 1.000000e+00, %132 ], !dbg !233
  %146 = fdiv contract float %30, %145, !dbg !241
  %147 = getelementptr inbounds float, ptr %7, i64 %28, !dbg !242
  store float %146, ptr %147, align 4, !dbg !243, !tbaa !42
  ret void, !dbg !244

148:                                              ; preds = %10, %148
  %149 = phi i32 [ %161, %148 ], [ %19, %10 ]
  %150 = phi float [ %160, %148 ], [ 0.000000e+00, %10 ]
  %151 = mul nsw i32 %149, %5, !dbg !245
  %152 = add i32 %151, %13, !dbg !246
  %153 = mul i32 %152, %6, !dbg !246
  %154 = add nsw i32 %153, %15, !dbg !247
  %155 = sext i32 %154 to i64, !dbg !248
  %156 = getelementptr inbounds float, ptr %0, i64 %155, !dbg !248
  %157 = load float, ptr %156, align 4, !dbg !248, !tbaa !42
  %158 = tail call float @llvm.nvvm.mul.rn.f(float %157, float %157) #6, !dbg !249
  %159 = tail call float @llvm.nvvm.mul.rn.f(float 1.000000e+00, float %158) #6, !dbg !249
  %160 = fadd contract float %150, %159, !dbg !254
  %161 = add nuw nsw i32 %149, 1, !dbg !255
  %162 = icmp eq i32 %161, %20, !dbg !222
  br i1 %162, label %22, label %148, !dbg !223, !llvm.loop !256
}

; Function Attrs: norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executelrnNormCudaPfffiiiiS_i(ptr noundef readonly captures(none) %0, float noundef %1, float noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, ptr noundef writeonly captures(none) %7, i32 noundef %8) local_unnamed_addr #1 !dbg !258 {
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !259
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !261
  %12 = shl nsw i32 %8, 5, !dbg !263
  %13 = add i32 %12, %11, !dbg !264
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !265
  %15 = add i32 %12, %14, !dbg !267
  %16 = tail call i32 @llvm.smax.i32(i32 %10, i32 3), !dbg !268
  %17 = add nuw nsw i32 %10, 2, !dbg !269
  %18 = tail call i32 @llvm.smin.i32(i32 %17, i32 %4), !dbg !270
  %19 = add nsw i32 %16, -3, !dbg !271
  %20 = add nsw i32 %18, -1
  %21 = icmp slt i32 %19, %20, !dbg !272
  br i1 %21, label %148, label %22, !dbg !273

22:                                               ; preds = %148, %9
  %23 = phi float [ 0.000000e+00, %9 ], [ %160, %148 ], !dbg !274
  %24 = mul nsw i32 %5, %10, !dbg !275
  %25 = add i32 %13, %24, !dbg !276
  %26 = mul i32 %25, %6, !dbg !276
  %27 = add nsw i32 %26, %15, !dbg !277
  %28 = sext i32 %27 to i64, !dbg !278
  %29 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !278
  %30 = load float, ptr %29, align 4, !dbg !278, !tbaa !42
  %31 = sitofp i32 %3 to float, !dbg !279
  %32 = fdiv contract float %1, %31, !dbg !280
  %33 = fmul contract float %32, %23, !dbg !281
  %34 = fadd contract float %33, 1.000000e+00, !dbg !282
  %35 = fmul float %2, 5.000000e-01, !dbg !283
  %36 = tail call float @llvm.trunc.f32(float %35), !dbg !283
  %37 = fmul float %36, 2.000000e+00, !dbg !283
  %38 = fsub float %2, %37, !dbg !283
  %39 = tail call float @llvm.nvvm.fabs.f32(float %38), !dbg !283
  %40 = fcmp une float %39, 1.000000e+00, !dbg !283
  %41 = tail call float @llvm.nvvm.fabs.f32(float %34), !dbg !283
  %42 = fcmp olt float %41, 0x3810000000000000, !dbg !283
  %43 = fmul float %41, 0x4170000000000000, !dbg !283
  %44 = select i1 %42, float %43, float %41, !dbg !283
  %45 = select i1 %42, float -2.400000e+01, float 0.000000e+00, !dbg !283
  %46 = bitcast float %44 to i32, !dbg !283
  %47 = add i32 %46, -1060439283, !dbg !283
  %48 = and i32 %47, -8388608, !dbg !283
  %49 = sub i32 %46, %48, !dbg !283
  %50 = bitcast i32 %49 to float, !dbg !283
  %51 = sitofp i32 %48 to float, !dbg !283
  %52 = tail call float @llvm.fma.f32(float %51, float 0x3E80000000000000, float %45), !dbg !283
  %53 = fadd float %50, -1.000000e+00, !dbg !283
  %54 = fadd float %50, 1.000000e+00, !dbg !283
  %55 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %54) #5, !dbg !283, !srcloc !240
  %56 = fmul float %53, 2.000000e+00, !dbg !283
  %57 = fmul float %56, %55, !dbg !283
  %58 = fmul float %57, %57, !dbg !283
  %59 = fsub float %53, %57, !dbg !283
  %60 = fmul float %59, 2.000000e+00, !dbg !283
  %61 = fneg float %57, !dbg !283
  %62 = tail call float @llvm.fma.f32(float %61, float %53, float %60), !dbg !283
  %63 = tail call float @llvm.nvvm.mul.rn.f(float %55, float %62) #6, !dbg !283
  %64 = tail call float @llvm.fma.f32(float %58, float 0x3F45865C80000000, float 0x3F6A5CFB60000000), !dbg !283
  %65 = tail call float @llvm.fma.f32(float %64, float %58, float 0x3F92776E60000000), !dbg !283
  %66 = tail call float @llvm.fma.f32(float %65, float %58, float 0x3FBEC709E0000000), !dbg !283
  %67 = tail call float @llvm.nvvm.mul.rn.f(float %66, float %58) #6, !dbg !283
  %68 = tail call float @llvm.fma.f32(float %57, float 0x3FF7154760000000, float %52), !dbg !283
  %69 = fsub float %52, %68, !dbg !283
  %70 = tail call float @llvm.fma.f32(float %57, float 0x3FF7154760000000, float %69), !dbg !283
  %71 = tail call float @llvm.fma.f32(float %63, float 0x3FF7154760000000, float %70), !dbg !283
  %72 = tail call float @llvm.fma.f32(float %57, float 0x3E54ABC680000000, float %71), !dbg !283
  %73 = fmul float %67, 3.000000e+00, !dbg !283
  %74 = tail call float @llvm.fma.f32(float %73, float %63, float %72), !dbg !283
  %75 = tail call float @llvm.fma.f32(float %67, float %57, float %74), !dbg !283
  %76 = tail call float @llvm.nvvm.add.rn.f(float %68, float %75) #6, !dbg !283
  %77 = fneg float %68, !dbg !283
  %78 = tail call float @llvm.nvvm.add.rn.f(float %76, float %77) #6, !dbg !283
  %79 = fneg float %78, !dbg !283
  %80 = tail call float @llvm.nvvm.add.rn.f(float %75, float %79) #6, !dbg !283
  %81 = tail call float @llvm.nvvm.mul.rn.f(float %76, float %2) #6, !dbg !283
  %82 = fneg float %81, !dbg !283
  %83 = tail call float @llvm.fma.f32(float %76, float %2, float %82), !dbg !283
  %84 = tail call float @llvm.fma.f32(float %80, float %2, float %83), !dbg !283
  %85 = tail call float @llvm.nvvm.round.f(float %81) #6, !dbg !283
  %86 = fsub float %81, %85, !dbg !283
  %87 = fadd float %86, %84, !dbg !283
  %88 = tail call float @llvm.fma.f32(float %87, float 0x3F23F971C0000000, float 0x3F55F0BDA0000000), !dbg !283
  %89 = tail call float @llvm.fma.f32(float %88, float %87, float 0x3F83B30AC0000000), !dbg !283
  %90 = tail call float @llvm.fma.f32(float %89, float %87, float 0x3FAC6AF760000000), !dbg !283
  %91 = tail call float @llvm.fma.f32(float %90, float %87, float 0x3FCEBFBD80000000), !dbg !283
  %92 = tail call float @llvm.fma.f32(float %91, float %87, float 0x3FE62E4300000000), !dbg !283
  %93 = tail call float @llvm.fma.f32(float %92, float %87, float 1.000000e+00), !dbg !283
  %94 = fptosi float %85 to i32, !dbg !283
  %95 = fcmp ogt float %85, 0.000000e+00, !dbg !283
  %96 = select i1 %95, i32 0, i32 -2097152000, !dbg !283
  %97 = add nsw i32 %96, 2130706432, !dbg !283
  %98 = bitcast i32 %97 to float, !dbg !283
  %99 = fmul float %93, %98, !dbg !283
  %100 = shl i32 %94, 23, !dbg !283
  %101 = sub i32 %100, %96, !dbg !283
  %102 = bitcast i32 %101 to float, !dbg !283
  %103 = fmul float %99, %102, !dbg !283
  %104 = tail call float @llvm.nvvm.fabs.f32(float %81), !dbg !283
  %105 = fcmp ogt float %104, 1.520000e+02, !dbg !283
  %106 = fcmp olt float %81, 0.000000e+00, !dbg !283
  %107 = select i1 %106, float 0.000000e+00, float 0x7FF0000000000000, !dbg !283
  %108 = select i1 %105, float %107, float %103, !dbg !283
  %109 = fcmp oeq float %34, 1.000000e+00, !dbg !283
  %110 = fcmp oeq float %2, 0.000000e+00, !dbg !283
  %111 = or i1 %110, %109, !dbg !283
  br i1 %111, label %144, label %112, !dbg !283

112:                                              ; preds = %22
  %113 = fcmp uno float %41, 0.000000e+00, !dbg !283
  br i1 %113, label %117, label %114, !dbg !283

114:                                              ; preds = %112
  %115 = tail call float @llvm.nvvm.fabs.f32(float %2), !dbg !283
  %116 = fcmp uno float %115, 0.000000e+00, !dbg !283
  br i1 %116, label %117, label %119, !dbg !283

117:                                              ; preds = %114, %112
  %118 = tail call float @llvm.nvvm.add.rn.f(float %34, float %2) #6, !dbg !283
  br label %144, !dbg !283

119:                                              ; preds = %114
  %120 = fcmp oeq float %34, 0.000000e+00, !dbg !283
  %121 = fcmp oeq float %41, 0x7FF0000000000000, !dbg !283
  %122 = select i1 %120, i1 true, i1 %121, !dbg !283
  br i1 %122, label %123, label %132, !dbg !283

123:                                              ; preds = %119
  %124 = fadd float %34, %34, !dbg !283
  %125 = bitcast float %124 to i32, !dbg !283
  %126 = fcmp olt float %2, 0.000000e+00, !dbg !283
  %127 = xor i32 %125, 2139095040, !dbg !283
  %128 = select i1 %126, i32 %127, i32 %125, !dbg !283
  %129 = and i32 %128, 2147483647, !dbg !283
  %130 = select i1 %40, i32 %129, i32 %128, !dbg !283
  %131 = bitcast i32 %130 to float, !dbg !283
  br label %144, !dbg !283

132:                                              ; preds = %119
  %133 = fcmp oeq float %34, -1.000000e+00, !dbg !283
  %134 = fcmp oeq float %115, 0x7FF0000000000000, !dbg !283
  %135 = and i1 %134, %133, !dbg !283
  br i1 %135, label %144, label %136, !dbg !283

136:                                              ; preds = %132
  %137 = fcmp olt float %34, 0.000000e+00, !dbg !283
  br i1 %137, label %138, label %144, !dbg !283

138:                                              ; preds = %136
  %139 = fneg float %108, !dbg !283
  %140 = select i1 %40, float %108, float %139, !dbg !283
  %141 = tail call float @llvm.floor.f32(float %2), !dbg !283
  %142 = fcmp une float %2, %141, !dbg !283
  %143 = select i1 %142, float 0x7FFFFFFFE0000000, float %140, !dbg !283
  br label %144, !dbg !283

144:                                              ; preds = %22, %117, %123, %132, %136, %138
  %145 = phi float [ 1.000000e+00, %22 ], [ %118, %117 ], [ %131, %123 ], [ %143, %138 ], [ %108, %136 ], [ 1.000000e+00, %132 ], !dbg !283
  %146 = fdiv contract float %30, %145, !dbg !286
  %147 = getelementptr inbounds float, ptr %7, i64 %28, !dbg !287
  store float %146, ptr %147, align 4, !dbg !288, !tbaa !42
  ret void, !dbg !289

148:                                              ; preds = %9, %148
  %149 = phi i32 [ %161, %148 ], [ %19, %9 ]
  %150 = phi float [ %160, %148 ], [ 0.000000e+00, %9 ]
  %151 = mul nsw i32 %149, %5, !dbg !290
  %152 = add i32 %151, %13, !dbg !291
  %153 = mul i32 %152, %6, !dbg !291
  %154 = add nsw i32 %153, %15, !dbg !292
  %155 = sext i32 %154 to i64, !dbg !293
  %156 = getelementptr inbounds float, ptr %0, i64 %155, !dbg !293
  %157 = load float, ptr %156, align 4, !dbg !293, !tbaa !42
  %158 = tail call float @llvm.nvvm.mul.rn.f(float %157, float %157) #6, !dbg !294
  %159 = tail call float @llvm.nvvm.mul.rn.f(float 1.000000e+00, float %158) #6, !dbg !294
  %160 = fadd contract float %150, %159, !dbg !297
  %161 = add nuw nsw i32 %149, 1, !dbg !298
  %162 = icmp eq i32 %161, %20, !dbg !272
  br i1 %162, label %22, label %148, !dbg !273, !llvm.loop !299
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14executeFCLayerPfS_S_S_iibb(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i1 noundef zeroext %6, i1 noundef zeroext %7) local_unnamed_addr #0 !dbg !301 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !302
  %10 = mul nsw i32 %5, %9, !dbg !304
  %11 = icmp sgt i32 %5, 0, !dbg !305
  br i1 %11, label %22, label %12, !dbg !306

12:                                               ; preds = %22, %8
  %13 = phi float [ 0.000000e+00, %8 ], [ %33, %22 ], !dbg !307
  %14 = zext nneg i32 %9 to i64, !dbg !308
  %15 = getelementptr inbounds nuw float, ptr %0, i64 %14, !dbg !308
  %16 = load float, ptr %15, align 4, !dbg !308, !tbaa !42
  %17 = fadd contract float %13, %16, !dbg !309
  %18 = fcmp contract olt float %17, 0.000000e+00
  %19 = select i1 %6, i1 %18, i1 false, !dbg !310
  %20 = select i1 %19, float 0.000000e+00, float %17, !dbg !310
  %21 = getelementptr inbounds nuw float, ptr %3, i64 %14, !dbg !311
  store float %20, ptr %21, align 4, !dbg !312, !tbaa !42
  ret void, !dbg !313

22:                                               ; preds = %8, %22
  %23 = phi i32 [ %34, %22 ], [ 0, %8 ]
  %24 = phi float [ %33, %22 ], [ 0.000000e+00, %8 ]
  %25 = zext nneg i32 %23 to i64, !dbg !314
  %26 = getelementptr inbounds nuw float, ptr %1, i64 %25, !dbg !314
  %27 = load float, ptr %26, align 4, !dbg !314, !tbaa !42
  %28 = add nuw nsw i32 %23, %10, !dbg !315
  %29 = zext nneg i32 %28 to i64, !dbg !316
  %30 = getelementptr inbounds nuw float, ptr %2, i64 %29, !dbg !316
  %31 = load float, ptr %30, align 4, !dbg !316, !tbaa !42
  %32 = fmul contract float %27, %31, !dbg !317
  %33 = fadd contract float %24, %32, !dbg !318
  %34 = add nuw nsw i32 %23, 1, !dbg !319
  %35 = icmp eq i32 %34, %5, !dbg !305
  br i1 %35, label %12, label %22, !dbg !306, !llvm.loop !320
}

; Function Attrs: norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17executeThirdLayerPfS_S_(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #1 !dbg !322 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !323
  %5 = mul nuw nsw i32 %4, 1251, !dbg !325
  %6 = zext nneg i32 %5 to i64, !dbg !326
  %7 = getelementptr inbounds nuw float, ptr %1, i64 %6, !dbg !326
  %8 = load float, ptr %7, align 4, !dbg !326, !tbaa !42
  %9 = fadd contract float %8, 0.000000e+00, !dbg !327
  %10 = add nuw nsw i32 %5, 1, !dbg !328
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y()
  %12 = mul nuw nsw i32 %11, 1250
  br label %46, !dbg !329

13:                                               ; preds = %46
  %14 = fpext contract float %58 to double, !dbg !330
  %15 = fmul contract double %14, 0x3FE55555571F7693, !dbg !331
  %16 = fptrunc contract double %15 to float, !dbg !332
  %17 = tail call float @llvm.nvvm.fabs.f32(float %16), !dbg !333
  %18 = fmul float %17, 0x4007154760000000, !dbg !333
  %19 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %18) #6, !dbg !333
  %20 = fadd float %19, 1.000000e+00, !dbg !333
  %21 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %20) #5, !dbg !333, !srcloc !240
  %22 = tail call float @llvm.fma.f32(float %21, float -2.000000e+00, float 1.000000e+00), !dbg !333
  %23 = fcmp oge float %17, 0x4022059680000000, !dbg !333
  %24 = select i1 %23, float 1.000000e+00, float %22, !dbg !333
  %25 = bitcast float %24 to i32, !dbg !333
  %26 = bitcast float %16 to i32, !dbg !333
  %27 = and i32 %26, -2147483648, !dbg !333
  %28 = or i32 %27, %25, !dbg !333
  %29 = bitcast i32 %28 to float, !dbg !333
  %30 = fmul float %16, %16, !dbg !333
  %31 = tail call float @llvm.fma.f32(float %30, float 0x3F901E1040000000, float 0xBFAAC795C0000000), !dbg !333
  %32 = tail call float @llvm.fma.f32(float %31, float %30, float 0x3FC10B2820000000), !dbg !333
  %33 = tail call float @llvm.fma.f32(float %32, float %30, float 0xBFD5553DA0000000), !dbg !333
  %34 = tail call float @llvm.fma.f32(float %33, float %30, float 0.000000e+00), !dbg !333
  %35 = tail call float @llvm.fma.f32(float %34, float %16, float %16), !dbg !333
  %36 = fcmp oge float %17, 0x3FE3333340000000, !dbg !333
  %37 = select i1 %36, float %29, float %35, !dbg !333
  %38 = fpext contract float %37 to double, !dbg !336
  %39 = fmul contract double %38, 1.715900e+00, !dbg !337
  %40 = fptrunc contract double %39 to float, !dbg !338
  %41 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !339
  %42 = mul nuw nsw i32 %41, 100, !dbg !342
  %43 = add nuw i32 %42, %4, !dbg !343
  %44 = zext i32 %43 to i64, !dbg !344
  %45 = getelementptr inbounds nuw float, ptr %2, i64 %44, !dbg !344
  store float %40, ptr %45, align 4, !dbg !345, !tbaa !42
  ret void, !dbg !346

46:                                               ; preds = %3, %46
  %47 = phi i32 [ 0, %3 ], [ %59, %46 ]
  %48 = phi float [ %9, %3 ], [ %58, %46 ]
  %49 = add nuw nsw i32 %47, %12, !dbg !347
  %50 = zext nneg i32 %49 to i64, !dbg !348
  %51 = getelementptr inbounds nuw float, ptr %0, i64 %50, !dbg !348
  %52 = load float, ptr %51, align 4, !dbg !348, !tbaa !42
  %53 = add nuw nsw i32 %10, %47, !dbg !349
  %54 = zext nneg i32 %53 to i64, !dbg !350
  %55 = getelementptr inbounds nuw float, ptr %1, i64 %54, !dbg !350
  %56 = load float, ptr %55, align 4, !dbg !350, !tbaa !42
  %57 = fmul contract float %52, %56, !dbg !351
  %58 = fadd contract float %48, %57, !dbg !352
  %59 = add nuw nsw i32 %47, 1, !dbg !353
  %60 = icmp eq i32 %59, 1250, !dbg !354
  br i1 %60, label %13, label %46, !dbg !329, !llvm.loop !355
}

; Function Attrs: norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executeFourthLayerPfS_S_(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #1 !dbg !357 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !358
  %5 = mul nuw nsw i32 %4, 101, !dbg !360
  %6 = zext nneg i32 %5 to i64, !dbg !361
  %7 = getelementptr inbounds nuw float, ptr %1, i64 %6, !dbg !361
  %8 = load float, ptr %7, align 4, !dbg !361, !tbaa !42
  %9 = fadd contract float %8, 0.000000e+00, !dbg !362
  %10 = add nuw nsw i32 %5, 1, !dbg !363
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y()
  %12 = mul nuw nsw i32 %11, 100
  br label %46, !dbg !364

13:                                               ; preds = %46
  %14 = fpext contract float %58 to double, !dbg !365
  %15 = fmul contract double %14, 0x3FE55555571F7693, !dbg !366
  %16 = fptrunc contract double %15 to float, !dbg !367
  %17 = tail call float @llvm.nvvm.fabs.f32(float %16), !dbg !368
  %18 = fmul float %17, 0x4007154760000000, !dbg !368
  %19 = tail call float @llvm.nvvm.ex2.approx.ftz.f(float %18) #6, !dbg !368
  %20 = fadd float %19, 1.000000e+00, !dbg !368
  %21 = tail call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %20) #5, !dbg !368, !srcloc !240
  %22 = tail call float @llvm.fma.f32(float %21, float -2.000000e+00, float 1.000000e+00), !dbg !368
  %23 = fcmp oge float %17, 0x4022059680000000, !dbg !368
  %24 = select i1 %23, float 1.000000e+00, float %22, !dbg !368
  %25 = bitcast float %24 to i32, !dbg !368
  %26 = bitcast float %16 to i32, !dbg !368
  %27 = and i32 %26, -2147483648, !dbg !368
  %28 = or i32 %27, %25, !dbg !368
  %29 = bitcast i32 %28 to float, !dbg !368
  %30 = fmul float %16, %16, !dbg !368
  %31 = tail call float @llvm.fma.f32(float %30, float 0x3F901E1040000000, float 0xBFAAC795C0000000), !dbg !368
  %32 = tail call float @llvm.fma.f32(float %31, float %30, float 0x3FC10B2820000000), !dbg !368
  %33 = tail call float @llvm.fma.f32(float %32, float %30, float 0xBFD5553DA0000000), !dbg !368
  %34 = tail call float @llvm.fma.f32(float %33, float %30, float 0.000000e+00), !dbg !368
  %35 = tail call float @llvm.fma.f32(float %34, float %16, float %16), !dbg !368
  %36 = fcmp oge float %17, 0x3FE3333340000000, !dbg !368
  %37 = select i1 %36, float %29, float %35, !dbg !368
  %38 = fpext contract float %37 to double, !dbg !370
  %39 = fmul contract double %38, 1.715900e+00, !dbg !371
  %40 = fptrunc contract double %39 to float, !dbg !372
  %41 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !373
  %42 = mul nuw nsw i32 %41, 10, !dbg !375
  %43 = add nuw i32 %42, %4, !dbg !376
  %44 = zext i32 %43 to i64, !dbg !377
  %45 = getelementptr inbounds nuw float, ptr %2, i64 %44, !dbg !377
  store float %40, ptr %45, align 4, !dbg !378, !tbaa !42
  ret void, !dbg !379

46:                                               ; preds = %3, %46
  %47 = phi i32 [ 0, %3 ], [ %59, %46 ]
  %48 = phi float [ %9, %3 ], [ %58, %46 ]
  %49 = add nuw nsw i32 %47, %12, !dbg !380
  %50 = zext nneg i32 %49 to i64, !dbg !381
  %51 = getelementptr inbounds nuw float, ptr %0, i64 %50, !dbg !381
  %52 = load float, ptr %51, align 4, !dbg !381, !tbaa !42
  %53 = add nuw nsw i32 %10, %47, !dbg !382
  %54 = zext nneg i32 %53 to i64, !dbg !383
  %55 = getelementptr inbounds nuw float, ptr %1, i64 %54, !dbg !383
  %56 = load float, ptr %55, align 4, !dbg !383, !tbaa !42
  %57 = fmul contract float %52, %56, !dbg !384
  %58 = fadd contract float %48, %57, !dbg !385
  %59 = add nuw nsw i32 %47, 1, !dbg !386
  %60 = icmp eq i32 %59, 100, !dbg !387
  br i1 %60, label %13, label %46, !dbg !364, !llvm.loop !388
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.mul.rn.f(float, float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.add.rn.f(float, float) #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.round.f(float) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.fma.f32(float, float, float) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.trunc.f32(float) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.floor.f32(float) #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind memory(none) }
attributes #6 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10, !11, !12, !13, !14, !15, !16}
!llvm.ident = !{!17, !18}
!nvvmir.version = !{!19}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "alexnet_host.cu", directory: "/home/john/nvidia/Tango/GPU/AlexNet")
!8 = !{ptr @_Z17executeFirstLayerPfS_S_S_ii}
!9 = !{ptr @_Z18executepoolingCudaPfS_iiiiiii}
!10 = !{ptr @_Z24execute3DconvolutionCudaPfS_S_S_iiiiiiii}
!11 = !{ptr @_Z30execute3Dconvolutiongroup2CudaPfS_S_S_iiiiiiii}
!12 = !{ptr @_Z24executelrnNormCuda_splitPfffiiiiS_ii}
!13 = !{ptr @_Z18executelrnNormCudaPfffiiiiS_i}
!14 = !{ptr @_Z14executeFCLayerPfS_S_S_iibb}
!15 = !{ptr @_Z17executeThirdLayerPfS_S_}
!16 = !{ptr @_Z18executeFourthLayerPfS_S_}
!17 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!18 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!19 = !{i32 2, i32 0}
!20 = distinct !DISubprogram(name: "executeFirstLayer", scope: !21, file: !21, line: 38, type: !22, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = !DIFile(filename: "./an_kernel.cu", directory: "/home/john/nvidia/Tango/GPU/AlexNet")
!22 = !DISubroutineType(types: !23)
!23 = !{}
!24 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !27)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !26, file: !26, line: 66, type: !22, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!27 = distinct !DILocation(line: 46, column: 16, scope: !20)
!28 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !26, file: !26, line: 53, type: !22, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!30 = distinct !DILocation(line: 47, column: 13, scope: !20)
!31 = !DILocation(line: 47, column: 25, scope: !20)
!32 = !DILocation(line: 54, column: 3, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !26, file: !26, line: 54, type: !22, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!34 = distinct !DILocation(line: 48, column: 13, scope: !20)
!35 = !DILocation(line: 48, column: 25, scope: !20)
!36 = !DILocation(line: 49, column: 38, scope: !20)
!37 = !DILocation(line: 52, column: 20, scope: !20)
!38 = !DILocation(line: 55, column: 8, scope: !20)
!39 = !DILocation(line: 55, column: 3, scope: !20)
!40 = !DILocation(line: 56, column: 5, scope: !20)
!41 = !DILocation(line: 67, column: 14, scope: !20)
!42 = !{!43, !43, i64 0}
!43 = !{!"float", !44, i64 0}
!44 = !{!"omnipotent char", !45, i64 0}
!45 = !{!"Simple C++ TBAA"}
!46 = !DILocation(line: 67, column: 11, scope: !20)
!47 = !DILocation(line: 68, column: 15, scope: !20)
!48 = !DILocation(line: 70, column: 34, scope: !20)
!49 = !DILocation(line: 70, column: 45, scope: !20)
!50 = !DILocation(line: 70, column: 39, scope: !20)
!51 = !DILocation(line: 70, column: 50, scope: !20)
!52 = !DILocation(line: 70, column: 3, scope: !20)
!53 = !DILocation(line: 70, column: 57, scope: !20)
!54 = !DILocation(line: 72, column: 1, scope: !20)
!55 = !DILocation(line: 55, column: 28, scope: !20)
!56 = !DILocation(line: 55, column: 21, scope: !20)
!57 = distinct !{!57, !39, !58, !59, !60}
!58 = !DILocation(line: 66, column: 3, scope: !20)
!59 = !{!"llvm.loop.mustprogress"}
!60 = !{!"llvm.loop.unroll.disable"}
!61 = !DILocation(line: 58, column: 48, scope: !20)
!62 = !DILocation(line: 58, column: 44, scope: !20)
!63 = !DILocation(line: 58, column: 61, scope: !20)
!64 = !DILocation(line: 58, column: 13, scope: !20)
!65 = !DILocation(line: 59, column: 43, scope: !20)
!66 = !DILocation(line: 59, column: 13, scope: !20)
!67 = !DILocation(line: 58, column: 74, scope: !20)
!68 = !DILocation(line: 60, column: 65, scope: !20)
!69 = !DILocation(line: 60, column: 13, scope: !20)
!70 = !DILocation(line: 61, column: 53, scope: !20)
!71 = !DILocation(line: 61, column: 13, scope: !20)
!72 = !DILocation(line: 60, column: 78, scope: !20)
!73 = !DILocation(line: 59, column: 70, scope: !20)
!74 = !DILocation(line: 62, column: 65, scope: !20)
!75 = !DILocation(line: 62, column: 13, scope: !20)
!76 = !DILocation(line: 63, column: 57, scope: !20)
!77 = !DILocation(line: 63, column: 13, scope: !20)
!78 = !DILocation(line: 62, column: 78, scope: !20)
!79 = !DILocation(line: 61, column: 80, scope: !20)
!80 = !DILocation(line: 57, column: 15, scope: !20)
!81 = !DILocation(line: 56, column: 30, scope: !20)
!82 = !DILocation(line: 56, column: 23, scope: !20)
!83 = distinct !{!83, !40, !84, !59, !60}
!84 = !DILocation(line: 65, column: 5, scope: !20)
!85 = distinct !DISubprogram(name: "executepoolingCuda", scope: !21, file: !21, line: 83, type: !22, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!86 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !87)
!87 = distinct !DILocation(line: 89, column: 16, scope: !85)
!88 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !89)
!89 = distinct !DILocation(line: 90, column: 13, scope: !85)
!90 = !DILocation(line: 54, column: 3, scope: !33, inlinedAt: !91)
!91 = distinct !DILocation(line: 91, column: 13, scope: !85)
!92 = !DILocation(line: 93, column: 16, scope: !85)
!93 = !DILocation(line: 94, column: 21, scope: !85)
!94 = !DILocation(line: 94, column: 3, scope: !85)
!95 = !DILocation(line: 92, column: 34, scope: !85)
!96 = !DILocation(line: 95, column: 5, scope: !85)
!97 = !DILocation(line: 87, column: 9, scope: !85)
!98 = !DILocation(line: 102, column: 26, scope: !85)
!99 = !DILocation(line: 102, column: 44, scope: !85)
!100 = !DILocation(line: 102, column: 59, scope: !85)
!101 = !DILocation(line: 102, column: 3, scope: !85)
!102 = !DILocation(line: 102, column: 66, scope: !85)
!103 = !DILocation(line: 105, column: 1, scope: !85)
!104 = !DILocation(line: 94, column: 32, scope: !85)
!105 = distinct !{!105, !94, !106, !59, !60}
!106 = !DILocation(line: 101, column: 3, scope: !85)
!107 = !DILocation(line: 97, column: 45, scope: !85)
!108 = !DILocation(line: 96, column: 19, scope: !85)
!109 = !DILocation(line: 96, column: 15, scope: !85)
!110 = !DILocation(line: 95, column: 34, scope: !85)
!111 = !DILocation(line: 95, column: 23, scope: !85)
!112 = distinct !{!112, !96, !113, !59, !60}
!113 = !DILocation(line: 100, column: 5, scope: !85)
!114 = distinct !DISubprogram(name: "execute3DconvolutionCuda", scope: !21, file: !21, line: 106, type: !22, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!115 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !116)
!116 = distinct !DILocation(line: 115, column: 16, scope: !114)
!117 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !118)
!118 = distinct !DILocation(line: 117, column: 13, scope: !114)
!119 = !DILocation(line: 54, column: 3, scope: !33, inlinedAt: !120)
!120 = distinct !DILocation(line: 121, column: 13, scope: !114)
!121 = !DILocation(line: 130, column: 11, scope: !114)
!122 = !DILocation(line: 135, column: 11, scope: !114)
!123 = !DILocation(line: 140, column: 17, scope: !114)
!124 = !DILocation(line: 140, column: 11, scope: !114)
!125 = !DILocation(line: 143, column: 17, scope: !114)
!126 = !DILocation(line: 143, column: 11, scope: !114)
!127 = !DILocation(line: 145, column: 33, scope: !114)
!128 = !DILocation(line: 145, column: 3, scope: !114)
!129 = !DILocation(line: 148, column: 5, scope: !114)
!130 = !DILocation(line: 112, column: 9, scope: !114)
!131 = !DILocation(line: 166, column: 14, scope: !114)
!132 = !DILocation(line: 166, column: 11, scope: !114)
!133 = !DILocation(line: 167, column: 15, scope: !114)
!134 = !DILocation(line: 169, column: 29, scope: !114)
!135 = !DILocation(line: 169, column: 39, scope: !114)
!136 = !DILocation(line: 169, column: 50, scope: !114)
!137 = !DILocation(line: 169, column: 3, scope: !114)
!138 = !DILocation(line: 169, column: 57, scope: !114)
!139 = !DILocation(line: 173, column: 1, scope: !114)
!140 = !DILocation(line: 150, column: 7, scope: !114)
!141 = !DILocation(line: 146, column: 15, scope: !114)
!142 = distinct !{!142, !128, !143, !59, !60}
!143 = !DILocation(line: 165, column: 3, scope: !114)
!144 = !DILocation(line: 0, scope: !114)
!145 = !DILocation(line: 148, column: 33, scope: !114)
!146 = !DILocation(line: 148, column: 23, scope: !114)
!147 = distinct !{!147, !129, !148, !59, !60}
!148 = !DILocation(line: 164, column: 5, scope: !114)
!149 = !DILocation(line: 153, column: 30, scope: !114)
!150 = !DILocation(line: 155, column: 25, scope: !114)
!151 = !DILocation(line: 155, column: 40, scope: !114)
!152 = !DILocation(line: 156, column: 62, scope: !114)
!153 = !DILocation(line: 158, column: 69, scope: !114)
!154 = !DILocation(line: 160, column: 22, scope: !114)
!155 = !DILocation(line: 161, column: 22, scope: !114)
!156 = !DILocation(line: 160, column: 55, scope: !114)
!157 = !DILocation(line: 160, column: 19, scope: !114)
!158 = !DILocation(line: 162, column: 9, scope: !114)
!159 = !DILocation(line: 150, column: 35, scope: !114)
!160 = !DILocation(line: 150, column: 25, scope: !114)
!161 = distinct !{!161, !140, !162, !59, !60}
!162 = !DILocation(line: 163, column: 7, scope: !114)
!163 = distinct !DISubprogram(name: "execute3Dconvolutiongroup2Cuda", scope: !21, file: !21, line: 175, type: !22, scopeLine: 178, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!164 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !165)
!165 = distinct !DILocation(line: 179, column: 16, scope: !163)
!166 = !DILocation(line: 179, column: 27, scope: !163)
!167 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !168)
!168 = distinct !DILocation(line: 181, column: 13, scope: !163)
!169 = !DILocation(line: 54, column: 3, scope: !33, inlinedAt: !170)
!170 = distinct !DILocation(line: 182, column: 13, scope: !163)
!171 = !DILocation(line: 184, column: 11, scope: !163)
!172 = !DILocation(line: 184, column: 17, scope: !163)
!173 = !DILocation(line: 189, column: 41, scope: !163)
!174 = !DILocation(line: 189, column: 3, scope: !163)
!175 = !DILocation(line: 192, column: 5, scope: !163)
!176 = !DILocation(line: 187, column: 9, scope: !163)
!177 = !DILocation(line: 213, column: 14, scope: !163)
!178 = !DILocation(line: 213, column: 11, scope: !163)
!179 = !DILocation(line: 216, column: 15, scope: !163)
!180 = !DILocation(line: 220, column: 29, scope: !163)
!181 = !DILocation(line: 220, column: 39, scope: !163)
!182 = !DILocation(line: 220, column: 50, scope: !163)
!183 = !DILocation(line: 220, column: 3, scope: !163)
!184 = !DILocation(line: 220, column: 57, scope: !163)
!185 = !DILocation(line: 221, column: 1, scope: !163)
!186 = !DILocation(line: 193, column: 7, scope: !163)
!187 = !DILocation(line: 190, column: 15, scope: !163)
!188 = distinct !{!188, !174, !189, !59, !60}
!189 = !DILocation(line: 210, column: 3, scope: !163)
!190 = !DILocation(line: 192, column: 34, scope: !163)
!191 = !DILocation(line: 192, column: 23, scope: !163)
!192 = distinct !{!192, !175, !193, !59, !60}
!193 = !DILocation(line: 209, column: 5, scope: !163)
!194 = !DILocation(line: 195, column: 32, scope: !163)
!195 = !DILocation(line: 198, column: 25, scope: !163)
!196 = !DILocation(line: 198, column: 40, scope: !163)
!197 = !DILocation(line: 199, column: 59, scope: !163)
!198 = !DILocation(line: 203, column: 39, scope: !163)
!199 = !DILocation(line: 206, column: 15, scope: !163)
!200 = !DILocation(line: 206, column: 47, scope: !163)
!201 = !DILocation(line: 206, column: 45, scope: !163)
!202 = !DILocation(line: 205, column: 19, scope: !163)
!203 = !DILocation(line: 207, column: 9, scope: !163)
!204 = !DILocation(line: 0, scope: !163)
!205 = !DILocation(line: 193, column: 36, scope: !163)
!206 = !DILocation(line: 193, column: 25, scope: !163)
!207 = distinct !{!207, !186, !208, !59, !60}
!208 = !DILocation(line: 208, column: 7, scope: !163)
!209 = distinct !DISubprogram(name: "executelrnNormCuda_split", scope: !21, file: !21, line: 223, type: !22, scopeLine: 227, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!210 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !211)
!211 = distinct !DILocation(line: 231, column: 16, scope: !209)
!212 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !213)
!213 = distinct !DILocation(line: 232, column: 13, scope: !209)
!214 = !DILocation(line: 232, column: 25, scope: !209)
!215 = !DILocation(line: 54, column: 3, scope: !33, inlinedAt: !216)
!216 = distinct !DILocation(line: 233, column: 13, scope: !209)
!217 = !DILocation(line: 233, column: 25, scope: !209)
!218 = !DILocation(line: 234, column: 12, scope: !209)
!219 = !DILocation(line: 235, column: 18, scope: !209)
!220 = !DILocation(line: 235, column: 10, scope: !209)
!221 = !DILocation(line: 236, column: 24, scope: !209)
!222 = !DILocation(line: 236, column: 32, scope: !209)
!223 = !DILocation(line: 236, column: 3, scope: !209)
!224 = !DILocation(line: 0, scope: !209)
!225 = !DILocation(line: 240, column: 39, scope: !209)
!226 = !DILocation(line: 240, column: 49, scope: !209)
!227 = !DILocation(line: 240, column: 60, scope: !209)
!228 = !DILocation(line: 240, column: 12, scope: !209)
!229 = !DILocation(line: 241, column: 30, scope: !209)
!230 = !DILocation(line: 241, column: 28, scope: !209)
!231 = !DILocation(line: 241, column: 42, scope: !209)
!232 = !DILocation(line: 241, column: 18, scope: !209)
!233 = !DILocation(line: 235, column: 54, scope: !234, inlinedAt: !236)
!234 = distinct !DISubprogram(name: "powf", scope: !235, file: !235, line: 235, type: !22, scopeLine: 235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!235 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!236 = distinct !DILocation(line: 162, column: 10, scope: !237, inlinedAt: !239)
!237 = distinct !DISubprogram(name: "pow", scope: !238, file: !238, line: 161, type: !22, scopeLine: 161, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!238 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!239 = distinct !DILocation(line: 241, column: 12, scope: !209)
!240 = !{i32 21684}
!241 = !DILocation(line: 240, column: 68, scope: !209)
!242 = !DILocation(line: 243, column: 3, scope: !209)
!243 = !DILocation(line: 243, column: 59, scope: !209)
!244 = !DILocation(line: 244, column: 1, scope: !209)
!245 = !DILocation(line: 238, column: 39, scope: !209)
!246 = !DILocation(line: 238, column: 49, scope: !209)
!247 = !DILocation(line: 238, column: 60, scope: !209)
!248 = !DILocation(line: 238, column: 17, scope: !209)
!249 = !DILocation(line: 237, column: 53, scope: !250, inlinedAt: !251)
!250 = distinct !DISubprogram(name: "powif", scope: !235, file: !235, line: 237, type: !22, scopeLine: 237, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!251 = distinct !DILocation(line: 165, column: 10, scope: !252, inlinedAt: !253)
!252 = distinct !DISubprogram(name: "pow", scope: !238, file: !238, line: 164, type: !22, scopeLine: 164, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!253 = distinct !DILocation(line: 238, column: 12, scope: !209)
!254 = !DILocation(line: 238, column: 9, scope: !209)
!255 = !DILocation(line: 236, column: 47, scope: !209)
!256 = distinct !{!256, !223, !257, !59, !60}
!257 = !DILocation(line: 239, column: 3, scope: !209)
!258 = distinct !DISubprogram(name: "executelrnNormCuda", scope: !21, file: !21, line: 245, type: !22, scopeLine: 248, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!259 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !260)
!260 = distinct !DILocation(line: 252, column: 16, scope: !258)
!261 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !262)
!262 = distinct !DILocation(line: 253, column: 13, scope: !258)
!263 = !DILocation(line: 253, column: 37, scope: !258)
!264 = !DILocation(line: 253, column: 25, scope: !258)
!265 = !DILocation(line: 54, column: 3, scope: !33, inlinedAt: !266)
!266 = distinct !DILocation(line: 254, column: 13, scope: !258)
!267 = !DILocation(line: 254, column: 25, scope: !258)
!268 = !DILocation(line: 255, column: 12, scope: !258)
!269 = !DILocation(line: 256, column: 18, scope: !258)
!270 = !DILocation(line: 256, column: 10, scope: !258)
!271 = !DILocation(line: 257, column: 24, scope: !258)
!272 = !DILocation(line: 257, column: 32, scope: !258)
!273 = !DILocation(line: 257, column: 3, scope: !258)
!274 = !DILocation(line: 0, scope: !258)
!275 = !DILocation(line: 261, column: 39, scope: !258)
!276 = !DILocation(line: 261, column: 49, scope: !258)
!277 = !DILocation(line: 261, column: 60, scope: !258)
!278 = !DILocation(line: 261, column: 12, scope: !258)
!279 = !DILocation(line: 262, column: 30, scope: !258)
!280 = !DILocation(line: 262, column: 28, scope: !258)
!281 = !DILocation(line: 262, column: 42, scope: !258)
!282 = !DILocation(line: 262, column: 18, scope: !258)
!283 = !DILocation(line: 235, column: 54, scope: !234, inlinedAt: !284)
!284 = distinct !DILocation(line: 162, column: 10, scope: !237, inlinedAt: !285)
!285 = distinct !DILocation(line: 262, column: 12, scope: !258)
!286 = !DILocation(line: 261, column: 68, scope: !258)
!287 = !DILocation(line: 264, column: 3, scope: !258)
!288 = !DILocation(line: 264, column: 59, scope: !258)
!289 = !DILocation(line: 265, column: 1, scope: !258)
!290 = !DILocation(line: 259, column: 39, scope: !258)
!291 = !DILocation(line: 259, column: 49, scope: !258)
!292 = !DILocation(line: 259, column: 60, scope: !258)
!293 = !DILocation(line: 259, column: 17, scope: !258)
!294 = !DILocation(line: 237, column: 53, scope: !250, inlinedAt: !295)
!295 = distinct !DILocation(line: 165, column: 10, scope: !252, inlinedAt: !296)
!296 = distinct !DILocation(line: 259, column: 12, scope: !258)
!297 = !DILocation(line: 259, column: 9, scope: !258)
!298 = !DILocation(line: 257, column: 47, scope: !258)
!299 = distinct !{!299, !273, !300, !59, !60}
!300 = !DILocation(line: 260, column: 3, scope: !258)
!301 = distinct !DISubprogram(name: "executeFCLayer", scope: !21, file: !21, line: 266, type: !22, scopeLine: 269, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!302 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !303)
!303 = distinct !DILocation(line: 271, column: 13, scope: !301)
!304 = !DILocation(line: 272, column: 20, scope: !301)
!305 = !DILocation(line: 274, column: 25, scope: !301)
!306 = !DILocation(line: 274, column: 5, scope: !301)
!307 = !DILocation(line: 0, scope: !301)
!308 = !DILocation(line: 277, column: 16, scope: !301)
!309 = !DILocation(line: 277, column: 13, scope: !301)
!310 = !DILocation(line: 278, column: 14, scope: !301)
!311 = !DILocation(line: 283, column: 5, scope: !301)
!312 = !DILocation(line: 283, column: 31, scope: !301)
!313 = !DILocation(line: 286, column: 1, scope: !301)
!314 = !DILocation(line: 275, column: 18, scope: !301)
!315 = !DILocation(line: 275, column: 69, scope: !301)
!316 = !DILocation(line: 275, column: 44, scope: !301)
!317 = !DILocation(line: 275, column: 42, scope: !301)
!318 = !DILocation(line: 275, column: 15, scope: !301)
!319 = !DILocation(line: 274, column: 36, scope: !301)
!320 = distinct !{!320, !306, !321, !59, !60}
!321 = !DILocation(line: 276, column: 5, scope: !301)
!322 = distinct !DISubprogram(name: "executeThirdLayer", scope: !21, file: !21, line: 287, type: !22, scopeLine: 289, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!323 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !324)
!324 = distinct !DILocation(line: 290, column: 17, scope: !322)
!325 = !DILocation(line: 293, column: 29, scope: !322)
!326 = !DILocation(line: 297, column: 13, scope: !322)
!327 = !DILocation(line: 297, column: 10, scope: !322)
!328 = !DILocation(line: 299, column: 3, scope: !322)
!329 = !DILocation(line: 301, column: 3, scope: !322)
!330 = !DILocation(line: 306, column: 41, scope: !322)
!331 = !DILocation(line: 306, column: 39, scope: !322)
!332 = !DILocation(line: 306, column: 28, scope: !322)
!333 = !DILocation(line: 322, column: 44, scope: !334, inlinedAt: !335)
!334 = distinct !DISubprogram(name: "tanhf", scope: !235, file: !235, line: 322, type: !22, scopeLine: 322, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!335 = distinct !DILocation(line: 306, column: 22, scope: !322)
!336 = !DILocation(line: 306, column: 22, scope: !322)
!337 = !DILocation(line: 306, column: 20, scope: !322)
!338 = !DILocation(line: 306, column: 12, scope: !322)
!339 = !DILocation(line: 67, column: 3, scope: !340, inlinedAt: !341)
!340 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !26, file: !26, line: 67, type: !22, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!341 = distinct !DILocation(line: 308, column: 39, scope: !322)
!342 = !DILocation(line: 308, column: 37, scope: !322)
!343 = !DILocation(line: 308, column: 30, scope: !322)
!344 = !DILocation(line: 308, column: 3, scope: !322)
!345 = !DILocation(line: 308, column: 52, scope: !322)
!346 = !DILocation(line: 309, column: 1, scope: !322)
!347 = !DILocation(line: 302, column: 36, scope: !322)
!348 = !DILocation(line: 302, column: 15, scope: !322)
!349 = !DILocation(line: 303, column: 46, scope: !322)
!350 = !DILocation(line: 303, column: 15, scope: !322)
!351 = !DILocation(line: 302, column: 59, scope: !322)
!352 = !DILocation(line: 302, column: 12, scope: !322)
!353 = !DILocation(line: 301, column: 29, scope: !322)
!354 = !DILocation(line: 301, column: 21, scope: !322)
!355 = distinct !{!355, !329, !356, !59, !60}
!356 = !DILocation(line: 304, column: 3, scope: !322)
!357 = distinct !DISubprogram(name: "executeFourthLayer", scope: !21, file: !21, line: 311, type: !22, scopeLine: 313, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!358 = !DILocation(line: 66, column: 3, scope: !25, inlinedAt: !359)
!359 = distinct !DILocation(line: 314, column: 17, scope: !357)
!360 = !DILocation(line: 317, column: 29, scope: !357)
!361 = !DILocation(line: 321, column: 13, scope: !357)
!362 = !DILocation(line: 321, column: 10, scope: !357)
!363 = !DILocation(line: 323, column: 3, scope: !357)
!364 = !DILocation(line: 325, column: 3, scope: !357)
!365 = !DILocation(line: 330, column: 41, scope: !357)
!366 = !DILocation(line: 330, column: 39, scope: !357)
!367 = !DILocation(line: 330, column: 28, scope: !357)
!368 = !DILocation(line: 322, column: 44, scope: !334, inlinedAt: !369)
!369 = distinct !DILocation(line: 330, column: 22, scope: !357)
!370 = !DILocation(line: 330, column: 22, scope: !357)
!371 = !DILocation(line: 330, column: 20, scope: !357)
!372 = !DILocation(line: 330, column: 12, scope: !357)
!373 = !DILocation(line: 67, column: 3, scope: !340, inlinedAt: !374)
!374 = distinct !DILocation(line: 332, column: 38, scope: !357)
!375 = !DILocation(line: 332, column: 36, scope: !357)
!376 = !DILocation(line: 332, column: 30, scope: !357)
!377 = !DILocation(line: 332, column: 3, scope: !357)
!378 = !DILocation(line: 332, column: 51, scope: !357)
!379 = !DILocation(line: 333, column: 1, scope: !357)
!380 = !DILocation(line: 326, column: 36, scope: !357)
!381 = !DILocation(line: 326, column: 15, scope: !357)
!382 = !DILocation(line: 327, column: 46, scope: !357)
!383 = !DILocation(line: 327, column: 15, scope: !357)
!384 = !DILocation(line: 326, column: 58, scope: !357)
!385 = !DILocation(line: 326, column: 12, scope: !357)
!386 = !DILocation(line: 325, column: 28, scope: !357)
!387 = !DILocation(line: 325, column: 21, scope: !357)
!388 = distinct !{!388, !364, !389, !59, !60}
!389 = !DILocation(line: 328, column: 3, scope: !357)
