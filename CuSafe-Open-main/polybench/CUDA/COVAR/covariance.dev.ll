; ModuleID = 'covariance.cu'
source_filename = "covariance.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mean_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !14 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !17
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !21
  %7 = mul i32 %5, %6, !dbg !24
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !25
  %9 = add i32 %7, %8, !dbg !28
  %10 = icmp slt i32 %9, %0, !dbg !29
  br i1 %10, label %11, label %75, !dbg !29

11:                                               ; preds = %4
  %12 = sext i32 %9 to i64, !dbg !30
  %13 = getelementptr inbounds float, ptr %2, i64 %12, !dbg !30
  store float 0.000000e+00, ptr %13, align 4, !dbg !31, !tbaa !32
  %14 = icmp sgt i32 %1, 0, !dbg !36
  br i1 %14, label %15, label %72, !dbg !37

15:                                               ; preds = %11
  %16 = and i32 %1, 3, !dbg !37
  %17 = icmp ult i32 %1, 4, !dbg !37
  br i1 %17, label %54, label %18, !dbg !37

18:                                               ; preds = %15
  %19 = and i32 %1, 2147483644, !dbg !37
  %20 = add i32 20480, %9, !dbg !37
  %21 = add i32 40960, %9, !dbg !37
  %22 = add i32 61440, %9, !dbg !37
  br label %23, !dbg !37

23:                                               ; preds = %23, %18
  %24 = phi float [ 0.000000e+00, %18 ], [ %50, %23 ], !dbg !38
  %25 = phi i32 [ 0, %18 ], [ %51, %23 ]
  %26 = phi i32 [ 0, %18 ], [ %52, %23 ]
  %27 = mul nuw nsw i32 %25, 20480, !dbg !38
  %28 = add nsw i32 %27, %9, !dbg !39
  %29 = sext i32 %28 to i64, !dbg !40
  %30 = getelementptr inbounds float, ptr %3, i64 %29, !dbg !40
  %31 = load float, ptr %30, align 4, !dbg !40, !tbaa !32
  %32 = fadd contract float %31, %24, !dbg !41
  store float %32, ptr %13, align 4, !dbg !41, !tbaa !32
  %33 = mul nuw i32 %25, 20480, !dbg !38
  %34 = add i32 %33, %20
  %35 = sext i32 %34 to i64, !dbg !40
  %36 = getelementptr inbounds float, ptr %3, i64 %35, !dbg !40
  %37 = load float, ptr %36, align 4, !dbg !40, !tbaa !32
  %38 = fadd contract float %37, %32, !dbg !41
  store float %38, ptr %13, align 4, !dbg !41, !tbaa !32
  %39 = mul nuw i32 %25, 20480, !dbg !38
  %40 = add i32 %39, %21
  %41 = sext i32 %40 to i64, !dbg !40
  %42 = getelementptr inbounds float, ptr %3, i64 %41, !dbg !40
  %43 = load float, ptr %42, align 4, !dbg !40, !tbaa !32
  %44 = fadd contract float %43, %38, !dbg !41
  store float %44, ptr %13, align 4, !dbg !41, !tbaa !32
  %45 = mul nuw i32 %25, 20480, !dbg !38
  %46 = add i32 %45, %22
  %47 = sext i32 %46 to i64, !dbg !40
  %48 = getelementptr inbounds float, ptr %3, i64 %47, !dbg !40
  %49 = load float, ptr %48, align 4, !dbg !40, !tbaa !32
  %50 = fadd contract float %49, %44, !dbg !41
  store float %50, ptr %13, align 4, !dbg !41, !tbaa !32
  %51 = add nuw nsw i32 %25, 4, !dbg !42
  %52 = add i32 %26, 4, !dbg !37
  %53 = icmp eq i32 %52, %19, !dbg !37
  br i1 %53, label %54, label %23, !dbg !37, !llvm.loop !43

54:                                               ; preds = %23, %15
  %55 = phi float [ poison, %15 ], [ %50, %23 ]
  %56 = phi float [ 0.000000e+00, %15 ], [ %50, %23 ]
  %57 = phi i32 [ 0, %15 ], [ %51, %23 ]
  %58 = icmp eq i32 %16, 0, !dbg !37
  br i1 %58, label %72, label %59, !dbg !37

