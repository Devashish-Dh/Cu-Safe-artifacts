; ModuleID = 'kernel/kernel_gpu_cuda_wrapper_2.cu'
source_filename = "kernel/kernel_gpu_cuda_wrapper_2.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.knode = type { i32, [257 x i32], [257 x i32], i8, i32 }

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @findRangeK(i64 noundef %0, ptr noundef readonly captures(none) %1, i64 noundef %2, ptr noundef captures(none) %3, ptr noundef captures(none) %4, ptr noundef captures(none) %5, ptr noundef captures(none) %6, ptr noundef readonly captures(none) %7, ptr noundef readonly captures(none) %8, ptr noundef captures(none) %9, ptr noundef writeonly captures(none) %10) local_unnamed_addr #0 !dbg !12 {
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !16
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !20
  %14 = icmp sgt i64 %0, 0, !dbg !23
  %15 = zext nneg i32 %13 to i64
  br i1 %14, label %18, label %16, !dbg !24

16:                                               ; preds = %11
  %17 = zext nneg i32 %12 to i64, !dbg !25
  br label %76, !dbg !24

18:                                               ; preds = %11
  %19 = getelementptr inbounds nuw i64, ptr %3, i64 %15
  %20 = zext nneg i32 %12 to i64
  %21 = getelementptr inbounds nuw i32, ptr %7, i64 %15
  %22 = add nuw nsw i32 %12, 1
  %23 = zext nneg i32 %22 to i64
  %24 = getelementptr inbounds nuw i64, ptr %4, i64 %15
  %25 = getelementptr inbounds nuw i64, ptr %5, i64 %15
  %26 = getelementptr inbounds nuw i32, ptr %8, i64 %15
  %27 = getelementptr inbounds nuw i64, ptr %6, i64 %15
  %28 = icmp eq i32 %12, 0
  br label %29, !dbg !24

29:                                               ; preds = %18, %72
  %30 = phi i32 [ 0, %18 ], [ %73, %72 ]
  %31 = load i64, ptr %19, align 8, !dbg !26, !tbaa !27
  %32 = getelementptr inbounds %struct.knode, ptr %1, i64 %31, !dbg !31
  %33 = getelementptr inbounds nuw i8, ptr %32, i64 1032, !dbg !32
  %34 = getelementptr inbounds nuw [257 x i32], ptr %33, i64 0, i64 %20, !dbg !31
  %35 = load i32, ptr %34, align 4, !dbg !31, !tbaa !33
  %36 = load i32, ptr %21, align 4, !dbg !35, !tbaa !33
  %37 = icmp sgt i32 %35, %36, !dbg !36
  br i1 %37, label %49, label %38, !dbg !37

38:                                               ; preds = %29
  %39 = getelementptr inbounds nuw [257 x i32], ptr %33, i64 0, i64 %23, !dbg !38
  %40 = load i32, ptr %39, align 4, !dbg !38, !tbaa !33
  %41 = icmp sgt i32 %40, %36, !dbg !39
  br i1 %41, label %42, label %49, !dbg !37

42:                                               ; preds = %38
  %43 = getelementptr inbounds nuw i8, ptr %32, i64 4, !dbg !40
  %44 = getelementptr inbounds nuw [257 x i32], ptr %43, i64 0, i64 %20, !dbg !41
  %45 = load i32, ptr %44, align 4, !dbg !41, !tbaa !33
  %46 = sext i32 %45 to i64, !dbg !41
  %47 = icmp sgt i64 %2, %46, !dbg !42
  br i1 %47, label %48, label %49, !dbg !42

48:                                               ; preds = %42
  store i64 %46, ptr %24, align 8, !dbg !43, !tbaa !27
  br label %49, !dbg !44

49:                                               ; preds = %42, %48, %38, %29
  %50 = load i64, ptr %25, align 8, !dbg !45, !tbaa !27
  %51 = getelementptr inbounds %struct.knode, ptr %1, i64 %50, !dbg !46
  %52 = getelementptr inbounds nuw i8, ptr %51, i64 1032, !dbg !47
  %53 = getelementptr inbounds nuw [257 x i32], ptr %52, i64 0, i64 %20, !dbg !46
  %54 = load i32, ptr %53, align 4, !dbg !46, !tbaa !33
  %55 = load i32, ptr %26, align 4, !dbg !48, !tbaa !33
  %56 = icmp sgt i32 %54, %55, !dbg !49
  br i1 %56, label %68, label %57, !dbg !50

57:                                               ; preds = %49
  %58 = getelementptr inbounds nuw [257 x i32], ptr %52, i64 0, i64 %23, !dbg !51
  %59 = load i32, ptr %58, align 4, !dbg !51, !tbaa !33
  %60 = icmp sgt i32 %59, %55, !dbg !52
  br i1 %60, label %61, label %68, !dbg !50

