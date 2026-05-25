; ModuleID = 'adi.cu'
source_filename = "adi.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel1iPfS_S_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #0 !dbg !17 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !20
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !24
  %7 = mul i32 %5, %6, !dbg !27
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !28
  %9 = add i32 %7, %8, !dbg !31
  %10 = icmp slt i32 %9, %0, !dbg !32
  %11 = icmp sgt i32 %0, 1
  %12 = and i1 %10, %11, !dbg !33
  br i1 %12, label %13, label %84, !dbg !33

13:                                               ; preds = %4
  %14 = shl nsw i32 %9, 10
  %15 = add i32 %14, -1
  %16 = sext i32 %14 to i64, !dbg !34
  %17 = shl nsw i64 %16, 2, !dbg !34
  %18 = getelementptr i8, ptr %3, i64 %17, !dbg !34
  %19 = add nsw i32 %0, -2, !dbg !34
  %20 = zext i32 %19 to i64, !dbg !34
  %21 = add nsw i64 %16, %20, !dbg !34
  %22 = shl nsw i64 %21, 2, !dbg !34
  %23 = add nsw i64 %22, 8, !dbg !34
  %24 = getelementptr i8, ptr %3, i64 %23, !dbg !34
  %25 = getelementptr i8, ptr %2, i64 %17, !dbg !34
  %26 = getelementptr i8, ptr %2, i64 %23, !dbg !34
  %27 = icmp ult ptr %18, %26, !dbg !34
  %28 = icmp ult ptr %25, %24, !dbg !34
  %29 = and i1 %27, %28, !dbg !34
  br i1 %29, label %30, label %56, !dbg !34

30:                                               ; preds = %13, %30
  %31 = phi i32 [ %54, %30 ], [ 1, %13 ]
  %32 = add nsw i32 %31, %14, !dbg !35
  %33 = sext i32 %32 to i64, !dbg !36
  %34 = getelementptr inbounds float, ptr %3, i64 %33, !dbg !36
  %35 = load float, ptr %34, align 4, !dbg !36, !tbaa !37
  %36 = add i32 %15, %31, !dbg !41
  %37 = sext i32 %36 to i64, !dbg !42
  %38 = getelementptr inbounds float, ptr %3, i64 %37, !dbg !42
  %39 = load float, ptr %38, align 4, !dbg !42, !tbaa !37
  %40 = getelementptr inbounds float, ptr %1, i64 %33, !dbg !43
  %41 = load float, ptr %40, align 4, !dbg !43, !tbaa !37
  %42 = fmul contract float %39, %41, !dbg !44
  %43 = getelementptr inbounds float, ptr %2, i64 %37, !dbg !45
  %44 = load float, ptr %43, align 4, !dbg !45, !tbaa !37
  %45 = fdiv contract float %42, %44, !dbg !46
  %46 = fsub contract float %35, %45, !dbg !47
  store float %46, ptr %34, align 4, !dbg !48, !tbaa !37
  %47 = getelementptr inbounds float, ptr %2, i64 %33, !dbg !49
  %48 = load float, ptr %47, align 4, !dbg !49, !tbaa !37
  %49 = load float, ptr %40, align 4, !dbg !50, !tbaa !37
  %50 = fmul contract float %49, %49, !dbg !51
  %51 = load float, ptr %43, align 4, !dbg !52, !tbaa !37
  %52 = fdiv contract float %50, %51, !dbg !53
  %53 = fsub contract float %48, %52, !dbg !54
  store float %53, ptr %47, align 4, !dbg !55, !tbaa !37
  %54 = add nuw nsw i32 %31, 1, !dbg !56
  %55 = icmp eq i32 %54, %0, !dbg !57
  br i1 %55, label %84, label %30, !dbg !34, !llvm.loop !58

56:                                               ; preds = %13
  %57 = sext i32 %14 to i64, !dbg !34
  %58 = shl nsw i64 %57, 2, !dbg !34
  %59 = getelementptr i8, ptr %3, i64 %58, !dbg !34
  %60 = load float, ptr %59, align 4
  %61 = getelementptr i8, ptr %2, i64 %58, !dbg !34
  %62 = load float, ptr %61, align 4
  br label %63, !dbg !34

