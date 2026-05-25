; ModuleID = 'correlation.cu'
source_filename = "correlation.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mean_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !15 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !18
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !22
  %7 = mul i32 %5, %6, !dbg !25
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !26
  %9 = add i32 %7, %8, !dbg !29
  %10 = icmp slt i32 %9, %0, !dbg !30
  br i1 %10, label %11, label %75, !dbg !30

11:                                               ; preds = %4
  %12 = sext i32 %9 to i64, !dbg !31
  %13 = getelementptr inbounds float, ptr %2, i64 %12, !dbg !31
  store float 0.000000e+00, ptr %13, align 4, !dbg !32, !tbaa !33
  %14 = icmp sgt i32 %1, 0, !dbg !37
  br i1 %14, label %15, label %72, !dbg !38

15:                                               ; preds = %11
  %16 = and i32 %1, 3, !dbg !38
  %17 = icmp ult i32 %1, 4, !dbg !38
  br i1 %17, label %54, label %18, !dbg !38

18:                                               ; preds = %15
  %19 = and i32 %1, 2147483644, !dbg !38
  %20 = add i32 20480, %9, !dbg !38
  %21 = add i32 40960, %9, !dbg !38
  %22 = add i32 61440, %9, !dbg !38
  br label %23, !dbg !38

23:                                               ; preds = %23, %18
  %24 = phi float [ 0.000000e+00, %18 ], [ %50, %23 ], !dbg !39
  %25 = phi i32 [ 0, %18 ], [ %51, %23 ]
  %26 = phi i32 [ 0, %18 ], [ %52, %23 ]
  %27 = mul nuw nsw i32 %25, 20480, !dbg !39
  %28 = add nsw i32 %27, %9, !dbg !40
  %29 = sext i32 %28 to i64, !dbg !41
  %30 = getelementptr inbounds float, ptr %3, i64 %29, !dbg !41
  %31 = load float, ptr %30, align 4, !dbg !41, !tbaa !33
  %32 = fadd contract float %31, %24, !dbg !42
  store float %32, ptr %13, align 4, !dbg !42, !tbaa !33
  %33 = mul nuw i32 %25, 20480, !dbg !39
  %34 = add i32 %33, %20
  %35 = sext i32 %34 to i64, !dbg !41
  %36 = getelementptr inbounds float, ptr %3, i64 %35, !dbg !41
  %37 = load float, ptr %36, align 4, !dbg !41, !tbaa !33
  %38 = fadd contract float %37, %32, !dbg !42
  store float %38, ptr %13, align 4, !dbg !42, !tbaa !33
  %39 = mul nuw i32 %25, 20480, !dbg !39
  %40 = add i32 %39, %21
  %41 = sext i32 %40 to i64, !dbg !41
  %42 = getelementptr inbounds float, ptr %3, i64 %41, !dbg !41
  %43 = load float, ptr %42, align 4, !dbg !41, !tbaa !33
  %44 = fadd contract float %43, %38, !dbg !42
  store float %44, ptr %13, align 4, !dbg !42, !tbaa !33
  %45 = mul nuw i32 %25, 20480, !dbg !39
  %46 = add i32 %45, %22
  %47 = sext i32 %46 to i64, !dbg !41
  %48 = getelementptr inbounds float, ptr %3, i64 %47, !dbg !41
  %49 = load float, ptr %48, align 4, !dbg !41, !tbaa !33
  %50 = fadd contract float %49, %44, !dbg !42
  store float %50, ptr %13, align 4, !dbg !42, !tbaa !33
  %51 = add nuw nsw i32 %25, 4, !dbg !43
  %52 = add i32 %26, 4, !dbg !38
  %53 = icmp eq i32 %52, %19, !dbg !38
  br i1 %53, label %54, label %23, !dbg !38, !llvm.loop !44

54:                                               ; preds = %23, %15
  %55 = phi float [ poison, %15 ], [ %50, %23 ]
  %56 = phi float [ 0.000000e+00, %15 ], [ %50, %23 ]
  %57 = phi i32 [ 0, %15 ], [ %51, %23 ]
  %58 = icmp eq i32 %16, 0, !dbg !38
  br i1 %58, label %72, label %59, !dbg !38

