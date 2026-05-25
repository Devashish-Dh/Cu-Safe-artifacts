; ModuleID = 'fdtd2d.cu'
source_filename = "fdtd2d.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17fdtd_step1_kerneliiPfS_S_S_i(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readnone captures(none) %3, ptr noundef captures(none) %4, ptr noundef readonly captures(none) %5, i32 noundef %6) local_unnamed_addr #0 !dbg !14 {
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !17
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !21
  %10 = mul i32 %8, %9, !dbg !24
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !25
  %12 = add i32 %10, %11, !dbg !28
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !29
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !32
  %15 = mul nuw nsw i32 %13, %14, !dbg !35
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !36
  %17 = add nuw nsw i32 %15, %16, !dbg !39
  %18 = icmp slt i32 %17, %0, !dbg !40
  %19 = icmp slt i32 %12, %1
  %20 = and i1 %18, %19, !dbg !41
  br i1 %20, label %21, label %45, !dbg !41

21:                                               ; preds = %7
  %22 = icmp eq i32 %17, 0, !dbg !42
  br i1 %22, label %23, label %29, !dbg !42

23:                                               ; preds = %21
  %24 = sext i32 %6 to i64, !dbg !43
  %25 = getelementptr inbounds float, ptr %2, i64 %24, !dbg !43
  %26 = load float, ptr %25, align 4, !dbg !43, !tbaa !44
  %27 = sext i32 %12 to i64, !dbg !48
  %28 = getelementptr inbounds float, ptr %4, i64 %27, !dbg !48
  store float %26, ptr %28, align 4, !dbg !49, !tbaa !44
  br label %45, !dbg !50

29:                                               ; preds = %21
  %30 = mul nuw nsw i32 %17, 20480, !dbg !51
  %31 = add nsw i32 %30, %12, !dbg !52
  %32 = sext i32 %31 to i64, !dbg !53
  %33 = getelementptr inbounds float, ptr %4, i64 %32, !dbg !53
  %34 = load float, ptr %33, align 4, !dbg !53, !tbaa !44
  %35 = getelementptr inbounds float, ptr %5, i64 %32, !dbg !54
  %36 = load float, ptr %35, align 4, !dbg !54, !tbaa !44
  %37 = add i32 %12, -20480, !dbg !55
  %38 = add i32 %37, %30, !dbg !56
  %39 = sext i32 %38 to i64, !dbg !57
  %40 = getelementptr inbounds float, ptr %5, i64 %39, !dbg !57
  %41 = load float, ptr %40, align 4, !dbg !57, !tbaa !44
  %42 = fsub contract float %36, %41, !dbg !58
  %43 = fmul contract float %42, 5.000000e-01, !dbg !59
  %44 = fsub contract float %34, %43, !dbg !60
  store float %44, ptr %33, align 4, !dbg !61, !tbaa !44
  br label %45

45:                                               ; preds = %23, %29, %7
  ret void, !dbg !62
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17fdtd_step2_kerneliiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef captures(none) %2, ptr noundef readnone captures(none) %3, ptr noundef readonly captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !63 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !64
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !66
  %9 = mul i32 %7, %8, !dbg !68
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !69
  %11 = add i32 %9, %10, !dbg !71
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !72
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !74
  %14 = mul nuw nsw i32 %12, %13, !dbg !76
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !77
  %16 = add nuw nsw i32 %14, %15, !dbg !79
  %17 = icmp slt i32 %16, %0, !dbg !80
  br i1 %17, label %18, label %38, !dbg !81

18:                                               ; preds = %6
  %19 = icmp slt i32 %11, %1, !dbg !82
  %20 = icmp sgt i32 %11, 0
  %21 = and i1 %20, %19, !dbg !83
  br i1 %21, label %22, label %38, !dbg !83

