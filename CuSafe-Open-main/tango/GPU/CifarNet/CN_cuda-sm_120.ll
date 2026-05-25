; ModuleID = 'CN_cuda.cu'
source_filename = "CN_cuda.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17ExecuteFirstLayerPdPiS0_S0_S_(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4) local_unnamed_addr #0 !dbg !19 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !22
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !26
  %8 = add nsw i32 %6, -2
  %9 = add nsw i32 %7, -2
  %10 = shl nuw nsw i32 %6, 5
  %11 = add nuw nsw i32 %10, %7
  %12 = add nuw nsw i32 %7, 2
  %13 = add nuw nsw i32 %6, 2
  br label %15, !dbg !29

14:                                               ; preds = %21
  ret void, !dbg !30

15:                                               ; preds = %5, %21
  %16 = phi i32 [ 0, %5 ], [ %26, %21 ]
  %17 = mul nuw nsw i32 %16, 75
  %18 = add nuw nsw i32 %17, 12
  %19 = add nuw nsw i32 %17, 37
  %20 = add nuw nsw i32 %17, 62
  br label %28, !dbg !31

21:                                               ; preds = %35
  %22 = shl nuw nsw i32 %16, 10, !dbg !32
  %23 = add nuw nsw i32 %11, %22, !dbg !33
  %24 = zext nneg i32 %23 to i64, !dbg !34
  %25 = getelementptr inbounds nuw double, ptr %4, i64 %24, !dbg !34
  store double %79, ptr %25, align 8, !dbg !35, !tbaa !36
  %26 = add nuw nsw i32 %16, 1, !dbg !40
  %27 = icmp eq i32 %26, 32, !dbg !41
  br i1 %27, label %14, label %15, !dbg !29, !llvm.loop !42

28:                                               ; preds = %15, %35
  %29 = phi double [ 0.000000e+00, %15 ], [ %79, %35 ]
  %30 = phi i32 [ %8, %15 ], [ %36, %35 ]
  %31 = sub nsw i32 %30, %6
  %32 = mul nsw i32 %31, 5
  %33 = icmp sgt i32 %30, 31
  %34 = shl i32 %30, 5
  br label %38, !dbg !45

35:                                               ; preds = %77
  %36 = add nsw i32 %30, 1, !dbg !46
  %37 = icmp eq i32 %30, %13, !dbg !47
  br i1 %37, label %21, label %28, !dbg !31, !llvm.loop !48

38:                                               ; preds = %28, %77
  %39 = phi double [ %29, %28 ], [ %79, %77 ]
  %40 = phi i32 [ %9, %28 ], [ %80, %77 ]
  %41 = or i32 %40, %30, !dbg !50
  %42 = icmp slt i32 %41, 0, !dbg !50
  %43 = icmp sgt i32 %40, 31
  %44 = or i1 %33, %43
  %45 = or i1 %42, %44, !dbg !50
  br i1 %45, label %77, label %46, !dbg !50

46:                                               ; preds = %38
  %47 = sub nsw i32 %40, %7, !dbg !51
  %48 = add nsw i32 %47, %32, !dbg !52
  %49 = add i32 %40, %34, !dbg !53
  %50 = sext i32 %49 to i64, !dbg !54
  %51 = getelementptr inbounds i32, ptr %1, i64 %50, !dbg !54
  %52 = load i32, ptr %51, align 4, !dbg !54, !tbaa !55
  %53 = sitofp i32 %52 to double, !dbg !54
  %54 = add nsw i32 %18, %48, !dbg !57
  %55 = sext i32 %54 to i64, !dbg !58
  %56 = getelementptr inbounds double, ptr %0, i64 %55, !dbg !58
  %57 = load double, ptr %56, align 8, !dbg !58, !tbaa !36
  %58 = fmul contract double %57, %53, !dbg !59
  %59 = getelementptr inbounds i32, ptr %2, i64 %50, !dbg !60
  %60 = load i32, ptr %59, align 4, !dbg !60, !tbaa !55
  %61 = sitofp i32 %60 to double, !dbg !60
  %62 = add nsw i32 %19, %48, !dbg !61
  %63 = sext i32 %62 to i64, !dbg !62
  %64 = getelementptr inbounds double, ptr %0, i64 %63, !dbg !62
  %65 = load double, ptr %64, align 8, !dbg !62, !tbaa !36
  %66 = fmul contract double %65, %61, !dbg !63
  %67 = fadd contract double %58, %66, !dbg !64
  %68 = getelementptr inbounds i32, ptr %3, i64 %50, !dbg !65
  %69 = load i32, ptr %68, align 4, !dbg !65, !tbaa !55
  %70 = sitofp i32 %69 to double, !dbg !65
  %71 = add nsw i32 %20, %48, !dbg !66
  %72 = sext i32 %71 to i64, !dbg !67
  %73 = getelementptr inbounds double, ptr %0, i64 %72, !dbg !67
  %74 = load double, ptr %73, align 8, !dbg !67, !tbaa !36
  %75 = fmul contract double %74, %70, !dbg !68
  %76 = fadd contract double %67, %75, !dbg !69
  br label %77

77:                                               ; preds = %38, %46
  %78 = phi double [ %76, %46 ], [ 0.000000e+00, %38 ]
  %79 = fadd contract double %39, %78, !dbg !70
  %80 = add nsw i32 %40, 1, !dbg !71
  %81 = icmp eq i32 %40, %12, !dbg !72
  br i1 %81, label %35, label %38, !dbg !45, !llvm.loop !73
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18ExecuteSecondLayerPdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !75 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !76
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !78
  %6 = or i32 %4, %5
  %7 = icmp samesign ult i32 %6, 16
  %8 = add nsw i32 %4, -2
  %9 = add nsw i32 %5, -2
  %10 = shl nuw nsw i32 %4, 4
  %11 = add nuw nsw i32 %10, %5
  %12 = icmp samesign ugt i32 %5, 17
  %13 = add nsw i32 %5, -1
  %14 = icmp samesign ugt i32 %5, 16
  %15 = icmp samesign ugt i32 %5, 15
  %16 = add nuw nsw i32 %5, 1
  %17 = icmp samesign ugt i32 %5, 14
  %18 = add nuw nsw i32 %5, 2
  %19 = icmp samesign ugt i32 %5, 13
  %20 = add nuw nsw i32 %4, 2
  br label %21, !dbg !80

21:                                               ; preds = %3, %27
  %22 = phi i32 [ 0, %3 ], [ %34, %27 ]
  %23 = mul nuw nsw i32 %22, 800
  %24 = sub nsw i32 %23, %5
  %25 = add nsw i32 %24, 12
  br label %36, !dbg !81

26:                                               ; preds = %27
  ret void, !dbg !82

27:                                               ; preds = %138
  %28 = fcmp contract olt double %139, 0.000000e+00, !dbg !83
  %29 = select i1 %28, double 0.000000e+00, double %139, !dbg !83
  %30 = shl nuw nsw i32 %22, 8, !dbg !84
  %31 = add nuw nsw i32 %11, %30, !dbg !85
  %32 = zext nneg i32 %31 to i64, !dbg !86
  %33 = getelementptr inbounds nuw double, ptr %1, i64 %32, !dbg !86
  store double %29, ptr %33, align 8, !dbg !87, !tbaa !36
  %34 = add nuw nsw i32 %22, 1, !dbg !88
  %35 = icmp eq i32 %34, 32, !dbg !89
  br i1 %35, label %26, label %21, !dbg !80, !llvm.loop !90

36:                                               ; preds = %21, %138
  %37 = phi double [ 0.000000e+00, %21 ], [ %139, %138 ]
  %38 = phi i32 [ 0, %21 ], [ %140, %138 ]
  br i1 %7, label %39, label %138, !dbg !92

39:                                               ; preds = %36
  %40 = shl nuw nsw i32 %38, 8
  %41 = mul nuw nsw i32 %38, 25
  %42 = add nsw i32 %25, %41
  br label %45, !dbg !93

43:                                               ; preds = %133
  %44 = fadd contract double %37, %135, !dbg !94
  br label %138, !dbg !95

45:                                               ; preds = %39, %133
  %46 = phi i32 [ %8, %39 ], [ %136, %133 ]
  %47 = phi double [ 0.000000e+00, %39 ], [ %135, %133 ]
  %48 = sub nsw i32 %46, %4
  %49 = mul nsw i32 %48, 5
  %50 = icmp sgt i32 %46, 15
  %51 = shl nuw nsw i32 %46, 4
  %52 = add nuw nsw i32 %51, %40
  %53 = add nsw i32 %42, %49
  %54 = or i32 %9, %46, !dbg !96
  %55 = icmp slt i32 %54, 0, !dbg !96
  %56 = or i1 %50, %12
  %57 = select i1 %55, i1 true, i1 %56, !dbg !96
  br i1 %57, label %68, label %58, !dbg !96

