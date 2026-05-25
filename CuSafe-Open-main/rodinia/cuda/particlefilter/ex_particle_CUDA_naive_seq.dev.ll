; ModuleID = 'ex_particle_CUDA_naive_seq.cu'
source_filename = "ex_particle_CUDA_naive_seq.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local noundef range(i32 -2147483648, 2147483647) i32 @_Z12findIndexSeqPdid(ptr noundef readonly captures(none) %0, i32 noundef %1, double noundef %2) local_unnamed_addr #0 !dbg !12 {
  %4 = icmp sgt i32 %1, 0, !dbg !15
  br i1 %4, label %5, label %14, !dbg !16

5:                                                ; preds = %3, %11
  %6 = phi i32 [ %12, %11 ], [ 0, %3 ]
  %7 = zext nneg i32 %6 to i64, !dbg !17
  %8 = getelementptr inbounds nuw double, ptr %0, i64 %7, !dbg !17
  %9 = load double, ptr %8, align 8, !dbg !17, !tbaa !18
  %10 = fcmp contract ult double %9, %2, !dbg !22
  br i1 %10, label %11, label %14, !dbg !22

11:                                               ; preds = %5
  %12 = add nuw nsw i32 %6, 1, !dbg !23
  %13 = icmp eq i32 %12, %1, !dbg !15
  br i1 %13, label %14, label %5, !dbg !16, !llvm.loop !24

14:                                               ; preds = %11, %5, %3
  %15 = phi i32 [ -1, %3 ], [ -1, %11 ], [ %6, %5 ], !dbg !27
  %16 = icmp eq i32 %15, -1, !dbg !28
  %17 = add nsw i32 %1, -1, !dbg !28
  %18 = select i1 %16, i32 %17, i32 %15, !dbg !28
  ret i32 %18, !dbg !29
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local noundef i32 @_Z12findIndexBinPdiid(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, double noundef %3) local_unnamed_addr #0 !dbg !30 {
  %5 = icmp sgt i32 %2, %1
  br i1 %5, label %6, label %42, !dbg !31

6:                                                ; preds = %4, %35
  %7 = phi i32 [ %40, %35 ], [ %2, %4 ]
  %8 = phi i32 [ %39, %35 ], [ %1, %4 ]
  %9 = sub nsw i32 %7, %8, !dbg !32
  %10 = sdiv i32 %9, 2, !dbg !33
  %11 = add nsw i32 %10, %8, !dbg !34
  %12 = sext i32 %11 to i64, !dbg !35
  %13 = getelementptr inbounds double, ptr %0, i64 %12, !dbg !35
  %14 = load double, ptr %13, align 8, !dbg !35, !tbaa !18
  %15 = fcmp contract ult double %14, %3, !dbg !36
  br i1 %15, label %35, label %16, !dbg !36

16:                                               ; preds = %6
  %17 = icmp eq i32 %11, 0, !dbg !37
  br i1 %17, label %42, label %18, !dbg !37

18:                                               ; preds = %16
  %19 = getelementptr i8, ptr %13, i64 -8, !dbg !38
  %20 = load double, ptr %19, align 8, !dbg !38, !tbaa !18
  %21 = fcmp contract olt double %20, %3, !dbg !39
  br i1 %21, label %42, label %22, !dbg !39

22:                                               ; preds = %18
  %23 = fcmp contract oeq double %20, %3, !dbg !40
  br i1 %23, label %24, label %35, !dbg !40

24:                                               ; preds = %22, %24
  %25 = phi i32 [ %32, %24 ], [ %11, %22 ], !dbg !41
  %26 = sext i32 %25 to i64, !dbg !42
  %27 = getelementptr inbounds double, ptr %0, i64 %26, !dbg !42
  %28 = load double, ptr %27, align 8, !dbg !42, !tbaa !18
  %29 = fcmp contract oeq double %28, %3, !dbg !43
  %30 = icmp sgt i32 %25, -1, !dbg !44
  %31 = and i1 %30, %29, !dbg !44
  %32 = add nsw i32 %25, -1, !dbg !45
  br i1 %31, label %24, label %33, !dbg !46, !llvm.loop !47

33:                                               ; preds = %24
  %34 = add nsw i32 %25, 1, !dbg !48
  br label %42, !dbg !49

