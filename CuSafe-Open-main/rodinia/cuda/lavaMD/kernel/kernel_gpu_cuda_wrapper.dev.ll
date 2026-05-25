; ModuleID = 'kernel/kernel_gpu_cuda_wrapper.cu'
source_filename = "kernel/kernel_gpu_cuda_wrapper.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.FOUR_VECTOR = type { double, double, double, double }
%struct.par_str = type { double }
%struct.dim_str = type { i32, i32, i32, i32, i64, i64, i64, i64, i64 }
%struct.box_str = type { i32, i32, i32, i32, i64, i32, [26 x %struct.nei_str] }
%struct.nei_str = type { i32, i32, i32, i32, i64 }

@_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared = internal unnamed_addr addrspace(3) global [100 x %struct.FOUR_VECTOR] undef, align 8
@_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared = internal unnamed_addr addrspace(3) global [100 x %struct.FOUR_VECTOR] undef, align 8
@_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared = internal unnamed_addr addrspace(3) global [100 x double] undef, align 8

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_(ptr noundef readonly byval(%struct.par_str) align 8 captures(none) %0, ptr noundef readonly byval(%struct.dim_str) align 8 captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readonly captures(none) %4, ptr noundef captures(none) %5) local_unnamed_addr #0 !dbg !12 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !16
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !20
  %9 = zext nneg i32 %7 to i64, !dbg !23
  %10 = getelementptr inbounds nuw i8, ptr %1, i64 16, !dbg !24
  %11 = load i64, ptr %10, align 8, !dbg !24, !tbaa !25
  %12 = icmp sgt i64 %11, %9, !dbg !31
  br i1 %12, label %13, label %169, !dbg !31

13:                                               ; preds = %6
  %14 = load double, ptr %0, align 8, !dbg !32, !tbaa !33
  %15 = fmul contract double %14, 2.000000e+00, !dbg !36
  %16 = fmul contract double %14, %15, !dbg !37
  %17 = getelementptr inbounds nuw %struct.box_str, ptr %2, i64 %9, !dbg !38
  %18 = getelementptr inbounds nuw i8, ptr %17, i64 16, !dbg !39
  %19 = load i64, ptr %18, align 8, !dbg !39, !tbaa !40
  %20 = shl i64 %19, 32, !dbg !42
  %21 = ashr exact i64 %20, 32, !dbg !42
  %22 = getelementptr inbounds %struct.FOUR_VECTOR, ptr %5, i64 %21, !dbg !43
  %23 = icmp samesign ult i32 %8, 100, !dbg !44
  br i1 %23, label %24, label %29, !dbg !45

24:                                               ; preds = %13
  %25 = getelementptr inbounds %struct.FOUR_VECTOR, ptr %3, i64 %21, !dbg !42
  %26 = zext nneg i32 %8 to i64, !dbg !46
  %27 = getelementptr inbounds nuw %struct.FOUR_VECTOR, ptr %25, i64 %26, !dbg !46
  %28 = getelementptr inbounds nuw [100 x %struct.FOUR_VECTOR], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr), i64 0, i64 %26, !dbg !47
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %28, ptr noundef nonnull align 8 dereferenceable(32) %27, i64 32, i1 false), !dbg !48, !tbaa.struct !49
  br label %29, !dbg !51

29:                                               ; preds = %24, %13
  tail call void @llvm.nvvm.barrier0(), !dbg !51
  %30 = getelementptr inbounds nuw i8, ptr %17, i64 24
  %31 = load i32, ptr %30, align 8, !dbg !52, !tbaa !53
  %32 = icmp slt i32 %31, 0, !dbg !54
  br i1 %32, label %169, label %33, !dbg !55

