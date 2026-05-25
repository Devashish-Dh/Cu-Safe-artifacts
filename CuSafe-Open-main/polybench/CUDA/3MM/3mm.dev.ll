; ModuleID = '3mm.cu'
source_filename = "3mm.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm3_kernel1iiiiiPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7) local_unnamed_addr #0 !dbg !14 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !17
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !21
  %11 = mul i32 %9, %10, !dbg !24
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !25
  %13 = add i32 %11, %12, !dbg !28
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !29
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !32
  %16 = mul nuw nsw i32 %14, %15, !dbg !35
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !36
  %18 = add nuw nsw i32 %16, %17, !dbg !39
  %19 = icmp slt i32 %18, %0, !dbg !40
  %20 = icmp slt i32 %13, %1
  %21 = and i1 %19, %20, !dbg !41
  br i1 %21, label %22, label %79, !dbg !41

22:                                               ; preds = %8
  %23 = shl nsw i32 %18, 12, !dbg !42
  %24 = add nsw i32 %23, %13, !dbg !43
  %25 = sext i32 %24 to i64, !dbg !44
  %26 = getelementptr inbounds float, ptr %7, i64 %25, !dbg !44
  store float 0.000000e+00, ptr %26, align 4, !dbg !45, !tbaa !46
  %27 = icmp sgt i32 %2, 0, !dbg !50
  br i1 %27, label %28, label %79, !dbg !51

28:                                               ; preds = %22
  %29 = and i32 %2, 1, !dbg !51
  %30 = icmp eq i32 %2, 1, !dbg !51
  br i1 %30, label %63, label %31, !dbg !51

31:                                               ; preds = %28
  %32 = and i32 %2, 2147483646, !dbg !51
  br label %33, !dbg !51

33:                                               ; preds = %33, %31
  %34 = phi float [ 0.000000e+00, %31 ], [ %59, %33 ], !dbg !52
  %35 = phi i32 [ 0, %31 ], [ %60, %33 ]
  %36 = phi i32 [ 0, %31 ], [ %61, %33 ]
  %37 = add nuw nsw i32 %35, %23, !dbg !52
  %38 = zext nneg i32 %37 to i64, !dbg !53
  %39 = getelementptr inbounds nuw float, ptr %5, i64 %38, !dbg !53
  %40 = load float, ptr %39, align 4, !dbg !53, !tbaa !46
  %41 = shl nsw i32 %35, 12, !dbg !54
  %42 = add nsw i32 %41, %13, !dbg !55
  %43 = sext i32 %42 to i64, !dbg !56
  %44 = getelementptr inbounds float, ptr %6, i64 %43, !dbg !56
  %45 = load float, ptr %44, align 4, !dbg !56, !tbaa !46
  %46 = fmul contract float %40, %45, !dbg !57
  %47 = fadd contract float %34, %46, !dbg !58
  store float %47, ptr %26, align 4, !dbg !58, !tbaa !46
  %48 = or disjoint i32 %35, 1, !dbg !59
  %49 = add nuw nsw i32 %48, %23, !dbg !52
  %50 = zext nneg i32 %49 to i64, !dbg !53
  %51 = getelementptr inbounds nuw float, ptr %5, i64 %50, !dbg !53
  %52 = load float, ptr %51, align 4, !dbg !53, !tbaa !46
  %53 = shl nsw i32 %48, 12, !dbg !54
  %54 = add nsw i32 %53, %13, !dbg !55
  %55 = sext i32 %54 to i64, !dbg !56
  %56 = getelementptr inbounds float, ptr %6, i64 %55, !dbg !56
  %57 = load float, ptr %56, align 4, !dbg !56, !tbaa !46
  %58 = fmul contract float %52, %57, !dbg !57
  %59 = fadd contract float %47, %58, !dbg !58
  store float %59, ptr %26, align 4, !dbg !58, !tbaa !46
  %60 = add nuw nsw i32 %35, 2, !dbg !59
  %61 = add i32 %36, 2, !dbg !51
  %62 = icmp eq i32 %61, %32, !dbg !51
  br i1 %62, label %63, label %33, !dbg !51, !llvm.loop !60