59:                                               ; preds = %54, %59
  %60 = phi float [ %68, %59 ], [ %56, %54 ], !dbg !39
  %61 = phi i32 [ %69, %59 ], [ %57, %54 ]
  %62 = phi i32 [ %70, %59 ], [ 0, %54 ]
  %63 = mul nuw nsw i32 %61, 20480, !dbg !39
  %64 = add nsw i32 %63, %9, !dbg !40
  %65 = sext i32 %64 to i64, !dbg !41
  %66 = getelementptr inbounds float, ptr %3, i64 %65, !dbg !41
  %67 = load float, ptr %66, align 4, !dbg !41, !tbaa !33
  %68 = fadd contract float %67, %60, !dbg !42
  store float %68, ptr %13, align 4, !dbg !42, !tbaa !33
  %69 = add nuw nsw i32 %61, 1, !dbg !43
  %70 = add i32 %62, 1, !dbg !38
  %71 = icmp eq i32 %70, %16, !dbg !38
  br i1 %71, label %72, label %59, !dbg !38, !llvm.loop !47

72:                                               ; preds = %54, %59, %11
  %73 = phi float [ 0.000000e+00, %11 ], [ %55, %54 ], [ %68, %59 ], !dbg !49
  %74 = fdiv contract float %73, 0x414885C200000000, !dbg !49
  store float %74, ptr %13, align 4, !dbg !49, !tbaa !33
  br label %75, !dbg !50

75:                                               ; preds = %72, %4
  ret void, !dbg !51
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z10std_kerneliiPfS_S_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef readonly captures(none) %4) local_unnamed_addr #1 !dbg !52 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !53
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !55
  %8 = mul i32 %6, %7, !dbg !57
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !58
  %10 = add i32 %8, %9, !dbg !60
  %11 = icmp slt i32 %10, %0, !dbg !61
  br i1 %11, label %12, label %70, !dbg !61

12:                                               ; preds = %5
  %13 = sext i32 %10 to i64, !dbg !62
  %14 = getelementptr inbounds float, ptr %3, i64 %13, !dbg !62
  store float 0.000000e+00, ptr %14, align 4, !dbg !63, !tbaa !33
  %15 = icmp sgt i32 %1, 0, !dbg !64
  br i1 %15, label %16, label %64, !dbg !65

16:                                               ; preds = %12
  %17 = getelementptr inbounds float, ptr %2, i64 %13
  %18 = and i32 %1, 1, !dbg !65
  %19 = icmp eq i32 %1, 1, !dbg !65
  br i1 %19, label %50, label %20, !dbg !65

20:                                               ; preds = %16
  %21 = and i32 %1, 2147483646, !dbg !65
  %22 = add i32 20480, %10, !dbg !65
  br label %23, !dbg !65

23:                                               ; preds = %23, %20
  %24 = phi float [ 0.000000e+00, %20 ], [ %44, %23 ], !dbg !66
  %25 = phi i32 [ 0, %20 ], [ %45, %23 ]
  %26 = phi i32 [ 0, %20 ], [ %46, %23 ]
  %27 = mul nuw nsw i32 %25, 20480, !dbg !67
  %28 = add nsw i32 %27, %10, !dbg !68
  %29 = sext i32 %28 to i64, !dbg !69
  %30 = getelementptr inbounds float, ptr %4, i64 %29, !dbg !69
  %31 = load float, ptr %30, align 4, !dbg !69, !tbaa !33
  %32 = load float, ptr %17, align 4, !dbg !70, !tbaa !33
  %33 = fsub contract float %31, %32, !dbg !71
  %34 = fmul contract float %33, %33, !dbg !72
  %35 = fadd contract float %24, %34, !dbg !66
  store float %35, ptr %14, align 4, !dbg !66, !tbaa !33
  %36 = mul nuw i32 %25, 20480, !dbg !67
  %37 = add i32 %36, %22
  %38 = sext i32 %37 to i64, !dbg !69
  %39 = getelementptr inbounds float, ptr %4, i64 %38, !dbg !69
  %40 = load float, ptr %39, align 4, !dbg !69, !tbaa !33
  %41 = load float, ptr %17, align 4, !dbg !70, !tbaa !33
  %42 = fsub contract float %40, %41, !dbg !71
  %43 = fmul contract float %42, %42, !dbg !72
  %44 = fadd contract float %35, %43, !dbg !66
  store float %44, ptr %14, align 4, !dbg !66, !tbaa !33
  %45 = add nuw nsw i32 %25, 2, !dbg !73
  %46 = add i32 %26, 2, !dbg !65
  %47 = icmp eq i32 %46, %21, !dbg !65
  br i1 %47, label %48, label %23, !dbg !65, !llvm.loop !74