35:                                               ; preds = %22, %6
  %36 = fcmp contract ogt double %14, %3, !dbg !50
  %37 = add nsw i32 %11, -1, !dbg !50
  %38 = add nsw i32 %11, 1, !dbg !50
  %39 = select i1 %36, i32 %8, i32 %38, !dbg !50
  %40 = select i1 %36, i32 %37, i32 %7, !dbg !50
  %41 = icmp sgt i32 %40, %39, !dbg !51
  br i1 %41, label %6, label %42, !dbg !52, !llvm.loop !53

42:                                               ; preds = %35, %18, %16, %33, %4
  %43 = phi i32 [ -1, %4 ], [ %34, %33 ], [ 0, %16 ], [ %11, %18 ], [ -1, %35 ], !dbg !41
  ret i32 %43, !dbg !55
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z6kernelPdS_S_S_S_S_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4, ptr noundef writeonly captures(none) %5, i32 noundef %6) local_unnamed_addr #1 !dbg !56 {
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !57
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !61
  %10 = mul i32 %9, %8, !dbg !64
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !65
  %12 = add i32 %10, %11, !dbg !68
  %13 = icmp slt i32 %12, %6, !dbg !69
  br i1 %13, label %14, label %41, !dbg !69

14:                                               ; preds = %7
  %15 = icmp sgt i32 %6, 0, !dbg !70
  %16 = sext i32 %12 to i64
  br i1 %15, label %17, label %29, !dbg !71

17:                                               ; preds = %14
  %18 = getelementptr inbounds double, ptr %3, i64 %16
  %19 = load double, ptr %18, align 8, !tbaa !18
  br label %20, !dbg !71

20:                                               ; preds = %17, %26
  %21 = phi i32 [ 0, %17 ], [ %27, %26 ]
  %22 = zext nneg i32 %21 to i64, !dbg !72
  %23 = getelementptr inbounds nuw double, ptr %2, i64 %22, !dbg !72
  %24 = load double, ptr %23, align 8, !dbg !72, !tbaa !18
  %25 = fcmp contract ult double %24, %19, !dbg !73
  br i1 %25, label %26, label %29, !dbg !73

26:                                               ; preds = %20
  %27 = add nuw nsw i32 %21, 1, !dbg !74
  %28 = icmp eq i32 %27, %6, !dbg !70
  br i1 %28, label %29, label %20, !dbg !71, !llvm.loop !75

29:                                               ; preds = %26, %20, %14
  %30 = phi i32 [ -1, %14 ], [ -1, %26 ], [ %21, %20 ], !dbg !77
  %31 = icmp eq i32 %30, -1, !dbg !78
  %32 = add nsw i32 %6, -1
  %33 = select i1 %31, i32 %32, i32 %30, !dbg !78
  %34 = sext i32 %33 to i64, !dbg !79
  %35 = getelementptr inbounds double, ptr %0, i64 %34, !dbg !79
  %36 = load double, ptr %35, align 8, !dbg !79, !tbaa !18
  %37 = getelementptr inbounds double, ptr %4, i64 %16, !dbg !80
  store double %36, ptr %37, align 8, !dbg !81, !tbaa !18
  %38 = getelementptr inbounds double, ptr %1, i64 %34, !dbg !82
  %39 = load double, ptr %38, align 8, !dbg !82, !tbaa !18
  %40 = getelementptr inbounds double, ptr %5, i64 %16, !dbg !83
  store double %39, ptr %40, align 8, !dbg !84, !tbaa !18
  br label %41, !dbg !85

