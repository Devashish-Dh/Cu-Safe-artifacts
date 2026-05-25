; ModuleID = 'backprop_cuda.cu'
source_filename = "backprop_cuda.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node = internal unnamed_addr addrspace(3) global [16 x float] undef, align 4
@_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z22bpnn_layerforward_CUDAPfS_S_S_ii(ptr noundef readonly captures(none) %0, ptr noundef readnone captures(none) %1, ptr noundef captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #0 !dbg !13 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !17
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !21
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !24
  %10 = add nsw i32 %5, 1, !dbg !27
  %11 = shl nuw nsw i32 %7, 4, !dbg !28
  %12 = add nuw nsw i32 %11, %9, !dbg !29
  %13 = mul i32 %12, %10, !dbg !29
  %14 = add nuw nsw i32 %8, 1, !dbg !30
  %15 = add i32 %14, %10, !dbg !31
  %16 = add i32 %15, %13, !dbg !29
  %17 = icmp eq i32 %8, 0, !dbg !32
  %18 = zext nneg i32 %9 to i64
  br i1 %17, label %19, label %25, !dbg !32

19:                                               ; preds = %6
  %20 = getelementptr inbounds nuw [16 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node to ptr), i64 0, i64 %18
  %21 = zext nneg i32 %12 to i64
  %22 = getelementptr float, ptr %0, i64 %21
  %23 = getelementptr i8, ptr %22, i64 4
  %24 = load float, ptr %23, align 4, !dbg !33, !tbaa !34
  store float %24, ptr %20, align 4, !dbg !38, !tbaa !34
  br label %25, !dbg !39

25:                                               ; preds = %6, %19
  tail call void @llvm.nvvm.barrier0(), !dbg !40
  %26 = sext i32 %16 to i64, !dbg !41
  %27 = getelementptr inbounds float, ptr %2, i64 %26, !dbg !41
  %28 = load float, ptr %27, align 4, !dbg !41, !tbaa !34
  %29 = zext nneg i32 %8 to i64, !dbg !42
  %30 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr), i64 0, i64 %18, i64 %29, !dbg !42
  store float %28, ptr %30, align 4, !dbg !43, !tbaa !34
  tail call void @llvm.nvvm.barrier0(), !dbg !44
  %31 = load float, ptr %30, align 4, !dbg !45, !tbaa !34
  %32 = getelementptr inbounds nuw [16 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE10input_node to ptr), i64 0, i64 %18, !dbg !46
  %33 = load float, ptr %32, align 4, !dbg !46, !tbaa !34
  %34 = fmul contract float %31, %33, !dbg !47
  store float %34, ptr %30, align 4, !dbg !48, !tbaa !34
  tail call void @llvm.nvvm.barrier0(), !dbg !49
  %35 = tail call noundef float @llvm.nvvm.lg2.approx.f(float 1.600000e+01) #5
  %36 = fcmp contract ult float %35, 1.000000e+00, !dbg !50
  br i1 %36, label %39, label %37, !dbg !51

37:                                               ; preds = %25
  %38 = tail call float @llvm.nvvm.lg2.approx.f(float 2.000000e+00) #5
  br label %41, !dbg !51

39:                                               ; preds = %57, %25
  %40 = load float, ptr %30, align 4, !dbg !52, !tbaa !34
  store float %40, ptr %27, align 4, !dbg !53, !tbaa !34
  tail call void @llvm.nvvm.barrier0(), !dbg !54
  br i1 %17, label %61, label %68, !dbg !55

41:                                               ; preds = %37, %57
  %42 = phi float [ 1.000000e+00, %37 ], [ %59, %57 ]
  %43 = phi i32 [ 1, %37 ], [ %58, %57 ]
  %44 = fmul float %42, %38, !dbg !56
  %45 = tail call noundef float @llvm.nvvm.ex2.approx.f(float %44) #5, !dbg !56
  %46 = fptosi float %45 to i32, !dbg !60
  %47 = srem i32 %9, %46, !dbg !61
  %48 = icmp eq i32 %47, 0, !dbg !62
  br i1 %48, label %49, label %57, !dbg !62

49:                                               ; preds = %41
  %50 = load float, ptr %30, align 4, !dbg !63, !tbaa !34
  %51 = sdiv i32 %46, 2, !dbg !64
  %52 = add nsw i32 %51, %9, !dbg !65
  %53 = sext i32 %52 to i64, !dbg !66
  %54 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr), i64 0, i64 %53, i64 %29, !dbg !66
  %55 = load float, ptr %54, align 4, !dbg !66, !tbaa !34
  %56 = fadd contract float %50, %55, !dbg !67
  store float %56, ptr %30, align 4, !dbg !68, !tbaa !34
  br label %57, !dbg !69

