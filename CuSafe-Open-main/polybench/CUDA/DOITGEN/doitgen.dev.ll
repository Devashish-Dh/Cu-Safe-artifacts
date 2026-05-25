; ModuleID = 'doitgen.cu'
source_filename = "doitgen.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z15doitgen_kernel1PfS_S_i(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, i32 noundef %3) local_unnamed_addr #0 !dbg !13 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !16
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !20
  %7 = mul i32 %5, %6, !dbg !23
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !24
  %9 = add i32 %7, %8, !dbg !27
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !28
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !31
  %12 = mul nuw nsw i32 %10, %11, !dbg !34
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !35
  %14 = add nuw nsw i32 %12, %13, !dbg !38
  %15 = icmp slt i32 %9, 1280, !dbg !39
  %16 = icmp samesign ult i32 %14, 1280
  %17 = and i1 %15, %16, !dbg !40
  br i1 %17, label %18, label %53, !dbg !40

18:                                               ; preds = %4
  %19 = mul nsw i32 %3, 1638400, !dbg !41
  %20 = mul nuw nsw i32 %14, 1280, !dbg !42
  %21 = add nsw i32 %19, %20, !dbg !43
  %22 = add nsw i32 %21, %9, !dbg !44
  %23 = sext i32 %22 to i64, !dbg !45
  %24 = getelementptr inbounds float, ptr %0, i64 %23, !dbg !45
  store float 0.000000e+00, ptr %24, align 4, !dbg !46, !tbaa !47
  br label %25, !dbg !51

25:                                               ; preds = %25, %18
  %26 = phi i32 [ 0, %18 ], [ %51, %25 ]
  %27 = phi float [ 0.000000e+00, %18 ], [ %50, %25 ]
  %28 = add nsw i32 %26, %21, !dbg !52
  %29 = sext i32 %28 to i64, !dbg !53
  %30 = getelementptr inbounds float, ptr %1, i64 %29, !dbg !53
  %31 = load float, ptr %30, align 4, !dbg !53, !tbaa !47
  %32 = mul nuw nsw i32 %26, 1280, !dbg !54
  %33 = add nsw i32 %32, %9, !dbg !55
  %34 = sext i32 %33 to i64, !dbg !56
  %35 = getelementptr inbounds float, ptr %2, i64 %34, !dbg !56
  %36 = load float, ptr %35, align 4, !dbg !56, !tbaa !47
  %37 = fmul contract float %31, %36, !dbg !57
  %38 = fadd contract float %27, %37, !dbg !58
  store float %38, ptr %24, align 4, !dbg !59, !tbaa !47
  %39 = or disjoint i32 %26, 1, !dbg !60
  %40 = add nsw i32 %39, %21, !dbg !52
  %41 = sext i32 %40 to i64, !dbg !53
  %42 = getelementptr inbounds float, ptr %1, i64 %41, !dbg !53
  %43 = load float, ptr %42, align 4, !dbg !53, !tbaa !47
  %44 = mul nuw nsw i32 %39, 1280, !dbg !54
  %45 = add nsw i32 %44, %9, !dbg !55
  %46 = sext i32 %45 to i64, !dbg !56
  %47 = getelementptr inbounds float, ptr %2, i64 %46, !dbg !56
  %48 = load float, ptr %47, align 4, !dbg !56, !tbaa !47
  %49 = fmul contract float %43, %48, !dbg !57
  %50 = fadd contract float %38, %49, !dbg !58
  store float %50, ptr %24, align 4, !dbg !59, !tbaa !47
  %51 = add nuw nsw i32 %26, 2, !dbg !60
  %52 = icmp eq i32 %51, 1280, !dbg !61
  br i1 %52, label %53, label %25, !dbg !51, !llvm.loop !62

53:                                               ; preds = %25, %4
  ret void, !dbg !65
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z15doitgen_kernel2PfS_S_i(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readnone captures(none) %2, i32 noundef %3) local_unnamed_addr #1 !dbg !66 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !67
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !69
  %7 = mul i32 %5, %6, !dbg !71
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !72
  %9 = add i32 %7, %8, !dbg !74
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !75
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !77
  %12 = mul nuw nsw i32 %10, %11, !dbg !79
  %13 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !80
  %14 = add nuw nsw i32 %12, %13, !dbg !82
  %15 = icmp slt i32 %9, 1280, !dbg !83
  %16 = icmp samesign ult i32 %14, 1280
  %17 = and i1 %15, %16, !dbg !84
  br i1 %17, label %18, label %27, !dbg !84

18:                                               ; preds = %4
  %19 = mul nsw i32 %3, 1638400
  %20 = mul nuw nsw i32 %14, 1280
  %21 = add nsw i32 %20, %9
  %22 = add i32 %21, %19
  %23 = sext i32 %22 to i64
  %24 = getelementptr inbounds float, ptr %1, i64 %23
  %25 = getelementptr inbounds float, ptr %0, i64 %23
  %26 = load float, ptr %25, align 4, !dbg !85, !tbaa !47
  store float %26, ptr %24, align 4, !dbg !86, !tbaa !47
  br label %27, !dbg !87