58:                                               ; preds = %45
  %59 = add nsw i32 %52, %9, !dbg !97
  %60 = sext i32 %59 to i64, !dbg !98
  %61 = getelementptr inbounds double, ptr %2, i64 %60, !dbg !98
  %62 = load double, ptr %61, align 8, !dbg !98, !tbaa !36
  %63 = add i32 %53, %9, !dbg !99
  %64 = sext i32 %63 to i64, !dbg !100
  %65 = getelementptr inbounds double, ptr %0, i64 %64, !dbg !100
  %66 = load double, ptr %65, align 8, !dbg !100, !tbaa !36
  %67 = fmul contract double %62, %66, !dbg !101
  br label %68

68:                                               ; preds = %45, %58
  %69 = phi double [ %67, %58 ], [ 0.000000e+00, %45 ]
  %70 = fadd contract double %47, %69, !dbg !102
  %71 = or i32 %13, %46, !dbg !96
  %72 = icmp slt i32 %71, 0, !dbg !96
  %73 = or i1 %50, %14
  %74 = select i1 %72, i1 true, i1 %73, !dbg !96
  br i1 %74, label %85, label %75, !dbg !96

75:                                               ; preds = %68
  %76 = add nsw i32 %52, %13, !dbg !97
  %77 = sext i32 %76 to i64, !dbg !98
  %78 = getelementptr inbounds double, ptr %2, i64 %77, !dbg !98
  %79 = load double, ptr %78, align 8, !dbg !98, !tbaa !36
  %80 = add i32 %53, %13, !dbg !99
  %81 = sext i32 %80 to i64, !dbg !100
  %82 = getelementptr inbounds double, ptr %0, i64 %81, !dbg !100
  %83 = load double, ptr %82, align 8, !dbg !100, !tbaa !36
  %84 = fmul contract double %79, %83, !dbg !101
  br label %85

85:                                               ; preds = %68, %75
  %86 = phi double [ %84, %75 ], [ 0.000000e+00, %68 ]
  %87 = fadd contract double %70, %86, !dbg !102
  %88 = icmp slt i32 %46, 0, !dbg !96
  %89 = or i1 %50, %15
  %90 = select i1 %88, i1 true, i1 %89, !dbg !96
  br i1 %90, label %101, label %91, !dbg !96

91:                                               ; preds = %85
  %92 = or disjoint i32 %52, %5, !dbg !97
  %93 = zext nneg i32 %92 to i64, !dbg !98
  %94 = getelementptr inbounds nuw double, ptr %2, i64 %93, !dbg !98
  %95 = load double, ptr %94, align 8, !dbg !98, !tbaa !36
  %96 = add i32 %53, %5, !dbg !99
  %97 = sext i32 %96 to i64, !dbg !100
  %98 = getelementptr inbounds double, ptr %0, i64 %97, !dbg !100
  %99 = load double, ptr %98, align 8, !dbg !100, !tbaa !36
  %100 = fmul contract double %95, %99, !dbg !101
  br label %101

101:                                              ; preds = %85, %91
  %102 = phi double [ %100, %91 ], [ 0.000000e+00, %85 ]
  %103 = fadd contract double %87, %102, !dbg !102
  %104 = icmp slt i32 %46, 0, !dbg !96
  %105 = or i1 %50, %17
  %106 = select i1 %104, i1 true, i1 %105, !dbg !96
  br i1 %106, label %117, label %107, !dbg !96

107:                                              ; preds = %101
  %108 = add nuw nsw i32 %52, %16, !dbg !97
  %109 = zext nneg i32 %108 to i64, !dbg !98
  %110 = getelementptr inbounds nuw double, ptr %2, i64 %109, !dbg !98
  %111 = load double, ptr %110, align 8, !dbg !98, !tbaa !36
  %112 = add i32 %53, %16, !dbg !99
  %113 = sext i32 %112 to i64, !dbg !100
  %114 = getelementptr inbounds double, ptr %0, i64 %113, !dbg !100
  %115 = load double, ptr %114, align 8, !dbg !100, !tbaa !36
  %116 = fmul contract double %111, %115, !dbg !101
  br label %117

117:                                              ; preds = %101, %107
  %118 = phi double [ %116, %107 ], [ 0.000000e+00, %101 ]
  %119 = fadd contract double %103, %118, !dbg !102
  %120 = icmp slt i32 %46, 0, !dbg !96
  %121 = or i1 %50, %19
  %122 = select i1 %120, i1 true, i1 %121, !dbg !96
  br i1 %122, label %133, label %123, !dbg !96

123:                                              ; preds = %117
  %124 = add nuw nsw i32 %52, %18, !dbg !97
  %125 = zext nneg i32 %124 to i64, !dbg !98
  %126 = getelementptr inbounds nuw double, ptr %2, i64 %125, !dbg !98
  %127 = load double, ptr %126, align 8, !dbg !98, !tbaa !36
  %128 = add i32 %53, %18, !dbg !99
  %129 = sext i32 %128 to i64, !dbg !100
  %130 = getelementptr inbounds double, ptr %0, i64 %129, !dbg !100
  %131 = load double, ptr %130, align 8, !dbg !100, !tbaa !36
  %132 = fmul contract double %127, %131, !dbg !101
  br label %133

133:                                              ; preds = %117, %123
  %134 = phi double [ %132, %123 ], [ 0.000000e+00, %117 ]
  %135 = fadd contract double %119, %134, !dbg !102
  %136 = add nsw i32 %46, 1, !dbg !103
  %137 = icmp eq i32 %46, %20, !dbg !104
  br i1 %137, label %43, label %45, !dbg !93, !llvm.loop !105

138:                                              ; preds = %36, %43
  %139 = phi double [ %44, %43 ], [ %37, %36 ], !dbg !102
  %140 = add nuw nsw i32 %38, 1, !dbg !107
  %141 = icmp eq i32 %140, 32, !dbg !108
  br i1 %141, label %27, label %36, !dbg !81, !llvm.loop !109
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17ExecuteThirdLayerPdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !111 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !112
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !114
  %6 = or i32 %4, %5
  %7 = icmp samesign ult i32 %6, 8
  %8 = add nsw i32 %4, -2
  %9 = add nsw i32 %5, -2
  %10 = shl nuw nsw i32 %4, 3
  %11 = add nuw nsw i32 %10, %5
  %12 = icmp samesign ugt i32 %5, 9
  %13 = add nsw i32 %5, -1
  %14 = icmp samesign ugt i32 %5, 8
  %15 = icmp samesign ugt i32 %5, 7
  %16 = add nuw nsw i32 %5, 1
  %17 = icmp samesign ugt i32 %5, 6
  %18 = add nuw nsw i32 %5, 2
  %19 = icmp samesign ugt i32 %5, 5
  %20 = add nuw nsw i32 %4, 2
  br label %21, !dbg !116

21:                                               ; preds = %3, %27
  %22 = phi i32 [ 0, %3 ], [ %34, %27 ]
  %23 = mul nuw nsw i32 %22, 800
  %24 = sub nsw i32 %23, %5
  %25 = add nsw i32 %24, 12
  br label %36, !dbg !117

26:                                               ; preds = %27
  ret void, !dbg !118

27:                                               ; preds = %138
  %28 = fcmp contract olt double %139, 0.000000e+00, !dbg !119
  %29 = select i1 %28, double 0.000000e+00, double %139, !dbg !119
  %30 = shl nuw nsw i32 %22, 6, !dbg !120
  %31 = add nuw nsw i32 %11, %30, !dbg !121
  %32 = zext nneg i32 %31 to i64, !dbg !122
  %33 = getelementptr inbounds nuw double, ptr %1, i64 %32, !dbg !122
  store double %29, ptr %33, align 8, !dbg !123, !tbaa !36
  %34 = add nuw nsw i32 %22, 1, !dbg !124
  %35 = icmp eq i32 %34, 64, !dbg !125
  br i1 %35, label %26, label %21, !dbg !116, !llvm.loop !126

36:                                               ; preds = %21, %138
  %37 = phi double [ 0.000000e+00, %21 ], [ %139, %138 ]
  %38 = phi i32 [ 0, %21 ], [ %140, %138 ]
  br i1 %7, label %39, label %138, !dbg !128

39:                                               ; preds = %36
  %40 = shl nuw nsw i32 %38, 6
  %41 = mul nuw nsw i32 %38, 25
  %42 = add nsw i32 %25, %41
  br label %45, !dbg !129

43:                                               ; preds = %133
  %44 = fadd contract double %37, %135, !dbg !130
  br label %138, !dbg !131

