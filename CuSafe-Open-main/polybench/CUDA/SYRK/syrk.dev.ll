; ModuleID = 'syrk.cu'
source_filename = "syrk.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11syrk_kerneliiffPfS_(i32 noundef %0, i32 noundef %1, float noundef %2, float noundef %3, ptr noundef readonly captures(none) %4, ptr noundef captures(none) %5) local_unnamed_addr #0 !dbg !12 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %9 = mul i32 %7, %8, !dbg !22
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %11 = add i32 %9, %10, !dbg !26
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !27
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !30
  %14 = mul nuw nsw i32 %12, %13, !dbg !33
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !34
  %16 = add nuw nsw i32 %14, %15, !dbg !37
  %17 = icmp slt i32 %16, %0, !dbg !38
  %18 = icmp slt i32 %11, %0
  %19 = and i1 %17, %18, !dbg !39
  br i1 %19, label %20, label %80, !dbg !39

20:                                               ; preds = %6
  %21 = mul nuw nsw i32 %16, 10240, !dbg !40
  %22 = add nsw i32 %21, %11, !dbg !41
  %23 = sext i32 %22 to i64, !dbg !42
  %24 = getelementptr inbounds float, ptr %5, i64 %23, !dbg !42
  %25 = load float, ptr %24, align 4, !dbg !43, !tbaa !44
  %26 = fmul contract float %3, %25, !dbg !43
  store float %26, ptr %24, align 4, !dbg !43, !tbaa !44
  %27 = icmp sgt i32 %1, 0, !dbg !48
  br i1 %27, label %28, label %80, !dbg !49

28:                                               ; preds = %20
  %29 = mul nsw i32 %11, 10240
  %30 = and i32 %1, 1, !dbg !49
  %31 = icmp eq i32 %1, 1, !dbg !49
  br i1 %31, label %64, label %32, !dbg !49

32:                                               ; preds = %28
  %33 = and i32 %1, 2147483646, !dbg !49
  br label %34, !dbg !49

34:                                               ; preds = %34, %32
  %35 = phi float [ %26, %32 ], [ %60, %34 ], !dbg !50
  %36 = phi i32 [ 0, %32 ], [ %61, %34 ]
  %37 = phi i32 [ 0, %32 ], [ %62, %34 ]
  %38 = add nuw nsw i32 %36, %21, !dbg !50
  %39 = zext nneg i32 %38 to i64, !dbg !51
  %40 = getelementptr inbounds nuw float, ptr %4, i64 %39, !dbg !51
  %41 = load float, ptr %40, align 4, !dbg !51, !tbaa !44
  %42 = fmul contract float %2, %41, !dbg !52
  %43 = add nsw i32 %36, %29, !dbg !53
  %44 = sext i32 %43 to i64, !dbg !54
  %45 = getelementptr inbounds float, ptr %4, i64 %44, !dbg !54
  %46 = load float, ptr %45, align 4, !dbg !54, !tbaa !44
  %47 = fmul contract float %42, %46, !dbg !55
  %48 = fadd contract float %35, %47, !dbg !56
  store float %48, ptr %24, align 4, !dbg !56, !tbaa !44
  %49 = or disjoint i32 %36, 1, !dbg !57
  %50 = add nuw nsw i32 %49, %21, !dbg !50
  %51 = zext nneg i32 %50 to i64, !dbg !51
  %52 = getelementptr inbounds nuw float, ptr %4, i64 %51, !dbg !51
  %53 = load float, ptr %52, align 4, !dbg !51, !tbaa !44
  %54 = fmul contract float %2, %53, !dbg !52
  %55 = add nsw i32 %49, %29, !dbg !53
  %56 = sext i32 %55 to i64, !dbg !54
  %57 = getelementptr inbounds float, ptr %4, i64 %56, !dbg !54
  %58 = load float, ptr %57, align 4, !dbg !54, !tbaa !44
  %59 = fmul contract float %54, %58, !dbg !55
  %60 = fadd contract float %48, %59, !dbg !56
  store float %60, ptr %24, align 4, !dbg !56, !tbaa !44
  %61 = add nuw nsw i32 %36, 2, !dbg !57
  %62 = add i32 %37, 2, !dbg !49
  %63 = icmp eq i32 %62, %33, !dbg !49
  br i1 %63, label %64, label %34, !dbg !49, !llvm.loop !58

