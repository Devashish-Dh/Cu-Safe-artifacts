; ModuleID = 'hotspot.cu'
source_filename = "hotspot.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z14calculate_tempiPfS_S_iiiiffffff(i32 noundef %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef writeonly captures(none) %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, float noundef %8, float noundef %9, float noundef %10, float noundef %11, float noundef %12, float noundef %13) local_unnamed_addr #0 !dbg !12 {
  %15 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %16 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !19
  %17 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !22
  %18 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !25
  %19 = fdiv contract float %12, %8, !dbg !28
  %20 = fdiv contract float 1.000000e+00, %9, !dbg !29
  %21 = fdiv contract float 1.000000e+00, %10, !dbg !30
  %22 = fdiv contract float 1.000000e+00, %11, !dbg !31
  %23 = shl nsw i32 %0, 1, !dbg !32
  %24 = sub nsw i32 16, %23, !dbg !33
  %25 = mul nsw i32 %24, %16, !dbg !34
  %26 = sub nsw i32 %25, %7, !dbg !35
  %27 = mul nsw i32 %24, %15, !dbg !36
  %28 = sub nsw i32 %27, %6, !dbg !37
  %29 = add nsw i32 %26, 15, !dbg !38
  %30 = add nsw i32 %28, 15, !dbg !39
  %31 = add nsw i32 %26, %18, !dbg !40
  %32 = add nsw i32 %28, %17, !dbg !41
  %33 = mul nsw i32 %31, %4, !dbg !42
  %34 = add nsw i32 %33, %32, !dbg !43
  %35 = icmp sgt i32 %31, -1, !dbg !44
  br i1 %35, label %36, label %52, !dbg !44

36:                                               ; preds = %14
  %37 = icmp slt i32 %31, %5, !dbg !44
  %38 = icmp sgt i32 %32, -1
  %39 = icmp slt i32 %32, %4
  %40 = and i1 %38, %39, !dbg !45
  %41 = select i1 %37, i1 %40, i1 false, !dbg !45
  br i1 %41, label %42, label %52, !dbg !45

42:                                               ; preds = %36
  %43 = zext nneg i32 %18 to i64
  %44 = zext nneg i32 %17 to i64
  %45 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda to ptr), i64 0, i64 %43, i64 %44
  %46 = sext i32 %34 to i64
  %47 = getelementptr inbounds float, ptr %1, i64 %46
  %48 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %43, i64 %44
  %49 = getelementptr inbounds float, ptr %2, i64 %46
  %50 = load float, ptr %49, align 4, !dbg !46, !tbaa !47
  store float %50, ptr %48, align 4, !dbg !51, !tbaa !47
  %51 = load float, ptr %47, align 4, !dbg !52, !tbaa !47
  store float %51, ptr %45, align 4, !dbg !53, !tbaa !47
  br label %52, !dbg !54

52:                                               ; preds = %42, %36, %14
  tail call void @llvm.nvvm.barrier0(), !dbg !55
  %53 = icmp sgt i32 %0, 0, !dbg !56
  br i1 %53, label %54, label %147, !dbg !57