63:                                               ; preds = %33, %28
  %64 = phi float [ 0.000000e+00, %28 ], [ %59, %33 ]
  %65 = phi i32 [ 0, %28 ], [ %60, %33 ]
  %66 = icmp eq i32 %29, 0, !dbg !51
  br i1 %66, label %79, label %67, !dbg !51

67:                                               ; preds = %63
  %68 = add nuw nsw i32 %65, %23, !dbg !52
  %69 = zext nneg i32 %68 to i64, !dbg !53
  %70 = getelementptr inbounds nuw float, ptr %5, i64 %69, !dbg !53
  %71 = load float, ptr %70, align 4, !dbg !53, !tbaa !46
  %72 = shl nsw i32 %65, 12, !dbg !54
  %73 = add nsw i32 %72, %13, !dbg !55
  %74 = sext i32 %73 to i64, !dbg !56
  %75 = getelementptr inbounds float, ptr %6, i64 %74, !dbg !56
  %76 = load float, ptr %75, align 4, !dbg !56, !tbaa !46
  %77 = fmul contract float %71, %76, !dbg !57
  %78 = fadd contract float %64, %77, !dbg !58
  store float %78, ptr %26, align 4, !dbg !58, !tbaa !46
  br label %79, !dbg !63

79:                                               ; preds = %67, %63, %22, %8
  ret void, !dbg !63
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm3_kernel2iiiiiPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7) local_unnamed_addr #0 !dbg !64 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !65
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !67
  %11 = mul i32 %9, %10, !dbg !69
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !70
  %13 = add i32 %11, %12, !dbg !72
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !73
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !75
  %16 = mul nuw nsw i32 %14, %15, !dbg !77
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !78
  %18 = add nuw nsw i32 %16, %17, !dbg !80
  %19 = icmp slt i32 %18, %1, !dbg !81
  %20 = icmp slt i32 %13, %3
  %21 = and i1 %19, %20, !dbg !82
  br i1 %21, label %22, label %79, !dbg !82

22:                                               ; preds = %8
  %23 = shl nsw i32 %18, 12, !dbg !83
  %24 = add nsw i32 %23, %13, !dbg !84
  %25 = sext i32 %24 to i64, !dbg !85
  %26 = getelementptr inbounds float, ptr %7, i64 %25, !dbg !85
  store float 0.000000e+00, ptr %26, align 4, !dbg !86, !tbaa !46
  %27 = icmp sgt i32 %4, 0, !dbg !87
  br i1 %27, label %28, label %79, !dbg !88

28:                                               ; preds = %22
  %29 = and i32 %4, 1, !dbg !88
  %30 = icmp eq i32 %4, 1, !dbg !88
  br i1 %30, label %63, label %31, !dbg !88

31:                                               ; preds = %28
  %32 = and i32 %4, 2147483646, !dbg !88
  br label %33, !dbg !88

