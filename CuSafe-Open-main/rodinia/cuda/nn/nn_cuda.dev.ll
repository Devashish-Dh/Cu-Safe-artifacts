; ModuleID = 'nn_cuda.cu'
source_filename = "nn_cuda.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.latLong = type { float, float }

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z6euclidP7latLongPfiff(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, float noundef %3, float noundef %4) local_unnamed_addr #0 !dbg !12 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !15
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.nctaid.x(), !dbg !19
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !22
  %9 = mul i32 %7, %8, !dbg !25
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !26
  %11 = add i32 %9, %10, !dbg !29
  %12 = mul i32 %11, %6, !dbg !30
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !31
  %14 = add i32 %12, %13, !dbg !34
  %15 = icmp slt i32 %14, %2, !dbg !35
  br i1 %15, label %16, label %29, !dbg !35

16:                                               ; preds = %5
  %17 = sext i32 %14 to i64, !dbg !36
  %18 = getelementptr inbounds %struct.latLong, ptr %0, i64 %17, !dbg !36
  %19 = getelementptr inbounds float, ptr %1, i64 %17, !dbg !37
  %20 = load float, ptr %18, align 4, !dbg !38, !tbaa !39
  %21 = fsub contract float %3, %20, !dbg !44
  %22 = fmul contract float %21, %21, !dbg !45
  %23 = getelementptr inbounds nuw i8, ptr %18, i64 4, !dbg !46
  %24 = load float, ptr %23, align 4, !dbg !46, !tbaa !47
  %25 = fsub contract float %4, %24, !dbg !48
  %26 = fmul contract float %25, %25, !dbg !49
  %27 = fadd contract float %22, %26, !dbg !50
  %28 = tail call noundef float @llvm.nvvm.sqrt.approx.f(float %27) #3, !dbg !51
  store float %28, ptr %19, align 4, !dbg !58, !tbaa !59
  br label %29, !dbg !60

29:                                               ; preds = %16, %5
  ret void, !dbg !61
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, -2147483648) i32 @llvm.nvvm.read.ptx.sreg.nctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.sqrt.approx.f(float) #2

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #3 = { nounwind }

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
!7 = !DIFile(filename: "nn_cuda.cu", directory: "/home/john/nvidia/rodinia/cuda/nn")
!8 = !{ptr @_Z6euclidP7latLongPfiff}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "euclid", scope: !7, file: !7, line: 67, type: !13, scopeLine: 68, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 79, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 71, column: 18, scope: !12)
!19 = !DILocation(line: 92, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 92, type: !13, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 71, column: 32, scope: !12)
!22 = !DILocation(line: 67, column: 3, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 67, type: !13, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!24 = distinct !DILocation(line: 71, column: 44, scope: !12)
!25 = !DILocation(line: 71, column: 42, scope: !12)
!26 = !DILocation(line: 66, column: 3, scope: !27, inlinedAt: !28)
!27 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!28 = distinct !DILocation(line: 71, column: 57, scope: !12)
!29 = !DILocation(line: 71, column: 55, scope: !12)
!30 = !DILocation(line: 71, column: 29, scope: !12)
!31 = !DILocation(line: 53, column: 3, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!33 = distinct !DILocation(line: 72, column: 18, scope: !12)
!34 = !DILocation(line: 71, column: 69, scope: !12)
!35 = !DILocation(line: 74, column: 16, scope: !12)
!36 = !DILocation(line: 73, column: 34, scope: !12)
!37 = !DILocation(line: 75, column: 31, scope: !12)
!38 = !DILocation(line: 76, column: 41, scope: !12)
!39 = !{!40, !41, i64 0}
!40 = !{!"_ZTS7latLong", !41, i64 0, !41, i64 4}
!41 = !{!"float", !42, i64 0}
!42 = !{!"omnipotent char", !43, i64 0}
!43 = !{!"Simple C++ TBAA"}
!44 = !DILocation(line: 76, column: 30, scope: !12)
!45 = !DILocation(line: 76, column: 46, scope: !12)
!46 = !DILocation(line: 77, column: 41, scope: !12)
!47 = !{!40, !41, i64 4}
!48 = !DILocation(line: 77, column: 30, scope: !12)
!49 = !DILocation(line: 77, column: 46, scope: !12)
!50 = !DILocation(line: 76, column: 69, scope: !12)
!51 = !DILocation(line: 318, column: 44, scope: !52, inlinedAt: !54)
!52 = distinct !DISubprogram(name: "sqrtf", scope: !53, file: !53, line: 318, type: !13, scopeLine: 318, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!53 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!54 = distinct !DILocation(line: 174, column: 43, scope: !55, inlinedAt: !57)
!55 = distinct !DISubprogram(name: "sqrt", scope: !56, file: !56, line: 174, type: !13, scopeLine: 174, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!56 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!57 = distinct !DILocation(line: 76, column: 20, scope: !12)
!58 = !DILocation(line: 76, column: 11, scope: !12)
!59 = !{!41, !41, i64 0}
!60 = !DILocation(line: 78, column: 3, scope: !12)
!61 = !DILocation(line: 79, column: 1, scope: !12)
