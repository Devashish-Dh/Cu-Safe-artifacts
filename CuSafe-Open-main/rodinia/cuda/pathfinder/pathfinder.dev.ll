; ModuleID = 'pathfinder.cu'
source_filename = "pathfinder.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ14dynproc_kerneliPiS_S_iiiiE4prev = internal unnamed_addr addrspace(3) global [256 x i32] undef, align 4
@_ZZ14dynproc_kerneliPiS_S_iiiiE6result = internal unnamed_addr addrspace(3) global [256 x i32] undef, align 4

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z14dynproc_kerneliPiS_S_iiii(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7) local_unnamed_addr #0 !dbg !12 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !19
  %11 = shl nsw i32 %0, 1, !dbg !22
  %12 = sub nsw i32 256, %11, !dbg !23
  %13 = mul nsw i32 %12, %9, !dbg !24
  %14 = sub nsw i32 %13, %7, !dbg !25
  %15 = add nsw i32 %14, 255, !dbg !26
  %16 = add nsw i32 %14, %10, !dbg !27
  %17 = icmp slt i32 %14, 0, !dbg !28
  %18 = sub nsw i32 0, %14, !dbg !29
  %19 = select i1 %17, i32 %18, i32 0, !dbg !29
  %20 = icmp slt i32 %15, %4, !dbg !30
  %21 = xor i32 %14, -1, !dbg !31
  %22 = add i32 %4, %21, !dbg !31
  %23 = select i1 %20, i32 255, i32 %22, !dbg !31
  %24 = add nsw i32 %10, -1, !dbg !32
  %25 = add nuw nsw i32 %10, 1, !dbg !33
  %26 = tail call i32 @llvm.smax.i32(i32 %24, i32 %19), !dbg !34
  %27 = tail call i32 @llvm.smin.i32(i32 %25, i32 %23), !dbg !35
  %28 = icmp sge i32 %10, %19, !dbg !36
  %29 = icmp sle i32 %10, %23, !dbg !36
  %30 = and i1 %28, %29, !dbg !36
  %31 = icmp sgt i32 %16, -1, !dbg !37
  %32 = icmp slt i32 %16, %4, !dbg !37
  %33 = and i1 %31, %32, !dbg !37
  br i1 %33, label %34, label %40, !dbg !37

34:                                               ; preds = %8
  %35 = zext nneg i32 %10 to i64
  %36 = getelementptr inbounds nuw [256 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ14dynproc_kerneliPiS_S_iiiiE4prev to ptr), i64 0, i64 %35
  %37 = zext nneg i32 %16 to i64
  %38 = getelementptr inbounds nuw i32, ptr %2, i64 %37
  %39 = load i32, ptr %38, align 4, !dbg !38, !tbaa !39
  store i32 %39, ptr %36, align 4, !dbg !43, !tbaa !39
  br label %40, !dbg !44

40:                                               ; preds = %34, %8
  tail call void @llvm.nvvm.barrier0(), !dbg !45
  %41 = sub nsw i32 254, %10, !dbg !46
  %42 = icmp sgt i32 %0, 0, !dbg !47
  br i1 %42, label %43, label %78, !dbg !48

43:                                               ; preds = %40
  %44 = sext i32 %26 to i64
  %45 = getelementptr inbounds [256 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ14dynproc_kerneliPiS_S_iiiiE4prev to ptr), i64 0, i64 %44
  %46 = zext nneg i32 %10 to i64
  %47 = getelementptr inbounds nuw [256 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ14dynproc_kerneliPiS_S_iiiiE4prev to ptr), i64 0, i64 %46
  %48 = sext i32 %27 to i64
  %49 = getelementptr inbounds [256 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ14dynproc_kerneliPiS_S_iiiiE4prev to ptr), i64 0, i64 %48
  %50 = getelementptr inbounds nuw [256 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ14dynproc_kerneliPiS_S_iiiiE6result to ptr), i64 0, i64 %46
  %51 = add nsw i32 %0, -1
  br label %52, !dbg !48

52:                                               ; preds = %77, %43
  %53 = phi i32 [ 0, %43 ], [ %54, %77 ]
  %54 = add nuw nsw i32 %53, 1, !dbg !49
  %55 = icmp samesign ugt i32 %10, %53, !dbg !49
  %56 = icmp sle i32 %53, %41, !dbg !49
  %57 = select i1 %55, i1 %56, i1 false, !dbg !49
  %58 = select i1 %57, i1 %30, i1 false, !dbg !49
  br i1 %58, label %59, label %72, !dbg !49

59:                                               ; preds = %52
  %60 = load i32, ptr %45, align 4, !dbg !50, !tbaa !39
  %61 = load i32, ptr %47, align 4, !dbg !51, !tbaa !39
  %62 = load i32, ptr %49, align 4, !dbg !52, !tbaa !39
  %63 = tail call i32 @llvm.smin.i32(i32 %60, i32 %61), !dbg !53
  %64 = tail call i32 @llvm.smin.i32(i32 %63, i32 %62), !dbg !54
  %65 = add nsw i32 %53, %6, !dbg !55
  %66 = mul nsw i32 %65, %4, !dbg !56
  %67 = add nsw i32 %66, %16, !dbg !57
  %68 = sext i32 %67 to i64, !dbg !58
  %69 = getelementptr inbounds i32, ptr %1, i64 %68, !dbg !58
  %70 = load i32, ptr %69, align 4, !dbg !58, !tbaa !39
  %71 = add nsw i32 %64, %70, !dbg !59
  store i32 %71, ptr %50, align 4, !dbg !60, !tbaa !39
  br label %72, !dbg !61