63:                                               ; preds = %56, %63
  %64 = phi float [ %62, %56 ], [ %81, %63 ], !dbg !52
  %65 = phi float [ %60, %56 ], [ %75, %63 ], !dbg !42
  %66 = phi i32 [ 1, %56 ], [ %82, %63 ]
  %67 = add nsw i32 %66, %14, !dbg !35
  %68 = sext i32 %67 to i64, !dbg !36
  %69 = getelementptr inbounds float, ptr %3, i64 %68, !dbg !36
  %70 = load float, ptr %69, align 4, !dbg !36, !tbaa !37
  %71 = getelementptr inbounds float, ptr %1, i64 %68, !dbg !43
  %72 = load float, ptr %71, align 4, !dbg !43, !tbaa !37
  %73 = fmul contract float %65, %72, !dbg !44
  %74 = fdiv contract float %73, %64, !dbg !46
  %75 = fsub contract float %70, %74, !dbg !47
  store float %75, ptr %69, align 4, !dbg !48, !tbaa !37
  %76 = getelementptr inbounds float, ptr %2, i64 %68, !dbg !49
  %77 = load float, ptr %76, align 4, !dbg !49, !tbaa !37
  %78 = load float, ptr %71, align 4, !dbg !50, !tbaa !37
  %79 = fmul contract float %78, %78, !dbg !51
  %80 = fdiv contract float %79, %64, !dbg !53
  %81 = fsub contract float %77, %80, !dbg !54
  store float %81, ptr %76, align 4, !dbg !55, !tbaa !37
  %82 = add nuw nsw i32 %66, 1, !dbg !56
  %83 = icmp eq i32 %82, %0, !dbg !57
  br i1 %83, label %84, label %63, !dbg !34, !llvm.loop !58