61:                                               ; preds = %57
  %62 = getelementptr inbounds nuw i8, ptr %51, i64 4, !dbg !53
  %63 = getelementptr inbounds nuw [257 x i32], ptr %62, i64 0, i64 %20, !dbg !54
  %64 = load i32, ptr %63, align 4, !dbg !54, !tbaa !33
  %65 = sext i32 %64 to i64, !dbg !54
  %66 = icmp sgt i64 %2, %65, !dbg !55
  br i1 %66, label %67, label %68, !dbg !55

67:                                               ; preds = %61
  store i64 %65, ptr %27, align 8, !dbg !56, !tbaa !27
  br label %68, !dbg !57

68:                                               ; preds = %61, %67, %57, %49
  tail call void @llvm.nvvm.barrier0(), !dbg !58
  br i1 %28, label %69, label %72, !dbg !59

69:                                               ; preds = %68
  %70 = load i64, ptr %24, align 8, !dbg !60, !tbaa !27
  store i64 %70, ptr %19, align 8, !dbg !61, !tbaa !27
  %71 = load i64, ptr %27, align 8, !dbg !62, !tbaa !27
  store i64 %71, ptr %25, align 8, !dbg !63, !tbaa !27
  br label %72, !dbg !64

72:                                               ; preds = %69, %68
  tail call void @llvm.nvvm.barrier0(), !dbg !65
  %73 = add nuw nsw i32 %30, 1, !dbg !66
  %74 = zext nneg i32 %73 to i64, !dbg !67
  %75 = icmp samesign ugt i64 %0, %74, !dbg !23
  br i1 %75, label %29, label %76, !dbg !24, !llvm.loop !68

76:                                               ; preds = %72, %16
  %77 = phi i64 [ %17, %16 ], [ %20, %72 ], !dbg !25
  %78 = getelementptr inbounds nuw i64, ptr %3, i64 %15, !dbg !71
  %79 = load i64, ptr %78, align 8, !dbg !71, !tbaa !27
  %80 = getelementptr inbounds %struct.knode, ptr %1, i64 %79, !dbg !25
  %81 = getelementptr inbounds nuw i8, ptr %80, i64 1032, !dbg !72
  %82 = getelementptr inbounds nuw [257 x i32], ptr %81, i64 0, i64 %77, !dbg !25
  %83 = load i32, ptr %82, align 4, !dbg !25, !tbaa !33
  %84 = getelementptr inbounds nuw i32, ptr %7, i64 %15, !dbg !73
  %85 = load i32, ptr %84, align 4, !dbg !73, !tbaa !33
  %86 = icmp eq i32 %83, %85, !dbg !74
  br i1 %86, label %87, label %92, !dbg !74

87:                                               ; preds = %76
  %88 = getelementptr inbounds nuw i32, ptr %9, i64 %15
  %89 = getelementptr inbounds nuw i8, ptr %80, i64 4
  %90 = getelementptr inbounds nuw [257 x i32], ptr %89, i64 0, i64 %77
  %91 = load i32, ptr %90, align 4, !dbg !75, !tbaa !33
  store i32 %91, ptr %88, align 4, !dbg !76, !tbaa !33
  br label %92, !dbg !77

92:                                               ; preds = %87, %76
  tail call void @llvm.nvvm.barrier0(), !dbg !78
  %93 = getelementptr inbounds nuw i64, ptr %5, i64 %15, !dbg !79
  %94 = load i64, ptr %93, align 8, !dbg !79, !tbaa !27
  %95 = getelementptr inbounds %struct.knode, ptr %1, i64 %94, !dbg !80
  %96 = getelementptr inbounds nuw i8, ptr %95, i64 1032, !dbg !81
  %97 = getelementptr inbounds nuw [257 x i32], ptr %96, i64 0, i64 %77, !dbg !80
  %98 = load i32, ptr %97, align 4, !dbg !80, !tbaa !33
  %99 = getelementptr inbounds nuw i32, ptr %8, i64 %15, !dbg !82
  %100 = load i32, ptr %99, align 4, !dbg !82, !tbaa !33
  %101 = icmp eq i32 %98, %100, !dbg !83
  br i1 %101, label %102, label %111, !dbg !83

102:                                              ; preds = %92
  %103 = getelementptr inbounds nuw i8, ptr %95, i64 4, !dbg !84
  %104 = getelementptr inbounds nuw [257 x i32], ptr %103, i64 0, i64 %77, !dbg !85
  %105 = load i32, ptr %104, align 4, !dbg !85, !tbaa !33
  %106 = getelementptr inbounds nuw i32, ptr %9, i64 %15, !dbg !86
  %107 = load i32, ptr %106, align 4, !dbg !86, !tbaa !33
  %108 = add i32 %105, 1, !dbg !87
  %109 = sub i32 %108, %107, !dbg !88
  %110 = getelementptr inbounds nuw i32, ptr %10, i64 %15, !dbg !89
  store i32 %109, ptr %110, align 4, !dbg !90, !tbaa !33
  br label %111, !dbg !91

