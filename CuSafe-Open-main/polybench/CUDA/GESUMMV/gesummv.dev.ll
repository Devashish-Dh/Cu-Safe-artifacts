; ModuleID = 'gesummv.cu'
source_filename = "gesummv.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z14gesummv_kerneliffPfS_S_S_S_(i32 noundef %0, float noundef %1, float noundef %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef captures(none) %7) local_unnamed_addr #0 !dbg !12 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %11 = mul i32 %9, %10, !dbg !22
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %13 = add i32 %11, %12, !dbg !26
  %14 = icmp slt i32 %13, %0, !dbg !27
  br i1 %14, label %15, label %55, !dbg !27

15:                                               ; preds = %8
  %16 = icmp sgt i32 %0, 0, !dbg !28
  br i1 %16, label %21, label %17, !dbg !29

17:                                               ; preds = %15
  %18 = sext i32 %13 to i64
  %19 = getelementptr inbounds float, ptr %7, i64 %18
  %20 = load float, ptr %19, align 4, !dbg !30, !tbaa !31
  br label %46, !dbg !29

21:                                               ; preds = %15
  %22 = mul nsw i32 %13, 40960
  %23 = sext i32 %13 to i64
  %24 = getelementptr inbounds float, ptr %5, i64 %23
  %25 = getelementptr inbounds float, ptr %7, i64 %23
  br label %26, !dbg !29

26:                                               ; preds = %21, %26
  %27 = phi i32 [ 0, %21 ], [ %44, %26 ]
  %28 = add nsw i32 %27, %22, !dbg !35
  %29 = sext i32 %28 to i64, !dbg !36
  %30 = getelementptr inbounds float, ptr %3, i64 %29, !dbg !36
  %31 = load float, ptr %30, align 4, !dbg !36, !tbaa !31
  %32 = zext nneg i32 %27 to i64, !dbg !37
  %33 = getelementptr inbounds nuw float, ptr %6, i64 %32, !dbg !37
  %34 = load float, ptr %33, align 4, !dbg !37, !tbaa !31
  %35 = fmul contract float %31, %34, !dbg !38
  %36 = load float, ptr %24, align 4, !dbg !39, !tbaa !31
  %37 = fadd contract float %36, %35, !dbg !39
  store float %37, ptr %24, align 4, !dbg !39, !tbaa !31
  %38 = getelementptr inbounds float, ptr %4, i64 %29, !dbg !40
  %39 = load float, ptr %38, align 4, !dbg !40, !tbaa !31
  %40 = load float, ptr %33, align 4, !dbg !41, !tbaa !31
  %41 = fmul contract float %39, %40, !dbg !42
  %42 = load float, ptr %25, align 4, !dbg !43, !tbaa !31
  %43 = fadd contract float %42, %41, !dbg !43
  store float %43, ptr %25, align 4, !dbg !43, !tbaa !31
  %44 = add nuw nsw i32 %27, 1, !dbg !44
  %45 = icmp eq i32 %44, %0, !dbg !28
  br i1 %45, label %46, label %26, !dbg !29, !llvm.loop !45

46:                                               ; preds = %26, %17
  %47 = phi i64 [ %18, %17 ], [ %23, %26 ], !dbg !48
  %48 = phi float [ %20, %17 ], [ %43, %26 ], !dbg !30
  %49 = getelementptr inbounds float, ptr %5, i64 %47, !dbg !48
  %50 = load float, ptr %49, align 4, !dbg !48, !tbaa !31
  %51 = fmul contract float %1, %50, !dbg !49
  %52 = getelementptr inbounds float, ptr %7, i64 %47, !dbg !30
  %53 = fmul contract float %2, %48, !dbg !50
  %54 = fadd contract float %51, %53, !dbg !51
  store float %54, ptr %52, align 4, !dbg !52, !tbaa !31
  br label %55, !dbg !53

55:                                               ; preds = %46, %8
  ret void, !dbg !54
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
!nvvm.annotations = !{!8}
!llvm.ident = !{!9, !10}
!nvvmir.version = !{!11}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "gesummv.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/GESUMMV")
!8 = !{ptr @_Z14gesummv_kerneliffPfS_S_S_S_}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "gesummv_kernel", scope: !7, file: !7, line: 100, type: !13, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 103, column: 11, scope: !12)
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 103, column: 24, scope: !12)
!22 = !DILocation(line: 103, column: 22, scope: !12)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 103, column: 37, scope: !12)
!26 = !DILocation(line: 103, column: 35, scope: !12)
!27 = !DILocation(line: 105, column: 9, scope: !12)
!28 = !DILocation(line: 107, column: 19, scope: !12)
!29 = !DILocation(line: 107, column: 5, scope: !12)
!30 = !DILocation(line: 111, column: 36, scope: !12)
!31 = !{!32, !32, i64 0}
!32 = !{!"float", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !DILocation(line: 108, column: 25, scope: !12)
!36 = !DILocation(line: 108, column: 17, scope: !12)
!37 = !DILocation(line: 108, column: 32, scope: !12)
!38 = !DILocation(line: 108, column: 30, scope: !12)
!39 = !DILocation(line: 108, column: 14, scope: !12)
!40 = !DILocation(line: 109, column: 15, scope: !12)
!41 = !DILocation(line: 109, column: 30, scope: !12)
!42 = !DILocation(line: 109, column: 28, scope: !12)
!43 = !DILocation(line: 109, column: 12, scope: !12)
!44 = !DILocation(line: 107, column: 29, scope: !12)
!45 = distinct !{!45, !29, !46, !47}
!46 = !DILocation(line: 110, column: 5, scope: !12)
!47 = !{!"llvm.loop.mustprogress"}
!48 = !DILocation(line: 111, column: 20, scope: !12)
!49 = !DILocation(line: 111, column: 18, scope: !12)
!50 = !DILocation(line: 111, column: 34, scope: !12)
!51 = !DILocation(line: 111, column: 27, scope: !12)
!52 = !DILocation(line: 111, column: 10, scope: !12)
!53 = !DILocation(line: 112, column: 3, scope: !12)
!54 = !DILocation(line: 113, column: 1, scope: !12)
