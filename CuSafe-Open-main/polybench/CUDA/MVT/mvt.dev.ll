; ModuleID = 'mvt.cu'
source_filename = "mvt.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mvt_kernel1iPfS_S_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !13 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !16
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !20
  %7 = mul i32 %5, %6, !dbg !23
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !24
  %9 = add i32 %7, %8, !dbg !27
  %10 = icmp slt i32 %9, %0, !dbg !28
  %11 = icmp sgt i32 %0, 0
  %12 = and i1 %10, %11, !dbg !28
  br i1 %12, label %13, label %62, !dbg !28

13:                                               ; preds = %4
  %14 = mul nsw i32 %9, 40960
  %15 = sext i32 %9 to i64
  %16 = getelementptr inbounds float, ptr %2, i64 %15
  %17 = load float, ptr %16, align 4, !tbaa !29
  %18 = and i32 %0, 1, !dbg !33
  %19 = icmp eq i32 %0, 1, !dbg !33
  br i1 %19, label %48, label %20, !dbg !33

20:                                               ; preds = %13
  %21 = and i32 %0, 2147483646, !dbg !33
  br label %22, !dbg !33

22:                                               ; preds = %22, %20
  %23 = phi float [ %17, %20 ], [ %44, %22 ], !dbg !34
  %24 = phi i32 [ 0, %20 ], [ %45, %22 ]
  %25 = phi i32 [ 0, %20 ], [ %46, %22 ]
  %26 = add nsw i32 %24, %14, !dbg !34
  %27 = sext i32 %26 to i64, !dbg !35
  %28 = getelementptr inbounds float, ptr %1, i64 %27, !dbg !35
  %29 = load float, ptr %28, align 4, !dbg !35, !tbaa !29
  %30 = zext nneg i32 %24 to i64, !dbg !36
  %31 = getelementptr inbounds nuw float, ptr %3, i64 %30, !dbg !36
  %32 = load float, ptr %31, align 4, !dbg !36, !tbaa !29
  %33 = fmul contract float %29, %32, !dbg !37
  %34 = fadd contract float %23, %33, !dbg !38
  store float %34, ptr %16, align 4, !dbg !38, !tbaa !29
  %35 = or disjoint i32 %24, 1, !dbg !39
  %36 = add nsw i32 %35, %14, !dbg !34
  %37 = sext i32 %36 to i64, !dbg !35
  %38 = getelementptr inbounds float, ptr %1, i64 %37, !dbg !35
  %39 = load float, ptr %38, align 4, !dbg !35, !tbaa !29
  %40 = zext nneg i32 %35 to i64, !dbg !36
  %41 = getelementptr inbounds nuw float, ptr %3, i64 %40, !dbg !36
  %42 = load float, ptr %41, align 4, !dbg !36, !tbaa !29
  %43 = fmul contract float %39, %42, !dbg !37
  %44 = fadd contract float %34, %43, !dbg !38
  store float %44, ptr %16, align 4, !dbg !38, !tbaa !29
  %45 = add nuw nsw i32 %24, 2, !dbg !39
  %46 = add i32 %25, 2, !dbg !33
  %47 = icmp eq i32 %46, %21, !dbg !33
  br i1 %47, label %48, label %22, !dbg !33, !llvm.loop !40

48:                                               ; preds = %22, %13
  %49 = phi float [ %17, %13 ], [ %44, %22 ]
  %50 = phi i32 [ 0, %13 ], [ %45, %22 ]
  %51 = icmp eq i32 %18, 0, !dbg !33
  br i1 %51, label %62, label %52, !dbg !33