41:                                               ; preds = %29, %7
  ret void, !dbg !86
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "ex_particle_CUDA_naive_seq.cu", directory: "/home/john/nvidia/rodinia/cuda/particlefilter")
!8 = !{ptr @_Z6kernelPdS_S_S_S_S_i}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "findIndexSeq", scope: !7, file: !7, line: 59, type: !13, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 63, column: 15, scope: !12)
!16 = !DILocation(line: 63, column: 2, scope: !12)
!17 = !DILocation(line: 65, column: 6, scope: !12)
!18 = !{!19, !19, i64 0}
!19 = !{!"double", !20, i64 0}
!20 = !{!"omnipotent char", !21, i64 0}
!21 = !{!"Simple C++ TBAA"}
!22 = !DILocation(line: 65, column: 13, scope: !12)
!23 = !DILocation(line: 63, column: 29, scope: !12)
!24 = distinct !{!24, !16, !25, !26}
!25 = !DILocation(line: 70, column: 2, scope: !12)
!26 = !{!"llvm.loop.mustprogress"}
!27 = !DILocation(line: 0, scope: !12)
!28 = !DILocation(line: 71, column: 11, scope: !12)
!29 = !DILocation(line: 74, column: 1, scope: !12)
!30 = distinct !DISubprogram(name: "findIndexBin", scope: !7, file: !7, line: 75, type: !13, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!31 = !DILocation(line: 77, column: 14, scope: !30)
!32 = !DILocation(line: 82, column: 40, scope: !30)
!33 = !DILocation(line: 82, column: 52, scope: !30)
!34 = !DILocation(line: 82, column: 28, scope: !30)
!35 = !DILocation(line: 83, column: 6, scope: !30)
!36 = !DILocation(line: 83, column: 23, scope: !30)
!37 = !DILocation(line: 85, column: 19, scope: !30)
!38 = !DILocation(line: 87, column: 12, scope: !30)
!39 = !DILocation(line: 87, column: 31, scope: !30)
!40 = !DILocation(line: 89, column: 31, scope: !30)
!41 = !DILocation(line: 0, scope: !30)
!42 = !DILocation(line: 91, column: 11, scope: !30)
!43 = !DILocation(line: 91, column: 28, scope: !30)
!44 = !DILocation(line: 91, column: 37, scope: !30)
!45 = !DILocation(line: 92, column: 17, scope: !30)
!46 = !DILocation(line: 91, column: 5, scope: !30)
!47 = distinct !{!47, !46, !45, !26}
!48 = !DILocation(line: 93, column: 16, scope: !30)
!49 = !DILocation(line: 94, column: 5, scope: !30)
!50 = !DILocation(line: 97, column: 23, scope: !30)
!51 = !DILocation(line: 80, column: 17, scope: !30)
!52 = !DILocation(line: 80, column: 2, scope: !30)
!53 = distinct !{!53, !52, !54, !26}
!54 = !DILocation(line: 101, column: 2, scope: !30)
!55 = !DILocation(line: 103, column: 1, scope: !30)
!56 = distinct !DISubprogram(name: "kernel", scope: !7, file: !7, line: 114, type: !13, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!57 = !DILocation(line: 66, column: 3, scope: !58, inlinedAt: !60)
!58 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !59, file: !59, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!59 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!60 = distinct !DILocation(line: 115, column: 17, scope: !56)
!61 = !DILocation(line: 79, column: 3, scope: !62, inlinedAt: !63)
!62 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !59, file: !59, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!63 = distinct !DILocation(line: 116, column: 10, scope: !56)
!64 = !DILocation(line: 116, column: 21, scope: !56)
!65 = !DILocation(line: 53, column: 3, scope: !66, inlinedAt: !67)
!66 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !59, file: !59, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!67 = distinct !DILocation(line: 116, column: 34, scope: !56)
!68 = !DILocation(line: 116, column: 32, scope: !56)
!69 = !DILocation(line: 118, column: 7, scope: !56)
!70 = !DILocation(line: 123, column: 16, scope: !56)
!71 = !DILocation(line: 123, column: 3, scope: !56)
!72 = !DILocation(line: 124, column: 7, scope: !56)
!73 = !DILocation(line: 124, column: 14, scope: !56)
!74 = !DILocation(line: 123, column: 31, scope: !56)
!75 = distinct !{!75, !71, !76, !26}
!76 = !DILocation(line: 128, column: 3, scope: !56)
!77 = !DILocation(line: 0, scope: !56)
!78 = !DILocation(line: 129, column: 12, scope: !56)
!79 = !DILocation(line: 133, column: 11, scope: !56)
!80 = !DILocation(line: 133, column: 3, scope: !56)
!81 = !DILocation(line: 133, column: 9, scope: !56)
!82 = !DILocation(line: 134, column: 11, scope: !56)
!83 = !DILocation(line: 134, column: 3, scope: !56)
!84 = !DILocation(line: 134, column: 9, scope: !56)
!85 = !DILocation(line: 136, column: 2, scope: !56)
!86 = !DILocation(line: 137, column: 1, scope: !56)
