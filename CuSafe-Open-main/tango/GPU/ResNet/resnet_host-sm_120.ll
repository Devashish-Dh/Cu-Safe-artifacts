; ModuleID = 'resnet_host.cu'
source_filename = "resnet_host.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21executeFirstLayerCUDAPfS_S_S_iiiiiii(ptr noundef readnone captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #0 !dbg !26 {
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !30
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !34
  %14 = mul i32 %10, %13, !dbg !37
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !38
  %16 = mul i32 %10, %15, !dbg !41
  %17 = icmp slt i32 %14, %7, !dbg !42
  %18 = icmp slt i32 %16, %8
  %19 = and i1 %17, %18, !dbg !43
  br i1 %19, label %20, label %143, !dbg !43

20:                                               ; preds = %11
  %21 = add nsw i32 %14, %10
  %22 = icmp sgt i32 %10, 0, !dbg !44
  br i1 %22, label %23, label %143, !dbg !45

23:                                               ; preds = %20
  %24 = mul i32 %6, 3
  %25 = add nsw i32 %16, %10
  %26 = sub nsw i32 %8, %5
  %27 = sub nsw i32 %7, %5
  %28 = mul nuw nsw i32 %12, 147
  %29 = add nuw i32 %28, 49, !dbg !45
  %30 = add nuw i32 %28, 98, !dbg !45
  %31 = mul nsw i32 %7, %12
  br label %32, !dbg !45

32:                                               ; preds = %23, %52
  %33 = phi i32 [ %14, %23 ], [ %53, %52 ]
  %34 = mul nsw i32 %33, %4, !dbg !46
  %35 = sub nsw i32 %34, %5, !dbg !47
  %36 = mul i32 %24, %35, !dbg !48
  %37 = tail call i32 @llvm.smax.i32(i32 %36, i32 0), !dbg !49
  %38 = icmp slt i32 %34, %5
  %39 = sub nsw i32 %5, %34
  %40 = sub nsw i32 7, %39
  %41 = mul nsw i32 %39, 7
  %42 = select i1 %38, i32 %41, i32 0
  %43 = select i1 %38, i32 %40, i32 7
  %44 = icmp sgt i32 %33, %27
  %45 = add i32 %42, %28, !dbg !50
  %46 = add nuw i32 %37, 1
  %47 = add i32 %42, %29
  %48 = add nuw i32 %37, 2
  %49 = add i32 %42, %30
  %50 = add i32 %33, %31
  %51 = mul i32 %50, %8
  br label %55, !dbg !50

52:                                               ; preds = %95
  %53 = add nsw i32 %33, 1, !dbg !51
  %54 = icmp slt i32 %53, %21, !dbg !44
  br i1 %54, label %32, label %143, !dbg !45, !llvm.loop !52

55:                                               ; preds = %32, %95
  %56 = phi i32 [ %16, %32 ], [ %100, %95 ]
  %57 = mul nsw i32 %56, %4, !dbg !55
  %58 = sub nsw i32 %57, %5, !dbg !56
  %59 = mul nsw i32 %58, 3, !dbg !57
  %60 = tail call i32 @llvm.smax.i32(i32 %59, i32 0), !dbg !58
  %61 = icmp slt i32 %57, %5, !dbg !59
  %62 = sub nsw i32 %5, %57, !dbg !59
  %63 = sub nsw i32 7, %62, !dbg !59
  %64 = select i1 %61, i32 %62, i32 0, !dbg !59
  %65 = select i1 %61, i32 %63, i32 7, !dbg !59
  %66 = icmp sgt i32 %56, %26, !dbg !60
  br i1 %66, label %67, label %70, !dbg !60

67:                                               ; preds = %55
  %68 = udiv i32 %60, 3, !dbg !61
  %69 = sub nsw i32 %6, %68, !dbg !62
  br label %70, !dbg !63

70:                                               ; preds = %67, %55
  %71 = phi i32 [ %69, %67 ], [ %65, %55 ], !dbg !64
  br i1 %44, label %72, label %75, !dbg !65

72:                                               ; preds = %70
  %73 = sdiv i32 %37, %24, !dbg !66
  %74 = sub nsw i32 %6, %73, !dbg !67
  br label %75, !dbg !68

75:                                               ; preds = %72, %70
  %76 = phi i32 [ %74, %72 ], [ %43, %70 ], !dbg !64
  %77 = icmp sgt i32 %76, 0, !dbg !69
  br i1 %77, label %78, label %95, !dbg !70

78:                                               ; preds = %75
  %79 = icmp sgt i32 %71, 0
  %80 = add nuw i32 %60, %37
  %81 = add i32 %64, %45
  %82 = add nuw i32 %46, %60
  %83 = add i32 %64, %47
  %84 = add i32 %48, %60
  %85 = add i32 %64, %49
  br label %86, !dbg !70

86:                                               ; preds = %78, %102
  %87 = phi i32 [ 0, %78 ], [ %104, %102 ]
  %88 = phi float [ 0.000000e+00, %78 ], [ %103, %102 ]
  br i1 %79, label %89, label %102, !dbg !71

89:                                               ; preds = %86
  %90 = mul nsw i32 %87, %6
  %91 = mul nuw nsw i32 %87, 7
  %92 = add i32 %81, %91
  %93 = add i32 %83, %91
  %94 = add i32 %85, %91
  br label %106, !dbg !71

95:                                               ; preds = %102, %75
  %96 = phi float [ 0.000000e+00, %75 ], [ %103, %102 ], !dbg !72
  %97 = add nsw i32 %56, %51, !dbg !73
  %98 = sext i32 %97 to i64, !dbg !74
  %99 = getelementptr inbounds float, ptr %3, i64 %98, !dbg !74
  store float %96, ptr %99, align 4, !dbg !75, !tbaa !76
  %100 = add nsw i32 %56, 1, !dbg !80
  %101 = icmp slt i32 %100, %25, !dbg !81
  br i1 %101, label %55, label %52, !dbg !50, !llvm.loop !82

102:                                              ; preds = %106, %86
  %103 = phi float [ %88, %86 ], [ %140, %106 ], !dbg !64
  %104 = add nuw nsw i32 %87, 1, !dbg !84
  %105 = icmp eq i32 %104, %76, !dbg !69
  br i1 %105, label %95, label %86, !dbg !70, !llvm.loop !85

106:                                              ; preds = %89, %106
  %107 = phi i32 [ 0, %89 ], [ %141, %106 ]
  %108 = phi float [ %88, %89 ], [ %140, %106 ]
  %109 = add i32 %107, %90, !dbg !87
  %110 = mul i32 %109, 3, !dbg !87
  %111 = add i32 %80, %110, !dbg !88
  %112 = sext i32 %111 to i64, !dbg !89
  %113 = getelementptr inbounds float, ptr %1, i64 %112, !dbg !89
  %114 = load float, ptr %113, align 4, !dbg !89, !tbaa !76
  %115 = add i32 %92, %107, !dbg !90
  %116 = sext i32 %115 to i64, !dbg !91
  %117 = getelementptr inbounds float, ptr %2, i64 %116, !dbg !91
  %118 = load float, ptr %117, align 4, !dbg !91, !tbaa !76
  %119 = fmul contract float %114, %118, !dbg !92
  %120 = add i32 %82, %110, !dbg !93
  %121 = sext i32 %120 to i64, !dbg !94
  %122 = getelementptr inbounds float, ptr %1, i64 %121, !dbg !94
  %123 = load float, ptr %122, align 4, !dbg !94, !tbaa !76
  %124 = add i32 %93, %107, !dbg !95
  %125 = sext i32 %124 to i64, !dbg !96
  %126 = getelementptr inbounds float, ptr %2, i64 %125, !dbg !96
  %127 = load float, ptr %126, align 4, !dbg !96, !tbaa !76
  %128 = fmul contract float %123, %127, !dbg !97
  %129 = fadd contract float %119, %128, !dbg !98
  %130 = add i32 %84, %110, !dbg !99
  %131 = sext i32 %130 to i64, !dbg !100
  %132 = getelementptr inbounds float, ptr %1, i64 %131, !dbg !100
  %133 = load float, ptr %132, align 4, !dbg !100, !tbaa !76
  %134 = add i32 %94, %107, !dbg !101
  %135 = sext i32 %134 to i64, !dbg !102
  %136 = getelementptr inbounds float, ptr %2, i64 %135, !dbg !102
  %137 = load float, ptr %136, align 4, !dbg !102, !tbaa !76
  %138 = fmul contract float %133, %137, !dbg !103
  %139 = fadd contract float %129, %138, !dbg !104
  %140 = fadd contract float %108, %139, !dbg !105
  %141 = add nuw nsw i32 %107, 1, !dbg !106
  %142 = icmp eq i32 %141, %71, !dbg !107
  br i1 %142, label %102, label %106, !dbg !71, !llvm.loop !108

143:                                              ; preds = %52, %20, %11
  ret void, !dbg !110
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18poolingAverageCUDAPfS_iiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9) local_unnamed_addr #0 !dbg !111 {
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !112
  %12 = icmp sgt i32 %5, 0, !dbg !114
  br i1 %12, label %13, label %30, !dbg !115

13:                                               ; preds = %10
  %14 = sub nsw i32 0, %9, !dbg !116
  %15 = tail call i32 @llvm.smax.i32(i32 %14, i32 0), !dbg !117
  %16 = mul nsw i32 %7, %14, !dbg !118
  %17 = tail call i32 @llvm.smax.i32(i32 %16, i32 0), !dbg !119
  %18 = mul nsw i32 %7, %11
  %19 = add nuw i32 %17, %15
  %20 = and i32 %5, 3
  %21 = icmp ult i32 %5, 4
  %22 = and i32 %5, 2147483644
  %23 = icmp eq i32 %20, 0
  br label %24, !dbg !115

24:                                               ; preds = %13, %53
  %25 = phi i32 [ 0, %13 ], [ %55, %53 ]
  %26 = phi float [ 0.000000e+00, %13 ], [ %54, %53 ]
  %27 = add i32 %25, %18
  %28 = mul i32 %27, %8
  %29 = add i32 %19, %28
  br i1 %21, label %37, label %57, !dbg !120

30:                                               ; preds = %53, %10
  %31 = phi float [ 0.000000e+00, %10 ], [ %54, %53 ], !dbg !121
  %32 = mul nsw i32 %5, %5, !dbg !122
  %33 = uitofp nneg i32 %32 to float, !dbg !123
  %34 = fdiv contract float %31, %33, !dbg !124
  %35 = zext nneg i32 %11 to i64, !dbg !125
  %36 = getelementptr inbounds nuw float, ptr %1, i64 %35, !dbg !125
  store float %34, ptr %36, align 4, !dbg !126, !tbaa !76
  ret void, !dbg !127

37:                                               ; preds = %57, %24
  %38 = phi float [ poison, %24 ], [ %83, %57 ]
  %39 = phi i32 [ 0, %24 ], [ %84, %57 ]
  %40 = phi float [ %26, %24 ], [ %83, %57 ]
  br i1 %23, label %53, label %41, !dbg !120

41:                                               ; preds = %37, %41
  %42 = phi i32 [ %50, %41 ], [ %39, %37 ]
  %43 = phi float [ %49, %41 ], [ %40, %37 ]
  %44 = phi i32 [ %51, %41 ], [ 0, %37 ]
  %45 = add i32 %29, %42, !dbg !128
  %46 = sext i32 %45 to i64, !dbg !129
  %47 = getelementptr inbounds float, ptr %0, i64 %46, !dbg !129
  %48 = load float, ptr %47, align 4, !dbg !129, !tbaa !76
  %49 = fadd contract float %43, %48, !dbg !130
  %50 = add nuw nsw i32 %42, 1, !dbg !131
  %51 = add i32 %44, 1, !dbg !120
  %52 = icmp eq i32 %51, %20, !dbg !120
  br i1 %52, label %53, label %41, !dbg !120, !llvm.loop !132

53:                                               ; preds = %41, %37
  %54 = phi float [ %38, %37 ], [ %49, %41 ], !dbg !130
  %55 = add nuw nsw i32 %25, 1, !dbg !134
  %56 = icmp eq i32 %55, %5, !dbg !114
  br i1 %56, label %30, label %24, !dbg !115, !llvm.loop !135