45:                                               ; preds = %39, %133
  %46 = phi i32 [ %8, %39 ], [ %136, %133 ]
  %47 = phi double [ 0.000000e+00, %39 ], [ %135, %133 ]
  %48 = sub nsw i32 %46, %4
  %49 = mul nsw i32 %48, 5
  %50 = icmp sgt i32 %46, 7
  %51 = shl nuw nsw i32 %46, 3
  %52 = add nuw nsw i32 %51, %40
  %53 = add nsw i32 %42, %49
  %54 = or i32 %9, %46, !dbg !132
  %55 = icmp slt i32 %54, 0, !dbg !132
  %56 = or i1 %50, %12
  %57 = select i1 %55, i1 true, i1 %56, !dbg !132
  br i1 %57, label %68, label %58, !dbg !132

58:                                               ; preds = %45
  %59 = add nsw i32 %52, %9, !dbg !133
  %60 = sext i32 %59 to i64, !dbg !134
  %61 = getelementptr inbounds double, ptr %2, i64 %60, !dbg !134
  %62 = load double, ptr %61, align 8, !dbg !134, !tbaa !36
  %63 = add i32 %53, %9, !dbg !135
  %64 = sext i32 %63 to i64, !dbg !136
  %65 = getelementptr inbounds double, ptr %0, i64 %64, !dbg !136
  %66 = load double, ptr %65, align 8, !dbg !136, !tbaa !36
  %67 = fmul contract double %62, %66, !dbg !137
  br label %68

68:                                               ; preds = %45, %58
  %69 = phi double [ %67, %58 ], [ 0.000000e+00, %45 ]
  %70 = fadd contract double %47, %69, !dbg !138
  %71 = or i32 %13, %46, !dbg !132
  %72 = icmp slt i32 %71, 0, !dbg !132
  %73 = or i1 %50, %14
  %74 = select i1 %72, i1 true, i1 %73, !dbg !132
  br i1 %74, label %85, label %75, !dbg !132

75:                                               ; preds = %68
  %76 = add nsw i32 %52, %13, !dbg !133
  %77 = sext i32 %76 to i64, !dbg !134
  %78 = getelementptr inbounds double, ptr %2, i64 %77, !dbg !134
  %79 = load double, ptr %78, align 8, !dbg !134, !tbaa !36
  %80 = add i32 %53, %13, !dbg !135
  %81 = sext i32 %80 to i64, !dbg !136
  %82 = getelementptr inbounds double, ptr %0, i64 %81, !dbg !136
  %83 = load double, ptr %82, align 8, !dbg !136, !tbaa !36
  %84 = fmul contract double %79, %83, !dbg !137
  br label %85

85:                                               ; preds = %68, %75
  %86 = phi double [ %84, %75 ], [ 0.000000e+00, %68 ]
  %87 = fadd contract double %70, %86, !dbg !138
  %88 = icmp slt i32 %46, 0, !dbg !132
  %89 = or i1 %50, %15
  %90 = select i1 %88, i1 true, i1 %89, !dbg !132
  br i1 %90, label %101, label %91, !dbg !132

91:                                               ; preds = %85
  %92 = or disjoint i32 %52, %5, !dbg !133
  %93 = zext nneg i32 %92 to i64, !dbg !134
  %94 = getelementptr inbounds nuw double, ptr %2, i64 %93, !dbg !134
  %95 = load double, ptr %94, align 8, !dbg !134, !tbaa !36
  %96 = add i32 %53, %5, !dbg !135
  %97 = sext i32 %96 to i64, !dbg !136
  %98 = getelementptr inbounds double, ptr %0, i64 %97, !dbg !136
  %99 = load double, ptr %98, align 8, !dbg !136, !tbaa !36
  %100 = fmul contract double %95, %99, !dbg !137
  br label %101

101:                                              ; preds = %85, %91
  %102 = phi double [ %100, %91 ], [ 0.000000e+00, %85 ]
  %103 = fadd contract double %87, %102, !dbg !138
  %104 = icmp slt i32 %46, 0, !dbg !132
  %105 = or i1 %50, %17
  %106 = select i1 %104, i1 true, i1 %105, !dbg !132
  br i1 %106, label %117, label %107, !dbg !132

107:                                              ; preds = %101
  %108 = add nuw nsw i32 %52, %16, !dbg !133
  %109 = zext nneg i32 %108 to i64, !dbg !134
  %110 = getelementptr inbounds nuw double, ptr %2, i64 %109, !dbg !134
  %111 = load double, ptr %110, align 8, !dbg !134, !tbaa !36
  %112 = add i32 %53, %16, !dbg !135
  %113 = sext i32 %112 to i64, !dbg !136
  %114 = getelementptr inbounds double, ptr %0, i64 %113, !dbg !136
  %115 = load double, ptr %114, align 8, !dbg !136, !tbaa !36
  %116 = fmul contract double %111, %115, !dbg !137
  br label %117

117:                                              ; preds = %101, %107
  %118 = phi double [ %116, %107 ], [ 0.000000e+00, %101 ]
  %119 = fadd contract double %103, %118, !dbg !138
  %120 = icmp slt i32 %46, 0, !dbg !132
  %121 = or i1 %50, %19
  %122 = select i1 %120, i1 true, i1 %121, !dbg !132
  br i1 %122, label %133, label %123, !dbg !132

123:                                              ; preds = %117
  %124 = add nuw nsw i32 %52, %18, !dbg !133
  %125 = zext nneg i32 %124 to i64, !dbg !134
  %126 = getelementptr inbounds nuw double, ptr %2, i64 %125, !dbg !134
  %127 = load double, ptr %126, align 8, !dbg !134, !tbaa !36
  %128 = add i32 %53, %18, !dbg !135
  %129 = sext i32 %128 to i64, !dbg !136
  %130 = getelementptr inbounds double, ptr %0, i64 %129, !dbg !136
  %131 = load double, ptr %130, align 8, !dbg !136, !tbaa !36
  %132 = fmul contract double %127, %131, !dbg !137
  br label %133

133:                                              ; preds = %117, %123
  %134 = phi double [ %132, %123 ], [ 0.000000e+00, %117 ]
  %135 = fadd contract double %119, %134, !dbg !138
  %136 = add nsw i32 %46, 1, !dbg !139
  %137 = icmp eq i32 %46, %20, !dbg !140
  br i1 %137, label %43, label %45, !dbg !129, !llvm.loop !141

138:                                              ; preds = %36, %43
  %139 = phi double [ %44, %43 ], [ %37, %36 ], !dbg !138
  %140 = add nuw nsw i32 %38, 1, !dbg !143
  %141 = icmp eq i32 %140, 32, !dbg !144
  br i1 %141, label %27, label %36, !dbg !117, !llvm.loop !145
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z18ExecuteFourthLayerPdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !147 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !148
  %5 = shl nuw nsw i32 %4, 10
  %6 = getelementptr inbounds nuw i8, ptr %2, i64 8, !dbg !150
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !150
  %8 = getelementptr inbounds nuw i8, ptr %2, i64 16, !dbg !150
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !150
  %10 = getelementptr inbounds nuw i8, ptr %2, i64 24, !dbg !150
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !150
  %12 = getelementptr inbounds nuw i8, ptr %2, i64 40, !dbg !150
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !150
  %14 = getelementptr inbounds nuw i8, ptr %2, i64 48, !dbg !150
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !150
  %16 = getelementptr inbounds nuw i8, ptr %2, i64 56, !dbg !150
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !150
  %18 = getelementptr inbounds nuw i8, ptr %2, i64 72, !dbg !150
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !150
  %20 = getelementptr inbounds nuw i8, ptr %2, i64 80, !dbg !150
  %21 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !150
  %22 = getelementptr inbounds nuw i8, ptr %2, i64 88, !dbg !150
  %23 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !150
  %24 = getelementptr inbounds nuw i8, ptr %2, i64 104, !dbg !150
  %25 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !150
  %26 = getelementptr inbounds nuw i8, ptr %2, i64 112, !dbg !150
  %27 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !150
  %28 = getelementptr inbounds nuw i8, ptr %2, i64 120, !dbg !150
  %29 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !150
  %30 = getelementptr inbounds i8, ptr %2, i64 32, !dbg !150
  %31 = getelementptr inbounds i8, ptr %0, i64 32, !dbg !150
  %32 = getelementptr inbounds i8, ptr %2, i64 64, !dbg !150
  %33 = getelementptr inbounds i8, ptr %0, i64 64, !dbg !150
  %34 = getelementptr inbounds i8, ptr %2, i64 96, !dbg !150
  %35 = getelementptr inbounds i8, ptr %0, i64 96, !dbg !150
  br label %36, !dbg !150

