; ModuleID = 'gemm.cu'
source_filename = "gemm.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11gemm_kerneliiiffPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, float noundef %3, float noundef %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef captures(none) %7) local_unnamed_addr #0 !dbg !12 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %11 = mul i32 %9, %10, !dbg !22
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %13 = add i32 %11, %12, !dbg !26
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !27
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !30
  %16 = mul nuw nsw i32 %14, %15, !dbg !33
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !34
  %18 = add nuw nsw i32 %16, %17, !dbg !37
  %19 = icmp slt i32 %18, %0, !dbg !38
  %20 = icmp slt i32 %13, %1
  %21 = and i1 %19, %20, !dbg !39
  br i1 %21, label %22, label %84, !dbg !39

22:                                               ; preds = %8
  %23 = mul nuw nsw i32 %18, 40960, !dbg !40
  %24 = add nsw i32 %23, %13, !dbg !41
  %25 = sext i32 %24 to i64, !dbg !42
  %26 = getelementptr inbounds float, ptr %7, i64 %25, !dbg !42
  %27 = load float, ptr %26, align 4, !dbg !43, !tbaa !44
  %28 = fmul contract float %4, %27, !dbg !43
  store float %28, ptr %26, align 4, !dbg !43, !tbaa !44
  %29 = icmp sgt i32 %2, 0, !dbg !48
  br i1 %29, label %30, label %84, !dbg !49

30:                                               ; preds = %22
  %31 = and i32 %2, 1, !dbg !49
  %32 = icmp eq i32 %2, 1, !dbg !49
  br i1 %32, label %67, label %33, !dbg !49

33:                                               ; preds = %30
  %34 = and i32 %2, 2147483646, !dbg !49
  br label %35, !dbg !49

35:                                               ; preds = %35, %33
  %36 = phi float [ %28, %33 ], [ %63, %35 ], !dbg !50
  %37 = phi i32 [ 0, %33 ], [ %64, %35 ]
  %38 = phi i32 [ 0, %33 ], [ %65, %35 ]
  %39 = add nuw nsw i32 %37, %23, !dbg !50
  %40 = zext nneg i32 %39 to i64, !dbg !51
  %41 = getelementptr inbounds nuw float, ptr %5, i64 %40, !dbg !51
  %42 = load float, ptr %41, align 4, !dbg !51, !tbaa !44
  %43 = fmul contract float %3, %42, !dbg !52
  %44 = mul nuw nsw i32 %37, 40960, !dbg !53
  %45 = add nsw i32 %44, %13, !dbg !54
  %46 = sext i32 %45 to i64, !dbg !55
  %47 = getelementptr inbounds float, ptr %6, i64 %46, !dbg !55
  %48 = load float, ptr %47, align 4, !dbg !55, !tbaa !44
  %49 = fmul contract float %43, %48, !dbg !56
  %50 = fadd contract float %36, %49, !dbg !57
  store float %50, ptr %26, align 4, !dbg !57, !tbaa !44
  %51 = or disjoint i32 %37, 1, !dbg !58
  %52 = add nuw nsw i32 %51, %23, !dbg !50
  %53 = zext nneg i32 %52 to i64, !dbg !51
  %54 = getelementptr inbounds nuw float, ptr %5, i64 %53, !dbg !51
  %55 = load float, ptr %54, align 4, !dbg !51, !tbaa !44
  %56 = fmul contract float %3, %55, !dbg !52
  %57 = mul nuw nsw i32 %51, 40960, !dbg !53
  %58 = add nsw i32 %57, %13, !dbg !54
  %59 = sext i32 %58 to i64, !dbg !55
  %60 = getelementptr inbounds float, ptr %6, i64 %59, !dbg !55
  %61 = load float, ptr %60, align 4, !dbg !55, !tbaa !44
  %62 = fmul contract float %56, %61, !dbg !56
  %63 = fadd contract float %50, %62, !dbg !57
  store float %63, ptr %26, align 4, !dbg !57, !tbaa !44
  %64 = add nuw nsw i32 %37, 2, !dbg !58
  %65 = add i32 %38, 2, !dbg !49
  %66 = icmp eq i32 %65, %34, !dbg !49
  br i1 %66, label %67, label %35, !dbg !49, !llvm.loop !59

