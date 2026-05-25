; ModuleID = '2mm.cu'
source_filename = "2mm.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm2_kernel1iiiiffPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5, ptr noundef writeonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8) local_unnamed_addr #0 !dbg !13 {
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !16
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !20
  %12 = mul i32 %10, %11, !dbg !23
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !24
  %14 = add i32 %12, %13, !dbg !27
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !28
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !31
  %17 = mul nuw nsw i32 %15, %16, !dbg !34
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !35
  %19 = add nuw nsw i32 %17, %18, !dbg !38
  %20 = icmp slt i32 %19, %0, !dbg !39
  %21 = icmp slt i32 %14, %1
  %22 = and i1 %20, %21, !dbg !40
  br i1 %22, label %23, label %83, !dbg !40

23:                                               ; preds = %9
  %24 = shl nsw i32 %19, 12, !dbg !41
  %25 = add nsw i32 %24, %14, !dbg !42
  %26 = sext i32 %25 to i64, !dbg !43
  %27 = getelementptr inbounds float, ptr %6, i64 %26, !dbg !43
  store float 0.000000e+00, ptr %27, align 4, !dbg !44, !tbaa !45
  %28 = icmp sgt i32 %2, 0, !dbg !49
  br i1 %28, label %29, label %83, !dbg !50

29:                                               ; preds = %23
  %30 = and i32 %2, 1, !dbg !50
  %31 = icmp eq i32 %2, 1, !dbg !50
  br i1 %31, label %66, label %32, !dbg !50

32:                                               ; preds = %29
  %33 = and i32 %2, 2147483646, !dbg !50
  br label %34, !dbg !50

34:                                               ; preds = %34, %32
  %35 = phi float [ 0.000000e+00, %32 ], [ %62, %34 ], !dbg !51
  %36 = phi i32 [ 0, %32 ], [ %63, %34 ]
  %37 = phi i32 [ 0, %32 ], [ %64, %34 ]
  %38 = add nuw nsw i32 %36, %24, !dbg !51
  %39 = zext nneg i32 %38 to i64, !dbg !52
  %40 = getelementptr inbounds nuw float, ptr %7, i64 %39, !dbg !52
  %41 = load float, ptr %40, align 4, !dbg !52, !tbaa !45
  %42 = fmul contract float %4, %41, !dbg !53
  %43 = shl nsw i32 %36, 12, !dbg !54
  %44 = add nsw i32 %43, %14, !dbg !55
  %45 = sext i32 %44 to i64, !dbg !56
  %46 = getelementptr inbounds float, ptr %8, i64 %45, !dbg !56
  %47 = load float, ptr %46, align 4, !dbg !56, !tbaa !45
  %48 = fmul contract float %42, %47, !dbg !57
  %49 = fadd contract float %35, %48, !dbg !58
  store float %49, ptr %27, align 4, !dbg !58, !tbaa !45
  %50 = or disjoint i32 %36, 1, !dbg !59
  %51 = add nuw nsw i32 %50, %24, !dbg !51
  %52 = zext nneg i32 %51 to i64, !dbg !52
  %53 = getelementptr inbounds nuw float, ptr %7, i64 %52, !dbg !52
  %54 = load float, ptr %53, align 4, !dbg !52, !tbaa !45
  %55 = fmul contract float %4, %54, !dbg !53
  %56 = shl nsw i32 %50, 12, !dbg !54
  %57 = add nsw i32 %56, %14, !dbg !55
  %58 = sext i32 %57 to i64, !dbg !56
  %59 = getelementptr inbounds float, ptr %8, i64 %58, !dbg !56
  %60 = load float, ptr %59, align 4, !dbg !56, !tbaa !45
  %61 = fmul contract float %55, %60, !dbg !57
  %62 = fadd contract float %49, %61, !dbg !58
  store float %62, ptr %27, align 4, !dbg !58, !tbaa !45
  %63 = add nuw nsw i32 %36, 2, !dbg !59
  %64 = add i32 %37, 2, !dbg !50
  %65 = icmp eq i32 %64, %33, !dbg !50
  br i1 %65, label %66, label %34, !dbg !50, !llvm.loop !60

