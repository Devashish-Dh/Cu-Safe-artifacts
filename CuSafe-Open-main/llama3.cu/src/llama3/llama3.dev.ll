; ModuleID = 'src/llama3/llama3.cu'
source_filename = "src/llama3/llama3.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.__half = type { i16 }

; Function Attrs: convergent norecurse nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z20_kernel_bf16_to_fp16PtP6__halfi(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2) local_unnamed_addr #0 !dbg !12 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !15
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !19
  %6 = mul i32 %4, %5, !dbg !22
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !23
  %8 = add i32 %6, %7, !dbg !26
  %9 = icmp slt i32 %8, %2, !dbg !27
  br i1 %9, label %10, label %19, !dbg !27

10:                                               ; preds = %3
  %11 = sext i32 %8 to i64, !dbg !28
  %12 = getelementptr inbounds i16, ptr %0, i64 %11, !dbg !28
  %13 = load i16, ptr %12, align 2, !dbg !28, !tbaa !29
  %14 = zext i16 %13 to i32, !dbg !28
  %15 = shl nuw i32 %14, 16, !dbg !33
  %16 = bitcast i32 %15 to float, !dbg !34
  %17 = tail call i16 asm "{  cvt.rn.f16.f32 $0, $1;}\0A", "=h,f"(float %16) #2, !dbg !38, !srcloc !42
  %18 = getelementptr inbounds %struct.__half, ptr %1, i64 %11, !dbg !43
  store i16 %17, ptr %18, align 2, !dbg !44, !tbaa !29
  br label %19

19:                                               ; preds = %3, %10
  ret void, !dbg !45
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #1

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #1

attributes #0 = { convergent norecurse nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { convergent nounwind memory(none) }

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
!7 = !DIFile(filename: "src/llama3/llama3.cu", directory: "/home/john/nvidia/llama3.cu")
!8 = !{ptr @_Z20_kernel_bf16_to_fp16PtP6__halfi}
!9 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!10 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!11 = !{i32 2, i32 0}
!12 = distinct !DISubprogram(name: "_kernel_bf16_to_fp16", scope: !7, file: !7, line: 240, type: !13, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!13 = !DISubroutineType(types: !14)
!14 = !{}
!15 = !DILocation(line: 66, column: 3, scope: !16, inlinedAt: !18)
!16 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 66, type: !13, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!17 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!18 = distinct !DILocation(line: 241, column: 15, scope: !12)
!19 = !DILocation(line: 79, column: 3, scope: !20, inlinedAt: !21)
!20 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 79, type: !13, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!21 = distinct !DILocation(line: 241, column: 28, scope: !12)
!22 = !DILocation(line: 241, column: 26, scope: !12)
!23 = !DILocation(line: 53, column: 3, scope: !24, inlinedAt: !25)
!24 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !17, file: !17, line: 53, type: !13, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!25 = distinct !DILocation(line: 241, column: 41, scope: !12)
!26 = !DILocation(line: 241, column: 39, scope: !12)
!27 = !DILocation(line: 243, column: 13, scope: !12)
!28 = !DILocation(line: 246, column: 31, scope: !12)
!29 = !{!30, !30, i64 0}
!30 = !{!"short", !31, i64 0}
!31 = !{!"omnipotent char", !32, i64 0}
!32 = !{!"Simple C++ TBAA"}
!33 = !DILocation(line: 247, column: 31, scope: !12)
!34 = !DILocation(line: 435, column: 51, scope: !35, inlinedAt: !37)
!35 = distinct !DISubprogram(name: "__int_as_float", scope: !36, file: !36, line: 435, type: !13, scopeLine: 435, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_device_functions.h", directory: "/home/john")
!37 = distinct !DILocation(line: 248, column: 24, scope: !12)
!38 = !DILocation(line: 566, column: 1, scope: !39, inlinedAt: !41)
!39 = distinct !DISubprogram(name: "__float2half_rn", scope: !40, file: !40, line: 563, type: !13, scopeLine: 564, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!40 = !DIFile(filename: "/opt/cuda/include/cuda_fp16.hpp", directory: "")
!41 = distinct !DILocation(line: 251, column: 24, scope: !12)
!42 = !{i64 2156901329}
!43 = !DILocation(line: 251, column: 5, scope: !12)
!44 = !DILocation(line: 251, column: 22, scope: !12)
!45 = !DILocation(line: 254, column: 1, scope: !12)
