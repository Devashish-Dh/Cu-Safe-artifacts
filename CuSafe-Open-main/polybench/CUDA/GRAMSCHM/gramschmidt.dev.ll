; ModuleID = 'gramschmidt.cu'
source_filename = "gramschmidt.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z19gramschmidt_kernel1iiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef readnone captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !14 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !17
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !21
  %9 = mul i32 %7, %8, !dbg !24
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !25
  %11 = sub nsw i32 0, %10, !dbg !28
  %12 = icmp eq i32 %9, %11, !dbg !28
  br i1 %12, label %13, label %83, !dbg !28

13:                                               ; preds = %6
  %14 = icmp sgt i32 %0, 0, !dbg !29
  br i1 %14, label %15, label %77, !dbg !30

15:                                               ; preds = %13
  %16 = and i32 %0, 3, !dbg !30
  %17 = icmp ult i32 %0, 4, !dbg !30
  br i1 %17, label %58, label %18, !dbg !30

18:                                               ; preds = %15
  %19 = and i32 %0, 2147483644, !dbg !30
  br label %20, !dbg !30

20:                                               ; preds = %20, %18
  %21 = phi i32 [ 0, %18 ], [ %55, %20 ]
  %22 = phi float [ 0.000000e+00, %18 ], [ %54, %20 ]
  %23 = phi i32 [ 0, %18 ], [ %56, %20 ]
  %24 = shl nsw i32 %21, 13, !dbg !31
  %25 = add nsw i32 %24, %5, !dbg !32
  %26 = sext i32 %25 to i64, !dbg !33
  %27 = getelementptr inbounds float, ptr %2, i64 %26, !dbg !33
  %28 = load float, ptr %27, align 4, !dbg !33, !tbaa !34
  %29 = fmul contract float %28, %28, !dbg !38
  %30 = fadd contract float %22, %29, !dbg !39
  %31 = shl i32 %21, 13, !dbg !31
  %32 = or disjoint i32 %31, 8192, !dbg !31
  %33 = add nsw i32 %32, %5, !dbg !32
  %34 = sext i32 %33 to i64, !dbg !33
  %35 = getelementptr inbounds float, ptr %2, i64 %34, !dbg !33
  %36 = load float, ptr %35, align 4, !dbg !33, !tbaa !34
  %37 = fmul contract float %36, %36, !dbg !38
  %38 = fadd contract float %30, %37, !dbg !39
  %39 = shl i32 %21, 13, !dbg !31
  %40 = or disjoint i32 %39, 16384, !dbg !31
  %41 = add nsw i32 %40, %5, !dbg !32
  %42 = sext i32 %41 to i64, !dbg !33
  %43 = getelementptr inbounds float, ptr %2, i64 %42, !dbg !33
  %44 = load float, ptr %43, align 4, !dbg !33, !tbaa !34
  %45 = fmul contract float %44, %44, !dbg !38
  %46 = fadd contract float %38, %45, !dbg !39
  %47 = shl i32 %21, 13, !dbg !31
  %48 = or disjoint i32 %47, 24576, !dbg !31
  %49 = add nsw i32 %48, %5, !dbg !32
  %50 = sext i32 %49 to i64, !dbg !33
  %51 = getelementptr inbounds float, ptr %2, i64 %50, !dbg !33
  %52 = load float, ptr %51, align 4, !dbg !33, !tbaa !34
  %53 = fmul contract float %52, %52, !dbg !38
  %54 = fadd contract float %46, %53, !dbg !39
  %55 = add nuw nsw i32 %21, 4, !dbg !40
  %56 = add i32 %23, 4, !dbg !30
  %57 = icmp eq i32 %56, %19, !dbg !30
  br i1 %57, label %58, label %20, !dbg !30, !llvm.loop !41