66:                                               ; preds = %34, %29
  %67 = phi float [ 0.000000e+00, %29 ], [ %62, %34 ]
  %68 = phi i32 [ 0, %29 ], [ %63, %34 ]
  %69 = icmp eq i32 %30, 0, !dbg !50
  br i1 %69, label %83, label %70, !dbg !50

70:                                               ; preds = %66
  %71 = add nuw nsw i32 %68, %24, !dbg !51
  %72 = zext nneg i32 %71 to i64, !dbg !52
  %73 = getelementptr inbounds nuw float, ptr %7, i64 %72, !dbg !52
  %74 = load float, ptr %73, align 4, !dbg !52, !tbaa !45
  %75 = fmul contract float %4, %74, !dbg !53
  %76 = shl nsw i32 %68, 12, !dbg !54
  %77 = add nsw i32 %76, %14, !dbg !55
  %78 = sext i32 %77 to i64, !dbg !56
  %79 = getelementptr inbounds float, ptr %8, i64 %78, !dbg !56
  %80 = load float, ptr %79, align 4, !dbg !56, !tbaa !45
  %81 = fmul contract float %75, %80, !dbg !57
  %82 = fadd contract float %67, %81, !dbg !58
  store float %82, ptr %27, align 4, !dbg !58, !tbaa !45
  br label %83, !dbg !63

83:                                               ; preds = %70, %66, %23, %9
  ret void, !dbg !63
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm2_kernel2iiiiffPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, float noundef %4, float noundef %5, ptr noundef readonly captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef captures(none) %8) local_unnamed_addr #0 !dbg !64 {
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !65
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !67
  %12 = mul i32 %10, %11, !dbg !69
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !70
  %14 = add i32 %12, %13, !dbg !72
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !73
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !75
  %17 = mul nuw nsw i32 %15, %16, !dbg !77
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !78
  %19 = add nuw nsw i32 %17, %18, !dbg !80
  %20 = icmp slt i32 %19, %0, !dbg !81
  %21 = icmp slt i32 %14, %3
  %22 = and i1 %20, %21, !dbg !82
  br i1 %22, label %23, label %82, !dbg !82

23:                                               ; preds = %9
  %24 = shl nsw i32 %19, 12, !dbg !83
  %25 = add nsw i32 %24, %14, !dbg !84
  %26 = sext i32 %25 to i64, !dbg !85
  %27 = getelementptr inbounds float, ptr %8, i64 %26, !dbg !85
  %28 = load float, ptr %27, align 4, !dbg !86, !tbaa !45
  %29 = fmul contract float %5, %28, !dbg !86
  store float %29, ptr %27, align 4, !dbg !86, !tbaa !45
  %30 = icmp sgt i32 %1, 0, !dbg !87
  br i1 %30, label %31, label %82, !dbg !88

31:                                               ; preds = %23
  %32 = and i32 %1, 1, !dbg !88
  %33 = icmp eq i32 %1, 1, !dbg !88
  br i1 %33, label %66, label %34, !dbg !88

34:                                               ; preds = %31
  %35 = and i32 %1, 2147483646, !dbg !88
  br label %36, !dbg !88

