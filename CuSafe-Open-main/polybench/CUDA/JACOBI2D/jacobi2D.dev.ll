; ModuleID = 'jacobi2D.cu'
source_filename = "jacobi2D.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21runJacobiCUDA_kernel1iPfS_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #0 !dbg !13 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !16
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !20
  %6 = mul nuw nsw i32 %4, %5, !dbg !23
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !24
  %8 = add nuw nsw i32 %6, %7, !dbg !27
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !28
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !31
  %11 = mul i32 %9, %10, !dbg !34
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !35
  %13 = add i32 %11, %12, !dbg !38
  %14 = icmp eq i32 %8, 0, !dbg !39
  br i1 %14, label %54, label %15, !dbg !40

15:                                               ; preds = %3
  %16 = add nsw i32 %0, -1, !dbg !41
  %17 = icmp slt i32 %8, %16, !dbg !42
  %18 = icmp sgt i32 %13, 0
  %19 = and i1 %18, %17, !dbg !43
  %20 = icmp slt i32 %13, %16
  %21 = and i1 %20, %19, !dbg !43
  br i1 %21, label %22, label %54, !dbg !43

22:                                               ; preds = %15
  %23 = mul nuw nsw i32 %8, 10000, !dbg !44
  %24 = add nuw nsw i32 %23, %13, !dbg !45
  %25 = zext nneg i32 %24 to i64, !dbg !46
  %26 = getelementptr inbounds nuw float, ptr %1, i64 %25, !dbg !46
  %27 = load float, ptr %26, align 4, !dbg !46, !tbaa !47
  %28 = add nsw i32 %13, -1, !dbg !51
  %29 = add nuw nsw i32 %28, %23, !dbg !52
  %30 = zext nneg i32 %29 to i64, !dbg !53
  %31 = getelementptr inbounds nuw float, ptr %1, i64 %30, !dbg !53
  %32 = load float, ptr %31, align 4, !dbg !53, !tbaa !47
  %33 = fadd contract float %27, %32, !dbg !54
  %34 = add nuw nsw i32 %13, 1, !dbg !55
  %35 = add nuw nsw i32 %34, %23, !dbg !56
  %36 = zext nneg i32 %35 to i64, !dbg !57
  %37 = getelementptr inbounds nuw float, ptr %1, i64 %36, !dbg !57
  %38 = load float, ptr %37, align 4, !dbg !57, !tbaa !47
  %39 = fadd contract float %33, %38, !dbg !58
  %40 = add nuw i32 %13, 10000, !dbg !59
  %41 = add nuw i32 %40, %23, !dbg !60
  %42 = zext nneg i32 %41 to i64, !dbg !61
  %43 = getelementptr inbounds nuw float, ptr %1, i64 %42, !dbg !61
  %44 = load float, ptr %43, align 4, !dbg !61, !tbaa !47
  %45 = fadd contract float %39, %44, !dbg !62
  %46 = add nsw i32 %13, -10000, !dbg !63
  %47 = add i32 %46, %23, !dbg !64
  %48 = zext nneg i32 %47 to i64, !dbg !65
  %49 = getelementptr inbounds nuw float, ptr %1, i64 %48, !dbg !65
  %50 = load float, ptr %49, align 4, !dbg !65, !tbaa !47
  %51 = fadd contract float %45, %50, !dbg !66
  %52 = fmul contract float %51, 0x3FC99999A0000000, !dbg !67
  %53 = getelementptr inbounds nuw float, ptr %2, i64 %25, !dbg !68
  store float %52, ptr %53, align 4, !dbg !69, !tbaa !47
  br label %54, !dbg !70

