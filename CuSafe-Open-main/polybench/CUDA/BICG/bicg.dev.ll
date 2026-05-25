; ModuleID = 'bicg.cu'
source_filename = "bicg.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z12bicg_kernel1iiPfS_S_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4) local_unnamed_addr #0 !dbg !13 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !16
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !20
  %8 = mul i32 %6, %7, !dbg !23
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !24
  %10 = add i32 %8, %9, !dbg !27
  %11 = icmp slt i32 %10, %1, !dbg !28
  br i1 %11, label %12, label %64, !dbg !28

12:                                               ; preds = %5
  %13 = sext i32 %10 to i64, !dbg !29
  %14 = getelementptr inbounds float, ptr %4, i64 %13, !dbg !29
  store float 0.000000e+00, ptr %14, align 4, !dbg !30, !tbaa !31
  %15 = icmp sgt i32 %0, 0, !dbg !35
  br i1 %15, label %16, label %64, !dbg !36

16:                                               ; preds = %12
  %17 = and i32 %0, 1, !dbg !36
  %18 = icmp eq i32 %0, 1, !dbg !36
  br i1 %18, label %49, label %19, !dbg !36

19:                                               ; preds = %16
  %20 = and i32 %0, 2147483646, !dbg !36
  br label %21, !dbg !36

21:                                               ; preds = %21, %19
  %22 = phi float [ 0.000000e+00, %19 ], [ %45, %21 ], !dbg !37
  %23 = phi i32 [ 0, %19 ], [ %46, %21 ]
  %24 = phi i32 [ 0, %19 ], [ %47, %21 ]
  %25 = zext nneg i32 %23 to i64, !dbg !37
  %26 = getelementptr inbounds nuw float, ptr %3, i64 %25, !dbg !37
  %27 = load float, ptr %26, align 4, !dbg !37, !tbaa !31
  %28 = mul nuw nsw i32 %23, 40960, !dbg !38
  %29 = add nsw i32 %28, %10, !dbg !39
  %30 = sext i32 %29 to i64, !dbg !40
  %31 = getelementptr inbounds float, ptr %2, i64 %30, !dbg !40
  %32 = load float, ptr %31, align 4, !dbg !40, !tbaa !31
  %33 = fmul contract float %27, %32, !dbg !41
  %34 = fadd contract float %22, %33, !dbg !42
  store float %34, ptr %14, align 4, !dbg !42, !tbaa !31
  %35 = or disjoint i32 %23, 1, !dbg !43
  %36 = zext nneg i32 %35 to i64, !dbg !37
  %37 = getelementptr inbounds nuw float, ptr %3, i64 %36, !dbg !37
  %38 = load float, ptr %37, align 4, !dbg !37, !tbaa !31
  %39 = mul nuw nsw i32 %35, 40960, !dbg !38
  %40 = add nsw i32 %39, %10, !dbg !39
  %41 = sext i32 %40 to i64, !dbg !40
  %42 = getelementptr inbounds float, ptr %2, i64 %41, !dbg !40
  %43 = load float, ptr %42, align 4, !dbg !40, !tbaa !31
  %44 = fmul contract float %38, %43, !dbg !41
  %45 = fadd contract float %34, %44, !dbg !42
  store float %45, ptr %14, align 4, !dbg !42, !tbaa !31
  %46 = add nuw nsw i32 %23, 2, !dbg !43
  %47 = add i32 %24, 2, !dbg !36
  %48 = icmp eq i32 %47, %20, !dbg !36
  br i1 %48, label %49, label %21, !dbg !36, !llvm.loop !44

49:                                               ; preds = %21, %16
  %50 = phi float [ 0.000000e+00, %16 ], [ %45, %21 ]
  %51 = phi i32 [ 0, %16 ], [ %46, %21 ]
  %52 = icmp eq i32 %17, 0, !dbg !36
  br i1 %52, label %64, label %53, !dbg !36