36:                                               ; preds = %36, %34
  %37 = phi float [ %29, %34 ], [ %62, %36 ], !dbg !89
  %38 = phi i32 [ 0, %34 ], [ %63, %36 ]
  %39 = phi i32 [ 0, %34 ], [ %64, %36 ]
  %40 = add nuw nsw i32 %38, %24, !dbg !89
  %41 = zext nneg i32 %40 to i64, !dbg !90
  %42 = getelementptr inbounds nuw float, ptr %6, i64 %41, !dbg !90
  %43 = load float, ptr %42, align 4, !dbg !90, !tbaa !45
  %44 = shl nsw i32 %38, 12, !dbg !91
  %45 = add nsw i32 %44, %14, !dbg !92
  %46 = sext i32 %45 to i64, !dbg !93
  %47 = getelementptr inbounds float, ptr %7, i64 %46, !dbg !93
  %48 = load float, ptr %47, align 4, !dbg !93, !tbaa !45
  %49 = fmul contract float %43, %48, !dbg !94
  %50 = fadd contract float %37, %49, !dbg !95
  store float %50, ptr %27, align 4, !dbg !95, !tbaa !45
  %51 = or disjoint i32 %38, 1, !dbg !96
  %52 = add nuw nsw i32 %51, %24, !dbg !89
  %53 = zext nneg i32 %52 to i64, !dbg !90
  %54 = getelementptr inbounds nuw float, ptr %6, i64 %53, !dbg !90
  %55 = load float, ptr %54, align 4, !dbg !90, !tbaa !45
  %56 = shl nsw i32 %51, 12, !dbg !91
  %57 = add nsw i32 %56, %14, !dbg !92
  %58 = sext i32 %57 to i64, !dbg !93
  %59 = getelementptr inbounds float, ptr %7, i64 %58, !dbg !93
  %60 = load float, ptr %59, align 4, !dbg !93, !tbaa !45
  %61 = fmul contract float %55, %60, !dbg !94
  %62 = fadd contract float %50, %61, !dbg !95
  store float %62, ptr %27, align 4, !dbg !95, !tbaa !45
  %63 = add nuw nsw i32 %38, 2, !dbg !96
  %64 = add i32 %39, 2, !dbg !88
  %65 = icmp eq i32 %64, %35, !dbg !88
  br i1 %65, label %66, label %36, !dbg !88, !llvm.loop !97

66:                                               ; preds = %36, %31
  %67 = phi float [ %29, %31 ], [ %62, %36 ]
  %68 = phi i32 [ 0, %31 ], [ %63, %36 ]
  %69 = icmp eq i32 %32, 0, !dbg !88
  br i1 %69, label %82, label %70, !dbg !88

70:                                               ; preds = %66
  %71 = add nuw nsw i32 %68, %24, !dbg !89
  %72 = zext nneg i32 %71 to i64, !dbg !90
  %73 = getelementptr inbounds nuw float, ptr %6, i64 %72, !dbg !90
  %74 = load float, ptr %73, align 4, !dbg !90, !tbaa !45
  %75 = shl nsw i32 %68, 12, !dbg !91
  %76 = add nsw i32 %75, %14, !dbg !92
  %77 = sext i32 %76 to i64, !dbg !93
  %78 = getelementptr inbounds float, ptr %7, i64 %77, !dbg !93
  %79 = load float, ptr %78, align 4, !dbg !93, !tbaa !45
  %80 = fmul contract float %74, %79, !dbg !94
  %81 = fadd contract float %67, %80, !dbg !95
  store float %81, ptr %27, align 4, !dbg !95, !tbaa !45
  br label %82, !dbg !99

