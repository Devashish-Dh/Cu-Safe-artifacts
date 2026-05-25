; ModuleID = '3DConvolution.cu'
source_filename = "3DConvolution.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z20convolution3D_kerneliiiPfS_i(i32 noundef %0, i32 noundef %1, i32 noundef %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4, i32 noundef %5) local_unnamed_addr #0 !dbg !12 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %9 = mul i32 %7, %8, !dbg !22
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %11 = add i32 %9, %10, !dbg !26
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !27
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !30
  %14 = mul nuw nsw i32 %12, %13, !dbg !33
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !34
  %16 = add nuw nsw i32 %14, %15, !dbg !37
  %17 = add nsw i32 %0, -1, !dbg !38
  %18 = icmp slt i32 %5, %17, !dbg !39
  %19 = add nsw i32 %1, -1
  %20 = icmp slt i32 %16, %19
  %21 = select i1 %18, i1 %20, i1 false, !dbg !40
  br i1 %21, label %22, label %119, !dbg !40

22:                                               ; preds = %6
  %23 = add nsw i32 %2, -1, !dbg !41
  %24 = icmp slt i32 %11, %23, !dbg !42
  %25 = icmp sgt i32 %5, 0
  %26 = and i1 %24, %25, !dbg !43
  %27 = icmp ne i32 %16, 0
  %28 = and i1 %27, %26, !dbg !43
  %29 = icmp sgt i32 %11, 0
  %30 = and i1 %29, %28, !dbg !43
  br i1 %30, label %31, label %119, !dbg !43

31:                                               ; preds = %22
  %32 = mul i32 %5, 655360, !dbg !44
  %33 = add i32 %32, -655360, !dbg !44
  %34 = shl i32 %16, 8, !dbg !45
  %35 = add i32 %34, -256, !dbg !45
  %36 = add nuw nsw i32 %33, %35, !dbg !46
  %37 = add nsw i32 %11, -1, !dbg !47
  %38 = add nuw nsw i32 %36, %37, !dbg !48
  %39 = zext nneg i32 %38 to i64, !dbg !49
  %40 = getelementptr inbounds nuw float, ptr %3, i64 %39, !dbg !49
  %41 = load float, ptr %40, align 4, !dbg !49, !tbaa !50
  %42 = fmul contract float %41, 2.000000e+00, !dbg !54
  %43 = add i32 %32, 655360, !dbg !55
  %44 = add nuw nsw i32 %43, %35, !dbg !56
  %45 = add nuw nsw i32 %44, %37, !dbg !57
  %46 = zext nneg i32 %45 to i64, !dbg !58
  %47 = getelementptr inbounds nuw float, ptr %3, i64 %46, !dbg !58
  %48 = load float, ptr %47, align 4, !dbg !58, !tbaa !50
  %49 = fmul contract float %48, 4.000000e+00, !dbg !59
  %50 = fadd contract float %42, %49, !dbg !60
  %51 = fmul contract float %41, 5.000000e+00, !dbg !61
  %52 = fadd contract float %51, %50, !dbg !62
  %53 = fmul contract float %48, 7.000000e+00, !dbg !63
  %54 = fadd contract float %53, %52, !dbg !64
  %55 = fmul contract float %41, 8.000000e+00, !dbg !65
  %56 = fsub contract float %54, %55, !dbg !66
  %57 = fmul contract float %48, 1.000000e+01, !dbg !67
  %58 = fadd contract float %57, %56, !dbg !68
  %59 = add nuw nsw i32 %32, %11, !dbg !69
  %60 = add nuw nsw i32 %59, %35, !dbg !70
  %61 = zext nneg i32 %60 to i64, !dbg !71
  %62 = getelementptr inbounds nuw float, ptr %3, i64 %61, !dbg !71
  %63 = load float, ptr %62, align 4, !dbg !71, !tbaa !50
  %64 = fmul contract float %63, 3.000000e+00, !dbg !72
  %65 = fsub contract float %58, %64, !dbg !73
  %66 = add nuw nsw i32 %59, %34, !dbg !74
  %67 = zext nneg i32 %66 to i64, !dbg !75
  %68 = getelementptr inbounds nuw float, ptr %3, i64 %67, !dbg !75
  %69 = load float, ptr %68, align 4, !dbg !75, !tbaa !50
  %70 = fmul contract float %69, 6.000000e+00, !dbg !76
  %71 = fadd contract float %70, %65, !dbg !77
  %72 = add i32 %34, 256, !dbg !78
  %73 = add nuw nsw i32 %59, %72, !dbg !79
  %74 = zext nneg i32 %73 to i64, !dbg !80
  %75 = getelementptr inbounds nuw float, ptr %3, i64 %74, !dbg !80
  %76 = load float, ptr %75, align 4, !dbg !80, !tbaa !50
  %77 = fmul contract float %76, 9.000000e+00, !dbg !81
  %78 = fsub contract float %71, %77, !dbg !82
  %79 = add nuw nsw i32 %11, 1, !dbg !83
  %80 = add nuw nsw i32 %36, %79, !dbg !84
  %81 = zext nneg i32 %80 to i64, !dbg !85
  %82 = getelementptr inbounds nuw float, ptr %3, i64 %81, !dbg !85
  %83 = load float, ptr %82, align 4, !dbg !85, !tbaa !50
  %84 = fmul contract float %83, 2.000000e+00, !dbg !86
  %85 = fadd contract float %84, %78, !dbg !87
  %86 = add nuw nsw i32 %44, %79, !dbg !88
  %87 = zext nneg i32 %86 to i64, !dbg !89
  %88 = getelementptr inbounds nuw float, ptr %3, i64 %87, !dbg !89
  %89 = load float, ptr %88, align 4, !dbg !89, !tbaa !50
  %90 = fmul contract float %89, 4.000000e+00, !dbg !90
  %91 = fadd contract float %90, %85, !dbg !91
  %92 = add nuw nsw i32 %79, %34, !dbg !92
  %93 = add nuw nsw i32 %92, %33, !dbg !93
  %94 = zext nneg i32 %93 to i64, !dbg !94
  %95 = getelementptr inbounds nuw float, ptr %3, i64 %94, !dbg !94
  %96 = load float, ptr %95, align 4, !dbg !94, !tbaa !50
  %97 = fmul contract float %96, 5.000000e+00, !dbg !95
  %98 = fadd contract float %97, %91, !dbg !96
  %99 = add nuw nsw i32 %92, %43, !dbg !97
  %100 = zext nneg i32 %99 to i64, !dbg !98
  %101 = getelementptr inbounds nuw float, ptr %3, i64 %100, !dbg !98
  %102 = load float, ptr %101, align 4, !dbg !98, !tbaa !50
  %103 = fmul contract float %102, 7.000000e+00, !dbg !99
  %104 = fadd contract float %103, %98, !dbg !100
  %105 = add nuw nsw i32 %72, %79, !dbg !101
  %106 = add nuw nsw i32 %105, %33, !dbg !102
  %107 = zext nneg i32 %106 to i64, !dbg !103
  %108 = getelementptr inbounds nuw float, ptr %3, i64 %107, !dbg !103
  %109 = load float, ptr %108, align 4, !dbg !103, !tbaa !50
  %110 = fmul contract float %109, 8.000000e+00, !dbg !104
  %111 = fsub contract float %104, %110, !dbg !105
  %112 = add nuw nsw i32 %105, %43, !dbg !106
  %113 = zext nneg i32 %112 to i64, !dbg !107
  %114 = getelementptr inbounds nuw float, ptr %3, i64 %113, !dbg !107
  %115 = load float, ptr %114, align 4, !dbg !107, !tbaa !50
  %116 = fmul contract float %115, 1.000000e+01, !dbg !108
  %117 = fadd contract float %116, %111, !dbg !109
  %118 = getelementptr inbounds nuw float, ptr %4, i64 %67, !dbg !110
  store float %117, ptr %118, align 4, !dbg !111, !tbaa !50
  br label %119, !dbg !112