54:                                               ; preds = %52
  %55 = add nuw nsw i32 %17, 1, !dbg !58
  %56 = icmp slt i32 %30, %4, !dbg !59
  %57 = xor i32 %28, -1, !dbg !60
  %58 = add i32 %4, %57, !dbg !60
  %59 = select i1 %56, i32 15, i32 %58, !dbg !60
  %60 = tail call i32 @llvm.smin.i32(i32 %55, i32 %59), !dbg !61
  %61 = add nsw i32 %17, -1, !dbg !62
  %62 = icmp slt i32 %28, 0, !dbg !63
  %63 = sub nsw i32 0, %28, !dbg !64
  %64 = select i1 %62, i32 %63, i32 0, !dbg !64
  %65 = tail call i32 @llvm.smax.i32(i32 %61, i32 %64), !dbg !65
  %66 = add nuw nsw i32 %18, 1, !dbg !66
  %67 = icmp slt i32 %29, %5, !dbg !67
  %68 = xor i32 %26, -1, !dbg !68
  %69 = add i32 %5, %68, !dbg !68
  %70 = select i1 %67, i32 15, i32 %69, !dbg !68
  %71 = tail call i32 @llvm.smin.i32(i32 %66, i32 %70), !dbg !69
  %72 = add nsw i32 %18, -1, !dbg !70
  %73 = icmp slt i32 %26, 0, !dbg !71
  %74 = sub nsw i32 0, %26, !dbg !72
  %75 = select i1 %73, i32 %74, i32 0, !dbg !72
  %76 = tail call i32 @llvm.smax.i32(i32 %72, i32 %75), !dbg !73
  %77 = icmp slt i32 %17, %64
  %78 = icmp sgt i32 %17, %59
  %79 = icmp slt i32 %18, %75
  %80 = icmp sgt i32 %18, %70
  %81 = zext nneg i32 %18 to i64
  %82 = zext nneg i32 %17 to i64
  %83 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %81, i64 %82
  %84 = fpext contract float %19 to double
  %85 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE13power_on_cuda to ptr), i64 0, i64 %81, i64 %82
  %86 = sext i32 %71 to i64
  %87 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %86, i64 %82
  %88 = sext i32 %76 to i64
  %89 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %88, i64 %82
  %90 = fpext contract float %21 to double
  %91 = sext i32 %60 to i64
  %92 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %81, i64 %91
  %93 = sext i32 %65 to i64
  %94 = getelementptr inbounds [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE12temp_on_cuda to ptr), i64 0, i64 %81, i64 %93
  %95 = fpext contract float %20 to double
  %96 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr), i64 0, i64 %81, i64 %82
  %97 = add nsw i32 %0, -1
  br label %98, !dbg !57

98:                                               ; preds = %146, %54
  %99 = phi i32 [ 0, %54 ], [ %100, %146 ]
  %100 = add nuw nsw i32 %99, 1, !dbg !74
  %101 = icmp samesign ugt i32 %17, %99, !dbg !74
  br i1 %101, label %102, label %140, !dbg !74

102:                                              ; preds = %98
  %103 = sub nsw i32 14, %99, !dbg !74
  %104 = icmp sgt i32 %17, %103, !dbg !74
  %105 = icmp samesign ule i32 %18, %99
  %106 = or i1 %105, %104, !dbg !75
  %107 = icmp sgt i32 %18, %103
  %108 = or i1 %107, %106, !dbg !75
  %109 = select i1 %108, i1 true, i1 %77, !dbg !75
  %110 = select i1 %109, i1 true, i1 %78, !dbg !75
  %111 = select i1 %110, i1 true, i1 %79, !dbg !75
  %112 = select i1 %111, i1 true, i1 %80, !dbg !75
  br i1 %112, label %140, label %113, !dbg !75

113:                                              ; preds = %102
  %114 = load float, ptr %83, align 4, !dbg !76, !tbaa !47
  %115 = fpext contract float %114 to double, !dbg !76
  %116 = load float, ptr %85, align 4, !dbg !77, !tbaa !47
  %117 = fpext contract float %116 to double, !dbg !77
  %118 = load float, ptr %87, align 4, !dbg !78, !tbaa !47
  %119 = load float, ptr %89, align 4, !dbg !79, !tbaa !47
  %120 = fadd contract float %118, %119, !dbg !80
  %121 = fpext contract float %120 to double, !dbg !78
  %122 = fmul contract double %115, 2.000000e+00, !dbg !81
  %123 = fsub contract double %121, %122, !dbg !82
  %124 = fmul contract double %123, %90, !dbg !83
  %125 = fadd contract double %124, %117, !dbg !84
  %126 = load float, ptr %92, align 4, !dbg !85, !tbaa !47
  %127 = load float, ptr %94, align 4, !dbg !86, !tbaa !47
  %128 = fadd contract float %126, %127, !dbg !87
  %129 = fpext contract float %128 to double, !dbg !85
  %130 = fsub contract double %129, %122, !dbg !88
  %131 = fmul contract double %130, %95, !dbg !89
  %132 = fadd contract double %125, %131, !dbg !90
  %133 = fsub contract float 8.000000e+01, %114, !dbg !91
  %134 = fmul contract float %22, %133, !dbg !92
  %135 = fpext contract float %134 to double, !dbg !93
  %136 = fadd contract double %132, %135, !dbg !94
  %137 = fmul contract double %136, %84, !dbg !95
  %138 = fadd contract double %137, %115, !dbg !96
  %139 = fptrunc contract double %138 to float, !dbg !76
  store float %139, ptr %96, align 4, !dbg !97, !tbaa !47
  br label %140, !dbg !98