52:                                               ; preds = %48
  %53 = add nsw i32 %50, %14, !dbg !34
  %54 = sext i32 %53 to i64, !dbg !35
  %55 = getelementptr inbounds float, ptr %1, i64 %54, !dbg !35
  %56 = load float, ptr %55, align 4, !dbg !35, !tbaa !29
  %57 = zext nneg i32 %50 to i64, !dbg !36
  %58 = getelementptr inbounds nuw float, ptr %3, i64 %57, !dbg !36
  %59 = load float, ptr %58, align 4, !dbg !36, !tbaa !29
  %60 = fmul contract float %56, %59, !dbg !37
  %61 = fadd contract float %49, %60, !dbg !38
  store float %61, ptr %16, align 4, !dbg !38, !tbaa !29
  br label %62, !dbg !43

62:                                               ; preds = %52, %48, %4
  ret void, !dbg !43
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mvt_kernel2iPfS_S_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef readonly captures(none) %3) local_unnamed_addr #0 !dbg !44 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !45
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !47
  %7 = mul i32 %5, %6, !dbg !49
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !50
  %9 = add i32 %7, %8, !dbg !52
  %10 = icmp slt i32 %9, %0, !dbg !53
  %11 = icmp sgt i32 %0, 0
  %12 = and i1 %10, %11, !dbg !53
  br i1 %12, label %13, label %64, !dbg !53

13:                                               ; preds = %4
  %14 = sext i32 %9 to i64
  %15 = getelementptr inbounds float, ptr %2, i64 %14
  %16 = load float, ptr %15, align 4, !tbaa !29
  %17 = and i32 %0, 1, !dbg !54
  %18 = icmp eq i32 %0, 1, !dbg !54
  br i1 %18, label %49, label %19, !dbg !54

19:                                               ; preds = %13
  %20 = and i32 %0, 2147483646, !dbg !54
  br label %21, !dbg !54

21:                                               ; preds = %21, %19
  %22 = phi float [ %16, %19 ], [ %45, %21 ], !dbg !55
  %23 = phi i32 [ 0, %19 ], [ %46, %21 ]
  %24 = phi i32 [ 0, %19 ], [ %47, %21 ]
  %25 = mul nuw nsw i32 %23, 40960, !dbg !55
  %26 = add nsw i32 %25, %9, !dbg !56
  %27 = sext i32 %26 to i64, !dbg !57
  %28 = getelementptr inbounds float, ptr %1, i64 %27, !dbg !57
  %29 = load float, ptr %28, align 4, !dbg !57, !tbaa !29
  %30 = zext nneg i32 %23 to i64, !dbg !58
  %31 = getelementptr inbounds nuw float, ptr %3, i64 %30, !dbg !58
  %32 = load float, ptr %31, align 4, !dbg !58, !tbaa !29
  %33 = fmul contract float %29, %32, !dbg !59
  %34 = fadd contract float %22, %33, !dbg !60
  store float %34, ptr %15, align 4, !dbg !60, !tbaa !29
  %35 = or disjoint i32 %23, 1, !dbg !61
  %36 = mul nuw nsw i32 %35, 40960, !dbg !55
  %37 = add nsw i32 %36, %9, !dbg !56
  %38 = sext i32 %37 to i64, !dbg !57
  %39 = getelementptr inbounds float, ptr %1, i64 %38, !dbg !57
  %40 = load float, ptr %39, align 4, !dbg !57, !tbaa !29
  %41 = zext nneg i32 %35 to i64, !dbg !58
  %42 = getelementptr inbounds nuw float, ptr %3, i64 %41, !dbg !58
  %43 = load float, ptr %42, align 4, !dbg !58, !tbaa !29
  %44 = fmul contract float %40, %43, !dbg !59
  %45 = fadd contract float %34, %44, !dbg !60
  store float %45, ptr %15, align 4, !dbg !60, !tbaa !29
  %46 = add nuw nsw i32 %23, 2, !dbg !61
  %47 = add i32 %24, 2, !dbg !54
  %48 = icmp eq i32 %47, %20, !dbg !54
  br i1 %48, label %49, label %21, !dbg !54, !llvm.loop !62

