; ModuleID = 'components.cu'
source_filename = "components.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

$_Z21c_CopySrcToComponentsIfEvPT_S1_S1_Phi = comdat any

$_Z21c_CopySrcToComponentsIiEvPT_S1_S1_Phi = comdat any

$_Z20c_CopySrcToComponentIfEvPT_Phi = comdat any

$_Z20c_CopySrcToComponentIiEvPT_Phi = comdat any

$_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData = comdat any

$_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData = comdat any

$_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData = comdat any

$_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData = comdat any

@_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData = linkonce_odr dso_local local_unnamed_addr addrspace(3) global [768 x i8] undef, comdat, align 1
@_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData = linkonce_odr dso_local local_unnamed_addr addrspace(3) global [768 x i8] undef, comdat, align 1
@_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData = linkonce_odr dso_local local_unnamed_addr addrspace(3) global [256 x i8] undef, comdat, align 1
@_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData = linkonce_odr dso_local local_unnamed_addr addrspace(3) global [256 x i8] undef, comdat, align 1

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @_Z15storeComponentsPfS_S_fffi(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, float noundef %3, float noundef %4, float noundef %5, i32 noundef %6) local_unnamed_addr #0 !dbg !15 {
  %8 = fdiv contract float %3, 2.550000e+02, !dbg !18
  %9 = fadd contract float %8, -5.000000e-01, !dbg !19
  %10 = sext i32 %6 to i64, !dbg !20
  %11 = getelementptr inbounds float, ptr %0, i64 %10, !dbg !20
  store float %9, ptr %11, align 4, !dbg !21, !tbaa !22
  %12 = fdiv contract float %4, 2.550000e+02, !dbg !26
  %13 = fadd contract float %12, -5.000000e-01, !dbg !27
  %14 = getelementptr inbounds float, ptr %1, i64 %10, !dbg !28
  store float %13, ptr %14, align 4, !dbg !29, !tbaa !22
  %15 = fdiv contract float %5, 2.550000e+02, !dbg !30
  %16 = fadd contract float %15, -5.000000e-01, !dbg !31
  %17 = getelementptr inbounds float, ptr %2, i64 %10, !dbg !32
  store float %16, ptr %17, align 4, !dbg !33, !tbaa !22
  ret void, !dbg !34
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @_Z15storeComponentsPiS_S_iiii(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6) local_unnamed_addr #0 !dbg !35 {
  %8 = add nsw i32 %3, -128, !dbg !36
  %9 = sext i32 %6 to i64, !dbg !37
  %10 = getelementptr inbounds i32, ptr %0, i64 %9, !dbg !37
  store i32 %8, ptr %10, align 4, !dbg !38, !tbaa !39
  %11 = add nsw i32 %4, -128, !dbg !41
  %12 = getelementptr inbounds i32, ptr %1, i64 %9, !dbg !42
  store i32 %11, ptr %12, align 4, !dbg !43, !tbaa !39
  %13 = add nsw i32 %5, -128, !dbg !44
  %14 = getelementptr inbounds i32, ptr %2, i64 %9, !dbg !45
  store i32 %13, ptr %14, align 4, !dbg !46, !tbaa !39
  ret void, !dbg !47
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @_Z14storeComponentPffi(ptr noundef writeonly captures(none) %0, float noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !48 {
  %4 = fdiv contract float %1, 2.550000e+02, !dbg !49
  %5 = fadd contract float %4, -5.000000e-01, !dbg !50
  %6 = sext i32 %2 to i64, !dbg !51
  %7 = getelementptr inbounds float, ptr %0, i64 %6, !dbg !51
  store float %5, ptr %7, align 4, !dbg !52, !tbaa !22
  ret void, !dbg !53
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write)
define dso_local void @_Z14storeComponentPiii(ptr noundef writeonly captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !54 {
  %4 = add nsw i32 %1, -128, !dbg !55
  %5 = sext i32 %2 to i64, !dbg !56
  %6 = getelementptr inbounds i32, ptr %0, i64 %5, !dbg !56
  store i32 %4, ptr %6, align 4, !dbg !57, !tbaa !39
  ret void, !dbg !58
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21c_CopySrcToComponentsIfEvPT_S1_S1_Phi(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #1 comdat !dbg !59 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !60
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !64
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !67
  %9 = mul i32 %7, %8, !dbg !70
  %10 = icmp samesign ult i32 %6, 192, !dbg !71
  br i1 %10, label %11, label %20, !dbg !71

11:                                               ; preds = %5
  %12 = zext nneg i32 %6 to i64
  %13 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr), i64 %12
  %14 = mul nsw i32 %9, 3
  %15 = ashr i32 %14, 2
  %16 = add nsw i32 %15, %6
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds float, ptr %3, i64 %17
  %19 = load float, ptr %18, align 4, !dbg !72, !tbaa !22
  store float %19, ptr %13, align 4, !dbg !73, !tbaa !22
  br label %20, !dbg !74

20:                                               ; preds = %11, %5
  tail call void @llvm.nvvm.barrier0(), !dbg !75
  %21 = add nsw i32 %9, %6, !dbg !76
  %22 = icmp slt i32 %21, %4, !dbg !77
  br i1 %22, label %23, label %49, !dbg !77

23:                                               ; preds = %20
  %24 = mul nuw nsw i32 %6, 3, !dbg !78
  %25 = add nuw nsw i32 %24, 2, !dbg !79
  %26 = zext nneg i32 %25 to i64, !dbg !80
  %27 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %26, !dbg !80
  %28 = load i8, ptr %27, align 1, !dbg !80, !tbaa !81
  %29 = uitofp i8 %28 to float, !dbg !82
  %30 = add nuw nsw i32 %24, 1, !dbg !83
  %31 = zext nneg i32 %30 to i64, !dbg !84
  %32 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %31, !dbg !84
  %33 = load i8, ptr %32, align 1, !dbg !84, !tbaa !81
  %34 = uitofp i8 %33 to float, !dbg !85
  %35 = zext nneg i32 %24 to i64, !dbg !86
  %36 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIfEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %35, !dbg !86
  %37 = load i8, ptr %36, align 1, !dbg !86, !tbaa !81
  %38 = uitofp i8 %37 to float, !dbg !87
  %39 = fdiv contract float %38, 2.550000e+02, !dbg !88
  %40 = fadd contract float %39, -5.000000e-01, !dbg !90
  %41 = sext i32 %21 to i64, !dbg !91
  %42 = getelementptr inbounds float, ptr %0, i64 %41, !dbg !91
  store float %40, ptr %42, align 4, !dbg !92, !tbaa !22
  %43 = fdiv contract float %34, 2.550000e+02, !dbg !93
  %44 = fadd contract float %43, -5.000000e-01, !dbg !94
  %45 = getelementptr inbounds float, ptr %1, i64 %41, !dbg !95
  store float %44, ptr %45, align 4, !dbg !96, !tbaa !22
  %46 = fdiv contract float %29, 2.550000e+02, !dbg !97
  %47 = fadd contract float %46, -5.000000e-01, !dbg !98
  %48 = getelementptr inbounds float, ptr %2, i64 %41, !dbg !99
  store float %47, ptr %48, align 4, !dbg !100, !tbaa !22
  br label %49, !dbg !101

49:                                               ; preds = %23, %20
  ret void, !dbg !102
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21c_CopySrcToComponentsIiEvPT_S1_S1_Phi(ptr noundef writeonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef writeonly captures(none) %2, ptr noundef readonly captures(none) %3, i32 noundef %4) local_unnamed_addr #1 comdat !dbg !103 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !104
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !106
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !108
  %9 = mul i32 %7, %8, !dbg !110
  %10 = icmp samesign ult i32 %6, 192, !dbg !111
  br i1 %10, label %11, label %20, !dbg !111

11:                                               ; preds = %5
  %12 = zext nneg i32 %6 to i64
  %13 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr), i64 %12
  %14 = mul nsw i32 %9, 3
  %15 = ashr i32 %14, 2
  %16 = add nsw i32 %15, %6
  %17 = sext i32 %16 to i64
  %18 = getelementptr inbounds float, ptr %3, i64 %17
  %19 = load float, ptr %18, align 4, !dbg !112, !tbaa !22
  store float %19, ptr %13, align 4, !dbg !113, !tbaa !22
  br label %20, !dbg !114

20:                                               ; preds = %11, %5
  tail call void @llvm.nvvm.barrier0(), !dbg !115
  %21 = add nsw i32 %9, %6, !dbg !116
  %22 = icmp slt i32 %21, %4, !dbg !117
  br i1 %22, label %23, label %46, !dbg !117

23:                                               ; preds = %20
  %24 = mul nuw nsw i32 %6, 3, !dbg !118
  %25 = add nuw nsw i32 %24, 2, !dbg !119
  %26 = zext nneg i32 %25 to i64, !dbg !120
  %27 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %26, !dbg !120
  %28 = load i8, ptr %27, align 1, !dbg !120, !tbaa !81
  %29 = zext i8 %28 to i32, !dbg !121
  %30 = add nuw nsw i32 %24, 1, !dbg !122
  %31 = zext nneg i32 %30 to i64, !dbg !123
  %32 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %31, !dbg !123
  %33 = load i8, ptr %32, align 1, !dbg !123, !tbaa !81
  %34 = zext i8 %33 to i32, !dbg !124
  %35 = zext nneg i32 %24 to i64, !dbg !125
  %36 = getelementptr inbounds nuw [768 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ21c_CopySrcToComponentsIiEvPT_S1_S1_PhiE5sData to ptr), i64 0, i64 %35, !dbg !125
  %37 = load i8, ptr %36, align 1, !dbg !125, !tbaa !81
  %38 = zext i8 %37 to i32, !dbg !126
  %39 = add nsw i32 %38, -128, !dbg !127
  %40 = sext i32 %21 to i64, !dbg !129
  %41 = getelementptr inbounds i32, ptr %0, i64 %40, !dbg !129
  store i32 %39, ptr %41, align 4, !dbg !130, !tbaa !39
  %42 = add nsw i32 %34, -128, !dbg !131
  %43 = getelementptr inbounds i32, ptr %1, i64 %40, !dbg !132
  store i32 %42, ptr %43, align 4, !dbg !133, !tbaa !39
  %44 = add nsw i32 %29, -128, !dbg !134
  %45 = getelementptr inbounds i32, ptr %2, i64 %40, !dbg !135
  store i32 %44, ptr %45, align 4, !dbg !136, !tbaa !39
  br label %46, !dbg !137

46:                                               ; preds = %23, %20
  ret void, !dbg !138
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z20c_CopySrcToComponentIfEvPT_Phi(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #1 comdat !dbg !139 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !140
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !142
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !144
  %7 = mul i32 %5, %6, !dbg !146
  %8 = icmp samesign ult i32 %4, 64, !dbg !147
  br i1 %8, label %9, label %17, !dbg !147

9:                                                ; preds = %3
  %10 = zext nneg i32 %4 to i64
  %11 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData to ptr), i64 %10
  %12 = ashr i32 %7, 2
  %13 = add nsw i32 %12, %4
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds float, ptr %1, i64 %14
  %16 = load float, ptr %15, align 4, !dbg !148, !tbaa !22
  store float %16, ptr %11, align 4, !dbg !149, !tbaa !22
  br label %17, !dbg !150

17:                                               ; preds = %9, %3
  tail call void @llvm.nvvm.barrier0(), !dbg !151
  %18 = add nsw i32 %7, %4, !dbg !152
  %19 = icmp slt i32 %18, %2, !dbg !153
  br i1 %19, label %20, label %29, !dbg !153

20:                                               ; preds = %17
  %21 = zext nneg i32 %4 to i64, !dbg !154
  %22 = getelementptr inbounds nuw [256 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIfEvPT_PhiE5sData to ptr), i64 0, i64 %21, !dbg !154
  %23 = load i8, ptr %22, align 1, !dbg !154, !tbaa !81
  %24 = uitofp i8 %23 to float, !dbg !155
  %25 = fdiv contract float %24, 2.550000e+02, !dbg !156
  %26 = fadd contract float %25, -5.000000e-01, !dbg !158
  %27 = sext i32 %18 to i64, !dbg !159
  %28 = getelementptr inbounds float, ptr %0, i64 %27, !dbg !159
  store float %26, ptr %28, align 4, !dbg !160, !tbaa !22
  br label %29, !dbg !161

29:                                               ; preds = %20, %17
  ret void, !dbg !162
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z20c_CopySrcToComponentIiEvPT_Phi(ptr noundef writeonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #1 comdat !dbg !163 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !164
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !166
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !168
  %7 = mul i32 %5, %6, !dbg !170
  %8 = icmp samesign ult i32 %4, 64, !dbg !171
  br i1 %8, label %9, label %17, !dbg !171

9:                                                ; preds = %3
  %10 = zext nneg i32 %4 to i64
  %11 = getelementptr inbounds nuw float, ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData to ptr), i64 %10
  %12 = ashr i32 %7, 2
  %13 = add nsw i32 %12, %4
  %14 = sext i32 %13 to i64
  %15 = getelementptr inbounds float, ptr %1, i64 %14
  %16 = load float, ptr %15, align 4, !dbg !172, !tbaa !22
  store float %16, ptr %11, align 4, !dbg !173, !tbaa !22
  br label %17, !dbg !174

17:                                               ; preds = %9, %3
  tail call void @llvm.nvvm.barrier0(), !dbg !175
  %18 = add nsw i32 %7, %4, !dbg !176
  %19 = icmp slt i32 %18, %2, !dbg !177
  br i1 %19, label %20, label %28, !dbg !177

20:                                               ; preds = %17
  %21 = sext i32 %18 to i64
  %22 = getelementptr inbounds i32, ptr %0, i64 %21
  %23 = zext nneg i32 %4 to i64
  %24 = getelementptr inbounds nuw [256 x i8], ptr addrspacecast (ptr addrspace(3) @_ZZ20c_CopySrcToComponentIiEvPT_PhiE5sData to ptr), i64 0, i64 %23
  %25 = load i8, ptr %24, align 1, !dbg !178, !tbaa !81
  %26 = zext i8 %25 to i32, !dbg !179
  %27 = add nsw i32 %26, -128, !dbg !180
  store i32 %27, ptr %22, align 4, !dbg !182, !tbaa !39
  br label %28, !dbg !183

28:                                               ; preds = %20, %17
  ret void, !dbg !184
}

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: write) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10, !11}
!llvm.ident = !{!12, !13}
!nvvmir.version = !{!14}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "components.cu", directory: "/home/john/nvidia/rodinia/cuda/dwt2d")
!8 = !{ptr @_Z21c_CopySrcToComponentsIfEvPT_S1_S1_Phi}
!9 = !{ptr @_Z21c_CopySrcToComponentsIiEvPT_S1_S1_Phi}
!10 = !{ptr @_Z20c_CopySrcToComponentIfEvPT_Phi}
!11 = !{ptr @_Z20c_CopySrcToComponentIiEvPT_Phi}
!12 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!13 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!14 = !{i32 2, i32 0}
!15 = distinct !DISubprogram(name: "storeComponents", scope: !7, file: !7, line: 40, type: !16, scopeLine: 41, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DISubroutineType(types: !17)
!17 = !{}
!18 = !DILocation(line: 42, column: 18, scope: !15)
!19 = !DILocation(line: 42, column: 27, scope: !15)
!20 = !DILocation(line: 42, column: 5, scope: !15)
!21 = !DILocation(line: 42, column: 14, scope: !15)
!22 = !{!23, !23, i64 0}
!23 = !{!"float", !24, i64 0}
!24 = !{!"omnipotent char", !25, i64 0}
!25 = !{!"Simple C++ TBAA"}
!26 = !DILocation(line: 43, column: 18, scope: !15)
!27 = !DILocation(line: 43, column: 27, scope: !15)
!28 = !DILocation(line: 43, column: 5, scope: !15)
!29 = !DILocation(line: 43, column: 14, scope: !15)
!30 = !DILocation(line: 44, column: 18, scope: !15)
!31 = !DILocation(line: 44, column: 27, scope: !15)
!32 = !DILocation(line: 44, column: 5, scope: !15)
!33 = !DILocation(line: 44, column: 14, scope: !15)
!34 = !DILocation(line: 45, column: 1, scope: !15)
!35 = distinct !DISubprogram(name: "storeComponents", scope: !7, file: !7, line: 48, type: !16, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!36 = !DILocation(line: 50, column: 18, scope: !35)
!37 = !DILocation(line: 50, column: 5, scope: !35)
!38 = !DILocation(line: 50, column: 14, scope: !35)
!39 = !{!40, !40, i64 0}
!40 = !{!"int", !24, i64 0}
!41 = !DILocation(line: 51, column: 18, scope: !35)
!42 = !DILocation(line: 51, column: 5, scope: !35)
!43 = !DILocation(line: 51, column: 14, scope: !35)
!44 = !DILocation(line: 52, column: 18, scope: !35)
!45 = !DILocation(line: 52, column: 5, scope: !35)
!46 = !DILocation(line: 52, column: 14, scope: !35)
!47 = !DILocation(line: 53, column: 1, scope: !35)
!48 = distinct !DISubprogram(name: "storeComponent", scope: !7, file: !7, line: 56, type: !16, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!49 = !DILocation(line: 58, column: 18, scope: !48)
!50 = !DILocation(line: 58, column: 27, scope: !48)
!51 = !DILocation(line: 58, column: 5, scope: !48)
!52 = !DILocation(line: 58, column: 14, scope: !48)
!53 = !DILocation(line: 59, column: 1, scope: !48)
!54 = distinct !DISubprogram(name: "storeComponent", scope: !7, file: !7, line: 62, type: !16, scopeLine: 63, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!55 = !DILocation(line: 64, column: 18, scope: !54)
!56 = !DILocation(line: 64, column: 5, scope: !54)
!57 = !DILocation(line: 64, column: 14, scope: !54)
!58 = !DILocation(line: 65, column: 1, scope: !54)
!59 = distinct !DISubprogram(name: "c_CopySrcToComponents<float>", scope: !7, file: !7, line: 69, type: !16, scopeLine: 72, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!60 = !DILocation(line: 53, column: 3, scope: !61, inlinedAt: !63)
!61 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !62, file: !62, line: 53, type: !16, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!62 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!63 = distinct !DILocation(line: 73, column: 14, scope: !59)
!64 = !DILocation(line: 79, column: 3, scope: !65, inlinedAt: !66)
!65 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !62, file: !62, line: 79, type: !16, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!66 = distinct !DILocation(line: 74, column: 14, scope: !59)
!67 = !DILocation(line: 66, column: 3, scope: !68, inlinedAt: !69)
!68 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !62, file: !62, line: 66, type: !16, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!69 = distinct !DILocation(line: 74, column: 25, scope: !59)
!70 = !DILocation(line: 74, column: 24, scope: !59)
!71 = !DILocation(line: 81, column: 16, scope: !59)
!72 = !DILocation(line: 84, column: 16, scope: !59)
!73 = !DILocation(line: 84, column: 14, scope: !59)
!74 = !DILocation(line: 85, column: 5, scope: !59)
!75 = !DILocation(line: 86, column: 5, scope: !59)
!76 = !DILocation(line: 95, column: 35, scope: !59)
!77 = !DILocation(line: 96, column: 30, scope: !59)
!78 = !DILocation(line: 90, column: 19, scope: !59)
!79 = !DILocation(line: 93, column: 25, scope: !59)
!80 = !DILocation(line: 93, column: 13, scope: !59)
!81 = !{!24, !24, i64 0}
!82 = !DILocation(line: 93, column: 12, scope: !59)
!83 = !DILocation(line: 92, column: 25, scope: !59)
!84 = !DILocation(line: 92, column: 13, scope: !59)
!85 = !DILocation(line: 92, column: 12, scope: !59)
!86 = !DILocation(line: 91, column: 13, scope: !59)
!87 = !DILocation(line: 91, column: 12, scope: !59)
!88 = !DILocation(line: 42, column: 18, scope: !15, inlinedAt: !89)
!89 = distinct !DILocation(line: 97, column: 9, scope: !59)
!90 = !DILocation(line: 42, column: 27, scope: !15, inlinedAt: !89)
!91 = !DILocation(line: 42, column: 5, scope: !15, inlinedAt: !89)
!92 = !DILocation(line: 42, column: 14, scope: !15, inlinedAt: !89)
!93 = !DILocation(line: 43, column: 18, scope: !15, inlinedAt: !89)
!94 = !DILocation(line: 43, column: 27, scope: !15, inlinedAt: !89)
!95 = !DILocation(line: 43, column: 5, scope: !15, inlinedAt: !89)
!96 = !DILocation(line: 43, column: 14, scope: !15, inlinedAt: !89)
!97 = !DILocation(line: 44, column: 18, scope: !15, inlinedAt: !89)
!98 = !DILocation(line: 44, column: 27, scope: !15, inlinedAt: !89)
!99 = !DILocation(line: 44, column: 5, scope: !15, inlinedAt: !89)
!100 = !DILocation(line: 44, column: 14, scope: !15, inlinedAt: !89)
!101 = !DILocation(line: 98, column: 5, scope: !59)
!102 = !DILocation(line: 99, column: 1, scope: !59)
!103 = distinct !DISubprogram(name: "c_CopySrcToComponents<int>", scope: !7, file: !7, line: 69, type: !16, scopeLine: 72, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!104 = !DILocation(line: 53, column: 3, scope: !61, inlinedAt: !105)
!105 = distinct !DILocation(line: 73, column: 14, scope: !103)
!106 = !DILocation(line: 79, column: 3, scope: !65, inlinedAt: !107)
!107 = distinct !DILocation(line: 74, column: 14, scope: !103)
!108 = !DILocation(line: 66, column: 3, scope: !68, inlinedAt: !109)
!109 = distinct !DILocation(line: 74, column: 25, scope: !103)
!110 = !DILocation(line: 74, column: 24, scope: !103)
!111 = !DILocation(line: 81, column: 16, scope: !103)
!112 = !DILocation(line: 84, column: 16, scope: !103)
!113 = !DILocation(line: 84, column: 14, scope: !103)
!114 = !DILocation(line: 85, column: 5, scope: !103)
!115 = !DILocation(line: 86, column: 5, scope: !103)
!116 = !DILocation(line: 95, column: 35, scope: !103)
!117 = !DILocation(line: 96, column: 30, scope: !103)
!118 = !DILocation(line: 90, column: 19, scope: !103)
!119 = !DILocation(line: 93, column: 25, scope: !103)
!120 = !DILocation(line: 93, column: 13, scope: !103)
!121 = !DILocation(line: 93, column: 12, scope: !103)
!122 = !DILocation(line: 92, column: 25, scope: !103)
!123 = !DILocation(line: 92, column: 13, scope: !103)
!124 = !DILocation(line: 92, column: 12, scope: !103)
!125 = !DILocation(line: 91, column: 13, scope: !103)
!126 = !DILocation(line: 91, column: 12, scope: !103)
!127 = !DILocation(line: 50, column: 18, scope: !35, inlinedAt: !128)
!128 = distinct !DILocation(line: 97, column: 9, scope: !103)
!129 = !DILocation(line: 50, column: 5, scope: !35, inlinedAt: !128)
!130 = !DILocation(line: 50, column: 14, scope: !35, inlinedAt: !128)
!131 = !DILocation(line: 51, column: 18, scope: !35, inlinedAt: !128)
!132 = !DILocation(line: 51, column: 5, scope: !35, inlinedAt: !128)
!133 = !DILocation(line: 51, column: 14, scope: !35, inlinedAt: !128)
!134 = !DILocation(line: 52, column: 18, scope: !35, inlinedAt: !128)
!135 = !DILocation(line: 52, column: 5, scope: !35, inlinedAt: !128)
!136 = !DILocation(line: 52, column: 14, scope: !35, inlinedAt: !128)
!137 = !DILocation(line: 98, column: 5, scope: !103)
!138 = !DILocation(line: 99, column: 1, scope: !103)
!139 = distinct !DISubprogram(name: "c_CopySrcToComponent<float>", scope: !7, file: !7, line: 103, type: !16, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!140 = !DILocation(line: 53, column: 3, scope: !61, inlinedAt: !141)
!141 = distinct !DILocation(line: 105, column: 14, scope: !139)
!142 = !DILocation(line: 79, column: 3, scope: !65, inlinedAt: !143)
!143 = distinct !DILocation(line: 106, column: 14, scope: !139)
!144 = !DILocation(line: 66, column: 3, scope: !68, inlinedAt: !145)
!145 = distinct !DILocation(line: 106, column: 25, scope: !139)
!146 = !DILocation(line: 106, column: 24, scope: !139)
!147 = !DILocation(line: 113, column: 16, scope: !139)
!148 = !DILocation(line: 116, column: 16, scope: !139)
!149 = !DILocation(line: 116, column: 14, scope: !139)
!150 = !DILocation(line: 117, column: 5, scope: !139)
!151 = !DILocation(line: 118, column: 5, scope: !139)
!152 = !DILocation(line: 124, column: 35, scope: !139)
!153 = !DILocation(line: 125, column: 30, scope: !139)
!154 = !DILocation(line: 122, column: 13, scope: !139)
!155 = !DILocation(line: 122, column: 12, scope: !139)
!156 = !DILocation(line: 58, column: 18, scope: !48, inlinedAt: !157)
!157 = distinct !DILocation(line: 126, column: 9, scope: !139)
!158 = !DILocation(line: 58, column: 27, scope: !48, inlinedAt: !157)
!159 = !DILocation(line: 58, column: 5, scope: !48, inlinedAt: !157)
!160 = !DILocation(line: 58, column: 14, scope: !48, inlinedAt: !157)
!161 = !DILocation(line: 127, column: 5, scope: !139)
!162 = !DILocation(line: 128, column: 1, scope: !139)
!163 = distinct !DISubprogram(name: "c_CopySrcToComponent<int>", scope: !7, file: !7, line: 103, type: !16, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!164 = !DILocation(line: 53, column: 3, scope: !61, inlinedAt: !165)
!165 = distinct !DILocation(line: 105, column: 14, scope: !163)
!166 = !DILocation(line: 79, column: 3, scope: !65, inlinedAt: !167)
!167 = distinct !DILocation(line: 106, column: 14, scope: !163)
!168 = !DILocation(line: 66, column: 3, scope: !68, inlinedAt: !169)
!169 = distinct !DILocation(line: 106, column: 25, scope: !163)
!170 = !DILocation(line: 106, column: 24, scope: !163)
!171 = !DILocation(line: 113, column: 16, scope: !163)
!172 = !DILocation(line: 116, column: 16, scope: !163)
!173 = !DILocation(line: 116, column: 14, scope: !163)
!174 = !DILocation(line: 117, column: 5, scope: !163)
!175 = !DILocation(line: 118, column: 5, scope: !163)
!176 = !DILocation(line: 124, column: 35, scope: !163)
!177 = !DILocation(line: 125, column: 30, scope: !163)
!178 = !DILocation(line: 122, column: 13, scope: !163)
!179 = !DILocation(line: 122, column: 12, scope: !163)
!180 = !DILocation(line: 64, column: 18, scope: !54, inlinedAt: !181)
!181 = distinct !DILocation(line: 126, column: 9, scope: !163)
!182 = !DILocation(line: 64, column: 14, scope: !54, inlinedAt: !181)
!183 = !DILocation(line: 127, column: 5, scope: !163)
!184 = !DILocation(line: 128, column: 1, scope: !163)