53:                                               ; preds = %49
  %54 = zext nneg i32 %51 to i64, !dbg !37
  %55 = getelementptr inbounds nuw float, ptr %3, i64 %54, !dbg !37
  %56 = load float, ptr %55, align 4, !dbg !37, !tbaa !31
  %57 = mul nuw nsw i32 %51, 40960, !dbg !38
  %58 = add nsw i32 %57, %10, !dbg !39
  %59 = sext i32 %58 to i64, !dbg !40
  %60 = getelementptr inbounds float, ptr %2, i64 %59, !dbg !40
  %61 = load float, ptr %60, align 4, !dbg !40, !tbaa !31
  %62 = fmul contract float %56, %61, !dbg !41
  %63 = fadd contract float %50, %62, !dbg !42
  store float %63, ptr %14, align 4, !dbg !42, !tbaa !31
  br label %64, !dbg !47

64:                                               ; preds = %53, %49, %12, %5
  ret void, !dbg !47
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z12bicg_kernel2iiPfS_S_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4) local_unnamed_addr #0 !dbg !48 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !49
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !51
  %8 = mul i32 %6, %7, !dbg !53
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !54
  %10 = add i32 %8, %9, !dbg !56
  %11 = icmp slt i32 %10, %0, !dbg !57
  br i1 %11, label %12, label %62, !dbg !57

12:                                               ; preds = %5
  %13 = sext i32 %10 to i64, !dbg !58
  %14 = getelementptr inbounds float, ptr %4, i64 %13, !dbg !58
  store float 0.000000e+00, ptr %14, align 4, !dbg !59, !tbaa !31
  %15 = icmp sgt i32 %1, 0, !dbg !60
  br i1 %15, label %16, label %62, !dbg !61

16:                                               ; preds = %12
  %17 = mul nsw i32 %10, 40960
  %18 = and i32 %1, 1, !dbg !61
  %19 = icmp eq i32 %1, 1, !dbg !61
  br i1 %19, label %48, label %20, !dbg !61

20:                                               ; preds = %16
  %21 = and i32 %1, 2147483646, !dbg !61
  br label %22, !dbg !61

22:                                               ; preds = %22, %20
  %23 = phi float [ 0.000000e+00, %20 ], [ %44, %22 ], !dbg !62
  %24 = phi i32 [ 0, %20 ], [ %45, %22 ]
  %25 = phi i32 [ 0, %20 ], [ %46, %22 ]
  %26 = add nsw i32 %24, %17, !dbg !62
  %27 = sext i32 %26 to i64, !dbg !63
  %28 = getelementptr inbounds float, ptr %2, i64 %27, !dbg !63
  %29 = load float, ptr %28, align 4, !dbg !63, !tbaa !31
  %30 = zext nneg i32 %24 to i64, !dbg !64
  %31 = getelementptr inbounds nuw float, ptr %3, i64 %30, !dbg !64
  %32 = load float, ptr %31, align 4, !dbg !64, !tbaa !31
  %33 = fmul contract float %29, %32, !dbg !65
  %34 = fadd contract float %23, %33, !dbg !66
  store float %34, ptr %14, align 4, !dbg !66, !tbaa !31
  %35 = or disjoint i32 %24, 1, !dbg !67
  %36 = add nsw i32 %35, %17, !dbg !62
  %37 = sext i32 %36 to i64, !dbg !63
  %38 = getelementptr inbounds float, ptr %2, i64 %37, !dbg !63
  %39 = load float, ptr %38, align 4, !dbg !63, !tbaa !31
  %40 = zext nneg i32 %35 to i64, !dbg !64
  %41 = getelementptr inbounds nuw float, ptr %3, i64 %40, !dbg !64
  %42 = load float, ptr %41, align 4, !dbg !64, !tbaa !31
  %43 = fmul contract float %39, %42, !dbg !65
  %44 = fadd contract float %34, %43, !dbg !66
  store float %44, ptr %14, align 4, !dbg !66, !tbaa !31
  %45 = add nuw nsw i32 %24, 2, !dbg !67
  %46 = add i32 %25, 2, !dbg !61
  %47 = icmp eq i32 %46, %21, !dbg !61
  br i1 %47, label %48, label %22, !dbg !61, !llvm.loop !68

48:                                               ; preds = %22, %16
  %49 = phi float [ 0.000000e+00, %16 ], [ %44, %22 ]
  %50 = phi i32 [ 0, %16 ], [ %45, %22 ]
  %51 = icmp eq i32 %18, 0, !dbg !61
  br i1 %51, label %62, label %52, !dbg !61