48:                                               ; preds = %23
  %49 = mul nuw nsw i32 %45, 20480, !dbg !67
  br label %50, !dbg !65

50:                                               ; preds = %48, %16
  %51 = phi float [ poison, %16 ], [ %44, %48 ]
  %52 = phi float [ 0.000000e+00, %16 ], [ %44, %48 ]
  %53 = phi i32 [ 0, %16 ], [ %49, %48 ]
  %54 = icmp eq i32 %18, 0, !dbg !65
  br i1 %54, label %64, label %55, !dbg !65

55:                                               ; preds = %50
  %56 = add nsw i32 %53, %10, !dbg !68
  %57 = sext i32 %56 to i64, !dbg !69
  %58 = getelementptr inbounds float, ptr %4, i64 %57, !dbg !69
  %59 = load float, ptr %58, align 4, !dbg !69, !tbaa !33
  %60 = load float, ptr %17, align 4, !dbg !70, !tbaa !33
  %61 = fsub contract float %59, %60, !dbg !71
  %62 = fmul contract float %61, %61, !dbg !72
  %63 = fadd contract float %52, %62, !dbg !66
  store float %63, ptr %14, align 4, !dbg !66, !tbaa !33
  br label %64, !dbg !76

64:                                               ; preds = %55, %50, %12
  %65 = phi float [ 0.000000e+00, %12 ], [ %51, %50 ], [ %63, %55 ], !dbg !76
  %66 = fdiv contract float %65, 0x414885C200000000, !dbg !76
  %67 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %66) #5, !dbg !77
  %68 = fcmp contract ugt float %67, 0x3F747AE140000000, !dbg !84
  %69 = select i1 %68, float %67, float 1.000000e+00, !dbg !84
  store float %69, ptr %14, align 4, !dbg !85, !tbaa !33
  br label %70, !dbg !86

70:                                               ; preds = %64, %5
  ret void, !dbg !87
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z13reduce_kerneliiPfS_S_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4) local_unnamed_addr #2 !dbg !88 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !89
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !91
  %8 = mul i32 %6, %7, !dbg !93
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !94
  %10 = add i32 %8, %9, !dbg !96
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !97
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !100
  %13 = mul nuw nsw i32 %11, %12, !dbg !103
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !104
  %15 = add nuw nsw i32 %13, %14, !dbg !107
  %16 = icmp slt i32 %15, %1, !dbg !108
  %17 = icmp slt i32 %10, %0
  %18 = and i1 %17, %16, !dbg !109
  br i1 %18, label %19, label %34, !dbg !109

19:                                               ; preds = %5
  %20 = sext i32 %10 to i64, !dbg !110
  %21 = getelementptr inbounds float, ptr %2, i64 %20, !dbg !110
  %22 = load float, ptr %21, align 4, !dbg !110, !tbaa !33
  %23 = mul nuw nsw i32 %15, 20480, !dbg !111
  %24 = add nsw i32 %23, %10, !dbg !112
  %25 = sext i32 %24 to i64, !dbg !113
  %26 = getelementptr inbounds float, ptr %4, i64 %25, !dbg !113
  %27 = load float, ptr %26, align 4, !dbg !114, !tbaa !33
  %28 = fsub contract float %27, %22, !dbg !114
  store float %28, ptr %26, align 4, !dbg !114, !tbaa !33
  %29 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float 0x414885C200000000) #5, !dbg !115
  %30 = getelementptr inbounds float, ptr %3, i64 %20, !dbg !118
  %31 = load float, ptr %30, align 4, !dbg !118, !tbaa !33
  %32 = fmul contract float %29, %31, !dbg !119
  %33 = fdiv contract float %28, %32, !dbg !120
  store float %33, ptr %26, align 4, !dbg !120, !tbaa !33
  br label %34, !dbg !121