36:                                               ; preds = %3, %36
  %37 = phi i32 [ 0, %3 ], [ %169, %36 ]
  %38 = phi double [ 0.000000e+00, %3 ], [ %168, %36 ]
  %39 = shl nuw nsw i32 %37, 4
  %40 = add nuw nsw i32 %5, %39, !dbg !151
  %41 = zext nneg i32 %39 to i64, !dbg !152
  %42 = getelementptr inbounds nuw double, ptr %2, i64 %41, !dbg !152
  %43 = load double, ptr %42, align 8, !dbg !152, !tbaa !36
  %44 = zext nneg i32 %40 to i64, !dbg !153
  %45 = getelementptr inbounds nuw double, ptr %0, i64 %44, !dbg !153
  %46 = load double, ptr %45, align 8, !dbg !153, !tbaa !36
  %47 = fmul contract double %43, %46, !dbg !154
  %48 = fadd contract double %38, %47, !dbg !155
  %49 = zext nneg i32 %39 to i64, !dbg !152
  %50 = getelementptr inbounds nuw double, ptr %6, i64 %49, !dbg !152
  %51 = load double, ptr %50, align 8, !dbg !152, !tbaa !36
  %52 = zext nneg i32 %40 to i64, !dbg !153
  %53 = getelementptr inbounds nuw double, ptr %7, i64 %52, !dbg !153
  %54 = load double, ptr %53, align 8, !dbg !153, !tbaa !36
  %55 = fmul contract double %51, %54, !dbg !154
  %56 = fadd contract double %48, %55, !dbg !155
  %57 = zext nneg i32 %39 to i64, !dbg !152
  %58 = getelementptr inbounds nuw double, ptr %8, i64 %57, !dbg !152
  %59 = load double, ptr %58, align 8, !dbg !152, !tbaa !36
  %60 = zext nneg i32 %40 to i64, !dbg !153
  %61 = getelementptr inbounds nuw double, ptr %9, i64 %60, !dbg !153
  %62 = load double, ptr %61, align 8, !dbg !153, !tbaa !36
  %63 = fmul contract double %59, %62, !dbg !154
  %64 = fadd contract double %56, %63, !dbg !155
  %65 = zext nneg i32 %39 to i64, !dbg !152
  %66 = getelementptr inbounds nuw double, ptr %10, i64 %65, !dbg !152
  %67 = load double, ptr %66, align 8, !dbg !152, !tbaa !36
  %68 = zext nneg i32 %40 to i64, !dbg !153
  %69 = getelementptr inbounds nuw double, ptr %11, i64 %68, !dbg !153
  %70 = load double, ptr %69, align 8, !dbg !153, !tbaa !36
  %71 = fmul contract double %67, %70, !dbg !154
  %72 = fadd contract double %64, %71, !dbg !155
  %73 = zext nneg i32 %39 to i64, !dbg !152
  %74 = getelementptr inbounds double, ptr %30, i64 %73, !dbg !152
  %75 = load double, ptr %74, align 8, !dbg !152, !tbaa !36
  %76 = zext nneg i32 %40 to i64, !dbg !153
  %77 = getelementptr inbounds double, ptr %31, i64 %76, !dbg !153
  %78 = load double, ptr %77, align 8, !dbg !153, !tbaa !36
  %79 = fmul contract double %75, %78, !dbg !154
  %80 = fadd contract double %72, %79, !dbg !155
  %81 = zext nneg i32 %39 to i64, !dbg !152
  %82 = getelementptr inbounds nuw double, ptr %12, i64 %81, !dbg !152
  %83 = load double, ptr %82, align 8, !dbg !152, !tbaa !36
  %84 = zext nneg i32 %40 to i64, !dbg !153
  %85 = getelementptr inbounds nuw double, ptr %13, i64 %84, !dbg !153
  %86 = load double, ptr %85, align 8, !dbg !153, !tbaa !36
  %87 = fmul contract double %83, %86, !dbg !154
  %88 = fadd contract double %80, %87, !dbg !155
  %89 = zext nneg i32 %39 to i64, !dbg !152
  %90 = getelementptr inbounds nuw double, ptr %14, i64 %89, !dbg !152
  %91 = load double, ptr %90, align 8, !dbg !152, !tbaa !36
  %92 = zext nneg i32 %40 to i64, !dbg !153
  %93 = getelementptr inbounds nuw double, ptr %15, i64 %92, !dbg !153
  %94 = load double, ptr %93, align 8, !dbg !153, !tbaa !36
  %95 = fmul contract double %91, %94, !dbg !154
  %96 = fadd contract double %88, %95, !dbg !155
  %97 = zext nneg i32 %39 to i64, !dbg !152
  %98 = getelementptr inbounds nuw double, ptr %16, i64 %97, !dbg !152
  %99 = load double, ptr %98, align 8, !dbg !152, !tbaa !36
  %100 = zext nneg i32 %40 to i64, !dbg !153
  %101 = getelementptr inbounds nuw double, ptr %17, i64 %100, !dbg !153
  %102 = load double, ptr %101, align 8, !dbg !153, !tbaa !36
  %103 = fmul contract double %99, %102, !dbg !154
  %104 = fadd contract double %96, %103, !dbg !155
  %105 = zext nneg i32 %39 to i64, !dbg !152
  %106 = getelementptr inbounds double, ptr %32, i64 %105, !dbg !152
  %107 = load double, ptr %106, align 8, !dbg !152, !tbaa !36
  %108 = zext nneg i32 %40 to i64, !dbg !153
  %109 = getelementptr inbounds double, ptr %33, i64 %108, !dbg !153
  %110 = load double, ptr %109, align 8, !dbg !153, !tbaa !36
  %111 = fmul contract double %107, %110, !dbg !154
  %112 = fadd contract double %104, %111, !dbg !155
  %113 = zext nneg i32 %39 to i64, !dbg !152
  %114 = getelementptr inbounds nuw double, ptr %18, i64 %113, !dbg !152
  %115 = load double, ptr %114, align 8, !dbg !152, !tbaa !36
  %116 = zext nneg i32 %40 to i64, !dbg !153
  %117 = getelementptr inbounds nuw double, ptr %19, i64 %116, !dbg !153
  %118 = load double, ptr %117, align 8, !dbg !153, !tbaa !36
  %119 = fmul contract double %115, %118, !dbg !154
  %120 = fadd contract double %112, %119, !dbg !155
  %121 = zext nneg i32 %39 to i64, !dbg !152
  %122 = getelementptr inbounds nuw double, ptr %20, i64 %121, !dbg !152
  %123 = load double, ptr %122, align 8, !dbg !152, !tbaa !36
  %124 = zext nneg i32 %40 to i64, !dbg !153
  %125 = getelementptr inbounds nuw double, ptr %21, i64 %124, !dbg !153
  %126 = load double, ptr %125, align 8, !dbg !153, !tbaa !36
  %127 = fmul contract double %123, %126, !dbg !154
  %128 = fadd contract double %120, %127, !dbg !155
  %129 = zext nneg i32 %39 to i64, !dbg !152
  %130 = getelementptr inbounds nuw double, ptr %22, i64 %129, !dbg !152
  %131 = load double, ptr %130, align 8, !dbg !152, !tbaa !36
  %132 = zext nneg i32 %40 to i64, !dbg !153
  %133 = getelementptr inbounds nuw double, ptr %23, i64 %132, !dbg !153
  %134 = load double, ptr %133, align 8, !dbg !153, !tbaa !36
  %135 = fmul contract double %131, %134, !dbg !154
  %136 = fadd contract double %128, %135, !dbg !155
  %137 = zext nneg i32 %39 to i64, !dbg !152
  %138 = getelementptr inbounds double, ptr %34, i64 %137, !dbg !152
  %139 = load double, ptr %138, align 8, !dbg !152, !tbaa !36
  %140 = zext nneg i32 %40 to i64, !dbg !153
  %141 = getelementptr inbounds double, ptr %35, i64 %140, !dbg !153
  %142 = load double, ptr %141, align 8, !dbg !153, !tbaa !36
  %143 = fmul contract double %139, %142, !dbg !154
  %144 = fadd contract double %136, %143, !dbg !155
  %145 = zext nneg i32 %39 to i64, !dbg !152
  %146 = getelementptr inbounds nuw double, ptr %24, i64 %145, !dbg !152
  %147 = load double, ptr %146, align 8, !dbg !152, !tbaa !36
  %148 = zext nneg i32 %40 to i64, !dbg !153
  %149 = getelementptr inbounds nuw double, ptr %25, i64 %148, !dbg !153
  %150 = load double, ptr %149, align 8, !dbg !153, !tbaa !36
  %151 = fmul contract double %147, %150, !dbg !154
  %152 = fadd contract double %144, %151, !dbg !155
  %153 = zext nneg i32 %39 to i64, !dbg !152
  %154 = getelementptr inbounds nuw double, ptr %26, i64 %153, !dbg !152
  %155 = load double, ptr %154, align 8, !dbg !152, !tbaa !36
  %156 = zext nneg i32 %40 to i64, !dbg !153
  %157 = getelementptr inbounds nuw double, ptr %27, i64 %156, !dbg !153
  %158 = load double, ptr %157, align 8, !dbg !153, !tbaa !36
  %159 = fmul contract double %155, %158, !dbg !154
  %160 = fadd contract double %152, %159, !dbg !155
  %161 = zext nneg i32 %39 to i64, !dbg !152
  %162 = getelementptr inbounds nuw double, ptr %28, i64 %161, !dbg !152
  %163 = load double, ptr %162, align 8, !dbg !152, !tbaa !36
  %164 = zext nneg i32 %40 to i64, !dbg !153
  %165 = getelementptr inbounds nuw double, ptr %29, i64 %164, !dbg !153
  %166 = load double, ptr %165, align 8, !dbg !153, !tbaa !36
  %167 = fmul contract double %163, %166, !dbg !154
  %168 = fadd contract double %160, %167, !dbg !155
  %169 = add nuw nsw i32 %37, 1, !dbg !156
  %170 = icmp eq i32 %169, 64, !dbg !157
  br i1 %170, label %171, label %36, !dbg !150, !llvm.loop !158