119:                                              ; preds = %31, %22, %6
  ret void, !dbg !113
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
!7 = !DIFile(filename: "3DConvolution.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/3DCONV")
!8 = !{ptr @_Z20convolution3D_kerneliiiPfS_i}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "convolution3D_kernel", scope: !7, file: !7, line: 123, type: !13, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 125, column: 11, scope: !12)
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 125, column: 24, scope: !12)
!22 = !DILocation(line: 125, column: 22, scope: !12)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 125, column: 37, scope: !12)
!26 = !DILocation(line: 125, column: 35, scope: !12)
!27 = !DILocation(line: 67, column: 3, scope: !28, inlinedAt: !29)
!28 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 67, type: !13, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!29 = distinct !DILocation(line: 126, column: 11, scope: !12)
!30 = !DILocation(line: 80, column: 3, scope: !31, inlinedAt: !32)
!31 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 80, type: !13, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = distinct !DILocation(line: 126, column: 24, scope: !12)
!33 = !DILocation(line: 126, column: 22, scope: !12)
!34 = !DILocation(line: 54, column: 3, scope: !35, inlinedAt: !36)
!35 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = distinct !DILocation(line: 126, column: 37, scope: !12)
!37 = !DILocation(line: 126, column: 35, scope: !12)
!38 = !DILocation(line: 140, column: 20, scope: !12)
!39 = !DILocation(line: 140, column: 10, scope: !12)
!40 = !DILocation(line: 140, column: 26, scope: !12)
!41 = !DILocation(line: 140, column: 64, scope: !12)
!42 = !DILocation(line: 140, column: 54, scope: !12)
!43 = !DILocation(line: 140, column: 70, scope: !12)
!44 = !DILocation(line: 143, column: 25, scope: !12)
!45 = !DILocation(line: 143, column: 47, scope: !12)
!46 = !DILocation(line: 143, column: 37, scope: !12)
!47 = !DILocation(line: 143, column: 57, scope: !12)
!48 = !DILocation(line: 143, column: 52, scope: !12)
!49 = !DILocation(line: 143, column: 15, scope: !12)
!50 = !{!51, !51, i64 0}
!51 = !{!"float", !52, i64 0}
!52 = !{!"omnipotent char", !53, i64 0}
!53 = !{!"Simple C++ TBAA"}
!54 = !DILocation(line: 143, column: 13, scope: !12)
!55 = !DILocation(line: 144, column: 25, scope: !12)
!56 = !DILocation(line: 144, column: 37, scope: !12)
!57 = !DILocation(line: 144, column: 52, scope: !12)
!58 = !DILocation(line: 144, column: 15, scope: !12)
!59 = !DILocation(line: 144, column: 13, scope: !12)
!60 = !DILocation(line: 143, column: 63, scope: !12)
!61 = !DILocation(line: 145, column: 13, scope: !12)
!62 = !DILocation(line: 144, column: 63, scope: !12)
!63 = !DILocation(line: 146, column: 13, scope: !12)
!64 = !DILocation(line: 145, column: 63, scope: !12)
!65 = !DILocation(line: 147, column: 13, scope: !12)
!66 = !DILocation(line: 146, column: 63, scope: !12)
!67 = !DILocation(line: 148, column: 13, scope: !12)
!68 = !DILocation(line: 147, column: 63, scope: !12)
!69 = !DILocation(line: 149, column: 37, scope: !12)
!70 = !DILocation(line: 149, column: 52, scope: !12)
!71 = !DILocation(line: 149, column: 15, scope: !12)
!72 = !DILocation(line: 149, column: 13, scope: !12)
!73 = !DILocation(line: 148, column: 63, scope: !12)
!74 = !DILocation(line: 150, column: 52, scope: !12)
!75 = !DILocation(line: 150, column: 15, scope: !12)
!76 = !DILocation(line: 150, column: 13, scope: !12)
!77 = !DILocation(line: 149, column: 63, scope: !12)
!78 = !DILocation(line: 151, column: 47, scope: !12)
!79 = !DILocation(line: 151, column: 52, scope: !12)
!80 = !DILocation(line: 151, column: 15, scope: !12)
!81 = !DILocation(line: 151, column: 13, scope: !12)
!82 = !DILocation(line: 150, column: 63, scope: !12)
!83 = !DILocation(line: 152, column: 57, scope: !12)
!84 = !DILocation(line: 152, column: 52, scope: !12)
!85 = !DILocation(line: 152, column: 15, scope: !12)
!86 = !DILocation(line: 152, column: 13, scope: !12)
!87 = !DILocation(line: 151, column: 63, scope: !12)
!88 = !DILocation(line: 153, column: 52, scope: !12)
!89 = !DILocation(line: 153, column: 15, scope: !12)
!90 = !DILocation(line: 153, column: 13, scope: !12)
!91 = !DILocation(line: 152, column: 63, scope: !12)
!92 = !DILocation(line: 154, column: 37, scope: !12)
!93 = !DILocation(line: 154, column: 52, scope: !12)
!94 = !DILocation(line: 154, column: 15, scope: !12)
!95 = !DILocation(line: 154, column: 13, scope: !12)
!96 = !DILocation(line: 153, column: 63, scope: !12)
!97 = !DILocation(line: 155, column: 52, scope: !12)
!98 = !DILocation(line: 155, column: 15, scope: !12)
!99 = !DILocation(line: 155, column: 13, scope: !12)
!100 = !DILocation(line: 154, column: 63, scope: !12)
!101 = !DILocation(line: 156, column: 37, scope: !12)
!102 = !DILocation(line: 156, column: 52, scope: !12)
!103 = !DILocation(line: 156, column: 15, scope: !12)
!104 = !DILocation(line: 156, column: 13, scope: !12)
!105 = !DILocation(line: 155, column: 63, scope: !12)
!106 = !DILocation(line: 157, column: 52, scope: !12)
!107 = !DILocation(line: 157, column: 15, scope: !12)
!108 = !DILocation(line: 157, column: 13, scope: !12)
!109 = !DILocation(line: 156, column: 63, scope: !12)
!110 = !DILocation(line: 142, column: 5, scope: !12)
!111 = !DILocation(line: 142, column: 35, scope: !12)
!112 = !DILocation(line: 158, column: 3, scope: !12)
!113 = !DILocation(line: 159, column: 1, scope: !12)