140:                                              ; preds = %113, %102, %98
  %141 = phi i1 [ true, %113 ], [ false, %102 ], [ false, %98 ]
  tail call void @llvm.nvvm.barrier0(), !dbg !99
  %142 = icmp eq i32 %99, %97, !dbg !100
  br i1 %142, label %147, label %143, !dbg !100

143:                                              ; preds = %140
  br i1 %141, label %144, label %146, !dbg !101

144:                                              ; preds = %143
  %145 = load float, ptr %96, align 4, !dbg !102, !tbaa !47
  store float %145, ptr %83, align 4, !dbg !103, !tbaa !47
  br label %146, !dbg !104

146:                                              ; preds = %144, %143
  tail call void @llvm.nvvm.barrier0(), !dbg !105
  br label %98, !dbg !57

147:                                              ; preds = %140, %52
  %148 = phi i1 [ undef, %52 ], [ %141, %140 ]
  br i1 %148, label %149, label %156, !dbg !106

149:                                              ; preds = %147
  %150 = sext i32 %34 to i64
  %151 = getelementptr inbounds float, ptr %3, i64 %150
  %152 = zext nneg i32 %18 to i64
  %153 = zext nneg i32 %17 to i64
  %154 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ14calculate_tempiPfS_S_iiiiffffffE6temp_t to ptr), i64 0, i64 %152, i64 %153
  %155 = load float, ptr %154, align 4, !dbg !107, !tbaa !47
  store float %155, ptr %151, align 4, !dbg !108, !tbaa !47
  br label %156, !dbg !109