171:                                              ; preds = %36
  %172 = zext nneg i32 %4 to i64, !dbg !160
  %173 = getelementptr inbounds nuw double, ptr %1, i64 %172, !dbg !160
  store double %168, ptr %173, align 8, !dbg !161, !tbaa !36
  ret void, !dbg !162
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17ExecuteFifthLayerPdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !163 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !164
  %5 = icmp samesign ult i32 %4, 9, !dbg !166
  br i1 %5, label %6, label %35, !dbg !166

6:                                                ; preds = %3
  %7 = shl nuw nsw i32 %4, 6
  br label %11, !dbg !167

8:                                                ; preds = %11
  %9 = zext nneg i32 %4 to i64, !dbg !168
  %10 = getelementptr inbounds nuw double, ptr %1, i64 %9, !dbg !168
  store double %32, ptr %10, align 8, !dbg !169, !tbaa !36
  br label %35, !dbg !170

11:                                               ; preds = %11, %6
  %12 = phi i32 [ 0, %6 ], [ %33, %11 ]
  %13 = phi double [ 0.000000e+00, %6 ], [ %32, %11 ]
  %14 = zext nneg i32 %12 to i64, !dbg !171
  %15 = getelementptr inbounds nuw double, ptr %2, i64 %14, !dbg !171
  %16 = load double, ptr %15, align 8, !dbg !171, !tbaa !36
  %17 = add nuw nsw i32 %12, %7, !dbg !172
  %18 = zext nneg i32 %17 to i64, !dbg !173
  %19 = getelementptr inbounds nuw double, ptr %0, i64 %18, !dbg !173
  %20 = load double, ptr %19, align 8, !dbg !173, !tbaa !36
  %21 = fmul contract double %16, %20, !dbg !174
  %22 = fadd contract double %13, %21, !dbg !175
  %23 = or disjoint i32 %12, 1, !dbg !176
  %24 = zext nneg i32 %23 to i64, !dbg !171
  %25 = getelementptr inbounds nuw double, ptr %2, i64 %24, !dbg !171
  %26 = load double, ptr %25, align 8, !dbg !171, !tbaa !36
  %27 = add nuw nsw i32 %23, %7, !dbg !172
  %28 = zext nneg i32 %27 to i64, !dbg !173
  %29 = getelementptr inbounds nuw double, ptr %0, i64 %28, !dbg !173
  %30 = load double, ptr %29, align 8, !dbg !173, !tbaa !36
  %31 = fmul contract double %26, %30, !dbg !174
  %32 = fadd contract double %22, %31, !dbg !175
  %33 = add nuw nsw i32 %12, 2, !dbg !176
  %34 = icmp eq i32 %33, 64, !dbg !177
  br i1 %34, label %8, label %11, !dbg !167, !llvm.loop !178

35:                                               ; preds = %8, %3
  ret void, !dbg !180
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z8pooling1PdS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #0 !dbg !181 {
  %10 = icmp sgt i32 %2, 0, !dbg !182
  br i1 %10, label %11, label %28, !dbg !183

11:                                               ; preds = %9
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !184
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !186
  %14 = and i32 %12, 1
  %15 = and i32 %14, %13
  %16 = icmp eq i32 %15, 0
  %17 = add nsw i32 %13, -1
  %18 = tail call i32 @llvm.umin.i32(i32 %13, i32 30)
  %19 = add nuw nsw i32 %18, 1
  %20 = icmp sgt i32 %17, %19
  %21 = add nsw i32 %12, -1
  %22 = tail call i32 @llvm.umin.i32(i32 %12, i32 30)
  %23 = add nuw nsw i32 %22, 1
  %24 = icmp sgt i32 %21, %23
  %25 = shl nsw i32 %17, 3
  %26 = ashr exact i32 %21, 1
  %27 = add nsw i32 %26, %25
  br label %29, !dbg !183

28:                                               ; preds = %63, %9
  ret void, !dbg !188

29:                                               ; preds = %11, %63
  %30 = phi i32 [ 0, %11 ], [ %64, %63 ]
  br i1 %16, label %63, label %31, !dbg !189

31:                                               ; preds = %29
  br i1 %20, label %55, label %32, !dbg !190

32:                                               ; preds = %31
  %33 = shl nsw i32 %30, 10
  br label %34, !dbg !190

34:                                               ; preds = %32, %51
  %35 = phi i32 [ %17, %32 ], [ %53, %51 ]
  %36 = phi double [ 0.000000e+00, %32 ], [ %52, %51 ]
  br i1 %24, label %51, label %37, !dbg !191

37:                                               ; preds = %34
  %38 = shl nsw i32 %35, 5
  %39 = add nsw i32 %38, %33
  br label %40, !dbg !191

40:                                               ; preds = %37, %40
  %41 = phi i32 [ %21, %37 ], [ %49, %40 ]
  %42 = phi double [ %36, %37 ], [ %48, %40 ]
  %43 = add nsw i32 %39, %41, !dbg !192
  %44 = sext i32 %43 to i64, !dbg !193
  %45 = getelementptr inbounds double, ptr %0, i64 %44, !dbg !193
  %46 = load double, ptr %45, align 8, !dbg !193, !tbaa !36
  %47 = fcmp contract olt double %42, %46, !dbg !194
  %48 = select i1 %47, double %46, double %42, !dbg !194
  %49 = add nsw i32 %41, 1, !dbg !195
  %50 = icmp sgt i32 %41, %22, !dbg !191
  br i1 %50, label %51, label %40, !dbg !191, !llvm.loop !196

51:                                               ; preds = %40, %34
  %52 = phi double [ %36, %34 ], [ %48, %40 ], !dbg !198
  %53 = add nsw i32 %35, 1, !dbg !199
  %54 = icmp sgt i32 %35, %18, !dbg !190
  br i1 %54, label %55, label %34, !dbg !190, !llvm.loop !200

55:                                               ; preds = %51, %31
  %56 = phi double [ 0.000000e+00, %31 ], [ %52, %51 ], !dbg !202
  %57 = fcmp contract olt double %56, 0.000000e+00, !dbg !203
  %58 = select i1 %57, double 0.000000e+00, double %56, !dbg !203
  %59 = shl nsw i32 %30, 8, !dbg !204
  %60 = add i32 %27, %59, !dbg !205
  %61 = sext i32 %60 to i64, !dbg !206
  %62 = getelementptr inbounds double, ptr %1, i64 %61, !dbg !206
  store double %58, ptr %62, align 8, !dbg !207, !tbaa !36
  br label %63, !dbg !208

63:                                               ; preds = %29, %55
  %64 = add nuw nsw i32 %30, 1, !dbg !209
  %65 = icmp eq i32 %64, %2, !dbg !182
  br i1 %65, label %28, label %29, !dbg !183, !llvm.loop !210
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z8pooling2PdS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #0 !dbg !212 {
  %10 = icmp sgt i32 %2, 0, !dbg !213
  br i1 %10, label %11, label %30, !dbg !214