67:                                               ; preds = %35, %30
  %68 = phi float [ %28, %30 ], [ %63, %35 ]
  %69 = phi i32 [ 0, %30 ], [ %64, %35 ]
  %70 = icmp eq i32 %31, 0, !dbg !49
  br i1 %70, label %84, label %71, !dbg !49

71:                                               ; preds = %67
  %72 = add nuw nsw i32 %69, %23, !dbg !50
  %73 = zext nneg i32 %72 to i64, !dbg !51
  %74 = getelementptr inbounds nuw float, ptr %5, i64 %73, !dbg !51
  %75 = load float, ptr %74, align 4, !dbg !51, !tbaa !44
  %76 = fmul contract float %3, %75, !dbg !52
  %77 = mul nuw nsw i32 %69, 40960, !dbg !53
  %78 = add nsw i32 %77, %13, !dbg !54
  %79 = sext i32 %78 to i64, !dbg !55
  %80 = getelementptr inbounds float, ptr %6, i64 %79, !dbg !55
  %81 = load float, ptr %80, align 4, !dbg !55, !tbaa !44
  %82 = fmul contract float %76, %81, !dbg !56
  %83 = fadd contract float %68, %82, !dbg !57
  store float %83, ptr %26, align 4, !dbg !57, !tbaa !44
  br label %84, !dbg !62

84:                                               ; preds = %71, %67, %22, %8
  ret void, !dbg !62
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
!7 = !DIFile(filename: "gemm.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/GEMM")
!8 = !{ptr @_Z11gemm_kerneliiiffPfS_S_}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "gemm_kernel", scope: !7, file: !7, line: 111, type: !13, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 114, column: 11, scope: !12)
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 114, column: 24, scope: !12)
!22 = !DILocation(line: 114, column: 22, scope: !12)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 114, column: 37, scope: !12)
!26 = !DILocation(line: 114, column: 35, scope: !12)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 67, type: !13, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 115, column: 11, scope: !12)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 80, type: !13, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 115, column: 24, scope: !12)
!33 = !DILocation(line: 115, column: 22, scope: !12)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 115, column: 37, scope: !12)
!37 = !DILocation(line: 115, column: 35, scope: !12)
!38 = !DILocation(line: 117, column: 10, scope: !12)
!39 = !DILocation(line: 117, column: 20, scope: !12)
!40 = !DILocation(line: 118, column: 9, scope: !12)
!41 = !DILocation(line: 118, column: 14, scope: !12)
!42 = !DILocation(line: 118, column: 5, scope: !12)
!43 = !DILocation(line: 118, column: 19, scope: !12)
!44 = !{!45, !45, i64 0}
!45 = !{!"float", !46, i64 0}
!46 = !{!"omnipotent char", !47, i64 0}
!47 = !{!"Simple C++ TBAA"}
!48 = !DILocation(line: 120, column: 19, scope: !12)
!49 = !DILocation(line: 120, column: 5, scope: !12)
!50 = !DILocation(line: 121, column: 41, scope: !12)
!51 = !DILocation(line: 121, column: 32, scope: !12)
!52 = !DILocation(line: 121, column: 30, scope: !12)
!53 = !DILocation(line: 121, column: 52, scope: !12)
!54 = !DILocation(line: 121, column: 57, scope: !12)
!55 = !DILocation(line: 121, column: 48, scope: !12)
!56 = !DILocation(line: 121, column: 46, scope: !12)
!57 = !DILocation(line: 121, column: 21, scope: !12)
!58 = !DILocation(line: 120, column: 30, scope: !12)
!59 = distinct !{!59, !49, !60, !61}
!60 = !DILocation(line: 122, column: 5, scope: !12)
!61 = !{!"llvm.loop.mustprogress"}
!62 = !DILocation(line: 124, column: 1, scope: !12)
