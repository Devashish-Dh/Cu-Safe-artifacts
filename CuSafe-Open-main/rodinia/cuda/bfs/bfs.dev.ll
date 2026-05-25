; ModuleID = 'bfs.cu'
source_filename = "bfs.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.Node = type { i32, i32 }

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z6KernelP4NodePiPbS2_S2_S1_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef writeonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef captures(none) %5, i32 noundef %6) local_unnamed_addr #0 !dbg !13 {
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !17
  %9 = shl i32 %8, 9, !dbg !21
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !22
  %11 = add i32 %9, %10, !dbg !25
  %12 = icmp slt i32 %11, %6, !dbg !26
  br i1 %12, label %13, label %50, !dbg !27

13:                                               ; preds = %7
  %14 = sext i32 %11 to i64, !dbg !28
  %15 = getelementptr inbounds i8, ptr %2, i64 %14, !dbg !28
  %16 = load i8, ptr %15, align 1, !dbg !28, !tbaa !29, !range !33, !noundef !16
  %17 = trunc nuw i8 %16 to i1, !dbg !28
  br i1 %17, label %18, label %50, !dbg !27

18:                                               ; preds = %13
  store i8 0, ptr %15, align 1, !dbg !34, !tbaa !29
  %19 = getelementptr inbounds %struct.Node, ptr %0, i64 %14, !dbg !35
  %20 = getelementptr inbounds nuw i8, ptr %19, i64 4
  %21 = load i32, ptr %20, align 4, !dbg !36, !tbaa !37
  %22 = icmp sgt i32 %21, 0, !dbg !40
  br i1 %22, label %23, label %50, !dbg !41

23:                                               ; preds = %18
  %24 = load i32, ptr %19, align 4, !dbg !42, !tbaa !43
  %25 = getelementptr inbounds i32, ptr %5, i64 %14
  br label %26, !dbg !41

26:                                               ; preds = %23, %44
  %27 = phi i32 [ %24, %23 ], [ %45, %44 ]
  %28 = phi i32 [ %21, %23 ], [ %46, %44 ]
  %29 = phi i32 [ %24, %23 ], [ %47, %44 ]
  %30 = sext i32 %29 to i64, !dbg !44
  %31 = getelementptr inbounds i32, ptr %1, i64 %30, !dbg !44
  %32 = load i32, ptr %31, align 4, !dbg !44, !tbaa !45
  %33 = sext i32 %32 to i64, !dbg !46
  %34 = getelementptr inbounds i8, ptr %4, i64 %33, !dbg !46
  %35 = load i8, ptr %34, align 1, !dbg !46, !tbaa !29, !range !33, !noundef !16
  %36 = trunc nuw i8 %35 to i1, !dbg !46
  br i1 %36, label %44, label %37, !dbg !47

37:                                               ; preds = %26
  %38 = getelementptr inbounds i8, ptr %3, i64 %33
  %39 = getelementptr inbounds i32, ptr %5, i64 %33
  %40 = load i32, ptr %25, align 4, !dbg !48, !tbaa !45
  %41 = add nsw i32 %40, 1, !dbg !49
  store i32 %41, ptr %39, align 4, !dbg !50, !tbaa !45
  store i8 1, ptr %38, align 1, !dbg !51, !tbaa !29
  %42 = load i32, ptr %20, align 4, !dbg !36, !tbaa !37
  %43 = load i32, ptr %19, align 4, !dbg !52, !tbaa !43
  br label %44, !dbg !53

44:                                               ; preds = %37, %26
  %45 = phi i32 [ %43, %37 ], [ %27, %26 ], !dbg !52
  %46 = phi i32 [ %42, %37 ], [ %28, %26 ], !dbg !36
  %47 = add nsw i32 %29, 1, !dbg !54
  %48 = add nsw i32 %45, %46, !dbg !55
  %49 = icmp slt i32 %47, %48, !dbg !40
  br i1 %49, label %26, label %50, !dbg !41, !llvm.loop !56

50:                                               ; preds = %44, %18, %13, %7
  ret void, !dbg !59
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z7Kernel2PbS_S_S_i(ptr noundef writeonly captures(none) %0, ptr noundef captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4) local_unnamed_addr #1 !dbg !60 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !62
  %7 = shl i32 %6, 9, !dbg !64
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !65
  %9 = add i32 %7, %8, !dbg !67
  %10 = icmp slt i32 %9, %4, !dbg !68
  br i1 %10, label %11, label %19, !dbg !69

11:                                               ; preds = %5
  %12 = sext i32 %9 to i64, !dbg !70
  %13 = getelementptr inbounds i8, ptr %1, i64 %12, !dbg !70
  %14 = load i8, ptr %13, align 1, !dbg !70, !tbaa !29, !range !33, !noundef !16
  %15 = trunc nuw i8 %14 to i1, !dbg !70
  br i1 %15, label %16, label %19, !dbg !69