33:                                               ; preds = %33, %31
  %34 = phi float [ 0.000000e+00, %31 ], [ %59, %33 ], !dbg !89
  %35 = phi i32 [ 0, %31 ], [ %60, %33 ]
  %36 = phi i32 [ 0, %31 ], [ %61, %33 ]
  %37 = add nuw nsw i32 %35, %23, !dbg !89
  %38 = zext nneg i32 %37 to i64, !dbg !90
  %39 = getelementptr inbounds nuw float, ptr %5, i64 %38, !dbg !90
  %40 = load float, ptr %39, align 4, !dbg !90, !tbaa !46
  %41 = shl nsw i32 %35, 12, !dbg !91
  %42 = add nsw i32 %41, %13, !dbg !92
  %43 = sext i32 %42 to i64, !dbg !93
  %44 = getelementptr inbounds float, ptr %6, i64 %43, !dbg !93
  %45 = load float, ptr %44, align 4, !dbg !93, !tbaa !46
  %46 = fmul contract float %40, %45, !dbg !94
  %47 = fadd contract float %34, %46, !dbg !95
  store float %47, ptr %26, align 4, !dbg !95, !tbaa !46
  %48 = or disjoint i32 %35, 1, !dbg !96
  %49 = add nuw nsw i32 %48, %23, !dbg !89
  %50 = zext nneg i32 %49 to i64, !dbg !90
  %51 = getelementptr inbounds nuw float, ptr %5, i64 %50, !dbg !90
  %52 = load float, ptr %51, align 4, !dbg !90, !tbaa !46
  %53 = shl nsw i32 %48, 12, !dbg !91
  %54 = add nsw i32 %53, %13, !dbg !92
  %55 = sext i32 %54 to i64, !dbg !93
  %56 = getelementptr inbounds float, ptr %6, i64 %55, !dbg !93
  %57 = load float, ptr %56, align 4, !dbg !93, !tbaa !46
  %58 = fmul contract float %52, %57, !dbg !94
  %59 = fadd contract float %47, %58, !dbg !95
  store float %59, ptr %26, align 4, !dbg !95, !tbaa !46
  %60 = add nuw nsw i32 %35, 2, !dbg !96
  %61 = add i32 %36, 2, !dbg !88
  %62 = icmp eq i32 %61, %32, !dbg !88
  br i1 %62, label %63, label %33, !dbg !88, !llvm.loop !97

63:                                               ; preds = %33, %28
  %64 = phi float [ 0.000000e+00, %28 ], [ %59, %33 ]
  %65 = phi i32 [ 0, %28 ], [ %60, %33 ]
  %66 = icmp eq i32 %29, 0, !dbg !88
  br i1 %66, label %79, label %67, !dbg !88

67:                                               ; preds = %63
  %68 = add nuw nsw i32 %65, %23, !dbg !89
  %69 = zext nneg i32 %68 to i64, !dbg !90
  %70 = getelementptr inbounds nuw float, ptr %5, i64 %69, !dbg !90
  %71 = load float, ptr %70, align 4, !dbg !90, !tbaa !46
  %72 = shl nsw i32 %65, 12, !dbg !91
  %73 = add nsw i32 %72, %13, !dbg !92
  %74 = sext i32 %73 to i64, !dbg !93
  %75 = getelementptr inbounds float, ptr %6, i64 %74, !dbg !93
  %76 = load float, ptr %75, align 4, !dbg !93, !tbaa !46
  %77 = fmul contract float %71, %76, !dbg !94
  %78 = fadd contract float %64, %77, !dbg !95
  store float %78, ptr %26, align 4, !dbg !95, !tbaa !46
  br label %79, !dbg !99

79:                                               ; preds = %67, %63, %22, %8
  ret void, !dbg !99
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z11mm3_kernel3iiiiiPfS_S_(i32 noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, ptr noundef readonly captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7) local_unnamed_addr #0 !dbg !100 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !101
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !103
  %11 = mul i32 %9, %10, !dbg !105
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !106
  %13 = add i32 %11, %12, !dbg !108
  %14 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !109
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !111
  %16 = mul nuw nsw i32 %14, %15, !dbg !113
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !114
  %18 = add nuw nsw i32 %16, %17, !dbg !116
  %19 = icmp slt i32 %18, %0, !dbg !117
  %20 = icmp slt i32 %13, %3
  %21 = and i1 %19, %20, !dbg !118
  br i1 %21, label %22, label %79, !dbg !118

22:                                               ; preds = %8
  %23 = shl nsw i32 %18, 12, !dbg !119
  %24 = add nsw i32 %23, %13, !dbg !120
  %25 = sext i32 %24 to i64, !dbg !121
  %26 = getelementptr inbounds float, ptr %7, i64 %25, !dbg !121
  store float 0.000000e+00, ptr %26, align 4, !dbg !122, !tbaa !46
  %27 = icmp sgt i32 %1, 0, !dbg !123
  br i1 %27, label %28, label %79, !dbg !124

28:                                               ; preds = %22
  %29 = and i32 %1, 1, !dbg !124
  %30 = icmp eq i32 %1, 1, !dbg !124
  br i1 %30, label %63, label %31, !dbg !124

31:                                               ; preds = %28
  %32 = and i32 %1, 2147483646, !dbg !124
  br label %33, !dbg !124