34:                                               ; preds = %19, %5
  ret void, !dbg !122
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11corr_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !123 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !124
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !126
  %7 = mul i32 %5, %6, !dbg !128
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !129
  %9 = add i32 %7, %8, !dbg !131
  %10 = add nsw i32 %0, -1, !dbg !132
  %11 = icmp slt i32 %9, %10, !dbg !133
  br i1 %11, label %12, label %88, !dbg !133

12:                                               ; preds = %4
  %13 = mul nsw i32 %9, 20480, !dbg !134
  %14 = mul i32 %9, 20481, !dbg !135
  %15 = sext i32 %14 to i64, !dbg !136
  %16 = getelementptr inbounds float, ptr %2, i64 %15, !dbg !136
  store float 1.000000e+00, ptr %16, align 4, !dbg !137, !tbaa !33
  %17 = add nsw i32 %9, 1, !dbg !138
  %18 = icmp slt i32 %17, %0, !dbg !139
  br i1 %18, label %19, label %88, !dbg !140

19:                                               ; preds = %12
  %20 = icmp sgt i32 %1, 0
  %21 = and i32 %1, 1
  %22 = icmp eq i32 %1, 1
  %23 = and i32 %1, 2147483646
  %24 = add i32 20480, %9
  %25 = icmp eq i32 %21, 0
  br label %26, !dbg !140

26:                                               ; preds = %19, %80
  %27 = phi i32 [ %17, %19 ], [ %86, %80 ]
  %28 = add nsw i32 %27, %13, !dbg !141
  %29 = sext i32 %28 to i64, !dbg !142
  %30 = getelementptr inbounds float, ptr %2, i64 %29, !dbg !142
  store float 0.000000e+00, ptr %30, align 4, !dbg !143, !tbaa !33
  br i1 %20, label %31, label %80, !dbg !144

31:                                               ; preds = %26
  br i1 %22, label %65, label %32, !dbg !144

32:                                               ; preds = %31
  %33 = add i32 20480, %27, !dbg !144
  br label %34, !dbg !144

34:                                               ; preds = %34, %32
  %35 = phi float [ 0.000000e+00, %32 ], [ %59, %34 ], !dbg !145
  %36 = phi i32 [ 0, %32 ], [ %60, %34 ]
  %37 = phi i32 [ 0, %32 ], [ %61, %34 ]
  %38 = mul nuw nsw i32 %36, 20480, !dbg !145
  %39 = add nsw i32 %38, %9, !dbg !146
  %40 = sext i32 %39 to i64, !dbg !147
  %41 = getelementptr inbounds float, ptr %3, i64 %40, !dbg !147
  %42 = load float, ptr %41, align 4, !dbg !147, !tbaa !33
  %43 = add nsw i32 %38, %27, !dbg !148
  %44 = sext i32 %43 to i64, !dbg !149
  %45 = getelementptr inbounds float, ptr %3, i64 %44, !dbg !149
  %46 = load float, ptr %45, align 4, !dbg !149, !tbaa !33
  %47 = fmul contract float %42, %46, !dbg !150
  %48 = fadd contract float %35, %47, !dbg !151
  store float %48, ptr %30, align 4, !dbg !151, !tbaa !33
  %49 = mul nuw i32 %36, 20480, !dbg !145
  %50 = add i32 %49, %24
  %51 = sext i32 %50 to i64, !dbg !147
  %52 = getelementptr inbounds float, ptr %3, i64 %51, !dbg !147
  %53 = load float, ptr %52, align 4, !dbg !147, !tbaa !33
  %54 = add i32 %49, %33
  %55 = sext i32 %54 to i64, !dbg !149
  %56 = getelementptr inbounds float, ptr %3, i64 %55, !dbg !149
  %57 = load float, ptr %56, align 4, !dbg !149, !tbaa !33
  %58 = fmul contract float %53, %57, !dbg !150
  %59 = fadd contract float %48, %58, !dbg !151
  store float %59, ptr %30, align 4, !dbg !151, !tbaa !33
  %60 = add nuw nsw i32 %36, 2, !dbg !152
  %61 = add i32 %37, 2, !dbg !144
  %62 = icmp eq i32 %61, %23, !dbg !144
  br i1 %62, label %63, label %34, !dbg !144, !llvm.loop !153

63:                                               ; preds = %34
  %64 = mul nuw nsw i32 %60, 20480, !dbg !145
  br label %65, !dbg !144

