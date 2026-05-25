; ModuleID = 'jacobi1D.cu'
source_filename = "jacobi1D.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21runJacobiCUDA_kernel1iPfS_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #0 !dbg !13 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !16
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !20
  %6 = mul i32 %4, %5, !dbg !23
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !24
  %8 = add i32 %6, %7, !dbg !27
  %9 = icmp sgt i32 %8, 0, !dbg !28
  %10 = add nsw i32 %0, -1
  %11 = icmp slt i32 %8, %10
  %12 = select i1 %9, i1 %11, i1 false, !dbg !29
  br i1 %12, label %13, label %27, !dbg !29

13:                                               ; preds = %3
  %14 = zext nneg i32 %8 to i64, !dbg !30
  %15 = getelementptr float, ptr %1, i64 %14, !dbg !30
  %16 = getelementptr i8, ptr %15, i64 -4, !dbg !30
  %17 = load float, ptr %16, align 4, !dbg !30, !tbaa !31
  %18 = load float, ptr %15, align 4, !dbg !35, !tbaa !31
  %19 = fadd contract float %17, %18, !dbg !36
  %20 = getelementptr inbounds nuw i8, ptr %15, i64 4, !dbg !37
  %21 = load float, ptr %20, align 4, !dbg !37, !tbaa !31
  %22 = fadd contract float %19, %21, !dbg !38
  %23 = fpext contract float %22 to double, !dbg !39
  %24 = fmul contract double %23, 3.333300e-01, !dbg !40
  %25 = fptrunc contract double %24 to float, !dbg !41
  %26 = getelementptr inbounds nuw float, ptr %2, i64 %14, !dbg !42
  store float %25, ptr %26, align 4, !dbg !43, !tbaa !31
  br label %27, !dbg !44

27:                                               ; preds = %13, %3
  ret void, !dbg !45
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21runJacobiCUDA_kernel2iPfS_(i32 noundef %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !46 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !47
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !49
  %6 = mul i32 %4, %5, !dbg !51
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !52
  %8 = add i32 %6, %7, !dbg !54
  %9 = icmp sgt i32 %8, 0, !dbg !55
  %10 = add nsw i32 %0, -1
  %11 = icmp slt i32 %8, %10
  %12 = select i1 %9, i1 %11, i1 false, !dbg !56
  br i1 %12, label %13, label %18, !dbg !56

13:                                               ; preds = %3
  %14 = zext nneg i32 %8 to i64
  %15 = getelementptr inbounds nuw float, ptr %1, i64 %14
  %16 = getelementptr inbounds nuw float, ptr %2, i64 %14
  %17 = load float, ptr %16, align 4, !dbg !57, !tbaa !31
  store float %17, ptr %15, align 4, !dbg !58, !tbaa !31
  br label %18, !dbg !59

18:                                               ; preds = %13, %3
  ret void, !dbg !60
}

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
!7 = !DIFile(filename: "jacobi1D.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/JACOBI1D")
!8 = !{ptr @_Z21runJacobiCUDA_kernel1iPfS_}
!9 = !{ptr @_Z21runJacobiCUDA_kernel2iPfS_}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "runJacobiCUDA_kernel1", scope: !7, file: !7, line: 54, type: !14, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 55, column: 11, scope: !13)
!20 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 79, type: !14, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 55, column: 24, scope: !13)
!23 = !DILocation(line: 55, column: 22, scope: !13)
!24 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 55, column: 37, scope: !13)
!27 = !DILocation(line: 55, column: 35, scope: !13)
!28 = !DILocation(line: 57, column: 10, scope: !13)
!29 = !DILocation(line: 57, column: 15, scope: !13)
!30 = !DILocation(line: 58, column: 23, scope: !13)
!31 = !{!32, !32, i64 0}
!32 = !{!"float", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !DILocation(line: 58, column: 34, scope: !13)
!36 = !DILocation(line: 58, column: 32, scope: !13)
!37 = !DILocation(line: 58, column: 41, scope: !13)
!38 = !DILocation(line: 58, column: 39, scope: !13)
!39 = !DILocation(line: 58, column: 22, scope: !13)
!40 = !DILocation(line: 58, column: 20, scope: !13)
!41 = !DILocation(line: 58, column: 12, scope: !13)
!42 = !DILocation(line: 58, column: 5, scope: !13)
!43 = !DILocation(line: 58, column: 10, scope: !13)
!44 = !DILocation(line: 59, column: 3, scope: !13)
!45 = !DILocation(line: 60, column: 1, scope: !13)
!46 = distinct !DISubprogram(name: "runJacobiCUDA_kernel2", scope: !7, file: !7, line: 62, type: !14, scopeLine: 62, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!47 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !48)
!48 = distinct !DILocation(line: 63, column: 11, scope: !46)
!49 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !50)
!50 = distinct !DILocation(line: 63, column: 24, scope: !46)
!51 = !DILocation(line: 63, column: 22, scope: !46)
!52 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !53)
!53 = distinct !DILocation(line: 63, column: 37, scope: !46)
!54 = !DILocation(line: 63, column: 35, scope: !46)
!55 = !DILocation(line: 65, column: 10, scope: !46)
!56 = !DILocation(line: 65, column: 15, scope: !46)
!57 = !DILocation(line: 66, column: 12, scope: !46)
!58 = !DILocation(line: 66, column: 10, scope: !46)
!59 = !DILocation(line: 67, column: 3, scope: !46)
!60 = !DILocation(line: 68, column: 1, scope: !46)