57:                                               ; preds = %24, %57
  %58 = phi i32 [ %84, %57 ], [ 0, %24 ]
  %59 = phi float [ %83, %57 ], [ %26, %24 ]
  %60 = phi i32 [ %85, %57 ], [ 0, %24 ]
  %61 = add i32 %29, %58, !dbg !128
  %62 = sext i32 %61 to i64, !dbg !129
  %63 = getelementptr inbounds float, ptr %0, i64 %62, !dbg !129
  %64 = load float, ptr %63, align 4, !dbg !129, !tbaa !76
  %65 = fadd contract float %59, %64, !dbg !130
  %66 = or disjoint i32 %58, 1, !dbg !131
  %67 = add i32 %29, %66, !dbg !128
  %68 = sext i32 %67 to i64, !dbg !129
  %69 = getelementptr inbounds float, ptr %0, i64 %68, !dbg !129
  %70 = load float, ptr %69, align 4, !dbg !129, !tbaa !76
  %71 = fadd contract float %65, %70, !dbg !130
  %72 = or disjoint i32 %58, 2, !dbg !131
  %73 = add i32 %29, %72, !dbg !128
  %74 = sext i32 %73 to i64, !dbg !129
  %75 = getelementptr inbounds float, ptr %0, i64 %74, !dbg !129
  %76 = load float, ptr %75, align 4, !dbg !129, !tbaa !76
  %77 = fadd contract float %71, %76, !dbg !130
  %78 = or disjoint i32 %58, 3, !dbg !131
  %79 = add i32 %29, %78, !dbg !128
  %80 = sext i32 %79 to i64, !dbg !129
  %81 = getelementptr inbounds float, ptr %0, i64 %80, !dbg !129
  %82 = load float, ptr %81, align 4, !dbg !129, !tbaa !76
  %83 = fadd contract float %77, %82, !dbg !130
  %84 = add nuw nsw i32 %58, 4, !dbg !131
  %85 = add i32 %60, 4, !dbg !120
  %86 = icmp eq i32 %85, %22, !dbg !120
  br i1 %86, label %37, label %57, !dbg !120, !llvm.loop !137
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executepoolingCudaPfS_iiiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10) local_unnamed_addr #0 !dbg !139 {
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !140
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !142
  %14 = mul i32 %10, %13, !dbg !144
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !145
  %16 = mul i32 %10, %15, !dbg !147
  %17 = icmp slt i32 %14, %3, !dbg !148
  %18 = icmp slt i32 %16, %4
  %19 = and i1 %17, %18, !dbg !149
  br i1 %19, label %20, label %136, !dbg !149

20:                                               ; preds = %11
  %21 = add nsw i32 %14, %10
  %22 = icmp sgt i32 %10, 0, !dbg !150
  br i1 %22, label %23, label %136, !dbg !151

23:                                               ; preds = %20
  %24 = add nsw i32 %16, %10
  %25 = sub nsw i32 %5, %9
  %26 = sub nsw i32 %4, %9
  %27 = sub nsw i32 %3, %9
  %28 = mul nsw i32 %7, %12
  %29 = mul nsw i32 %3, %12
  br label %30, !dbg !151

30:                                               ; preds = %23, %41
  %31 = phi i32 [ %14, %23 ], [ %42, %41 ]
  %32 = mul nsw i32 %31, %6, !dbg !152
  %33 = sub nsw i32 %32, %9, !dbg !153
  %34 = mul nsw i32 %33, %7, !dbg !154
  %35 = tail call i32 @llvm.smax.i32(i32 %34, i32 0), !dbg !155
  %36 = icmp slt i32 %31, %9
  %37 = select i1 %36, i32 %25, i32 %5
  %38 = icmp sgt i32 %31, %27
  %39 = add i32 %31, %29
  %40 = mul i32 %39, %4
  br label %44, !dbg !156

41:                                               ; preds = %74
  %42 = add nsw i32 %31, 1, !dbg !157
  %43 = icmp slt i32 %42, %21, !dbg !150
  br i1 %43, label %30, label %136, !dbg !151, !llvm.loop !158

44:                                               ; preds = %30, %74
  %45 = phi i32 [ %16, %30 ], [ %79, %74 ]
  %46 = mul nsw i32 %45, %6, !dbg !160
  %47 = sub nsw i32 %46, %9, !dbg !161
  %48 = tail call i32 @llvm.smax.i32(i32 %47, i32 0), !dbg !162
  %49 = icmp slt i32 %45, %9, !dbg !163
  %50 = select i1 %49, i32 %25, i32 %5, !dbg !163
  %51 = icmp sgt i32 %45, %26, !dbg !164
  %52 = sub nsw i32 %8, %48, !dbg !164
  %53 = select i1 %51, i32 %52, i32 %50, !dbg !164
  br i1 %38, label %54, label %57, !dbg !165

54:                                               ; preds = %44
  %55 = sdiv i32 %35, %7, !dbg !166
  %56 = sub nsw i32 %7, %55, !dbg !167
  br label %57, !dbg !168

57:                                               ; preds = %54, %44
  %58 = phi i32 [ %56, %54 ], [ %37, %44 ], !dbg !169
  %59 = icmp sgt i32 %58, 0, !dbg !170
  br i1 %59, label %60, label %74, !dbg !171

60:                                               ; preds = %57
  %61 = icmp sgt i32 %53, 0
  %62 = add nuw i32 %48, %35
  %63 = and i32 %53, 3
  %64 = icmp ult i32 %53, 4
  %65 = and i32 %53, 2147483644
  %66 = icmp eq i32 %63, 0
  br label %67, !dbg !171

67:                                               ; preds = %60, %98
  %68 = phi i32 [ 0, %60 ], [ %100, %98 ]
  %69 = phi float [ 0.000000e+00, %60 ], [ %99, %98 ]
  br i1 %61, label %70, label %98, !dbg !172

70:                                               ; preds = %67
  %71 = add i32 %68, %28
  %72 = mul i32 %71, %8
  %73 = add i32 %62, %72
  br i1 %64, label %81, label %102, !dbg !172

74:                                               ; preds = %98, %57
  %75 = phi float [ 0.000000e+00, %57 ], [ %99, %98 ], !dbg !173
  %76 = add nsw i32 %45, %40, !dbg !174
  %77 = sext i32 %76 to i64, !dbg !175
  %78 = getelementptr inbounds float, ptr %1, i64 %77, !dbg !175
  store float %75, ptr %78, align 4, !dbg !176, !tbaa !76
  %79 = add nsw i32 %45, 1, !dbg !177
  %80 = icmp slt i32 %79, %24, !dbg !178
  br i1 %80, label %44, label %41, !dbg !156, !llvm.loop !179

81:                                               ; preds = %102, %70
  %82 = phi float [ poison, %70 ], [ %132, %102 ]
  %83 = phi i32 [ 0, %70 ], [ %133, %102 ]
  %84 = phi float [ %69, %70 ], [ %132, %102 ]
  br i1 %66, label %98, label %85, !dbg !172

85:                                               ; preds = %81, %85
  %86 = phi i32 [ %95, %85 ], [ %83, %81 ]
  %87 = phi float [ %94, %85 ], [ %84, %81 ]
  %88 = phi i32 [ %96, %85 ], [ 0, %81 ]
  %89 = add i32 %73, %86, !dbg !181
  %90 = sext i32 %89 to i64, !dbg !182
  %91 = getelementptr inbounds float, ptr %0, i64 %90, !dbg !182
  %92 = load float, ptr %91, align 4, !dbg !182, !tbaa !76
  %93 = fcmp contract olt float %87, %92, !dbg !183
  %94 = select i1 %93, float %92, float %87, !dbg !183
  %95 = add nuw nsw i32 %86, 1, !dbg !184
  %96 = add i32 %88, 1, !dbg !172
  %97 = icmp eq i32 %96, %63, !dbg !172
  br i1 %97, label %98, label %85, !dbg !172, !llvm.loop !185

98:                                               ; preds = %81, %85, %67
  %99 = phi float [ %69, %67 ], [ %82, %81 ], [ %94, %85 ], !dbg !169
  %100 = add nuw nsw i32 %68, 1, !dbg !186
  %101 = icmp eq i32 %100, %58, !dbg !170
  br i1 %101, label %74, label %67, !dbg !171, !llvm.loop !187

102:                                              ; preds = %70, %102
  %103 = phi i32 [ %133, %102 ], [ 0, %70 ]
  %104 = phi float [ %132, %102 ], [ %69, %70 ]
  %105 = phi i32 [ %134, %102 ], [ 0, %70 ]
  %106 = add i32 %73, %103, !dbg !181
  %107 = sext i32 %106 to i64, !dbg !182
  %108 = getelementptr inbounds float, ptr %0, i64 %107, !dbg !182
  %109 = load float, ptr %108, align 4, !dbg !182, !tbaa !76
  %110 = fcmp contract olt float %104, %109, !dbg !183
  %111 = select i1 %110, float %109, float %104, !dbg !183
  %112 = or disjoint i32 %103, 1, !dbg !184
  %113 = add i32 %73, %112, !dbg !181
  %114 = sext i32 %113 to i64, !dbg !182
  %115 = getelementptr inbounds float, ptr %0, i64 %114, !dbg !182
  %116 = load float, ptr %115, align 4, !dbg !182, !tbaa !76
  %117 = fcmp contract olt float %111, %116, !dbg !183
  %118 = select i1 %117, float %116, float %111, !dbg !183
  %119 = or disjoint i32 %103, 2, !dbg !184
  %120 = add i32 %73, %119, !dbg !181
  %121 = sext i32 %120 to i64, !dbg !182
  %122 = getelementptr inbounds float, ptr %0, i64 %121, !dbg !182
  %123 = load float, ptr %122, align 4, !dbg !182, !tbaa !76
  %124 = fcmp contract olt float %118, %123, !dbg !183
  %125 = select i1 %124, float %123, float %118, !dbg !183
  %126 = or disjoint i32 %103, 3, !dbg !184
  %127 = add i32 %73, %126, !dbg !181
  %128 = sext i32 %127 to i64, !dbg !182
  %129 = getelementptr inbounds float, ptr %0, i64 %128, !dbg !182
  %130 = load float, ptr %129, align 4, !dbg !182, !tbaa !76
  %131 = fcmp contract olt float %125, %130, !dbg !183
  %132 = select i1 %131, float %130, float %125, !dbg !183
  %133 = add nuw nsw i32 %103, 4, !dbg !184
  %134 = add i32 %105, 4, !dbg !172
  %135 = icmp eq i32 %134, %65, !dbg !172
  br i1 %135, label %81, label %102, !dbg !172, !llvm.loop !189

136:                                              ; preds = %41, %20, %11
  ret void, !dbg !191
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z30execute3DconvolutionCuda_splitPfS_S_S_iiiiiiiii(ptr noundef readnone captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11, i32 noundef %12) local_unnamed_addr #0 !dbg !192 {
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !193
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !195
  %16 = mul i32 %12, %15, !dbg !197
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !198
  %18 = mul i32 %12, %17, !dbg !200
  %19 = icmp slt i32 %16, %5, !dbg !201
  %20 = icmp slt i32 %18, %6
  %21 = and i1 %19, %20, !dbg !202
  br i1 %21, label %22, label %153, !dbg !202

22:                                               ; preds = %13
  %23 = add nsw i32 %16, %12
  %24 = icmp sgt i32 %12, 0, !dbg !203
  br i1 %24, label %25, label %153, !dbg !204

25:                                               ; preds = %22
  %26 = add nsw i32 %18, %12
  %27 = sub nsw i32 %11, %9
  %28 = icmp sgt i32 %10, 0
  %29 = mul i32 %10, %14
  %30 = mul nsw i32 %5, %14
  br label %31, !dbg !204

31:                                               ; preds = %25, %44
  %32 = phi i32 [ %16, %25 ], [ %45, %44 ]
  %33 = mul nsw i32 %32, %7, !dbg !205
  %34 = sub nsw i32 %33, %9, !dbg !206
  %35 = mul nsw i32 %34, %11, !dbg !207
  %36 = tail call i32 @llvm.smax.i32(i32 %35, i32 0), !dbg !208
  %37 = icmp slt i32 %33, %9
  %38 = sub nsw i32 %9, %33
  %39 = select i1 %37, i32 %38, i32 0
  %40 = sub nsw i32 %8, %39
  %41 = icmp slt i32 %33, %27
  %42 = add i32 %32, %30
  %43 = mul i32 %42, %6
  br label %47, !dbg !209

44:                                               ; preds = %150
  %45 = add nsw i32 %32, 1, !dbg !210
  %46 = icmp slt i32 %45, %23, !dbg !203
  br i1 %46, label %31, label %153, !dbg !204, !llvm.loop !211

47:                                               ; preds = %31, %150
  %48 = phi i32 [ %18, %31 ], [ %151, %150 ]
  %49 = mul nsw i32 %48, %7, !dbg !213
  %50 = sub nsw i32 %49, %9, !dbg !214
  %51 = tail call i32 @llvm.smax.i32(i32 %50, i32 0), !dbg !215
  %52 = icmp slt i32 %49, %9, !dbg !216
  %53 = sub nsw i32 %9, %49, !dbg !216
  %54 = select i1 %52, i32 %53, i32 0, !dbg !216
  %55 = sub nsw i32 %8, %54, !dbg !216
  %56 = icmp slt i32 %49, %27, !dbg !217
  %57 = sub nsw i32 %11, %51, !dbg !217
  %58 = select i1 %56, i32 %55, i32 %57, !dbg !217
  br i1 %41, label %62, label %59, !dbg !218

59:                                               ; preds = %47
  %60 = sdiv i32 %36, %11, !dbg !219
  %61 = sub nsw i32 %11, %60, !dbg !220
  br label %62, !dbg !221

62:                                               ; preds = %59, %47
  %63 = phi i32 [ %61, %59 ], [ %40, %47 ], !dbg !222
  br i1 %28, label %64, label %80, !dbg !223