54:                                               ; preds = %22, %15, %3
  ret void, !dbg !71
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21runJacobiCUDA_kernel2iPfS_(i32 noundef %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !72 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !73
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !75
  %6 = mul nuw nsw i32 %4, %5, !dbg !77
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !78
  %8 = add nuw nsw i32 %6, %7, !dbg !80
  %9 = icmp eq i32 %8, 0, !dbg !81
  br i1 %9, label %29, label %10, !dbg !82

10:                                               ; preds = %3
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !83
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !85
  %13 = mul i32 %11, %12, !dbg !87
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !88
  %15 = add i32 %13, %14, !dbg !90
  %16 = add nsw i32 %0, -1, !dbg !91
  %17 = icmp slt i32 %8, %16, !dbg !92
  %18 = icmp sgt i32 %15, 0
  %19 = and i1 %18, %17, !dbg !93
  %20 = icmp slt i32 %15, %16
  %21 = and i1 %20, %19, !dbg !93
  br i1 %21, label %22, label %29, !dbg !93

22:                                               ; preds = %10
  %23 = mul nuw nsw i32 %8, 10000
  %24 = add nuw nsw i32 %23, %15
  %25 = zext nneg i32 %24 to i64
  %26 = getelementptr inbounds nuw float, ptr %1, i64 %25
  %27 = getelementptr inbounds nuw float, ptr %2, i64 %25
  %28 = load float, ptr %27, align 4, !dbg !94, !tbaa !47
  store float %28, ptr %26, align 4, !dbg !95, !tbaa !47
  br label %29, !dbg !96

29:                                               ; preds = %22, %10, %3
  ret void, !dbg !97
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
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
!7 = !DIFile(filename: "jacobi2D.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/JACOBI2D")
!8 = !{ptr @_Z21runJacobiCUDA_kernel1iPfS_}
!9 = !{ptr @_Z21runJacobiCUDA_kernel2iPfS_}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "runJacobiCUDA_kernel1", scope: !7, file: !7, line: 65, type: !14, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 67, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 67, type: !14, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 66, column: 11, scope: !13)
!20 = !DILocation(line: 80, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 80, type: !14, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 66, column: 24, scope: !13)
!23 = !DILocation(line: 66, column: 22, scope: !13)
!24 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 54, type: !14, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 66, column: 37, scope: !13)
!27 = !DILocation(line: 66, column: 35, scope: !13)
!28 = !DILocation(line: 66, column: 3, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!30 = distinct !DILocation(line: 67, column: 11, scope: !13)
!31 = !DILocation(line: 79, column: 3, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 79, type: !14, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!33 = distinct !DILocation(line: 67, column: 24, scope: !13)
!34 = !DILocation(line: 67, column: 22, scope: !13)
!35 = !DILocation(line: 53, column: 3, scope: !36, inlinedAt: !37)
!36 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!37 = distinct !DILocation(line: 67, column: 37, scope: !13)
!38 = !DILocation(line: 67, column: 35, scope: !13)
!39 = !DILocation(line: 69, column: 10, scope: !13)
!40 = !DILocation(line: 69, column: 16, scope: !13)
!41 = !DILocation(line: 69, column: 31, scope: !13)
!42 = !DILocation(line: 69, column: 22, scope: !13)
!43 = !DILocation(line: 69, column: 37, scope: !13)
!44 = !DILocation(line: 71, column: 21, scope: !13)
!45 = !DILocation(line: 71, column: 25, scope: !13)
!46 = !DILocation(line: 71, column: 17, scope: !13)
!47 = !{!48, !48, i64 0}
!48 = !{!"float", !49, i64 0}
!49 = !{!"omnipotent char", !50, i64 0}
!50 = !{!"Simple C++ TBAA"}
!51 = !DILocation(line: 71, column: 45, scope: !13)
!52 = !DILocation(line: 71, column: 40, scope: !13)
!53 = !DILocation(line: 71, column: 32, scope: !13)
!54 = !DILocation(line: 71, column: 30, scope: !13)
!55 = !DILocation(line: 71, column: 66, scope: !13)
!56 = !DILocation(line: 71, column: 61, scope: !13)
!57 = !DILocation(line: 71, column: 53, scope: !13)
!58 = !DILocation(line: 71, column: 51, scope: !13)
!59 = !DILocation(line: 72, column: 27, scope: !13)
!60 = !DILocation(line: 72, column: 31, scope: !13)
!61 = !DILocation(line: 72, column: 17, scope: !13)
!62 = !DILocation(line: 71, column: 72, scope: !13)
!63 = !DILocation(line: 72, column: 48, scope: !13)
!64 = !DILocation(line: 72, column: 52, scope: !13)
!65 = !DILocation(line: 72, column: 38, scope: !13)
!66 = !DILocation(line: 72, column: 36, scope: !13)
!67 = !DILocation(line: 71, column: 14, scope: !13)
!68 = !DILocation(line: 70, column: 5, scope: !13)
!69 = !DILocation(line: 70, column: 18, scope: !13)
!70 = !DILocation(line: 73, column: 3, scope: !13)
!71 = !DILocation(line: 74, column: 1, scope: !13)
!72 = distinct !DISubprogram(name: "runJacobiCUDA_kernel2", scope: !7, file: !7, line: 76, type: !14, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!73 = !DILocation(line: 67, column: 3, scope: !17, inlinedAt: !74)
!74 = distinct !DILocation(line: 77, column: 11, scope: !72)
!75 = !DILocation(line: 80, column: 3, scope: !21, inlinedAt: !76)
!76 = distinct !DILocation(line: 77, column: 24, scope: !72)
!77 = !DILocation(line: 77, column: 22, scope: !72)
!78 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !79)
!79 = distinct !DILocation(line: 77, column: 37, scope: !72)
!80 = !DILocation(line: 77, column: 35, scope: !72)
!81 = !DILocation(line: 80, column: 10, scope: !72)
!82 = !DILocation(line: 80, column: 16, scope: !72)
!83 = !DILocation(line: 66, column: 3, scope: !29, inlinedAt: !84)
!84 = distinct !DILocation(line: 78, column: 11, scope: !72)
!85 = !DILocation(line: 79, column: 3, scope: !32, inlinedAt: !86)
!86 = distinct !DILocation(line: 78, column: 24, scope: !72)
!87 = !DILocation(line: 78, column: 22, scope: !72)
!88 = !DILocation(line: 53, column: 3, scope: !36, inlinedAt: !89)
!89 = distinct !DILocation(line: 78, column: 37, scope: !72)
!90 = !DILocation(line: 78, column: 35, scope: !72)
!91 = !DILocation(line: 80, column: 31, scope: !72)
!92 = !DILocation(line: 80, column: 22, scope: !72)
!93 = !DILocation(line: 80, column: 37, scope: !72)
!94 = !DILocation(line: 81, column: 20, scope: !72)
!95 = !DILocation(line: 81, column: 18, scope: !72)
!96 = !DILocation(line: 82, column: 3, scope: !72)
!97 = !DILocation(line: 83, column: 1, scope: !72)