52:                                               ; preds = %48
  %53 = add nsw i32 %50, %17, !dbg !62
  %54 = sext i32 %53 to i64, !dbg !63
  %55 = getelementptr inbounds float, ptr %2, i64 %54, !dbg !63
  %56 = load float, ptr %55, align 4, !dbg !63, !tbaa !31
  %57 = zext nneg i32 %50 to i64, !dbg !64
  %58 = getelementptr inbounds nuw float, ptr %3, i64 %57, !dbg !64
  %59 = load float, ptr %58, align 4, !dbg !64, !tbaa !31
  %60 = fmul contract float %56, %59, !dbg !65
  %61 = fadd contract float %49, %60, !dbg !66
  store float %61, ptr %14, align 4, !dbg !66, !tbaa !31
  br label %62, !dbg !70

62:                                               ; preds = %52, %48, %12, %5
  ret void, !dbg !70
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
!7 = !DIFile(filename: "bicg.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/BICG")
!8 = !{ptr @_Z12bicg_kernel1iiPfS_S_}
!9 = !{ptr @_Z12bicg_kernel2iiPfS_S_}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "bicg_kernel1", scope: !7, file: !7, line: 88, type: !14, scopeLine: 89, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 90, column: 11, scope: !13)
!20 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 79, type: !14, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 90, column: 24, scope: !13)
!23 = !DILocation(line: 90, column: 22, scope: !13)
!24 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 90, column: 37, scope: !13)
!27 = !DILocation(line: 90, column: 35, scope: !13)
!28 = !DILocation(line: 92, column: 9, scope: !13)
!29 = !DILocation(line: 93, column: 5, scope: !13)
!30 = !DILocation(line: 93, column: 10, scope: !13)
!31 = !{!32, !32, i64 0}
!32 = !{!"float", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !DILocation(line: 96, column: 19, scope: !13)
!36 = !DILocation(line: 96, column: 5, scope: !13)
!37 = !DILocation(line: 97, column: 15, scope: !13)
!38 = !DILocation(line: 97, column: 26, scope: !13)
!39 = !DILocation(line: 97, column: 31, scope: !13)
!40 = !DILocation(line: 97, column: 22, scope: !13)
!41 = !DILocation(line: 97, column: 20, scope: !13)
!42 = !DILocation(line: 97, column: 12, scope: !13)
!43 = !DILocation(line: 96, column: 30, scope: !13)
!44 = distinct !{!44, !36, !45, !46}
!45 = !DILocation(line: 98, column: 5, scope: !13)
!46 = !{!"llvm.loop.mustprogress"}
!47 = !DILocation(line: 100, column: 1, scope: !13)
!48 = distinct !DISubprogram(name: "bicg_kernel2", scope: !7, file: !7, line: 103, type: !14, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !50)
!50 = distinct !DILocation(line: 105, column: 11, scope: !48)
!51 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !52)
!52 = distinct !DILocation(line: 105, column: 24, scope: !48)
!53 = !DILocation(line: 105, column: 22, scope: !48)
!54 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !55)
!55 = distinct !DILocation(line: 105, column: 37, scope: !48)
!56 = !DILocation(line: 105, column: 35, scope: !48)
!57 = !DILocation(line: 107, column: 9, scope: !48)
!58 = !DILocation(line: 108, column: 5, scope: !48)
!59 = !DILocation(line: 108, column: 10, scope: !48)
!60 = !DILocation(line: 111, column: 19, scope: !48)
!61 = !DILocation(line: 111, column: 5, scope: !48)
!62 = !DILocation(line: 112, column: 24, scope: !48)
!63 = !DILocation(line: 112, column: 15, scope: !48)
!64 = !DILocation(line: 112, column: 31, scope: !48)
!65 = !DILocation(line: 112, column: 29, scope: !48)
!66 = !DILocation(line: 112, column: 12, scope: !48)
!67 = !DILocation(line: 111, column: 30, scope: !48)
!68 = distinct !{!68, !61, !69, !46}
!69 = !DILocation(line: 113, column: 5, scope: !48)
!70 = !DILocation(line: 115, column: 1, scope: !48)