11:                                               ; preds = %9
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !215
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !217
  %14 = and i32 %13, 1009
  %15 = icmp eq i32 %14, 1
  %16 = and i32 %12, 1009
  %17 = icmp eq i32 %16, 1
  %18 = and i1 %15, %17
  %19 = add nsw i32 %13, -1
  %20 = tail call i32 @llvm.umin.i32(i32 %13, i32 14)
  %21 = add nuw nsw i32 %20, 1
  %22 = icmp sgt i32 %19, %21
  %23 = add nsw i32 %12, -1
  %24 = tail call i32 @llvm.umin.i32(i32 %12, i32 14)
  %25 = add nuw nsw i32 %24, 1
  %26 = icmp sgt i32 %23, %25
  %27 = shl nuw nsw i32 %19, 2
  %28 = lshr exact i32 %23, 1
  %29 = add nuw i32 %27, %28, !dbg !214
  br label %31, !dbg !214

30:                                               ; preds = %69, %9
  ret void, !dbg !219

31:                                               ; preds = %11, %69
  %32 = phi i32 [ 0, %11 ], [ %70, %69 ]
  br i1 %18, label %33, label %69, !dbg !220

33:                                               ; preds = %31
  br i1 %22, label %63, label %34, !dbg !221

34:                                               ; preds = %33
  %35 = shl nsw i32 %32, 8
  br label %36, !dbg !221

36:                                               ; preds = %34, %55
  %37 = phi i32 [ %19, %34 ], [ %58, %55 ]
  %38 = phi double [ 0.000000e+00, %34 ], [ %57, %55 ]
  %39 = phi i32 [ 0, %34 ], [ %56, %55 ]
  br i1 %26, label %55, label %40, !dbg !222

40:                                               ; preds = %36
  %41 = shl nsw i32 %37, 4
  %42 = add nuw nsw i32 %41, %35
  br label %43, !dbg !222

43:                                               ; preds = %40, %43
  %44 = phi i32 [ %23, %40 ], [ %53, %43 ]
  %45 = phi double [ %38, %40 ], [ %51, %43 ]
  %46 = phi i32 [ %39, %40 ], [ %52, %43 ]
  %47 = add nuw nsw i32 %42, %44, !dbg !223
  %48 = zext nneg i32 %47 to i64, !dbg !224
  %49 = getelementptr inbounds nuw double, ptr %0, i64 %48, !dbg !224
  %50 = load double, ptr %49, align 8, !dbg !224, !tbaa !36
  %51 = fadd contract double %45, %50, !dbg !225
  %52 = add nsw i32 %46, 1, !dbg !226
  %53 = add nuw nsw i32 %44, 1, !dbg !227
  %54 = icmp sgt i32 %44, %24, !dbg !222
  br i1 %54, label %55, label %43, !dbg !222, !llvm.loop !228

55:                                               ; preds = %43, %36
  %56 = phi i32 [ %39, %36 ], [ %52, %43 ], !dbg !230
  %57 = phi double [ %38, %36 ], [ %51, %43 ], !dbg !230
  %58 = add nuw nsw i32 %37, 1, !dbg !231
  %59 = icmp sgt i32 %37, %20, !dbg !221
  br i1 %59, label %60, label %36, !dbg !221, !llvm.loop !232

60:                                               ; preds = %55
  %61 = sitofp i32 %56 to double, !dbg !234
  %62 = fdiv contract double %57, %61, !dbg !234
  br label %63, !dbg !234

63:                                               ; preds = %60, %33
  %64 = phi double [ 0x7FF8000000000000, %33 ], [ %62, %60 ], !dbg !235
  %65 = shl nsw i32 %32, 6, !dbg !236
  %66 = or disjoint i32 %65, %29
  %67 = zext nneg i32 %66 to i64, !dbg !237
  %68 = getelementptr inbounds nuw double, ptr %1, i64 %67, !dbg !237
  store double %64, ptr %68, align 8, !dbg !238, !tbaa !36
  br label %69, !dbg !239

69:                                               ; preds = %31, %63
  %70 = add nuw nsw i32 %32, 1, !dbg !240
  %71 = icmp eq i32 %70, %2, !dbg !213
  br i1 %71, label %30, label %31, !dbg !214, !llvm.loop !241
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z8pooling3PdS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #0 !dbg !243 {
  %10 = icmp sgt i32 %2, 0, !dbg !244
  br i1 %10, label %11, label %30, !dbg !245

11:                                               ; preds = %9
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !246
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !248
  %14 = and i32 %13, 1017
  %15 = icmp eq i32 %14, 1
  %16 = and i32 %12, 1017
  %17 = icmp eq i32 %16, 1
  %18 = and i1 %15, %17
  %19 = add nsw i32 %13, -1
  %20 = tail call i32 @llvm.umin.i32(i32 %13, i32 6)
  %21 = add nuw nsw i32 %20, 1
  %22 = icmp sgt i32 %19, %21
  %23 = add nsw i32 %12, -1
  %24 = tail call i32 @llvm.umin.i32(i32 %12, i32 6)
  %25 = add nuw nsw i32 %24, 1
  %26 = icmp sgt i32 %23, %25
  %27 = shl nuw nsw i32 %19, 1
  %28 = lshr exact i32 %23, 1
  %29 = add nuw i32 %27, %28, !dbg !245
  br label %31, !dbg !245

30:                                               ; preds = %69, %9
  ret void, !dbg !250

31:                                               ; preds = %11, %69
  %32 = phi i32 [ 0, %11 ], [ %70, %69 ]
  br i1 %18, label %33, label %69, !dbg !251

33:                                               ; preds = %31
  br i1 %22, label %63, label %34, !dbg !252

34:                                               ; preds = %33
  %35 = shl nsw i32 %32, 6
  br label %36, !dbg !252

36:                                               ; preds = %34, %55
  %37 = phi i32 [ %19, %34 ], [ %58, %55 ]
  %38 = phi double [ 0.000000e+00, %34 ], [ %57, %55 ]
  %39 = phi i32 [ 0, %34 ], [ %56, %55 ]
  br i1 %26, label %55, label %40, !dbg !253

40:                                               ; preds = %36
  %41 = shl nsw i32 %37, 3
  %42 = add nuw nsw i32 %41, %35
  br label %43, !dbg !253

43:                                               ; preds = %40, %43
  %44 = phi i32 [ %23, %40 ], [ %53, %43 ]
  %45 = phi double [ %38, %40 ], [ %51, %43 ]
  %46 = phi i32 [ %39, %40 ], [ %52, %43 ]
  %47 = add nuw nsw i32 %42, %44, !dbg !254
  %48 = zext nneg i32 %47 to i64, !dbg !255
  %49 = getelementptr inbounds nuw double, ptr %0, i64 %48, !dbg !255
  %50 = load double, ptr %49, align 8, !dbg !255, !tbaa !36
  %51 = fadd contract double %45, %50, !dbg !256
  %52 = add nsw i32 %46, 1, !dbg !257
  %53 = add nuw nsw i32 %44, 1, !dbg !258
  %54 = icmp sgt i32 %44, %24, !dbg !253
  br i1 %54, label %55, label %43, !dbg !253, !llvm.loop !259

55:                                               ; preds = %43, %36
  %56 = phi i32 [ %39, %36 ], [ %52, %43 ], !dbg !261
  %57 = phi double [ %38, %36 ], [ %51, %43 ], !dbg !261
  %58 = add nuw nsw i32 %37, 1, !dbg !262
  %59 = icmp sgt i32 %37, %20, !dbg !252
  br i1 %59, label %60, label %36, !dbg !252, !llvm.loop !263

60:                                               ; preds = %55
  %61 = sitofp i32 %56 to double, !dbg !265
  %62 = fdiv contract double %57, %61, !dbg !265
  br label %63, !dbg !265

63:                                               ; preds = %60, %33
  %64 = phi double [ 0x7FF8000000000000, %33 ], [ %62, %60 ], !dbg !266
  %65 = shl nsw i32 %32, 4, !dbg !267
  %66 = or disjoint i32 %65, %29
  %67 = zext nneg i32 %66 to i64, !dbg !268
  %68 = getelementptr inbounds nuw double, ptr %1, i64 %67, !dbg !268
  store double %64, ptr %68, align 8, !dbg !269, !tbaa !36
  br label %69, !dbg !270