33:                                               ; preds = %29
  %34 = getelementptr i8, ptr %17, i64 44
  %35 = zext nneg i32 %8 to i64
  %36 = getelementptr %struct.FOUR_VECTOR, ptr %3, i64 %35, !dbg !55
  %37 = getelementptr inbounds nuw [100 x %struct.FOUR_VECTOR], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr), i64 0, i64 %35
  %38 = getelementptr double, ptr %4, i64 %35, !dbg !55
  %39 = getelementptr inbounds nuw [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared to ptr), i64 0, i64 %35
  %40 = zext nneg i32 %8 to i64
  %41 = getelementptr inbounds nuw [100 x %struct.FOUR_VECTOR], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rA_shared to ptr), i64 0, i64 %40
  %42 = getelementptr inbounds nuw i8, ptr %41, i64 8
  %43 = getelementptr inbounds nuw i8, ptr %41, i64 16
  %44 = getelementptr inbounds nuw i8, ptr %41, i64 24
  %45 = getelementptr inbounds nuw %struct.FOUR_VECTOR, ptr %22, i64 %40
  %46 = getelementptr inbounds nuw i8, ptr %45, i64 8
  %47 = getelementptr inbounds nuw i8, ptr %45, i64 16
  %48 = getelementptr inbounds nuw i8, ptr %45, i64 24
  br label %49, !dbg !55

49:                                               ; preds = %33, %165
  %50 = phi i32 [ 0, %33 ], [ %166, %165 ]
  %51 = icmp eq i32 %50, 0, !dbg !56
  br i1 %51, label %58, label %52, !dbg !56

52:                                               ; preds = %49
  %53 = add nsw i32 %50, -1
  %54 = sext i32 %53 to i64
  %55 = mul nsw i64 %54, 24
  %56 = getelementptr i8, ptr %34, i64 %55
  %57 = load i32, ptr %56, align 4, !dbg !57, !tbaa !58
  br label %58

58:                                               ; preds = %49, %52
  %59 = phi i32 [ %57, %52 ], [ %7, %49 ], !dbg !60
  br i1 %23, label %60, label %69, !dbg !61

60:                                               ; preds = %58
  %61 = sext i32 %59 to i64, !dbg !62
  %62 = getelementptr inbounds %struct.box_str, ptr %2, i64 %61, i32 4, !dbg !63
  %63 = load i64, ptr %62, align 8, !dbg !63, !tbaa !40
  %64 = shl i64 %63, 32, !dbg !64
  %65 = ashr exact i64 %64, 32, !dbg !64
  %66 = getelementptr %struct.FOUR_VECTOR, ptr %36, i64 %65, !dbg !65
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 8 dereferenceable(32) %37, ptr noundef nonnull align 8 dereferenceable(32) %66, i64 32, i1 false), !dbg !66, !tbaa.struct !49
  %67 = getelementptr double, ptr %38, i64 %65, !dbg !67
  %68 = load double, ptr %67, align 8, !dbg !67, !tbaa !50
  store double %68, ptr %39, align 8, !dbg !68, !tbaa !50
  br label %69, !dbg !61

69:                                               ; preds = %60, %58
  tail call void @llvm.nvvm.barrier0(), !dbg !69
  br i1 %23, label %70, label %165, !dbg !70

70:                                               ; preds = %69
  %71 = load double, ptr %41, align 8, !tbaa !71
  %72 = load double, ptr %42, align 8, !tbaa !73
  %73 = load double, ptr %43, align 8, !tbaa !74
  %74 = load double, ptr %44, align 8, !tbaa !75
  %75 = load double, ptr %45, align 8, !tbaa !71
  %76 = load double, ptr %46, align 8, !tbaa !73
  %77 = load double, ptr %47, align 8, !tbaa !74
  %78 = load double, ptr %48, align 8, !tbaa !75
  br label %79, !dbg !76

