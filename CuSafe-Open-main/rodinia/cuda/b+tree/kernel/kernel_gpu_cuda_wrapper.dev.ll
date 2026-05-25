; ModuleID = 'kernel/kernel_gpu_cuda_wrapper.cu'
source_filename = "kernel/kernel_gpu_cuda_wrapper.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.knode = type { i32, [257 x i32], [257 x i32], i8, i32 }
%struct.record = type { i32 }

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @findK(i64 noundef %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef readonly captures(none) %3, ptr noundef captures(none) %4, ptr noundef captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7) local_unnamed_addr #0 !dbg !12 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !16
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !20
  %11 = icmp sgt i64 %0, 0, !dbg !23
  %12 = zext nneg i32 %10 to i64
  br i1 %11, label %15, label %13, !dbg !24

13:                                               ; preds = %8
  %14 = zext nneg i32 %9 to i64, !dbg !25
  br label %48, !dbg !24

15:                                               ; preds = %8
  %16 = getelementptr inbounds nuw i64, ptr %4, i64 %12
  %17 = zext nneg i32 %9 to i64
  %18 = getelementptr inbounds nuw i32, ptr %6, i64 %12
  %19 = add nuw nsw i32 %9, 1
  %20 = zext nneg i32 %19 to i64
  %21 = getelementptr inbounds nuw i64, ptr %5, i64 %12
  %22 = icmp eq i32 %9, 0
  br label %23, !dbg !24

23:                                               ; preds = %15, %44
  %24 = phi i32 [ 0, %15 ], [ %45, %44 ]
  %25 = load i64, ptr %16, align 8, !dbg !26, !tbaa !27
  %26 = getelementptr inbounds %struct.knode, ptr %1, i64 %25, i32 2, i64 %17, !dbg !31
  %27 = load i32, ptr %26, align 4, !dbg !31, !tbaa !32
  %28 = load i32, ptr %18, align 4, !dbg !34, !tbaa !32
  %29 = icmp sgt i32 %27, %28, !dbg !35
  br i1 %29, label %41, label %30, !dbg !36

30:                                               ; preds = %23
  %31 = getelementptr inbounds %struct.knode, ptr %1, i64 %25, i32 2, i64 %20, !dbg !37
  %32 = load i32, ptr %31, align 4, !dbg !37, !tbaa !32
  %33 = icmp sgt i32 %32, %28, !dbg !38
  br i1 %33, label %34, label %41, !dbg !36

34:                                               ; preds = %30
  %35 = load i64, ptr %21, align 8, !dbg !39, !tbaa !27
  %36 = getelementptr inbounds %struct.knode, ptr %1, i64 %35, i32 1, i64 %17, !dbg !40
  %37 = load i32, ptr %36, align 4, !dbg !40, !tbaa !32
  %38 = sext i32 %37 to i64, !dbg !40
  %39 = icmp sgt i64 %2, %38, !dbg !41
  br i1 %39, label %40, label %41, !dbg !41

40:                                               ; preds = %34
  store i64 %38, ptr %21, align 8, !dbg !42, !tbaa !27
  br label %41, !dbg !43

41:                                               ; preds = %34, %40, %30, %23
  tail call void @llvm.nvvm.barrier0(), !dbg !44
  br i1 %22, label %42, label %44, !dbg !45

42:                                               ; preds = %41
  %43 = load i64, ptr %21, align 8, !dbg !46, !tbaa !27
  store i64 %43, ptr %16, align 8, !dbg !47, !tbaa !27
  br label %44, !dbg !48

44:                                               ; preds = %42, %41
  tail call void @llvm.nvvm.barrier0(), !dbg !49
  %45 = add nuw nsw i32 %24, 1, !dbg !50
  %46 = zext nneg i32 %45 to i64, !dbg !51
  %47 = icmp samesign ugt i64 %0, %46, !dbg !23
  br i1 %47, label %23, label %48, !dbg !24, !llvm.loop !52

48:                                               ; preds = %44, %13
  %49 = phi i64 [ %14, %13 ], [ %17, %44 ], !dbg !25
  %50 = getelementptr inbounds nuw i64, ptr %4, i64 %12, !dbg !55
  %51 = load i64, ptr %50, align 8, !dbg !55, !tbaa !27
  %52 = getelementptr inbounds %struct.knode, ptr %1, i64 %51, !dbg !25
  %53 = getelementptr inbounds nuw i8, ptr %52, i64 1032, !dbg !56
  %54 = getelementptr inbounds nuw [257 x i32], ptr %53, i64 0, i64 %49, !dbg !25
  %55 = load i32, ptr %54, align 4, !dbg !25, !tbaa !32
  %56 = getelementptr inbounds nuw i32, ptr %6, i64 %12, !dbg !57
  %57 = load i32, ptr %56, align 4, !dbg !57, !tbaa !32
  %58 = icmp eq i32 %55, %57, !dbg !58
  br i1 %58, label %59, label %67, !dbg !58