156:                                              ; preds = %149, %147
  ret void, !dbg !110
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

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
!7 = !DIFile(filename: "hotspot.cu", directory: "/home/john/nvidia/rodinia/cuda/hotspot")
!8 = !{ptr @_Z14calculate_tempiPfS_S_iiiiffffff}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "calculate_temp", scope: !7, file: !7, line: 92, type: !13, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 113, column: 12, scope: !12)
!19 = !DILocation(line: 67, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 67, type: !13, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 114, column: 12, scope: !12)
!22 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!24 = distinct !DILocation(line: 116, column: 12, scope: !12)
!25 = !DILocation(line: 54, column: 3, scope: !26, inlinedAt: !27)
!26 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !17, file: !17, line: 54, type: !13, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!27 = distinct !DILocation(line: 117, column: 12, scope: !12)
!28 = !DILocation(line: 119, column: 23, scope: !12)
!29 = !DILocation(line: 121, column: 12, scope: !12)
!30 = !DILocation(line: 122, column: 12, scope: !12)
!31 = !DILocation(line: 123, column: 12, scope: !12)
!32 = !DILocation(line: 131, column: 49, scope: !12)
!33 = !DILocation(line: 131, column: 37, scope: !12)
!34 = !DILocation(line: 136, column: 31, scope: !12)
!35 = !DILocation(line: 136, column: 36, scope: !12)
!36 = !DILocation(line: 137, column: 31, scope: !12)
!37 = !DILocation(line: 137, column: 36, scope: !12)
!38 = !DILocation(line: 138, column: 35, scope: !12)
!39 = !DILocation(line: 139, column: 35, scope: !12)
!40 = !DILocation(line: 142, column: 19, scope: !12)
!41 = !DILocation(line: 143, column: 19, scope: !12)
!42 = !DILocation(line: 147, column: 25, scope: !12)
!43 = !DILocation(line: 147, column: 36, scope: !12)
!44 = !DILocation(line: 149, column: 7, scope: !12)
!45 = !DILocation(line: 149, column: 44, scope: !12)
!46 = !DILocation(line: 151, column: 28, scope: !12)
!47 = !{!48, !48, i64 0}
!48 = !{!"float", !49, i64 0}
!49 = !{!"omnipotent char", !50, i64 0}
!50 = !{!"Simple C++ TBAA"}
!51 = !DILocation(line: 151, column: 26, scope: !12)
!52 = !DILocation(line: 154, column: 9, scope: !12)
!53 = !DILocation(line: 153, column: 27, scope: !12)
!54 = !DILocation(line: 155, column: 3, scope: !12)
!55 = !DILocation(line: 156, column: 3, scope: !12)
!56 = !DILocation(line: 181, column: 21, scope: !12)
!57 = !DILocation(line: 181, column: 3, scope: !12)
!58 = !DILocation(line: 173, column: 14, scope: !12)
!59 = !DILocation(line: 166, column: 28, scope: !12)
!60 = !DILocation(line: 166, column: 19, scope: !12)
!61 = !DILocation(line: 178, column: 7, scope: !12)
!62 = !DILocation(line: 172, column: 14, scope: !12)
!63 = !DILocation(line: 165, column: 25, scope: !12)
!64 = !DILocation(line: 165, column: 19, scope: !12)
!65 = !DILocation(line: 177, column: 7, scope: !12)
!66 = !DILocation(line: 171, column: 14, scope: !12)
!67 = !DILocation(line: 162, column: 28, scope: !12)
!68 = !DILocation(line: 162, column: 19, scope: !12)
!69 = !DILocation(line: 176, column: 7, scope: !12)
!70 = !DILocation(line: 170, column: 14, scope: !12)
!71 = !DILocation(line: 161, column: 25, scope: !12)
!72 = !DILocation(line: 161, column: 19, scope: !12)
!73 = !DILocation(line: 175, column: 7, scope: !12)
!74 = !DILocation(line: 183, column: 9, scope: !12)
!75 = !DILocation(line: 183, column: 49, scope: !12)
!76 = !DILocation(line: 189, column: 11, scope: !12)
!77 = !DILocation(line: 190, column: 27, scope: !12)
!78 = !DILocation(line: 191, column: 28, scope: !12)
!79 = !DILocation(line: 191, column: 50, scope: !12)
!80 = !DILocation(line: 191, column: 48, scope: !12)
!81 = !DILocation(line: 192, column: 32, scope: !12)
!82 = !DILocation(line: 191, column: 70, scope: !12)
!83 = !DILocation(line: 192, column: 56, scope: !12)
!84 = !DILocation(line: 190, column: 49, scope: !12)
!85 = !DILocation(line: 194, column: 28, scope: !12)
!86 = !DILocation(line: 194, column: 50, scope: !12)
!87 = !DILocation(line: 194, column: 48, scope: !12)
!88 = !DILocation(line: 194, column: 70, scope: !12)
!89 = !DILocation(line: 195, column: 56, scope: !12)
!90 = !DILocation(line: 193, column: 36, scope: !12)
!91 = !DILocation(line: 197, column: 37, scope: !12)
!92 = !DILocation(line: 197, column: 61, scope: !12)
!93 = !DILocation(line: 197, column: 27, scope: !12)
!94 = !DILocation(line: 196, column: 36, scope: !12)
!95 = !DILocation(line: 190, column: 24, scope: !12)
!96 = !DILocation(line: 189, column: 32, scope: !12)
!97 = !DILocation(line: 188, column: 22, scope: !12)
!98 = !DILocation(line: 198, column: 5, scope: !12)
!99 = !DILocation(line: 199, column: 5, scope: !12)
!100 = !DILocation(line: 200, column: 11, scope: !12)
!101 = !DILocation(line: 202, column: 9, scope: !12)
!102 = !DILocation(line: 203, column: 30, scope: !12)
!103 = !DILocation(line: 203, column: 28, scope: !12)
!104 = !DILocation(line: 203, column: 7, scope: !12)
!105 = !DILocation(line: 204, column: 5, scope: !12)
!106 = !DILocation(line: 210, column: 7, scope: !12)
!107 = !DILocation(line: 211, column: 23, scope: !12)
!108 = !DILocation(line: 211, column: 21, scope: !12)
!109 = !DILocation(line: 212, column: 3, scope: !12)
!110 = !DILocation(line: 213, column: 1, scope: !12)