59:                                               ; preds = %54, %59
  %60 = phi float [ %68, %59 ], [ %56, %54 ], !dbg !38
  %61 = phi i32 [ %69, %59 ], [ %57, %54 ]
  %62 = phi i32 [ %70, %59 ], [ 0, %54 ]
  %63 = mul nuw nsw i32 %61, 20480, !dbg !38
  %64 = add nsw i32 %63, %9, !dbg !39
  %65 = sext i32 %64 to i64, !dbg !40
  %66 = getelementptr inbounds float, ptr %3, i64 %65, !dbg !40
  %67 = load float, ptr %66, align 4, !dbg !40, !tbaa !32
  %68 = fadd contract float %67, %60, !dbg !41
  store float %68, ptr %13, align 4, !dbg !41, !tbaa !32
  %69 = add nuw nsw i32 %61, 1, !dbg !42
  %70 = add i32 %62, 1, !dbg !37
  %71 = icmp eq i32 %70, %16, !dbg !37
  br i1 %71, label %72, label %59, !dbg !37, !llvm.loop !46

72:                                               ; preds = %54, %59, %11
  %73 = phi float [ 0.000000e+00, %11 ], [ %55, %54 ], [ %68, %59 ], !dbg !48
  %74 = fdiv contract float %73, 0x414885C200000000, !dbg !48
  store float %74, ptr %13, align 4, !dbg !48, !tbaa !32
  br label %75, !dbg !49

75:                                               ; preds = %72, %4
  ret void, !dbg !50
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z13reduce_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #1 !dbg !51 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !52
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !54
  %7 = mul i32 %5, %6, !dbg !56
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !57
  %9 = add i32 %7, %8, !dbg !59
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !60
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !63
  %12 = mul nuw nsw i32 %10, %11, !dbg !66
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !67
  %14 = add nuw nsw i32 %12, %13, !dbg !70
  %15 = icmp slt i32 %14, %1, !dbg !71
  %16 = icmp slt i32 %9, %0
  %17 = and i1 %16, %15, !dbg !72
  br i1 %17, label %18, label %28, !dbg !72

18:                                               ; preds = %4
  %19 = mul nuw nsw i32 %14, 20480
  %20 = add nsw i32 %19, %9
  %21 = sext i32 %20 to i64
  %22 = getelementptr inbounds float, ptr %3, i64 %21
  %23 = sext i32 %9 to i64
  %24 = getelementptr inbounds float, ptr %2, i64 %23
  %25 = load float, ptr %24, align 4, !dbg !73, !tbaa !32
  %26 = load float, ptr %22, align 4, !dbg !74, !tbaa !32
  %27 = fsub contract float %26, %25, !dbg !74
  store float %27, ptr %22, align 4, !dbg !74, !tbaa !32
  br label %28, !dbg !75

28:                                               ; preds = %18, %4
  ret void, !dbg !76
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z12covar_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !77 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !78
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !80
  %7 = mul i32 %5, %6, !dbg !82
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !83
  %9 = add i32 %7, %8, !dbg !85
  %10 = icmp slt i32 %9, %0, !dbg !86
  br i1 %10, label %11, label %81, !dbg !86

11:                                               ; preds = %4
  %12 = mul nsw i32 %9, 20480
  %13 = icmp sgt i32 %1, 0
  %14 = and i32 %1, 1
  %15 = icmp eq i32 %1, 1
  %16 = and i32 %1, 2147483646
  %17 = add i32 20480, %9
  %18 = icmp eq i32 %14, 0
  br label %19, !dbg !87

19:                                               ; preds = %11, %73
  %20 = phi i32 [ %9, %11 ], [ %79, %73 ]
  %21 = add nsw i32 %20, %12, !dbg !88
  %22 = sext i32 %21 to i64, !dbg !89
  %23 = getelementptr inbounds float, ptr %2, i64 %22, !dbg !89
  store float 0.000000e+00, ptr %23, align 4, !dbg !90, !tbaa !32
  br i1 %13, label %24, label %73, !dbg !91

24:                                               ; preds = %19
  br i1 %15, label %58, label %25, !dbg !91

25:                                               ; preds = %24
  %26 = add i32 20480, %20, !dbg !91
  br label %27, !dbg !91