79:                                               ; preds = %70, %143
  %80 = phi i32 [ 0, %70 ], [ %162, %143 ]
  %81 = phi double [ %75, %70 ], [ %155, %143 ]
  %82 = phi double [ %76, %70 ], [ %157, %143 ]
  %83 = phi double [ %77, %70 ], [ %159, %143 ]
  %84 = phi double [ %78, %70 ], [ %161, %143 ]
  %85 = zext nneg i32 %80 to i64, !dbg !77
  %86 = getelementptr inbounds nuw [100 x %struct.FOUR_VECTOR], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9rB_shared to ptr), i64 0, i64 %85, !dbg !77
  %87 = load double, ptr %86, align 8, !dbg !78, !tbaa !71
  %88 = fadd contract double %71, %87, !dbg !79
  %89 = getelementptr inbounds nuw i8, ptr %86, i64 8, !dbg !80
  %90 = load double, ptr %89, align 8, !dbg !80, !tbaa !73
  %91 = fmul contract double %72, %90, !dbg !80
  %92 = getelementptr inbounds nuw i8, ptr %86, i64 16, !dbg !80
  %93 = load double, ptr %92, align 8, !dbg !80, !tbaa !74
  %94 = fmul contract double %73, %93, !dbg !80
  %95 = fadd contract double %91, %94, !dbg !80
  %96 = getelementptr inbounds nuw i8, ptr %86, i64 24, !dbg !80
  %97 = load double, ptr %96, align 8, !dbg !80, !tbaa !75
  %98 = fmul contract double %74, %97, !dbg !80
  %99 = fadd contract double %95, %98, !dbg !80
  %100 = fsub contract double %88, %99, !dbg !81
  %101 = fneg contract double %100, !dbg !82
  %102 = fmul contract double %16, %101, !dbg !82
  %103 = tail call double @llvm.fma.f64(double %102, double 0x3FF71547652B82FE, double 0x4338000000000000), !dbg !83
  %104 = tail call i32 @llvm.nvvm.d2i.lo(double %103) #5, !dbg !83
  %105 = tail call double @llvm.nvvm.add.rn.d(double %103, double 0xC338000000000000) #5, !dbg !83
  %106 = tail call double @llvm.fma.f64(double %105, double 0xBFE62E42FEFA39EF, double %102), !dbg !83
  %107 = tail call double @llvm.fma.f64(double %105, double 0xBC7ABC9E3B39803F, double %106), !dbg !83
  %108 = tail call double @llvm.fma.f64(double %107, double 0x3E5ADE1569CE2BDF, double 0x3E928AF3FCA213EA), !dbg !83
  %109 = tail call double @llvm.fma.f64(double %108, double %107, double 0x3EC71DEE62401315), !dbg !83
  %110 = tail call double @llvm.fma.f64(double %109, double %107, double 0x3EFA01997C89EB71), !dbg !83
  %111 = tail call double @llvm.fma.f64(double %110, double %107, double 0x3F2A01A014761F65), !dbg !83
  %112 = tail call double @llvm.fma.f64(double %111, double %107, double 0x3F56C16C1852B7AF), !dbg !83
  %113 = tail call double @llvm.fma.f64(double %112, double %107, double 0x3F81111111122322), !dbg !83
  %114 = tail call double @llvm.fma.f64(double %113, double %107, double 0x3FA55555555502A1), !dbg !83
  %115 = tail call double @llvm.fma.f64(double %114, double %107, double 0x3FC5555555555511), !dbg !83
  %116 = tail call double @llvm.fma.f64(double %115, double %107, double 0x3FE000000000000B), !dbg !83
  %117 = tail call double @llvm.fma.f64(double %116, double %107, double 1.000000e+00), !dbg !83
  %118 = tail call double @llvm.fma.f64(double %117, double %107, double 1.000000e+00), !dbg !83
  %119 = tail call i32 @llvm.nvvm.d2i.lo(double %118) #5, !dbg !83
  %120 = tail call i32 @llvm.nvvm.d2i.hi(double %118) #5, !dbg !83
  %121 = shl i32 %104, 20, !dbg !83
  %122 = add i32 %120, %121, !dbg !83
  %123 = tail call double @llvm.nvvm.lohi.i2d(i32 %119, i32 %122) #5, !dbg !83
  %124 = tail call i32 @llvm.nvvm.d2i.hi(double %102) #5, !dbg !83
  %125 = bitcast i32 %124 to float, !dbg !83
  %126 = tail call float @llvm.nvvm.fabs.f32(float %125), !dbg !83
  %127 = fcmp olt float %126, 0x4010C46560000000, !dbg !83
  br i1 %127, label %143, label %128, !dbg !83

