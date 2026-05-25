; ModuleID = 'gemver.cu'
source_filename = "gemver.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14gemver_kernel1iffPfS_S_S_S_(i32 noundef %0, float noundef %1, float noundef %2, ptr noundef captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7) local_unnamed_addr #0 !dbg !14 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !17
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !21
  %11 = mul i32 %9, %10, !dbg !24
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !25
  %13 = add i32 %11, %12, !dbg !28
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !29
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !32
  %16 = mul nuw nsw i32 %14, %15, !dbg !35
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !36
  %18 = add nuw nsw i32 %16, %17, !dbg !39
  %19 = icmp slt i32 %18, %0, !dbg !40
  %20 = icmp slt i32 %13, %0
  %21 = and i1 %19, %20, !dbg !41
  br i1 %21, label %22, label %42, !dbg !41

22:                                               ; preds = %8
  %23 = zext nneg i32 %18 to i64, !dbg !42
  %24 = getelementptr inbounds nuw float, ptr %6, i64 %23, !dbg !42
  %25 = load float, ptr %24, align 4, !dbg !42, !tbaa !43
  %26 = sext i32 %13 to i64, !dbg !47
  %27 = getelementptr inbounds float, ptr %4, i64 %26, !dbg !47
  %28 = load float, ptr %27, align 4, !dbg !47, !tbaa !43
  %29 = fmul contract float %25, %28, !dbg !48
  %30 = getelementptr inbounds nuw float, ptr %7, i64 %23, !dbg !49
  %31 = load float, ptr %30, align 4, !dbg !49, !tbaa !43
  %32 = getelementptr inbounds float, ptr %5, i64 %26, !dbg !50
  %33 = load float, ptr %32, align 4, !dbg !50, !tbaa !43
  %34 = fmul contract float %31, %33, !dbg !51
  %35 = fadd contract float %29, %34, !dbg !52
  %36 = mul nuw nsw i32 %18, 40960, !dbg !53
  %37 = add nsw i32 %36, %13, !dbg !54
  %38 = sext i32 %37 to i64, !dbg !55
  %39 = getelementptr inbounds float, ptr %3, i64 %38, !dbg !55
  %40 = load float, ptr %39, align 4, !dbg !56, !tbaa !43
  %41 = fadd contract float %40, %35, !dbg !56
  store float %41, ptr %39, align 4, !dbg !56, !tbaa !43
  br label %42, !dbg !57

42:                                               ; preds = %22, %8
  ret void, !dbg !58
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14gemver_kernel2iffPfS_S_S_(i32 noundef %0, float noundef %1, float noundef %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6) local_unnamed_addr #1 !dbg !59 {
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !60
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !62
  %10 = mul i32 %8, %9, !dbg !64
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !65
  %12 = add i32 %10, %11, !dbg !67
  %13 = icmp slt i32 %12, %0, !dbg !68
  br i1 %13, label %14, label %77, !dbg !68

14:                                               ; preds = %7
  %15 = icmp sgt i32 %0, 0, !dbg !69
  %16 = sext i32 %12 to i64
  %17 = getelementptr inbounds float, ptr %4, i64 %16
  %18 = load float, ptr %17, align 4, !tbaa !43
  br i1 %15, label %19, label %71, !dbg !70

19:                                               ; preds = %14
  %20 = and i32 %0, 1, !dbg !70
  %21 = icmp eq i32 %0, 1, !dbg !70
  br i1 %21, label %54, label %22, !dbg !70

22:                                               ; preds = %19
  %23 = and i32 %0, 2147483646, !dbg !70
  br label %24, !dbg !70