72:                                               ; preds = %59, %52
  tail call void @llvm.nvvm.barrier0(), !dbg !62
  %73 = icmp eq i32 %53, %51, !dbg !63
  br i1 %73, label %78, label %74, !dbg !63

74:                                               ; preds = %72
  br i1 %58, label %75, label %77, !dbg !64

75:                                               ; preds = %74
  %76 = load i32, ptr %50, align 4, !dbg !65, !tbaa !39
  store i32 %76, ptr %47, align 4, !dbg !66, !tbaa !39
  br label %77, !dbg !67

77:                                               ; preds = %75, %74
  tail call void @llvm.nvvm.barrier0(), !dbg !68
  br label %52, !dbg !48

78:                                               ; preds = %72, %40
  %79 = phi i1 [ undef, %40 ], [ %58, %72 ]
  br i1 %79, label %80, label %86, !dbg !69

80:                                               ; preds = %78
  %81 = sext i32 %16 to i64
  %82 = getelementptr inbounds i32, ptr %3, i64 %81
  %83 = zext nneg i32 %10 to i64
  %84 = getelementptr inbounds nuw [256 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ14dynproc_kerneliPiS_S_iiiiE6result to ptr), i64 0, i64 %83
  %85 = load i32, ptr %84, align 4, !dbg !70, !tbaa !39
  store i32 %85, ptr %82, align 4, !dbg !71, !tbaa !39
  br label %86, !dbg !72

86:                                               ; preds = %80, %78
  ret void, !dbg !73
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smin.i32(i32, i32) #3

attributes #0 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent nocallback nounwind }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "pathfinder.cu", directory: "/home/john/nvidia/rodinia/cuda/pathfinder")
!8 = !{ptr @_Z14dynproc_kerneliPiS_S_iiii}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "dynproc_kernel", scope: !7, file: !7, line: 87, type: !13, scopeLine: 96, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 101, column: 11, scope: !12)
!19 = !DILocation(line: 53, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 102, column: 9, scope: !12)
!22 = !DILocation(line: 110, column: 50, scope: !12)
!23 = !DILocation(line: 110, column: 35, scope: !12)
!24 = !DILocation(line: 114, column: 36, scope: !12)
!25 = !DILocation(line: 114, column: 39, scope: !12)
!26 = !DILocation(line: 115, column: 38, scope: !12)
!27 = !DILocation(line: 118, column: 17, scope: !12)
!28 = !DILocation(line: 123, column: 31, scope: !12)
!29 = !DILocation(line: 123, column: 25, scope: !12)
!30 = !DILocation(line: 124, column: 34, scope: !12)
!31 = !DILocation(line: 124, column: 25, scope: !12)
!32 = !DILocation(line: 126, column: 19, scope: !12)
!33 = !DILocation(line: 127, column: 19, scope: !12)
!34 = !DILocation(line: 129, column: 13, scope: !12)
!35 = !DILocation(line: 130, column: 13, scope: !12)
!36 = !DILocation(line: 132, column: 24, scope: !12)
!37 = !DILocation(line: 134, column: 5, scope: !12)
!38 = !DILocation(line: 135, column: 24, scope: !12)
!39 = !{!40, !40, i64 0}
!40 = !{!"int", !41, i64 0}
!41 = !{!"omnipotent char", !42, i64 0}
!42 = !{!"Simple C++ TBAA"}
!43 = !DILocation(line: 135, column: 22, scope: !12)
!44 = !DILocation(line: 136, column: 2, scope: !12)
!45 = !DILocation(line: 137, column: 2, scope: !12)
!46 = !DILocation(line: 139, column: 14, scope: !12)
!47 = !DILocation(line: 139, column: 24, scope: !12)
!48 = !DILocation(line: 139, column: 9, scope: !12)
!49 = !DILocation(line: 141, column: 17, scope: !12)
!50 = !DILocation(line: 144, column: 30, scope: !12)
!51 = !DILocation(line: 145, column: 28, scope: !12)
!52 = !DILocation(line: 146, column: 31, scope: !12)
!53 = !DILocation(line: 147, column: 34, scope: !12)
!54 = !DILocation(line: 148, column: 30, scope: !12)
!55 = !DILocation(line: 149, column: 46, scope: !12)
!56 = !DILocation(line: 149, column: 35, scope: !12)
!57 = !DILocation(line: 149, column: 49, scope: !12)
!58 = !DILocation(line: 150, column: 43, scope: !12)
!59 = !DILocation(line: 150, column: 41, scope: !12)
!60 = !DILocation(line: 150, column: 30, scope: !12)
!61 = !DILocation(line: 152, column: 13, scope: !12)
!62 = !DILocation(line: 153, column: 13, scope: !12)
!63 = !DILocation(line: 154, column: 17, scope: !12)
!64 = !DILocation(line: 156, column: 16, scope: !12)
!65 = !DILocation(line: 157, column: 27, scope: !12)
!66 = !DILocation(line: 157, column: 25, scope: !12)
!67 = !DILocation(line: 157, column: 17, scope: !12)
!68 = !DILocation(line: 158, column: 6, scope: !12)
!69 = !DILocation(line: 164, column: 11, scope: !12)
!70 = !DILocation(line: 165, column: 28, scope: !12)
!71 = !DILocation(line: 165, column: 27, scope: !12)
!72 = !DILocation(line: 166, column: 7, scope: !12)
!73 = !DILocation(line: 167, column: 1, scope: !12)