64:                                               ; preds = %62
  %65 = icmp sgt i32 %63, 0
  %66 = icmp sgt i32 %58, 0
  %67 = add nuw i32 %51, %36
  %68 = and i32 %58, 1
  %69 = icmp eq i32 %58, 1
  %70 = and i32 %58, 2147483646
  %71 = icmp eq i32 %68, 0
  br label %72, !dbg !223

72:                                               ; preds = %64, %95
  %73 = phi i32 [ 0, %64 ], [ %97, %95 ]
  %74 = phi float [ 0.000000e+00, %64 ], [ %96, %95 ]
  br i1 %65, label %75, label %95, !dbg !224

75:                                               ; preds = %72
  %76 = mul nsw i32 %73, %11
  %77 = add i32 %73, %29
  %78 = mul i32 %77, %8
  %79 = add i32 %39, %78, !dbg !224
  br label %85, !dbg !224

80:                                               ; preds = %95, %62
  %81 = phi float [ 0.000000e+00, %62 ], [ %96, %95 ], !dbg !225
  %82 = icmp sgt i32 %58, 0, !dbg !226
  %83 = icmp sgt i32 %63, 0
  %84 = select i1 %82, i1 %83, i1 false, !dbg !227
  br i1 %84, label %146, label %150, !dbg !227

85:                                               ; preds = %75, %114
  %86 = phi i32 [ 0, %75 ], [ %116, %114 ]
  %87 = phi float [ %74, %75 ], [ %115, %114 ]
  br i1 %66, label %88, label %114, !dbg !228

88:                                               ; preds = %85
  %89 = add i32 %86, %76
  %90 = mul i32 %89, %11
  %91 = add i32 %67, %90
  %92 = add i32 %86, %79
  %93 = mul i32 %92, %8
  %94 = add i32 %93, %54
  br i1 %69, label %99, label %118, !dbg !228

95:                                               ; preds = %114, %72
  %96 = phi float [ %74, %72 ], [ %115, %114 ], !dbg !225
  %97 = add nuw nsw i32 %73, 1, !dbg !229
  %98 = icmp eq i32 %97, %10, !dbg !230
  br i1 %98, label %80, label %72, !dbg !223, !llvm.loop !231

99:                                               ; preds = %118, %88
  %100 = phi float [ poison, %88 ], [ %142, %118 ]
  %101 = phi i32 [ 0, %88 ], [ %143, %118 ]
  %102 = phi float [ %87, %88 ], [ %142, %118 ]
  br i1 %71, label %114, label %103, !dbg !228

103:                                              ; preds = %99
  %104 = add i32 %91, %101, !dbg !233
  %105 = sext i32 %104 to i64, !dbg !234
  %106 = getelementptr inbounds float, ptr %1, i64 %105, !dbg !234
  %107 = load float, ptr %106, align 4, !dbg !234, !tbaa !76
  %108 = add i32 %94, %101, !dbg !235
  %109 = sext i32 %108 to i64, !dbg !236
  %110 = getelementptr inbounds float, ptr %2, i64 %109, !dbg !236
  %111 = load float, ptr %110, align 4, !dbg !236, !tbaa !76
  %112 = fmul contract float %107, %111, !dbg !237
  %113 = fadd contract float %102, %112, !dbg !238
  br label %114, !dbg !239

114:                                              ; preds = %103, %99, %85
  %115 = phi float [ %87, %85 ], [ %100, %99 ], [ %113, %103 ], !dbg !222
  %116 = add nuw nsw i32 %86, 1, !dbg !239
  %117 = icmp eq i32 %116, %63, !dbg !240
  br i1 %117, label %95, label %85, !dbg !224, !llvm.loop !241

118:                                              ; preds = %88, %118
  %119 = phi i32 [ %143, %118 ], [ 0, %88 ]
  %120 = phi float [ %142, %118 ], [ %87, %88 ]
  %121 = phi i32 [ %144, %118 ], [ 0, %88 ]
  %122 = add i32 %91, %119, !dbg !233
  %123 = sext i32 %122 to i64, !dbg !234
  %124 = getelementptr inbounds float, ptr %1, i64 %123, !dbg !234
  %125 = load float, ptr %124, align 4, !dbg !234, !tbaa !76
  %126 = add i32 %94, %119, !dbg !235
  %127 = sext i32 %126 to i64, !dbg !236
  %128 = getelementptr inbounds float, ptr %2, i64 %127, !dbg !236
  %129 = load float, ptr %128, align 4, !dbg !236, !tbaa !76
  %130 = fmul contract float %125, %129, !dbg !237
  %131 = fadd contract float %120, %130, !dbg !238
  %132 = or disjoint i32 %119, 1, !dbg !243
  %133 = add i32 %91, %132, !dbg !233
  %134 = sext i32 %133 to i64, !dbg !234
  %135 = getelementptr inbounds float, ptr %1, i64 %134, !dbg !234
  %136 = load float, ptr %135, align 4, !dbg !234, !tbaa !76
  %137 = add i32 %94, %132, !dbg !235
  %138 = sext i32 %137 to i64, !dbg !236
  %139 = getelementptr inbounds float, ptr %2, i64 %138, !dbg !236
  %140 = load float, ptr %139, align 4, !dbg !236, !tbaa !76
  %141 = fmul contract float %136, %140, !dbg !237
  %142 = fadd contract float %131, %141, !dbg !238
  %143 = add nuw nsw i32 %119, 2, !dbg !243
  %144 = add i32 %121, 2, !dbg !228
  %145 = icmp eq i32 %144, %70, !dbg !228
  br i1 %145, label %99, label %118, !dbg !228, !llvm.loop !244

146:                                              ; preds = %80
  %147 = add nsw i32 %48, %43
  %148 = sext i32 %147 to i64
  %149 = getelementptr inbounds float, ptr %3, i64 %148
  store float %81, ptr %149, align 4, !dbg !246, !tbaa !76
  br label %150, !dbg !247

150:                                              ; preds = %146, %80
  %151 = add nsw i32 %48, 1, !dbg !248
  %152 = icmp slt i32 %151, %26, !dbg !249
  br i1 %152, label %47, label %44, !dbg !209, !llvm.loop !250

153:                                              ; preds = %44, %22, %13
  ret void, !dbg !252
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z24execute3DconvolutionCudaPfS_S_S_iiiiiiii(ptr noundef readnone captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #0 !dbg !253 {
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !254
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !256
  %15 = mul nsw i32 %7, %14, !dbg !258
  %16 = sub nsw i32 %15, %9, !dbg !259
  %17 = mul nsw i32 %11, %16, !dbg !260
  %18 = tail call i32 @llvm.smax.i32(i32 %17, i32 0), !dbg !261
  %19 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !262
  %20 = mul nsw i32 %7, %19, !dbg !264
  %21 = sub nsw i32 %20, %9, !dbg !265
  %22 = tail call i32 @llvm.smax.i32(i32 %21, i32 0), !dbg !266
  %23 = icmp slt i32 %15, %9, !dbg !267
  %24 = sub nsw i32 %9, %15, !dbg !267
  %25 = select i1 %23, i32 %24, i32 0, !dbg !267
  %26 = sub nsw i32 %8, %25, !dbg !267
  %27 = icmp slt i32 %20, %9, !dbg !268
  %28 = sub nsw i32 %9, %20, !dbg !268
  %29 = select i1 %27, i32 %28, i32 0, !dbg !268
  %30 = sub nsw i32 %8, %29, !dbg !268
  %31 = sub nsw i32 %11, %9, !dbg !269
  %32 = icmp slt i32 %20, %31, !dbg !270
  %33 = sub nsw i32 %11, %22, !dbg !270
  %34 = select i1 %32, i32 %30, i32 %33, !dbg !270
  %35 = icmp slt i32 %15, %31, !dbg !271
  br i1 %35, label %39, label %36, !dbg !271

36:                                               ; preds = %12
  %37 = sdiv i32 %18, %11, !dbg !272
  %38 = sub nsw i32 %11, %37, !dbg !273
  br label %39, !dbg !274

39:                                               ; preds = %36, %12
  %40 = phi i32 [ %38, %36 ], [ %26, %12 ], !dbg !275
  %41 = icmp sgt i32 %10, 0, !dbg !276
  br i1 %41, label %42, label %59, !dbg !277

42:                                               ; preds = %39
  %43 = icmp sgt i32 %40, 0
  %44 = icmp sgt i32 %34, 0
  %45 = add nuw i32 %18, %22
  %46 = mul i32 %10, %13
  %47 = and i32 %34, 1
  %48 = icmp eq i32 %34, 1
  %49 = and i32 %34, 2147483646
  %50 = icmp eq i32 %47, 0
  br label %51, !dbg !277

51:                                               ; preds = %42, %74
  %52 = phi i32 [ 0, %42 ], [ %76, %74 ]
  %53 = phi float [ 0.000000e+00, %42 ], [ %75, %74 ]
  br i1 %43, label %54, label %74, !dbg !278

54:                                               ; preds = %51
  %55 = mul nsw i32 %52, %11
  %56 = add i32 %52, %46
  %57 = mul i32 %56, %8
  %58 = add i32 %25, %57, !dbg !278
  br label %64, !dbg !278

59:                                               ; preds = %74, %39
  %60 = phi float [ 0.000000e+00, %39 ], [ %75, %74 ], !dbg !279
  %61 = icmp sgt i32 %34, 0, !dbg !280
  %62 = icmp sgt i32 %40, 0
  %63 = select i1 %61, i1 %62, i1 false, !dbg !281
  br i1 %63, label %125, label %132, !dbg !281

64:                                               ; preds = %54, %93
  %65 = phi i32 [ 0, %54 ], [ %95, %93 ]
  %66 = phi float [ %53, %54 ], [ %94, %93 ]
  br i1 %44, label %67, label %93, !dbg !282

67:                                               ; preds = %64
  %68 = add i32 %65, %55
  %69 = mul i32 %68, %11
  %70 = add i32 %45, %69
  %71 = add i32 %65, %58
  %72 = mul i32 %71, %8
  %73 = add i32 %72, %29
  br i1 %48, label %78, label %97, !dbg !282

74:                                               ; preds = %93, %51
  %75 = phi float [ %53, %51 ], [ %94, %93 ], !dbg !279
  %76 = add nuw nsw i32 %52, 1, !dbg !283
  %77 = icmp eq i32 %76, %10, !dbg !276
  br i1 %77, label %59, label %51, !dbg !277, !llvm.loop !284

78:                                               ; preds = %97, %67
  %79 = phi float [ poison, %67 ], [ %121, %97 ]
  %80 = phi i32 [ 0, %67 ], [ %122, %97 ]
  %81 = phi float [ %66, %67 ], [ %121, %97 ]
  br i1 %50, label %93, label %82, !dbg !282

82:                                               ; preds = %78
  %83 = add i32 %70, %80, !dbg !286
  %84 = sext i32 %83 to i64, !dbg !287
  %85 = getelementptr inbounds float, ptr %1, i64 %84, !dbg !287
  %86 = load float, ptr %85, align 4, !dbg !287, !tbaa !76
  %87 = add i32 %73, %80, !dbg !288
  %88 = sext i32 %87 to i64, !dbg !289
  %89 = getelementptr inbounds float, ptr %2, i64 %88, !dbg !289
  %90 = load float, ptr %89, align 4, !dbg !289, !tbaa !76
  %91 = fmul contract float %86, %90, !dbg !290
  %92 = fadd contract float %81, %91, !dbg !291
  br label %93, !dbg !292

93:                                               ; preds = %82, %78, %64
  %94 = phi float [ %66, %64 ], [ %79, %78 ], [ %92, %82 ], !dbg !275
  %95 = add nuw nsw i32 %65, 1, !dbg !292
  %96 = icmp eq i32 %95, %40, !dbg !293
  br i1 %96, label %74, label %64, !dbg !278, !llvm.loop !294

97:                                               ; preds = %67, %97
  %98 = phi i32 [ %122, %97 ], [ 0, %67 ]
  %99 = phi float [ %121, %97 ], [ %66, %67 ]
  %100 = phi i32 [ %123, %97 ], [ 0, %67 ]
  %101 = add i32 %70, %98, !dbg !286
  %102 = sext i32 %101 to i64, !dbg !287
  %103 = getelementptr inbounds float, ptr %1, i64 %102, !dbg !287
  %104 = load float, ptr %103, align 4, !dbg !287, !tbaa !76
  %105 = add i32 %73, %98, !dbg !288
  %106 = sext i32 %105 to i64, !dbg !289
  %107 = getelementptr inbounds float, ptr %2, i64 %106, !dbg !289
  %108 = load float, ptr %107, align 4, !dbg !289, !tbaa !76
  %109 = fmul contract float %104, %108, !dbg !290
  %110 = fadd contract float %99, %109, !dbg !291
  %111 = or disjoint i32 %98, 1, !dbg !296
  %112 = add i32 %70, %111, !dbg !286
  %113 = sext i32 %112 to i64, !dbg !287
  %114 = getelementptr inbounds float, ptr %1, i64 %113, !dbg !287
  %115 = load float, ptr %114, align 4, !dbg !287, !tbaa !76
  %116 = add i32 %73, %111, !dbg !288
  %117 = sext i32 %116 to i64, !dbg !289
  %118 = getelementptr inbounds float, ptr %2, i64 %117, !dbg !289
  %119 = load float, ptr %118, align 4, !dbg !289, !tbaa !76
  %120 = fmul contract float %115, %119, !dbg !290
  %121 = fadd contract float %110, %120, !dbg !291
  %122 = add nuw nsw i32 %98, 2, !dbg !296
  %123 = add i32 %100, 2, !dbg !282
  %124 = icmp eq i32 %123, %49, !dbg !282
  br i1 %124, label %78, label %97, !dbg !282, !llvm.loop !297

125:                                              ; preds = %59
  %126 = mul nsw i32 %5, %13
  %127 = add i32 %126, %14
  %128 = mul i32 %127, %6
  %129 = add nsw i32 %128, %19
  %130 = sext i32 %129 to i64
  %131 = getelementptr inbounds float, ptr %3, i64 %130
  store float %60, ptr %131, align 4, !dbg !299, !tbaa !76
  br label %132, !dbg !300

132:                                              ; preds = %125, %59
  ret void, !dbg !301
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z30execute3Dconvolutiongroup2CudaPfS_S_S_iiiiiiii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8, i32 noundef %9, i32 noundef %10, i32 noundef %11) local_unnamed_addr #0 !dbg !302 {
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !303
  %14 = add i32 %4, %13, !dbg !305
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !306
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !308
  %17 = icmp slt i32 %16, %9, !dbg !310
  %18 = icmp slt i32 %15, %9, !dbg !311
  %19 = sub nsw i32 %9, %15, !dbg !311
  %20 = select i1 %18, i32 %19, i32 0, !dbg !311
  %21 = sub nsw i32 %8, %20, !dbg !311
  %22 = sub nsw i32 %9, %16, !dbg !312
  %23 = select i1 %17, i32 %22, i32 0, !dbg !312
  %24 = sub nsw i32 %8, %23, !dbg !312
  %25 = sub nsw i32 %6, %9, !dbg !313
  %26 = icmp slt i32 %16, %25, !dbg !314
  %27 = sub i32 %6, %16, !dbg !314
  %28 = add i32 %27, %9, !dbg !314
  %29 = select i1 %26, i32 %24, i32 %28, !dbg !314
  %30 = sub nsw i32 %5, %9, !dbg !315
  %31 = icmp slt i32 %15, %30, !dbg !316
  %32 = sub i32 %5, %15, !dbg !316
  %33 = add i32 %32, %9, !dbg !316
  %34 = select i1 %31, i32 %21, i32 %33, !dbg !316
  %35 = shl i32 %10, 1
  %36 = icmp slt i32 %10, %35, !dbg !317
  br i1 %36, label %37, label %61, !dbg !318