24:                                               ; preds = %24, %22
  %25 = phi float [ %18, %22 ], [ %50, %24 ], !dbg !71
  %26 = phi i32 [ 0, %22 ], [ %51, %24 ]
  %27 = phi i32 [ 0, %22 ], [ %52, %24 ]
  %28 = mul nuw nsw i32 %26, 40960, !dbg !71
  %29 = add nsw i32 %28, %12, !dbg !72
  %30 = sext i32 %29 to i64, !dbg !73
  %31 = getelementptr inbounds float, ptr %3, i64 %30, !dbg !73
  %32 = load float, ptr %31, align 4, !dbg !73, !tbaa !43
  %33 = fmul contract float %2, %32, !dbg !74
  %34 = zext nneg i32 %26 to i64, !dbg !75
  %35 = getelementptr inbounds nuw float, ptr %5, i64 %34, !dbg !75
  %36 = load float, ptr %35, align 4, !dbg !75, !tbaa !43
  %37 = fmul contract float %33, %36, !dbg !76
  %38 = fadd contract float %25, %37, !dbg !77
  store float %38, ptr %17, align 4, !dbg !77, !tbaa !43
  %39 = or disjoint i32 %26, 1, !dbg !78
  %40 = mul nuw nsw i32 %39, 40960, !dbg !71
  %41 = add nsw i32 %40, %12, !dbg !72
  %42 = sext i32 %41 to i64, !dbg !73
  %43 = getelementptr inbounds float, ptr %3, i64 %42, !dbg !73
  %44 = load float, ptr %43, align 4, !dbg !73, !tbaa !43
  %45 = fmul contract float %2, %44, !dbg !74
  %46 = zext nneg i32 %39 to i64, !dbg !75
  %47 = getelementptr inbounds nuw float, ptr %5, i64 %46, !dbg !75
  %48 = load float, ptr %47, align 4, !dbg !75, !tbaa !43
  %49 = fmul contract float %45, %48, !dbg !76
  %50 = fadd contract float %38, %49, !dbg !77
  store float %50, ptr %17, align 4, !dbg !77, !tbaa !43
  %51 = add nuw nsw i32 %26, 2, !dbg !78
  %52 = add i32 %27, 2, !dbg !70
  %53 = icmp eq i32 %52, %23, !dbg !70
  br i1 %53, label %54, label %24, !dbg !70, !llvm.loop !79

54:                                               ; preds = %24, %19
  %55 = phi float [ poison, %19 ], [ %50, %24 ]
  %56 = phi float [ %18, %19 ], [ %50, %24 ]
  %57 = phi i32 [ 0, %19 ], [ %51, %24 ]
  %58 = icmp eq i32 %20, 0, !dbg !70
  br i1 %58, label %71, label %59, !dbg !70

59:                                               ; preds = %54
  %60 = mul nuw nsw i32 %57, 40960, !dbg !71
  %61 = add nsw i32 %60, %12, !dbg !72
  %62 = sext i32 %61 to i64, !dbg !73
  %63 = getelementptr inbounds float, ptr %3, i64 %62, !dbg !73
  %64 = load float, ptr %63, align 4, !dbg !73, !tbaa !43
  %65 = fmul contract float %2, %64, !dbg !74
  %66 = zext nneg i32 %57 to i64, !dbg !75
  %67 = getelementptr inbounds nuw float, ptr %5, i64 %66, !dbg !75
  %68 = load float, ptr %67, align 4, !dbg !75, !tbaa !43
  %69 = fmul contract float %65, %68, !dbg !76
  %70 = fadd contract float %56, %69, !dbg !77
  store float %70, ptr %17, align 4, !dbg !77, !tbaa !43
  br label %71, !dbg !82

71:                                               ; preds = %59, %54, %14
  %72 = phi float [ %18, %14 ], [ %55, %54 ], [ %70, %59 ], !dbg !83
  %73 = getelementptr inbounds float, ptr %6, i64 %16, !dbg !82
  %74 = load float, ptr %73, align 4, !dbg !82, !tbaa !43
  %75 = getelementptr inbounds float, ptr %4, i64 %16, !dbg !84
  %76 = fadd contract float %74, %72, !dbg !83
  store float %76, ptr %75, align 4, !dbg !83, !tbaa !43
  br label %77, !dbg !85

77:                                               ; preds = %71, %7
  ret void, !dbg !86
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14gemver_kernel3iffPfS_S_(i32 noundef %0, float noundef %1, float noundef %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef captures(none) %5) local_unnamed_addr #1 !dbg !87 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !88
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !90
  %9 = mul i32 %7, %8, !dbg !92
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !93
  %11 = add i32 %9, %10, !dbg !95
  %12 = icmp sgt i32 %11, -1, !dbg !96
  %13 = icmp slt i32 %11, %0
  %14 = and i1 %12, %13, !dbg !97
  %15 = icmp sgt i32 %0, 0
  %16 = and i1 %14, %15, !dbg !97
  br i1 %16, label %17, label %69, !dbg !97

17:                                               ; preds = %6
  %18 = mul nuw nsw i32 %11, 40960
  %19 = zext nneg i32 %11 to i64
  %20 = getelementptr inbounds nuw float, ptr %5, i64 %19
  %21 = load float, ptr %20, align 4, !tbaa !43
  %22 = and i32 %0, 1, !dbg !98
  %23 = icmp eq i32 %0, 1, !dbg !98
  br i1 %23, label %54, label %24, !dbg !98

24:                                               ; preds = %17
  %25 = and i32 %0, 2147483646, !dbg !98
  br label %26, !dbg !98