27:                                               ; preds = %27, %25
  %28 = phi float [ 0.000000e+00, %25 ], [ %52, %27 ], !dbg !92
  %29 = phi i32 [ 0, %25 ], [ %53, %27 ]
  %30 = phi i32 [ 0, %25 ], [ %54, %27 ]
  %31 = mul nuw nsw i32 %29, 20480, !dbg !92
  %32 = add nsw i32 %31, %9, !dbg !93
  %33 = sext i32 %32 to i64, !dbg !94
  %34 = getelementptr inbounds float, ptr %3, i64 %33, !dbg !94
  %35 = load float, ptr %34, align 4, !dbg !94, !tbaa !32
  %36 = add nsw i32 %31, %20, !dbg !95
  %37 = sext i32 %36 to i64, !dbg !96
  %38 = getelementptr inbounds float, ptr %3, i64 %37, !dbg !96
  %39 = load float, ptr %38, align 4, !dbg !96, !tbaa !32
  %40 = fmul contract float %35, %39, !dbg !97
  %41 = fadd contract float %28, %40, !dbg !98
  store float %41, ptr %23, align 4, !dbg !98, !tbaa !32
  %42 = mul nuw i32 %29, 20480, !dbg !92
  %43 = add i32 %42, %17
  %44 = sext i32 %43 to i64, !dbg !94
  %45 = getelementptr inbounds float, ptr %3, i64 %44, !dbg !94
  %46 = load float, ptr %45, align 4, !dbg !94, !tbaa !32
  %47 = add i32 %42, %26
  %48 = sext i32 %47 to i64, !dbg !96
  %49 = getelementptr inbounds float, ptr %3, i64 %48, !dbg !96
  %50 = load float, ptr %49, align 4, !dbg !96, !tbaa !32
  %51 = fmul contract float %46, %50, !dbg !97
  %52 = fadd contract float %41, %51, !dbg !98
  store float %52, ptr %23, align 4, !dbg !98, !tbaa !32
  %53 = add nuw nsw i32 %29, 2, !dbg !99
  %54 = add i32 %30, 2, !dbg !91
  %55 = icmp eq i32 %54, %16, !dbg !91
  br i1 %55, label %56, label %27, !dbg !91, !llvm.loop !100

56:                                               ; preds = %27
  %57 = mul nuw nsw i32 %53, 20480, !dbg !92
  br label %58, !dbg !91

58:                                               ; preds = %56, %24
  %59 = phi float [ poison, %24 ], [ %52, %56 ]
  %60 = phi float [ 0.000000e+00, %24 ], [ %52, %56 ]
  %61 = phi i32 [ 0, %24 ], [ %57, %56 ]
  br i1 %18, label %73, label %62, !dbg !91

62:                                               ; preds = %58
  %63 = add nsw i32 %61, %9, !dbg !93
  %64 = sext i32 %63 to i64, !dbg !94
  %65 = getelementptr inbounds float, ptr %3, i64 %64, !dbg !94
  %66 = load float, ptr %65, align 4, !dbg !94, !tbaa !32
  %67 = add nsw i32 %61, %20, !dbg !95
  %68 = sext i32 %67 to i64, !dbg !96
  %69 = getelementptr inbounds float, ptr %3, i64 %68, !dbg !96
  %70 = load float, ptr %69, align 4, !dbg !96, !tbaa !32
  %71 = fmul contract float %66, %70, !dbg !97
  %72 = fadd contract float %60, %71, !dbg !98
  store float %72, ptr %23, align 4, !dbg !98, !tbaa !32
  br label %73, !dbg !102

73:                                               ; preds = %62, %58, %19
  %74 = phi float [ 0.000000e+00, %19 ], [ %59, %58 ], [ %72, %62 ], !dbg !103
  %75 = mul nsw i32 %20, 20480, !dbg !102
  %76 = add nsw i32 %75, %9, !dbg !104
  %77 = sext i32 %76 to i64, !dbg !105
  %78 = getelementptr inbounds float, ptr %2, i64 %77, !dbg !105
  store float %74, ptr %78, align 4, !dbg !106, !tbaa !32
  %79 = add nsw i32 %20, 1, !dbg !107
  %80 = icmp slt i32 %79, %0, !dbg !108
  br i1 %80, label %19, label %81, !dbg !87, !llvm.loop !109