65:                                               ; preds = %63, %31
  %66 = phi float [ poison, %31 ], [ %59, %63 ]
  %67 = phi float [ 0.000000e+00, %31 ], [ %59, %63 ]
  %68 = phi i32 [ 0, %31 ], [ %64, %63 ]
  br i1 %25, label %80, label %69, !dbg !144

69:                                               ; preds = %65
  %70 = add nsw i32 %68, %9, !dbg !146
  %71 = sext i32 %70 to i64, !dbg !147
  %72 = getelementptr inbounds float, ptr %3, i64 %71, !dbg !147
  %73 = load float, ptr %72, align 4, !dbg !147, !tbaa !33
  %74 = add nsw i32 %68, %27, !dbg !148
  %75 = sext i32 %74 to i64, !dbg !149
  %76 = getelementptr inbounds float, ptr %3, i64 %75, !dbg !149
  %77 = load float, ptr %76, align 4, !dbg !149, !tbaa !33
  %78 = fmul contract float %73, %77, !dbg !150
  %79 = fadd contract float %67, %78, !dbg !151
  store float %79, ptr %30, align 4, !dbg !151, !tbaa !33
  br label %80, !dbg !155

80:                                               ; preds = %69, %65, %26
  %81 = phi float [ 0.000000e+00, %26 ], [ %66, %65 ], [ %79, %69 ], !dbg !156
  %82 = mul nsw i32 %27, 20480, !dbg !155
  %83 = add nsw i32 %82, %9, !dbg !157
  %84 = sext i32 %83 to i64, !dbg !158
  %85 = getelementptr inbounds float, ptr %2, i64 %84, !dbg !158
  store float %81, ptr %85, align 4, !dbg !159, !tbaa !33
  %86 = add nsw i32 %27, 1, !dbg !138
  %87 = icmp slt i32 %86, %0, !dbg !139
  br i1 %87, label %26, label %88, !dbg !140, !llvm.loop !160