57:                                               ; preds = %49, %41
  tail call void @llvm.nvvm.barrier0(), !dbg !70
  %58 = add nuw nsw i32 %43, 1, !dbg !71
  %59 = uitofp nneg i32 %58 to float, !dbg !72
  %60 = fcmp contract ult float %35, %59, !dbg !50
  br i1 %60, label %39, label %41, !dbg !51, !llvm.loop !73

61:                                               ; preds = %39
  %62 = mul nsw i32 %5, %7
  %63 = add nsw i32 %62, %9
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds float, ptr %3, i64 %64
  %66 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ22bpnn_layerforward_CUDAPfS_S_S_iiE13weight_matrix to ptr), i64 0, i64 %29, i64 %18
  %67 = load float, ptr %66, align 4, !dbg !76, !tbaa !34
  store float %67, ptr %65, align 4, !dbg !77, !tbaa !34
  br label %68, !dbg !78

68:                                               ; preds = %61, %39
  ret void, !dbg !79
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z24bpnn_adjust_weights_cudaPfiS_iS_S_(ptr noundef readonly captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, i32 noundef %3, ptr noundef captures(none) %4, ptr noundef captures(none) %5) local_unnamed_addr #2 !dbg !80 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !81
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !83
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !85
  %10 = add nsw i32 %1, 1, !dbg !87
  %11 = shl nuw nsw i32 %7, 4, !dbg !88
  %12 = add nuw nsw i32 %11, %9, !dbg !89
  %13 = mul i32 %12, %10, !dbg !89
  %14 = add nuw nsw i32 %8, 1, !dbg !90
  %15 = add i32 %14, %10, !dbg !91
  %16 = add i32 %15, %13, !dbg !89
  %17 = zext nneg i32 %14 to i64, !dbg !92
  %18 = getelementptr inbounds nuw float, ptr %0, i64 %17, !dbg !92
  %19 = load float, ptr %18, align 4, !dbg !92, !tbaa !34
  %20 = fpext contract float %19 to double, !dbg !92
  %21 = fmul contract double %20, 3.000000e-01, !dbg !93
  %22 = zext nneg i32 %12 to i64, !dbg !94
  %23 = getelementptr float, ptr %2, i64 %22, !dbg !94
  %24 = getelementptr i8, ptr %23, i64 4, !dbg !94
  %25 = load float, ptr %24, align 4, !dbg !94, !tbaa !34
  %26 = fpext contract float %25 to double, !dbg !94
  %27 = fmul contract double %21, %26, !dbg !95
  %28 = sext i32 %16 to i64, !dbg !96
  %29 = getelementptr inbounds float, ptr %5, i64 %28, !dbg !96
  %30 = load float, ptr %29, align 4, !dbg !96, !tbaa !34
  %31 = fpext contract float %30 to double, !dbg !96
  %32 = fmul contract double %31, 3.000000e-01, !dbg !97
  %33 = fadd contract double %27, %32, !dbg !98
  %34 = getelementptr inbounds float, ptr %4, i64 %28, !dbg !99
  %35 = load float, ptr %34, align 4, !dbg !100, !tbaa !34
  %36 = fpext contract float %35 to double, !dbg !100
  %37 = fadd contract double %33, %36, !dbg !100
  %38 = fptrunc contract double %37 to float, !dbg !100
  store float %38, ptr %34, align 4, !dbg !100, !tbaa !34
  %39 = load float, ptr %18, align 4, !dbg !101, !tbaa !34
  %40 = fpext contract float %39 to double, !dbg !101
  %41 = fmul contract double %40, 3.000000e-01, !dbg !102
  %42 = load float, ptr %24, align 4, !dbg !103, !tbaa !34
  %43 = fpext contract float %42 to double, !dbg !103
  %44 = fmul contract double %41, %43, !dbg !104
  %45 = load float, ptr %29, align 4, !dbg !105, !tbaa !34
  %46 = fpext contract float %45 to double, !dbg !105
  %47 = fmul contract double %46, 3.000000e-01, !dbg !106
  %48 = fadd contract double %44, %47, !dbg !107
  %49 = fptrunc contract double %48 to float, !dbg !108
  store float %49, ptr %29, align 4, !dbg !109, !tbaa !34
  tail call void @llvm.nvvm.barrier0(), !dbg !110
  %50 = or i32 %9, %7, !dbg !111
  %51 = icmp eq i32 %50, 0, !dbg !111
  br i1 %51, label %52, label %74, !dbg !111