26:                                               ; preds = %26, %24
  %27 = phi float [ %21, %24 ], [ %50, %26 ], !dbg !99
  %28 = phi i32 [ 0, %24 ], [ %51, %26 ]
  %29 = phi i32 [ 0, %24 ], [ %52, %26 ]
  %30 = add nuw nsw i32 %28, %18, !dbg !99
  %31 = zext nneg i32 %30 to i64, !dbg !100
  %32 = getelementptr inbounds nuw float, ptr %3, i64 %31, !dbg !100
  %33 = load float, ptr %32, align 4, !dbg !100, !tbaa !43
  %34 = fmul contract float %1, %33, !dbg !101
  %35 = zext nneg i32 %28 to i64, !dbg !102
  %36 = getelementptr inbounds nuw float, ptr %4, i64 %35, !dbg !102
  %37 = load float, ptr %36, align 4, !dbg !102, !tbaa !43
  %38 = fmul contract float %34, %37, !dbg !103
  %39 = fadd contract float %27, %38, !dbg !104
  store float %39, ptr %20, align 4, !dbg !104, !tbaa !43
  %40 = or disjoint i32 %28, 1, !dbg !105
  %41 = add nuw nsw i32 %40, %18, !dbg !99
  %42 = zext nneg i32 %41 to i64, !dbg !100
  %43 = getelementptr inbounds nuw float, ptr %3, i64 %42, !dbg !100
  %44 = load float, ptr %43, align 4, !dbg !100, !tbaa !43
  %45 = fmul contract float %1, %44, !dbg !101
  %46 = zext nneg i32 %40 to i64, !dbg !102
  %47 = getelementptr inbounds nuw float, ptr %4, i64 %46, !dbg !102
  %48 = load float, ptr %47, align 4, !dbg !102, !tbaa !43
  %49 = fmul contract float %45, %48, !dbg !103
  %50 = fadd contract float %39, %49, !dbg !104
  store float %50, ptr %20, align 4, !dbg !104, !tbaa !43
  %51 = add nuw nsw i32 %28, 2, !dbg !105
  %52 = add i32 %29, 2, !dbg !98
  %53 = icmp eq i32 %52, %25, !dbg !98
  br i1 %53, label %54, label %26, !dbg !98, !llvm.loop !106

54:                                               ; preds = %26, %17
  %55 = phi float [ %21, %17 ], [ %50, %26 ]
  %56 = phi i32 [ 0, %17 ], [ %51, %26 ]
  %57 = icmp eq i32 %22, 0, !dbg !98
  br i1 %57, label %69, label %58, !dbg !98

58:                                               ; preds = %54
  %59 = add nuw nsw i32 %56, %18, !dbg !99
  %60 = zext nneg i32 %59 to i64, !dbg !100
  %61 = getelementptr inbounds nuw float, ptr %3, i64 %60, !dbg !100
  %62 = load float, ptr %61, align 4, !dbg !100, !tbaa !43
  %63 = fmul contract float %1, %62, !dbg !101
  %64 = zext nneg i32 %56 to i64, !dbg !102
  %65 = getelementptr inbounds nuw float, ptr %4, i64 %64, !dbg !102
  %66 = load float, ptr %65, align 4, !dbg !102, !tbaa !43
  %67 = fmul contract float %63, %66, !dbg !103
  %68 = fadd contract float %55, %67, !dbg !104
  store float %68, ptr %20, align 4, !dbg !104, !tbaa !43
  br label %69, !dbg !108