33:                                               ; preds = %33, %31
  %34 = phi float [ 0.000000e+00, %31 ], [ %59, %33 ], !dbg !125
  %35 = phi i32 [ 0, %31 ], [ %60, %33 ]
  %36 = phi i32 [ 0, %31 ], [ %61, %33 ]
  %37 = add nuw nsw i32 %35, %23, !dbg !125
  %38 = zext nneg i32 %37 to i64, !dbg !126
  %39 = getelementptr inbounds nuw float, ptr %5, i64 %38, !dbg !126
  %40 = load float, ptr %39, align 4, !dbg !126, !tbaa !46
  %41 = shl nsw i32 %35, 12, !dbg !127
  %42 = add nsw i32 %41, %13, !dbg !128
  %43 = sext i32 %42 to i64, !dbg !129
  %44 = getelementptr inbounds float, ptr %6, i64 %43, !dbg !129
  %45 = load float, ptr %44, align 4, !dbg !129, !tbaa !46
  %46 = fmul contract float %40, %45, !dbg !130
  %47 = fadd contract float %34, %46, !dbg !131
  store float %47, ptr %26, align 4, !dbg !131, !tbaa !46
  %48 = or disjoint i32 %35, 1, !dbg !132
  %49 = add nuw nsw i32 %48, %23, !dbg !125
  %50 = zext nneg i32 %49 to i64, !dbg !126
  %51 = getelementptr inbounds nuw float, ptr %5, i64 %50, !dbg !126
  %52 = load float, ptr %51, align 4, !dbg !126, !tbaa !46
  %53 = shl nsw i32 %48, 12, !dbg !127
  %54 = add nsw i32 %53, %13, !dbg !128
  %55 = sext i32 %54 to i64, !dbg !129
  %56 = getelementptr inbounds float, ptr %6, i64 %55, !dbg !129
  %57 = load float, ptr %56, align 4, !dbg !129, !tbaa !46
  %58 = fmul contract float %52, %57, !dbg !130
  %59 = fadd contract float %47, %58, !dbg !131
  store float %59, ptr %26, align 4, !dbg !131, !tbaa !46
  %60 = add nuw nsw i32 %35, 2, !dbg !132
  %61 = add i32 %36, 2, !dbg !124
  %62 = icmp eq i32 %61, %32, !dbg !124
  br i1 %62, label %63, label %33, !dbg !124, !llvm.loop !133

63:                                               ; preds = %33, %28
  %64 = phi float [ 0.000000e+00, %28 ], [ %59, %33 ]
  %65 = phi i32 [ 0, %28 ], [ %60, %33 ]
  %66 = icmp eq i32 %29, 0, !dbg !124
  br i1 %66, label %79, label %67, !dbg !124

67:                                               ; preds = %63
  %68 = add nuw nsw i32 %65, %23, !dbg !125
  %69 = zext nneg i32 %68 to i64, !dbg !126
  %70 = getelementptr inbounds nuw float, ptr %5, i64 %69, !dbg !126
  %71 = load float, ptr %70, align 4, !dbg !126, !tbaa !46
  %72 = shl nsw i32 %65, 12, !dbg !127
  %73 = add nsw i32 %72, %13, !dbg !128
  %74 = sext i32 %73 to i64, !dbg !129
  %75 = getelementptr inbounds float, ptr %6, i64 %74, !dbg !129
  %76 = load float, ptr %75, align 4, !dbg !129, !tbaa !46
  %77 = fmul contract float %71, %76, !dbg !130
  %78 = fadd contract float %64, %77, !dbg !131
  store float %78, ptr %26, align 4, !dbg !131, !tbaa !46
  br label %79, !dbg !135