27:                                               ; preds = %18, %4
  ret void, !dbg !88
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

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
!7 = !DIFile(filename: "doitgen.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/DOITGEN")
!8 = !{ptr @_Z15doitgen_kernel1PfS_S_i}
!9 = !{ptr @_Z15doitgen_kernel2PfS_S_i}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "doitgen_kernel1", scope: !7, file: !7, line: 106, type: !14, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 108, column: 11, scope: !13)
!20 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 79, type: !14, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 108, column: 24, scope: !13)
!23 = !DILocation(line: 108, column: 22, scope: !13)
!24 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 108, column: 37, scope: !13)
!27 = !DILocation(line: 108, column: 35, scope: !13)
!28 = !DILocation(line: 67, column: 3, scope: !29, inlinedAt: !30)
!29 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 67, type: !14, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!30 = distinct !DILocation(line: 109, column: 11, scope: !13)
!31 = !DILocation(line: 80, column: 3, scope: !32, inlinedAt: !33)
!32 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 80, type: !14, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!33 = distinct !DILocation(line: 109, column: 24, scope: !13)
!34 = !DILocation(line: 109, column: 22, scope: !13)
!35 = !DILocation(line: 54, column: 3, scope: !36, inlinedAt: !37)
!36 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 54, type: !14, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!37 = distinct !DILocation(line: 109, column: 37, scope: !13)
!38 = !DILocation(line: 109, column: 35, scope: !13)
!39 = !DILocation(line: 111, column: 10, scope: !13)
!40 = !DILocation(line: 111, column: 16, scope: !13)
!41 = !DILocation(line: 113, column: 11, scope: !13)
!42 = !DILocation(line: 113, column: 27, scope: !13)
!43 = !DILocation(line: 113, column: 23, scope: !13)
!44 = !DILocation(line: 113, column: 32, scope: !13)
!45 = !DILocation(line: 113, column: 5, scope: !13)
!46 = !DILocation(line: 113, column: 37, scope: !13)
!47 = !{!48, !48, i64 0}
!48 = !{!"float", !49, i64 0}
!49 = !{!"omnipotent char", !50, i64 0}
!50 = !{!"Simple C++ TBAA"}
!51 = !DILocation(line: 115, column: 5, scope: !13)
!52 = !DILocation(line: 118, column: 36, scope: !13)
!53 = !DILocation(line: 118, column: 11, scope: !13)
!54 = !DILocation(line: 118, column: 48, scope: !13)
!55 = !DILocation(line: 118, column: 53, scope: !13)
!56 = !DILocation(line: 118, column: 43, scope: !13)
!57 = !DILocation(line: 118, column: 41, scope: !13)
!58 = !DILocation(line: 117, column: 43, scope: !13)
!59 = !DILocation(line: 116, column: 39, scope: !13)
!60 = !DILocation(line: 115, column: 30, scope: !13)
!61 = !DILocation(line: 115, column: 23, scope: !13)
!62 = distinct !{!62, !51, !63, !64}
!63 = !DILocation(line: 119, column: 5, scope: !13)
!64 = !{!"llvm.loop.mustprogress"}
!65 = !DILocation(line: 121, column: 1, scope: !13)
!66 = distinct !DISubprogram(name: "doitgen_kernel2", scope: !7, file: !7, line: 123, type: !14, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!67 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !68)
!68 = distinct !DILocation(line: 125, column: 11, scope: !66)
!69 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !70)
!70 = distinct !DILocation(line: 125, column: 24, scope: !66)
!71 = !DILocation(line: 125, column: 22, scope: !66)
!72 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !73)
!73 = distinct !DILocation(line: 125, column: 37, scope: !66)
!74 = !DILocation(line: 125, column: 35, scope: !66)
!75 = !DILocation(line: 67, column: 3, scope: !29, inlinedAt: !76)
!76 = distinct !DILocation(line: 126, column: 11, scope: !66)
!77 = !DILocation(line: 80, column: 3, scope: !32, inlinedAt: !78)
!78 = distinct !DILocation(line: 126, column: 24, scope: !66)
!79 = !DILocation(line: 126, column: 22, scope: !66)
!80 = !DILocation(line: 54, column: 3, scope: !36, inlinedAt: !81)
!81 = distinct !DILocation(line: 126, column: 37, scope: !66)
!82 = !DILocation(line: 126, column: 35, scope: !66)
!83 = !DILocation(line: 128, column: 10, scope: !66)
!84 = !DILocation(line: 128, column: 16, scope: !66)
!85 = !DILocation(line: 129, column: 37, scope: !66)
!86 = !DILocation(line: 129, column: 35, scope: !66)
!87 = !DILocation(line: 130, column: 3, scope: !66)
!88 = !DILocation(line: 131, column: 1, scope: !66)
