; ModuleID = 'gaussian.cu'
source_filename = "gaussian.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z4Fan1PfS_ii(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !13 {
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !16
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !20
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !23
  %8 = mul i32 %6, %7, !dbg !26
  %9 = add i32 %8, %5, !dbg !27
  %10 = xor i32 %3, -1, !dbg !28
  %11 = add i32 %2, %10, !dbg !28
  %12 = icmp ult i32 %9, %11, !dbg !29
  br i1 %12, label %13, label %30, !dbg !29

13:                                               ; preds = %4
  %14 = add nuw i32 %9, 1, !dbg !30
  %15 = add i32 %14, %3, !dbg !31
  %16 = mul i32 %15, %2, !dbg !32
  %17 = zext i32 %16 to i64, !dbg !33
  %18 = getelementptr inbounds nuw float, ptr %1, i64 %17, !dbg !33
  %19 = sext i32 %3 to i64, !dbg !34
  %20 = getelementptr inbounds float, ptr %18, i64 %19, !dbg !34
  %21 = load float, ptr %20, align 4, !dbg !35, !tbaa !36
  %22 = mul nsw i32 %3, %2, !dbg !40
  %23 = sext i32 %22 to i64, !dbg !41
  %24 = getelementptr inbounds float, ptr %1, i64 %23, !dbg !41
  %25 = getelementptr inbounds float, ptr %24, i64 %19, !dbg !42
  %26 = load float, ptr %25, align 4, !dbg !43, !tbaa !36
  %27 = fdiv contract float %21, %26, !dbg !44
  %28 = getelementptr inbounds nuw float, ptr %0, i64 %17, !dbg !45
  %29 = getelementptr inbounds float, ptr %28, i64 %19, !dbg !46
  store float %27, ptr %29, align 4, !dbg !47, !tbaa !36
  br label %30, !dbg !48

