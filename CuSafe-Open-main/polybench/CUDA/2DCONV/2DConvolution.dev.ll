; ModuleID = '2DConvolution.cu'
source_filename = "2DConvolution.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z20convolution2D_kerneliiPfS_(i32 noundef %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3) local_unnamed_addr #0 !dbg !12 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %7 = mul i32 %5, %6, !dbg !22
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %9 = add i32 %7, %8, !dbg !26
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !27
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !30
  %12 = mul nuw nsw i32 %10, %11, !dbg !33
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !34
  %14 = add nuw nsw i32 %12, %13, !dbg !37
  %15 = add nsw i32 %0, -1, !dbg !38
  %16 = icmp slt i32 %14, %15, !dbg !39
  br i1 %16, label %17, label %84, !dbg !40

17:                                               ; preds = %4
  %18 = add nsw i32 %1, -1, !dbg !41
  %19 = icmp slt i32 %9, %18, !dbg !42
  %20 = icmp ne i32 %14, 0
  %21 = and i1 %20, %19, !dbg !43
  %22 = icmp sgt i32 %9, 0
  %23 = and i1 %22, %21, !dbg !43
  br i1 %23, label %24, label %84, !dbg !43

24:                                               ; preds = %17
  %25 = mul i32 %14, 40960, !dbg !44
  %26 = add i32 %25, -40960, !dbg !44
  %27 = add nsw i32 %9, -1, !dbg !45
  %28 = add nuw nsw i32 %26, %27, !dbg !46
  %29 = zext nneg i32 %28 to i64, !dbg !47
  %30 = getelementptr inbounds nuw float, ptr %2, i64 %29, !dbg !47
  %31 = load float, ptr %30, align 4, !dbg !47, !tbaa !48
  %32 = fmul contract float %31, 0x3FC99999A0000000, !dbg !52
  %33 = add nuw nsw i32 %26, %9, !dbg !53
  %34 = zext nneg i32 %33 to i64, !dbg !54
  %35 = getelementptr inbounds nuw float, ptr %2, i64 %34, !dbg !54
  %36 = load float, ptr %35, align 4, !dbg !54, !tbaa !48
  %37 = fmul contract float %36, 5.000000e-01, !dbg !55
  %38 = fadd contract float %32, %37, !dbg !56
  %39 = add nuw nsw i32 %9, 1, !dbg !57
  %40 = add nuw nsw i32 %26, %39, !dbg !58
  %41 = zext nneg i32 %40 to i64, !dbg !59
  %42 = getelementptr inbounds nuw float, ptr %2, i64 %41, !dbg !59
  %43 = load float, ptr %42, align 4, !dbg !59, !tbaa !48
  %44 = fmul contract float %43, 0x3FE99999A0000000, !dbg !60
  %45 = fsub contract float %38, %44, !dbg !61
  %46 = add nuw nsw i32 %25, %27, !dbg !62
  %47 = zext nneg i32 %46 to i64, !dbg !63
  %48 = getelementptr inbounds nuw float, ptr %2, i64 %47, !dbg !63
  %49 = load float, ptr %48, align 4, !dbg !63, !tbaa !48
  %50 = fmul contract float %49, 0x3FD3333340000000, !dbg !64
  %51 = fsub contract float %45, %50, !dbg !65
  %52 = add nuw nsw i32 %25, %9, !dbg !66
  %53 = zext nneg i32 %52 to i64, !dbg !67
  %54 = getelementptr inbounds nuw float, ptr %2, i64 %53, !dbg !67
  %55 = load float, ptr %54, align 4, !dbg !67, !tbaa !48
  %56 = fmul contract float %55, 0x3FE3333340000000, !dbg !68
  %57 = fadd contract float %51, %56, !dbg !69
  %58 = add nuw nsw i32 %25, %39, !dbg !70
  %59 = zext nneg i32 %58 to i64, !dbg !71
  %60 = getelementptr inbounds nuw float, ptr %2, i64 %59, !dbg !71
  %61 = load float, ptr %60, align 4, !dbg !71, !tbaa !48
  %62 = fmul contract float %61, 0x3FECCCCCC0000000, !dbg !72
  %63 = fsub contract float %57, %62, !dbg !73
  %64 = add i32 %25, 40960, !dbg !74
  %65 = add nuw nsw i32 %64, %27, !dbg !75
  %66 = zext nneg i32 %65 to i64, !dbg !76
  %67 = getelementptr inbounds nuw float, ptr %2, i64 %66, !dbg !76
  %68 = load float, ptr %67, align 4, !dbg !76, !tbaa !48
  %69 = fmul contract float %68, 0x3FD99999A0000000, !dbg !77
  %70 = fadd contract float %63, %69, !dbg !78
  %71 = add nuw nsw i32 %64, %9, !dbg !79
  %72 = zext nneg i32 %71 to i64, !dbg !80
  %73 = getelementptr inbounds nuw float, ptr %2, i64 %72, !dbg !80
  %74 = load float, ptr %73, align 4, !dbg !80, !tbaa !48
  %75 = fmul contract float %74, 0x3FE6666660000000, !dbg !81
  %76 = fadd contract float %70, %75, !dbg !82
  %77 = add nuw nsw i32 %64, %39, !dbg !83
  %78 = zext nneg i32 %77 to i64, !dbg !84
  %79 = getelementptr inbounds nuw float, ptr %2, i64 %78, !dbg !84
  %80 = load float, ptr %79, align 4, !dbg !84, !tbaa !48
  %81 = fmul contract float %80, 0x3FB99999A0000000, !dbg !85
  %82 = fadd contract float %76, %81, !dbg !86
  %83 = getelementptr inbounds nuw float, ptr %3, i64 %53, !dbg !87
  store float %82, ptr %83, align 4, !dbg !88, !tbaa !48
  br label %84, !dbg !89