88:                                               ; preds = %80, %12, %4
  ret void, !dbg !162
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #5 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10, !11}
!llvm.ident = !{!12, !13}
!nvvmir.version = !{!14}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "correlation.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/CORR")
!8 = !{ptr @_Z11mean_kerneliiPfS_}
!9 = !{ptr @_Z10std_kerneliiPfS_S_}
!10 = !{ptr @_Z13reduce_kerneliiPfS_S_}
!11 = !{ptr @_Z11corr_kerneliiPfS_}
!12 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!13 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!14 = !{i32 2, i32 0}
!15 = distinct !DISubprogram(name: "mean_kernel", scope: !7, file: !7, line: 129, type: !16, scopeLine: 129, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DISubroutineType(types: !17)
!17 = !{}
!18 = !DILocation(line: 66, column: 3, scope: !19, inlinedAt: !21)
!19 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !20, file: !20, line: 66, type: !16, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!20 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!21 = distinct !DILocation(line: 130, column: 11, scope: !15)
!22 = !DILocation(line: 79, column: 3, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !20, file: !20, line: 79, type: !16, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!24 = distinct !DILocation(line: 130, column: 24, scope: !15)
!25 = !DILocation(line: 130, column: 22, scope: !15)
!26 = !DILocation(line: 53, column: 3, scope: !27, inlinedAt: !28)
!27 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !20, file: !20, line: 53, type: !16, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!28 = distinct !DILocation(line: 130, column: 37, scope: !15)
!29 = !DILocation(line: 130, column: 35, scope: !15)
!30 = !DILocation(line: 132, column: 9, scope: !15)
!31 = !DILocation(line: 133, column: 5, scope: !15)
!32 = !DILocation(line: 133, column: 13, scope: !15)
!33 = !{!34, !34, i64 0}
!34 = !{!"float", !35, i64 0}
!35 = !{!"omnipotent char", !36, i64 0}
!36 = !{!"Simple C++ TBAA"}
!37 = !DILocation(line: 136, column: 19, scope: !15)
!38 = !DILocation(line: 136, column: 5, scope: !15)
!39 = !DILocation(line: 137, column: 25, scope: !15)
!40 = !DILocation(line: 137, column: 29, scope: !15)
!41 = !DILocation(line: 137, column: 18, scope: !15)
!42 = !DILocation(line: 137, column: 15, scope: !15)
!43 = !DILocation(line: 136, column: 29, scope: !15)
!44 = distinct !{!44, !38, !45, !46}
!45 = !DILocation(line: 138, column: 5, scope: !15)
!46 = !{!"llvm.loop.mustprogress"}
!47 = distinct !{!47, !48}
!48 = !{!"llvm.loop.unroll.disable"}
!49 = !DILocation(line: 140, column: 13, scope: !15)
!50 = !DILocation(line: 141, column: 3, scope: !15)
!51 = !DILocation(line: 142, column: 1, scope: !15)
!52 = distinct !DISubprogram(name: "std_kernel", scope: !7, file: !7, line: 144, type: !16, scopeLine: 145, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!53 = !DILocation(line: 66, column: 3, scope: !19, inlinedAt: !54)
!54 = distinct !DILocation(line: 146, column: 11, scope: !52)
!55 = !DILocation(line: 79, column: 3, scope: !23, inlinedAt: !56)
!56 = distinct !DILocation(line: 146, column: 24, scope: !52)
!57 = !DILocation(line: 146, column: 22, scope: !52)
!58 = !DILocation(line: 53, column: 3, scope: !27, inlinedAt: !59)
!59 = distinct !DILocation(line: 146, column: 37, scope: !52)
!60 = !DILocation(line: 146, column: 35, scope: !52)
!61 = !DILocation(line: 148, column: 9, scope: !52)
!62 = !DILocation(line: 149, column: 5, scope: !52)
!63 = !DILocation(line: 149, column: 12, scope: !52)
!64 = !DILocation(line: 152, column: 19, scope: !52)
!65 = !DILocation(line: 152, column: 5, scope: !52)
!66 = !DILocation(line: 153, column: 14, scope: !52)
!67 = !DILocation(line: 153, column: 25, scope: !52)
!68 = !DILocation(line: 153, column: 29, scope: !52)
!69 = !DILocation(line: 153, column: 18, scope: !52)
!70 = !DILocation(line: 153, column: 36, scope: !52)
!71 = !DILocation(line: 153, column: 34, scope: !52)
!72 = !DILocation(line: 153, column: 45, scope: !52)
!73 = !DILocation(line: 152, column: 29, scope: !52)
!74 = distinct !{!74, !65, !75, !46}
!75 = !DILocation(line: 154, column: 5, scope: !52)
!76 = !DILocation(line: 155, column: 12, scope: !52)
!77 = !DILocation(line: 318, column: 44, scope: !78, inlinedAt: !80)
!78 = distinct !DISubprogram(name: "sqrtf", scope: !79, file: !79, line: 318, type: !16, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!79 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!80 = distinct !DILocation(line: 174, column: 43, scope: !81, inlinedAt: !83)
!81 = distinct !DISubprogram(name: "sqrt", scope: !82, file: !82, line: 174, type: !16, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!82 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!83 = distinct !DILocation(line: 156, column: 14, scope: !52)
!84 = !DILocation(line: 157, column: 16, scope: !52)
!85 = !DILocation(line: 0, scope: !52)
!86 = !DILocation(line: 160, column: 3, scope: !52)
!87 = !DILocation(line: 161, column: 1, scope: !52)
!88 = distinct !DISubprogram(name: "reduce_kernel", scope: !7, file: !7, line: 163, type: !16, scopeLine: 164, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!89 = !DILocation(line: 66, column: 3, scope: !19, inlinedAt: !90)
!90 = distinct !DILocation(line: 165, column: 11, scope: !88)
!91 = !DILocation(line: 79, column: 3, scope: !23, inlinedAt: !92)
!92 = distinct !DILocation(line: 165, column: 24, scope: !88)
!93 = !DILocation(line: 165, column: 22, scope: !88)
!94 = !DILocation(line: 53, column: 3, scope: !27, inlinedAt: !95)
!95 = distinct !DILocation(line: 165, column: 37, scope: !88)
!96 = !DILocation(line: 165, column: 35, scope: !88)
!97 = !DILocation(line: 67, column: 3, scope: !98, inlinedAt: !99)
!98 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !20, file: !20, line: 67, type: !16, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!99 = distinct !DILocation(line: 166, column: 11, scope: !88)
!100 = !DILocation(line: 80, column: 3, scope: !101, inlinedAt: !102)
!101 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !20, file: !20, line: 80, type: !16, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!102 = distinct !DILocation(line: 166, column: 24, scope: !88)
!103 = !DILocation(line: 166, column: 22, scope: !88)
!104 = !DILocation(line: 54, column: 3, scope: !105, inlinedAt: !106)
!105 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !20, file: !20, line: 54, type: !16, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!106 = distinct !DILocation(line: 166, column: 37, scope: !88)
!107 = !DILocation(line: 166, column: 35, scope: !88)
!108 = !DILocation(line: 168, column: 10, scope: !88)
!109 = !DILocation(line: 168, column: 19, scope: !88)
!110 = !DILocation(line: 169, column: 24, scope: !88)
!111 = !DILocation(line: 169, column: 12, scope: !88)
!112 = !DILocation(line: 169, column: 16, scope: !88)
!113 = !DILocation(line: 169, column: 5, scope: !88)
!114 = !DILocation(line: 169, column: 21, scope: !88)
!115 = !DILocation(line: 318, column: 44, scope: !78, inlinedAt: !116)
!116 = distinct !DILocation(line: 174, column: 43, scope: !81, inlinedAt: !117)
!117 = distinct !DILocation(line: 170, column: 25, scope: !88)
!118 = !DILocation(line: 170, column: 41, scope: !88)
!119 = !DILocation(line: 170, column: 39, scope: !88)
!120 = !DILocation(line: 170, column: 21, scope: !88)
!121 = !DILocation(line: 171, column: 3, scope: !88)
!122 = !DILocation(line: 172, column: 1, scope: !88)
!123 = distinct !DISubprogram(name: "corr_kernel", scope: !7, file: !7, line: 174, type: !16, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!124 = !DILocation(line: 66, column: 3, scope: !19, inlinedAt: !125)
!125 = distinct !DILocation(line: 175, column: 12, scope: !123)
!126 = !DILocation(line: 79, column: 3, scope: !23, inlinedAt: !127)
!127 = distinct !DILocation(line: 175, column: 25, scope: !123)
!128 = !DILocation(line: 175, column: 23, scope: !123)
!129 = !DILocation(line: 53, column: 3, scope: !27, inlinedAt: !130)
!130 = distinct !DILocation(line: 175, column: 38, scope: !123)
!131 = !DILocation(line: 175, column: 36, scope: !123)
!132 = !DILocation(line: 178, column: 19, scope: !123)
!133 = !DILocation(line: 178, column: 10, scope: !123)
!134 = !DILocation(line: 179, column: 15, scope: !123)
!135 = !DILocation(line: 179, column: 19, scope: !123)
!136 = !DILocation(line: 179, column: 5, scope: !123)
!137 = !DILocation(line: 179, column: 25, scope: !123)
!138 = !DILocation(line: 181, scope: !123)
!139 = !DILocation(line: 181, column: 28, scope: !123)
!140 = !DILocation(line: 181, column: 5, scope: !123)
!141 = !DILocation(line: 182, column: 21, scope: !123)
!142 = !DILocation(line: 182, column: 7, scope: !123)
!143 = !DILocation(line: 182, column: 27, scope: !123)
!144 = !DILocation(line: 184, column: 7, scope: !123)
!145 = !DILocation(line: 185, column: 39, scope: !123)
!146 = !DILocation(line: 185, column: 43, scope: !123)
!147 = !DILocation(line: 185, column: 32, scope: !123)
!148 = !DILocation(line: 185, column: 62, scope: !123)
!149 = !DILocation(line: 185, column: 51, scope: !123)
!150 = !DILocation(line: 185, column: 49, scope: !123)
!151 = !DILocation(line: 185, column: 29, scope: !123)
!152 = !DILocation(line: 184, column: 31, scope: !123)
!153 = distinct !{!153, !144, !154, !46}
!154 = !DILocation(line: 186, column: 7, scope: !123)
!155 = !DILocation(line: 187, column: 17, scope: !123)
!156 = !DILocation(line: 187, column: 29, scope: !123)
!157 = !DILocation(line: 187, column: 21, scope: !123)
!158 = !DILocation(line: 187, column: 7, scope: !123)
!159 = !DILocation(line: 187, column: 27, scope: !123)
!160 = distinct !{!160, !140, !161, !46}
!161 = !DILocation(line: 188, column: 5, scope: !123)
!162 = !DILocation(line: 190, column: 1, scope: !123)