58:                                               ; preds = %20, %15
  %59 = phi float [ poison, %15 ], [ %54, %20 ]
  %60 = phi i32 [ 0, %15 ], [ %55, %20 ]
  %61 = phi float [ 0.000000e+00, %15 ], [ %54, %20 ]
  %62 = icmp eq i32 %16, 0, !dbg !30
  br i1 %62, label %77, label %63, !dbg !30

63:                                               ; preds = %58, %63
  %64 = phi i32 [ %74, %63 ], [ %60, %58 ]
  %65 = phi float [ %73, %63 ], [ %61, %58 ]
  %66 = phi i32 [ %75, %63 ], [ 0, %58 ]
  %67 = shl nsw i32 %64, 13, !dbg !31
  %68 = add nsw i32 %67, %5, !dbg !32
  %69 = sext i32 %68 to i64, !dbg !33
  %70 = getelementptr inbounds float, ptr %2, i64 %69, !dbg !33
  %71 = load float, ptr %70, align 4, !dbg !33, !tbaa !34
  %72 = fmul contract float %71, %71, !dbg !38
  %73 = fadd contract float %65, %72, !dbg !39
  %74 = add nuw nsw i32 %64, 1, !dbg !40
  %75 = add i32 %66, 1, !dbg !30
  %76 = icmp eq i32 %75, %16, !dbg !30
  br i1 %76, label %77, label %63, !dbg !30, !llvm.loop !44

77:                                               ; preds = %58, %63, %13
  %78 = phi float [ 0.000000e+00, %13 ], [ %59, %58 ], [ %73, %63 ], !dbg !46
  %79 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %78) #5, !dbg !47
  %80 = mul nsw i32 %5, 8193, !dbg !54
  %81 = sext i32 %80 to i64, !dbg !55
  %82 = getelementptr inbounds float, ptr %3, i64 %81, !dbg !55
  store float %79, ptr %82, align 4, !dbg !56, !tbaa !34
  br label %83, !dbg !57

83:                                               ; preds = %77, %6
  ret void, !dbg !58
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z19gramschmidt_kernel2iiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4, i32 noundef %5) local_unnamed_addr #1 !dbg !59 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !60
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !62
  %9 = mul i32 %7, %8, !dbg !64
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !65
  %11 = add i32 %9, %10, !dbg !67
  %12 = icmp slt i32 %11, %0, !dbg !68
  br i1 %12, label %13, label %25, !dbg !68

13:                                               ; preds = %6
  %14 = shl nsw i32 %11, 13, !dbg !69
  %15 = add nsw i32 %5, %14, !dbg !70
  %16 = sext i32 %15 to i64, !dbg !71
  %17 = getelementptr inbounds float, ptr %2, i64 %16, !dbg !71
  %18 = load float, ptr %17, align 4, !dbg !71, !tbaa !34
  %19 = mul nsw i32 %5, 8193, !dbg !72
  %20 = sext i32 %19 to i64, !dbg !73
  %21 = getelementptr inbounds float, ptr %3, i64 %20, !dbg !73
  %22 = load float, ptr %21, align 4, !dbg !73, !tbaa !34
  %23 = fdiv contract float %18, %22, !dbg !74
  %24 = getelementptr inbounds float, ptr %4, i64 %16, !dbg !75
  store float %23, ptr %24, align 4, !dbg !76, !tbaa !34
  br label %25, !dbg !77

25:                                               ; preds = %13, %6
  ret void, !dbg !78
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z19gramschmidt_kernel3iiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3, ptr noundef readonly captures(none) %4, i32 noundef %5) local_unnamed_addr #2 !dbg !79 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !80
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !82
  %9 = mul i32 %7, %8, !dbg !84
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !85
  %11 = add i32 %9, %10, !dbg !87
  %12 = icmp sgt i32 %11, %5, !dbg !88
  %13 = icmp slt i32 %11, %1
  %14 = and i1 %13, %12, !dbg !89
  br i1 %14, label %15, label %127, !dbg !89

