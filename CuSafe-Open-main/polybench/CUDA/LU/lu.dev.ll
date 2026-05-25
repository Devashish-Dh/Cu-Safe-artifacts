; ModuleID = 'lu.cu'
source_filename = "lu.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z10lu_kernel1iPfi(i32 noundef %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !13 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !16
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !20
  %6 = mul i32 %4, %5, !dbg !23
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !24
  %8 = add i32 %6, %7, !dbg !27
  %9 = icmp sgt i32 %8, %2, !dbg !28
  %10 = icmp slt i32 %8, %0
  %11 = and i1 %10, %9, !dbg !29
  br i1 %11, label %12, label %23, !dbg !29

12:                                               ; preds = %3
  %13 = mul nsw i32 %2, 20481
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds float, ptr %1, i64 %14
  %16 = mul nsw i32 %2, 20480
  %17 = add nsw i32 %16, %8
  %18 = sext i32 %17 to i64
  %19 = getelementptr inbounds float, ptr %1, i64 %18
  %20 = load float, ptr %19, align 4, !dbg !30, !tbaa !31
  %21 = load float, ptr %15, align 4, !dbg !35, !tbaa !31
  %22 = fdiv contract float %20, %21, !dbg !36
  store float %22, ptr %19, align 4, !dbg !37, !tbaa !31
  br label %23, !dbg !38

23:                                               ; preds = %12, %3
  ret void, !dbg !39
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z10lu_kernel2iPfi(i32 noundef %0, ptr noundef captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !40 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !41
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !43
  %6 = mul i32 %4, %5, !dbg !45
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !46
  %8 = add i32 %6, %7, !dbg !48
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !49
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.y(), !dbg !52
  %11 = mul nuw nsw i32 %9, %10, !dbg !55
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !56
  %13 = add nuw nsw i32 %11, %12, !dbg !59
  %14 = icmp sgt i32 %13, %2, !dbg !60
  %15 = icmp sgt i32 %8, %2
  %16 = and i1 %14, %15, !dbg !61
  %17 = icmp slt i32 %13, %0
  %18 = and i1 %17, %16, !dbg !61
  %19 = icmp slt i32 %8, %0
  %20 = and i1 %19, %18, !dbg !61
  br i1 %20, label %21, label %38, !dbg !61

21:                                               ; preds = %3
  %22 = mul nuw nsw i32 %13, 20480, !dbg !62
  %23 = add nsw i32 %22, %8, !dbg !63
  %24 = sext i32 %23 to i64, !dbg !64
  %25 = getelementptr inbounds float, ptr %1, i64 %24, !dbg !64
  %26 = load float, ptr %25, align 4, !dbg !64, !tbaa !31
  %27 = add nsw i32 %2, %22, !dbg !65
  %28 = sext i32 %27 to i64, !dbg !66
  %29 = getelementptr inbounds float, ptr %1, i64 %28, !dbg !66
  %30 = load float, ptr %29, align 4, !dbg !66, !tbaa !31
  %31 = mul nsw i32 %2, 20480, !dbg !67
  %32 = add nsw i32 %31, %8, !dbg !68
  %33 = sext i32 %32 to i64, !dbg !69
  %34 = getelementptr inbounds float, ptr %1, i64 %33, !dbg !69
  %35 = load float, ptr %34, align 4, !dbg !69, !tbaa !31
  %36 = fmul contract float %30, %35, !dbg !70
  %37 = fsub contract float %26, %36, !dbg !71
  store float %37, ptr %25, align 4, !dbg !72, !tbaa !31
  br label %38, !dbg !73

38:                                               ; preds = %21, %3
  ret void, !dbg !74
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
!7 = !DIFile(filename: "lu.cu", directory: "/home/john/nvidia/polybenchGpu/CUDA/LU")
!8 = !{ptr @_Z10lu_kernel1iPfi}
!9 = !{ptr @_Z10lu_kernel2iPfi}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "lu_kernel1", scope: !7, file: !7, line: 84, type: !14, scopeLine: 84, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 85, column: 11, scope: !13)
!20 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 79, type: !14, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 85, column: 24, scope: !13)
!23 = !DILocation(line: 85, column: 22, scope: !13)
!24 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 85, column: 37, scope: !13)
!27 = !DILocation(line: 85, column: 35, scope: !13)
!28 = !DILocation(line: 87, column: 10, scope: !13)
!29 = !DILocation(line: 87, column: 15, scope: !13)
!30 = !DILocation(line: 88, column: 20, scope: !13)
!31 = !{!32, !32, i64 0}
!32 = !{!"float", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !DILocation(line: 88, column: 35, scope: !13)
!36 = !DILocation(line: 88, column: 33, scope: !13)
!37 = !DILocation(line: 88, column: 18, scope: !13)
!38 = !DILocation(line: 89, column: 3, scope: !13)
!39 = !DILocation(line: 90, column: 1, scope: !13)
!40 = distinct !DISubprogram(name: "lu_kernel2", scope: !7, file: !7, line: 92, type: !14, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!41 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !42)
!42 = distinct !DILocation(line: 93, column: 11, scope: !40)
!43 = !DILocation(line: 79, column: 3, scope: !21, inlinedAt: !44)
!44 = distinct !DILocation(line: 93, column: 24, scope: !40)
!45 = !DILocation(line: 93, column: 22, scope: !40)
!46 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !47)
!47 = distinct !DILocation(line: 93, column: 37, scope: !40)
!48 = !DILocation(line: 93, column: 35, scope: !40)
!49 = !DILocation(line: 67, column: 3, scope: !50, inlinedAt: !51)
!50 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 67, type: !14, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!51 = distinct !DILocation(line: 94, column: 11, scope: !40)
!52 = !DILocation(line: 80, column: 3, scope: !53, inlinedAt: !54)
!53 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 80, type: !14, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!54 = distinct !DILocation(line: 94, column: 24, scope: !40)
!55 = !DILocation(line: 94, column: 22, scope: !40)
!56 = !DILocation(line: 54, column: 3, scope: !57, inlinedAt: !58)
!57 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !18, file: !18, line: 54, type: !14, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!58 = distinct !DILocation(line: 94, column: 37, scope: !40)
!59 = !DILocation(line: 94, column: 35, scope: !40)
!60 = !DILocation(line: 96, column: 10, scope: !40)
!61 = !DILocation(line: 96, column: 15, scope: !40)
!62 = !DILocation(line: 97, column: 24, scope: !40)
!63 = !DILocation(line: 97, column: 28, scope: !40)
!64 = !DILocation(line: 97, column: 20, scope: !40)
!65 = !DILocation(line: 97, column: 43, scope: !40)
!66 = !DILocation(line: 97, column: 35, scope: !40)
!67 = !DILocation(line: 97, column: 54, scope: !40)
!68 = !DILocation(line: 97, column: 58, scope: !40)
!69 = !DILocation(line: 97, column: 50, scope: !40)
!70 = !DILocation(line: 97, column: 48, scope: !40)
!71 = !DILocation(line: 97, column: 33, scope: !40)
!72 = !DILocation(line: 97, column: 18, scope: !40)
!73 = !DILocation(line: 98, column: 3, scope: !40)
!74 = !DILocation(line: 99, column: 1, scope: !40)