69:                                               ; preds = %31, %63
  %70 = add nuw nsw i32 %32, 1, !dbg !271
  %71 = icmp eq i32 %70, %2, !dbg !244
  br i1 %71, label %30, label %31, !dbg !245, !llvm.loop !272
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10, !11, !12, !13, !14, !15}
!llvm.ident = !{!16, !17}
!nvvmir.version = !{!18}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "CN_cuda.cu", directory: "/home/john/nvidia/Tango/GPU/CifarNet")
!8 = !{ptr @_Z17ExecuteFirstLayerPdPiS0_S0_S_}
!9 = !{ptr @_Z18ExecuteSecondLayerPdS_S_}
!10 = !{ptr @_Z17ExecuteThirdLayerPdS_S_}
!11 = !{ptr @_Z18ExecuteFourthLayerPdS_S_}
!12 = !{ptr @_Z17ExecuteFifthLayerPdS_S_}
!13 = !{ptr @_Z8pooling1PdS_iiiiiii}
!14 = !{ptr @_Z8pooling2PdS_iiiiiii}
!15 = !{ptr @_Z8pooling3PdS_iiiiiii}
!16 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!17 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!18 = !{i32 2, i32 0}
!19 = distinct !DISubprogram(name: "ExecuteFirstLayer", scope: !7, file: !7, line: 273, type: !20, scopeLine: 276, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!20 = !DISubroutineType(types: !21)
!21 = !{}
!22 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !25)
!23 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !24, file: !24, line: 53, type: !20, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!24 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!25 = distinct !DILocation(line: 277, column: 11, scope: !19)
!26 = !DILocation(line: 54, column: 3, scope: !27, inlinedAt: !28)
!27 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !24, file: !24, line: 54, type: !20, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!28 = distinct !DILocation(line: 278, column: 11, scope: !19)
!29 = !DILocation(line: 279, column: 3, scope: !19)
!30 = !DILocation(line: 305, column: 1, scope: !19)
!31 = !DILocation(line: 281, column: 5, scope: !19)
!32 = !DILocation(line: 303, column: 28, scope: !19)
!33 = !DILocation(line: 303, column: 42, scope: !19)
!34 = !DILocation(line: 303, column: 5, scope: !19)
!35 = !DILocation(line: 303, column: 47, scope: !19)
!36 = !{!37, !37, i64 0}
!37 = !{!"double", !38, i64 0}
!38 = !{!"omnipotent char", !39, i64 0}
!39 = !{!"Simple C++ TBAA"}
!40 = !DILocation(line: 279, column: 28, scope: !19)
!41 = !DILocation(line: 279, column: 21, scope: !19)
!42 = distinct !{!42, !29, !43, !44}
!43 = !DILocation(line: 304, column: 3, scope: !19)
!44 = !{!"llvm.loop.mustprogress"}
!45 = !DILocation(line: 282, column: 7, scope: !19)
!46 = !DILocation(line: 281, column: 38, scope: !19)
!47 = !DILocation(line: 281, column: 27, scope: !19)
!48 = distinct !{!48, !31, !49, !44}
!49 = !DILocation(line: 302, column: 5, scope: !19)
!50 = !DILocation(line: 286, column: 19, scope: !19)
!51 = !DILocation(line: 284, column: 25, scope: !19)
!52 = !DILocation(line: 285, column: 27, scope: !19)
!53 = !DILocation(line: 291, column: 65, scope: !19)
!54 = !DILocation(line: 291, column: 21, scope: !19)
!55 = !{!56, !56, i64 0}
!56 = !{!"int", !38, i64 0}
!57 = !DILocation(line: 293, column: 46, scope: !19)
!58 = !DILocation(line: 293, column: 25, scope: !19)
!59 = !DILocation(line: 292, column: 58, scope: !19)
!60 = !DILocation(line: 294, column: 21, scope: !19)
!61 = !DILocation(line: 296, column: 51, scope: !19)
!62 = !DILocation(line: 296, column: 25, scope: !19)
!63 = !DILocation(line: 295, column: 58, scope: !19)
!64 = !DILocation(line: 293, column: 56, scope: !19)
!65 = !DILocation(line: 297, column: 21, scope: !19)
!66 = !DILocation(line: 299, column: 51, scope: !19)
!67 = !DILocation(line: 299, column: 25, scope: !19)
!68 = !DILocation(line: 298, column: 58, scope: !19)
!69 = !DILocation(line: 296, column: 61, scope: !19)
!70 = !DILocation(line: 0, scope: !19)
!71 = !DILocation(line: 282, column: 40, scope: !19)
!72 = !DILocation(line: 282, column: 29, scope: !19)
!73 = distinct !{!73, !45, !74, !44}
!74 = !DILocation(line: 301, column: 7, scope: !19)
!75 = distinct !DISubprogram(name: "ExecuteSecondLayer", scope: !7, file: !7, line: 310, type: !20, scopeLine: 312, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!76 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !77)
!77 = distinct !DILocation(line: 314, column: 11, scope: !75)
!78 = !DILocation(line: 54, column: 3, scope: !27, inlinedAt: !79)
!79 = distinct !DILocation(line: 315, column: 11, scope: !75)
!80 = !DILocation(line: 316, column: 3, scope: !75)
!81 = !DILocation(line: 318, column: 5, scope: !75)
!82 = !DILocation(line: 348, column: 1, scope: !75)
!83 = !DILocation(line: 343, column: 18, scope: !75)
!84 = !DILocation(line: 345, column: 28, scope: !75)
!85 = !DILocation(line: 345, column: 42, scope: !75)
!86 = !DILocation(line: 345, column: 5, scope: !75)
!87 = !DILocation(line: 345, column: 47, scope: !75)
!88 = !DILocation(line: 316, column: 28, scope: !75)
!89 = !DILocation(line: 316, column: 21, scope: !75)
!90 = distinct !{!90, !80, !91, !44}
!91 = !DILocation(line: 347, column: 3, scope: !75)
!92 = !DILocation(line: 319, column: 13, scope: !75)
!93 = !DILocation(line: 322, column: 11, scope: !75)
!94 = !DILocation(line: 338, column: 20, scope: !75)
!95 = !DILocation(line: 339, column: 9, scope: !75)
!96 = !DILocation(line: 327, column: 25, scope: !75)
!97 = !DILocation(line: 332, column: 80, scope: !75)
!98 = !DILocation(line: 332, column: 27, scope: !75)
!99 = !DILocation(line: 334, column: 62, scope: !75)
!100 = !DILocation(line: 334, column: 27, scope: !75)
!101 = !DILocation(line: 333, column: 62, scope: !75)
!102 = !DILocation(line: 0, scope: !75)
!103 = !DILocation(line: 322, column: 44, scope: !75)
!104 = !DILocation(line: 322, column: 33, scope: !75)
!105 = distinct !{!105, !93, !106, !44}
!106 = !DILocation(line: 337, column: 11, scope: !75)
!107 = !DILocation(line: 318, column: 30, scope: !75)
!108 = !DILocation(line: 318, column: 23, scope: !75)
!109 = distinct !{!109, !81, !110, !44}
!110 = !DILocation(line: 341, column: 5, scope: !75)
!111 = distinct !DISubprogram(name: "ExecuteThirdLayer", scope: !7, file: !7, line: 353, type: !20, scopeLine: 355, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!112 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !113)
!113 = distinct !DILocation(line: 357, column: 11, scope: !111)
!114 = !DILocation(line: 54, column: 3, scope: !27, inlinedAt: !115)
!115 = distinct !DILocation(line: 358, column: 11, scope: !111)
!116 = !DILocation(line: 359, column: 3, scope: !111)
!117 = !DILocation(line: 361, column: 5, scope: !111)
!118 = !DILocation(line: 391, column: 1, scope: !111)
!119 = !DILocation(line: 386, column: 18, scope: !111)
!120 = !DILocation(line: 388, column: 27, scope: !111)
!121 = !DILocation(line: 388, column: 39, scope: !111)
!122 = !DILocation(line: 388, column: 5, scope: !111)
!123 = !DILocation(line: 388, column: 44, scope: !111)
!124 = !DILocation(line: 359, column: 28, scope: !111)
!125 = !DILocation(line: 359, column: 21, scope: !111)
!126 = distinct !{!126, !116, !127, !44}
!127 = !DILocation(line: 390, column: 3, scope: !111)
!128 = !DILocation(line: 362, column: 13, scope: !111)
!129 = !DILocation(line: 365, column: 11, scope: !111)
!130 = !DILocation(line: 381, column: 20, scope: !111)
!131 = !DILocation(line: 382, column: 9, scope: !111)
!132 = !DILocation(line: 370, column: 25, scope: !111)
!133 = !DILocation(line: 375, column: 77, scope: !111)
!134 = !DILocation(line: 375, column: 27, scope: !111)
!135 = !DILocation(line: 377, column: 62, scope: !111)
!136 = !DILocation(line: 377, column: 27, scope: !111)
!137 = !DILocation(line: 376, column: 62, scope: !111)
!138 = !DILocation(line: 0, scope: !111)
!139 = !DILocation(line: 365, column: 44, scope: !111)
!140 = !DILocation(line: 365, column: 33, scope: !111)
!141 = distinct !{!141, !129, !142, !44}
!142 = !DILocation(line: 380, column: 11, scope: !111)
!143 = !DILocation(line: 361, column: 30, scope: !111)
!144 = !DILocation(line: 361, column: 23, scope: !111)
!145 = distinct !{!145, !117, !146, !44}
!146 = !DILocation(line: 384, column: 5, scope: !111)
!147 = distinct !DISubprogram(name: "ExecuteFourthLayer", scope: !7, file: !7, line: 396, type: !20, scopeLine: 398, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!148 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !149)
!149 = distinct !DILocation(line: 399, column: 11, scope: !147)
!150 = !DILocation(line: 402, column: 5, scope: !147)
!151 = !DILocation(line: 403, column: 7, scope: !147)
!152 = !DILocation(line: 406, column: 15, scope: !147)
!153 = !DILocation(line: 407, column: 15, scope: !147)
!154 = !DILocation(line: 406, column: 59, scope: !147)
!155 = !DILocation(line: 405, column: 18, scope: !147)
!156 = !DILocation(line: 402, column: 30, scope: !147)
!157 = !DILocation(line: 402, column: 23, scope: !147)
!158 = distinct !{!158, !150, !159, !44}
!159 = !DILocation(line: 410, column: 5, scope: !147)
!160 = !DILocation(line: 411, column: 5, scope: !147)
!161 = !DILocation(line: 411, column: 24, scope: !147)
!162 = !DILocation(line: 414, column: 1, scope: !147)
!163 = distinct !DISubprogram(name: "ExecuteFifthLayer", scope: !7, file: !7, line: 419, type: !20, scopeLine: 421, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!164 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !165)
!165 = distinct !DILocation(line: 422, column: 11, scope: !163)
!166 = !DILocation(line: 423, column: 9, scope: !163)
!167 = !DILocation(line: 425, column: 5, scope: !163)
!168 = !DILocation(line: 428, column: 5, scope: !163)
!169 = !DILocation(line: 428, column: 24, scope: !163)
!170 = !DILocation(line: 430, column: 3, scope: !163)
!171 = !DILocation(line: 426, column: 17, scope: !163)
!172 = !DILocation(line: 426, column: 59, scope: !163)
!173 = !DILocation(line: 426, column: 38, scope: !163)
!174 = !DILocation(line: 426, column: 36, scope: !163)
!175 = !DILocation(line: 426, column: 14, scope: !163)
!176 = !DILocation(line: 425, column: 30, scope: !163)
!177 = !DILocation(line: 425, column: 23, scope: !163)
!178 = distinct !{!178, !167, !179, !44}
!179 = !DILocation(line: 427, column: 5, scope: !163)
!180 = !DILocation(line: 431, column: 1, scope: !163)
!181 = distinct !DISubprogram(name: "pooling1", scope: !7, file: !7, line: 436, type: !20, scopeLine: 438, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!182 = !DILocation(line: 443, column: 33, scope: !181)
!183 = !DILocation(line: 443, column: 5, scope: !181)
!184 = !DILocation(line: 54, column: 3, scope: !27, inlinedAt: !185)
!185 = distinct !DILocation(line: 440, column: 13, scope: !181)
!186 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !187)
!187 = distinct !DILocation(line: 439, column: 13, scope: !181)
!188 = !DILocation(line: 467, column: 1, scope: !181)
!189 = !DILocation(line: 444, column: 19, scope: !181)
!190 = !DILocation(line: 446, column: 11, scope: !181)
!191 = !DILocation(line: 449, column: 13, scope: !181)
!192 = !DILocation(line: 452, column: 72, scope: !181)
!193 = !DILocation(line: 452, column: 27, scope: !181)
!194 = !DILocation(line: 452, column: 23, scope: !181)
!195 = !DILocation(line: 449, column: 50, scope: !181)
!196 = distinct !{!196, !191, !197, !44}
!197 = !DILocation(line: 454, column: 13, scope: !181)
!198 = !DILocation(line: 0, scope: !181)
!199 = !DILocation(line: 446, column: 48, scope: !181)
!200 = distinct !{!200, !190, !201, !44}
!201 = !DILocation(line: 455, column: 11, scope: !181)
!202 = !DILocation(line: 441, column: 10, scope: !181)
!203 = !DILocation(line: 457, column: 19, scope: !181)
!204 = !DILocation(line: 459, column: 39, scope: !181)
!205 = !DILocation(line: 459, column: 60, scope: !181)
!206 = !DILocation(line: 459, column: 11, scope: !181)
!207 = !DILocation(line: 459, column: 77, scope: !181)
!208 = !DILocation(line: 463, column: 9, scope: !181)
!209 = !DILocation(line: 443, column: 46, scope: !181)
!210 = distinct !{!210, !183, !211, !44}
!211 = !DILocation(line: 465, column: 5, scope: !181)
!212 = distinct !DISubprogram(name: "pooling2", scope: !7, file: !7, line: 472, type: !20, scopeLine: 474, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!213 = !DILocation(line: 480, column: 33, scope: !212)
!214 = !DILocation(line: 480, column: 5, scope: !212)
!215 = !DILocation(line: 54, column: 3, scope: !27, inlinedAt: !216)
!216 = distinct !DILocation(line: 478, column: 13, scope: !212)
!217 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !218)
!218 = distinct !DILocation(line: 477, column: 13, scope: !212)
!219 = !DILocation(line: 501, column: 1, scope: !212)
!220 = !DILocation(line: 481, column: 26, scope: !212)
!221 = !DILocation(line: 483, column: 11, scope: !212)
!222 = !DILocation(line: 486, column: 13, scope: !212)
!223 = !DILocation(line: 489, column: 67, scope: !212)
!224 = !DILocation(line: 489, column: 22, scope: !212)
!225 = !DILocation(line: 489, column: 19, scope: !212)
!226 = !DILocation(line: 490, column: 29, scope: !212)
!227 = !DILocation(line: 486, column: 50, scope: !212)
!228 = distinct !{!228, !222, !229, !44}
!229 = !DILocation(line: 491, column: 13, scope: !212)
!230 = !DILocation(line: 0, scope: !212)
!231 = !DILocation(line: 483, column: 48, scope: !212)
!232 = distinct !{!232, !221, !233, !44}
!233 = !DILocation(line: 492, column: 11, scope: !212)
!234 = !DILocation(line: 494, column: 21, scope: !212)
!235 = !DILocation(line: 494, column: 19, scope: !212)
!236 = !DILocation(line: 493, column: 38, scope: !212)
!237 = !DILocation(line: 493, column: 11, scope: !212)
!238 = !DILocation(line: 493, column: 75, scope: !212)
!239 = !DILocation(line: 497, column: 9, scope: !212)
!240 = !DILocation(line: 480, column: 46, scope: !212)
!241 = distinct !{!241, !214, !242, !44}
!242 = !DILocation(line: 499, column: 5, scope: !212)
!243 = distinct !DISubprogram(name: "pooling3", scope: !7, file: !7, line: 506, type: !20, scopeLine: 508, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!244 = !DILocation(line: 514, column: 33, scope: !243)
!245 = !DILocation(line: 514, column: 5, scope: !243)
!246 = !DILocation(line: 54, column: 3, scope: !27, inlinedAt: !247)
!247 = distinct !DILocation(line: 512, column: 13, scope: !243)
!248 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !249)
!249 = distinct !DILocation(line: 511, column: 13, scope: !243)
!250 = !DILocation(line: 536, column: 1, scope: !243)
!251 = !DILocation(line: 515, column: 26, scope: !243)
!252 = !DILocation(line: 517, column: 11, scope: !243)
!253 = !DILocation(line: 520, column: 13, scope: !243)
!254 = !DILocation(line: 523, column: 66, scope: !243)
!255 = !DILocation(line: 523, column: 24, scope: !243)
!256 = !DILocation(line: 523, column: 19, scope: !243)
!257 = !DILocation(line: 524, column: 20, scope: !243)
!258 = !DILocation(line: 520, column: 50, scope: !243)
!259 = distinct !{!259, !253, !260, !44}
!260 = !DILocation(line: 525, column: 13, scope: !243)
!261 = !DILocation(line: 0, scope: !243)
!262 = !DILocation(line: 517, column: 48, scope: !243)
!263 = distinct !{!263, !252, !264, !44}
!264 = !DILocation(line: 526, column: 11, scope: !243)
!265 = !DILocation(line: 528, column: 21, scope: !243)
!266 = !DILocation(line: 528, column: 19, scope: !243)
!267 = !DILocation(line: 527, column: 38, scope: !243)
!268 = !DILocation(line: 527, column: 11, scope: !243)
!269 = !DILocation(line: 527, column: 75, scope: !243)
!270 = !DILocation(line: 532, column: 9, scope: !243)
!271 = !DILocation(line: 514, column: 46, scope: !243)
!272 = distinct !{!272, !245, !273, !44}
!273 = !DILocation(line: 534, column: 5, scope: !243)