15:                                               ; preds = %6
  %16 = shl nsw i32 %5, 13, !dbg !90
  %17 = add nsw i32 %16, %11, !dbg !91
  %18 = sext i32 %17 to i64, !dbg !92
  %19 = getelementptr inbounds float, ptr %3, i64 %18, !dbg !92
  store float 0.000000e+00, ptr %19, align 4, !dbg !93, !tbaa !34
  %20 = icmp sgt i32 %0, 0, !dbg !94
  br i1 %20, label %21, label %127, !dbg !95

21:                                               ; preds = %15
  %22 = add nsw i32 %0, -1, !dbg !95
  %23 = and i32 %0, 1, !dbg !95
  %24 = icmp eq i32 %22, 0, !dbg !95
  br i1 %24, label %59, label %25, !dbg !95

25:                                               ; preds = %21
  %26 = and i32 %0, 2147483646, !dbg !95
  br label %27, !dbg !95

27:                                               ; preds = %27, %25
  %28 = phi float [ 0.000000e+00, %25 ], [ %53, %27 ], !dbg !96
  %29 = phi i32 [ 0, %25 ], [ %54, %27 ]
  %30 = phi i32 [ 0, %25 ], [ %55, %27 ]
  %31 = shl nsw i32 %29, 13, !dbg !96
  %32 = add nsw i32 %31, %5, !dbg !97
  %33 = sext i32 %32 to i64, !dbg !98
  %34 = getelementptr inbounds float, ptr %4, i64 %33, !dbg !98
  %35 = load float, ptr %34, align 4, !dbg !98, !tbaa !34
  %36 = add nsw i32 %31, %11, !dbg !99
  %37 = sext i32 %36 to i64, !dbg !100
  %38 = getelementptr inbounds float, ptr %2, i64 %37, !dbg !100
  %39 = load float, ptr %38, align 4, !dbg !100, !tbaa !34
  %40 = fmul contract float %35, %39, !dbg !101
  %41 = fadd contract float %28, %40, !dbg !102
  store float %41, ptr %19, align 4, !dbg !102, !tbaa !34
  %42 = shl i32 %29, 13, !dbg !96
  %43 = or disjoint i32 %42, 8192, !dbg !96
  %44 = add nsw i32 %43, %5, !dbg !97
  %45 = sext i32 %44 to i64, !dbg !98
  %46 = getelementptr inbounds float, ptr %4, i64 %45, !dbg !98
  %47 = load float, ptr %46, align 4, !dbg !98, !tbaa !34
  %48 = add nsw i32 %43, %11, !dbg !99
  %49 = sext i32 %48 to i64, !dbg !100
  %50 = getelementptr inbounds float, ptr %2, i64 %49, !dbg !100
  %51 = load float, ptr %50, align 4, !dbg !100, !tbaa !34
  %52 = fmul contract float %47, %51, !dbg !101
  %53 = fadd contract float %41, %52, !dbg !102
  store float %53, ptr %19, align 4, !dbg !102, !tbaa !34
  %54 = add nuw nsw i32 %29, 2, !dbg !103
  %55 = add i32 %30, 2, !dbg !95
  %56 = icmp eq i32 %55, %26, !dbg !95
  br i1 %56, label %57, label %27, !dbg !95, !llvm.loop !104

57:                                               ; preds = %27
  %58 = shl nsw i32 %54, 13, !dbg !96
  br label %59, !dbg !95

59:                                               ; preds = %57, %21
  %60 = phi float [ 0.000000e+00, %21 ], [ %53, %57 ]
  %61 = phi i32 [ 0, %21 ], [ %58, %57 ]
  %62 = icmp eq i32 %23, 0, !dbg !95
  br i1 %62, label %74, label %63, !dbg !95