69:                                               ; preds = %58, %54, %6
  ret void, !dbg !108
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "gemver.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/GEMVER")
!8 = !{ptr @_Z14gemver_kernel1iffPfS_S_S_S_}
!9 = !{ptr @_Z14gemver_kernel2iffPfS_S_S_}
!10 = !{ptr @_Z14gemver_kernel3iffPfS_S_}
!11 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!12 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!13 = !{i32 2, i32 0}
!14 = distinct !DISubprogram(name: "gemver_kernel1", scope: !7, file: !7, line: 113, type: !15, scopeLine: 115, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 66, type: !15, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!20 = distinct !DILocation(line: 116, column: 11, scope: !14)
!21 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 79, type: !15, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!23 = distinct !DILocation(line: 116, column: 24, scope: !14)
!24 = !DILocation(line: 116, column: 22, scope: !14)
!25 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!27 = distinct !DILocation(line: 116, column: 37, scope: !14)
!28 = !DILocation(line: 116, column: 35, scope: !14)
!29 = !DILocation(line: 67, column: 3, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 67, type: !15, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!31 = distinct !DILocation(line: 117, column: 11, scope: !14)
!32 = !DILocation(line: 80, column: 3, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 80, type: !15, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!34 = distinct !DILocation(line: 117, column: 24, scope: !14)
!35 = !DILocation(line: 117, column: 22, scope: !14)
!36 = !DILocation(line: 54, column: 3, scope: !37, inlinedAt: !38)
!37 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 54, type: !15, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!38 = distinct !DILocation(line: 117, column: 37, scope: !14)
!39 = !DILocation(line: 117, column: 35, scope: !14)
!40 = !DILocation(line: 119, column: 10, scope: !14)
!41 = !DILocation(line: 119, column: 19, scope: !14)
!42 = !DILocation(line: 120, column: 21, scope: !14)
!43 = !{!44, !44, i64 0}
!44 = !{!"float", !45, i64 0}
!45 = !{!"omnipotent char", !46, i64 0}
!46 = !{!"Simple C++ TBAA"}
!47 = !DILocation(line: 120, column: 29, scope: !14)
!48 = !DILocation(line: 120, column: 27, scope: !14)
!49 = !DILocation(line: 120, column: 37, scope: !14)
!50 = !DILocation(line: 120, column: 45, scope: !14)
!51 = !DILocation(line: 120, column: 43, scope: !14)
!52 = !DILocation(line: 120, column: 35, scope: !14)
!53 = !DILocation(line: 120, column: 9, scope: !14)
!54 = !DILocation(line: 120, column: 13, scope: !14)
!55 = !DILocation(line: 120, column: 5, scope: !14)
!56 = !DILocation(line: 120, column: 18, scope: !14)
!57 = !DILocation(line: 121, column: 3, scope: !14)
!58 = !DILocation(line: 122, column: 1, scope: !14)
!59 = distinct !DISubprogram(name: "gemver_kernel2", scope: !7, file: !7, line: 124, type: !15, scopeLine: 126, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!60 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !61)
!61 = distinct !DILocation(line: 127, column: 11, scope: !59)
!62 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !63)
!63 = distinct !DILocation(line: 127, column: 24, scope: !59)
!64 = !DILocation(line: 127, column: 22, scope: !59)
!65 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !66)
!66 = distinct !DILocation(line: 127, column: 37, scope: !59)
!67 = !DILocation(line: 127, column: 35, scope: !59)
!68 = !DILocation(line: 129, column: 9, scope: !59)
!69 = !DILocation(line: 131, column: 19, scope: !59)
!70 = !DILocation(line: 131, column: 5, scope: !59)
!71 = !DILocation(line: 132, column: 26, scope: !59)
!72 = !DILocation(line: 132, column: 30, scope: !59)
!73 = !DILocation(line: 132, column: 22, scope: !59)
!74 = !DILocation(line: 132, column: 20, scope: !59)
!75 = !DILocation(line: 132, column: 37, scope: !59)
!76 = !DILocation(line: 132, column: 35, scope: !59)
!77 = !DILocation(line: 132, column: 12, scope: !59)
!78 = !DILocation(line: 131, column: 29, scope: !59)
!79 = distinct !{!79, !70, !80, !81}
!80 = !DILocation(line: 133, column: 5, scope: !59)
!81 = !{!"llvm.loop.mustprogress"}
!82 = !DILocation(line: 134, column: 13, scope: !59)
!83 = !DILocation(line: 134, column: 10, scope: !59)
!84 = !DILocation(line: 134, column: 5, scope: !59)
!85 = !DILocation(line: 135, column: 3, scope: !59)
!86 = !DILocation(line: 136, column: 1, scope: !59)
!87 = distinct !DISubprogram(name: "gemver_kernel3", scope: !7, file: !7, line: 138, type: !15, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!88 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !89)
!89 = distinct !DILocation(line: 140, column: 11, scope: !87)
!90 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !91)
!91 = distinct !DILocation(line: 140, column: 24, scope: !87)
!92 = !DILocation(line: 140, column: 22, scope: !87)
!93 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !94)
!94 = distinct !DILocation(line: 140, column: 37, scope: !87)
!95 = !DILocation(line: 140, column: 35, scope: !87)
!96 = !DILocation(line: 142, column: 10, scope: !87)
!97 = !DILocation(line: 142, column: 16, scope: !87)
!98 = !DILocation(line: 144, column: 5, scope: !87)
!99 = !DILocation(line: 145, column: 31, scope: !87)
!100 = !DILocation(line: 145, column: 23, scope: !87)
!101 = !DILocation(line: 145, column: 21, scope: !87)
!102 = !DILocation(line: 145, column: 38, scope: !87)
!103 = !DILocation(line: 145, column: 36, scope: !87)
!104 = !DILocation(line: 145, column: 12, scope: !87)
!105 = !DILocation(line: 144, column: 29, scope: !87)
!106 = distinct !{!106, !98, !107, !81}
!107 = !DILocation(line: 146, column: 5, scope: !87)
!108 = !DILocation(line: 148, column: 1, scope: !87)