81:                                               ; preds = %73, %4
  ret void, !dbg !111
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

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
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
!7 = !DIFile(filename: "covariance.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/COVAR")
!8 = !{ptr @_Z11mean_kerneliiPfS_}
!9 = !{ptr @_Z13reduce_kerneliiPfS_}
!10 = !{ptr @_Z12covar_kerneliiPfS_}
!11 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!12 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!13 = !{i32 2, i32 0}
!14 = distinct !DISubprogram(name: "mean_kernel", scope: !7, file: !7, line: 107, type: !15, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 66, type: !15, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!20 = distinct !DILocation(line: 108, column: 11, scope: !14)
!21 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 79, type: !15, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!23 = distinct !DILocation(line: 108, column: 24, scope: !14)
!24 = !DILocation(line: 108, column: 22, scope: !14)
!25 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!27 = distinct !DILocation(line: 108, column: 37, scope: !14)
!28 = !DILocation(line: 108, column: 35, scope: !14)
!29 = !DILocation(line: 110, column: 9, scope: !14)
!30 = !DILocation(line: 111, column: 5, scope: !14)
!31 = !DILocation(line: 111, column: 13, scope: !14)
!32 = !{!33, !33, i64 0}
!33 = !{!"float", !34, i64 0}
!34 = !{!"omnipotent char", !35, i64 0}
!35 = !{!"Simple C++ TBAA"}
!36 = !DILocation(line: 114, column: 19, scope: !14)
!37 = !DILocation(line: 114, column: 5, scope: !14)
!38 = !DILocation(line: 115, column: 25, scope: !14)
!39 = !DILocation(line: 115, column: 29, scope: !14)
!40 = !DILocation(line: 115, column: 18, scope: !14)
!41 = !DILocation(line: 115, column: 15, scope: !14)
!42 = !DILocation(line: 114, column: 29, scope: !14)
!43 = distinct !{!43, !37, !44, !45}
!44 = !DILocation(line: 116, column: 5, scope: !14)
!45 = !{!"llvm.loop.mustprogress"}
!46 = distinct !{!46, !47}
!47 = !{!"llvm.loop.unroll.disable"}
!48 = !DILocation(line: 117, column: 13, scope: !14)
!49 = !DILocation(line: 118, column: 3, scope: !14)
!50 = !DILocation(line: 119, column: 1, scope: !14)
!51 = distinct !DISubprogram(name: "reduce_kernel", scope: !7, file: !7, line: 121, type: !15, scopeLine: 121, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!52 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !53)
!53 = distinct !DILocation(line: 122, column: 11, scope: !51)
!54 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !55)
!55 = distinct !DILocation(line: 122, column: 24, scope: !51)
!56 = !DILocation(line: 122, column: 22, scope: !51)
!57 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !58)
!58 = distinct !DILocation(line: 122, column: 37, scope: !51)
!59 = !DILocation(line: 122, column: 35, scope: !51)
!60 = !DILocation(line: 67, column: 3, scope: !61, inlinedAt: !62)
!61 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 67, type: !15, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!62 = distinct !DILocation(line: 123, column: 11, scope: !51)
!63 = !DILocation(line: 80, column: 3, scope: !64, inlinedAt: !65)
!64 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 80, type: !15, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!65 = distinct !DILocation(line: 123, column: 24, scope: !51)
!66 = !DILocation(line: 123, column: 22, scope: !51)
!67 = !DILocation(line: 54, column: 3, scope: !68, inlinedAt: !69)
!68 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 54, type: !15, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!69 = distinct !DILocation(line: 123, column: 37, scope: !51)
!70 = !DILocation(line: 123, column: 35, scope: !51)
!71 = !DILocation(line: 125, column: 10, scope: !51)
!72 = !DILocation(line: 125, column: 19, scope: !51)
!73 = !DILocation(line: 126, column: 24, scope: !51)
!74 = !DILocation(line: 126, column: 21, scope: !51)
!75 = !DILocation(line: 127, column: 3, scope: !51)
!76 = !DILocation(line: 128, column: 1, scope: !51)
!77 = distinct !DISubprogram(name: "covar_kernel", scope: !7, file: !7, line: 130, type: !15, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!78 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !79)
!79 = distinct !DILocation(line: 131, column: 12, scope: !77)
!80 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !81)
!81 = distinct !DILocation(line: 131, column: 25, scope: !77)
!82 = !DILocation(line: 131, column: 23, scope: !77)
!83 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !84)
!84 = distinct !DILocation(line: 131, column: 38, scope: !77)
!85 = !DILocation(line: 131, column: 36, scope: !77)
!86 = !DILocation(line: 134, column: 10, scope: !77)
!87 = !DILocation(line: 135, column: 5, scope: !77)
!88 = !DILocation(line: 136, column: 21, scope: !77)
!89 = !DILocation(line: 136, column: 7, scope: !77)
!90 = !DILocation(line: 136, column: 27, scope: !77)
!91 = !DILocation(line: 137, column: 7, scope: !77)
!92 = !DILocation(line: 138, column: 39, scope: !77)
!93 = !DILocation(line: 138, column: 43, scope: !77)
!94 = !DILocation(line: 138, column: 32, scope: !77)
!95 = !DILocation(line: 138, column: 62, scope: !77)
!96 = !DILocation(line: 138, column: 51, scope: !77)
!97 = !DILocation(line: 138, column: 49, scope: !77)
!98 = !DILocation(line: 138, column: 29, scope: !77)
!99 = !DILocation(line: 137, column: 31, scope: !77)
!100 = distinct !{!100, !91, !101, !45}
!101 = !DILocation(line: 139, column: 7, scope: !77)
!102 = !DILocation(line: 140, column: 17, scope: !77)
!103 = !DILocation(line: 140, column: 29, scope: !77)
!104 = !DILocation(line: 140, column: 21, scope: !77)
!105 = !DILocation(line: 140, column: 7, scope: !77)
!106 = !DILocation(line: 140, column: 27, scope: !77)
!107 = !DILocation(line: 135, column: 33, scope: !77)
!108 = !DILocation(line: 135, column: 22, scope: !77)
!109 = distinct !{!109, !87, !110, !45}
!110 = !DILocation(line: 141, column: 5, scope: !77)
!111 = !DILocation(line: 143, column: 1, scope: !77)