49:                                               ; preds = %21, %13
  %50 = phi float [ %16, %13 ], [ %45, %21 ]
  %51 = phi i32 [ 0, %13 ], [ %46, %21 ]
  %52 = icmp eq i32 %17, 0, !dbg !54
  br i1 %52, label %64, label %53, !dbg !54

53:                                               ; preds = %49
  %54 = mul nuw nsw i32 %51, 40960, !dbg !55
  %55 = add nsw i32 %54, %9, !dbg !56
  %56 = sext i32 %55 to i64, !dbg !57
  %57 = getelementptr inbounds float, ptr %1, i64 %56, !dbg !57
  %58 = load float, ptr %57, align 4, !dbg !57, !tbaa !29
  %59 = zext nneg i32 %51 to i64, !dbg !58
  %60 = getelementptr inbounds nuw float, ptr %3, i64 %59, !dbg !58
  %61 = load float, ptr %60, align 4, !dbg !58, !tbaa !29
  %62 = fmul contract float %58, %61, !dbg !59
  %63 = fadd contract float %50, %62, !dbg !60
  store float %63, ptr %15, align 4, !dbg !60, !tbaa !29
  br label %64, !dbg !64

64:                                               ; preds = %53, %49, %4
  ret void, !dbg !64
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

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
!7 = !DIFile(filename: "mvt.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/MVT")
!8 = !{ptr @_Z11mvt_kernel1iPfS_S_}
!9 = !{ptr @_Z11mvt_kernel2iPfS_S_}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "mvt_kernel1", scope: !7, file: !7, line: 101, type: !14, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 103, column: 11, scope: !13)
!20 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 79, type: !14, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 103, column: 24, scope: !13)
!23 = !DILocation(line: 103, column: 22, scope: !13)
!24 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 103, column: 37, scope: !13)
!27 = !DILocation(line: 103, column: 35, scope: !13)
!28 = !DILocation(line: 105, column: 9, scope: !13)
!29 = !{!30, !30, i64 0}
!30 = !{!"float", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !DILocation(line: 107, column: 5, scope: !13)
!34 = !DILocation(line: 108, column: 24, scope: !13)
!35 = !DILocation(line: 108, column: 16, scope: !13)
!36 = !DILocation(line: 108, column: 31, scope: !13)
!37 = !DILocation(line: 108, column: 29, scope: !13)
!38 = !DILocation(line: 108, column: 13, scope: !13)
!39 = !DILocation(line: 107, column: 29, scope: !13)
!40 = distinct !{!40, !33, !41, !42}
!41 = !DILocation(line: 109, column: 5, scope: !13)
!42 = !{!"llvm.loop.mustprogress"}
!43 = !DILocation(line: 111, column: 1, scope: !13)
!44 = distinct !DISubprogram(name: "mvt_kernel2", scope: !7, file: !7, line: 113, type: !14, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!45 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !46)
!46 = distinct !DILocation(line: 115, column: 11, scope: !44)
!47 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !48)
!48 = distinct !DILocation(line: 115, column: 24, scope: !44)
!49 = !DILocation(line: 115, column: 22, scope: !44)
!50 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !51)
!51 = distinct !DILocation(line: 115, column: 37, scope: !44)
!52 = !DILocation(line: 115, column: 35, scope: !44)
!53 = !DILocation(line: 117, column: 9, scope: !44)
!54 = !DILocation(line: 119, column: 5, scope: !44)
!55 = !DILocation(line: 120, column: 20, scope: !44)
!56 = !DILocation(line: 120, column: 24, scope: !44)
!57 = !DILocation(line: 120, column: 16, scope: !44)
!58 = !DILocation(line: 120, column: 31, scope: !44)
!59 = !DILocation(line: 120, column: 29, scope: !44)
!60 = !DILocation(line: 120, column: 13, scope: !44)
!61 = !DILocation(line: 119, column: 29, scope: !44)
!62 = distinct !{!62, !54, !63, !42}
!63 = !DILocation(line: 121, column: 5, scope: !44)
!64 = !DILocation(line: 123, column: 1, scope: !44)