84:                                               ; preds = %24, %17, %4
  ret void, !dbg !90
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

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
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
!7 = !DIFile(filename: "2DConvolution.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/2DCONV")
!8 = !{ptr @_Z20convolution2D_kerneliiPfS_}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "convolution2D_kernel", scope: !7, file: !7, line: 99, type: !13, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 101, column: 11, scope: !12)
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 101, column: 24, scope: !12)
!22 = !DILocation(line: 101, column: 22, scope: !12)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 101, column: 37, scope: !12)
!26 = !DILocation(line: 101, column: 35, scope: !12)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 67, type: !13, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 102, column: 11, scope: !12)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 80, type: !13, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 102, column: 24, scope: !12)
!33 = !DILocation(line: 102, column: 22, scope: !12)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 102, column: 37, scope: !12)
!37 = !DILocation(line: 102, column: 35, scope: !12)
!38 = !DILocation(line: 116, column: 19, scope: !12)
!39 = !DILocation(line: 116, column: 10, scope: !12)
!40 = !DILocation(line: 116, column: 24, scope: !12)
!41 = !DILocation(line: 116, column: 39, scope: !12)
!42 = !DILocation(line: 116, column: 30, scope: !12)
!43 = !DILocation(line: 116, column: 44, scope: !12)
!44 = !DILocation(line: 118, column: 25, scope: !12)
!45 = !DILocation(line: 118, column: 35, scope: !12)
!46 = !DILocation(line: 118, column: 30, scope: !12)
!47 = !DILocation(line: 118, column: 15, scope: !12)
!48 = !{!49, !49, i64 0}
!49 = !{!"float", !50, i64 0}
!50 = !{!"omnipotent char", !51, i64 0}
!51 = !{!"Simple C++ TBAA"}
!52 = !DILocation(line: 118, column: 13, scope: !12)
!53 = !DILocation(line: 118, column: 64, scope: !12)
!54 = !DILocation(line: 118, column: 49, scope: !12)
!55 = !DILocation(line: 118, column: 47, scope: !12)
!56 = !DILocation(line: 118, column: 41, scope: !12)
!57 = !DILocation(line: 119, column: 35, scope: !12)
!58 = !DILocation(line: 119, column: 30, scope: !12)
!59 = !DILocation(line: 119, column: 15, scope: !12)
!60 = !DILocation(line: 119, column: 13, scope: !12)
!61 = !DILocation(line: 118, column: 75, scope: !12)
!62 = !DILocation(line: 119, column: 64, scope: !12)
!63 = !DILocation(line: 119, column: 49, scope: !12)
!64 = !DILocation(line: 119, column: 47, scope: !12)
!65 = !DILocation(line: 119, column: 41, scope: !12)
!66 = !DILocation(line: 120, column: 30, scope: !12)
!67 = !DILocation(line: 120, column: 15, scope: !12)
!68 = !DILocation(line: 120, column: 13, scope: !12)
!69 = !DILocation(line: 119, column: 75, scope: !12)
!70 = !DILocation(line: 120, column: 64, scope: !12)
!71 = !DILocation(line: 120, column: 49, scope: !12)
!72 = !DILocation(line: 120, column: 47, scope: !12)
!73 = !DILocation(line: 120, column: 41, scope: !12)
!74 = !DILocation(line: 121, column: 25, scope: !12)
!75 = !DILocation(line: 121, column: 30, scope: !12)
!76 = !DILocation(line: 121, column: 15, scope: !12)
!77 = !DILocation(line: 121, column: 13, scope: !12)
!78 = !DILocation(line: 120, column: 75, scope: !12)
!79 = !DILocation(line: 121, column: 64, scope: !12)
!80 = !DILocation(line: 121, column: 49, scope: !12)
!81 = !DILocation(line: 121, column: 47, scope: !12)
!82 = !DILocation(line: 121, column: 41, scope: !12)
!83 = !DILocation(line: 122, column: 30, scope: !12)
!84 = !DILocation(line: 122, column: 15, scope: !12)
!85 = !DILocation(line: 122, column: 13, scope: !12)
!86 = !DILocation(line: 121, column: 75, scope: !12)
!87 = !DILocation(line: 117, column: 5, scope: !12)
!88 = !DILocation(line: 117, column: 19, scope: !12)
!89 = !DILocation(line: 123, column: 3, scope: !12)
!90 = !DILocation(line: 124, column: 1, scope: !12)