64:                                               ; preds = %34, %28
  %65 = phi float [ %26, %28 ], [ %60, %34 ]
  %66 = phi i32 [ 0, %28 ], [ %61, %34 ]
  %67 = icmp eq i32 %30, 0, !dbg !49
  br i1 %67, label %80, label %68, !dbg !49

68:                                               ; preds = %64
  %69 = add nuw nsw i32 %66, %21, !dbg !50
  %70 = zext nneg i32 %69 to i64, !dbg !51
  %71 = getelementptr inbounds nuw float, ptr %4, i64 %70, !dbg !51
  %72 = load float, ptr %71, align 4, !dbg !51, !tbaa !44
  %73 = fmul contract float %2, %72, !dbg !52
  %74 = add nsw i32 %66, %29, !dbg !53
  %75 = sext i32 %74 to i64, !dbg !54
  %76 = getelementptr inbounds float, ptr %4, i64 %75, !dbg !54
  %77 = load float, ptr %76, align 4, !dbg !54, !tbaa !44
  %78 = fmul contract float %73, %77, !dbg !55
  %79 = fadd contract float %65, %78, !dbg !56
  store float %79, ptr %24, align 4, !dbg !56, !tbaa !44
  br label %80, !dbg !61

80:                                               ; preds = %68, %64, %20, %6
  ret void, !dbg !61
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
!7 = !DIFile(filename: "syrk.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/SYRK")
!8 = !{ptr @_Z11syrk_kerneliiffPfS_}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "syrk_kernel", scope: !7, file: !7, line: 103, type: !13, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 106, column: 11, scope: !12)
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 106, column: 24, scope: !12)
!22 = !DILocation(line: 106, column: 22, scope: !12)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 106, column: 37, scope: !12)
!26 = !DILocation(line: 106, column: 35, scope: !12)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 67, type: !13, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 107, column: 11, scope: !12)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 80, type: !13, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 107, column: 24, scope: !12)
!33 = !DILocation(line: 107, column: 22, scope: !12)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 107, column: 37, scope: !12)
!37 = !DILocation(line: 107, column: 35, scope: !12)
!38 = !DILocation(line: 109, column: 10, scope: !12)
!39 = !DILocation(line: 109, column: 20, scope: !12)
!40 = !DILocation(line: 110, column: 9, scope: !12)
!41 = !DILocation(line: 110, column: 14, scope: !12)
!42 = !DILocation(line: 110, column: 5, scope: !12)
!43 = !DILocation(line: 110, column: 19, scope: !12)
!44 = !{!45, !45, i64 0}
!45 = !{!"float", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C++ TBAA"}
!48 = !DILocation(line: 112, column: 19, scope: !12)
!49 = !DILocation(line: 112, column: 5, scope: !12)
!50 = !DILocation(line: 113, column: 41, scope: !12)
!51 = !DILocation(line: 113, column: 32, scope: !12)
!52 = !DILocation(line: 113, column: 30, scope: !12)
!53 = !DILocation(line: 113, column: 57, scope: !12)
!54 = !DILocation(line: 113, column: 48, scope: !12)
!55 = !DILocation(line: 113, column: 46, scope: !12)
!56 = !DILocation(line: 113, column: 21, scope: !12)
!57 = !DILocation(line: 112, column: 30, scope: !12)
!58 = distinct !{!58, !49, !59, !60}
!59 = !DILocation(line: 114, column: 5, scope: !12)
!60 = !{!"llvm.loop.mustprogress"}
!61 = !DILocation(line: 116, column: 1, scope: !12)