59:                                               ; preds = %48
  %60 = getelementptr inbounds nuw i8, ptr %52, i64 4, !dbg !59
  %61 = getelementptr inbounds nuw [257 x i32], ptr %60, i64 0, i64 %49, !dbg !60
  %62 = load i32, ptr %61, align 4, !dbg !60, !tbaa !32
  %63 = sext i32 %62 to i64, !dbg !61
  %64 = getelementptr inbounds %struct.record, ptr %3, i64 %63, !dbg !61
  %65 = load i32, ptr %64, align 4, !dbg !62, !tbaa !63
  %66 = getelementptr inbounds nuw %struct.record, ptr %7, i64 %12, !dbg !65
  store i32 %65, ptr %66, align 4, !dbg !66, !tbaa !63
  br label %67, !dbg !67

67:                                               ; preds = %59, %48
  ret void, !dbg !68
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

attributes #0 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent nocallback nounwind }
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
!7 = !DIFile(filename: "kernel/kernel_gpu_cuda_wrapper.cu", directory: "/home/john/nvidia/rodinia/cuda/b+tree")
!8 = !{ptr @findK}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "findK", scope: !13, file: !13, line: 6, type: !14, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DIFile(filename: "kernel/./kernel_gpu_cuda.cu", directory: "/home/john/nvidia/rodinia/cuda/b+tree")
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 53, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 18, column: 13, scope: !12)
!20 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 19, column: 12, scope: !12)
!23 = !DILocation(line: 23, column: 15, scope: !12)
!24 = !DILocation(line: 23, column: 2, scope: !12)
!25 = !DILocation(line: 46, column: 5, scope: !12)
!26 = !DILocation(line: 26, column: 15, scope: !12)
!27 = !{!28, !28, i64 0}
!28 = !{!"long", !29, i64 0}
!29 = !{!"omnipotent char", !30, i64 0}
!30 = !{!"Simple C++ TBAA"}
!31 = !DILocation(line: 26, column: 7, scope: !12)
!32 = !{!33, !33, i64 0}
!33 = !{!"int", !29, i64 0}
!34 = !DILocation(line: 26, column: 47, scope: !12)
!35 = !DILocation(line: 26, column: 44, scope: !12)
!36 = !DILocation(line: 26, column: 58, scope: !12)
!37 = !DILocation(line: 26, column: 62, scope: !12)
!38 = !DILocation(line: 26, column: 100, scope: !12)
!39 = !DILocation(line: 30, column: 15, scope: !12)
!40 = !DILocation(line: 30, column: 7, scope: !12)
!41 = !DILocation(line: 30, column: 43, scope: !12)
!42 = !DILocation(line: 31, column: 18, scope: !12)
!43 = !DILocation(line: 32, column: 4, scope: !12)
!44 = !DILocation(line: 34, column: 3, scope: !12)
!45 = !DILocation(line: 37, column: 10, scope: !12)
!46 = !DILocation(line: 38, column: 22, scope: !12)
!47 = !DILocation(line: 38, column: 20, scope: !12)
!48 = !DILocation(line: 39, column: 3, scope: !12)
!49 = !DILocation(line: 40, column: 3, scope: !12)
!50 = !DILocation(line: 23, column: 26, scope: !12)
!51 = !DILocation(line: 23, column: 13, scope: !12)
!52 = distinct !{!52, !24, !53, !54}
!53 = !DILocation(line: 42, column: 2, scope: !12)
!54 = !{!"llvm.loop.mustprogress"}
!55 = !DILocation(line: 46, column: 13, scope: !12)
!56 = !DILocation(line: 46, column: 30, scope: !12)
!57 = !DILocation(line: 46, column: 44, scope: !12)
!58 = !DILocation(line: 46, column: 41, scope: !12)
!59 = !DILocation(line: 47, column: 55, scope: !12)
!60 = !DILocation(line: 47, column: 30, scope: !12)
!61 = !DILocation(line: 47, column: 21, scope: !12)
!62 = !DILocation(line: 47, column: 70, scope: !12)
!63 = !{!64, !33, i64 0}
!64 = !{!"_ZTS6record", !33, i64 0}
!65 = !DILocation(line: 47, column: 3, scope: !12)
!66 = !DILocation(line: 47, column: 19, scope: !12)
!67 = !DILocation(line: 48, column: 2, scope: !12)
!68 = !DILocation(line: 50, column: 1, scope: !12)