22:                                               ; preds = %18
  %23 = mul nuw nsw i32 %16, 20480, !dbg !84
  %24 = add nuw nsw i32 %23, %11, !dbg !85
  %25 = zext nneg i32 %24 to i64, !dbg !86
  %26 = getelementptr inbounds nuw float, ptr %2, i64 %25, !dbg !86
  %27 = load float, ptr %26, align 4, !dbg !86, !tbaa !44
  %28 = getelementptr inbounds nuw float, ptr %4, i64 %25, !dbg !87
  %29 = load float, ptr %28, align 4, !dbg !87, !tbaa !44
  %30 = add nsw i32 %11, -1, !dbg !88
  %31 = add nuw nsw i32 %30, %23, !dbg !89
  %32 = zext nneg i32 %31 to i64, !dbg !90
  %33 = getelementptr inbounds nuw float, ptr %4, i64 %32, !dbg !90
  %34 = load float, ptr %33, align 4, !dbg !90, !tbaa !44
  %35 = fsub contract float %29, %34, !dbg !91
  %36 = fmul contract float %35, 5.000000e-01, !dbg !92
  %37 = fsub contract float %27, %36, !dbg !93
  store float %37, ptr %26, align 4, !dbg !94, !tbaa !44
  br label %38, !dbg !95