128:                                              ; preds = %79
  %129 = fcmp olt double %102, 0.000000e+00, !dbg !83
  %130 = fadd double %102, 0x7FF0000000000000, !dbg !83
  %131 = select i1 %129, double 0.000000e+00, double %130, !dbg !83
  %132 = fcmp olt float %126, 0x4010E90000000000, !dbg !83
  br i1 %132, label %133, label %143, !dbg !83

133:                                              ; preds = %128
  %134 = sdiv i32 %104, 2, !dbg !83
  %135 = shl i32 %134, 20, !dbg !83
  %136 = add i32 %120, %135, !dbg !83
  %137 = tail call double @llvm.nvvm.lohi.i2d(i32 %119, i32 %136) #5, !dbg !83
  %138 = sub nsw i32 %104, %134, !dbg !83
  %139 = shl i32 %138, 20, !dbg !83
  %140 = add nsw i32 %139, 1072693248, !dbg !83
  %141 = tail call double @llvm.nvvm.lohi.i2d(i32 0, i32 %140) #5, !dbg !83
  %142 = fmul double %141, %137, !dbg !83
  br label %143, !dbg !83

143:                                              ; preds = %79, %128, %133
  %144 = phi double [ %123, %79 ], [ %142, %133 ], [ %131, %128 ], !dbg !83
  %145 = fmul contract double %144, 2.000000e+00, !dbg !87
  %146 = fsub contract double %72, %90, !dbg !88
  %147 = fmul contract double %146, %145, !dbg !89
  %148 = fsub contract double %73, %93, !dbg !90
  %149 = fmul contract double %148, %145, !dbg !91
  %150 = fsub contract double %74, %97, !dbg !92
  %151 = fmul contract double %150, %145, !dbg !93
  %152 = getelementptr inbounds nuw [100 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_E9qB_shared to ptr), i64 0, i64 %85, !dbg !94
  %153 = load double, ptr %152, align 8, !dbg !94, !tbaa !50
  %154 = fmul contract double %144, %153, !dbg !95
  %155 = fadd contract double %81, %154, !dbg !96
  %156 = fmul contract double %153, %147, !dbg !97
  %157 = fadd contract double %156, %82, !dbg !98
  %158 = fmul contract double %153, %149, !dbg !99
  %159 = fadd contract double %158, %83, !dbg !100
  %160 = fmul contract double %153, %151, !dbg !101
  %161 = fadd contract double %160, %84, !dbg !102
  %162 = add nuw nsw i32 %80, 1, !dbg !103
  %163 = icmp eq i32 %162, 100, !dbg !104
  br i1 %163, label %164, label %79, !dbg !76, !llvm.loop !105

164:                                              ; preds = %143
  store double %155, ptr %45, align 8, !dbg !96, !tbaa !71
  store double %157, ptr %46, align 8, !dbg !98, !tbaa !73
  store double %159, ptr %47, align 8, !dbg !100, !tbaa !74
  store double %161, ptr %48, align 8, !dbg !102, !tbaa !75
  br label %165, !dbg !70

165:                                              ; preds = %164, %69
  tail call void @llvm.nvvm.barrier0(), !dbg !108
  %166 = add nuw nsw i32 %50, 1, !dbg !109
  %167 = load i32, ptr %30, align 8, !dbg !52, !tbaa !53
  %168 = icmp slt i32 %50, %167, !dbg !54
  br i1 %168, label %49, label %169, !dbg !55, !llvm.loop !110