84:                                               ; preds = %63, %30, %4
  ret void, !dbg !61
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel2iPfS_S_(i32 noundef %0, ptr noundef readnone captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #1 !dbg !62 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !63
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !65
  %7 = mul i32 %5, %6, !dbg !67
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !68
  %9 = add i32 %7, %8, !dbg !70
  %10 = icmp slt i32 %9, %0, !dbg !71
  br i1 %10, label %11, label %20, !dbg !72

11:                                               ; preds = %4
  %12 = shl nsw i32 %9, 10
  %13 = or disjoint i32 %12, 1023
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds float, ptr %2, i64 %14
  %16 = getelementptr inbounds float, ptr %3, i64 %14
  %17 = load float, ptr %16, align 4, !dbg !73, !tbaa !37
  %18 = load float, ptr %15, align 4, !dbg !74, !tbaa !37
  %19 = fdiv contract float %17, %18, !dbg !75
  store float %19, ptr %16, align 4, !dbg !76, !tbaa !37
  br label %20, !dbg !77

20:                                               ; preds = %11, %4
  ret void, !dbg !78
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel3iPfS_S_(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #0 !dbg !79 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !80
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !82
  %7 = mul i32 %5, %6, !dbg !84
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !85
  %9 = add i32 %7, %8, !dbg !87
  %10 = icmp slt i32 %9, %0, !dbg !88
  %11 = icmp sgt i32 %0, 2
  %12 = and i1 %10, %11, !dbg !88
  br i1 %12, label %13, label %36, !dbg !88

13:                                               ; preds = %4
  %14 = shl nsw i32 %9, 10
  %15 = add nsw i32 %0, -3
  br label %16, !dbg !89

16:                                               ; preds = %13, %16
  %17 = phi i32 [ 0, %13 ], [ %34, %16 ]
  %18 = sub i32 %14, %17, !dbg !90
  %19 = add i32 %18, 1022, !dbg !90
  %20 = sext i32 %19 to i64, !dbg !91
  %21 = getelementptr inbounds float, ptr %3, i64 %20, !dbg !91
  %22 = load float, ptr %21, align 4, !dbg !91, !tbaa !37
  %23 = add i32 %18, 1021, !dbg !92
  %24 = sext i32 %23 to i64, !dbg !93
  %25 = getelementptr inbounds float, ptr %3, i64 %24, !dbg !93
  %26 = load float, ptr %25, align 4, !dbg !93, !tbaa !37
  %27 = getelementptr inbounds float, ptr %1, i64 %24, !dbg !94
  %28 = load float, ptr %27, align 4, !dbg !94, !tbaa !37
  %29 = fmul contract float %26, %28, !dbg !95
  %30 = fsub contract float %22, %29, !dbg !96
  %31 = getelementptr inbounds float, ptr %2, i64 %24, !dbg !97
  %32 = load float, ptr %31, align 4, !dbg !97, !tbaa !37
  %33 = fdiv contract float %30, %32, !dbg !98
  store float %33, ptr %21, align 4, !dbg !99, !tbaa !37
  %34 = add nuw nsw i32 %17, 1, !dbg !100
  %35 = icmp eq i32 %17, %15, !dbg !101
  br i1 %35, label %36, label %16, !dbg !89, !llvm.loop !102

36:                                               ; preds = %16, %4
  ret void, !dbg !104
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel4iPfS_S_i(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef captures(none) %2, ptr noundef captures(none) %3, i32 noundef %4) local_unnamed_addr #1 !dbg !105 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !106
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !108
  %8 = mul i32 %6, %7, !dbg !110
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !111
  %10 = add i32 %8, %9, !dbg !113
  %11 = icmp slt i32 %10, %0, !dbg !114
  br i1 %11, label %12, label %37, !dbg !114

12:                                               ; preds = %5
  %13 = shl nsw i32 %4, 10, !dbg !115
  %14 = add nsw i32 %13, %10, !dbg !116
  %15 = sext i32 %14 to i64, !dbg !117
  %16 = getelementptr inbounds float, ptr %3, i64 %15, !dbg !117
  %17 = load float, ptr %16, align 4, !dbg !117, !tbaa !37
  %18 = add i32 %10, -1024, !dbg !118
  %19 = add i32 %18, %13, !dbg !119
  %20 = sext i32 %19 to i64, !dbg !120
  %21 = getelementptr inbounds float, ptr %3, i64 %20, !dbg !120
  %22 = load float, ptr %21, align 4, !dbg !120, !tbaa !37
  %23 = getelementptr inbounds float, ptr %1, i64 %15, !dbg !121
  %24 = load float, ptr %23, align 4, !dbg !121, !tbaa !37
  %25 = fmul contract float %22, %24, !dbg !122
  %26 = getelementptr inbounds float, ptr %2, i64 %20, !dbg !123
  %27 = load float, ptr %26, align 4, !dbg !123, !tbaa !37
  %28 = fdiv contract float %25, %27, !dbg !124
  %29 = fsub contract float %17, %28, !dbg !125
  store float %29, ptr %16, align 4, !dbg !126, !tbaa !37
  %30 = getelementptr inbounds float, ptr %2, i64 %15, !dbg !127
  %31 = load float, ptr %30, align 4, !dbg !127, !tbaa !37
  %32 = load float, ptr %23, align 4, !dbg !128, !tbaa !37
  %33 = fmul contract float %32, %32, !dbg !129
  %34 = load float, ptr %26, align 4, !dbg !130, !tbaa !37
  %35 = fdiv contract float %33, %34, !dbg !131
  %36 = fsub contract float %31, %35, !dbg !132
  store float %36, ptr %30, align 4, !dbg !133, !tbaa !37
  br label %37, !dbg !134

37:                                               ; preds = %12, %5
  ret void, !dbg !135
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel5iPfS_S_(i32 noundef %0, ptr noundef readnone captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3) local_unnamed_addr #1 !dbg !136 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !137
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !139
  %7 = mul i32 %5, %6, !dbg !141
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !142
  %9 = add i32 %7, %8, !dbg !144
  %10 = icmp slt i32 %9, %0, !dbg !145
  br i1 %10, label %11, label %19, !dbg !145

11:                                               ; preds = %4
  %12 = add nsw i32 %9, 1047552
  %13 = sext i32 %12 to i64
  %14 = getelementptr inbounds float, ptr %2, i64 %13
  %15 = getelementptr inbounds float, ptr %3, i64 %13
  %16 = load float, ptr %15, align 4, !dbg !146, !tbaa !37
  %17 = load float, ptr %14, align 4, !dbg !147, !tbaa !37
  %18 = fdiv contract float %16, %17, !dbg !148
  store float %18, ptr %15, align 4, !dbg !149, !tbaa !37
  br label %19, !dbg !150

19:                                               ; preds = %11, %4
  ret void, !dbg !151
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11adi_kernel6iPfS_S_i(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3, i32 noundef %4) local_unnamed_addr #1 !dbg !152 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !153
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !155
  %8 = mul i32 %6, %7, !dbg !157
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !158
  %10 = add i32 %8, %9, !dbg !160
  %11 = icmp slt i32 %10, %0, !dbg !161
  br i1 %11, label %12, label %30, !dbg !161

12:                                               ; preds = %5
  %13 = shl i32 %4, 10, !dbg !162
  %14 = sub i32 %10, %13, !dbg !163
  %15 = add i32 %14, 1046528, !dbg !163
  %16 = sext i32 %15 to i64, !dbg !164
  %17 = getelementptr inbounds float, ptr %3, i64 %16, !dbg !164
  %18 = load float, ptr %17, align 4, !dbg !164, !tbaa !37
  %19 = add i32 %14, 1045504, !dbg !165
  %20 = sext i32 %19 to i64, !dbg !166
  %21 = getelementptr inbounds float, ptr %3, i64 %20, !dbg !166
  %22 = load float, ptr %21, align 4, !dbg !166, !tbaa !37
  %23 = getelementptr inbounds float, ptr %1, i64 %20, !dbg !167
  %24 = load float, ptr %23, align 4, !dbg !167, !tbaa !37
  %25 = fmul contract float %22, %24, !dbg !168
  %26 = fsub contract float %18, %25, !dbg !169
  %27 = getelementptr inbounds float, ptr %2, i64 %16, !dbg !170
  %28 = load float, ptr %27, align 4, !dbg !170, !tbaa !37
  %29 = fdiv contract float %26, %28, !dbg !171
  store float %29, ptr %17, align 4, !dbg !172, !tbaa !37
  br label %30, !dbg !173

30:                                               ; preds = %12, %5
  ret void, !dbg !174
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10, !11, !12, !13}
!llvm.ident = !{!14, !15}
!nvvmir.version = !{!16}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "adi.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/ADI")
!8 = !{ptr @_Z11adi_kernel1iPfS_S_}
!9 = !{ptr @_Z11adi_kernel2iPfS_S_}
!10 = !{ptr @_Z11adi_kernel3iPfS_S_}
!11 = !{ptr @_Z11adi_kernel4iPfS_S_i}
!12 = !{ptr @_Z11adi_kernel5iPfS_S_}
!13 = !{ptr @_Z11adi_kernel6iPfS_S_i}
!14 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!15 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!16 = !{i32 2, i32 0}
!17 = distinct !DISubprogram(name: "adi_kernel1", scope: !7, file: !7, line: 129, type: !18, scopeLine: 129, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DISubroutineType(types: !19)
!19 = !{}
!20 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !23)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !22, file: !22, line: 66, type: !18, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!23 = distinct !DILocation(line: 130, column: 12, scope: !17)
!24 = !DILocation(line: 79, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !22, file: !22, line: 79, type: !18, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 130, column: 25, scope: !17)
!27 = !DILocation(line: 130, column: 23, scope: !17)
!28 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !22, file: !22, line: 53, type: !18, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!30 = distinct !DILocation(line: 130, column: 38, scope: !17)
!31 = !DILocation(line: 130, column: 36, scope: !17)
!32 = !DILocation(line: 132, column: 11, scope: !17)
!33 = !DILocation(line: 132, column: 7, scope: !17)
!34 = !DILocation(line: 133, column: 5, scope: !17)
!35 = !DILocation(line: 134, column: 33, scope: !17)
!36 = !DILocation(line: 134, column: 24, scope: !17)
!37 = !{!38, !38, i64 0}
!38 = !{!"float", !39, i64 0}
!39 = !{!"omnipotent char", !40, i64 0}
!40 = !{!"Simple C++ TBAA"}
!41 = !DILocation(line: 134, column: 50, scope: !17)
!42 = !DILocation(line: 134, column: 41, scope: !17)
!43 = !DILocation(line: 134, column: 64, scope: !17)
!44 = !DILocation(line: 134, column: 62, scope: !17)
!45 = !DILocation(line: 135, column: 45, scope: !17)
!46 = !DILocation(line: 134, column: 79, scope: !17)
!47 = !DILocation(line: 134, column: 39, scope: !17)
!48 = !DILocation(line: 134, column: 22, scope: !17)
!49 = !DILocation(line: 136, column: 24, scope: !17)
!50 = !DILocation(line: 137, column: 24, scope: !17)
!51 = !DILocation(line: 137, column: 39, scope: !17)
!52 = !DILocation(line: 137, column: 58, scope: !17)
!53 = !DILocation(line: 137, column: 56, scope: !17)
!54 = !DILocation(line: 136, column: 39, scope: !17)
!55 = !DILocation(line: 136, column: 22, scope: !17)
!56 = !DILocation(line: 133, column: 36, scope: !17)
!57 = !DILocation(line: 133, column: 25, scope: !17)
!58 = distinct !{!58, !34, !59, !60}
!59 = !DILocation(line: 138, column: 5, scope: !17)
!60 = !{!"llvm.loop.mustprogress"}
!61 = !DILocation(line: 140, column: 1, scope: !17)
!62 = distinct !DISubprogram(name: "adi_kernel2", scope: !7, file: !7, line: 142, type: !18, scopeLine: 142, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!63 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !64)
!64 = distinct !DILocation(line: 143, column: 12, scope: !62)
!65 = !DILocation(line: 79, column: 3, scope: !25, inlinedAt: !66)
!66 = distinct !DILocation(line: 143, column: 25, scope: !62)
!67 = !DILocation(line: 143, column: 23, scope: !62)
!68 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !69)
!69 = distinct !DILocation(line: 143, column: 38, scope: !62)
!70 = !DILocation(line: 143, column: 36, scope: !62)
!71 = !DILocation(line: 145, column: 11, scope: !62)
!72 = !DILocation(line: 145, column: 7, scope: !62)
!73 = !DILocation(line: 146, column: 27, scope: !62)
!74 = !DILocation(line: 146, column: 49, scope: !62)
!75 = !DILocation(line: 146, column: 47, scope: !62)
!76 = !DILocation(line: 146, column: 25, scope: !62)
!77 = !DILocation(line: 147, column: 3, scope: !62)
!78 = !DILocation(line: 148, column: 1, scope: !62)
!79 = distinct !DISubprogram(name: "adi_kernel3", scope: !7, file: !7, line: 150, type: !18, scopeLine: 150, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!80 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !81)
!81 = distinct !DILocation(line: 151, column: 12, scope: !79)
!82 = !DILocation(line: 79, column: 3, scope: !25, inlinedAt: !83)
!83 = distinct !DILocation(line: 151, column: 25, scope: !79)
!84 = !DILocation(line: 151, column: 23, scope: !79)
!85 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !86)
!86 = distinct !DILocation(line: 151, column: 38, scope: !79)
!87 = !DILocation(line: 151, column: 36, scope: !79)
!88 = !DILocation(line: 153, column: 10, scope: !79)
!89 = !DILocation(line: 154, column: 5, scope: !79)
!90 = !DILocation(line: 156, column: 21, scope: !79)
!91 = !DILocation(line: 156, column: 12, scope: !79)
!92 = !DILocation(line: 157, column: 21, scope: !79)
!93 = !DILocation(line: 157, column: 12, scope: !79)
!94 = !DILocation(line: 157, column: 43, scope: !79)
!95 = !DILocation(line: 157, column: 41, scope: !79)
!96 = !DILocation(line: 156, column: 37, scope: !79)
!97 = !DILocation(line: 158, column: 11, scope: !79)
!98 = !DILocation(line: 157, column: 69, scope: !79)
!99 = !DILocation(line: 155, column: 32, scope: !79)
!100 = !DILocation(line: 154, column: 40, scope: !79)
!101 = !DILocation(line: 154, column: 25, scope: !79)
!102 = distinct !{!102, !89, !103, !60}
!103 = !DILocation(line: 159, column: 5, scope: !79)
!104 = !DILocation(line: 161, column: 1, scope: !79)
!105 = distinct !DISubprogram(name: "adi_kernel4", scope: !7, file: !7, line: 163, type: !18, scopeLine: 164, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!106 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !107)
!107 = distinct !DILocation(line: 165, column: 12, scope: !105)
!108 = !DILocation(line: 79, column: 3, scope: !25, inlinedAt: !109)
!109 = distinct !DILocation(line: 165, column: 25, scope: !105)
!110 = !DILocation(line: 165, column: 23, scope: !105)
!111 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !112)
!112 = distinct !DILocation(line: 165, column: 38, scope: !105)
!113 = !DILocation(line: 165, column: 36, scope: !105)
!114 = !DILocation(line: 167, column: 10, scope: !105)
!115 = !DILocation(line: 168, column: 27, scope: !105)
!116 = !DILocation(line: 168, column: 31, scope: !105)
!117 = !DILocation(line: 168, column: 22, scope: !105)
!118 = !DILocation(line: 168, column: 50, scope: !105)
!119 = !DILocation(line: 168, column: 54, scope: !105)
!120 = !DILocation(line: 168, column: 39, scope: !105)
!121 = !DILocation(line: 168, column: 62, scope: !105)
!122 = !DILocation(line: 168, column: 60, scope: !105)
!123 = !DILocation(line: 169, column: 43, scope: !105)
!124 = !DILocation(line: 168, column: 77, scope: !105)
!125 = !DILocation(line: 168, column: 37, scope: !105)
!126 = !DILocation(line: 168, column: 20, scope: !105)
!127 = !DILocation(line: 171, column: 9, scope: !105)
!128 = !DILocation(line: 171, column: 26, scope: !105)
!129 = !DILocation(line: 171, column: 41, scope: !105)
!130 = !DILocation(line: 171, column: 60, scope: !105)
!131 = !DILocation(line: 171, column: 58, scope: !105)
!132 = !DILocation(line: 171, column: 24, scope: !105)
!133 = !DILocation(line: 170, column: 20, scope: !105)
!134 = !DILocation(line: 172, column: 3, scope: !105)
!135 = !DILocation(line: 173, column: 1, scope: !105)
!136 = distinct !DISubprogram(name: "adi_kernel5", scope: !7, file: !7, line: 175, type: !18, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!137 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !138)
!138 = distinct !DILocation(line: 176, column: 12, scope: !136)
!139 = !DILocation(line: 79, column: 3, scope: !25, inlinedAt: !140)
!140 = distinct !DILocation(line: 176, column: 25, scope: !136)
!141 = !DILocation(line: 176, column: 23, scope: !136)
!142 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !143)
!143 = distinct !DILocation(line: 176, column: 38, scope: !136)
!144 = !DILocation(line: 176, column: 36, scope: !136)
!145 = !DILocation(line: 178, column: 10, scope: !136)
!146 = !DILocation(line: 179, column: 27, scope: !136)
!147 = !DILocation(line: 179, column: 49, scope: !136)
!148 = !DILocation(line: 179, column: 47, scope: !136)
!149 = !DILocation(line: 179, column: 25, scope: !136)
!150 = !DILocation(line: 180, column: 3, scope: !136)
!151 = !DILocation(line: 181, column: 1, scope: !136)
!152 = distinct !DISubprogram(name: "adi_kernel6", scope: !7, file: !7, line: 183, type: !18, scopeLine: 184, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!153 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !154)
!154 = distinct !DILocation(line: 185, column: 12, scope: !152)
!155 = !DILocation(line: 79, column: 3, scope: !25, inlinedAt: !156)
!156 = distinct !DILocation(line: 185, column: 25, scope: !152)
!157 = !DILocation(line: 185, column: 23, scope: !152)
!158 = !DILocation(line: 53, column: 3, scope: !29, inlinedAt: !159)
!159 = distinct !DILocation(line: 185, column: 38, scope: !152)
!160 = !DILocation(line: 185, column: 36, scope: !152)
!161 = !DILocation(line: 187, column: 10, scope: !152)
!162 = !DILocation(line: 189, column: 25, scope: !152)
!163 = !DILocation(line: 189, column: 29, scope: !152)
!164 = !DILocation(line: 189, column: 10, scope: !152)
!165 = !DILocation(line: 190, column: 29, scope: !152)
!166 = !DILocation(line: 190, column: 10, scope: !152)
!167 = !DILocation(line: 190, column: 37, scope: !152)
!168 = !DILocation(line: 190, column: 35, scope: !152)
!169 = !DILocation(line: 189, column: 35, scope: !152)
!170 = !DILocation(line: 191, column: 9, scope: !152)
!171 = !DILocation(line: 190, column: 63, scope: !152)
!172 = !DILocation(line: 188, column: 30, scope: !152)
!173 = !DILocation(line: 192, column: 3, scope: !152)
!174 = !DILocation(line: 193, column: 1, scope: !152)