37:                                               ; preds = %12
  %38 = mul nsw i32 %7, %16, !dbg !310
  %39 = select i1 %17, i32 0, i32 %38, !dbg !310
  %40 = icmp sgt i32 %15, %9, !dbg !319
  %41 = sub nsw i32 %15, %9, !dbg !319
  %42 = mul nsw i32 %41, %5, !dbg !319
  %43 = select i1 %40, i32 %42, i32 0, !dbg !319
  %44 = icmp sgt i32 %34, 0
  %45 = icmp sgt i32 %29, 0
  %46 = add i32 %43, %39
  %47 = add i32 %14, -1
  %48 = mul i32 %10, %47
  %49 = and i32 %29, 1
  %50 = icmp eq i32 %29, 1
  %51 = and i32 %29, 2147483646
  %52 = icmp eq i32 %49, 0
  br label %53, !dbg !318

53:                                               ; preds = %37, %85
  %54 = phi i32 [ %10, %37 ], [ %87, %85 ]
  %55 = phi float [ 0.000000e+00, %37 ], [ %86, %85 ]
  br i1 %44, label %56, label %85, !dbg !320

56:                                               ; preds = %53
  %57 = mul nsw i32 %54, %5
  %58 = add i32 %48, %54
  %59 = mul i32 %58, %8
  %60 = add i32 %20, %59, !dbg !320
  br label %75, !dbg !320

61:                                               ; preds = %85, %12
  %62 = phi float [ 0.000000e+00, %12 ], [ %86, %85 ], !dbg !321
  %63 = sext i32 %14 to i64, !dbg !322
  %64 = getelementptr inbounds float, ptr %0, i64 %63, !dbg !322
  %65 = load float, ptr %64, align 4, !dbg !322, !tbaa !76
  %66 = fadd contract float %62, %65, !dbg !323
  %67 = fcmp contract olt float %66, 0.000000e+00, !dbg !324
  %68 = select i1 %67, float 0.000000e+00, float %66, !dbg !324
  %69 = mul nsw i32 %14, %5, !dbg !325
  %70 = add i32 %69, %15, !dbg !326
  %71 = mul i32 %70, %6, !dbg !326
  %72 = add nsw i32 %71, %16, !dbg !327
  %73 = sext i32 %72 to i64, !dbg !328
  %74 = getelementptr inbounds float, ptr %3, i64 %73, !dbg !328
  store float %68, ptr %74, align 4, !dbg !329, !tbaa !76
  ret void, !dbg !330

75:                                               ; preds = %56, %104
  %76 = phi i32 [ 0, %56 ], [ %106, %104 ]
  %77 = phi float [ %55, %56 ], [ %105, %104 ]
  br i1 %45, label %78, label %104, !dbg !331

78:                                               ; preds = %75
  %79 = add i32 %76, %57
  %80 = mul i32 %79, %6
  %81 = add i32 %46, %80
  %82 = add i32 %76, %60
  %83 = mul i32 %82, %8
  %84 = add i32 %83, %23
  br i1 %50, label %89, label %108, !dbg !331

85:                                               ; preds = %104, %53
  %86 = phi float [ %55, %53 ], [ %105, %104 ], !dbg !321
  %87 = add nsw i32 %54, 1, !dbg !332
  %88 = icmp eq i32 %87, %35, !dbg !317
  br i1 %88, label %61, label %53, !dbg !318, !llvm.loop !333

89:                                               ; preds = %108, %78
  %90 = phi float [ poison, %78 ], [ %132, %108 ]
  %91 = phi i32 [ 0, %78 ], [ %133, %108 ]
  %92 = phi float [ %77, %78 ], [ %132, %108 ]
  br i1 %52, label %104, label %93, !dbg !331

93:                                               ; preds = %89
  %94 = add i32 %81, %91, !dbg !335
  %95 = sext i32 %94 to i64, !dbg !336
  %96 = getelementptr inbounds float, ptr %1, i64 %95, !dbg !336
  %97 = load float, ptr %96, align 4, !dbg !336, !tbaa !76
  %98 = add i32 %84, %91, !dbg !337
  %99 = sext i32 %98 to i64, !dbg !338
  %100 = getelementptr inbounds float, ptr %2, i64 %99, !dbg !338
  %101 = load float, ptr %100, align 4, !dbg !338, !tbaa !76
  %102 = fmul contract float %97, %101, !dbg !339
  %103 = fadd contract float %92, %102, !dbg !340
  br label %104, !dbg !341

104:                                              ; preds = %93, %89, %75
  %105 = phi float [ %77, %75 ], [ %90, %89 ], [ %103, %93 ], !dbg !342
  %106 = add nuw nsw i32 %76, 1, !dbg !341
  %107 = icmp eq i32 %106, %34, !dbg !343
  br i1 %107, label %85, label %75, !dbg !320, !llvm.loop !344