63:                                               ; preds = %59
  %64 = add nsw i32 %61, %5, !dbg !97
  %65 = sext i32 %64 to i64, !dbg !98
  %66 = getelementptr inbounds float, ptr %4, i64 %65, !dbg !98
  %67 = load float, ptr %66, align 4, !dbg !98, !tbaa !34
  %68 = add nsw i32 %61, %11, !dbg !99
  %69 = sext i32 %68 to i64, !dbg !100
  %70 = getelementptr inbounds float, ptr %2, i64 %69, !dbg !100
  %71 = load float, ptr %70, align 4, !dbg !100, !tbaa !34
  %72 = fmul contract float %67, %71, !dbg !101
  %73 = fadd contract float %60, %72, !dbg !102
  store float %73, ptr %19, align 4, !dbg !102, !tbaa !34
  br label %74, !dbg !106

74:                                               ; preds = %59, %63
  %75 = and i32 %0, 1, !dbg !106
  %76 = icmp eq i32 %22, 0, !dbg !106
  br i1 %76, label %112, label %77, !dbg !106

77:                                               ; preds = %74
  %78 = and i32 %0, 2147483646, !dbg !106
  br label %79, !dbg !106

79:                                               ; preds = %79, %77
  %80 = phi i32 [ 0, %77 ], [ %107, %79 ]
  %81 = phi i32 [ 0, %77 ], [ %108, %79 ]
  %82 = shl nsw i32 %80, 13, !dbg !107
  %83 = add nsw i32 %82, %5, !dbg !108
  %84 = sext i32 %83 to i64, !dbg !109
  %85 = getelementptr inbounds float, ptr %4, i64 %84, !dbg !109
  %86 = load float, ptr %85, align 4, !dbg !109, !tbaa !34
  %87 = load float, ptr %19, align 4, !dbg !110, !tbaa !34
  %88 = fmul contract float %86, %87, !dbg !111
  %89 = add nsw i32 %82, %11, !dbg !112
  %90 = sext i32 %89 to i64, !dbg !113
  %91 = getelementptr inbounds float, ptr %2, i64 %90, !dbg !113
  %92 = load float, ptr %91, align 4, !dbg !114, !tbaa !34
  %93 = fsub contract float %92, %88, !dbg !114
  store float %93, ptr %91, align 4, !dbg !114, !tbaa !34
  %94 = shl i32 %80, 13, !dbg !107
  %95 = or disjoint i32 %94, 8192, !dbg !107
  %96 = add nsw i32 %95, %5, !dbg !108
  %97 = sext i32 %96 to i64, !dbg !109
  %98 = getelementptr inbounds float, ptr %4, i64 %97, !dbg !109
  %99 = load float, ptr %98, align 4, !dbg !109, !tbaa !34
  %100 = load float, ptr %19, align 4, !dbg !110, !tbaa !34
  %101 = fmul contract float %99, %100, !dbg !111
  %102 = add nsw i32 %95, %11, !dbg !112
  %103 = sext i32 %102 to i64, !dbg !113
  %104 = getelementptr inbounds float, ptr %2, i64 %103, !dbg !113
  %105 = load float, ptr %104, align 4, !dbg !114, !tbaa !34
  %106 = fsub contract float %105, %101, !dbg !114
  store float %106, ptr %104, align 4, !dbg !114, !tbaa !34
  %107 = add nuw nsw i32 %80, 2, !dbg !115
  %108 = add i32 %81, 2, !dbg !106
  %109 = icmp eq i32 %108, %78, !dbg !106
  br i1 %109, label %110, label %79, !dbg !106, !llvm.loop !116

110:                                              ; preds = %79
  %111 = shl nsw i32 %107, 13, !dbg !107
  br label %112, !dbg !106

112:                                              ; preds = %110, %74
  %113 = phi i32 [ 0, %74 ], [ %111, %110 ]
  %114 = icmp eq i32 %75, 0, !dbg !106
  br i1 %114, label %127, label %115, !dbg !106