169:                                              ; preds = %165, %29, %6
  ret void, !dbg !112
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.lo(double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.add.rn.d(double, double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.hi(double) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.lohi.i2d(i32, i32) #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fma.f64(double, double, double) #4

attributes #0 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nounwind }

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
!7 = !DIFile(filename: "kernel/kernel_gpu_cuda_wrapper.cu", directory: "/home/john/nvidia/rodinia/cuda/lavaMD")
!8 = !{ptr @_Z15kernel_gpu_cuda7par_str7dim_strP7box_strP11FOUR_VECTORPdS4_}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "kernel_gpu_cuda", scope: !13, file: !13, line: 5, type: !14, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DIFile(filename: "kernel/./kernel_gpu_cuda.cu", directory: "/home/john/nvidia/rodinia/cuda/lavaMD")
!14 = !DISubroutineType(types: !15)
!15 = !{}
!16 = !DILocation(line: 66, column: 3, scope: !17, inlinedAt: !19)
!17 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 66, type: !14, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!18 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!19 = distinct !DILocation(line: 17, column: 11, scope: !12)
!20 = !DILocation(line: 53, column: 3, scope: !21, inlinedAt: !22)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !18, file: !18, line: 53, type: !14, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = distinct !DILocation(line: 18, column: 11, scope: !12)
!23 = !DILocation(line: 27, column: 5, scope: !12)
!24 = !DILocation(line: 27, column: 18, scope: !12)
!25 = !{!26, !30, i64 16}
!26 = !{!"_ZTS7dim_str", !27, i64 0, !27, i64 4, !27, i64 8, !27, i64 12, !30, i64 16, !30, i64 24, !30, i64 32, !30, i64 40, !30, i64 48}
!27 = !{!"int", !28, i64 0}
!28 = !{!"omnipotent char", !29, i64 0}
!29 = !{!"Simple C++ TBAA"}
!30 = !{!"long", !28, i64 0}
!31 = !DILocation(line: 27, column: 7, scope: !12)
!32 = !DILocation(line: 35, column: 25, scope: !12)
!33 = !{!34, !35, i64 0}
!34 = !{!"_ZTS7par_str", !35, i64 0}
!35 = !{!"double", !28, i64 0}
!36 = !DILocation(line: 35, column: 14, scope: !12)
!37 = !DILocation(line: 35, column: 30, scope: !12)
!38 = !DILocation(line: 72, column: 13, scope: !12)
!39 = !DILocation(line: 72, column: 27, scope: !12)
!40 = !{!41, !30, i64 16}
!41 = !{!"_ZTS7box_str", !27, i64 0, !27, i64 4, !27, i64 8, !27, i64 12, !30, i64 16, !27, i64 24, !28, i64 32}
!42 = !DILocation(line: 75, column: 9, scope: !12)
!43 = !DILocation(line: 76, column: 9, scope: !12)
!44 = !DILocation(line: 83, column: 12, scope: !12)
!45 = !DILocation(line: 83, column: 3, scope: !12)
!46 = !DILocation(line: 84, column: 21, scope: !12)
!47 = !DILocation(line: 84, column: 4, scope: !12)
!48 = !DILocation(line: 84, column: 19, scope: !12)
!49 = !{i64 0, i64 8, !50, i64 8, i64 8, !50, i64 16, i64 8, !50, i64 24, i64 8, !50}
!50 = !{!35, !35, i64 0}
!51 = !DILocation(line: 90, column: 3, scope: !12)
!52 = !DILocation(line: 97, column: 32, scope: !12)
!53 = !{!41, !27, i64 24}
!54 = !DILocation(line: 97, column: 14, scope: !12)
!55 = !DILocation(line: 97, column: 3, scope: !12)
!56 = !DILocation(line: 103, column: 8, scope: !12)
!57 = !DILocation(line: 107, column: 38, scope: !12)
!58 = !{!59, !27, i64 12}
!59 = !{!"_ZTS7nei_str", !27, i64 0, !27, i64 4, !27, i64 8, !27, i64 12, !30, i64 16}
!60 = !DILocation(line: 0, scope: !12)
!61 = !DILocation(line: 126, column: 4, scope: !12)
!62 = !DILocation(line: 115, column: 14, scope: !12)
!63 = !DILocation(line: 115, column: 33, scope: !12)
!64 = !DILocation(line: 118, column: 10, scope: !12)
!65 = !DILocation(line: 127, column: 22, scope: !12)
!66 = !DILocation(line: 127, column: 20, scope: !12)
!67 = !DILocation(line: 128, column: 22, scope: !12)
!68 = !DILocation(line: 128, column: 20, scope: !12)
!69 = !DILocation(line: 134, column: 4, scope: !12)
!70 = !DILocation(line: 142, column: 4, scope: !12)
!71 = !{!72, !35, i64 0}
!72 = !{!"_ZTS11FOUR_VECTOR", !35, i64 0, !35, i64 8, !35, i64 16, !35, i64 24}
!73 = !{!72, !35, i64 8}
!74 = !{!72, !35, i64 16}
!75 = !{!72, !35, i64 24}
!76 = !DILocation(line: 145, column: 5, scope: !12)
!77 = !DILocation(line: 166, column: 38, scope: !12)
!78 = !DILocation(line: 166, column: 51, scope: !12)
!79 = !DILocation(line: 166, column: 32, scope: !12)
!80 = !DILocation(line: 166, column: 55, scope: !12)
!81 = !DILocation(line: 166, column: 53, scope: !12)
!82 = !DILocation(line: 168, column: 15, scope: !12)
!83 = !DILocation(line: 108, column: 44, scope: !84, inlinedAt: !86)
!84 = distinct !DISubprogram(name: "exp", scope: !85, file: !85, line: 108, type: !14, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!85 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!86 = distinct !DILocation(line: 168, column: 11, scope: !12)
!87 = !DILocation(line: 169, column: 12, scope: !12)
!88 = !DILocation(line: 171, column: 34, scope: !12)
!89 = !DILocation(line: 172, column: 13, scope: !12)
!90 = !DILocation(line: 173, column: 34, scope: !12)
!91 = !DILocation(line: 174, column: 13, scope: !12)
!92 = !DILocation(line: 175, column: 34, scope: !12)
!93 = !DILocation(line: 176, column: 13, scope: !12)
!94 = !DILocation(line: 178, column: 33, scope: !12)
!95 = !DILocation(line: 178, column: 45, scope: !12)
!96 = !DILocation(line: 178, column: 16, scope: !12)
!97 = !DILocation(line: 179, column: 45, scope: !12)
!98 = !DILocation(line: 179, column: 16, scope: !12)
!99 = !DILocation(line: 180, column: 45, scope: !12)
!100 = !DILocation(line: 180, column: 16, scope: !12)
!101 = !DILocation(line: 181, column: 45, scope: !12)
!102 = !DILocation(line: 181, column: 16, scope: !12)
!103 = !DILocation(line: 145, column: 38, scope: !12)
!104 = !DILocation(line: 145, column: 16, scope: !12)
!105 = distinct !{!105, !76, !106, !107}
!106 = !DILocation(line: 183, column: 5, scope: !12)
!107 = !{!"llvm.loop.mustprogress"}
!108 = !DILocation(line: 194, column: 4, scope: !12)
!109 = !DILocation(line: 97, column: 38, scope: !12)
!110 = distinct !{!110, !55, !111, !107}
!111 = !DILocation(line: 200, column: 3, scope: !12)
!112 = !DILocation(line: 214, column: 1, scope: !12)