30:                                               ; preds = %4, %13
  ret void, !dbg !48
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z4Fan2PfS_S_iii(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, ptr noundef captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !49 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !50
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !52
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !54
  %10 = mul i32 %8, %9, !dbg !56
  %11 = add i32 %10, %7, !dbg !57
  %12 = xor i32 %5, -1, !dbg !58
  %13 = add i32 %3, %12, !dbg !58
  %14 = icmp ult i32 %11, %13, !dbg !59
  br i1 %14, label %15, label %55, !dbg !59

15:                                               ; preds = %6
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !60
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !63
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !66
  %19 = mul nuw nsw i32 %17, %18, !dbg !69
  %20 = add nuw nsw i32 %19, %16, !dbg !70
  %21 = sub nsw i32 %3, %5, !dbg !71
  %22 = icmp ult i32 %20, %21, !dbg !72
  br i1 %22, label %23, label %55, !dbg !72

23:                                               ; preds = %15
  %24 = add nuw nsw i32 %11, 1, !dbg !73
  %25 = add nsw i32 %24, %5, !dbg !74
  %26 = mul nsw i32 %25, %3, !dbg !75
  %27 = add nsw i32 %26, %5, !dbg !76
  %28 = sext i32 %27 to i64, !dbg !77
  %29 = getelementptr inbounds float, ptr %0, i64 %28, !dbg !77
  %30 = load float, ptr %29, align 4, !dbg !77, !tbaa !36
  %31 = mul nsw i32 %5, %3, !dbg !78
  %32 = add nsw i32 %5, %20, !dbg !79
  %33 = add nsw i32 %31, %32, !dbg !80
  %34 = sext i32 %33 to i64, !dbg !81
  %35 = getelementptr inbounds float, ptr %1, i64 %34, !dbg !81
  %36 = load float, ptr %35, align 4, !dbg !81, !tbaa !36
  %37 = fmul contract float %30, %36, !dbg !82
  %38 = add nsw i32 %26, %32, !dbg !83
  %39 = sext i32 %38 to i64, !dbg !84
  %40 = getelementptr inbounds float, ptr %1, i64 %39, !dbg !84
  %41 = load float, ptr %40, align 4, !dbg !85, !tbaa !36
  %42 = fsub contract float %41, %37, !dbg !85
  store float %42, ptr %40, align 4, !dbg !85, !tbaa !36
  %43 = icmp eq i32 %20, 0, !dbg !86
  br i1 %43, label %44, label %55, !dbg !86

44:                                               ; preds = %23
  %45 = getelementptr inbounds float, ptr %0, i64 %39, !dbg !87
  %46 = load float, ptr %45, align 4, !dbg !87, !tbaa !36
  %47 = sext i32 %5 to i64, !dbg !88
  %48 = getelementptr inbounds float, ptr %2, i64 %47, !dbg !88
  %49 = load float, ptr %48, align 4, !dbg !88, !tbaa !36
  %50 = fmul contract float %46, %49, !dbg !89
  %51 = sext i32 %25 to i64, !dbg !90
  %52 = getelementptr inbounds float, ptr %2, i64 %51, !dbg !90
  %53 = load float, ptr %52, align 4, !dbg !91, !tbaa !36
  %54 = fsub contract float %53, %50, !dbg !91
  store float %54, ptr %52, align 4, !dbg !91, !tbaa !36
  br label %55, !dbg !92

55:                                               ; preds = %23, %44, %15, %6
  ret void, !dbg !93
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.y() #1

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "gaussian.cu", directory: "/home/john/nvidia/rodinia/cuda/gaussian")
!8 = !{ptr @_Z4Fan1PfS_ii}
!9 = !{ptr @_Z4Fan2PfS_S_iii}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "Fan1", scope: !7, file: !7, line: 309, type: !14, scopeLine: 310, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 53, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 314, column: 5, scope: !13)
!20 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 314, column: 19, scope: !13)
!23 = !DILocation(line: 79, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 79, type: !14, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 314, column: 32, scope: !13)
!26 = !DILocation(line: 314, column: 30, scope: !13)
!27 = !DILocation(line: 314, column: 17, scope: !13)
!28 = !DILocation(line: 314, column: 52, scope: !13)
!29 = !DILocation(line: 314, column: 43, scope: !13)
!30 = !DILocation(line: 315, column: 109, scope: !13)
!31 = !DILocation(line: 315, column: 111, scope: !13)
!32 = !DILocation(line: 315, column: 74, scope: !13)
!33 = !DILocation(line: 315, column: 69, scope: !13)
!34 = !DILocation(line: 315, column: 114, scope: !13)
!35 = !DILocation(line: 315, column: 61, scope: !13)
!36 = !{!37, !37, i64 0}
!37 = !{!"float", !38, i64 0}
!38 = !{!"omnipotent char", !39, i64 0}
!39 = !{!"Simple C++ TBAA"}
!40 = !DILocation(line: 315, column: 133, scope: !13)
!41 = !DILocation(line: 315, column: 128, scope: !13)
!42 = !DILocation(line: 315, column: 135, scope: !13)
!43 = !DILocation(line: 315, column: 120, scope: !13)
!44 = !DILocation(line: 315, column: 118, scope: !13)
!45 = !DILocation(line: 315, column: 10, scope: !13)
!46 = !DILocation(line: 315, column: 55, scope: !13)
!47 = !DILocation(line: 315, column: 59, scope: !13)
!48 = !DILocation(line: 316, column: 1, scope: !13)
!49 = distinct !DISubprogram(name: "Fan2", scope: !7, file: !7, line: 323, type: !14, scopeLine: 324, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!50 = !DILocation(line: 53, column: 3, scope: !17, inlinedAt: !51)
!51 = distinct !DILocation(line: 325, column: 5, scope: !49)
!52 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !53)
!53 = distinct !DILocation(line: 325, column: 19, scope: !49)
!54 = !DILocation(line: 79, column: 3, scope: !24, inlinedAt: !55)
!55 = distinct !DILocation(line: 325, column: 32, scope: !49)
!56 = !DILocation(line: 325, column: 30, scope: !49)
!57 = !DILocation(line: 325, column: 17, scope: !49)
!58 = !DILocation(line: 325, column: 52, scope: !49)
!59 = !DILocation(line: 325, column: 43, scope: !49)
!60 = !DILocation(line: 54, column: 3, scope: !61, inlinedAt: !62)
!61 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 54, type: !14, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!62 = distinct !DILocation(line: 326, column: 5, scope: !49)
!63 = !DILocation(line: 67, column: 3, scope: !64, inlinedAt: !65)
!64 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 67, type: !14, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!65 = distinct !DILocation(line: 326, column: 19, scope: !49)
!66 = !DILocation(line: 80, column: 3, scope: !67, inlinedAt: !68)
!67 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 80, type: !14, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!68 = distinct !DILocation(line: 326, column: 32, scope: !49)
!69 = !DILocation(line: 326, column: 30, scope: !49)
!70 = !DILocation(line: 326, column: 17, scope: !49)
!71 = !DILocation(line: 326, column: 50, scope: !49)
!72 = !DILocation(line: 326, column: 43, scope: !49)
!73 = !DILocation(line: 332, column: 55, scope: !49)
!74 = !DILocation(line: 332, column: 57, scope: !49)
!75 = !DILocation(line: 332, column: 49, scope: !49)
!76 = !DILocation(line: 332, column: 60, scope: !49)
!77 = !DILocation(line: 332, column: 38, scope: !49)
!78 = !DILocation(line: 332, column: 77, scope: !49)
!79 = !DILocation(line: 332, column: 85, scope: !49)
!80 = !DILocation(line: 332, column: 79, scope: !49)
!81 = !DILocation(line: 332, column: 66, scope: !49)
!82 = !DILocation(line: 332, column: 64, scope: !49)
!83 = !DILocation(line: 332, column: 24, scope: !49)
!84 = !DILocation(line: 332, column: 2, scope: !49)
!85 = !DILocation(line: 332, column: 35, scope: !49)
!86 = !DILocation(line: 334, column: 10, scope: !49)
!87 = !DILocation(line: 337, column: 23, scope: !49)
!88 = !DILocation(line: 337, column: 58, scope: !49)
!89 = !DILocation(line: 337, column: 56, scope: !49)
!90 = !DILocation(line: 337, column: 3, scope: !49)
!91 = !DILocation(line: 337, column: 20, scope: !49)
!92 = !DILocation(line: 338, column: 2, scope: !49)
!93 = !DILocation(line: 339, column: 1, scope: !49)