52:                                               ; preds = %6
  %53 = load float, ptr %18, align 4, !dbg !112, !tbaa !34
  %54 = fpext contract float %53 to double, !dbg !112
  %55 = fmul contract double %54, 3.000000e-01, !dbg !113
  %56 = getelementptr inbounds nuw float, ptr %5, i64 %17, !dbg !114
  %57 = load float, ptr %56, align 4, !dbg !114, !tbaa !34
  %58 = fpext contract float %57 to double, !dbg !114
  %59 = fmul contract double %58, 3.000000e-01, !dbg !115
  %60 = fadd contract double %55, %59, !dbg !116
  %61 = getelementptr inbounds nuw float, ptr %4, i64 %17, !dbg !117
  %62 = load float, ptr %61, align 4, !dbg !118, !tbaa !34
  %63 = fpext contract float %62 to double, !dbg !118
  %64 = fadd contract double %60, %63, !dbg !118
  %65 = fptrunc contract double %64 to float, !dbg !118
  store float %65, ptr %61, align 4, !dbg !118, !tbaa !34
  %66 = load float, ptr %18, align 4, !dbg !119, !tbaa !34
  %67 = fpext contract float %66 to double, !dbg !119
  %68 = fmul contract double %67, 3.000000e-01, !dbg !120
  %69 = load float, ptr %56, align 4, !dbg !121, !tbaa !34
  %70 = fpext contract float %69 to double, !dbg !121
  %71 = fmul contract double %70, 3.000000e-01, !dbg !122
  %72 = fadd contract double %68, %71, !dbg !123
  %73 = fptrunc contract double %72 to float, !dbg !124
  store float %73, ptr %56, align 4, !dbg !125, !tbaa !34
  br label %74, !dbg !126

74:                                               ; preds = %52, %6
  ret void, !dbg !127
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.lg2.approx.f(float) #4

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.f(float) #4