115:                                              ; preds = %112
  %116 = add nsw i32 %113, %5, !dbg !108
  %117 = sext i32 %116 to i64, !dbg !109
  %118 = getelementptr inbounds float, ptr %4, i64 %117, !dbg !109
  %119 = load float, ptr %118, align 4, !dbg !109, !tbaa !34
  %120 = load float, ptr %19, align 4, !dbg !110, !tbaa !34
  %121 = fmul contract float %119, %120, !dbg !111
  %122 = add nsw i32 %113, %11, !dbg !112
  %123 = sext i32 %122 to i64, !dbg !113
  %124 = getelementptr inbounds float, ptr %2, i64 %123, !dbg !113
  %125 = load float, ptr %124, align 4, !dbg !114, !tbaa !34
  %126 = fsub contract float %125, %121, !dbg !114
  store float %126, ptr %124, align 4, !dbg !114, !tbaa !34
  br label %127, !dbg !118

127:                                              ; preds = %115, %112, %15, %6
  ret void, !dbg !118
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #4

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #5 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10}
!llvm.ident = !{!11, !12}
!nvvmir.version = !{!13}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "gramschmidt.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/GRAMSCHM")
!8 = !{ptr @_Z19gramschmidt_kernel1iiPfS_S_i}
!9 = !{ptr @_Z19gramschmidt_kernel2iiPfS_S_i}
!10 = !{ptr @_Z19gramschmidt_kernel3iiPfS_S_i}
!11 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!12 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!13 = !{i32 2, i32 0}
!14 = distinct !DISubprogram(name: "gramschmidt_kernel1", scope: !7, file: !7, line: 109, type: !15, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 66, type: !15, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!20 = distinct !DILocation(line: 111, column: 13, scope: !14)
!21 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 79, type: !15, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!23 = distinct !DILocation(line: 111, column: 26, scope: !14)
!24 = !DILocation(line: 111, column: 24, scope: !14)
!25 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!27 = distinct !DILocation(line: 111, column: 39, scope: !14)
!28 = !DILocation(line: 113, column: 11, scope: !14)
!29 = !DILocation(line: 116, column: 19, scope: !14)
!30 = !DILocation(line: 116, column: 5, scope: !14)
!31 = !DILocation(line: 117, column: 18, scope: !14)
!32 = !DILocation(line: 117, column: 23, scope: !14)
!33 = !DILocation(line: 117, column: 14, scope: !14)
!34 = !{!35, !35, i64 0}
!35 = !{!"float", !36, i64 0}
!36 = !{!"omnipotent char", !37, i64 0}
!37 = !{!"Simple C++ TBAA"}
!38 = !DILocation(line: 117, column: 28, scope: !14)
!39 = !DILocation(line: 117, column: 11, scope: !14)
!40 = !DILocation(line: 116, column: 30, scope: !14)
!41 = distinct !{!41, !30, !42, !43}
!42 = !DILocation(line: 118, column: 5, scope: !14)
!43 = !{!"llvm.loop.mustprogress"}
!44 = distinct !{!44, !45}
!45 = !{!"llvm.loop.unroll.disable"}
!46 = !DILocation(line: 0, scope: !14)
!47 = !DILocation(line: 318, column: 44, scope: !48, inlinedAt: !50)
!48 = distinct !DISubprogram(name: "sqrtf", scope: !49, file: !49, line: 318, type: !15, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!50 = distinct !DILocation(line: 174, column: 43, scope: !51, inlinedAt: !53)
!51 = distinct !DISubprogram(name: "sqrt", scope: !52, file: !52, line: 174, type: !15, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!52 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!53 = distinct !DILocation(line: 119, column: 21, scope: !14)
!54 = !DILocation(line: 119, column: 14, scope: !14)
!55 = !DILocation(line: 119, column: 5, scope: !14)
!56 = !DILocation(line: 119, column: 19, scope: !14)
!57 = !DILocation(line: 120, column: 3, scope: !14)
!58 = !DILocation(line: 121, column: 1, scope: !14)
!59 = distinct !DISubprogram(name: "gramschmidt_kernel2", scope: !7, file: !7, line: 123, type: !15, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!60 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !61)
!61 = distinct !DILocation(line: 125, column: 11, scope: !59)
!62 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !63)
!63 = distinct !DILocation(line: 125, column: 24, scope: !59)
!64 = !DILocation(line: 125, column: 22, scope: !59)
!65 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !66)
!66 = distinct !DILocation(line: 125, column: 37, scope: !59)
!67 = !DILocation(line: 125, column: 35, scope: !59)
!68 = !DILocation(line: 127, column: 9, scope: !59)
!69 = !DILocation(line: 128, column: 25, scope: !59)
!70 = !DILocation(line: 128, column: 30, scope: !59)
!71 = !DILocation(line: 128, column: 21, scope: !59)
!72 = !DILocation(line: 128, column: 46, scope: !59)
!73 = !DILocation(line: 128, column: 37, scope: !59)
!74 = !DILocation(line: 128, column: 35, scope: !59)
!75 = !DILocation(line: 128, column: 5, scope: !59)
!76 = !DILocation(line: 128, column: 19, scope: !59)
!77 = !DILocation(line: 129, column: 3, scope: !59)
!78 = !DILocation(line: 130, column: 1, scope: !59)
!79 = distinct !DISubprogram(name: "gramschmidt_kernel3", scope: !7, file: !7, line: 132, type: !15, scopeLine: 133, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!80 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !81)
!81 = distinct !DILocation(line: 134, column: 11, scope: !79)
!82 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !83)
!83 = distinct !DILocation(line: 134, column: 24, scope: !79)
!84 = !DILocation(line: 134, column: 22, scope: !79)
!85 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !86)
!86 = distinct !DILocation(line: 134, column: 37, scope: !79)
!87 = !DILocation(line: 134, column: 35, scope: !79)
!88 = !DILocation(line: 136, column: 10, scope: !79)
!89 = !DILocation(line: 136, column: 15, scope: !79)
!90 = !DILocation(line: 137, column: 9, scope: !79)
!91 = !DILocation(line: 137, column: 14, scope: !79)
!92 = !DILocation(line: 137, column: 5, scope: !79)
!93 = !DILocation(line: 137, column: 19, scope: !79)
!94 = !DILocation(line: 140, column: 19, scope: !79)
!95 = !DILocation(line: 140, column: 5, scope: !79)
!96 = !DILocation(line: 141, column: 28, scope: !79)
!97 = !DILocation(line: 141, column: 33, scope: !79)
!98 = !DILocation(line: 141, column: 24, scope: !79)
!99 = !DILocation(line: 141, column: 49, scope: !79)
!100 = !DILocation(line: 141, column: 40, scope: !79)
!101 = !DILocation(line: 141, column: 38, scope: !79)
!102 = !DILocation(line: 141, column: 21, scope: !79)
!103 = !DILocation(line: 140, column: 30, scope: !79)
!104 = distinct !{!104, !95, !105, !43}
!105 = !DILocation(line: 142, column: 5, scope: !79)
!106 = !DILocation(line: 144, column: 5, scope: !79)
!107 = !DILocation(line: 145, column: 28, scope: !79)
!108 = !DILocation(line: 145, column: 33, scope: !79)
!109 = !DILocation(line: 145, column: 24, scope: !79)
!110 = !DILocation(line: 145, column: 40, scope: !79)
!111 = !DILocation(line: 145, column: 38, scope: !79)
!112 = !DILocation(line: 145, column: 16, scope: !79)
!113 = !DILocation(line: 145, column: 7, scope: !79)
!114 = !DILocation(line: 145, column: 21, scope: !79)
!115 = !DILocation(line: 144, column: 30, scope: !79)
!116 = distinct !{!116, !106, !117, !43}
!117 = !DILocation(line: 146, column: 5, scope: !79)
!118 = !DILocation(line: 148, column: 1, scope: !79)