108:                                              ; preds = %78, %108
  %109 = phi i32 [ %133, %108 ], [ 0, %78 ]
  %110 = phi float [ %132, %108 ], [ %77, %78 ]
  %111 = phi i32 [ %134, %108 ], [ 0, %78 ]
  %112 = add i32 %81, %109, !dbg !335
  %113 = sext i32 %112 to i64, !dbg !336
  %114 = getelementptr inbounds float, ptr %1, i64 %113, !dbg !336
  %115 = load float, ptr %114, align 4, !dbg !336, !tbaa !76
  %116 = add i32 %84, %109, !dbg !337
  %117 = sext i32 %116 to i64, !dbg !338
  %118 = getelementptr inbounds float, ptr %2, i64 %117, !dbg !338
  %119 = load float, ptr %118, align 4, !dbg !338, !tbaa !76
  %120 = fmul contract float %115, %119, !dbg !339
  %121 = fadd contract float %110, %120, !dbg !340
  %122 = or disjoint i32 %109, 1, !dbg !346
  %123 = add i32 %81, %122, !dbg !335
  %124 = sext i32 %123 to i64, !dbg !336
  %125 = getelementptr inbounds float, ptr %1, i64 %124, !dbg !336
  %126 = load float, ptr %125, align 4, !dbg !336, !tbaa !76
  %127 = add i32 %84, %122, !dbg !337
  %128 = sext i32 %127 to i64, !dbg !338
  %129 = getelementptr inbounds float, ptr %2, i64 %128, !dbg !338
  %130 = load float, ptr %129, align 4, !dbg !338, !tbaa !76
  %131 = fmul contract float %126, %130, !dbg !339
  %132 = fadd contract float %121, %131, !dbg !340
  %133 = add nuw nsw i32 %109, 2, !dbg !346
  %134 = add i32 %111, 2, !dbg !331
  %135 = icmp eq i32 %134, %51, !dbg !331
  br i1 %135, label %89, label %108, !dbg !331, !llvm.loop !347
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z22executeBnNormLayerCUDAPfS_S_ii(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !349 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !350
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !352
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !354
  %9 = mul nuw nsw i32 %7, %8, !dbg !357
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !358
  %11 = add nuw nsw i32 %9, %10, !dbg !360
  %12 = mul nsw i32 %4, %6, !dbg !361
  %13 = add nsw i32 %11, %12, !dbg !362
  %14 = sext i32 %13 to i64, !dbg !363
  %15 = getelementptr inbounds float, ptr %0, i64 %14, !dbg !363
  %16 = load float, ptr %15, align 4, !dbg !363, !tbaa !76
  %17 = zext nneg i32 %6 to i64, !dbg !364
  %18 = getelementptr inbounds nuw float, ptr %1, i64 %17, !dbg !364
  %19 = load float, ptr %18, align 4, !dbg !364, !tbaa !76
  %20 = fsub contract float %16, %19, !dbg !365
  %21 = fpext contract float %20 to double, !dbg !366
  %22 = getelementptr inbounds nuw float, ptr %2, i64 %17, !dbg !367
  %23 = load float, ptr %22, align 4, !dbg !367, !tbaa !76
  %24 = fpext contract float %23 to double, !dbg !367
  %25 = fadd contract double %24, 1.000000e-05, !dbg !368
  %26 = tail call noundef double @llvm.sqrt.f64(double %25), !dbg !369
  %27 = fdiv contract double %21, %26, !dbg !373
  %28 = fptrunc contract double %27 to float, !dbg !366
  store float %28, ptr %15, align 4, !dbg !374, !tbaa !76
  ret void, !dbg !375
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z28executeBnNormLayerCUDA_splitPfS_S_iii(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #2 !dbg !376 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !377
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !379
  %9 = mul i32 %5, %8, !dbg !381
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !382
  %11 = mul i32 %5, %10, !dbg !384
  %12 = icmp slt i32 %9, %4, !dbg !385
  %13 = icmp slt i32 %11, %4
  %14 = and i1 %12, %13, !dbg !386
  br i1 %14, label %15, label %48, !dbg !386

15:                                               ; preds = %6
  %16 = add nsw i32 %9, %5
  %17 = icmp sgt i32 %5, 0, !dbg !387
  br i1 %17, label %18, label %48, !dbg !388

18:                                               ; preds = %15
  %19 = add nsw i32 %11, %5
  %20 = mul nsw i32 %4, %7
  %21 = zext nneg i32 %7 to i64
  %22 = getelementptr inbounds nuw float, ptr %1, i64 %21
  %23 = getelementptr inbounds nuw float, ptr %2, i64 %21
  br label %24, !dbg !388

24:                                               ; preds = %18, %28
  %25 = phi i32 [ %9, %18 ], [ %29, %28 ]
  %26 = add i32 %25, %20
  %27 = mul i32 %26, %4
  br label %31, !dbg !389

28:                                               ; preds = %31
  %29 = add nsw i32 %25, 1, !dbg !390
  %30 = icmp slt i32 %29, %16, !dbg !387
  br i1 %30, label %24, label %48, !dbg !388, !llvm.loop !391

31:                                               ; preds = %24, %31
  %32 = phi i32 [ %11, %24 ], [ %46, %31 ]
  %33 = add nsw i32 %32, %27, !dbg !393
  %34 = sext i32 %33 to i64, !dbg !394
  %35 = getelementptr inbounds float, ptr %0, i64 %34, !dbg !394
  %36 = load float, ptr %35, align 4, !dbg !394, !tbaa !76
  %37 = load float, ptr %22, align 4, !dbg !395, !tbaa !76
  %38 = fsub contract float %36, %37, !dbg !396
  %39 = fpext contract float %38 to double, !dbg !397
  %40 = load float, ptr %23, align 4, !dbg !398, !tbaa !76
  %41 = fpext contract float %40 to double, !dbg !398
  %42 = fadd contract double %41, 1.000000e-05, !dbg !399
  %43 = tail call noundef double @llvm.sqrt.f64(double %42), !dbg !400
  %44 = fdiv contract double %39, %43, !dbg !402
  %45 = fptrunc contract double %44 to float, !dbg !397
  store float %45, ptr %35, align 4, !dbg !403, !tbaa !76
  %46 = add nsw i32 %32, 1, !dbg !404
  %47 = icmp slt i32 %46, %19, !dbg !405
  br i1 %47, label %31, label %28, !dbg !389, !llvm.loop !406

48:                                               ; preds = %28, %15, %6
  ret void, !dbg !408
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21executeScaleLayerCUDAPfS_S_ii(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #1 !dbg !409 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !410
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !412
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !414
  %9 = mul nuw nsw i32 %7, %8, !dbg !416
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !417
  %11 = add nuw nsw i32 %9, %10, !dbg !419
  %12 = mul nsw i32 %4, %6, !dbg !420
  %13 = add nsw i32 %11, %12, !dbg !421
  %14 = sext i32 %13 to i64, !dbg !422
  %15 = getelementptr inbounds float, ptr %0, i64 %14, !dbg !422
  %16 = load float, ptr %15, align 4, !dbg !422, !tbaa !76
  %17 = zext nneg i32 %6 to i64, !dbg !423
  %18 = getelementptr inbounds nuw float, ptr %1, i64 %17, !dbg !423
  %19 = load float, ptr %18, align 4, !dbg !423, !tbaa !76
  %20 = fmul contract float %16, %19, !dbg !424
  %21 = getelementptr inbounds nuw float, ptr %2, i64 %17, !dbg !425
  %22 = load float, ptr %21, align 4, !dbg !425, !tbaa !76
  %23 = fadd contract float %20, %22, !dbg !426
  store float %23, ptr %15, align 4, !dbg !427, !tbaa !76
  ret void, !dbg !428
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z27executeScaleLayerCUDA_splitPfS_S_iii(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !429 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !430
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !432
  %9 = mul i32 %5, %8, !dbg !434
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !435
  %11 = mul i32 %5, %10, !dbg !437
  %12 = icmp slt i32 %9, %4, !dbg !438
  %13 = icmp slt i32 %11, %4
  %14 = and i1 %12, %13, !dbg !439
  br i1 %14, label %15, label %43, !dbg !439

15:                                               ; preds = %6
  %16 = add nsw i32 %9, %5
  %17 = icmp sgt i32 %5, 0, !dbg !440
  br i1 %17, label %18, label %43, !dbg !441

18:                                               ; preds = %15
  %19 = add nsw i32 %11, %5
  %20 = mul nsw i32 %4, %7
  %21 = zext nneg i32 %7 to i64
  %22 = getelementptr inbounds nuw float, ptr %1, i64 %21
  %23 = getelementptr inbounds nuw float, ptr %2, i64 %21
  br label %24, !dbg !441

24:                                               ; preds = %18, %28
  %25 = phi i32 [ %9, %18 ], [ %29, %28 ]
  %26 = add i32 %25, %20
  %27 = mul i32 %26, %4
  br label %31, !dbg !442

28:                                               ; preds = %31
  %29 = add nsw i32 %25, 1, !dbg !443
  %30 = icmp slt i32 %29, %16, !dbg !440
  br i1 %30, label %24, label %43, !dbg !441, !llvm.loop !444

31:                                               ; preds = %24, %31
  %32 = phi i32 [ %11, %24 ], [ %41, %31 ]
  %33 = add nsw i32 %32, %27, !dbg !446
  %34 = sext i32 %33 to i64, !dbg !447
  %35 = getelementptr inbounds float, ptr %0, i64 %34, !dbg !447
  %36 = load float, ptr %35, align 4, !dbg !447, !tbaa !76
  %37 = load float, ptr %22, align 4, !dbg !448, !tbaa !76
  %38 = fmul contract float %36, %37, !dbg !449
  %39 = load float, ptr %23, align 4, !dbg !450, !tbaa !76
  %40 = fadd contract float %38, %39, !dbg !451
  store float %40, ptr %35, align 4, !dbg !452, !tbaa !76
  %41 = add nsw i32 %32, 1, !dbg !453
  %42 = icmp slt i32 %41, %19, !dbg !454
  br i1 %42, label %31, label %28, !dbg !442, !llvm.loop !455

43:                                               ; preds = %28, %15, %6
  ret void, !dbg !457
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z23executeEltWiseLayerCUDAPfS_S_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3) local_unnamed_addr #1 !dbg !458 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !459
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !461
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !463
  %8 = mul i32 %7, %5, !dbg !466
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !467
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !469
  %11 = add i32 %8, %9, !dbg !471
  %12 = mul i32 %11, %6, !dbg !471
  %13 = add i32 %12, %10, !dbg !471
  %14 = sext i32 %13 to i64, !dbg !472
  %15 = getelementptr inbounds float, ptr %0, i64 %14, !dbg !472
  %16 = load float, ptr %15, align 4, !dbg !472, !tbaa !76
  %17 = getelementptr inbounds float, ptr %1, i64 %14, !dbg !473
  %18 = load float, ptr %17, align 4, !dbg !473, !tbaa !76
  %19 = fadd contract float %16, %18, !dbg !474
  %20 = getelementptr inbounds float, ptr %2, i64 %14, !dbg !475
  store float %19, ptr %20, align 4, !dbg !476, !tbaa !76
  ret void, !dbg !477
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z29executeEltWiseLayerCUDA_splitPfS_S_ii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3, i32 noundef %4) local_unnamed_addr #0 !dbg !478 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !479
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !481
  %8 = mul i32 %4, %7, !dbg !483
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !484
  %10 = mul i32 %4, %9, !dbg !486
  %11 = icmp slt i32 %8, %3, !dbg !487
  %12 = icmp slt i32 %10, %3
  %13 = and i1 %11, %12, !dbg !488
  br i1 %13, label %14, label %39, !dbg !488

14:                                               ; preds = %5
  %15 = add nsw i32 %8, %4
  %16 = icmp sgt i32 %4, 0, !dbg !489
  br i1 %16, label %17, label %39, !dbg !490

17:                                               ; preds = %14
  %18 = add nsw i32 %10, %4
  %19 = mul nsw i32 %3, %6
  br label %20, !dbg !490

20:                                               ; preds = %17, %24
  %21 = phi i32 [ %8, %17 ], [ %25, %24 ]
  %22 = add i32 %21, %19
  %23 = mul i32 %22, %3
  br label %27, !dbg !491

24:                                               ; preds = %27
  %25 = add nsw i32 %21, 1, !dbg !492
  %26 = icmp slt i32 %25, %15, !dbg !489
  br i1 %26, label %20, label %39, !dbg !490, !llvm.loop !493

27:                                               ; preds = %20, %27
  %28 = phi i32 [ %10, %20 ], [ %37, %27 ]
  %29 = add nsw i32 %28, %23, !dbg !495
  %30 = sext i32 %29 to i64, !dbg !496
  %31 = getelementptr inbounds float, ptr %0, i64 %30, !dbg !496
  %32 = load float, ptr %31, align 4, !dbg !496, !tbaa !76
  %33 = getelementptr inbounds float, ptr %1, i64 %30, !dbg !497
  %34 = load float, ptr %33, align 4, !dbg !497, !tbaa !76
  %35 = fadd contract float %32, %34, !dbg !498
  %36 = getelementptr inbounds float, ptr %2, i64 %30, !dbg !499
  store float %35, ptr %36, align 4, !dbg !500, !tbaa !76
  %37 = add nsw i32 %28, 1, !dbg !501
  %38 = icmp slt i32 %37, %18, !dbg !502
  br i1 %38, label %27, label %24, !dbg !491, !llvm.loop !503

39:                                               ; preds = %24, %14, %5
  ret void, !dbg !505
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z20executeReLULayerCUDAPfi(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #1 !dbg !506 {
  %3 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !507
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !509
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !511
  %6 = mul i32 %5, %3, !dbg !513
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !514
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !516
  %9 = add i32 %6, %7, !dbg !518
  %10 = mul i32 %9, %4, !dbg !518
  %11 = add i32 %10, %8, !dbg !518
  %12 = sext i32 %11 to i64, !dbg !519
  %13 = getelementptr inbounds float, ptr %0, i64 %12, !dbg !519
  %14 = load float, ptr %13, align 4, !dbg !519, !tbaa !76
  %15 = fcmp contract olt float %14, 0.000000e+00, !dbg !520
  br i1 %15, label %16, label %17, !dbg !520

16:                                               ; preds = %2
  store float 0.000000e+00, ptr %13, align 4, !dbg !521, !tbaa !76
  br label %17, !dbg !522

17:                                               ; preds = %16, %2
  ret void, !dbg !523
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z26executeReLULayerCUDA_splitPfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !524 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !525
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !527
  %6 = mul i32 %2, %5, !dbg !529
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !530
  %8 = mul i32 %2, %7, !dbg !532
  %9 = icmp slt i32 %6, %1, !dbg !533
  %10 = icmp slt i32 %8, %1
  %11 = and i1 %9, %10, !dbg !534
  br i1 %11, label %12, label %36, !dbg !534

12:                                               ; preds = %3
  %13 = add nsw i32 %6, %2
  %14 = icmp sgt i32 %2, 0, !dbg !535
  br i1 %14, label %15, label %36, !dbg !536

15:                                               ; preds = %12
  %16 = add nsw i32 %8, %2
  %17 = mul nsw i32 %1, %4
  br label %18, !dbg !536

18:                                               ; preds = %15, %22
  %19 = phi i32 [ %6, %15 ], [ %23, %22 ]
  %20 = add i32 %19, %17
  %21 = mul i32 %20, %1
  br label %25, !dbg !537

22:                                               ; preds = %33
  %23 = add nsw i32 %19, 1, !dbg !538
  %24 = icmp slt i32 %23, %13, !dbg !535
  br i1 %24, label %18, label %36, !dbg !536, !llvm.loop !539

25:                                               ; preds = %18, %33
  %26 = phi i32 [ %8, %18 ], [ %34, %33 ]
  %27 = add nsw i32 %26, %21, !dbg !541
  %28 = sext i32 %27 to i64, !dbg !542
  %29 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !542
  %30 = load float, ptr %29, align 4, !dbg !542, !tbaa !76
  %31 = fcmp contract olt float %30, 0.000000e+00, !dbg !543
  br i1 %31, label %32, label %33, !dbg !543

32:                                               ; preds = %25
  store float 0.000000e+00, ptr %29, align 4, !dbg !544, !tbaa !76
  br label %33, !dbg !545

33:                                               ; preds = %25, %32
  %34 = add nsw i32 %26, 1, !dbg !546
  %35 = icmp slt i32 %34, %16, !dbg !547
  br i1 %35, label %25, label %22, !dbg !537, !llvm.loop !548

36:                                               ; preds = %22, %12, %3
  ret void, !dbg !550
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18executeFCLayerCUDAPfS_S_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3) local_unnamed_addr #0 !dbg !551 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !552
  %6 = mul nsw i32 %3, %5, !dbg !554
  %7 = icmp sgt i32 %3, 0, !dbg !555
  br i1 %7, label %8, label %28, !dbg !556

8:                                                ; preds = %4
  %9 = and i32 %3, 1, !dbg !556
  %10 = icmp eq i32 %3, 1, !dbg !556
  br i1 %10, label %13, label %11, !dbg !556

11:                                               ; preds = %8
  %12 = and i32 %3, 2147483646, !dbg !556
  br label %32, !dbg !556

13:                                               ; preds = %32, %8
  %14 = phi float [ poison, %8 ], [ %54, %32 ]
  %15 = phi i32 [ 0, %8 ], [ %55, %32 ]
  %16 = phi float [ 0.000000e+00, %8 ], [ %54, %32 ]
  %17 = icmp eq i32 %9, 0, !dbg !556
  br i1 %17, label %28, label %18, !dbg !556

18:                                               ; preds = %13
  %19 = zext nneg i32 %15 to i64, !dbg !557
  %20 = getelementptr inbounds nuw float, ptr %0, i64 %19, !dbg !557
  %21 = load float, ptr %20, align 4, !dbg !557, !tbaa !76
  %22 = add nuw nsw i32 %15, %6, !dbg !558
  %23 = zext nneg i32 %22 to i64, !dbg !559
  %24 = getelementptr inbounds nuw float, ptr %1, i64 %23, !dbg !559
  %25 = load float, ptr %24, align 4, !dbg !559, !tbaa !76
  %26 = fmul contract float %21, %25, !dbg !560
  %27 = fadd contract float %16, %26, !dbg !561
  br label %28, !dbg !562

28:                                               ; preds = %18, %13, %4
  %29 = phi float [ 0.000000e+00, %4 ], [ %14, %13 ], [ %27, %18 ], !dbg !563
  %30 = zext nneg i32 %5 to i64, !dbg !562
  %31 = getelementptr inbounds nuw float, ptr %2, i64 %30, !dbg !562
  store float %29, ptr %31, align 4, !dbg !564, !tbaa !76
  ret void, !dbg !565

32:                                               ; preds = %32, %11
  %33 = phi i32 [ 0, %11 ], [ %55, %32 ]
  %34 = phi float [ 0.000000e+00, %11 ], [ %54, %32 ]
  %35 = phi i32 [ 0, %11 ], [ %56, %32 ]
  %36 = zext nneg i32 %33 to i64, !dbg !557
  %37 = getelementptr inbounds nuw float, ptr %0, i64 %36, !dbg !557
  %38 = load float, ptr %37, align 4, !dbg !557, !tbaa !76
  %39 = add nuw nsw i32 %33, %6, !dbg !558
  %40 = zext nneg i32 %39 to i64, !dbg !559
  %41 = getelementptr inbounds nuw float, ptr %1, i64 %40, !dbg !559
  %42 = load float, ptr %41, align 4, !dbg !559, !tbaa !76
  %43 = fmul contract float %38, %42, !dbg !560
  %44 = fadd contract float %34, %43, !dbg !561
  %45 = or disjoint i32 %33, 1, !dbg !566
  %46 = zext nneg i32 %45 to i64, !dbg !557
  %47 = getelementptr inbounds nuw float, ptr %0, i64 %46, !dbg !557
  %48 = load float, ptr %47, align 4, !dbg !557, !tbaa !76
  %49 = add nuw nsw i32 %45, %6, !dbg !558
  %50 = zext nneg i32 %49 to i64, !dbg !559
  %51 = getelementptr inbounds nuw float, ptr %1, i64 %50, !dbg !559
  %52 = load float, ptr %51, align 4, !dbg !559, !tbaa !76
  %53 = fmul contract float %48, %52, !dbg !560
  %54 = fadd contract float %44, %53, !dbg !561
  %55 = add nuw nsw i32 %33, 2, !dbg !566
  %56 = add i32 %35, 2, !dbg !556
  %57 = icmp eq i32 %56, %12, !dbg !556
  br i1 %57, label %13, label %32, !dbg !556, !llvm.loop !567
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22}
!llvm.ident = !{!23, !24}
!nvvmir.version = !{!25}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "resnet_host.cu", directory: "/home/john/nvidia/Tango/GPU/ResNet")
!8 = !{ptr @_Z21executeFirstLayerCUDAPfS_S_S_iiiiiii}
!9 = !{ptr @_Z18poolingAverageCUDAPfS_iiiiiiii}
!10 = !{ptr @_Z18executepoolingCudaPfS_iiiiiiiii}
!11 = !{ptr @_Z30execute3DconvolutionCuda_splitPfS_S_S_iiiiiiiii}
!12 = !{ptr @_Z24execute3DconvolutionCudaPfS_S_S_iiiiiiii}
!13 = !{ptr @_Z30execute3Dconvolutiongroup2CudaPfS_S_S_iiiiiiii}
!14 = !{ptr @_Z22executeBnNormLayerCUDAPfS_S_ii}
!15 = !{ptr @_Z28executeBnNormLayerCUDA_splitPfS_S_iii}
!16 = !{ptr @_Z21executeScaleLayerCUDAPfS_S_ii}
!17 = !{ptr @_Z27executeScaleLayerCUDA_splitPfS_S_iii}
!18 = !{ptr @_Z23executeEltWiseLayerCUDAPfS_S_i}
!19 = !{ptr @_Z29executeEltWiseLayerCUDA_splitPfS_S_ii}
!20 = !{ptr @_Z20executeReLULayerCUDAPfi}
!21 = !{ptr @_Z26executeReLULayerCUDA_splitPfii}
!22 = !{ptr @_Z18executeFCLayerCUDAPfS_S_i}
!23 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!24 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!25 = !{i32 2, i32 0}
!26 = distinct !DISubprogram(name: "executeFirstLayerCUDA", scope: !27, file: !27, line: 427, type: !28, scopeLine: 428, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!27 = !DIFile(filename: "./rn_kernel.cu", directory: "/home/john/nvidia/Tango/GPU/ResNet")
!28 = !DISubroutineType(types: !29)
!29 = !{}
!30 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !33)
!31 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !32, file: !32, line: 66, type: !28, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!33 = distinct !DILocation(line: 430, column: 15, scope: !26)
!34 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !32, file: !32, line: 53, type: !28, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 431, column: 17, scope: !26)
!37 = !DILocation(line: 431, column: 29, scope: !26)
!38 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !40)
!39 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !32, file: !32, line: 54, type: !28, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!40 = distinct !DILocation(line: 432, column: 17, scope: !26)
!41 = !DILocation(line: 432, column: 29, scope: !26)
!42 = !DILocation(line: 439, column: 29, scope: !26)
!43 = !DILocation(line: 439, column: 41, scope: !26)
!44 = !DILocation(line: 442, column: 31, scope: !26)
!45 = !DILocation(line: 442, column: 4, scope: !26)
!46 = !DILocation(line: 445, column: 24, scope: !26)
!47 = !DILocation(line: 445, column: 38, scope: !26)
!48 = !DILocation(line: 445, column: 44, scope: !26)
!49 = !DILocation(line: 446, column: 17, scope: !26)
!50 = !DILocation(line: 447, column: 5, scope: !26)
!51 = !DILocation(line: 442, column: 54, scope: !26)
!52 = distinct !{!52, !45, !53, !54}
!53 = !DILocation(line: 496, column: 4, scope: !26)
!54 = !{!"llvm.loop.mustprogress"}
!55 = !DILocation(line: 449, column: 23, scope: !26)
!56 = !DILocation(line: 449, column: 37, scope: !26)
!57 = !DILocation(line: 449, column: 17, scope: !26)
!58 = !DILocation(line: 450, column: 15, scope: !26)
!59 = !DILocation(line: 463, column: 30, scope: !26)
!60 = !DILocation(line: 470, column: 15, scope: !26)
!61 = !DILocation(line: 472, column: 34, scope: !26)
!62 = !DILocation(line: 472, column: 25, scope: !26)
!63 = !DILocation(line: 473, column: 6, scope: !26)
!64 = !DILocation(line: 0, scope: !26)
!65 = !DILocation(line: 475, column: 13, scope: !26)
!66 = !DILocation(line: 477, column: 37, scope: !26)
!67 = !DILocation(line: 477, column: 26, scope: !26)
!68 = !DILocation(line: 478, column: 6, scope: !26)
!69 = !DILocation(line: 480, column: 23, scope: !26)
!70 = !DILocation(line: 480, column: 6, scope: !26)
!71 = !DILocation(line: 482, column: 7, scope: !26)
!72 = !DILocation(line: 452, column: 14, scope: !26)
!73 = !DILocation(line: 489, column: 68, scope: !26)
!74 = !DILocation(line: 489, column: 6, scope: !26)
!75 = !DILocation(line: 489, column: 75, scope: !26)
!76 = !{!77, !77, i64 0}
!77 = !{!"float", !78, i64 0}
!78 = !{!"omnipotent char", !79, i64 0}
!79 = !{!"Simple C++ TBAA"}
!80 = !DILocation(line: 447, column: 55, scope: !26)
!81 = !DILocation(line: 447, column: 32, scope: !26)
!82 = distinct !{!82, !50, !83, !54}
!83 = !DILocation(line: 495, column: 5, scope: !26)
!84 = !DILocation(line: 480, column: 33, scope: !26)
!85 = distinct !{!85, !70, !86, !54}
!86 = !DILocation(line: 488, column: 6, scope: !26)
!87 = !DILocation(line: 484, column: 61, scope: !26)
!88 = !DILocation(line: 484, column: 76, scope: !26)
!89 = !DILocation(line: 484, column: 28, scope: !26)
!90 = !DILocation(line: 484, column: 155, scope: !26)
!91 = !DILocation(line: 484, column: 94, scope: !26)
!92 = !DILocation(line: 484, column: 92, scope: !26)
!93 = !DILocation(line: 485, column: 65, scope: !26)
!94 = !DILocation(line: 485, column: 13, scope: !26)
!95 = !DILocation(line: 485, column: 145, scope: !26)
!96 = !DILocation(line: 485, column: 80, scope: !26)
!97 = !DILocation(line: 485, column: 78, scope: !26)
!98 = !DILocation(line: 485, column: 10, scope: !26)
!99 = !DILocation(line: 486, column: 65, scope: !26)
!100 = !DILocation(line: 486, column: 13, scope: !26)
!101 = !DILocation(line: 486, column: 146, scope: !26)
!102 = !DILocation(line: 486, column: 80, scope: !26)
!103 = !DILocation(line: 486, column: 78, scope: !26)
!104 = !DILocation(line: 486, column: 10, scope: !26)
!105 = !DILocation(line: 484, column: 16, scope: !26)
!106 = !DILocation(line: 482, column: 34, scope: !26)
!107 = !DILocation(line: 482, column: 24, scope: !26)
!108 = distinct !{!108, !71, !109, !54}
!109 = !DILocation(line: 487, column: 7, scope: !26)
!110 = !DILocation(line: 499, column: 1, scope: !26)
!111 = distinct !DISubprogram(name: "poolingAverageCUDA", scope: !27, file: !27, line: 500, type: !28, scopeLine: 501, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!112 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !113)
!113 = distinct !DILocation(line: 506, column: 16, scope: !111)
!114 = !DILocation(line: 519, column: 23, scope: !111)
!115 = !DILocation(line: 519, column: 6, scope: !111)
!116 = !DILocation(line: 510, column: 63, scope: !111)
!117 = !DILocation(line: 517, column: 50, scope: !111)
!118 = !DILocation(line: 510, column: 68, scope: !111)
!119 = !DILocation(line: 511, column: 17, scope: !111)
!120 = !DILocation(line: 521, column: 7, scope: !111)
!121 = !DILocation(line: 502, column: 8, scope: !111)
!122 = !DILocation(line: 527, column: 43, scope: !111)
!123 = !DILocation(line: 527, column: 37, scope: !111)
!124 = !DILocation(line: 527, column: 36, scope: !111)
!125 = !DILocation(line: 527, column: 6, scope: !111)
!126 = !DILocation(line: 527, column: 30, scope: !111)
!127 = !DILocation(line: 536, column: 1, scope: !111)
!128 = !DILocation(line: 523, column: 78, scope: !111)
!129 = !DILocation(line: 523, column: 15, scope: !111)
!130 = !DILocation(line: 523, column: 12, scope: !111)
!131 = !DILocation(line: 521, column: 34, scope: !111)
!132 = distinct !{!132, !133}
!133 = !{!"llvm.loop.unroll.disable"}
!134 = !DILocation(line: 519, column: 33, scope: !111)
!135 = distinct !{!135, !115, !136, !54}
!136 = !DILocation(line: 526, column: 6, scope: !111)
!137 = distinct !{!137, !120, !138, !54}
!138 = !DILocation(line: 525, column: 7, scope: !111)
!139 = distinct !DISubprogram(name: "executepoolingCuda", scope: !27, file: !27, line: 538, type: !28, scopeLine: 539, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!140 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !141)
!141 = distinct !DILocation(line: 542, column: 22, scope: !139)
!142 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !143)
!143 = distinct !DILocation(line: 543, column: 17, scope: !139)
!144 = !DILocation(line: 543, column: 29, scope: !139)
!145 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !146)
!146 = distinct !DILocation(line: 544, column: 17, scope: !139)
!147 = !DILocation(line: 544, column: 29, scope: !139)
!148 = !DILocation(line: 548, column: 15, scope: !139)
!149 = !DILocation(line: 548, column: 24, scope: !139)
!150 = !DILocation(line: 550, column: 32, scope: !139)
!151 = !DILocation(line: 550, column: 4, scope: !139)
!152 = !DILocation(line: 552, column: 49, scope: !139)
!153 = !DILocation(line: 552, column: 63, scope: !139)
!154 = !DILocation(line: 552, column: 68, scope: !139)
!155 = !DILocation(line: 553, column: 17, scope: !139)
!156 = !DILocation(line: 555, column: 5, scope: !139)
!157 = !DILocation(line: 550, column: 54, scope: !139)
!158 = distinct !{!158, !151, !159, !54}
!159 = !DILocation(line: 596, column: 4, scope: !139)
!160 = !DILocation(line: 558, column: 18, scope: !139)
!161 = !DILocation(line: 558, column: 32, scope: !139)
!162 = !DILocation(line: 559, column: 50, scope: !139)
!163 = !DILocation(line: 561, column: 13, scope: !139)
!164 = !DILocation(line: 571, column: 48, scope: !139)
!165 = !DILocation(line: 577, column: 48, scope: !139)
!166 = !DILocation(line: 579, column: 32, scope: !139)
!167 = !DILocation(line: 579, column: 21, scope: !139)
!168 = !DILocation(line: 582, column: 6, scope: !139)
!169 = !DILocation(line: 0, scope: !139)
!170 = !DILocation(line: 583, column: 23, scope: !139)
!171 = !DILocation(line: 583, column: 6, scope: !139)
!172 = !DILocation(line: 585, column: 7, scope: !139)
!173 = !DILocation(line: 540, column: 8, scope: !139)
!174 = !DILocation(line: 593, column: 56, scope: !139)
!175 = !DILocation(line: 593, column: 6, scope: !139)
!176 = !DILocation(line: 593, column: 63, scope: !139)
!177 = !DILocation(line: 555, column: 57, scope: !139)
!178 = !DILocation(line: 555, column: 33, scope: !139)
!179 = distinct !{!179, !156, !180, !54}
!180 = !DILocation(line: 595, column: 5, scope: !139)
!181 = !DILocation(line: 587, column: 82, scope: !139)
!182 = !DILocation(line: 587, column: 19, scope: !139)
!183 = !DILocation(line: 587, column: 15, scope: !139)
!184 = !DILocation(line: 585, column: 34, scope: !139)
!185 = distinct !{!185, !133}
!186 = !DILocation(line: 583, column: 33, scope: !139)
!187 = distinct !{!187, !171, !188, !54}
!188 = !DILocation(line: 592, column: 6, scope: !139)
!189 = distinct !{!189, !172, !190, !54}
!190 = !DILocation(line: 591, column: 7, scope: !139)
!191 = !DILocation(line: 599, column: 1, scope: !139)
!192 = distinct !DISubprogram(name: "execute3DconvolutionCuda_split", scope: !27, file: !27, line: 601, type: !28, scopeLine: 602, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!193 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !194)
!194 = distinct !DILocation(line: 607, column: 32, scope: !192)
!195 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !196)
!196 = distinct !DILocation(line: 608, column: 18, scope: !192)
!197 = !DILocation(line: 608, column: 29, scope: !192)
!198 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !199)
!199 = distinct !DILocation(line: 609, column: 18, scope: !192)
!200 = !DILocation(line: 609, column: 29, scope: !192)
!201 = !DILocation(line: 610, column: 15, scope: !192)
!202 = !DILocation(line: 610, column: 20, scope: !192)
!203 = !DILocation(line: 613, column: 31, scope: !192)
!204 = !DILocation(line: 613, column: 4, scope: !192)
!205 = !DILocation(line: 616, column: 21, scope: !192)
!206 = !DILocation(line: 616, column: 35, scope: !192)
!207 = !DILocation(line: 616, column: 41, scope: !192)
!208 = !DILocation(line: 617, column: 17, scope: !192)
!209 = !DILocation(line: 619, column: 5, scope: !192)
!210 = !DILocation(line: 613, column: 57, scope: !192)
!211 = distinct !{!211, !204, !212, !54}
!212 = !DILocation(line: 666, column: 4, scope: !192)
!213 = !DILocation(line: 621, column: 19, scope: !192)
!214 = !DILocation(line: 621, column: 33, scope: !192)
!215 = !DILocation(line: 622, column: 15, scope: !192)
!216 = !DILocation(line: 634, column: 30, scope: !192)
!217 = !DILocation(line: 641, column: 28, scope: !192)
!218 = !DILocation(line: 646, column: 28, scope: !192)
!219 = !DILocation(line: 648, column: 33, scope: !192)
!220 = !DILocation(line: 648, column: 22, scope: !192)
!221 = !DILocation(line: 649, column: 6, scope: !192)
!222 = !DILocation(line: 0, scope: !192)
!223 = !DILocation(line: 651, column: 6, scope: !192)
!224 = !DILocation(line: 653, column: 7, scope: !192)
!225 = !DILocation(line: 603, column: 8, scope: !192)
!226 = !DILocation(line: 661, column: 15, scope: !192)
!227 = !DILocation(line: 661, column: 19, scope: !192)
!228 = !DILocation(line: 655, column: 8, scope: !192)
!229 = !DILocation(line: 651, column: 55, scope: !192)
!230 = !DILocation(line: 651, column: 34, scope: !192)
!231 = distinct !{!231, !223, !232, !54}
!232 = !DILocation(line: 660, column: 6, scope: !192)
!233 = !DILocation(line: 657, column: 84, scope: !192)
!234 = !DILocation(line: 657, column: 22, scope: !192)
!235 = !DILocation(line: 657, column: 203, scope: !192)
!236 = !DILocation(line: 657, column: 99, scope: !192)
!237 = !DILocation(line: 657, column: 97, scope: !192)
!238 = !DILocation(line: 657, column: 17, scope: !192)
!239 = !DILocation(line: 653, column: 34, scope: !192)
!240 = !DILocation(line: 653, column: 23, scope: !192)
!241 = distinct !{!241, !224, !242, !54}
!242 = !DILocation(line: 659, column: 7, scope: !192)
!243 = !DILocation(line: 655, column: 35, scope: !192)
!244 = distinct !{!244, !228, !245, !54}
!245 = !DILocation(line: 658, column: 8, scope: !192)
!246 = !DILocation(line: 662, column: 55, scope: !192)
!247 = !DILocation(line: 662, column: 7, scope: !192)
!248 = !DILocation(line: 619, column: 56, scope: !192)
!249 = !DILocation(line: 619, column: 32, scope: !192)
!250 = distinct !{!250, !209, !251, !54}
!251 = !DILocation(line: 665, column: 5, scope: !192)
!252 = !DILocation(line: 670, column: 1, scope: !192)
!253 = distinct !DISubprogram(name: "execute3DconvolutionCuda", scope: !27, file: !27, line: 671, type: !28, scopeLine: 672, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!254 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !255)
!255 = distinct !DILocation(line: 677, column: 30, scope: !253)
!256 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !257)
!257 = distinct !DILocation(line: 681, column: 35, scope: !253)
!258 = !DILocation(line: 685, column: 21, scope: !253)
!259 = !DILocation(line: 685, column: 35, scope: !253)
!260 = !DILocation(line: 685, column: 41, scope: !253)
!261 = !DILocation(line: 686, column: 17, scope: !253)
!262 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !263)
!263 = distinct !DILocation(line: 688, column: 15, scope: !253)
!264 = !DILocation(line: 691, column: 19, scope: !253)
!265 = !DILocation(line: 691, column: 33, scope: !253)
!266 = !DILocation(line: 692, column: 15, scope: !253)
!267 = !DILocation(line: 698, column: 26, scope: !253)
!268 = !DILocation(line: 704, column: 30, scope: !253)
!269 = !DILocation(line: 711, column: 38, scope: !253)
!270 = !DILocation(line: 711, column: 28, scope: !253)
!271 = !DILocation(line: 716, column: 28, scope: !253)
!272 = !DILocation(line: 718, column: 33, scope: !253)
!273 = !DILocation(line: 718, column: 22, scope: !253)
!274 = !DILocation(line: 719, column: 6, scope: !253)
!275 = !DILocation(line: 0, scope: !253)
!276 = !DILocation(line: 721, column: 34, scope: !253)
!277 = !DILocation(line: 721, column: 6, scope: !253)
!278 = !DILocation(line: 723, column: 7, scope: !253)
!279 = !DILocation(line: 673, column: 8, scope: !253)
!280 = !DILocation(line: 731, column: 15, scope: !253)
!281 = !DILocation(line: 731, column: 19, scope: !253)
!282 = !DILocation(line: 725, column: 8, scope: !253)
!283 = !DILocation(line: 721, column: 55, scope: !253)
!284 = distinct !{!284, !277, !285, !54}
!285 = !DILocation(line: 730, column: 6, scope: !253)
!286 = !DILocation(line: 727, column: 84, scope: !253)
!287 = !DILocation(line: 727, column: 22, scope: !253)
!288 = !DILocation(line: 727, column: 203, scope: !253)
!289 = !DILocation(line: 727, column: 99, scope: !253)
!290 = !DILocation(line: 727, column: 97, scope: !253)
!291 = !DILocation(line: 727, column: 17, scope: !253)
!292 = !DILocation(line: 723, column: 34, scope: !253)
!293 = !DILocation(line: 723, column: 23, scope: !253)
!294 = distinct !{!294, !278, !295, !54}
!295 = !DILocation(line: 729, column: 7, scope: !253)
!296 = !DILocation(line: 725, column: 35, scope: !253)
!297 = distinct !{!297, !282, !298, !54}
!298 = !DILocation(line: 728, column: 8, scope: !253)
!299 = !DILocation(line: 732, column: 55, scope: !253)
!300 = !DILocation(line: 732, column: 7, scope: !253)
!301 = !DILocation(line: 738, column: 1, scope: !253)
!302 = distinct !DISubprogram(name: "execute3Dconvolutiongroup2Cuda", scope: !27, file: !27, line: 739, type: !28, scopeLine: 740, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!303 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !304)
!304 = distinct !DILocation(line: 746, column: 17, scope: !302)
!305 = !DILocation(line: 746, column: 28, scope: !302)
!306 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !307)
!307 = distinct !DILocation(line: 750, column: 43, scope: !302)
!308 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !309)
!309 = distinct !DILocation(line: 756, column: 16, scope: !302)
!310 = !DILocation(line: 759, column: 14, scope: !302)
!311 = !DILocation(line: 765, column: 15, scope: !302)
!312 = !DILocation(line: 771, column: 15, scope: !302)
!313 = !DILocation(line: 777, column: 20, scope: !302)
!314 = !DILocation(line: 777, column: 14, scope: !302)
!315 = !DILocation(line: 780, column: 20, scope: !302)
!316 = !DILocation(line: 780, column: 14, scope: !302)
!317 = !DILocation(line: 782, column: 45, scope: !302)
!318 = !DILocation(line: 782, column: 7, scope: !302)
!319 = !DILocation(line: 754, column: 13, scope: !302)
!320 = !DILocation(line: 784, column: 8, scope: !302)
!321 = !DILocation(line: 741, column: 8, scope: !302)
!322 = !DILocation(line: 792, column: 18, scope: !302)
!323 = !DILocation(line: 792, column: 15, scope: !302)
!324 = !DILocation(line: 793, column: 18, scope: !302)
!325 = !DILocation(line: 795, column: 32, scope: !302)
!326 = !DILocation(line: 795, column: 39, scope: !302)
!327 = !DILocation(line: 795, column: 48, scope: !302)
!328 = !DILocation(line: 795, column: 7, scope: !302)
!329 = !DILocation(line: 795, column: 55, scope: !302)
!330 = !DILocation(line: 802, column: 1, scope: !302)
!331 = !DILocation(line: 786, column: 9, scope: !302)
!332 = !DILocation(line: 782, column: 73, scope: !302)
!333 = distinct !{!333, !318, !334, !54}
!334 = !DILocation(line: 791, column: 7, scope: !302)
!335 = !DILocation(line: 788, column: 77, scope: !302)
!336 = !DILocation(line: 788, column: 24, scope: !302)
!337 = !DILocation(line: 788, column: 208, scope: !302)
!338 = !DILocation(line: 788, column: 92, scope: !302)
!339 = !DILocation(line: 788, column: 90, scope: !302)
!340 = !DILocation(line: 788, column: 18, scope: !302)
!341 = !DILocation(line: 784, column: 35, scope: !302)
!342 = !DILocation(line: 0, scope: !302)
!343 = !DILocation(line: 784, column: 24, scope: !302)
!344 = distinct !{!344, !320, !345, !54}
!345 = !DILocation(line: 790, column: 8, scope: !302)
!346 = !DILocation(line: 786, column: 36, scope: !302)
!347 = distinct !{!347, !331, !348, !54}
!348 = !DILocation(line: 789, column: 9, scope: !302)
!349 = distinct !DISubprogram(name: "executeBnNormLayerCUDA", scope: !27, file: !27, line: 803, type: !28, scopeLine: 804, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!350 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !351)
!351 = distinct !DILocation(line: 805, column: 25, scope: !349)
!352 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !353)
!353 = distinct !DILocation(line: 808, column: 28, scope: !349)
!354 = !DILocation(line: 79, column: 3, scope: !355, inlinedAt: !356)
!355 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !32, file: !32, line: 79, type: !28, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!356 = distinct !DILocation(line: 808, column: 42, scope: !349)
!357 = !DILocation(line: 808, column: 40, scope: !349)
!358 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !359)
!359 = distinct !DILocation(line: 808, column: 55, scope: !349)
!360 = !DILocation(line: 808, column: 53, scope: !349)
!361 = !DILocation(line: 811, column: 63, scope: !349)
!362 = !DILocation(line: 811, column: 71, scope: !349)
!363 = !DILocation(line: 811, column: 43, scope: !349)
!364 = !DILocation(line: 811, column: 78, scope: !349)
!365 = !DILocation(line: 811, column: 76, scope: !349)
!366 = !DILocation(line: 811, column: 42, scope: !349)
!367 = !DILocation(line: 811, column: 98, scope: !349)
!368 = !DILocation(line: 811, column: 110, scope: !349)
!369 = !DILocation(line: 317, column: 45, scope: !370, inlinedAt: !372)
!370 = distinct !DISubprogram(name: "sqrt", scope: !371, file: !371, line: 317, type: !28, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!371 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!372 = distinct !DILocation(line: 811, column: 93, scope: !349)
!373 = !DILocation(line: 811, column: 91, scope: !349)
!374 = !DILocation(line: 811, column: 40, scope: !349)
!375 = !DILocation(line: 814, column: 1, scope: !349)
!376 = distinct !DISubprogram(name: "executeBnNormLayerCUDA_split", scope: !27, file: !27, line: 815, type: !28, scopeLine: 816, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!377 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !378)
!378 = distinct !DILocation(line: 817, column: 25, scope: !376)
!379 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !380)
!380 = distinct !DILocation(line: 818, column: 20, scope: !376)
!381 = !DILocation(line: 818, column: 32, scope: !376)
!382 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !383)
!383 = distinct !DILocation(line: 819, column: 20, scope: !376)
!384 = !DILocation(line: 819, column: 32, scope: !376)
!385 = !DILocation(line: 820, column: 17, scope: !376)
!386 = !DILocation(line: 820, column: 26, scope: !376)
!387 = !DILocation(line: 822, column: 33, scope: !376)
!388 = !DILocation(line: 822, column: 6, scope: !376)
!389 = !DILocation(line: 824, column: 7, scope: !376)
!390 = !DILocation(line: 822, column: 59, scope: !376)
!391 = distinct !{!391, !388, !392, !54}
!392 = !DILocation(line: 831, column: 6, scope: !376)
!393 = !DILocation(line: 827, column: 115, scope: !376)
!394 = !DILocation(line: 827, column: 67, scope: !376)
!395 = !DILocation(line: 827, column: 124, scope: !376)
!396 = !DILocation(line: 827, column: 122, scope: !376)
!397 = !DILocation(line: 827, column: 66, scope: !376)
!398 = !DILocation(line: 827, column: 144, scope: !376)
!399 = !DILocation(line: 827, column: 156, scope: !376)
!400 = !DILocation(line: 317, column: 45, scope: !370, inlinedAt: !401)
!401 = distinct !DILocation(line: 827, column: 139, scope: !376)
!402 = !DILocation(line: 827, column: 137, scope: !376)
!403 = !DILocation(line: 827, column: 64, scope: !376)
!404 = !DILocation(line: 824, column: 58, scope: !376)
!405 = !DILocation(line: 824, column: 34, scope: !376)
!406 = distinct !{!406, !389, !407, !54}
!407 = !DILocation(line: 830, column: 7, scope: !376)
!408 = !DILocation(line: 833, column: 1, scope: !376)
!409 = distinct !DISubprogram(name: "executeScaleLayerCUDA", scope: !27, file: !27, line: 836, type: !28, scopeLine: 837, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!410 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !411)
!411 = distinct !DILocation(line: 839, column: 15, scope: !409)
!412 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !413)
!413 = distinct !DILocation(line: 842, column: 11, scope: !409)
!414 = !DILocation(line: 79, column: 3, scope: !355, inlinedAt: !415)
!415 = distinct !DILocation(line: 842, column: 25, scope: !409)
!416 = !DILocation(line: 842, column: 23, scope: !409)
!417 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !418)
!418 = distinct !DILocation(line: 842, column: 38, scope: !409)
!419 = !DILocation(line: 842, column: 36, scope: !409)
!420 = !DILocation(line: 846, column: 61, scope: !409)
!421 = !DILocation(line: 846, column: 69, scope: !409)
!422 = !DILocation(line: 846, column: 41, scope: !409)
!423 = !DILocation(line: 846, column: 76, scope: !409)
!424 = !DILocation(line: 846, column: 74, scope: !409)
!425 = !DILocation(line: 846, column: 93, scope: !409)
!426 = !DILocation(line: 846, column: 91, scope: !409)
!427 = !DILocation(line: 846, column: 38, scope: !409)
!428 = !DILocation(line: 850, column: 1, scope: !409)
!429 = distinct !DISubprogram(name: "executeScaleLayerCUDA_split", scope: !27, file: !27, line: 851, type: !28, scopeLine: 852, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!430 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !431)
!431 = distinct !DILocation(line: 854, column: 15, scope: !429)
!432 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !433)
!433 = distinct !DILocation(line: 855, column: 17, scope: !429)
!434 = !DILocation(line: 855, column: 29, scope: !429)
!435 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !436)
!436 = distinct !DILocation(line: 856, column: 17, scope: !429)
!437 = !DILocation(line: 856, column: 29, scope: !429)
!438 = !DILocation(line: 857, column: 14, scope: !429)
!439 = !DILocation(line: 857, column: 23, scope: !429)
!440 = !DILocation(line: 859, column: 30, scope: !429)
!441 = !DILocation(line: 859, column: 3, scope: !429)
!442 = !DILocation(line: 861, column: 4, scope: !429)
!443 = !DILocation(line: 859, column: 56, scope: !429)
!444 = distinct !{!444, !441, !445, !54}
!445 = !DILocation(line: 868, column: 3, scope: !429)
!446 = !DILocation(line: 865, column: 113, scope: !429)
!447 = !DILocation(line: 865, column: 65, scope: !429)
!448 = !DILocation(line: 865, column: 123, scope: !429)
!449 = !DILocation(line: 865, column: 121, scope: !429)
!450 = !DILocation(line: 865, column: 140, scope: !429)
!451 = !DILocation(line: 865, column: 138, scope: !429)
!452 = !DILocation(line: 865, column: 62, scope: !429)
!453 = !DILocation(line: 861, column: 54, scope: !429)
!454 = !DILocation(line: 861, column: 31, scope: !429)
!455 = distinct !{!455, !442, !456, !54}
!456 = !DILocation(line: 867, column: 4, scope: !429)
!457 = !DILocation(line: 871, column: 1, scope: !429)
!458 = distinct !DISubprogram(name: "executeEltWiseLayerCUDA", scope: !27, file: !27, line: 873, type: !28, scopeLine: 874, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!459 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !460)
!460 = distinct !DILocation(line: 876, column: 10, scope: !458)
!461 = !DILocation(line: 79, column: 3, scope: !355, inlinedAt: !462)
!462 = distinct !DILocation(line: 876, column: 23, scope: !458)
!463 = !DILocation(line: 80, column: 3, scope: !464, inlinedAt: !465)
!464 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !32, file: !32, line: 80, type: !28, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!465 = distinct !DILocation(line: 876, column: 36, scope: !458)
!466 = !DILocation(line: 876, column: 34, scope: !458)
!467 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !468)
!468 = distinct !DILocation(line: 876, column: 49, scope: !458)
!469 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !470)
!470 = distinct !DILocation(line: 876, column: 76, scope: !458)
!471 = !DILocation(line: 876, column: 74, scope: !458)
!472 = !DILocation(line: 879, column: 26, scope: !458)
!473 = !DILocation(line: 879, column: 46, scope: !458)
!474 = !DILocation(line: 879, column: 44, scope: !458)
!475 = !DILocation(line: 879, column: 3, scope: !458)
!476 = !DILocation(line: 879, column: 24, scope: !458)
!477 = !DILocation(line: 881, column: 1, scope: !458)
!478 = distinct !DISubprogram(name: "executeEltWiseLayerCUDA_split", scope: !27, file: !27, line: 882, type: !28, scopeLine: 883, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!479 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !480)
!480 = distinct !DILocation(line: 884, column: 15, scope: !478)
!481 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !482)
!482 = distinct !DILocation(line: 885, column: 17, scope: !478)
!483 = !DILocation(line: 885, column: 29, scope: !478)
!484 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !485)
!485 = distinct !DILocation(line: 886, column: 17, scope: !478)
!486 = !DILocation(line: 886, column: 29, scope: !478)
!487 = !DILocation(line: 887, column: 14, scope: !478)
!488 = !DILocation(line: 887, column: 23, scope: !478)
!489 = !DILocation(line: 889, column: 30, scope: !478)
!490 = !DILocation(line: 889, column: 3, scope: !478)
!491 = !DILocation(line: 891, column: 4, scope: !478)
!492 = !DILocation(line: 889, column: 56, scope: !478)
!493 = distinct !{!493, !490, !494, !54}
!494 = !DILocation(line: 897, column: 3, scope: !478)
!495 = !DILocation(line: 894, column: 116, scope: !478)
!496 = !DILocation(line: 894, column: 67, scope: !478)
!497 = !DILocation(line: 894, column: 125, scope: !478)
!498 = !DILocation(line: 894, column: 123, scope: !478)
!499 = !DILocation(line: 894, column: 6, scope: !478)
!500 = !DILocation(line: 894, column: 65, scope: !478)
!501 = !DILocation(line: 891, column: 55, scope: !478)
!502 = !DILocation(line: 891, column: 31, scope: !478)
!503 = distinct !{!503, !491, !504, !54}
!504 = !DILocation(line: 896, column: 4, scope: !478)
!505 = !DILocation(line: 899, column: 1, scope: !478)
!506 = distinct !DISubprogram(name: "executeReLULayerCUDA", scope: !27, file: !27, line: 900, type: !28, scopeLine: 901, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!507 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !508)
!508 = distinct !DILocation(line: 903, column: 10, scope: !506)
!509 = !DILocation(line: 79, column: 3, scope: !355, inlinedAt: !510)
!510 = distinct !DILocation(line: 903, column: 23, scope: !506)
!511 = !DILocation(line: 80, column: 3, scope: !464, inlinedAt: !512)
!512 = distinct !DILocation(line: 903, column: 36, scope: !506)
!513 = !DILocation(line: 903, column: 34, scope: !506)
!514 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !515)
!515 = distinct !DILocation(line: 903, column: 49, scope: !506)
!516 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !517)
!517 = distinct !DILocation(line: 903, column: 76, scope: !506)
!518 = !DILocation(line: 903, column: 74, scope: !506)
!519 = !DILocation(line: 905, column: 6, scope: !506)
!520 = !DILocation(line: 905, column: 23, scope: !506)
!521 = !DILocation(line: 906, column: 21, scope: !506)
!522 = !DILocation(line: 906, column: 4, scope: !506)
!523 = !DILocation(line: 909, column: 1, scope: !506)
!524 = distinct !DISubprogram(name: "executeReLULayerCUDA_split", scope: !27, file: !27, line: 911, type: !28, scopeLine: 912, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!525 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !526)
!526 = distinct !DILocation(line: 913, column: 22, scope: !524)
!527 = !DILocation(line: 53, column: 3, scope: !35, inlinedAt: !528)
!528 = distinct !DILocation(line: 914, column: 17, scope: !524)
!529 = !DILocation(line: 914, column: 29, scope: !524)
!530 = !DILocation(line: 54, column: 3, scope: !39, inlinedAt: !531)
!531 = distinct !DILocation(line: 915, column: 17, scope: !524)
!532 = !DILocation(line: 915, column: 29, scope: !524)
!533 = !DILocation(line: 916, column: 14, scope: !524)
!534 = !DILocation(line: 916, column: 23, scope: !524)
!535 = !DILocation(line: 918, column: 30, scope: !524)
!536 = !DILocation(line: 918, column: 3, scope: !524)
!537 = !DILocation(line: 920, column: 4, scope: !524)
!538 = !DILocation(line: 918, column: 56, scope: !524)
!539 = distinct !{!539, !536, !540, !54}
!540 = !DILocation(line: 927, column: 3, scope: !524)
!541 = !DILocation(line: 923, column: 57, scope: !524)
!542 = !DILocation(line: 923, column: 9, scope: !524)
!543 = !DILocation(line: 923, column: 64, scope: !524)
!544 = !DILocation(line: 924, column: 62, scope: !524)
!545 = !DILocation(line: 924, column: 7, scope: !524)
!546 = !DILocation(line: 920, column: 55, scope: !524)
!547 = !DILocation(line: 920, column: 31, scope: !524)
!548 = distinct !{!548, !537, !549, !54}
!549 = !DILocation(line: 926, column: 4, scope: !524)
!550 = !DILocation(line: 929, column: 1, scope: !524)
!551 = distinct !DISubprogram(name: "executeFCLayerCUDA", scope: !27, file: !27, line: 932, type: !28, scopeLine: 933, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!552 = !DILocation(line: 66, column: 3, scope: !31, inlinedAt: !553)
!553 = distinct !DILocation(line: 935, column: 19, scope: !551)
!554 = !DILocation(line: 936, column: 20, scope: !551)
!555 = !DILocation(line: 939, column: 22, scope: !551)
!556 = !DILocation(line: 939, column: 3, scope: !551)
!557 = !DILocation(line: 941, column: 33, scope: !551)
!558 = !DILocation(line: 941, column: 83, scope: !551)
!559 = !DILocation(line: 941, column: 59, scope: !551)
!560 = !DILocation(line: 941, column: 57, scope: !551)
!561 = !DILocation(line: 941, column: 30, scope: !551)
!562 = !DILocation(line: 943, column: 3, scope: !551)
!563 = !DILocation(line: 0, scope: !551)
!564 = !DILocation(line: 943, column: 29, scope: !551)
!565 = !DILocation(line: 948, column: 1, scope: !551)
!566 = !DILocation(line: 939, column: 33, scope: !551)
!567 = distinct !{!567, !556, !568, !54}
!568 = !DILocation(line: 942, column: 3, scope: !551)