111:                                              ; preds = %102, %92
  ret void, !dbg !92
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
!7 = !DIFile(filename: "kernel/kernel_gpu_cuda_wrapper_2.cu", directory: "/home/john/nvidia/rodinia/cuda/b+tree")
!8 = !{ptr @findRangeK}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "findRangeK", scope: !13, file: !13, line: 6, type: !14, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DIFile(filename: "kernel/./kernel_gpu_cuda_2.cu", directory: "/home/john/nvidia/rodinia/cuda/b+tree")
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 53, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 22, column: 13, scope: !12)
!20 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 23, column: 12, scope: !12)
!23 = !DILocation(line: 27, column: 15, scope: !12)
!24 = !DILocation(line: 27, column: 2, scope: !12)
!25 = !DILocation(line: 56, column: 5, scope: !12)
!26 = !DILocation(line: 29, column: 15, scope: !12)
!27 = !{!28, !28, i64 0}
!28 = !{!"long", !29, i64 0}
!29 = !{!"omnipotent char", !30, i64 0}
!30 = !{!"Simple C++ TBAA"}
!31 = !DILocation(line: 29, column: 7, scope: !12)
!32 = !DILocation(line: 29, column: 32, scope: !12)
!33 = !{!34, !34, i64 0}
!34 = !{!"int", !29, i64 0}
!35 = !DILocation(line: 29, column: 46, scope: !12)
!36 = !DILocation(line: 29, column: 43, scope: !12)
!37 = !DILocation(line: 29, column: 59, scope: !12)
!38 = !DILocation(line: 29, column: 63, scope: !12)
!39 = !DILocation(line: 29, column: 101, scope: !12)
!40 = !DILocation(line: 33, column: 32, scope: !12)
!41 = !DILocation(line: 33, column: 7, scope: !12)
!42 = !DILocation(line: 33, column: 46, scope: !12)
!43 = !DILocation(line: 34, column: 18, scope: !12)
!44 = !DILocation(line: 35, column: 4, scope: !12)
!45 = !DILocation(line: 37, column: 15, scope: !12)
!46 = !DILocation(line: 37, column: 7, scope: !12)
!47 = !DILocation(line: 37, column: 32, scope: !12)
!48 = !DILocation(line: 37, column: 46, scope: !12)
!49 = !DILocation(line: 37, column: 43, scope: !12)
!50 = !DILocation(line: 37, column: 57, scope: !12)
!51 = !DILocation(line: 37, column: 61, scope: !12)
!52 = !DILocation(line: 37, column: 99, scope: !12)
!53 = !DILocation(line: 41, column: 32, scope: !12)
!54 = !DILocation(line: 41, column: 7, scope: !12)
!55 = !DILocation(line: 41, column: 46, scope: !12)
!56 = !DILocation(line: 42, column: 20, scope: !12)
!57 = !DILocation(line: 43, column: 4, scope: !12)
!58 = !DILocation(line: 45, column: 3, scope: !12)
!59 = !DILocation(line: 48, column: 10, scope: !12)
!60 = !DILocation(line: 49, column: 22, scope: !12)
!61 = !DILocation(line: 49, column: 20, scope: !12)
!62 = !DILocation(line: 50, column: 22, scope: !12)
!63 = !DILocation(line: 50, column: 20, scope: !12)
!64 = !DILocation(line: 51, column: 3, scope: !12)
!65 = !DILocation(line: 52, column: 3, scope: !12)
!66 = !DILocation(line: 27, column: 26, scope: !12)
!67 = !DILocation(line: 27, column: 13, scope: !12)
!68 = distinct !{!68, !24, !69, !70}
!69 = !DILocation(line: 53, column: 2, scope: !12)
!70 = !{!"llvm.loop.mustprogress"}
!71 = !DILocation(line: 56, column: 13, scope: !12)
!72 = !DILocation(line: 56, column: 30, scope: !12)
!73 = !DILocation(line: 56, column: 44, scope: !12)
!74 = !DILocation(line: 56, column: 41, scope: !12)
!75 = !DILocation(line: 57, column: 20, scope: !12)
!76 = !DILocation(line: 57, column: 18, scope: !12)
!77 = !DILocation(line: 58, column: 2, scope: !12)
!78 = !DILocation(line: 59, column: 2, scope: !12)
!79 = !DILocation(line: 62, column: 13, scope: !12)
!80 = !DILocation(line: 62, column: 5, scope: !12)
!81 = !DILocation(line: 62, column: 30, scope: !12)
!82 = !DILocation(line: 62, column: 44, scope: !12)
!83 = !DILocation(line: 62, column: 41, scope: !12)
!84 = !DILocation(line: 63, column: 43, scope: !12)
!85 = !DILocation(line: 63, column: 18, scope: !12)
!86 = !DILocation(line: 63, column: 59, scope: !12)
!87 = !DILocation(line: 63, column: 57, scope: !12)
!88 = !DILocation(line: 63, column: 73, scope: !12)
!89 = !DILocation(line: 63, column: 3, scope: !12)
!90 = !DILocation(line: 63, column: 16, scope: !12)
!91 = !DILocation(line: 64, column: 2, scope: !12)
!92 = !DILocation(line: 66, column: 1, scope: !12)