38:                                               ; preds = %22, %18, %6
  ret void, !dbg !96
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17fdtd_step3_kerneliiPfS_S_i(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !97 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !98
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !100
  %9 = mul i32 %7, %8, !dbg !102
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !103
  %11 = add i32 %9, %10, !dbg !105
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !106
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !108
  %14 = mul nuw nsw i32 %12, %13, !dbg !110
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !111
  %16 = add nuw nsw i32 %14, %15, !dbg !113
  %17 = add nsw i32 %0, -1, !dbg !114
  %18 = icmp slt i32 %16, %17, !dbg !115
  %19 = add nsw i32 %1, -1
  %20 = icmp slt i32 %11, %19
  %21 = select i1 %18, i1 %20, i1 false, !dbg !116
  br i1 %21, label %22, label %47, !dbg !116

22:                                               ; preds = %6
  %23 = mul nuw nsw i32 %16, 20480, !dbg !117
  %24 = add nsw i32 %23, %11, !dbg !118
  %25 = sext i32 %24 to i64, !dbg !119
  %26 = getelementptr inbounds float, ptr %4, i64 %25, !dbg !119
  %27 = load float, ptr %26, align 4, !dbg !119, !tbaa !44
  %28 = add nsw i32 %11, 1, !dbg !120
  %29 = add nsw i32 %28, %23, !dbg !121
  %30 = sext i32 %29 to i64, !dbg !122
  %31 = getelementptr inbounds float, ptr %2, i64 %30, !dbg !122
  %32 = load float, ptr %31, align 4, !dbg !122, !tbaa !44
  %33 = getelementptr inbounds float, ptr %2, i64 %25, !dbg !123
  %34 = load float, ptr %33, align 4, !dbg !123, !tbaa !44
  %35 = fsub contract float %32, %34, !dbg !124
  %36 = add i32 %11, 20480, !dbg !125
  %37 = add i32 %36, %23, !dbg !126
  %38 = sext i32 %37 to i64, !dbg !127
  %39 = getelementptr inbounds float, ptr %3, i64 %38, !dbg !127
  %40 = load float, ptr %39, align 4, !dbg !127, !tbaa !44
  %41 = fadd contract float %35, %40, !dbg !128
  %42 = getelementptr inbounds float, ptr %3, i64 %25, !dbg !129
  %43 = load float, ptr %42, align 4, !dbg !129, !tbaa !44
  %44 = fsub contract float %41, %43, !dbg !130
  %45 = fmul contract float %44, 0x3FE6666660000000, !dbg !131
  %46 = fsub contract float %27, %45, !dbg !132
  store float %46, ptr %26, align 4, !dbg !133, !tbaa !44
  br label %47, !dbg !134

47:                                               ; preds = %22, %6
  ret void, !dbg !135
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

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "fdtd2d.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/FDTD-2D")
!8 = !{ptr @_Z17fdtd_step1_kerneliiPfS_S_S_i}
!9 = !{ptr @_Z17fdtd_step2_kerneliiPfS_S_i}
!10 = !{ptr @_Z17fdtd_step3_kerneliiPfS_S_i}
!11 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!12 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!13 = !{i32 2, i32 0}
!14 = distinct !DISubprogram(name: "fdtd_step1_kernel", scope: !7, file: !7, line: 111, type: !15, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 66, type: !15, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!20 = distinct !DILocation(line: 114, column: 11, scope: !14)
!21 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 79, type: !15, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!23 = distinct !DILocation(line: 114, column: 24, scope: !14)
!24 = !DILocation(line: 114, column: 22, scope: !14)
!25 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!27 = distinct !DILocation(line: 114, column: 37, scope: !14)
!28 = !DILocation(line: 114, column: 35, scope: !14)
!29 = !DILocation(line: 67, column: 3, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 67, type: !15, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!31 = distinct !DILocation(line: 115, column: 11, scope: !14)
!32 = !DILocation(line: 80, column: 3, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 80, type: !15, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!34 = distinct !DILocation(line: 115, column: 24, scope: !14)
!35 = !DILocation(line: 115, column: 22, scope: !14)
!36 = !DILocation(line: 54, column: 3, scope: !37, inlinedAt: !38)
!37 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 54, type: !15, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!38 = distinct !DILocation(line: 115, column: 37, scope: !14)
!39 = !DILocation(line: 115, column: 35, scope: !14)
!40 = !DILocation(line: 117, column: 10, scope: !14)
!41 = !DILocation(line: 117, column: 20, scope: !14)
!42 = !DILocation(line: 118, column: 11, scope: !14)
!43 = !DILocation(line: 119, column: 24, scope: !14)
!44 = !{!45, !45, i64 0}
!45 = !{!"float", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C++ TBAA"}
!48 = !DILocation(line: 119, column: 7, scope: !14)
!49 = !DILocation(line: 119, column: 22, scope: !14)
!50 = !DILocation(line: 120, column: 5, scope: !14)
!51 = !DILocation(line: 122, column: 16, scope: !14)
!52 = !DILocation(line: 122, column: 21, scope: !14)
!53 = !DILocation(line: 122, column: 11, scope: !14)
!54 = !DILocation(line: 122, column: 36, scope: !14)
!55 = !DILocation(line: 122, column: 64, scope: !14)
!56 = !DILocation(line: 122, column: 69, scope: !14)
!57 = !DILocation(line: 122, column: 53, scope: !14)
!58 = !DILocation(line: 122, column: 51, scope: !14)
!59 = !DILocation(line: 122, column: 33, scope: !14)
!60 = !DILocation(line: 122, column: 26, scope: !14)
!61 = !DILocation(line: 121, column: 22, scope: !14)
!62 = !DILocation(line: 125, column: 1, scope: !14)
!63 = distinct !DISubprogram(name: "fdtd_step2_kernel", scope: !7, file: !7, line: 127, type: !15, scopeLine: 128, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!64 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !65)
!65 = distinct !DILocation(line: 129, column: 11, scope: !63)
!66 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !67)
!67 = distinct !DILocation(line: 129, column: 24, scope: !63)
!68 = !DILocation(line: 129, column: 22, scope: !63)
!69 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !70)
!70 = distinct !DILocation(line: 129, column: 37, scope: !63)
!71 = !DILocation(line: 129, column: 35, scope: !63)
!72 = !DILocation(line: 67, column: 3, scope: !30, inlinedAt: !73)
!73 = distinct !DILocation(line: 130, column: 11, scope: !63)
!74 = !DILocation(line: 80, column: 3, scope: !33, inlinedAt: !75)
!75 = distinct !DILocation(line: 130, column: 24, scope: !63)
!76 = !DILocation(line: 130, column: 22, scope: !63)
!77 = !DILocation(line: 54, column: 3, scope: !37, inlinedAt: !78)
!78 = distinct !DILocation(line: 130, column: 37, scope: !63)
!79 = !DILocation(line: 130, column: 35, scope: !63)
!80 = !DILocation(line: 132, column: 10, scope: !63)
!81 = !DILocation(line: 132, column: 20, scope: !63)
!82 = !DILocation(line: 132, column: 26, scope: !63)
!83 = !DILocation(line: 132, column: 36, scope: !63)
!84 = !DILocation(line: 134, column: 14, scope: !63)
!85 = !DILocation(line: 134, column: 19, scope: !63)
!86 = !DILocation(line: 134, column: 9, scope: !63)
!87 = !DILocation(line: 134, column: 34, scope: !63)
!88 = !DILocation(line: 134, column: 66, scope: !63)
!89 = !DILocation(line: 134, column: 61, scope: !63)
!90 = !DILocation(line: 134, column: 51, scope: !63)
!91 = !DILocation(line: 134, column: 49, scope: !63)
!92 = !DILocation(line: 134, column: 31, scope: !63)
!93 = !DILocation(line: 134, column: 24, scope: !63)
!94 = !DILocation(line: 133, column: 20, scope: !63)
!95 = !DILocation(line: 135, column: 3, scope: !63)
!96 = !DILocation(line: 136, column: 1, scope: !63)
!97 = distinct !DISubprogram(name: "fdtd_step3_kernel", scope: !7, file: !7, line: 138, type: !15, scopeLine: 139, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!98 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !99)
!99 = distinct !DILocation(line: 140, column: 11, scope: !97)
!100 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !101)
!101 = distinct !DILocation(line: 140, column: 24, scope: !97)
!102 = !DILocation(line: 140, column: 22, scope: !97)
!103 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !104)
!104 = distinct !DILocation(line: 140, column: 37, scope: !97)
!105 = !DILocation(line: 140, column: 35, scope: !97)
!106 = !DILocation(line: 67, column: 3, scope: !30, inlinedAt: !107)
!107 = distinct !DILocation(line: 141, column: 11, scope: !97)
!108 = !DILocation(line: 80, column: 3, scope: !33, inlinedAt: !109)
!109 = distinct !DILocation(line: 141, column: 24, scope: !97)
!110 = !DILocation(line: 141, column: 22, scope: !97)
!111 = !DILocation(line: 54, column: 3, scope: !37, inlinedAt: !112)
!112 = distinct !DILocation(line: 141, column: 37, scope: !97)
!113 = !DILocation(line: 141, column: 35, scope: !97)
!114 = !DILocation(line: 143, column: 20, scope: !97)
!115 = !DILocation(line: 143, column: 10, scope: !97)
!116 = !DILocation(line: 143, column: 26, scope: !97)
!117 = !DILocation(line: 145, column: 14, scope: !97)
!118 = !DILocation(line: 145, column: 19, scope: !97)
!119 = !DILocation(line: 145, column: 9, scope: !97)
!120 = !DILocation(line: 145, column: 49, scope: !97)
!121 = !DILocation(line: 145, column: 44, scope: !97)
!122 = !DILocation(line: 145, column: 34, scope: !97)
!123 = !DILocation(line: 145, column: 57, scope: !97)
!124 = !DILocation(line: 145, column: 55, scope: !97)
!125 = !DILocation(line: 146, column: 45, scope: !97)
!126 = !DILocation(line: 146, column: 50, scope: !97)
!127 = !DILocation(line: 146, column: 34, scope: !97)
!128 = !DILocation(line: 145, column: 72, scope: !97)
!129 = !DILocation(line: 146, column: 57, scope: !97)
!130 = !DILocation(line: 146, column: 55, scope: !97)
!131 = !DILocation(line: 145, column: 31, scope: !97)
!132 = !DILocation(line: 145, column: 24, scope: !97)
!133 = !DILocation(line: 144, column: 20, scope: !97)
!134 = !DILocation(line: 147, column: 3, scope: !97)
!135 = !DILocation(line: 148, column: 1, scope: !97)