79:                                               ; preds = %67, %63, %22, %8
  ret void, !dbg !135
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
!nvvm.annotations = !{!8, !9, !10}
!llvm.ident = !{!11, !12}
!nvvmir.version = !{!13}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "3mm.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/3MM")
!8 = !{ptr @_Z11mm3_kernel1iiiiiPfS_S_}
!9 = !{ptr @_Z11mm3_kernel2iiiiiPfS_S_}
!10 = !{ptr @_Z11mm3_kernel3iiiiiPfS_S_}
!11 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!12 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!13 = !{i32 2, i32 0}
!14 = distinct !DISubprogram(name: "mm3_kernel1", scope: !7, file: !7, line: 91, type: !15, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 66, type: !15, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!20 = distinct !DILocation(line: 93, column: 11, scope: !14)
!21 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 79, type: !15, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!23 = distinct !DILocation(line: 93, column: 24, scope: !14)
!24 = !DILocation(line: 93, column: 22, scope: !14)
!25 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!27 = distinct !DILocation(line: 93, column: 37, scope: !14)
!28 = !DILocation(line: 93, column: 35, scope: !14)
!29 = !DILocation(line: 67, column: 3, scope: !30, inlinedAt: !31)
!30 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 67, type: !15, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!31 = distinct !DILocation(line: 94, column: 11, scope: !14)
!32 = !DILocation(line: 80, column: 3, scope: !33, inlinedAt: !34)
!33 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 80, type: !15, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!34 = distinct !DILocation(line: 94, column: 24, scope: !14)
!35 = !DILocation(line: 94, column: 22, scope: !14)
!36 = !DILocation(line: 54, column: 3, scope: !37, inlinedAt: !38)
!37 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 54, type: !15, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!38 = distinct !DILocation(line: 94, column: 37, scope: !14)
!39 = !DILocation(line: 94, column: 35, scope: !14)
!40 = !DILocation(line: 96, column: 10, scope: !14)
!41 = !DILocation(line: 96, column: 20, scope: !14)
!42 = !DILocation(line: 97, column: 9, scope: !14)
!43 = !DILocation(line: 97, column: 14, scope: !14)
!44 = !DILocation(line: 97, column: 5, scope: !14)
!45 = !DILocation(line: 97, column: 19, scope: !14)
!46 = !{!47, !47, i64 0}
!47 = !{!"float", !48, i64 0}
!48 = !{!"omnipotent char", !49, i64 0}
!49 = !{!"Simple C++ TBAA"}
!50 = !DILocation(line: 99, column: 19, scope: !14)
!51 = !DILocation(line: 99, column: 5, scope: !14)
!52 = !DILocation(line: 100, column: 33, scope: !14)
!53 = !DILocation(line: 100, column: 24, scope: !14)
!54 = !DILocation(line: 100, column: 44, scope: !14)
!55 = !DILocation(line: 100, column: 49, scope: !14)
!56 = !DILocation(line: 100, column: 40, scope: !14)
!57 = !DILocation(line: 100, column: 38, scope: !14)
!58 = !DILocation(line: 100, column: 21, scope: !14)
!59 = !DILocation(line: 99, column: 30, scope: !14)
!60 = distinct !{!60, !51, !61, !62}
!61 = !DILocation(line: 101, column: 5, scope: !14)
!62 = !{!"llvm.loop.mustprogress"}
!63 = !DILocation(line: 103, column: 1, scope: !14)
!64 = distinct !DISubprogram(name: "mm3_kernel2", scope: !7, file: !7, line: 105, type: !15, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!65 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !66)
!66 = distinct !DILocation(line: 107, column: 11, scope: !64)
!67 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !68)
!68 = distinct !DILocation(line: 107, column: 24, scope: !64)
!69 = !DILocation(line: 107, column: 22, scope: !64)
!70 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !71)
!71 = distinct !DILocation(line: 107, column: 37, scope: !64)
!72 = !DILocation(line: 107, column: 35, scope: !64)
!73 = !DILocation(line: 67, column: 3, scope: !30, inlinedAt: !74)
!74 = distinct !DILocation(line: 108, column: 11, scope: !64)
!75 = !DILocation(line: 80, column: 3, scope: !33, inlinedAt: !76)
!76 = distinct !DILocation(line: 108, column: 24, scope: !64)
!77 = !DILocation(line: 108, column: 22, scope: !64)
!78 = !DILocation(line: 54, column: 3, scope: !37, inlinedAt: !79)
!79 = distinct !DILocation(line: 108, column: 37, scope: !64)
!80 = !DILocation(line: 108, column: 35, scope: !64)
!81 = !DILocation(line: 110, column: 10, scope: !64)
!82 = !DILocation(line: 110, column: 20, scope: !64)
!83 = !DILocation(line: 111, column: 9, scope: !64)
!84 = !DILocation(line: 111, column: 14, scope: !64)
!85 = !DILocation(line: 111, column: 5, scope: !64)
!86 = !DILocation(line: 111, column: 19, scope: !64)
!87 = !DILocation(line: 113, column: 19, scope: !64)
!88 = !DILocation(line: 113, column: 5, scope: !64)
!89 = !DILocation(line: 114, column: 33, scope: !64)
!90 = !DILocation(line: 114, column: 24, scope: !64)
!91 = !DILocation(line: 114, column: 44, scope: !64)
!92 = !DILocation(line: 114, column: 49, scope: !64)
!93 = !DILocation(line: 114, column: 40, scope: !64)
!94 = !DILocation(line: 114, column: 38, scope: !64)
!95 = !DILocation(line: 114, column: 21, scope: !64)
!96 = !DILocation(line: 113, column: 30, scope: !64)
!97 = distinct !{!97, !88, !98, !62}
!98 = !DILocation(line: 115, column: 5, scope: !64)
!99 = !DILocation(line: 117, column: 1, scope: !64)
!100 = distinct !DISubprogram(name: "mm3_kernel3", scope: !7, file: !7, line: 119, type: !15, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!101 = !DILocation(line: 66, column: 3, scope: !18, inlinedAt: !102)
!102 = distinct !DILocation(line: 121, column: 11, scope: !100)
!103 = !DILocation(line: 79, column: 3, scope: !22, inlinedAt: !104)
!104 = distinct !DILocation(line: 121, column: 24, scope: !100)
!105 = !DILocation(line: 121, column: 22, scope: !100)
!106 = !DILocation(line: 53, column: 3, scope: !26, inlinedAt: !107)
!107 = distinct !DILocation(line: 121, column: 37, scope: !100)
!108 = !DILocation(line: 121, column: 35, scope: !100)
!109 = !DILocation(line: 67, column: 3, scope: !30, inlinedAt: !110)
!110 = distinct !DILocation(line: 122, column: 11, scope: !100)
!111 = !DILocation(line: 80, column: 3, scope: !33, inlinedAt: !112)
!112 = distinct !DILocation(line: 122, column: 24, scope: !100)
!113 = !DILocation(line: 122, column: 22, scope: !100)
!114 = !DILocation(line: 54, column: 3, scope: !37, inlinedAt: !115)
!115 = distinct !DILocation(line: 122, column: 37, scope: !100)
!116 = !DILocation(line: 122, column: 35, scope: !100)
!117 = !DILocation(line: 124, column: 10, scope: !100)
!118 = !DILocation(line: 124, column: 20, scope: !100)
!119 = !DILocation(line: 125, column: 9, scope: !100)
!120 = !DILocation(line: 125, column: 14, scope: !100)
!121 = !DILocation(line: 125, column: 5, scope: !100)
!122 = !DILocation(line: 125, column: 19, scope: !100)
!123 = !DILocation(line: 127, column: 19, scope: !100)
!124 = !DILocation(line: 127, column: 5, scope: !100)
!125 = !DILocation(line: 128, column: 33, scope: !100)
!126 = !DILocation(line: 128, column: 24, scope: !100)
!127 = !DILocation(line: 128, column: 44, scope: !100)
!128 = !DILocation(line: 128, column: 49, scope: !100)
!129 = !DILocation(line: 128, column: 40, scope: !100)
!130 = !DILocation(line: 128, column: 38, scope: !100)
!131 = !DILocation(line: 128, column: 21, scope: !100)
!132 = !DILocation(line: 127, column: 30, scope: !100)
!133 = distinct !{!133, !124, !134, !62}
!134 = !DILocation(line: 129, column: 5, scope: !100)
!135 = !DILocation(line: 131, column: 1, scope: !100)