82:                                               ; preds = %70, %66, %23, %9
  ret void, !dbg !99
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "2mm.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/2MM")
!8 = !{ptr @_Z11mm2_kernel1iiiiffPfS_S_}
!9 = !{ptr @_Z11mm2_kernel2iiiiffPfS_S_}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "mm2_kernel1", scope: !7, file: !7, line: 94, type: !14, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 97, column: 11, scope: !13)
!20 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 79, type: !14, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 97, column: 24, scope: !13)
!23 = !DILocation(line: 97, column: 22, scope: !13)
!24 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 97, column: 37, scope: !13)
!27 = !DILocation(line: 97, column: 35, scope: !13)
!28 = !DILocation(line: 67, column: 3, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 67, type: !14, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!30 = distinct !DILocation(line: 98, column: 11, scope: !13)
!31 = !DILocation(line: 80, column: 3, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 80, type: !14, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!33 = distinct !DILocation(line: 98, column: 24, scope: !13)
!34 = !DILocation(line: 98, column: 22, scope: !13)
!35 = !DILocation(line: 54, column: 3, scope: !36, inlinedAt: !37)
!36 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 54, type: !14, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!37 = distinct !DILocation(line: 98, column: 37, scope: !13)
!38 = !DILocation(line: 98, column: 35, scope: !13)
!39 = !DILocation(line: 100, column: 10, scope: !13)
!40 = !DILocation(line: 100, column: 20, scope: !13)
!41 = !DILocation(line: 101, column: 11, scope: !13)
!42 = !DILocation(line: 101, column: 16, scope: !13)
!43 = !DILocation(line: 101, column: 5, scope: !13)
!44 = !DILocation(line: 101, column: 21, scope: !13)
!45 = !{!46, !46, i64 0}
!46 = !{!"float", !47, i64 0}
!47 = !{!"omnipotent char", !48, i64 0}
!48 = !{!"Simple C++ TBAA"}
!49 = !DILocation(line: 103, column: 19, scope: !13)
!50 = !DILocation(line: 103, column: 5, scope: !13)
!51 = !DILocation(line: 104, column: 43, scope: !13)
!52 = !DILocation(line: 104, column: 34, scope: !13)
!53 = !DILocation(line: 104, column: 32, scope: !13)
!54 = !DILocation(line: 104, column: 54, scope: !13)
!55 = !DILocation(line: 104, column: 59, scope: !13)
!56 = !DILocation(line: 104, column: 50, scope: !13)
!57 = !DILocation(line: 104, column: 48, scope: !13)
!58 = !DILocation(line: 104, column: 23, scope: !13)
!59 = !DILocation(line: 103, column: 30, scope: !13)
!60 = distinct !{!60, !50, !61, !62}
!61 = !DILocation(line: 105, column: 5, scope: !13)
!62 = !{!"llvm.loop.mustprogress"}
!63 = !DILocation(line: 107, column: 1, scope: !13)
!64 = distinct !DISubprogram(name: "mm2_kernel2", scope: !7, file: !7, line: 109, type: !14, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!65 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !66)
!66 = distinct !DILocation(line: 112, column: 11, scope: !64)
!67 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !68)
!68 = distinct !DILocation(line: 112, column: 24, scope: !64)
!69 = !DILocation(line: 112, column: 22, scope: !64)
!70 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !71)
!71 = distinct !DILocation(line: 112, column: 37, scope: !64)
!72 = !DILocation(line: 112, column: 35, scope: !64)
!73 = !DILocation(line: 67, column: 3, scope: !29, inlinedAt: !74)
!74 = distinct !DILocation(line: 113, column: 11, scope: !64)
!75 = !DILocation(line: 80, column: 3, scope: !32, inlinedAt: !76)
!76 = distinct !DILocation(line: 113, column: 24, scope: !64)
!77 = !DILocation(line: 113, column: 22, scope: !64)
!78 = !DILocation(line: 54, column: 3, scope: !36, inlinedAt: !79)
!79 = distinct !DILocation(line: 113, column: 37, scope: !64)
!80 = !DILocation(line: 113, column: 35, scope: !64)
!81 = !DILocation(line: 115, column: 10, scope: !64)
!82 = !DILocation(line: 115, column: 20, scope: !64)
!83 = !DILocation(line: 116, column: 9, scope: !64)
!84 = !DILocation(line: 116, column: 14, scope: !64)
!85 = !DILocation(line: 116, column: 5, scope: !64)
!86 = !DILocation(line: 116, column: 19, scope: !64)
!87 = !DILocation(line: 118, column: 19, scope: !64)
!88 = !DILocation(line: 118, column: 5, scope: !64)
!89 = !DILocation(line: 119, column: 35, scope: !64)
!90 = !DILocation(line: 119, column: 24, scope: !64)
!91 = !DILocation(line: 119, column: 46, scope: !64)
!92 = !DILocation(line: 119, column: 51, scope: !64)
!93 = !DILocation(line: 119, column: 42, scope: !64)
!94 = !DILocation(line: 119, column: 40, scope: !64)
!95 = !DILocation(line: 119, column: 21, scope: !64)
!96 = !DILocation(line: 118, column: 30, scope: !64)
!97 = distinct !{!97, !88, !98, !62}
!98 = !DILocation(line: 120, column: 5, scope: !64)
!99 = !DILocation(line: 122, column: 1, scope: !64)