attributes #0 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent nocallback nounwind }
attributes #2 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #5 = { nounwind }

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
!7 = !DIFile(filename: "backprop_cuda.cu", directory: "/home/john/nvidia/rodinia/cuda/backprop")
!8 = !{ptr @_Z22bpnn_layerforward_CUDAPfS_S_S_ii}
!9 = !{ptr @_Z24bpnn_adjust_weights_cudaPfiS_iS_S_}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "bpnn_layerforward_CUDA", scope: !14, file: !14, line: 13, type: !15, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DIFile(filename: "./backprop_cuda_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/backprop")
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 67, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 67, type: !15, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!20 = distinct !DILocation(line: 20, column: 13, scope: !13)
!21 = !DILocation(line: 53, column: 3, scope: !22, inlinedAt: !23)
!22 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!23 = distinct !DILocation(line: 21, column: 13, scope: !13)
!24 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 54, type: !15, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 22, column: 13, scope: !13)
!27 = !DILocation(line: 24, column: 23, scope: !13)
!28 = !DILocation(line: 24, column: 38, scope: !13)
!29 = !DILocation(line: 24, column: 71, scope: !13)
!30 = !DILocation(line: 24, column: 62, scope: !13)
!31 = !DILocation(line: 24, column: 67, scope: !13)
!32 = !DILocation(line: 32, column: 12, scope: !13)
!33 = !DILocation(line: 33, column: 21, scope: !13)
!34 = !{!35, !35, i64 0}
!35 = !{!"float", !36, i64 0}
!36 = !{!"omnipotent char", !37, i64 0}
!37 = !{!"Simple C++ TBAA"}
!38 = !DILocation(line: 33, column: 19, scope: !13)
!39 = !DILocation(line: 33, column: 4, scope: !13)
!40 = !DILocation(line: 35, column: 4, scope: !13)
!41 = !DILocation(line: 37, column: 28, scope: !13)
!42 = !DILocation(line: 37, column: 4, scope: !13)
!43 = !DILocation(line: 37, column: 26, scope: !13)
!44 = !DILocation(line: 39, column: 4, scope: !13)
!45 = !DILocation(line: 41, column: 28, scope: !13)
!46 = !DILocation(line: 41, column: 52, scope: !13)
!47 = !DILocation(line: 41, column: 50, scope: !13)
!48 = !DILocation(line: 41, column: 26, scope: !13)
!49 = !DILocation(line: 43, column: 4, scope: !13)
!50 = !DILocation(line: 45, column: 24, scope: !13)
!51 = !DILocation(line: 45, column: 4, scope: !13)
!52 = !DILocation(line: 58, column: 31, scope: !13)
!53 = !DILocation(line: 58, column: 29, scope: !13)
!54 = !DILocation(line: 72, column: 4, scope: !13)
!55 = !DILocation(line: 74, column: 12, scope: !13)
!56 = !DILocation(line: 508, column: 10, scope: !57, inlinedAt: !59)
!57 = distinct !DISubprogram(name: "__powf", scope: !58, file: !58, line: 507, type: !15, scopeLine: 507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!58 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_device_functions.h", directory: "/home/john")
!59 = distinct !DILocation(line: 47, column: 21, scope: !13)
!60 = !DILocation(line: 47, column: 21, scope: !13)
!61 = !DILocation(line: 49, column: 12, scope: !13)
!62 = !DILocation(line: 49, column: 24, scope: !13)
!63 = !DILocation(line: 50, column: 29, scope: !13)
!64 = !DILocation(line: 50, column: 81, scope: !13)
!65 = !DILocation(line: 50, column: 70, scope: !13)
!66 = !DILocation(line: 50, column: 53, scope: !13)
!67 = !DILocation(line: 50, column: 51, scope: !13)
!68 = !DILocation(line: 50, column: 27, scope: !13)
!69 = !DILocation(line: 50, column: 5, scope: !13)
!70 = !DILocation(line: 52, column: 5, scope: !13)
!71 = !DILocation(line: 45, column: 46, scope: !13)
!72 = !DILocation(line: 45, column: 22, scope: !13)
!73 = distinct !{!73, !51, !74, !75}
!74 = !DILocation(line: 54, column: 4, scope: !13)
!75 = !{!"llvm.loop.mustprogress"}
!76 = !DILocation(line: 75, column: 41, scope: !13)
!77 = !DILocation(line: 75, column: 39, scope: !13)
!78 = !DILocation(line: 76, column: 4, scope: !13)
!79 = !DILocation(line: 78, column: 1, scope: !13)
!80 = distinct !DISubprogram(name: "bpnn_adjust_weights_cuda", scope: !14, file: !14, line: 81, type: !15, scopeLine: 87, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!81 = !DILocation(line: 67, column: 3, scope: !18, inlinedAt: !82)
!82 = distinct !DILocation(line: 90, column: 13, scope: !80)
!83 = !DILocation(line: 53, column: 3, scope: !22, inlinedAt: !84)
!84 = distinct !DILocation(line: 92, column: 13, scope: !80)
!85 = !DILocation(line: 54, column: 3, scope: !25, inlinedAt: !86)
!86 = distinct !DILocation(line: 93, column: 13, scope: !80)
!87 = !DILocation(line: 95, column: 23, scope: !80)
!88 = !DILocation(line: 95, column: 38, scope: !80)
!89 = !DILocation(line: 95, column: 71, scope: !80)
!90 = !DILocation(line: 95, column: 62, scope: !80)
!91 = !DILocation(line: 95, column: 67, scope: !80)
!92 = !DILocation(line: 101, column: 24, scope: !80)
!93 = !DILocation(line: 101, column: 22, scope: !80)
!94 = !DILocation(line: 101, column: 41, scope: !80)
!95 = !DILocation(line: 101, column: 39, scope: !80)
!96 = !DILocation(line: 101, column: 68, scope: !80)
!97 = !DILocation(line: 101, column: 66, scope: !80)
!98 = !DILocation(line: 101, column: 54, scope: !80)
!99 = !DILocation(line: 101, column: 4, scope: !80)
!100 = !DILocation(line: 101, column: 13, scope: !80)
!101 = !DILocation(line: 102, column: 26, scope: !80)
!102 = !DILocation(line: 102, column: 24, scope: !80)
!103 = !DILocation(line: 102, column: 43, scope: !80)
!104 = !DILocation(line: 102, column: 41, scope: !80)
!105 = !DILocation(line: 102, column: 70, scope: !80)
!106 = !DILocation(line: 102, column: 68, scope: !80)
!107 = !DILocation(line: 102, column: 56, scope: !80)
!108 = !DILocation(line: 102, column: 18, scope: !80)
!109 = !DILocation(line: 102, column: 16, scope: !80)
!110 = !DILocation(line: 105, column: 4, scope: !80)
!111 = !DILocation(line: 107, column: 16, scope: !80)
!112 = !DILocation(line: 108, column: 26, scope: !80)
!113 = !DILocation(line: 108, column: 24, scope: !80)
!114 = !DILocation(line: 108, column: 56, scope: !80)
!115 = !DILocation(line: 108, column: 54, scope: !80)
!116 = !DILocation(line: 108, column: 42, scope: !80)
!117 = !DILocation(line: 108, column: 4, scope: !80)
!118 = !DILocation(line: 108, column: 15, scope: !80)
!119 = !DILocation(line: 109, column: 28, scope: !80)
!120 = !DILocation(line: 109, column: 26, scope: !80)
!121 = !DILocation(line: 109, column: 58, scope: !80)
!122 = !DILocation(line: 109, column: 56, scope: !80)
!123 = !DILocation(line: 109, column: 44, scope: !80)
!124 = !DILocation(line: 109, column: 20, scope: !80)
!125 = !DILocation(line: 109, column: 18, scope: !80)
!126 = !DILocation(line: 110, column: 4, scope: !80)
!127 = !DILocation(line: 113, column: 1, scope: !80)