16:                                               ; preds = %11
  %17 = getelementptr inbounds i8, ptr %2, i64 %12
  %18 = getelementptr inbounds i8, ptr %0, i64 %12
  store i8 1, ptr %18, align 1, !dbg !71, !tbaa !29
  store i8 1, ptr %17, align 1, !dbg !72, !tbaa !29
  store i8 1, ptr %3, align 1, !dbg !73, !tbaa !29
  store i8 0, ptr %13, align 1, !dbg !74, !tbaa !29
  br label %19, !dbg !75

19:                                               ; preds = %16, %11, %5
  ret void, !dbg !76
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "bfs.cu", directory: "/home/john/nvidia/rodinia/cuda/bfs")
!8 = !{ptr @_Z6KernelP4NodePiPbS2_S2_S1_i}
!9 = !{ptr @_Z7Kernel2PbS_S_S_i}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "Kernel", scope: !14, file: !14, line: 22, type: !15, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DIFile(filename: "./kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/bfs")
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 66, type: !15, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!20 = distinct !DILocation(line: 24, column: 12, scope: !13)
!21 = !DILocation(line: 24, column: 22, scope: !13)
!22 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!24 = distinct !DILocation(line: 24, column: 47, scope: !13)
!25 = !DILocation(line: 24, column: 45, scope: !13)
!26 = !DILocation(line: 25, column: 9, scope: !13)
!27 = !DILocation(line: 25, column: 22, scope: !13)
!28 = !DILocation(line: 25, column: 25, scope: !13)
!29 = !{!30, !30, i64 0}
!30 = !{!"bool", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !{i8 0, i8 2}
!34 = !DILocation(line: 27, column: 20, scope: !13)
!35 = !DILocation(line: 28, column: 13, scope: !13)
!36 = !DILocation(line: 28, column: 64, scope: !13)
!37 = !{!38, !39, i64 4}
!38 = !{!"_ZTS4Node", !39, i64 0, !39, i64 4}
!39 = !{!"int", !31, i64 0}
!40 = !DILocation(line: 28, column: 43, scope: !13)
!41 = !DILocation(line: 28, column: 3, scope: !13)
!42 = !DILocation(line: 28, column: 32, scope: !13)
!43 = !{!38, !39, i64 0}
!44 = !DILocation(line: 30, column: 13, scope: !13)
!45 = !{!39, !39, i64 0}
!46 = !DILocation(line: 31, column: 8, scope: !13)
!47 = !DILocation(line: 31, column: 7, scope: !13)
!48 = !DILocation(line: 33, column: 16, scope: !13)
!49 = !DILocation(line: 33, column: 27, scope: !13)
!50 = !DILocation(line: 33, column: 15, scope: !13)
!51 = !DILocation(line: 34, column: 30, scope: !13)
!52 = !DILocation(line: 28, column: 97, scope: !13)
!53 = !DILocation(line: 35, column: 5, scope: !13)
!54 = !DILocation(line: 28, column: 109, scope: !13)
!55 = !DILocation(line: 28, column: 76, scope: !13)
!56 = distinct !{!56, !41, !57, !58}
!57 = !DILocation(line: 36, column: 4, scope: !13)
!58 = !{!"llvm.loop.mustprogress"}
!59 = !DILocation(line: 38, column: 1, scope: !13)
!60 = distinct !DISubprogram(name: "Kernel2", scope: !61, file: !61, line: 22, type: !15, scopeLine: 23, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!61 = !DIFile(filename: "./kernel2.cu", directory: "/home/john/nvidia/rodinia/cuda/bfs")
!62 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !63)
!63 = distinct !DILocation(line: 24, column: 12, scope: !60)
!64 = !DILocation(line: 24, column: 22, scope: !60)
!65 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !66)
!66 = distinct !DILocation(line: 24, column: 47, scope: !60)
!67 = !DILocation(line: 24, column: 45, scope: !60)
!68 = !DILocation(line: 25, column: 9, scope: !60)
!69 = !DILocation(line: 25, column: 22, scope: !60)
!70 = !DILocation(line: 25, column: 25, scope: !60)
!71 = !DILocation(line: 28, column: 20, scope: !60)
!72 = !DILocation(line: 29, column: 23, scope: !60)
!73 = !DILocation(line: 30, column: 10, scope: !60)
!74 = !DILocation(line: 31, column: 29, scope: !60)
!75 = !DILocation(line: 32, column: 2, scope: !60)
!76 = !DILocation(line: 33, column: 1, scope: !60)
