; ModuleID = 'SN.cu'
source_filename = "SN.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z17ExecuteFirstLayerPdPiS0_S0_S_(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4) local_unnamed_addr #0 !dbg !41 {
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !44
  %7 = shl nuw nsw i32 %6, 1, !dbg !48
  %8 = add nuw nsw i32 %7, 3, !dbg !49
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !50
  %10 = shl nuw i32 %9, 1, !dbg !53
  %11 = add i32 %10, 6
  %12 = icmp sgt i32 %10, 2147483641
  %13 = mul nuw nsw i32 %6, 111
  %14 = ashr exact i32 %10, 1
  %15 = add nsw i32 %14, %13
  %16 = tail call i32 @llvm.smax.i32(i32 %10, i32 %11), !dbg !54
  %17 = add nuw nsw i32 %7, 6
  br label %18, !dbg !54

18:                                               ; preds = %5, %35
  %19 = phi i32 [ 0, %5 ], [ %42, %35 ]
  %20 = mul nuw nsw i32 %19, 147
  %21 = add nuw nsw i32 %20, 24
  %22 = add nuw nsw i32 %20, 73
  %23 = add nuw nsw i32 %20, 122
  br label %25, !dbg !55

24:                                               ; preds = %35
  ret void, !dbg !56

25:                                               ; preds = %18, %44
  %26 = phi double [ 0.000000e+00, %18 ], [ %45, %44 ]
  %27 = phi i32 [ %7, %18 ], [ %46, %44 ]
  br i1 %12, label %44, label %28, !dbg !57

28:                                               ; preds = %25
  %29 = sub nsw i32 %27, %8
  %30 = mul nsw i32 %29, 7
  %31 = sub i32 %30, %10
  %32 = add i32 %31, -3
  %33 = icmp samesign ugt i32 %27, 226
  %34 = mul nuw nsw i32 %27, 227
  br label %48, !dbg !57

35:                                               ; preds = %44
  %36 = fcmp contract olt double %45, 0.000000e+00, !dbg !58
  %37 = select i1 %36, double 0.000000e+00, double %45, !dbg !58
  %38 = mul nuw nsw i32 %19, 12321, !dbg !59
  %39 = add nsw i32 %15, %38, !dbg !60
  %40 = sext i32 %39 to i64, !dbg !61
  %41 = getelementptr inbounds double, ptr %4, i64 %40, !dbg !61
  store double %37, ptr %41, align 8, !dbg !62, !tbaa !63
  %42 = add nuw nsw i32 %19, 1, !dbg !67
  %43 = icmp eq i32 %42, 96, !dbg !68
  br i1 %43, label %24, label %18, !dbg !54, !llvm.loop !69

44:                                               ; preds = %85, %25
  %45 = phi double [ %26, %25 ], [ %87, %85 ], !dbg !72
  %46 = add nuw nsw i32 %27, 1, !dbg !73
  %47 = icmp eq i32 %27, %17, !dbg !74
  br i1 %47, label %35, label %25, !dbg !55, !llvm.loop !75

48:                                               ; preds = %28, %85
  %49 = phi double [ %26, %28 ], [ %87, %85 ]
  %50 = phi i32 [ %10, %28 ], [ %88, %85 ]
  %51 = icmp slt i32 %50, 0, !dbg !77
  %52 = icmp samesign ugt i32 %50, 226
  %53 = or i1 %33, %52
  %54 = select i1 %51, i1 true, i1 %53, !dbg !77
  br i1 %54, label %85, label %55, !dbg !77

55:                                               ; preds = %48
  %56 = add i32 %32, %50, !dbg !78
  %57 = add nuw nsw i32 %50, %34, !dbg !79
  %58 = zext nneg i32 %57 to i64, !dbg !80
  %59 = getelementptr inbounds nuw i32, ptr %1, i64 %58, !dbg !80
  %60 = load i32, ptr %59, align 4, !dbg !80, !tbaa !81
  %61 = sitofp i32 %60 to double, !dbg !80
  %62 = add nsw i32 %21, %56, !dbg !83
  %63 = sext i32 %62 to i64, !dbg !84
  %64 = getelementptr inbounds double, ptr %0, i64 %63, !dbg !84
  %65 = load double, ptr %64, align 8, !dbg !84, !tbaa !63
  %66 = fmul contract double %65, %61, !dbg !85
  %67 = getelementptr inbounds nuw i32, ptr %2, i64 %58, !dbg !86
  %68 = load i32, ptr %67, align 4, !dbg !86, !tbaa !81
  %69 = sitofp i32 %68 to double, !dbg !86
  %70 = add nsw i32 %22, %56, !dbg !87
  %71 = sext i32 %70 to i64, !dbg !88
  %72 = getelementptr inbounds double, ptr %0, i64 %71, !dbg !88
  %73 = load double, ptr %72, align 8, !dbg !88, !tbaa !63
  %74 = fmul contract double %73, %69, !dbg !89
  %75 = fadd contract double %66, %74, !dbg !90
  %76 = getelementptr inbounds nuw i32, ptr %3, i64 %58, !dbg !91
  %77 = load i32, ptr %76, align 4, !dbg !91, !tbaa !81
  %78 = sitofp i32 %77 to double, !dbg !91
  %79 = add nsw i32 %23, %56, !dbg !92
  %80 = sext i32 %79 to i64, !dbg !93
  %81 = getelementptr inbounds double, ptr %0, i64 %80, !dbg !93
  %82 = load double, ptr %81, align 8, !dbg !93, !tbaa !63
  %83 = fmul contract double %82, %78, !dbg !94
  %84 = fadd contract double %75, %83, !dbg !95
  br label %85

85:                                               ; preds = %48, %55
  %86 = phi double [ %84, %55 ], [ 0.000000e+00, %48 ]
  %87 = fadd contract double %49, %86, !dbg !72
  %88 = add i32 %50, 1, !dbg !96
  %89 = icmp eq i32 %50, %16, !dbg !97
  br i1 %89, label %44, label %48, !dbg !57, !llvm.loop !98
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z8pooling1PdS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #1 !dbg !100 {
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !101
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !103
  %12 = and i32 %11, 1
  %13 = and i32 %12, %10
  %14 = icmp eq i32 %13, 0
  %15 = add nsw i32 %10, -1
  %16 = tail call i32 @llvm.umin.i32(i32 %10, i32 109)
  %17 = add nuw nsw i32 %16, 1
  %18 = icmp sgt i32 %15, %17
  %19 = add nsw i32 %11, -1
  %20 = tail call i32 @llvm.umin.i32(i32 %11, i32 109)
  %21 = add nuw nsw i32 %20, 1
  %22 = icmp sgt i32 %19, %21
  %23 = ashr exact i32 %15, 1
  %24 = mul nsw i32 %23, 55
  %25 = ashr exact i32 %19, 1
  %26 = add nsw i32 %24, %25
  br label %28, !dbg !105

27:                                               ; preds = %60
  tail call void @llvm.nvvm.barrier0(), !dbg !106
  ret void, !dbg !107

28:                                               ; preds = %9, %60
  %29 = phi i32 [ 0, %9 ], [ %61, %60 ]
  br i1 %14, label %60, label %30, !dbg !108

30:                                               ; preds = %28
  br i1 %18, label %54, label %31, !dbg !109

31:                                               ; preds = %30
  %32 = mul nuw nsw i32 %29, 12321
  br label %33, !dbg !109

33:                                               ; preds = %31, %50
  %34 = phi i32 [ %15, %31 ], [ %52, %50 ]
  %35 = phi double [ 0.000000e+00, %31 ], [ %51, %50 ]
  br i1 %22, label %50, label %36, !dbg !110

36:                                               ; preds = %33
  %37 = mul nsw i32 %34, 111
  %38 = add nsw i32 %37, %32
  br label %39, !dbg !110

39:                                               ; preds = %36, %39
  %40 = phi i32 [ %19, %36 ], [ %48, %39 ]
  %41 = phi double [ %35, %36 ], [ %47, %39 ]
  %42 = add nsw i32 %38, %40, !dbg !111
  %43 = sext i32 %42 to i64, !dbg !112
  %44 = getelementptr inbounds double, ptr %0, i64 %43, !dbg !112
  %45 = load double, ptr %44, align 8, !dbg !112, !tbaa !63
  %46 = fcmp contract olt double %41, %45, !dbg !113
  %47 = select i1 %46, double %45, double %41, !dbg !113
  %48 = add nsw i32 %40, 1, !dbg !114
  %49 = icmp sgt i32 %40, %20, !dbg !110
  br i1 %49, label %50, label %39, !dbg !110, !llvm.loop !115

50:                                               ; preds = %39, %33
  %51 = phi double [ %35, %33 ], [ %47, %39 ], !dbg !117
  %52 = add nsw i32 %34, 1, !dbg !118
  %53 = icmp sgt i32 %34, %16, !dbg !109
  br i1 %53, label %54, label %33, !dbg !109, !llvm.loop !119

54:                                               ; preds = %50, %30
  %55 = phi double [ 0.000000e+00, %30 ], [ %51, %50 ], !dbg !121
  %56 = mul nuw nsw i32 %29, 3025, !dbg !122
  %57 = add nsw i32 %26, %56, !dbg !123
  %58 = sext i32 %57 to i64, !dbg !124
  %59 = getelementptr inbounds double, ptr %1, i64 %58, !dbg !124
  store double %55, ptr %59, align 8, !dbg !125, !tbaa !63
  br label %60, !dbg !126

60:                                               ; preds = %28, %54
  %61 = add nuw nsw i32 %29, 1, !dbg !127
  %62 = icmp eq i32 %61, 96, !dbg !128
  br i1 %62, label %27, label %28, !dbg !105, !llvm.loop !129
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z22Executefire2squeeze1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !131 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !132
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !134
  %6 = mul nuw nsw i32 %4, 55
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !136

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = mul nuw nsw i32 %9, 96
  br label %21, !dbg !137

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !138
  ret void, !dbg !139

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !140
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !140
  %15 = mul nuw nsw i32 %9, 3025, !dbg !141
  %16 = add nuw nsw i32 %7, %15, !dbg !142
  %17 = zext nneg i32 %16 to i64, !dbg !143
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !143
  store double %14, ptr %18, align 8, !dbg !144, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !145
  %20 = icmp eq i32 %19, 16, !dbg !146
  br i1 %20, label %11, label %8, !dbg !136, !llvm.loop !147

21:                                               ; preds = %21, %8
  %22 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %23 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %24 = mul nuw nsw i32 %22, 3025, !dbg !149
  %25 = add nuw nsw i32 %7, %24, !dbg !150
  %26 = zext nneg i32 %25 to i64, !dbg !151
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !151
  %28 = load double, ptr %27, align 8, !dbg !151, !tbaa !63
  %29 = add nuw nsw i32 %22, %10, !dbg !152
  %30 = zext nneg i32 %29 to i64, !dbg !153
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !153
  %32 = load double, ptr %31, align 8, !dbg !153, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !154
  %34 = fadd contract double %23, %33, !dbg !155
  %35 = or disjoint i32 %22, 1, !dbg !156
  %36 = mul nuw nsw i32 %35, 3025, !dbg !149
  %37 = add nuw nsw i32 %7, %36, !dbg !150
  %38 = zext nneg i32 %37 to i64, !dbg !151
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !151
  %40 = load double, ptr %39, align 8, !dbg !151, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !152
  %42 = zext nneg i32 %41 to i64, !dbg !153
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !153
  %44 = load double, ptr %43, align 8, !dbg !153, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !154
  %46 = fadd contract double %34, %45, !dbg !155
  %47 = add nuw nsw i32 %22, 2, !dbg !156
  %48 = icmp eq i32 %47, 96, !dbg !157
  br i1 %48, label %12, label %21, !dbg !137, !llvm.loop !158
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire2expand1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !160 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !161
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !163
  %6 = mul nuw nsw i32 %4, 55
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !165

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 4
  br label %21, !dbg !166

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !167
  ret void, !dbg !168

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !169
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !169
  %15 = mul nuw nsw i32 %9, 3025, !dbg !170
  %16 = add nuw nsw i32 %7, %15, !dbg !171
  %17 = zext nneg i32 %16 to i64, !dbg !172
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !172
  store double %14, ptr %18, align 8, !dbg !173, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !174
  %20 = icmp eq i32 %19, 64, !dbg !175
  br i1 %20, label %11, label %8, !dbg !165, !llvm.loop !176

21:                                               ; preds = %21, %8
  %22 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %23 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %24 = mul nuw nsw i32 %23, 3025, !dbg !178
  %25 = add nuw nsw i32 %7, %24, !dbg !179
  %26 = zext nneg i32 %25 to i64, !dbg !180
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !180
  %28 = load double, ptr %27, align 8, !dbg !180, !tbaa !63
  %29 = add nuw nsw i32 %23, %10, !dbg !181
  %30 = zext nneg i32 %29 to i64, !dbg !182
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !182
  %32 = load double, ptr %31, align 8, !dbg !182, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !183
  %34 = fadd contract double %22, %33, !dbg !184
  %35 = or disjoint i32 %23, 1, !dbg !185
  %36 = mul nuw nsw i32 %35, 3025, !dbg !178
  %37 = add nuw nsw i32 %7, %36, !dbg !179
  %38 = zext nneg i32 %37 to i64, !dbg !180
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !180
  %40 = load double, ptr %39, align 8, !dbg !180, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !181
  %42 = zext nneg i32 %41 to i64, !dbg !182
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !182
  %44 = load double, ptr %43, align 8, !dbg !182, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !183
  %46 = fadd contract double %34, %45, !dbg !184
  %47 = add nuw nsw i32 %23, 2, !dbg !185
  %48 = icmp eq i32 %47, 16, !dbg !186
  br i1 %48, label %12, label %21, !dbg !166, !llvm.loop !187
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z21Executefire2expand3x3PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #0 !dbg !189 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !190
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !192
  %6 = add nsw i32 %4, -1
  %7 = add nsw i32 %5, -1
  %8 = mul nuw nsw i32 %4, 55
  %9 = add nuw nsw i32 %8, %5
  %10 = icmp samesign ugt i32 %5, 55
  %11 = icmp samesign ugt i32 %5, 54
  %12 = add nuw nsw i32 %5, 1
  %13 = icmp samesign ugt i32 %5, 53
  %14 = icmp samesign ugt i32 %4, 55
  %15 = mul nuw nsw i32 %6, 55
  %16 = or i32 %7, %6
  %17 = icmp slt i32 %16, 0
  %18 = or i1 %14, %10
  %19 = select i1 %17, i1 true, i1 %18
  %20 = icmp eq i32 %4, 0
  %21 = or i1 %14, %11
  %22 = select i1 %20, i1 true, i1 %21
  %23 = icmp eq i32 %4, 0
  %24 = or i1 %14, %13
  %25 = select i1 %23, i1 true, i1 %24
  %26 = icmp samesign ugt i32 %4, 54
  %27 = mul nuw nsw i32 %4, 55
  %28 = icmp eq i32 %5, 0
  %29 = or i1 %26, %10
  %30 = select i1 %28, i1 true, i1 %29
  %31 = or i1 %26, %11
  %32 = or i1 %26, %13
  %33 = icmp samesign ugt i32 %4, 53
  %34 = mul nuw nsw i32 %4, 55
  %35 = add nuw nsw i32 %34, 55
  %36 = icmp eq i32 %5, 0
  %37 = or i1 %33, %10
  %38 = select i1 %36, i1 true, i1 %37
  %39 = or i1 %33, %11
  %40 = or i1 %33, %13
  br label %41, !dbg !194

41:                                               ; preds = %3, %47
  %42 = phi i32 [ 0, %3 ], [ %54, %47 ]
  %43 = mul nuw nsw i32 %42, 144
  %44 = sub nsw i32 %43, %5
  %45 = add nsw i32 %44, 4
  br label %56, !dbg !195

46:                                               ; preds = %47
  ret void, !dbg !196

47:                                               ; preds = %181
  %48 = fcmp contract olt double %184, 0.000000e+00, !dbg !197
  %49 = select i1 %48, double 0.000000e+00, double %184, !dbg !197
  %50 = mul nuw nsw i32 %42, 3025, !dbg !198
  %51 = add nuw nsw i32 %9, %50, !dbg !199
  %52 = zext nneg i32 %51 to i64, !dbg !200
  %53 = getelementptr inbounds nuw double, ptr %1, i64 %52, !dbg !200
  store double %49, ptr %53, align 8, !dbg !201, !tbaa !63
  %54 = add nuw nsw i32 %42, 1, !dbg !202
  %55 = icmp eq i32 %54, 64, !dbg !203
  br i1 %55, label %46, label %41, !dbg !194, !llvm.loop !204

56:                                               ; preds = %41, %181
  %57 = phi double [ 0.000000e+00, %41 ], [ %184, %181 ]
  %58 = phi i32 [ 0, %41 ], [ %185, %181 ]
  %59 = mul nuw nsw i32 %58, 3025
  %60 = mul nuw nsw i32 %58, 9
  %61 = add nsw i32 %45, %60
  %62 = add nuw nsw i32 %15, %59
  %63 = add nsw i32 %61, -3
  br i1 %19, label %75, label %64, !dbg !206

64:                                               ; preds = %56
  %65 = add nsw i32 %62, %7, !dbg !207
  %66 = sext i32 %65 to i64, !dbg !208
  %67 = getelementptr inbounds double, ptr %2, i64 %66, !dbg !208
  %68 = load double, ptr %67, align 8, !dbg !208, !tbaa !63
  %69 = add i32 %63, %7, !dbg !209
  %70 = sext i32 %69 to i64, !dbg !210
  %71 = getelementptr inbounds double, ptr %0, i64 %70, !dbg !210
  %72 = load double, ptr %71, align 8, !dbg !210, !tbaa !63
  %73 = fmul contract double %68, %72, !dbg !211
  %74 = fadd contract double %73, 0.000000e+00, !dbg !212
  br label %75

75:                                               ; preds = %56, %64
  %76 = phi double [ %74, %64 ], [ 0.000000e+00, %56 ]
  br i1 %22, label %87, label %77, !dbg !206

77:                                               ; preds = %75
  %78 = add nuw nsw i32 %62, %5, !dbg !207
  %79 = zext nneg i32 %78 to i64, !dbg !208
  %80 = getelementptr inbounds nuw double, ptr %2, i64 %79, !dbg !208
  %81 = load double, ptr %80, align 8, !dbg !208, !tbaa !63
  %82 = add i32 %63, %5, !dbg !209
  %83 = sext i32 %82 to i64, !dbg !210
  %84 = getelementptr inbounds double, ptr %0, i64 %83, !dbg !210
  %85 = load double, ptr %84, align 8, !dbg !210, !tbaa !63
  %86 = fmul contract double %81, %85, !dbg !211
  br label %87

87:                                               ; preds = %75, %77
  %88 = phi double [ %86, %77 ], [ 0.000000e+00, %75 ]
  %89 = fadd contract double %76, %88, !dbg !212
  br i1 %25, label %100, label %90, !dbg !206

90:                                               ; preds = %87
  %91 = add nuw nsw i32 %62, %12, !dbg !207
  %92 = zext nneg i32 %91 to i64, !dbg !208
  %93 = getelementptr inbounds nuw double, ptr %2, i64 %92, !dbg !208
  %94 = load double, ptr %93, align 8, !dbg !208, !tbaa !63
  %95 = add i32 %63, %12, !dbg !209
  %96 = sext i32 %95 to i64, !dbg !210
  %97 = getelementptr inbounds double, ptr %0, i64 %96, !dbg !210
  %98 = load double, ptr %97, align 8, !dbg !210, !tbaa !63
  %99 = fmul contract double %94, %98, !dbg !211
  br label %100

100:                                              ; preds = %87, %90
  %101 = phi double [ %99, %90 ], [ 0.000000e+00, %87 ]
  %102 = fadd contract double %89, %101, !dbg !212
  %103 = add nuw nsw i32 %27, %59
  br i1 %30, label %114, label %104, !dbg !206

104:                                              ; preds = %100
  %105 = add nsw i32 %103, %7, !dbg !207
  %106 = sext i32 %105 to i64, !dbg !208
  %107 = getelementptr inbounds double, ptr %2, i64 %106, !dbg !208
  %108 = load double, ptr %107, align 8, !dbg !208, !tbaa !63
  %109 = add i32 %61, %7, !dbg !209
  %110 = sext i32 %109 to i64, !dbg !210
  %111 = getelementptr inbounds double, ptr %0, i64 %110, !dbg !210
  %112 = load double, ptr %111, align 8, !dbg !210, !tbaa !63
  %113 = fmul contract double %108, %112, !dbg !211
  br label %114

114:                                              ; preds = %104, %100
  %115 = phi double [ %113, %104 ], [ 0.000000e+00, %100 ]
  %116 = fadd contract double %102, %115, !dbg !212
  br i1 %31, label %127, label %117, !dbg !206

117:                                              ; preds = %114
  %118 = add nuw nsw i32 %103, %5, !dbg !207
  %119 = zext nneg i32 %118 to i64, !dbg !208
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !208
  %121 = load double, ptr %120, align 8, !dbg !208, !tbaa !63
  %122 = add i32 %61, %5, !dbg !209
  %123 = sext i32 %122 to i64, !dbg !210
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !210
  %125 = load double, ptr %124, align 8, !dbg !210, !tbaa !63
  %126 = fmul contract double %121, %125, !dbg !211
  br label %127

127:                                              ; preds = %117, %114
  %128 = phi double [ %126, %117 ], [ 0.000000e+00, %114 ]
  %129 = fadd contract double %116, %128, !dbg !212
  br i1 %32, label %140, label %130, !dbg !206

130:                                              ; preds = %127
  %131 = add nuw nsw i32 %103, %12, !dbg !207
  %132 = zext nneg i32 %131 to i64, !dbg !208
  %133 = getelementptr inbounds nuw double, ptr %2, i64 %132, !dbg !208
  %134 = load double, ptr %133, align 8, !dbg !208, !tbaa !63
  %135 = add i32 %61, %12, !dbg !209
  %136 = sext i32 %135 to i64, !dbg !210
  %137 = getelementptr inbounds double, ptr %0, i64 %136, !dbg !210
  %138 = load double, ptr %137, align 8, !dbg !210, !tbaa !63
  %139 = fmul contract double %134, %138, !dbg !211
  br label %140

140:                                              ; preds = %130, %127
  %141 = phi double [ %139, %130 ], [ 0.000000e+00, %127 ]
  %142 = fadd contract double %129, %141, !dbg !212
  %143 = add nuw nsw i32 %35, %59
  %144 = add nsw i32 %61, 3
  br i1 %38, label %155, label %145, !dbg !206

145:                                              ; preds = %140
  %146 = add nsw i32 %143, %7, !dbg !207
  %147 = sext i32 %146 to i64, !dbg !208
  %148 = getelementptr inbounds double, ptr %2, i64 %147, !dbg !208
  %149 = load double, ptr %148, align 8, !dbg !208, !tbaa !63
  %150 = add i32 %144, %7, !dbg !209
  %151 = sext i32 %150 to i64, !dbg !210
  %152 = getelementptr inbounds double, ptr %0, i64 %151, !dbg !210
  %153 = load double, ptr %152, align 8, !dbg !210, !tbaa !63
  %154 = fmul contract double %149, %153, !dbg !211
  br label %155

155:                                              ; preds = %145, %140
  %156 = phi double [ %154, %145 ], [ 0.000000e+00, %140 ]
  %157 = fadd contract double %142, %156, !dbg !212
  br i1 %39, label %168, label %158, !dbg !206

158:                                              ; preds = %155
  %159 = add nuw nsw i32 %143, %5, !dbg !207
  %160 = zext nneg i32 %159 to i64, !dbg !208
  %161 = getelementptr inbounds nuw double, ptr %2, i64 %160, !dbg !208
  %162 = load double, ptr %161, align 8, !dbg !208, !tbaa !63
  %163 = add i32 %144, %5, !dbg !209
  %164 = sext i32 %163 to i64, !dbg !210
  %165 = getelementptr inbounds double, ptr %0, i64 %164, !dbg !210
  %166 = load double, ptr %165, align 8, !dbg !210, !tbaa !63
  %167 = fmul contract double %162, %166, !dbg !211
  br label %168

168:                                              ; preds = %158, %155
  %169 = phi double [ %167, %158 ], [ 0.000000e+00, %155 ]
  %170 = fadd contract double %157, %169, !dbg !212
  br i1 %40, label %181, label %171, !dbg !206

171:                                              ; preds = %168
  %172 = add nuw nsw i32 %143, %12, !dbg !207
  %173 = zext nneg i32 %172 to i64, !dbg !208
  %174 = getelementptr inbounds nuw double, ptr %2, i64 %173, !dbg !208
  %175 = load double, ptr %174, align 8, !dbg !208, !tbaa !63
  %176 = add i32 %144, %12, !dbg !209
  %177 = sext i32 %176 to i64, !dbg !210
  %178 = getelementptr inbounds double, ptr %0, i64 %177, !dbg !210
  %179 = load double, ptr %178, align 8, !dbg !210, !tbaa !63
  %180 = fmul contract double %175, %179, !dbg !211
  br label %181

181:                                              ; preds = %171, %168
  %182 = phi double [ %180, %171 ], [ 0.000000e+00, %168 ]
  %183 = fadd contract double %170, %182, !dbg !212
  %184 = fadd contract double %57, %183, !dbg !213
  %185 = add nuw nsw i32 %58, 1, !dbg !214
  %186 = icmp eq i32 %185, 16, !dbg !215
  br i1 %186, label %47, label %56, !dbg !195, !llvm.loop !216
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z22Executefire3squeeze1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !218 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !219
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !221
  %6 = mul nuw nsw i32 %4, 55
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !223

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 7
  br label %21, !dbg !224

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !225
  ret void, !dbg !226

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !227
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !227
  %15 = mul nuw nsw i32 %9, 3025, !dbg !228
  %16 = add nuw nsw i32 %7, %15, !dbg !229
  %17 = zext nneg i32 %16 to i64, !dbg !230
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !230
  store double %14, ptr %18, align 8, !dbg !231, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !232
  %20 = icmp eq i32 %19, 16, !dbg !233
  br i1 %20, label %11, label %8, !dbg !223, !llvm.loop !234

21:                                               ; preds = %21, %8
  %22 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %23 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %24 = mul nuw nsw i32 %22, 3025, !dbg !236
  %25 = add nuw nsw i32 %7, %24, !dbg !237
  %26 = zext nneg i32 %25 to i64, !dbg !238
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !238
  %28 = load double, ptr %27, align 8, !dbg !238, !tbaa !63
  %29 = add nuw nsw i32 %22, %10, !dbg !239
  %30 = zext nneg i32 %29 to i64, !dbg !240
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !240
  %32 = load double, ptr %31, align 8, !dbg !240, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !241
  %34 = fadd contract double %23, %33, !dbg !242
  %35 = or disjoint i32 %22, 1, !dbg !243
  %36 = mul nuw nsw i32 %35, 3025, !dbg !236
  %37 = add nuw nsw i32 %7, %36, !dbg !237
  %38 = zext nneg i32 %37 to i64, !dbg !238
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !238
  %40 = load double, ptr %39, align 8, !dbg !238, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !239
  %42 = zext nneg i32 %41 to i64, !dbg !240
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !240
  %44 = load double, ptr %43, align 8, !dbg !240, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !241
  %46 = fadd contract double %34, %45, !dbg !242
  %47 = add nuw nsw i32 %22, 2, !dbg !243
  %48 = icmp eq i32 %47, 128, !dbg !244
  br i1 %48, label %12, label %21, !dbg !224, !llvm.loop !245
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire3expand1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !247 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !248
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !250
  %6 = mul nuw nsw i32 %4, 55
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !252

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 4
  br label %21, !dbg !253

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !254
  ret void, !dbg !255

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !256
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !256
  %15 = mul nuw nsw i32 %9, 3025, !dbg !257
  %16 = add nuw nsw i32 %7, %15, !dbg !258
  %17 = zext nneg i32 %16 to i64, !dbg !259
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !259
  store double %14, ptr %18, align 8, !dbg !260, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !261
  %20 = icmp eq i32 %19, 64, !dbg !262
  br i1 %20, label %11, label %8, !dbg !252, !llvm.loop !263

21:                                               ; preds = %21, %8
  %22 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %23 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %24 = mul nuw nsw i32 %23, 3025, !dbg !265
  %25 = add nuw nsw i32 %7, %24, !dbg !266
  %26 = zext nneg i32 %25 to i64, !dbg !267
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !267
  %28 = load double, ptr %27, align 8, !dbg !267, !tbaa !63
  %29 = add nuw nsw i32 %23, %10, !dbg !268
  %30 = zext nneg i32 %29 to i64, !dbg !269
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !269
  %32 = load double, ptr %31, align 8, !dbg !269, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !270
  %34 = fadd contract double %22, %33, !dbg !271
  %35 = or disjoint i32 %23, 1, !dbg !272
  %36 = mul nuw nsw i32 %35, 3025, !dbg !265
  %37 = add nuw nsw i32 %7, %36, !dbg !266
  %38 = zext nneg i32 %37 to i64, !dbg !267
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !267
  %40 = load double, ptr %39, align 8, !dbg !267, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !268
  %42 = zext nneg i32 %41 to i64, !dbg !269
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !269
  %44 = load double, ptr %43, align 8, !dbg !269, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !270
  %46 = fadd contract double %34, %45, !dbg !271
  %47 = add nuw nsw i32 %23, 2, !dbg !272
  %48 = icmp eq i32 %47, 16, !dbg !273
  br i1 %48, label %12, label %21, !dbg !253, !llvm.loop !274
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire3expand3x3PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !276 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !277
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !279
  %6 = add nsw i32 %4, -1
  %7 = add nsw i32 %5, -1
  %8 = mul nuw nsw i32 %4, 55
  %9 = add nuw nsw i32 %8, %5
  %10 = icmp samesign ugt i32 %5, 55
  %11 = icmp samesign ugt i32 %5, 54
  %12 = add nuw nsw i32 %5, 1
  %13 = icmp samesign ugt i32 %5, 53
  %14 = icmp samesign ugt i32 %4, 55
  %15 = mul nuw nsw i32 %6, 55
  %16 = or i32 %7, %6
  %17 = icmp slt i32 %16, 0
  %18 = or i1 %14, %10
  %19 = select i1 %17, i1 true, i1 %18
  %20 = icmp eq i32 %4, 0
  %21 = or i1 %14, %11
  %22 = select i1 %20, i1 true, i1 %21
  %23 = icmp eq i32 %4, 0
  %24 = or i1 %14, %13
  %25 = select i1 %23, i1 true, i1 %24
  %26 = icmp samesign ugt i32 %4, 54
  %27 = mul nuw nsw i32 %4, 55
  %28 = icmp eq i32 %5, 0
  %29 = or i1 %26, %10
  %30 = select i1 %28, i1 true, i1 %29
  %31 = or i1 %26, %11
  %32 = or i1 %26, %13
  %33 = icmp samesign ugt i32 %4, 53
  %34 = mul nuw nsw i32 %4, 55
  %35 = add nuw nsw i32 %34, 55
  %36 = icmp eq i32 %5, 0
  %37 = or i1 %33, %10
  %38 = select i1 %36, i1 true, i1 %37
  %39 = or i1 %33, %11
  %40 = or i1 %33, %13
  br label %41, !dbg !281

41:                                               ; preds = %3, %47
  %42 = phi i32 [ 0, %3 ], [ %54, %47 ]
  %43 = mul nuw nsw i32 %42, 144
  %44 = sub nsw i32 %43, %5
  %45 = add nsw i32 %44, 4
  br label %56, !dbg !282

46:                                               ; preds = %47
  tail call void @llvm.nvvm.barrier0(), !dbg !283
  ret void, !dbg !284

47:                                               ; preds = %181
  %48 = fcmp contract olt double %184, 0.000000e+00, !dbg !285
  %49 = select i1 %48, double 0.000000e+00, double %184, !dbg !285
  %50 = mul nuw nsw i32 %42, 3025, !dbg !286
  %51 = add nuw nsw i32 %9, %50, !dbg !287
  %52 = zext nneg i32 %51 to i64, !dbg !288
  %53 = getelementptr inbounds nuw double, ptr %1, i64 %52, !dbg !288
  store double %49, ptr %53, align 8, !dbg !289, !tbaa !63
  %54 = add nuw nsw i32 %42, 1, !dbg !290
  %55 = icmp eq i32 %54, 64, !dbg !291
  br i1 %55, label %46, label %41, !dbg !281, !llvm.loop !292

56:                                               ; preds = %41, %181
  %57 = phi double [ 0.000000e+00, %41 ], [ %184, %181 ]
  %58 = phi i32 [ 0, %41 ], [ %185, %181 ]
  %59 = mul nuw nsw i32 %58, 3025
  %60 = mul nuw nsw i32 %58, 9
  %61 = add nsw i32 %45, %60
  %62 = add nuw nsw i32 %15, %59
  %63 = add nsw i32 %61, -3
  br i1 %19, label %75, label %64, !dbg !294

64:                                               ; preds = %56
  %65 = add nsw i32 %62, %7, !dbg !295
  %66 = sext i32 %65 to i64, !dbg !296
  %67 = getelementptr inbounds double, ptr %2, i64 %66, !dbg !296
  %68 = load double, ptr %67, align 8, !dbg !296, !tbaa !63
  %69 = add i32 %63, %7, !dbg !297
  %70 = sext i32 %69 to i64, !dbg !298
  %71 = getelementptr inbounds double, ptr %0, i64 %70, !dbg !298
  %72 = load double, ptr %71, align 8, !dbg !298, !tbaa !63
  %73 = fmul contract double %68, %72, !dbg !299
  %74 = fadd contract double %73, 0.000000e+00, !dbg !300
  br label %75

75:                                               ; preds = %56, %64
  %76 = phi double [ %74, %64 ], [ 0.000000e+00, %56 ]
  br i1 %22, label %87, label %77, !dbg !294

77:                                               ; preds = %75
  %78 = add nuw nsw i32 %62, %5, !dbg !295
  %79 = zext nneg i32 %78 to i64, !dbg !296
  %80 = getelementptr inbounds nuw double, ptr %2, i64 %79, !dbg !296
  %81 = load double, ptr %80, align 8, !dbg !296, !tbaa !63
  %82 = add i32 %63, %5, !dbg !297
  %83 = sext i32 %82 to i64, !dbg !298
  %84 = getelementptr inbounds double, ptr %0, i64 %83, !dbg !298
  %85 = load double, ptr %84, align 8, !dbg !298, !tbaa !63
  %86 = fmul contract double %81, %85, !dbg !299
  br label %87

87:                                               ; preds = %75, %77
  %88 = phi double [ %86, %77 ], [ 0.000000e+00, %75 ]
  %89 = fadd contract double %76, %88, !dbg !300
  br i1 %25, label %100, label %90, !dbg !294

90:                                               ; preds = %87
  %91 = add nuw nsw i32 %62, %12, !dbg !295
  %92 = zext nneg i32 %91 to i64, !dbg !296
  %93 = getelementptr inbounds nuw double, ptr %2, i64 %92, !dbg !296
  %94 = load double, ptr %93, align 8, !dbg !296, !tbaa !63
  %95 = add i32 %63, %12, !dbg !297
  %96 = sext i32 %95 to i64, !dbg !298
  %97 = getelementptr inbounds double, ptr %0, i64 %96, !dbg !298
  %98 = load double, ptr %97, align 8, !dbg !298, !tbaa !63
  %99 = fmul contract double %94, %98, !dbg !299
  br label %100

100:                                              ; preds = %87, %90
  %101 = phi double [ %99, %90 ], [ 0.000000e+00, %87 ]
  %102 = fadd contract double %89, %101, !dbg !300
  %103 = add nuw nsw i32 %27, %59
  br i1 %30, label %114, label %104, !dbg !294

104:                                              ; preds = %100
  %105 = add nsw i32 %103, %7, !dbg !295
  %106 = sext i32 %105 to i64, !dbg !296
  %107 = getelementptr inbounds double, ptr %2, i64 %106, !dbg !296
  %108 = load double, ptr %107, align 8, !dbg !296, !tbaa !63
  %109 = add i32 %61, %7, !dbg !297
  %110 = sext i32 %109 to i64, !dbg !298
  %111 = getelementptr inbounds double, ptr %0, i64 %110, !dbg !298
  %112 = load double, ptr %111, align 8, !dbg !298, !tbaa !63
  %113 = fmul contract double %108, %112, !dbg !299
  br label %114

114:                                              ; preds = %104, %100
  %115 = phi double [ %113, %104 ], [ 0.000000e+00, %100 ]
  %116 = fadd contract double %102, %115, !dbg !300
  br i1 %31, label %127, label %117, !dbg !294

117:                                              ; preds = %114
  %118 = add nuw nsw i32 %103, %5, !dbg !295
  %119 = zext nneg i32 %118 to i64, !dbg !296
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !296
  %121 = load double, ptr %120, align 8, !dbg !296, !tbaa !63
  %122 = add i32 %61, %5, !dbg !297
  %123 = sext i32 %122 to i64, !dbg !298
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !298
  %125 = load double, ptr %124, align 8, !dbg !298, !tbaa !63
  %126 = fmul contract double %121, %125, !dbg !299
  br label %127

127:                                              ; preds = %117, %114
  %128 = phi double [ %126, %117 ], [ 0.000000e+00, %114 ]
  %129 = fadd contract double %116, %128, !dbg !300
  br i1 %32, label %140, label %130, !dbg !294

130:                                              ; preds = %127
  %131 = add nuw nsw i32 %103, %12, !dbg !295
  %132 = zext nneg i32 %131 to i64, !dbg !296
  %133 = getelementptr inbounds nuw double, ptr %2, i64 %132, !dbg !296
  %134 = load double, ptr %133, align 8, !dbg !296, !tbaa !63
  %135 = add i32 %61, %12, !dbg !297
  %136 = sext i32 %135 to i64, !dbg !298
  %137 = getelementptr inbounds double, ptr %0, i64 %136, !dbg !298
  %138 = load double, ptr %137, align 8, !dbg !298, !tbaa !63
  %139 = fmul contract double %134, %138, !dbg !299
  br label %140

140:                                              ; preds = %130, %127
  %141 = phi double [ %139, %130 ], [ 0.000000e+00, %127 ]
  %142 = fadd contract double %129, %141, !dbg !300
  %143 = add nuw nsw i32 %35, %59
  %144 = add nsw i32 %61, 3
  br i1 %38, label %155, label %145, !dbg !294

145:                                              ; preds = %140
  %146 = add nsw i32 %143, %7, !dbg !295
  %147 = sext i32 %146 to i64, !dbg !296
  %148 = getelementptr inbounds double, ptr %2, i64 %147, !dbg !296
  %149 = load double, ptr %148, align 8, !dbg !296, !tbaa !63
  %150 = add i32 %144, %7, !dbg !297
  %151 = sext i32 %150 to i64, !dbg !298
  %152 = getelementptr inbounds double, ptr %0, i64 %151, !dbg !298
  %153 = load double, ptr %152, align 8, !dbg !298, !tbaa !63
  %154 = fmul contract double %149, %153, !dbg !299
  br label %155

155:                                              ; preds = %145, %140
  %156 = phi double [ %154, %145 ], [ 0.000000e+00, %140 ]
  %157 = fadd contract double %142, %156, !dbg !300
  br i1 %39, label %168, label %158, !dbg !294

158:                                              ; preds = %155
  %159 = add nuw nsw i32 %143, %5, !dbg !295
  %160 = zext nneg i32 %159 to i64, !dbg !296
  %161 = getelementptr inbounds nuw double, ptr %2, i64 %160, !dbg !296
  %162 = load double, ptr %161, align 8, !dbg !296, !tbaa !63
  %163 = add i32 %144, %5, !dbg !297
  %164 = sext i32 %163 to i64, !dbg !298
  %165 = getelementptr inbounds double, ptr %0, i64 %164, !dbg !298
  %166 = load double, ptr %165, align 8, !dbg !298, !tbaa !63
  %167 = fmul contract double %162, %166, !dbg !299
  br label %168

168:                                              ; preds = %158, %155
  %169 = phi double [ %167, %158 ], [ 0.000000e+00, %155 ]
  %170 = fadd contract double %157, %169, !dbg !300
  br i1 %40, label %181, label %171, !dbg !294

171:                                              ; preds = %168
  %172 = add nuw nsw i32 %143, %12, !dbg !295
  %173 = zext nneg i32 %172 to i64, !dbg !296
  %174 = getelementptr inbounds nuw double, ptr %2, i64 %173, !dbg !296
  %175 = load double, ptr %174, align 8, !dbg !296, !tbaa !63
  %176 = add i32 %144, %12, !dbg !297
  %177 = sext i32 %176 to i64, !dbg !298
  %178 = getelementptr inbounds double, ptr %0, i64 %177, !dbg !298
  %179 = load double, ptr %178, align 8, !dbg !298, !tbaa !63
  %180 = fmul contract double %175, %179, !dbg !299
  br label %181

181:                                              ; preds = %171, %168
  %182 = phi double [ %180, %171 ], [ 0.000000e+00, %168 ]
  %183 = fadd contract double %170, %182, !dbg !300
  %184 = fadd contract double %57, %183, !dbg !301
  %185 = add nuw nsw i32 %58, 1, !dbg !302
  %186 = icmp eq i32 %185, 16, !dbg !303
  br i1 %186, label %47, label %56, !dbg !282, !llvm.loop !304
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z22Executefire4squeeze1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !306 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !307
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !309
  %6 = mul nuw nsw i32 %4, 55
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !311

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 7
  br label %21, !dbg !312

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !313
  ret void, !dbg !314

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !315
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !315
  %15 = mul nuw nsw i32 %9, 3025, !dbg !316
  %16 = add nuw nsw i32 %7, %15, !dbg !317
  %17 = zext nneg i32 %16 to i64, !dbg !318
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !318
  store double %14, ptr %18, align 8, !dbg !319, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !320
  %20 = icmp eq i32 %19, 32, !dbg !321
  br i1 %20, label %11, label %8, !dbg !311, !llvm.loop !322

21:                                               ; preds = %21, %8
  %22 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %23 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %24 = mul nuw nsw i32 %22, 3025, !dbg !324
  %25 = add nuw nsw i32 %7, %24, !dbg !325
  %26 = zext nneg i32 %25 to i64, !dbg !326
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !326
  %28 = load double, ptr %27, align 8, !dbg !326, !tbaa !63
  %29 = add nuw nsw i32 %22, %10, !dbg !327
  %30 = zext nneg i32 %29 to i64, !dbg !328
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !328
  %32 = load double, ptr %31, align 8, !dbg !328, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !329
  %34 = fadd contract double %23, %33, !dbg !330
  %35 = or disjoint i32 %22, 1, !dbg !331
  %36 = mul nuw nsw i32 %35, 3025, !dbg !324
  %37 = add nuw nsw i32 %7, %36, !dbg !325
  %38 = zext nneg i32 %37 to i64, !dbg !326
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !326
  %40 = load double, ptr %39, align 8, !dbg !326, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !327
  %42 = zext nneg i32 %41 to i64, !dbg !328
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !328
  %44 = load double, ptr %43, align 8, !dbg !328, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !329
  %46 = fadd contract double %34, %45, !dbg !330
  %47 = add nuw nsw i32 %22, 2, !dbg !331
  %48 = icmp eq i32 %47, 128, !dbg !332
  br i1 %48, label %12, label %21, !dbg !312, !llvm.loop !333
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire4expand1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !335 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !336
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !338
  %6 = mul nuw nsw i32 %4, 55
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !340

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 5
  br label %21, !dbg !341

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !342
  ret void, !dbg !343

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !344
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !344
  %15 = mul nuw nsw i32 %9, 3025, !dbg !345
  %16 = add nuw nsw i32 %7, %15, !dbg !346
  %17 = zext nneg i32 %16 to i64, !dbg !347
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !347
  store double %14, ptr %18, align 8, !dbg !348, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !349
  %20 = icmp eq i32 %19, 128, !dbg !350
  br i1 %20, label %11, label %8, !dbg !340, !llvm.loop !351

21:                                               ; preds = %21, %8
  %22 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %23 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %24 = mul nuw nsw i32 %23, 3025, !dbg !353
  %25 = add nuw nsw i32 %7, %24, !dbg !354
  %26 = zext nneg i32 %25 to i64, !dbg !355
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !355
  %28 = load double, ptr %27, align 8, !dbg !355, !tbaa !63
  %29 = add nuw nsw i32 %23, %10, !dbg !356
  %30 = zext nneg i32 %29 to i64, !dbg !357
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !357
  %32 = load double, ptr %31, align 8, !dbg !357, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !358
  %34 = fadd contract double %22, %33, !dbg !359
  %35 = or disjoint i32 %23, 1, !dbg !360
  %36 = mul nuw nsw i32 %35, 3025, !dbg !353
  %37 = add nuw nsw i32 %7, %36, !dbg !354
  %38 = zext nneg i32 %37 to i64, !dbg !355
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !355
  %40 = load double, ptr %39, align 8, !dbg !355, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !356
  %42 = zext nneg i32 %41 to i64, !dbg !357
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !357
  %44 = load double, ptr %43, align 8, !dbg !357, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !358
  %46 = fadd contract double %34, %45, !dbg !359
  %47 = add nuw nsw i32 %23, 2, !dbg !360
  %48 = icmp eq i32 %47, 32, !dbg !361
  br i1 %48, label %12, label %21, !dbg !341, !llvm.loop !362
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire4expand3x3PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !364 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !365
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !367
  %6 = add nsw i32 %4, -1
  %7 = add nsw i32 %5, -1
  %8 = mul nuw nsw i32 %4, 55
  %9 = add nuw nsw i32 %8, %5
  %10 = icmp samesign ugt i32 %5, 55
  %11 = icmp samesign ugt i32 %5, 54
  %12 = add nuw nsw i32 %5, 1
  %13 = icmp samesign ugt i32 %5, 53
  %14 = icmp samesign ugt i32 %4, 55
  %15 = mul nuw nsw i32 %6, 55
  %16 = or i32 %7, %6
  %17 = icmp slt i32 %16, 0
  %18 = or i1 %14, %10
  %19 = select i1 %17, i1 true, i1 %18
  %20 = icmp eq i32 %4, 0
  %21 = or i1 %14, %11
  %22 = select i1 %20, i1 true, i1 %21
  %23 = icmp eq i32 %4, 0
  %24 = or i1 %14, %13
  %25 = select i1 %23, i1 true, i1 %24
  %26 = icmp samesign ugt i32 %4, 54
  %27 = mul nuw nsw i32 %4, 55
  %28 = icmp eq i32 %5, 0
  %29 = or i1 %26, %10
  %30 = select i1 %28, i1 true, i1 %29
  %31 = or i1 %26, %11
  %32 = or i1 %26, %13
  %33 = icmp samesign ugt i32 %4, 53
  %34 = mul nuw nsw i32 %4, 55
  %35 = add nuw nsw i32 %34, 55
  %36 = icmp eq i32 %5, 0
  %37 = or i1 %33, %10
  %38 = select i1 %36, i1 true, i1 %37
  %39 = or i1 %33, %11
  %40 = or i1 %33, %13
  br label %41, !dbg !369

41:                                               ; preds = %3, %47
  %42 = phi i32 [ 0, %3 ], [ %54, %47 ]
  %43 = mul nuw nsw i32 %42, 288
  %44 = sub nsw i32 %43, %5
  %45 = add nsw i32 %44, 4
  br label %56, !dbg !370

46:                                               ; preds = %47
  tail call void @llvm.nvvm.barrier0(), !dbg !371
  ret void, !dbg !372

47:                                               ; preds = %181
  %48 = fcmp contract olt double %184, 0.000000e+00, !dbg !373
  %49 = select i1 %48, double 0.000000e+00, double %184, !dbg !373
  %50 = mul nuw nsw i32 %42, 3025, !dbg !374
  %51 = add nuw nsw i32 %9, %50, !dbg !375
  %52 = zext nneg i32 %51 to i64, !dbg !376
  %53 = getelementptr inbounds nuw double, ptr %1, i64 %52, !dbg !376
  store double %49, ptr %53, align 8, !dbg !377, !tbaa !63
  %54 = add nuw nsw i32 %42, 1, !dbg !378
  %55 = icmp eq i32 %54, 128, !dbg !379
  br i1 %55, label %46, label %41, !dbg !369, !llvm.loop !380

56:                                               ; preds = %41, %181
  %57 = phi double [ 0.000000e+00, %41 ], [ %184, %181 ]
  %58 = phi i32 [ 0, %41 ], [ %185, %181 ]
  %59 = mul nuw nsw i32 %58, 3025
  %60 = mul nuw nsw i32 %58, 9
  %61 = add nsw i32 %45, %60
  %62 = add nuw nsw i32 %15, %59
  %63 = add nsw i32 %61, -3
  br i1 %19, label %75, label %64, !dbg !382

64:                                               ; preds = %56
  %65 = add nsw i32 %62, %7, !dbg !383
  %66 = sext i32 %65 to i64, !dbg !384
  %67 = getelementptr inbounds double, ptr %2, i64 %66, !dbg !384
  %68 = load double, ptr %67, align 8, !dbg !384, !tbaa !63
  %69 = add i32 %63, %7, !dbg !385
  %70 = sext i32 %69 to i64, !dbg !386
  %71 = getelementptr inbounds double, ptr %0, i64 %70, !dbg !386
  %72 = load double, ptr %71, align 8, !dbg !386, !tbaa !63
  %73 = fmul contract double %68, %72, !dbg !387
  %74 = fadd contract double %73, 0.000000e+00, !dbg !388
  br label %75

75:                                               ; preds = %56, %64
  %76 = phi double [ %74, %64 ], [ 0.000000e+00, %56 ]
  br i1 %22, label %87, label %77, !dbg !382

77:                                               ; preds = %75
  %78 = add nuw nsw i32 %62, %5, !dbg !383
  %79 = zext nneg i32 %78 to i64, !dbg !384
  %80 = getelementptr inbounds nuw double, ptr %2, i64 %79, !dbg !384
  %81 = load double, ptr %80, align 8, !dbg !384, !tbaa !63
  %82 = add i32 %63, %5, !dbg !385
  %83 = sext i32 %82 to i64, !dbg !386
  %84 = getelementptr inbounds double, ptr %0, i64 %83, !dbg !386
  %85 = load double, ptr %84, align 8, !dbg !386, !tbaa !63
  %86 = fmul contract double %81, %85, !dbg !387
  br label %87

87:                                               ; preds = %75, %77
  %88 = phi double [ %86, %77 ], [ 0.000000e+00, %75 ]
  %89 = fadd contract double %76, %88, !dbg !388
  br i1 %25, label %100, label %90, !dbg !382

90:                                               ; preds = %87
  %91 = add nuw nsw i32 %62, %12, !dbg !383
  %92 = zext nneg i32 %91 to i64, !dbg !384
  %93 = getelementptr inbounds nuw double, ptr %2, i64 %92, !dbg !384
  %94 = load double, ptr %93, align 8, !dbg !384, !tbaa !63
  %95 = add i32 %63, %12, !dbg !385
  %96 = sext i32 %95 to i64, !dbg !386
  %97 = getelementptr inbounds double, ptr %0, i64 %96, !dbg !386
  %98 = load double, ptr %97, align 8, !dbg !386, !tbaa !63
  %99 = fmul contract double %94, %98, !dbg !387
  br label %100

100:                                              ; preds = %87, %90
  %101 = phi double [ %99, %90 ], [ 0.000000e+00, %87 ]
  %102 = fadd contract double %89, %101, !dbg !388
  %103 = add nuw nsw i32 %27, %59
  br i1 %30, label %114, label %104, !dbg !382

104:                                              ; preds = %100
  %105 = add nsw i32 %103, %7, !dbg !383
  %106 = sext i32 %105 to i64, !dbg !384
  %107 = getelementptr inbounds double, ptr %2, i64 %106, !dbg !384
  %108 = load double, ptr %107, align 8, !dbg !384, !tbaa !63
  %109 = add i32 %61, %7, !dbg !385
  %110 = sext i32 %109 to i64, !dbg !386
  %111 = getelementptr inbounds double, ptr %0, i64 %110, !dbg !386
  %112 = load double, ptr %111, align 8, !dbg !386, !tbaa !63
  %113 = fmul contract double %108, %112, !dbg !387
  br label %114

114:                                              ; preds = %104, %100
  %115 = phi double [ %113, %104 ], [ 0.000000e+00, %100 ]
  %116 = fadd contract double %102, %115, !dbg !388
  br i1 %31, label %127, label %117, !dbg !382

117:                                              ; preds = %114
  %118 = add nuw nsw i32 %103, %5, !dbg !383
  %119 = zext nneg i32 %118 to i64, !dbg !384
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !384
  %121 = load double, ptr %120, align 8, !dbg !384, !tbaa !63
  %122 = add i32 %61, %5, !dbg !385
  %123 = sext i32 %122 to i64, !dbg !386
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !386
  %125 = load double, ptr %124, align 8, !dbg !386, !tbaa !63
  %126 = fmul contract double %121, %125, !dbg !387
  br label %127

127:                                              ; preds = %117, %114
  %128 = phi double [ %126, %117 ], [ 0.000000e+00, %114 ]
  %129 = fadd contract double %116, %128, !dbg !388
  br i1 %32, label %140, label %130, !dbg !382

130:                                              ; preds = %127
  %131 = add nuw nsw i32 %103, %12, !dbg !383
  %132 = zext nneg i32 %131 to i64, !dbg !384
  %133 = getelementptr inbounds nuw double, ptr %2, i64 %132, !dbg !384
  %134 = load double, ptr %133, align 8, !dbg !384, !tbaa !63
  %135 = add i32 %61, %12, !dbg !385
  %136 = sext i32 %135 to i64, !dbg !386
  %137 = getelementptr inbounds double, ptr %0, i64 %136, !dbg !386
  %138 = load double, ptr %137, align 8, !dbg !386, !tbaa !63
  %139 = fmul contract double %134, %138, !dbg !387
  br label %140

140:                                              ; preds = %130, %127
  %141 = phi double [ %139, %130 ], [ 0.000000e+00, %127 ]
  %142 = fadd contract double %129, %141, !dbg !388
  %143 = add nuw nsw i32 %35, %59
  %144 = add nsw i32 %61, 3
  br i1 %38, label %155, label %145, !dbg !382

145:                                              ; preds = %140
  %146 = add nsw i32 %143, %7, !dbg !383
  %147 = sext i32 %146 to i64, !dbg !384
  %148 = getelementptr inbounds double, ptr %2, i64 %147, !dbg !384
  %149 = load double, ptr %148, align 8, !dbg !384, !tbaa !63
  %150 = add i32 %144, %7, !dbg !385
  %151 = sext i32 %150 to i64, !dbg !386
  %152 = getelementptr inbounds double, ptr %0, i64 %151, !dbg !386
  %153 = load double, ptr %152, align 8, !dbg !386, !tbaa !63
  %154 = fmul contract double %149, %153, !dbg !387
  br label %155

155:                                              ; preds = %145, %140
  %156 = phi double [ %154, %145 ], [ 0.000000e+00, %140 ]
  %157 = fadd contract double %142, %156, !dbg !388
  br i1 %39, label %168, label %158, !dbg !382

158:                                              ; preds = %155
  %159 = add nuw nsw i32 %143, %5, !dbg !383
  %160 = zext nneg i32 %159 to i64, !dbg !384
  %161 = getelementptr inbounds nuw double, ptr %2, i64 %160, !dbg !384
  %162 = load double, ptr %161, align 8, !dbg !384, !tbaa !63
  %163 = add i32 %144, %5, !dbg !385
  %164 = sext i32 %163 to i64, !dbg !386
  %165 = getelementptr inbounds double, ptr %0, i64 %164, !dbg !386
  %166 = load double, ptr %165, align 8, !dbg !386, !tbaa !63
  %167 = fmul contract double %162, %166, !dbg !387
  br label %168

168:                                              ; preds = %158, %155
  %169 = phi double [ %167, %158 ], [ 0.000000e+00, %155 ]
  %170 = fadd contract double %157, %169, !dbg !388
  br i1 %40, label %181, label %171, !dbg !382

171:                                              ; preds = %168
  %172 = add nuw nsw i32 %143, %12, !dbg !383
  %173 = zext nneg i32 %172 to i64, !dbg !384
  %174 = getelementptr inbounds nuw double, ptr %2, i64 %173, !dbg !384
  %175 = load double, ptr %174, align 8, !dbg !384, !tbaa !63
  %176 = add i32 %144, %12, !dbg !385
  %177 = sext i32 %176 to i64, !dbg !386
  %178 = getelementptr inbounds double, ptr %0, i64 %177, !dbg !386
  %179 = load double, ptr %178, align 8, !dbg !386, !tbaa !63
  %180 = fmul contract double %175, %179, !dbg !387
  br label %181

181:                                              ; preds = %171, %168
  %182 = phi double [ %180, %171 ], [ 0.000000e+00, %168 ]
  %183 = fadd contract double %170, %182, !dbg !388
  %184 = fadd contract double %57, %183, !dbg !389
  %185 = add nuw nsw i32 %58, 1, !dbg !390
  %186 = icmp eq i32 %185, 32, !dbg !391
  br i1 %186, label %47, label %56, !dbg !370, !llvm.loop !392
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z8pooling4PdS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #1 !dbg !394 {
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !395
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !397
  %12 = and i32 %11, 1
  %13 = and i32 %12, %10
  %14 = icmp eq i32 %13, 0
  %15 = add nsw i32 %10, -1
  %16 = tail call i32 @llvm.umin.i32(i32 %10, i32 53)
  %17 = add nuw nsw i32 %16, 1
  %18 = icmp sgt i32 %15, %17
  %19 = add nsw i32 %11, -1
  %20 = tail call i32 @llvm.umin.i32(i32 %11, i32 53)
  %21 = add nuw nsw i32 %20, 1
  %22 = icmp sgt i32 %19, %21
  %23 = ashr exact i32 %15, 1
  %24 = mul nsw i32 %23, 27
  %25 = ashr exact i32 %19, 1
  %26 = add nsw i32 %24, %25
  br label %28, !dbg !399

27:                                               ; preds = %60
  tail call void @llvm.nvvm.barrier0(), !dbg !400
  ret void, !dbg !401

28:                                               ; preds = %9, %60
  %29 = phi i32 [ 0, %9 ], [ %61, %60 ]
  br i1 %14, label %60, label %30, !dbg !402

30:                                               ; preds = %28
  br i1 %18, label %54, label %31, !dbg !403

31:                                               ; preds = %30
  %32 = mul nuw nsw i32 %29, 3025
  br label %33, !dbg !403

33:                                               ; preds = %31, %50
  %34 = phi i32 [ %15, %31 ], [ %52, %50 ]
  %35 = phi double [ 0.000000e+00, %31 ], [ %51, %50 ]
  br i1 %22, label %50, label %36, !dbg !404

36:                                               ; preds = %33
  %37 = mul nsw i32 %34, 55
  %38 = add nsw i32 %37, %32
  br label %39, !dbg !404

39:                                               ; preds = %36, %39
  %40 = phi i32 [ %19, %36 ], [ %48, %39 ]
  %41 = phi double [ %35, %36 ], [ %47, %39 ]
  %42 = add nsw i32 %38, %40, !dbg !405
  %43 = sext i32 %42 to i64, !dbg !406
  %44 = getelementptr inbounds double, ptr %0, i64 %43, !dbg !406
  %45 = load double, ptr %44, align 8, !dbg !406, !tbaa !63
  %46 = fcmp contract olt double %41, %45, !dbg !407
  %47 = select i1 %46, double %45, double %41, !dbg !407
  %48 = add nsw i32 %40, 1, !dbg !408
  %49 = icmp sgt i32 %40, %20, !dbg !404
  br i1 %49, label %50, label %39, !dbg !404, !llvm.loop !409

50:                                               ; preds = %39, %33
  %51 = phi double [ %35, %33 ], [ %47, %39 ], !dbg !411
  %52 = add nsw i32 %34, 1, !dbg !412
  %53 = icmp sgt i32 %34, %16, !dbg !403
  br i1 %53, label %54, label %33, !dbg !403, !llvm.loop !413

54:                                               ; preds = %50, %30
  %55 = phi double [ 0.000000e+00, %30 ], [ %51, %50 ], !dbg !415
  %56 = mul nuw nsw i32 %29, 729, !dbg !416
  %57 = add nsw i32 %26, %56, !dbg !417
  %58 = sext i32 %57 to i64, !dbg !418
  %59 = getelementptr inbounds double, ptr %1, i64 %58, !dbg !418
  store double %55, ptr %59, align 8, !dbg !419, !tbaa !63
  br label %60, !dbg !420

60:                                               ; preds = %28, %54
  %61 = add nuw nsw i32 %29, 1, !dbg !421
  %62 = icmp eq i32 %61, 256, !dbg !422
  br i1 %62, label %27, label %28, !dbg !399, !llvm.loop !423
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z22Executefire5squeeze1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !425 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !426
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !428
  %6 = mul nuw nsw i32 %4, 27
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !430

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 8
  br label %21, !dbg !431

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !432
  ret void, !dbg !433

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !434
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !434
  %15 = mul nuw nsw i32 %9, 729, !dbg !435
  %16 = add nuw nsw i32 %7, %15, !dbg !436
  %17 = zext nneg i32 %16 to i64, !dbg !437
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !437
  store double %14, ptr %18, align 8, !dbg !438, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !439
  %20 = icmp eq i32 %19, 32, !dbg !440
  br i1 %20, label %11, label %8, !dbg !430, !llvm.loop !441

21:                                               ; preds = %21, %8
  %22 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %23 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %24 = mul nuw nsw i32 %22, 729, !dbg !443
  %25 = add nuw nsw i32 %7, %24, !dbg !444
  %26 = zext nneg i32 %25 to i64, !dbg !445
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !445
  %28 = load double, ptr %27, align 8, !dbg !445, !tbaa !63
  %29 = add nuw nsw i32 %22, %10, !dbg !446
  %30 = zext nneg i32 %29 to i64, !dbg !447
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !447
  %32 = load double, ptr %31, align 8, !dbg !447, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !448
  %34 = fadd contract double %23, %33, !dbg !449
  %35 = or disjoint i32 %22, 1, !dbg !450
  %36 = mul nuw nsw i32 %35, 729, !dbg !443
  %37 = add nuw nsw i32 %7, %36, !dbg !444
  %38 = zext nneg i32 %37 to i64, !dbg !445
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !445
  %40 = load double, ptr %39, align 8, !dbg !445, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !446
  %42 = zext nneg i32 %41 to i64, !dbg !447
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !447
  %44 = load double, ptr %43, align 8, !dbg !447, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !448
  %46 = fadd contract double %34, %45, !dbg !449
  %47 = add nuw nsw i32 %22, 2, !dbg !450
  %48 = icmp eq i32 %47, 256, !dbg !451
  br i1 %48, label %12, label %21, !dbg !431, !llvm.loop !452
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire5expand1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !454 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !455
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !457
  %6 = mul nuw nsw i32 %4, 27
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !459

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 5
  br label %21, !dbg !460

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !461
  ret void, !dbg !462

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !463
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !463
  %15 = mul nuw nsw i32 %9, 729, !dbg !464
  %16 = add nuw nsw i32 %7, %15, !dbg !465
  %17 = zext nneg i32 %16 to i64, !dbg !466
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !466
  store double %14, ptr %18, align 8, !dbg !467, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !468
  %20 = icmp eq i32 %19, 128, !dbg !469
  br i1 %20, label %11, label %8, !dbg !459, !llvm.loop !470

21:                                               ; preds = %21, %8
  %22 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %23 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %24 = mul nuw nsw i32 %23, 729, !dbg !472
  %25 = add nuw nsw i32 %7, %24, !dbg !473
  %26 = zext nneg i32 %25 to i64, !dbg !474
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !474
  %28 = load double, ptr %27, align 8, !dbg !474, !tbaa !63
  %29 = add nuw nsw i32 %23, %10, !dbg !475
  %30 = zext nneg i32 %29 to i64, !dbg !476
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !476
  %32 = load double, ptr %31, align 8, !dbg !476, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !477
  %34 = fadd contract double %22, %33, !dbg !478
  %35 = or disjoint i32 %23, 1, !dbg !479
  %36 = mul nuw nsw i32 %35, 729, !dbg !472
  %37 = add nuw nsw i32 %7, %36, !dbg !473
  %38 = zext nneg i32 %37 to i64, !dbg !474
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !474
  %40 = load double, ptr %39, align 8, !dbg !474, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !475
  %42 = zext nneg i32 %41 to i64, !dbg !476
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !476
  %44 = load double, ptr %43, align 8, !dbg !476, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !477
  %46 = fadd contract double %34, %45, !dbg !478
  %47 = add nuw nsw i32 %23, 2, !dbg !479
  %48 = icmp eq i32 %47, 32, !dbg !480
  br i1 %48, label %12, label %21, !dbg !460, !llvm.loop !481
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire5expand3x3PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !483 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !484
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !486
  %6 = add nsw i32 %4, -1
  %7 = add nsw i32 %5, -1
  %8 = mul nuw nsw i32 %4, 27
  %9 = add nuw nsw i32 %8, %5
  %10 = icmp samesign ugt i32 %5, 27
  %11 = icmp samesign ugt i32 %5, 26
  %12 = add nuw nsw i32 %5, 1
  %13 = icmp samesign ugt i32 %5, 25
  %14 = icmp samesign ugt i32 %4, 27
  %15 = mul nuw nsw i32 %6, 27
  %16 = or i32 %7, %6
  %17 = icmp slt i32 %16, 0
  %18 = or i1 %14, %10
  %19 = select i1 %17, i1 true, i1 %18
  %20 = icmp eq i32 %4, 0
  %21 = or i1 %14, %11
  %22 = select i1 %20, i1 true, i1 %21
  %23 = icmp eq i32 %4, 0
  %24 = or i1 %14, %13
  %25 = select i1 %23, i1 true, i1 %24
  %26 = icmp samesign ugt i32 %4, 26
  %27 = mul nuw nsw i32 %4, 27
  %28 = icmp eq i32 %5, 0
  %29 = or i1 %26, %10
  %30 = select i1 %28, i1 true, i1 %29
  %31 = or i1 %26, %11
  %32 = or i1 %26, %13
  %33 = icmp samesign ugt i32 %4, 25
  %34 = mul nuw nsw i32 %4, 27
  %35 = add nuw nsw i32 %34, 27
  %36 = icmp eq i32 %5, 0
  %37 = or i1 %33, %10
  %38 = select i1 %36, i1 true, i1 %37
  %39 = or i1 %33, %11
  %40 = or i1 %33, %13
  br label %41, !dbg !488

41:                                               ; preds = %3, %47
  %42 = phi i32 [ 0, %3 ], [ %54, %47 ]
  %43 = mul nuw nsw i32 %42, 288
  %44 = sub nsw i32 %43, %5
  %45 = add nsw i32 %44, 4
  br label %56, !dbg !489

46:                                               ; preds = %47
  tail call void @llvm.nvvm.barrier0(), !dbg !490
  ret void, !dbg !491

47:                                               ; preds = %181
  %48 = fcmp contract olt double %184, 0.000000e+00, !dbg !492
  %49 = select i1 %48, double 0.000000e+00, double %184, !dbg !492
  %50 = mul nuw nsw i32 %42, 729, !dbg !493
  %51 = add nuw nsw i32 %9, %50, !dbg !494
  %52 = zext nneg i32 %51 to i64, !dbg !495
  %53 = getelementptr inbounds nuw double, ptr %1, i64 %52, !dbg !495
  store double %49, ptr %53, align 8, !dbg !496, !tbaa !63
  %54 = add nuw nsw i32 %42, 1, !dbg !497
  %55 = icmp eq i32 %54, 128, !dbg !498
  br i1 %55, label %46, label %41, !dbg !488, !llvm.loop !499

56:                                               ; preds = %41, %181
  %57 = phi double [ 0.000000e+00, %41 ], [ %184, %181 ]
  %58 = phi i32 [ 0, %41 ], [ %185, %181 ]
  %59 = mul nuw nsw i32 %58, 729
  %60 = mul nuw nsw i32 %58, 9
  %61 = add nsw i32 %45, %60
  %62 = add nuw nsw i32 %15, %59
  %63 = add nsw i32 %61, -3
  br i1 %19, label %75, label %64, !dbg !501

64:                                               ; preds = %56
  %65 = add nsw i32 %62, %7, !dbg !502
  %66 = sext i32 %65 to i64, !dbg !503
  %67 = getelementptr inbounds double, ptr %2, i64 %66, !dbg !503
  %68 = load double, ptr %67, align 8, !dbg !503, !tbaa !63
  %69 = add i32 %63, %7, !dbg !504
  %70 = sext i32 %69 to i64, !dbg !505
  %71 = getelementptr inbounds double, ptr %0, i64 %70, !dbg !505
  %72 = load double, ptr %71, align 8, !dbg !505, !tbaa !63
  %73 = fmul contract double %68, %72, !dbg !506
  %74 = fadd contract double %73, 0.000000e+00, !dbg !507
  br label %75

75:                                               ; preds = %56, %64
  %76 = phi double [ %74, %64 ], [ 0.000000e+00, %56 ]
  br i1 %22, label %87, label %77, !dbg !501

77:                                               ; preds = %75
  %78 = add nuw nsw i32 %62, %5, !dbg !502
  %79 = zext nneg i32 %78 to i64, !dbg !503
  %80 = getelementptr inbounds nuw double, ptr %2, i64 %79, !dbg !503
  %81 = load double, ptr %80, align 8, !dbg !503, !tbaa !63
  %82 = add i32 %63, %5, !dbg !504
  %83 = sext i32 %82 to i64, !dbg !505
  %84 = getelementptr inbounds double, ptr %0, i64 %83, !dbg !505
  %85 = load double, ptr %84, align 8, !dbg !505, !tbaa !63
  %86 = fmul contract double %81, %85, !dbg !506
  br label %87

87:                                               ; preds = %75, %77
  %88 = phi double [ %86, %77 ], [ 0.000000e+00, %75 ]
  %89 = fadd contract double %76, %88, !dbg !507
  br i1 %25, label %100, label %90, !dbg !501

90:                                               ; preds = %87
  %91 = add nuw nsw i32 %62, %12, !dbg !502
  %92 = zext nneg i32 %91 to i64, !dbg !503
  %93 = getelementptr inbounds nuw double, ptr %2, i64 %92, !dbg !503
  %94 = load double, ptr %93, align 8, !dbg !503, !tbaa !63
  %95 = add i32 %63, %12, !dbg !504
  %96 = sext i32 %95 to i64, !dbg !505
  %97 = getelementptr inbounds double, ptr %0, i64 %96, !dbg !505
  %98 = load double, ptr %97, align 8, !dbg !505, !tbaa !63
  %99 = fmul contract double %94, %98, !dbg !506
  br label %100

100:                                              ; preds = %87, %90
  %101 = phi double [ %99, %90 ], [ 0.000000e+00, %87 ]
  %102 = fadd contract double %89, %101, !dbg !507
  %103 = add nuw nsw i32 %27, %59
  br i1 %30, label %114, label %104, !dbg !501

104:                                              ; preds = %100
  %105 = add nsw i32 %103, %7, !dbg !502
  %106 = sext i32 %105 to i64, !dbg !503
  %107 = getelementptr inbounds double, ptr %2, i64 %106, !dbg !503
  %108 = load double, ptr %107, align 8, !dbg !503, !tbaa !63
  %109 = add i32 %61, %7, !dbg !504
  %110 = sext i32 %109 to i64, !dbg !505
  %111 = getelementptr inbounds double, ptr %0, i64 %110, !dbg !505
  %112 = load double, ptr %111, align 8, !dbg !505, !tbaa !63
  %113 = fmul contract double %108, %112, !dbg !506
  br label %114

114:                                              ; preds = %104, %100
  %115 = phi double [ %113, %104 ], [ 0.000000e+00, %100 ]
  %116 = fadd contract double %102, %115, !dbg !507
  br i1 %31, label %127, label %117, !dbg !501

117:                                              ; preds = %114
  %118 = add nuw nsw i32 %103, %5, !dbg !502
  %119 = zext nneg i32 %118 to i64, !dbg !503
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !503
  %121 = load double, ptr %120, align 8, !dbg !503, !tbaa !63
  %122 = add i32 %61, %5, !dbg !504
  %123 = sext i32 %122 to i64, !dbg !505
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !505
  %125 = load double, ptr %124, align 8, !dbg !505, !tbaa !63
  %126 = fmul contract double %121, %125, !dbg !506
  br label %127

127:                                              ; preds = %117, %114
  %128 = phi double [ %126, %117 ], [ 0.000000e+00, %114 ]
  %129 = fadd contract double %116, %128, !dbg !507
  br i1 %32, label %140, label %130, !dbg !501

130:                                              ; preds = %127
  %131 = add nuw nsw i32 %103, %12, !dbg !502
  %132 = zext nneg i32 %131 to i64, !dbg !503
  %133 = getelementptr inbounds nuw double, ptr %2, i64 %132, !dbg !503
  %134 = load double, ptr %133, align 8, !dbg !503, !tbaa !63
  %135 = add i32 %61, %12, !dbg !504
  %136 = sext i32 %135 to i64, !dbg !505
  %137 = getelementptr inbounds double, ptr %0, i64 %136, !dbg !505
  %138 = load double, ptr %137, align 8, !dbg !505, !tbaa !63
  %139 = fmul contract double %134, %138, !dbg !506
  br label %140

140:                                              ; preds = %130, %127
  %141 = phi double [ %139, %130 ], [ 0.000000e+00, %127 ]
  %142 = fadd contract double %129, %141, !dbg !507
  %143 = add nuw nsw i32 %35, %59
  %144 = add nsw i32 %61, 3
  br i1 %38, label %155, label %145, !dbg !501

145:                                              ; preds = %140
  %146 = add nsw i32 %143, %7, !dbg !502
  %147 = sext i32 %146 to i64, !dbg !503
  %148 = getelementptr inbounds double, ptr %2, i64 %147, !dbg !503
  %149 = load double, ptr %148, align 8, !dbg !503, !tbaa !63
  %150 = add i32 %144, %7, !dbg !504
  %151 = sext i32 %150 to i64, !dbg !505
  %152 = getelementptr inbounds double, ptr %0, i64 %151, !dbg !505
  %153 = load double, ptr %152, align 8, !dbg !505, !tbaa !63
  %154 = fmul contract double %149, %153, !dbg !506
  br label %155

155:                                              ; preds = %145, %140
  %156 = phi double [ %154, %145 ], [ 0.000000e+00, %140 ]
  %157 = fadd contract double %142, %156, !dbg !507
  br i1 %39, label %168, label %158, !dbg !501

158:                                              ; preds = %155
  %159 = add nuw nsw i32 %143, %5, !dbg !502
  %160 = zext nneg i32 %159 to i64, !dbg !503
  %161 = getelementptr inbounds nuw double, ptr %2, i64 %160, !dbg !503
  %162 = load double, ptr %161, align 8, !dbg !503, !tbaa !63
  %163 = add i32 %144, %5, !dbg !504
  %164 = sext i32 %163 to i64, !dbg !505
  %165 = getelementptr inbounds double, ptr %0, i64 %164, !dbg !505
  %166 = load double, ptr %165, align 8, !dbg !505, !tbaa !63
  %167 = fmul contract double %162, %166, !dbg !506
  br label %168

168:                                              ; preds = %158, %155
  %169 = phi double [ %167, %158 ], [ 0.000000e+00, %155 ]
  %170 = fadd contract double %157, %169, !dbg !507
  br i1 %40, label %181, label %171, !dbg !501

171:                                              ; preds = %168
  %172 = add nuw nsw i32 %143, %12, !dbg !502
  %173 = zext nneg i32 %172 to i64, !dbg !503
  %174 = getelementptr inbounds nuw double, ptr %2, i64 %173, !dbg !503
  %175 = load double, ptr %174, align 8, !dbg !503, !tbaa !63
  %176 = add i32 %144, %12, !dbg !504
  %177 = sext i32 %176 to i64, !dbg !505
  %178 = getelementptr inbounds double, ptr %0, i64 %177, !dbg !505
  %179 = load double, ptr %178, align 8, !dbg !505, !tbaa !63
  %180 = fmul contract double %175, %179, !dbg !506
  br label %181

181:                                              ; preds = %171, %168
  %182 = phi double [ %180, %171 ], [ 0.000000e+00, %168 ]
  %183 = fadd contract double %170, %182, !dbg !507
  %184 = fadd contract double %57, %183, !dbg !508
  %185 = add nuw nsw i32 %58, 1, !dbg !509
  %186 = icmp eq i32 %185, 32, !dbg !510
  br i1 %186, label %47, label %56, !dbg !489, !llvm.loop !511
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z22Executefire6squeeze1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !513 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !514
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !516
  %6 = mul nuw nsw i32 %4, 27
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !518

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 8
  br label %21, !dbg !519

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !520
  ret void, !dbg !521

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !522
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !522
  %15 = mul nuw nsw i32 %9, 729, !dbg !523
  %16 = add nuw nsw i32 %7, %15, !dbg !524
  %17 = zext nneg i32 %16 to i64, !dbg !525
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !525
  store double %14, ptr %18, align 8, !dbg !526, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !527
  %20 = icmp eq i32 %19, 48, !dbg !528
  br i1 %20, label %11, label %8, !dbg !518, !llvm.loop !529

21:                                               ; preds = %21, %8
  %22 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %23 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %24 = mul nuw nsw i32 %22, 729, !dbg !531
  %25 = add nuw nsw i32 %7, %24, !dbg !532
  %26 = zext nneg i32 %25 to i64, !dbg !533
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !533
  %28 = load double, ptr %27, align 8, !dbg !533, !tbaa !63
  %29 = add nuw nsw i32 %22, %10, !dbg !534
  %30 = zext nneg i32 %29 to i64, !dbg !535
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !535
  %32 = load double, ptr %31, align 8, !dbg !535, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !536
  %34 = fadd contract double %23, %33, !dbg !537
  %35 = or disjoint i32 %22, 1, !dbg !538
  %36 = mul nuw nsw i32 %35, 729, !dbg !531
  %37 = add nuw nsw i32 %7, %36, !dbg !532
  %38 = zext nneg i32 %37 to i64, !dbg !533
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !533
  %40 = load double, ptr %39, align 8, !dbg !533, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !534
  %42 = zext nneg i32 %41 to i64, !dbg !535
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !535
  %44 = load double, ptr %43, align 8, !dbg !535, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !536
  %46 = fadd contract double %34, %45, !dbg !537
  %47 = add nuw nsw i32 %22, 2, !dbg !538
  %48 = icmp eq i32 %47, 256, !dbg !539
  br i1 %48, label %12, label %21, !dbg !519, !llvm.loop !540
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire6expand1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !542 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !543
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !545
  %6 = mul nuw nsw i32 %4, 27
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !547

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = mul nuw nsw i32 %9, 48
  br label %21, !dbg !548

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !549
  ret void, !dbg !550

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !551
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !551
  %15 = mul nuw nsw i32 %9, 729, !dbg !552
  %16 = add nuw nsw i32 %7, %15, !dbg !553
  %17 = zext nneg i32 %16 to i64, !dbg !554
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !554
  store double %14, ptr %18, align 8, !dbg !555, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !556
  %20 = icmp eq i32 %19, 192, !dbg !557
  br i1 %20, label %11, label %8, !dbg !547, !llvm.loop !558

21:                                               ; preds = %21, %8
  %22 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %23 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %24 = mul nuw nsw i32 %23, 729, !dbg !560
  %25 = add nuw nsw i32 %7, %24, !dbg !561
  %26 = zext nneg i32 %25 to i64, !dbg !562
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !562
  %28 = load double, ptr %27, align 8, !dbg !562, !tbaa !63
  %29 = add nuw nsw i32 %23, %10, !dbg !563
  %30 = zext nneg i32 %29 to i64, !dbg !564
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !564
  %32 = load double, ptr %31, align 8, !dbg !564, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !565
  %34 = fadd contract double %22, %33, !dbg !566
  %35 = or disjoint i32 %23, 1, !dbg !567
  %36 = mul nuw nsw i32 %35, 729, !dbg !560
  %37 = add nuw nsw i32 %7, %36, !dbg !561
  %38 = zext nneg i32 %37 to i64, !dbg !562
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !562
  %40 = load double, ptr %39, align 8, !dbg !562, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !563
  %42 = zext nneg i32 %41 to i64, !dbg !564
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !564
  %44 = load double, ptr %43, align 8, !dbg !564, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !565
  %46 = fadd contract double %34, %45, !dbg !566
  %47 = add nuw nsw i32 %23, 2, !dbg !567
  %48 = icmp eq i32 %47, 48, !dbg !568
  br i1 %48, label %12, label %21, !dbg !548, !llvm.loop !569
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire6expand3x3PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !571 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !572
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !574
  %6 = add nsw i32 %4, -1
  %7 = add nsw i32 %5, -1
  %8 = mul nuw nsw i32 %4, 27
  %9 = add nuw nsw i32 %8, %5
  %10 = icmp samesign ugt i32 %5, 27
  %11 = icmp samesign ugt i32 %5, 26
  %12 = add nuw nsw i32 %5, 1
  %13 = icmp samesign ugt i32 %5, 25
  %14 = icmp samesign ugt i32 %4, 27
  %15 = mul nuw nsw i32 %6, 27
  %16 = or i32 %7, %6
  %17 = icmp slt i32 %16, 0
  %18 = or i1 %14, %10
  %19 = select i1 %17, i1 true, i1 %18
  %20 = icmp eq i32 %4, 0
  %21 = or i1 %14, %11
  %22 = select i1 %20, i1 true, i1 %21
  %23 = icmp eq i32 %4, 0
  %24 = or i1 %14, %13
  %25 = select i1 %23, i1 true, i1 %24
  %26 = icmp samesign ugt i32 %4, 26
  %27 = mul nuw nsw i32 %4, 27
  %28 = icmp eq i32 %5, 0
  %29 = or i1 %26, %10
  %30 = select i1 %28, i1 true, i1 %29
  %31 = or i1 %26, %11
  %32 = or i1 %26, %13
  %33 = icmp samesign ugt i32 %4, 25
  %34 = mul nuw nsw i32 %4, 27
  %35 = add nuw nsw i32 %34, 27
  %36 = icmp eq i32 %5, 0
  %37 = or i1 %33, %10
  %38 = select i1 %36, i1 true, i1 %37
  %39 = or i1 %33, %11
  %40 = or i1 %33, %13
  br label %41, !dbg !576

41:                                               ; preds = %3, %47
  %42 = phi i32 [ 0, %3 ], [ %54, %47 ]
  %43 = mul nuw nsw i32 %42, 432
  %44 = sub nsw i32 %43, %5
  %45 = add nsw i32 %44, 4
  br label %56, !dbg !577

46:                                               ; preds = %47
  tail call void @llvm.nvvm.barrier0(), !dbg !578
  ret void, !dbg !579

47:                                               ; preds = %181
  %48 = fcmp contract olt double %184, 0.000000e+00, !dbg !580
  %49 = select i1 %48, double 0.000000e+00, double %184, !dbg !580
  %50 = mul nuw nsw i32 %42, 729, !dbg !581
  %51 = add nuw nsw i32 %9, %50, !dbg !582
  %52 = zext nneg i32 %51 to i64, !dbg !583
  %53 = getelementptr inbounds nuw double, ptr %1, i64 %52, !dbg !583
  store double %49, ptr %53, align 8, !dbg !584, !tbaa !63
  %54 = add nuw nsw i32 %42, 1, !dbg !585
  %55 = icmp eq i32 %54, 192, !dbg !586
  br i1 %55, label %46, label %41, !dbg !576, !llvm.loop !587

56:                                               ; preds = %41, %181
  %57 = phi double [ 0.000000e+00, %41 ], [ %184, %181 ]
  %58 = phi i32 [ 0, %41 ], [ %185, %181 ]
  %59 = mul nuw nsw i32 %58, 729
  %60 = mul nuw nsw i32 %58, 9
  %61 = add nsw i32 %45, %60
  %62 = add nuw nsw i32 %15, %59
  %63 = add nsw i32 %61, -3
  br i1 %19, label %75, label %64, !dbg !589

64:                                               ; preds = %56
  %65 = add nsw i32 %62, %7, !dbg !590
  %66 = sext i32 %65 to i64, !dbg !591
  %67 = getelementptr inbounds double, ptr %2, i64 %66, !dbg !591
  %68 = load double, ptr %67, align 8, !dbg !591, !tbaa !63
  %69 = add i32 %63, %7, !dbg !592
  %70 = sext i32 %69 to i64, !dbg !593
  %71 = getelementptr inbounds double, ptr %0, i64 %70, !dbg !593
  %72 = load double, ptr %71, align 8, !dbg !593, !tbaa !63
  %73 = fmul contract double %68, %72, !dbg !594
  %74 = fadd contract double %73, 0.000000e+00, !dbg !595
  br label %75

75:                                               ; preds = %56, %64
  %76 = phi double [ %74, %64 ], [ 0.000000e+00, %56 ]
  br i1 %22, label %87, label %77, !dbg !589

77:                                               ; preds = %75
  %78 = add nuw nsw i32 %62, %5, !dbg !590
  %79 = zext nneg i32 %78 to i64, !dbg !591
  %80 = getelementptr inbounds nuw double, ptr %2, i64 %79, !dbg !591
  %81 = load double, ptr %80, align 8, !dbg !591, !tbaa !63
  %82 = add i32 %63, %5, !dbg !592
  %83 = sext i32 %82 to i64, !dbg !593
  %84 = getelementptr inbounds double, ptr %0, i64 %83, !dbg !593
  %85 = load double, ptr %84, align 8, !dbg !593, !tbaa !63
  %86 = fmul contract double %81, %85, !dbg !594
  br label %87

87:                                               ; preds = %75, %77
  %88 = phi double [ %86, %77 ], [ 0.000000e+00, %75 ]
  %89 = fadd contract double %76, %88, !dbg !595
  br i1 %25, label %100, label %90, !dbg !589

90:                                               ; preds = %87
  %91 = add nuw nsw i32 %62, %12, !dbg !590
  %92 = zext nneg i32 %91 to i64, !dbg !591
  %93 = getelementptr inbounds nuw double, ptr %2, i64 %92, !dbg !591
  %94 = load double, ptr %93, align 8, !dbg !591, !tbaa !63
  %95 = add i32 %63, %12, !dbg !592
  %96 = sext i32 %95 to i64, !dbg !593
  %97 = getelementptr inbounds double, ptr %0, i64 %96, !dbg !593
  %98 = load double, ptr %97, align 8, !dbg !593, !tbaa !63
  %99 = fmul contract double %94, %98, !dbg !594
  br label %100

100:                                              ; preds = %87, %90
  %101 = phi double [ %99, %90 ], [ 0.000000e+00, %87 ]
  %102 = fadd contract double %89, %101, !dbg !595
  %103 = add nuw nsw i32 %27, %59
  br i1 %30, label %114, label %104, !dbg !589

104:                                              ; preds = %100
  %105 = add nsw i32 %103, %7, !dbg !590
  %106 = sext i32 %105 to i64, !dbg !591
  %107 = getelementptr inbounds double, ptr %2, i64 %106, !dbg !591
  %108 = load double, ptr %107, align 8, !dbg !591, !tbaa !63
  %109 = add i32 %61, %7, !dbg !592
  %110 = sext i32 %109 to i64, !dbg !593
  %111 = getelementptr inbounds double, ptr %0, i64 %110, !dbg !593
  %112 = load double, ptr %111, align 8, !dbg !593, !tbaa !63
  %113 = fmul contract double %108, %112, !dbg !594
  br label %114

114:                                              ; preds = %104, %100
  %115 = phi double [ %113, %104 ], [ 0.000000e+00, %100 ]
  %116 = fadd contract double %102, %115, !dbg !595
  br i1 %31, label %127, label %117, !dbg !589

117:                                              ; preds = %114
  %118 = add nuw nsw i32 %103, %5, !dbg !590
  %119 = zext nneg i32 %118 to i64, !dbg !591
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !591
  %121 = load double, ptr %120, align 8, !dbg !591, !tbaa !63
  %122 = add i32 %61, %5, !dbg !592
  %123 = sext i32 %122 to i64, !dbg !593
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !593
  %125 = load double, ptr %124, align 8, !dbg !593, !tbaa !63
  %126 = fmul contract double %121, %125, !dbg !594
  br label %127

127:                                              ; preds = %117, %114
  %128 = phi double [ %126, %117 ], [ 0.000000e+00, %114 ]
  %129 = fadd contract double %116, %128, !dbg !595
  br i1 %32, label %140, label %130, !dbg !589

130:                                              ; preds = %127
  %131 = add nuw nsw i32 %103, %12, !dbg !590
  %132 = zext nneg i32 %131 to i64, !dbg !591
  %133 = getelementptr inbounds nuw double, ptr %2, i64 %132, !dbg !591
  %134 = load double, ptr %133, align 8, !dbg !591, !tbaa !63
  %135 = add i32 %61, %12, !dbg !592
  %136 = sext i32 %135 to i64, !dbg !593
  %137 = getelementptr inbounds double, ptr %0, i64 %136, !dbg !593
  %138 = load double, ptr %137, align 8, !dbg !593, !tbaa !63
  %139 = fmul contract double %134, %138, !dbg !594
  br label %140

140:                                              ; preds = %130, %127
  %141 = phi double [ %139, %130 ], [ 0.000000e+00, %127 ]
  %142 = fadd contract double %129, %141, !dbg !595
  %143 = add nuw nsw i32 %35, %59
  %144 = add nsw i32 %61, 3
  br i1 %38, label %155, label %145, !dbg !589

145:                                              ; preds = %140
  %146 = add nsw i32 %143, %7, !dbg !590
  %147 = sext i32 %146 to i64, !dbg !591
  %148 = getelementptr inbounds double, ptr %2, i64 %147, !dbg !591
  %149 = load double, ptr %148, align 8, !dbg !591, !tbaa !63
  %150 = add i32 %144, %7, !dbg !592
  %151 = sext i32 %150 to i64, !dbg !593
  %152 = getelementptr inbounds double, ptr %0, i64 %151, !dbg !593
  %153 = load double, ptr %152, align 8, !dbg !593, !tbaa !63
  %154 = fmul contract double %149, %153, !dbg !594
  br label %155

155:                                              ; preds = %145, %140
  %156 = phi double [ %154, %145 ], [ 0.000000e+00, %140 ]
  %157 = fadd contract double %142, %156, !dbg !595
  br i1 %39, label %168, label %158, !dbg !589

158:                                              ; preds = %155
  %159 = add nuw nsw i32 %143, %5, !dbg !590
  %160 = zext nneg i32 %159 to i64, !dbg !591
  %161 = getelementptr inbounds nuw double, ptr %2, i64 %160, !dbg !591
  %162 = load double, ptr %161, align 8, !dbg !591, !tbaa !63
  %163 = add i32 %144, %5, !dbg !592
  %164 = sext i32 %163 to i64, !dbg !593
  %165 = getelementptr inbounds double, ptr %0, i64 %164, !dbg !593
  %166 = load double, ptr %165, align 8, !dbg !593, !tbaa !63
  %167 = fmul contract double %162, %166, !dbg !594
  br label %168

168:                                              ; preds = %158, %155
  %169 = phi double [ %167, %158 ], [ 0.000000e+00, %155 ]
  %170 = fadd contract double %157, %169, !dbg !595
  br i1 %40, label %181, label %171, !dbg !589

171:                                              ; preds = %168
  %172 = add nuw nsw i32 %143, %12, !dbg !590
  %173 = zext nneg i32 %172 to i64, !dbg !591
  %174 = getelementptr inbounds nuw double, ptr %2, i64 %173, !dbg !591
  %175 = load double, ptr %174, align 8, !dbg !591, !tbaa !63
  %176 = add i32 %144, %12, !dbg !592
  %177 = sext i32 %176 to i64, !dbg !593
  %178 = getelementptr inbounds double, ptr %0, i64 %177, !dbg !593
  %179 = load double, ptr %178, align 8, !dbg !593, !tbaa !63
  %180 = fmul contract double %175, %179, !dbg !594
  br label %181

181:                                              ; preds = %171, %168
  %182 = phi double [ %180, %171 ], [ 0.000000e+00, %168 ]
  %183 = fadd contract double %170, %182, !dbg !595
  %184 = fadd contract double %57, %183, !dbg !596
  %185 = add nuw nsw i32 %58, 1, !dbg !597
  %186 = icmp eq i32 %185, 48, !dbg !598
  br i1 %186, label %47, label %56, !dbg !577, !llvm.loop !599
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z22Executefire7squeeze1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !601 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !602
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !604
  %6 = mul nuw nsw i32 %4, 27
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !606

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = mul nuw nsw i32 %9, 384
  br label %21, !dbg !607

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !608
  ret void, !dbg !609

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !610
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !610
  %15 = mul nuw nsw i32 %9, 729, !dbg !611
  %16 = add nuw nsw i32 %7, %15, !dbg !612
  %17 = zext nneg i32 %16 to i64, !dbg !613
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !613
  store double %14, ptr %18, align 8, !dbg !614, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !615
  %20 = icmp eq i32 %19, 48, !dbg !616
  br i1 %20, label %11, label %8, !dbg !606, !llvm.loop !617

21:                                               ; preds = %21, %8
  %22 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %23 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %24 = mul nuw nsw i32 %22, 729, !dbg !619
  %25 = add nuw nsw i32 %7, %24, !dbg !620
  %26 = zext nneg i32 %25 to i64, !dbg !621
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !621
  %28 = load double, ptr %27, align 8, !dbg !621, !tbaa !63
  %29 = add nuw nsw i32 %22, %10, !dbg !622
  %30 = zext nneg i32 %29 to i64, !dbg !623
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !623
  %32 = load double, ptr %31, align 8, !dbg !623, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !624
  %34 = fadd contract double %23, %33, !dbg !625
  %35 = or disjoint i32 %22, 1, !dbg !626
  %36 = mul nuw nsw i32 %35, 729, !dbg !619
  %37 = add nuw nsw i32 %7, %36, !dbg !620
  %38 = zext nneg i32 %37 to i64, !dbg !621
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !621
  %40 = load double, ptr %39, align 8, !dbg !621, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !622
  %42 = zext nneg i32 %41 to i64, !dbg !623
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !623
  %44 = load double, ptr %43, align 8, !dbg !623, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !624
  %46 = fadd contract double %34, %45, !dbg !625
  %47 = add nuw nsw i32 %22, 2, !dbg !626
  %48 = icmp eq i32 %47, 384, !dbg !627
  br i1 %48, label %12, label %21, !dbg !607, !llvm.loop !628
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire7expand1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !630 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !631
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !633
  %6 = mul nuw nsw i32 %4, 27
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !635

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = mul nuw nsw i32 %9, 48
  br label %21, !dbg !636

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !637
  ret void, !dbg !638

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !639
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !639
  %15 = mul nuw nsw i32 %9, 729, !dbg !640
  %16 = add nuw nsw i32 %7, %15, !dbg !641
  %17 = zext nneg i32 %16 to i64, !dbg !642
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !642
  store double %14, ptr %18, align 8, !dbg !643, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !644
  %20 = icmp eq i32 %19, 192, !dbg !645
  br i1 %20, label %11, label %8, !dbg !635, !llvm.loop !646

21:                                               ; preds = %21, %8
  %22 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %23 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %24 = mul nuw nsw i32 %23, 729, !dbg !648
  %25 = add nuw nsw i32 %7, %24, !dbg !649
  %26 = zext nneg i32 %25 to i64, !dbg !650
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !650
  %28 = load double, ptr %27, align 8, !dbg !650, !tbaa !63
  %29 = add nuw nsw i32 %23, %10, !dbg !651
  %30 = zext nneg i32 %29 to i64, !dbg !652
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !652
  %32 = load double, ptr %31, align 8, !dbg !652, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !653
  %34 = fadd contract double %22, %33, !dbg !654
  %35 = or disjoint i32 %23, 1, !dbg !655
  %36 = mul nuw nsw i32 %35, 729, !dbg !648
  %37 = add nuw nsw i32 %7, %36, !dbg !649
  %38 = zext nneg i32 %37 to i64, !dbg !650
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !650
  %40 = load double, ptr %39, align 8, !dbg !650, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !651
  %42 = zext nneg i32 %41 to i64, !dbg !652
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !652
  %44 = load double, ptr %43, align 8, !dbg !652, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !653
  %46 = fadd contract double %34, %45, !dbg !654
  %47 = add nuw nsw i32 %23, 2, !dbg !655
  %48 = icmp eq i32 %47, 48, !dbg !656
  br i1 %48, label %12, label %21, !dbg !636, !llvm.loop !657
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire7expand3x3PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !659 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !660
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !662
  %6 = add nsw i32 %4, -1
  %7 = add nsw i32 %5, -1
  %8 = mul nuw nsw i32 %4, 27
  %9 = add nuw nsw i32 %8, %5
  %10 = icmp samesign ugt i32 %5, 27
  %11 = icmp samesign ugt i32 %5, 26
  %12 = add nuw nsw i32 %5, 1
  %13 = icmp samesign ugt i32 %5, 25
  %14 = icmp samesign ugt i32 %4, 27
  %15 = mul nuw nsw i32 %6, 27
  %16 = or i32 %7, %6
  %17 = icmp slt i32 %16, 0
  %18 = or i1 %14, %10
  %19 = select i1 %17, i1 true, i1 %18
  %20 = icmp eq i32 %4, 0
  %21 = or i1 %14, %11
  %22 = select i1 %20, i1 true, i1 %21
  %23 = icmp eq i32 %4, 0
  %24 = or i1 %14, %13
  %25 = select i1 %23, i1 true, i1 %24
  %26 = icmp samesign ugt i32 %4, 26
  %27 = mul nuw nsw i32 %4, 27
  %28 = icmp eq i32 %5, 0
  %29 = or i1 %26, %10
  %30 = select i1 %28, i1 true, i1 %29
  %31 = or i1 %26, %11
  %32 = or i1 %26, %13
  %33 = icmp samesign ugt i32 %4, 25
  %34 = mul nuw nsw i32 %4, 27
  %35 = add nuw nsw i32 %34, 27
  %36 = icmp eq i32 %5, 0
  %37 = or i1 %33, %10
  %38 = select i1 %36, i1 true, i1 %37
  %39 = or i1 %33, %11
  %40 = or i1 %33, %13
  br label %41, !dbg !664

41:                                               ; preds = %3, %47
  %42 = phi i32 [ 0, %3 ], [ %54, %47 ]
  %43 = mul nuw nsw i32 %42, 432
  %44 = sub nsw i32 %43, %5
  %45 = add nsw i32 %44, 4
  br label %56, !dbg !665

46:                                               ; preds = %47
  tail call void @llvm.nvvm.barrier0(), !dbg !666
  ret void, !dbg !667

47:                                               ; preds = %181
  %48 = fcmp contract olt double %184, 0.000000e+00, !dbg !668
  %49 = select i1 %48, double 0.000000e+00, double %184, !dbg !668
  %50 = mul nuw nsw i32 %42, 729, !dbg !669
  %51 = add nuw nsw i32 %9, %50, !dbg !670
  %52 = zext nneg i32 %51 to i64, !dbg !671
  %53 = getelementptr inbounds nuw double, ptr %1, i64 %52, !dbg !671
  store double %49, ptr %53, align 8, !dbg !672, !tbaa !63
  %54 = add nuw nsw i32 %42, 1, !dbg !673
  %55 = icmp eq i32 %54, 192, !dbg !674
  br i1 %55, label %46, label %41, !dbg !664, !llvm.loop !675

56:                                               ; preds = %41, %181
  %57 = phi double [ 0.000000e+00, %41 ], [ %184, %181 ]
  %58 = phi i32 [ 0, %41 ], [ %185, %181 ]
  %59 = mul nuw nsw i32 %58, 729
  %60 = mul nuw nsw i32 %58, 9
  %61 = add nsw i32 %45, %60
  %62 = add nuw nsw i32 %15, %59
  %63 = add nsw i32 %61, -3
  br i1 %19, label %75, label %64, !dbg !677

64:                                               ; preds = %56
  %65 = add nsw i32 %62, %7, !dbg !678
  %66 = sext i32 %65 to i64, !dbg !679
  %67 = getelementptr inbounds double, ptr %2, i64 %66, !dbg !679
  %68 = load double, ptr %67, align 8, !dbg !679, !tbaa !63
  %69 = add i32 %63, %7, !dbg !680
  %70 = sext i32 %69 to i64, !dbg !681
  %71 = getelementptr inbounds double, ptr %0, i64 %70, !dbg !681
  %72 = load double, ptr %71, align 8, !dbg !681, !tbaa !63
  %73 = fmul contract double %68, %72, !dbg !682
  %74 = fadd contract double %73, 0.000000e+00, !dbg !683
  br label %75

75:                                               ; preds = %56, %64
  %76 = phi double [ %74, %64 ], [ 0.000000e+00, %56 ]
  br i1 %22, label %87, label %77, !dbg !677

77:                                               ; preds = %75
  %78 = add nuw nsw i32 %62, %5, !dbg !678
  %79 = zext nneg i32 %78 to i64, !dbg !679
  %80 = getelementptr inbounds nuw double, ptr %2, i64 %79, !dbg !679
  %81 = load double, ptr %80, align 8, !dbg !679, !tbaa !63
  %82 = add i32 %63, %5, !dbg !680
  %83 = sext i32 %82 to i64, !dbg !681
  %84 = getelementptr inbounds double, ptr %0, i64 %83, !dbg !681
  %85 = load double, ptr %84, align 8, !dbg !681, !tbaa !63
  %86 = fmul contract double %81, %85, !dbg !682
  br label %87

87:                                               ; preds = %75, %77
  %88 = phi double [ %86, %77 ], [ 0.000000e+00, %75 ]
  %89 = fadd contract double %76, %88, !dbg !683
  br i1 %25, label %100, label %90, !dbg !677

90:                                               ; preds = %87
  %91 = add nuw nsw i32 %62, %12, !dbg !678
  %92 = zext nneg i32 %91 to i64, !dbg !679
  %93 = getelementptr inbounds nuw double, ptr %2, i64 %92, !dbg !679
  %94 = load double, ptr %93, align 8, !dbg !679, !tbaa !63
  %95 = add i32 %63, %12, !dbg !680
  %96 = sext i32 %95 to i64, !dbg !681
  %97 = getelementptr inbounds double, ptr %0, i64 %96, !dbg !681
  %98 = load double, ptr %97, align 8, !dbg !681, !tbaa !63
  %99 = fmul contract double %94, %98, !dbg !682
  br label %100

100:                                              ; preds = %87, %90
  %101 = phi double [ %99, %90 ], [ 0.000000e+00, %87 ]
  %102 = fadd contract double %89, %101, !dbg !683
  %103 = add nuw nsw i32 %27, %59
  br i1 %30, label %114, label %104, !dbg !677

104:                                              ; preds = %100
  %105 = add nsw i32 %103, %7, !dbg !678
  %106 = sext i32 %105 to i64, !dbg !679
  %107 = getelementptr inbounds double, ptr %2, i64 %106, !dbg !679
  %108 = load double, ptr %107, align 8, !dbg !679, !tbaa !63
  %109 = add i32 %61, %7, !dbg !680
  %110 = sext i32 %109 to i64, !dbg !681
  %111 = getelementptr inbounds double, ptr %0, i64 %110, !dbg !681
  %112 = load double, ptr %111, align 8, !dbg !681, !tbaa !63
  %113 = fmul contract double %108, %112, !dbg !682
  br label %114

114:                                              ; preds = %104, %100
  %115 = phi double [ %113, %104 ], [ 0.000000e+00, %100 ]
  %116 = fadd contract double %102, %115, !dbg !683
  br i1 %31, label %127, label %117, !dbg !677

117:                                              ; preds = %114
  %118 = add nuw nsw i32 %103, %5, !dbg !678
  %119 = zext nneg i32 %118 to i64, !dbg !679
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !679
  %121 = load double, ptr %120, align 8, !dbg !679, !tbaa !63
  %122 = add i32 %61, %5, !dbg !680
  %123 = sext i32 %122 to i64, !dbg !681
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !681
  %125 = load double, ptr %124, align 8, !dbg !681, !tbaa !63
  %126 = fmul contract double %121, %125, !dbg !682
  br label %127

127:                                              ; preds = %117, %114
  %128 = phi double [ %126, %117 ], [ 0.000000e+00, %114 ]
  %129 = fadd contract double %116, %128, !dbg !683
  br i1 %32, label %140, label %130, !dbg !677

130:                                              ; preds = %127
  %131 = add nuw nsw i32 %103, %12, !dbg !678
  %132 = zext nneg i32 %131 to i64, !dbg !679
  %133 = getelementptr inbounds nuw double, ptr %2, i64 %132, !dbg !679
  %134 = load double, ptr %133, align 8, !dbg !679, !tbaa !63
  %135 = add i32 %61, %12, !dbg !680
  %136 = sext i32 %135 to i64, !dbg !681
  %137 = getelementptr inbounds double, ptr %0, i64 %136, !dbg !681
  %138 = load double, ptr %137, align 8, !dbg !681, !tbaa !63
  %139 = fmul contract double %134, %138, !dbg !682
  br label %140

140:                                              ; preds = %130, %127
  %141 = phi double [ %139, %130 ], [ 0.000000e+00, %127 ]
  %142 = fadd contract double %129, %141, !dbg !683
  %143 = add nuw nsw i32 %35, %59
  %144 = add nsw i32 %61, 3
  br i1 %38, label %155, label %145, !dbg !677

145:                                              ; preds = %140
  %146 = add nsw i32 %143, %7, !dbg !678
  %147 = sext i32 %146 to i64, !dbg !679
  %148 = getelementptr inbounds double, ptr %2, i64 %147, !dbg !679
  %149 = load double, ptr %148, align 8, !dbg !679, !tbaa !63
  %150 = add i32 %144, %7, !dbg !680
  %151 = sext i32 %150 to i64, !dbg !681
  %152 = getelementptr inbounds double, ptr %0, i64 %151, !dbg !681
  %153 = load double, ptr %152, align 8, !dbg !681, !tbaa !63
  %154 = fmul contract double %149, %153, !dbg !682
  br label %155

155:                                              ; preds = %145, %140
  %156 = phi double [ %154, %145 ], [ 0.000000e+00, %140 ]
  %157 = fadd contract double %142, %156, !dbg !683
  br i1 %39, label %168, label %158, !dbg !677

158:                                              ; preds = %155
  %159 = add nuw nsw i32 %143, %5, !dbg !678
  %160 = zext nneg i32 %159 to i64, !dbg !679
  %161 = getelementptr inbounds nuw double, ptr %2, i64 %160, !dbg !679
  %162 = load double, ptr %161, align 8, !dbg !679, !tbaa !63
  %163 = add i32 %144, %5, !dbg !680
  %164 = sext i32 %163 to i64, !dbg !681
  %165 = getelementptr inbounds double, ptr %0, i64 %164, !dbg !681
  %166 = load double, ptr %165, align 8, !dbg !681, !tbaa !63
  %167 = fmul contract double %162, %166, !dbg !682
  br label %168

168:                                              ; preds = %158, %155
  %169 = phi double [ %167, %158 ], [ 0.000000e+00, %155 ]
  %170 = fadd contract double %157, %169, !dbg !683
  br i1 %40, label %181, label %171, !dbg !677

171:                                              ; preds = %168
  %172 = add nuw nsw i32 %143, %12, !dbg !678
  %173 = zext nneg i32 %172 to i64, !dbg !679
  %174 = getelementptr inbounds nuw double, ptr %2, i64 %173, !dbg !679
  %175 = load double, ptr %174, align 8, !dbg !679, !tbaa !63
  %176 = add i32 %144, %12, !dbg !680
  %177 = sext i32 %176 to i64, !dbg !681
  %178 = getelementptr inbounds double, ptr %0, i64 %177, !dbg !681
  %179 = load double, ptr %178, align 8, !dbg !681, !tbaa !63
  %180 = fmul contract double %175, %179, !dbg !682
  br label %181

181:                                              ; preds = %171, %168
  %182 = phi double [ %180, %171 ], [ 0.000000e+00, %168 ]
  %183 = fadd contract double %170, %182, !dbg !683
  %184 = fadd contract double %57, %183, !dbg !684
  %185 = add nuw nsw i32 %58, 1, !dbg !685
  %186 = icmp eq i32 %185, 48, !dbg !686
  br i1 %186, label %47, label %56, !dbg !665, !llvm.loop !687
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z22Executefire8squeeze1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !689 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !690
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !692
  %6 = mul nuw nsw i32 %4, 27
  %7 = add nuw nsw i32 %6, %5
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 196608, !dbg !694
  br label %9, !dbg !695

9:                                                ; preds = %3, %13
  %10 = phi i32 [ 0, %3 ], [ %24, %13 ]
  %11 = mul nuw nsw i32 %10, 384
  br label %26, !dbg !696

12:                                               ; preds = %13
  tail call void @llvm.nvvm.barrier0(), !dbg !697
  ret void, !dbg !698

13:                                               ; preds = %26
  %14 = fcmp contract olt double %51, 0.000000e+00, !dbg !699
  %15 = select i1 %14, double 0.000000e+00, double %51, !dbg !699
  %16 = zext nneg i32 %10 to i64, !dbg !700
  %17 = getelementptr inbounds nuw double, ptr %8, i64 %16, !dbg !700
  %18 = load double, ptr %17, align 8, !dbg !700, !tbaa !63
  %19 = fadd contract double %15, %18, !dbg !701
  %20 = mul nuw nsw i32 %10, 729, !dbg !702
  %21 = add nuw nsw i32 %7, %20, !dbg !703
  %22 = zext nneg i32 %21 to i64, !dbg !704
  %23 = getelementptr inbounds nuw double, ptr %1, i64 %22, !dbg !704
  store double %19, ptr %23, align 8, !dbg !705, !tbaa !63
  %24 = add nuw nsw i32 %10, 1, !dbg !706
  %25 = icmp eq i32 %24, 64, !dbg !707
  br i1 %25, label %12, label %9, !dbg !695, !llvm.loop !708

26:                                               ; preds = %26, %9
  %27 = phi i32 [ 0, %9 ], [ %52, %26 ]
  %28 = phi double [ 0.000000e+00, %9 ], [ %51, %26 ]
  %29 = mul nuw nsw i32 %27, 729, !dbg !710
  %30 = add nuw nsw i32 %7, %29, !dbg !711
  %31 = zext nneg i32 %30 to i64, !dbg !712
  %32 = getelementptr inbounds nuw double, ptr %2, i64 %31, !dbg !712
  %33 = load double, ptr %32, align 8, !dbg !712, !tbaa !63
  %34 = add nuw nsw i32 %27, %11, !dbg !713
  %35 = zext nneg i32 %34 to i64, !dbg !714
  %36 = getelementptr inbounds nuw double, ptr %0, i64 %35, !dbg !714
  %37 = load double, ptr %36, align 8, !dbg !714, !tbaa !63
  %38 = fmul contract double %33, %37, !dbg !715
  %39 = fadd contract double %28, %38, !dbg !716
  %40 = or disjoint i32 %27, 1, !dbg !717
  %41 = mul nuw nsw i32 %40, 729, !dbg !710
  %42 = add nuw nsw i32 %7, %41, !dbg !711
  %43 = zext nneg i32 %42 to i64, !dbg !712
  %44 = getelementptr inbounds nuw double, ptr %2, i64 %43, !dbg !712
  %45 = load double, ptr %44, align 8, !dbg !712, !tbaa !63
  %46 = add nuw nsw i32 %40, %11, !dbg !713
  %47 = zext nneg i32 %46 to i64, !dbg !714
  %48 = getelementptr inbounds nuw double, ptr %0, i64 %47, !dbg !714
  %49 = load double, ptr %48, align 8, !dbg !714, !tbaa !63
  %50 = fmul contract double %45, %49, !dbg !715
  %51 = fadd contract double %39, %50, !dbg !716
  %52 = add nuw nsw i32 %27, 2, !dbg !717
  %53 = icmp eq i32 %52, 384, !dbg !718
  br i1 %53, label %13, label %26, !dbg !696, !llvm.loop !719
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire8expand1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !721 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !722
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !724
  %6 = mul nuw nsw i32 %4, 27
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !726

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 6
  br label %21, !dbg !727

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !728
  ret void, !dbg !729

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !730
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !730
  %15 = mul nuw nsw i32 %9, 729, !dbg !731
  %16 = add nuw nsw i32 %7, %15, !dbg !732
  %17 = zext nneg i32 %16 to i64, !dbg !733
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !733
  store double %14, ptr %18, align 8, !dbg !734, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !735
  %20 = icmp eq i32 %19, 256, !dbg !736
  br i1 %20, label %11, label %8, !dbg !726, !llvm.loop !737

21:                                               ; preds = %21, %8
  %22 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %23 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %24 = mul nuw nsw i32 %23, 729, !dbg !739
  %25 = add nuw nsw i32 %7, %24, !dbg !740
  %26 = zext nneg i32 %25 to i64, !dbg !741
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !741
  %28 = load double, ptr %27, align 8, !dbg !741, !tbaa !63
  %29 = add nuw nsw i32 %23, %10, !dbg !742
  %30 = zext nneg i32 %29 to i64, !dbg !743
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !743
  %32 = load double, ptr %31, align 8, !dbg !743, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !744
  %34 = fadd contract double %22, %33, !dbg !745
  %35 = or disjoint i32 %23, 1, !dbg !746
  %36 = mul nuw nsw i32 %35, 729, !dbg !739
  %37 = add nuw nsw i32 %7, %36, !dbg !740
  %38 = zext nneg i32 %37 to i64, !dbg !741
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !741
  %40 = load double, ptr %39, align 8, !dbg !741, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !742
  %42 = zext nneg i32 %41 to i64, !dbg !743
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !743
  %44 = load double, ptr %43, align 8, !dbg !743, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !744
  %46 = fadd contract double %34, %45, !dbg !745
  %47 = add nuw nsw i32 %23, 2, !dbg !746
  %48 = icmp eq i32 %47, 64, !dbg !747
  br i1 %48, label %12, label %21, !dbg !727, !llvm.loop !748
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire8expand3x3PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !750 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !751
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !753
  %6 = add nsw i32 %4, -1
  %7 = add nsw i32 %5, -1
  %8 = mul nuw nsw i32 %4, 27
  %9 = add nuw nsw i32 %8, %5
  %10 = icmp samesign ugt i32 %5, 27
  %11 = icmp samesign ugt i32 %5, 26
  %12 = add nuw nsw i32 %5, 1
  %13 = icmp samesign ugt i32 %5, 25
  %14 = icmp samesign ugt i32 %4, 27
  %15 = mul nuw nsw i32 %6, 27
  %16 = or i32 %7, %6
  %17 = icmp slt i32 %16, 0
  %18 = or i1 %14, %10
  %19 = select i1 %17, i1 true, i1 %18
  %20 = icmp eq i32 %4, 0
  %21 = or i1 %14, %11
  %22 = select i1 %20, i1 true, i1 %21
  %23 = icmp eq i32 %4, 0
  %24 = or i1 %14, %13
  %25 = select i1 %23, i1 true, i1 %24
  %26 = icmp samesign ugt i32 %4, 26
  %27 = mul nuw nsw i32 %4, 27
  %28 = icmp eq i32 %5, 0
  %29 = or i1 %26, %10
  %30 = select i1 %28, i1 true, i1 %29
  %31 = or i1 %26, %11
  %32 = or i1 %26, %13
  %33 = icmp samesign ugt i32 %4, 25
  %34 = mul nuw nsw i32 %4, 27
  %35 = add nuw nsw i32 %34, 27
  %36 = icmp eq i32 %5, 0
  %37 = or i1 %33, %10
  %38 = select i1 %36, i1 true, i1 %37
  %39 = or i1 %33, %11
  %40 = or i1 %33, %13
  br label %41, !dbg !755

41:                                               ; preds = %3, %47
  %42 = phi i32 [ 0, %3 ], [ %54, %47 ]
  %43 = mul nuw nsw i32 %42, 576
  %44 = sub nsw i32 %43, %5
  %45 = add nsw i32 %44, 4
  br label %56, !dbg !756

46:                                               ; preds = %47
  tail call void @llvm.nvvm.barrier0(), !dbg !757
  ret void, !dbg !758

47:                                               ; preds = %181
  %48 = fcmp contract olt double %184, 0.000000e+00, !dbg !759
  %49 = select i1 %48, double 0.000000e+00, double %184, !dbg !759
  %50 = mul nuw nsw i32 %42, 729, !dbg !760
  %51 = add nuw nsw i32 %9, %50, !dbg !761
  %52 = zext nneg i32 %51 to i64, !dbg !762
  %53 = getelementptr inbounds nuw double, ptr %1, i64 %52, !dbg !762
  store double %49, ptr %53, align 8, !dbg !763, !tbaa !63
  %54 = add nuw nsw i32 %42, 1, !dbg !764
  %55 = icmp eq i32 %54, 256, !dbg !765
  br i1 %55, label %46, label %41, !dbg !755, !llvm.loop !766

56:                                               ; preds = %41, %181
  %57 = phi double [ 0.000000e+00, %41 ], [ %184, %181 ]
  %58 = phi i32 [ 0, %41 ], [ %185, %181 ]
  %59 = mul nuw nsw i32 %58, 729
  %60 = mul nuw nsw i32 %58, 9
  %61 = add nsw i32 %45, %60
  %62 = add nuw nsw i32 %15, %59
  %63 = add nsw i32 %61, -3
  br i1 %19, label %75, label %64, !dbg !768

64:                                               ; preds = %56
  %65 = add nsw i32 %62, %7, !dbg !769
  %66 = sext i32 %65 to i64, !dbg !770
  %67 = getelementptr inbounds double, ptr %2, i64 %66, !dbg !770
  %68 = load double, ptr %67, align 8, !dbg !770, !tbaa !63
  %69 = add i32 %63, %7, !dbg !771
  %70 = sext i32 %69 to i64, !dbg !772
  %71 = getelementptr inbounds double, ptr %0, i64 %70, !dbg !772
  %72 = load double, ptr %71, align 8, !dbg !772, !tbaa !63
  %73 = fmul contract double %68, %72, !dbg !773
  %74 = fadd contract double %73, 0.000000e+00, !dbg !774
  br label %75

75:                                               ; preds = %56, %64
  %76 = phi double [ %74, %64 ], [ 0.000000e+00, %56 ]
  br i1 %22, label %87, label %77, !dbg !768

77:                                               ; preds = %75
  %78 = add nuw nsw i32 %62, %5, !dbg !769
  %79 = zext nneg i32 %78 to i64, !dbg !770
  %80 = getelementptr inbounds nuw double, ptr %2, i64 %79, !dbg !770
  %81 = load double, ptr %80, align 8, !dbg !770, !tbaa !63
  %82 = add i32 %63, %5, !dbg !771
  %83 = sext i32 %82 to i64, !dbg !772
  %84 = getelementptr inbounds double, ptr %0, i64 %83, !dbg !772
  %85 = load double, ptr %84, align 8, !dbg !772, !tbaa !63
  %86 = fmul contract double %81, %85, !dbg !773
  br label %87

87:                                               ; preds = %75, %77
  %88 = phi double [ %86, %77 ], [ 0.000000e+00, %75 ]
  %89 = fadd contract double %76, %88, !dbg !774
  br i1 %25, label %100, label %90, !dbg !768

90:                                               ; preds = %87
  %91 = add nuw nsw i32 %62, %12, !dbg !769
  %92 = zext nneg i32 %91 to i64, !dbg !770
  %93 = getelementptr inbounds nuw double, ptr %2, i64 %92, !dbg !770
  %94 = load double, ptr %93, align 8, !dbg !770, !tbaa !63
  %95 = add i32 %63, %12, !dbg !771
  %96 = sext i32 %95 to i64, !dbg !772
  %97 = getelementptr inbounds double, ptr %0, i64 %96, !dbg !772
  %98 = load double, ptr %97, align 8, !dbg !772, !tbaa !63
  %99 = fmul contract double %94, %98, !dbg !773
  br label %100

100:                                              ; preds = %87, %90
  %101 = phi double [ %99, %90 ], [ 0.000000e+00, %87 ]
  %102 = fadd contract double %89, %101, !dbg !774
  %103 = add nuw nsw i32 %27, %59
  br i1 %30, label %114, label %104, !dbg !768

104:                                              ; preds = %100
  %105 = add nsw i32 %103, %7, !dbg !769
  %106 = sext i32 %105 to i64, !dbg !770
  %107 = getelementptr inbounds double, ptr %2, i64 %106, !dbg !770
  %108 = load double, ptr %107, align 8, !dbg !770, !tbaa !63
  %109 = add i32 %61, %7, !dbg !771
  %110 = sext i32 %109 to i64, !dbg !772
  %111 = getelementptr inbounds double, ptr %0, i64 %110, !dbg !772
  %112 = load double, ptr %111, align 8, !dbg !772, !tbaa !63
  %113 = fmul contract double %108, %112, !dbg !773
  br label %114

114:                                              ; preds = %104, %100
  %115 = phi double [ %113, %104 ], [ 0.000000e+00, %100 ]
  %116 = fadd contract double %102, %115, !dbg !774
  br i1 %31, label %127, label %117, !dbg !768

117:                                              ; preds = %114
  %118 = add nuw nsw i32 %103, %5, !dbg !769
  %119 = zext nneg i32 %118 to i64, !dbg !770
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !770
  %121 = load double, ptr %120, align 8, !dbg !770, !tbaa !63
  %122 = add i32 %61, %5, !dbg !771
  %123 = sext i32 %122 to i64, !dbg !772
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !772
  %125 = load double, ptr %124, align 8, !dbg !772, !tbaa !63
  %126 = fmul contract double %121, %125, !dbg !773
  br label %127

127:                                              ; preds = %117, %114
  %128 = phi double [ %126, %117 ], [ 0.000000e+00, %114 ]
  %129 = fadd contract double %116, %128, !dbg !774
  br i1 %32, label %140, label %130, !dbg !768

130:                                              ; preds = %127
  %131 = add nuw nsw i32 %103, %12, !dbg !769
  %132 = zext nneg i32 %131 to i64, !dbg !770
  %133 = getelementptr inbounds nuw double, ptr %2, i64 %132, !dbg !770
  %134 = load double, ptr %133, align 8, !dbg !770, !tbaa !63
  %135 = add i32 %61, %12, !dbg !771
  %136 = sext i32 %135 to i64, !dbg !772
  %137 = getelementptr inbounds double, ptr %0, i64 %136, !dbg !772
  %138 = load double, ptr %137, align 8, !dbg !772, !tbaa !63
  %139 = fmul contract double %134, %138, !dbg !773
  br label %140

140:                                              ; preds = %130, %127
  %141 = phi double [ %139, %130 ], [ 0.000000e+00, %127 ]
  %142 = fadd contract double %129, %141, !dbg !774
  %143 = add nuw nsw i32 %35, %59
  %144 = add nsw i32 %61, 3
  br i1 %38, label %155, label %145, !dbg !768

145:                                              ; preds = %140
  %146 = add nsw i32 %143, %7, !dbg !769
  %147 = sext i32 %146 to i64, !dbg !770
  %148 = getelementptr inbounds double, ptr %2, i64 %147, !dbg !770
  %149 = load double, ptr %148, align 8, !dbg !770, !tbaa !63
  %150 = add i32 %144, %7, !dbg !771
  %151 = sext i32 %150 to i64, !dbg !772
  %152 = getelementptr inbounds double, ptr %0, i64 %151, !dbg !772
  %153 = load double, ptr %152, align 8, !dbg !772, !tbaa !63
  %154 = fmul contract double %149, %153, !dbg !773
  br label %155

155:                                              ; preds = %145, %140
  %156 = phi double [ %154, %145 ], [ 0.000000e+00, %140 ]
  %157 = fadd contract double %142, %156, !dbg !774
  br i1 %39, label %168, label %158, !dbg !768

158:                                              ; preds = %155
  %159 = add nuw nsw i32 %143, %5, !dbg !769
  %160 = zext nneg i32 %159 to i64, !dbg !770
  %161 = getelementptr inbounds nuw double, ptr %2, i64 %160, !dbg !770
  %162 = load double, ptr %161, align 8, !dbg !770, !tbaa !63
  %163 = add i32 %144, %5, !dbg !771
  %164 = sext i32 %163 to i64, !dbg !772
  %165 = getelementptr inbounds double, ptr %0, i64 %164, !dbg !772
  %166 = load double, ptr %165, align 8, !dbg !772, !tbaa !63
  %167 = fmul contract double %162, %166, !dbg !773
  br label %168

168:                                              ; preds = %158, %155
  %169 = phi double [ %167, %158 ], [ 0.000000e+00, %155 ]
  %170 = fadd contract double %157, %169, !dbg !774
  br i1 %40, label %181, label %171, !dbg !768

171:                                              ; preds = %168
  %172 = add nuw nsw i32 %143, %12, !dbg !769
  %173 = zext nneg i32 %172 to i64, !dbg !770
  %174 = getelementptr inbounds nuw double, ptr %2, i64 %173, !dbg !770
  %175 = load double, ptr %174, align 8, !dbg !770, !tbaa !63
  %176 = add i32 %144, %12, !dbg !771
  %177 = sext i32 %176 to i64, !dbg !772
  %178 = getelementptr inbounds double, ptr %0, i64 %177, !dbg !772
  %179 = load double, ptr %178, align 8, !dbg !772, !tbaa !63
  %180 = fmul contract double %175, %179, !dbg !773
  br label %181

181:                                              ; preds = %171, %168
  %182 = phi double [ %180, %171 ], [ 0.000000e+00, %168 ]
  %183 = fadd contract double %170, %182, !dbg !774
  %184 = fadd contract double %57, %183, !dbg !775
  %185 = add nuw nsw i32 %58, 1, !dbg !776
  %186 = icmp eq i32 %185, 64, !dbg !777
  br i1 %186, label %47, label %56, !dbg !756, !llvm.loop !778
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z8pooling8PdS_iiiiiii(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5, i32 noundef %6, i32 noundef %7, i32 noundef %8) local_unnamed_addr #1 !dbg !780 {
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !781
  %11 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !783
  %12 = and i32 %11, 1
  %13 = and i32 %12, %10
  %14 = icmp eq i32 %13, 0
  %15 = add nsw i32 %10, -1
  %16 = tail call i32 @llvm.umin.i32(i32 %10, i32 25)
  %17 = add nuw nsw i32 %16, 1
  %18 = icmp sgt i32 %15, %17
  %19 = add nsw i32 %11, -1
  %20 = tail call i32 @llvm.umin.i32(i32 %11, i32 25)
  %21 = add nuw nsw i32 %20, 1
  %22 = icmp sgt i32 %19, %21
  %23 = ashr exact i32 %15, 1
  %24 = mul nsw i32 %23, 13
  %25 = ashr exact i32 %19, 1
  %26 = add nsw i32 %24, %25
  br label %28, !dbg !785

27:                                               ; preds = %60
  tail call void @llvm.nvvm.barrier0(), !dbg !786
  ret void, !dbg !787

28:                                               ; preds = %9, %60
  %29 = phi i32 [ 0, %9 ], [ %61, %60 ]
  br i1 %14, label %60, label %30, !dbg !788

30:                                               ; preds = %28
  br i1 %18, label %54, label %31, !dbg !789

31:                                               ; preds = %30
  %32 = mul nuw nsw i32 %29, 729
  br label %33, !dbg !789

33:                                               ; preds = %31, %50
  %34 = phi i32 [ %15, %31 ], [ %52, %50 ]
  %35 = phi double [ 0.000000e+00, %31 ], [ %51, %50 ]
  br i1 %22, label %50, label %36, !dbg !790

36:                                               ; preds = %33
  %37 = mul nsw i32 %34, 27
  %38 = add nsw i32 %37, %32
  br label %39, !dbg !790

39:                                               ; preds = %36, %39
  %40 = phi i32 [ %19, %36 ], [ %48, %39 ]
  %41 = phi double [ %35, %36 ], [ %47, %39 ]
  %42 = add nsw i32 %38, %40, !dbg !791
  %43 = sext i32 %42 to i64, !dbg !792
  %44 = getelementptr inbounds double, ptr %0, i64 %43, !dbg !792
  %45 = load double, ptr %44, align 8, !dbg !792, !tbaa !63
  %46 = fcmp contract olt double %41, %45, !dbg !793
  %47 = select i1 %46, double %45, double %41, !dbg !793
  %48 = add nsw i32 %40, 1, !dbg !794
  %49 = icmp sgt i32 %40, %20, !dbg !790
  br i1 %49, label %50, label %39, !dbg !790, !llvm.loop !795

50:                                               ; preds = %39, %33
  %51 = phi double [ %35, %33 ], [ %47, %39 ], !dbg !797
  %52 = add nsw i32 %34, 1, !dbg !798
  %53 = icmp sgt i32 %34, %16, !dbg !789
  br i1 %53, label %54, label %33, !dbg !789, !llvm.loop !799

54:                                               ; preds = %50, %30
  %55 = phi double [ 0.000000e+00, %30 ], [ %51, %50 ], !dbg !801
  %56 = mul nuw nsw i32 %29, 169, !dbg !802
  %57 = add nsw i32 %26, %56, !dbg !803
  %58 = sext i32 %57 to i64, !dbg !804
  %59 = getelementptr inbounds double, ptr %1, i64 %58, !dbg !804
  store double %55, ptr %59, align 8, !dbg !805, !tbaa !63
  br label %60, !dbg !806

60:                                               ; preds = %28, %54
  %61 = add nuw nsw i32 %29, 1, !dbg !807
  %62 = icmp eq i32 %61, 512, !dbg !808
  br i1 %62, label %27, label %28, !dbg !785, !llvm.loop !809
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z22Executefire9squeeze1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !811 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !812
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !814
  %6 = mul nuw nsw i32 %4, 13
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !816

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 9
  br label %21, !dbg !817

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !818
  ret void, !dbg !819

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !820
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !820
  %15 = mul nuw nsw i32 %9, 169, !dbg !821
  %16 = add nuw nsw i32 %7, %15, !dbg !822
  %17 = zext nneg i32 %16 to i64, !dbg !823
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !823
  store double %14, ptr %18, align 8, !dbg !824, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !825
  %20 = icmp eq i32 %19, 64, !dbg !826
  br i1 %20, label %11, label %8, !dbg !816, !llvm.loop !827

21:                                               ; preds = %21, %8
  %22 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %23 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %24 = mul nuw nsw i32 %22, 169, !dbg !829
  %25 = add nuw nsw i32 %7, %24, !dbg !830
  %26 = zext nneg i32 %25 to i64, !dbg !831
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !831
  %28 = load double, ptr %27, align 8, !dbg !831, !tbaa !63
  %29 = add nuw nsw i32 %22, %10, !dbg !832
  %30 = zext nneg i32 %29 to i64, !dbg !833
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !833
  %32 = load double, ptr %31, align 8, !dbg !833, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !834
  %34 = fadd contract double %23, %33, !dbg !835
  %35 = or disjoint i32 %22, 1, !dbg !836
  %36 = mul nuw nsw i32 %35, 169, !dbg !829
  %37 = add nuw nsw i32 %7, %36, !dbg !830
  %38 = zext nneg i32 %37 to i64, !dbg !831
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !831
  %40 = load double, ptr %39, align 8, !dbg !831, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !832
  %42 = zext nneg i32 %41 to i64, !dbg !833
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !833
  %44 = load double, ptr %43, align 8, !dbg !833, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !834
  %46 = fadd contract double %34, %45, !dbg !835
  %47 = add nuw nsw i32 %22, 2, !dbg !836
  %48 = icmp eq i32 %47, 512, !dbg !837
  br i1 %48, label %12, label %21, !dbg !817, !llvm.loop !838
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire9expand1x1PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !840 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !841
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !843
  %6 = mul nuw nsw i32 %4, 13
  %7 = add nuw nsw i32 %6, %5
  br label %8, !dbg !845

8:                                                ; preds = %3, %12
  %9 = phi i32 [ 0, %3 ], [ %19, %12 ]
  %10 = shl nuw nsw i32 %9, 6
  br label %21, !dbg !846

11:                                               ; preds = %12
  tail call void @llvm.nvvm.barrier0(), !dbg !847
  ret void, !dbg !848

12:                                               ; preds = %21
  %13 = fcmp contract olt double %46, 0.000000e+00, !dbg !849
  %14 = select i1 %13, double 0.000000e+00, double %46, !dbg !849
  %15 = mul nuw nsw i32 %9, 169, !dbg !850
  %16 = add nuw nsw i32 %7, %15, !dbg !851
  %17 = zext nneg i32 %16 to i64, !dbg !852
  %18 = getelementptr inbounds nuw double, ptr %1, i64 %17, !dbg !852
  store double %14, ptr %18, align 8, !dbg !853, !tbaa !63
  %19 = add nuw nsw i32 %9, 1, !dbg !854
  %20 = icmp eq i32 %19, 256, !dbg !855
  br i1 %20, label %11, label %8, !dbg !845, !llvm.loop !856

21:                                               ; preds = %21, %8
  %22 = phi double [ 0.000000e+00, %8 ], [ %46, %21 ]
  %23 = phi i32 [ 0, %8 ], [ %47, %21 ]
  %24 = mul nuw nsw i32 %23, 169, !dbg !858
  %25 = add nuw nsw i32 %7, %24, !dbg !859
  %26 = zext nneg i32 %25 to i64, !dbg !860
  %27 = getelementptr inbounds nuw double, ptr %2, i64 %26, !dbg !860
  %28 = load double, ptr %27, align 8, !dbg !860, !tbaa !63
  %29 = add nuw nsw i32 %23, %10, !dbg !861
  %30 = zext nneg i32 %29 to i64, !dbg !862
  %31 = getelementptr inbounds nuw double, ptr %0, i64 %30, !dbg !862
  %32 = load double, ptr %31, align 8, !dbg !862, !tbaa !63
  %33 = fmul contract double %28, %32, !dbg !863
  %34 = fadd contract double %22, %33, !dbg !864
  %35 = or disjoint i32 %23, 1, !dbg !865
  %36 = mul nuw nsw i32 %35, 169, !dbg !858
  %37 = add nuw nsw i32 %7, %36, !dbg !859
  %38 = zext nneg i32 %37 to i64, !dbg !860
  %39 = getelementptr inbounds nuw double, ptr %2, i64 %38, !dbg !860
  %40 = load double, ptr %39, align 8, !dbg !860, !tbaa !63
  %41 = add nuw nsw i32 %35, %10, !dbg !861
  %42 = zext nneg i32 %41 to i64, !dbg !862
  %43 = getelementptr inbounds nuw double, ptr %0, i64 %42, !dbg !862
  %44 = load double, ptr %43, align 8, !dbg !862, !tbaa !63
  %45 = fmul contract double %40, %44, !dbg !863
  %46 = fadd contract double %34, %45, !dbg !864
  %47 = add nuw nsw i32 %23, 2, !dbg !865
  %48 = icmp eq i32 %47, 64, !dbg !866
  br i1 %48, label %12, label %21, !dbg !846, !llvm.loop !867
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z21Executefire9expand3x3PdS_S_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1, ptr noundef readonly captures(none) %2) local_unnamed_addr #1 !dbg !869 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !870
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !872
  %6 = add nsw i32 %4, -1
  %7 = add nsw i32 %5, -1
  %8 = mul nuw nsw i32 %4, 13
  %9 = add nuw nsw i32 %8, %5
  %10 = icmp samesign ugt i32 %5, 13
  %11 = icmp samesign ugt i32 %5, 12
  %12 = add nuw nsw i32 %5, 1
  %13 = icmp samesign ugt i32 %5, 11
  %14 = icmp samesign ugt i32 %4, 13
  %15 = mul nuw nsw i32 %6, 13
  %16 = or i32 %7, %6
  %17 = icmp slt i32 %16, 0
  %18 = or i1 %14, %10
  %19 = select i1 %17, i1 true, i1 %18
  %20 = icmp eq i32 %4, 0
  %21 = or i1 %14, %11
  %22 = select i1 %20, i1 true, i1 %21
  %23 = icmp eq i32 %4, 0
  %24 = or i1 %14, %13
  %25 = select i1 %23, i1 true, i1 %24
  %26 = icmp samesign ugt i32 %4, 12
  %27 = mul nuw nsw i32 %4, 13
  %28 = icmp eq i32 %5, 0
  %29 = or i1 %26, %10
  %30 = select i1 %28, i1 true, i1 %29
  %31 = or i1 %26, %11
  %32 = or i1 %26, %13
  %33 = icmp samesign ugt i32 %4, 11
  %34 = mul nuw nsw i32 %4, 13
  %35 = add nuw nsw i32 %34, 13
  %36 = icmp eq i32 %5, 0
  %37 = or i1 %33, %10
  %38 = select i1 %36, i1 true, i1 %37
  %39 = or i1 %33, %11
  %40 = or i1 %33, %13
  br label %41, !dbg !874

41:                                               ; preds = %3, %47
  %42 = phi i32 [ 0, %3 ], [ %54, %47 ]
  %43 = mul nuw nsw i32 %42, 576
  %44 = sub nsw i32 %43, %5
  %45 = add nsw i32 %44, 4
  br label %56, !dbg !875

46:                                               ; preds = %47
  tail call void @llvm.nvvm.barrier0(), !dbg !876
  ret void, !dbg !877

47:                                               ; preds = %181
  %48 = fcmp contract olt double %184, 0.000000e+00, !dbg !878
  %49 = select i1 %48, double 0.000000e+00, double %184, !dbg !878
  %50 = mul nuw nsw i32 %42, 169, !dbg !879
  %51 = add nuw nsw i32 %9, %50, !dbg !880
  %52 = zext nneg i32 %51 to i64, !dbg !881
  %53 = getelementptr inbounds nuw double, ptr %1, i64 %52, !dbg !881
  store double %49, ptr %53, align 8, !dbg !882, !tbaa !63
  %54 = add nuw nsw i32 %42, 1, !dbg !883
  %55 = icmp eq i32 %54, 256, !dbg !884
  br i1 %55, label %46, label %41, !dbg !874, !llvm.loop !885

56:                                               ; preds = %41, %181
  %57 = phi double [ 0.000000e+00, %41 ], [ %184, %181 ]
  %58 = phi i32 [ 0, %41 ], [ %185, %181 ]
  %59 = mul nuw nsw i32 %58, 169
  %60 = mul nuw nsw i32 %58, 9
  %61 = add nsw i32 %45, %60
  %62 = add nuw nsw i32 %15, %59
  %63 = add nsw i32 %61, -3
  br i1 %19, label %75, label %64, !dbg !887

64:                                               ; preds = %56
  %65 = add nsw i32 %62, %7, !dbg !888
  %66 = sext i32 %65 to i64, !dbg !889
  %67 = getelementptr inbounds double, ptr %2, i64 %66, !dbg !889
  %68 = load double, ptr %67, align 8, !dbg !889, !tbaa !63
  %69 = add i32 %63, %7, !dbg !890
  %70 = sext i32 %69 to i64, !dbg !891
  %71 = getelementptr inbounds double, ptr %0, i64 %70, !dbg !891
  %72 = load double, ptr %71, align 8, !dbg !891, !tbaa !63
  %73 = fmul contract double %68, %72, !dbg !892
  %74 = fadd contract double %73, 0.000000e+00, !dbg !893
  br label %75

75:                                               ; preds = %56, %64
  %76 = phi double [ %74, %64 ], [ 0.000000e+00, %56 ]
  br i1 %22, label %87, label %77, !dbg !887

77:                                               ; preds = %75
  %78 = add nuw nsw i32 %62, %5, !dbg !888
  %79 = zext nneg i32 %78 to i64, !dbg !889
  %80 = getelementptr inbounds nuw double, ptr %2, i64 %79, !dbg !889
  %81 = load double, ptr %80, align 8, !dbg !889, !tbaa !63
  %82 = add i32 %63, %5, !dbg !890
  %83 = sext i32 %82 to i64, !dbg !891
  %84 = getelementptr inbounds double, ptr %0, i64 %83, !dbg !891
  %85 = load double, ptr %84, align 8, !dbg !891, !tbaa !63
  %86 = fmul contract double %81, %85, !dbg !892
  br label %87

87:                                               ; preds = %75, %77
  %88 = phi double [ %86, %77 ], [ 0.000000e+00, %75 ]
  %89 = fadd contract double %76, %88, !dbg !893
  br i1 %25, label %100, label %90, !dbg !887

90:                                               ; preds = %87
  %91 = add nuw nsw i32 %62, %12, !dbg !888
  %92 = zext nneg i32 %91 to i64, !dbg !889
  %93 = getelementptr inbounds nuw double, ptr %2, i64 %92, !dbg !889
  %94 = load double, ptr %93, align 8, !dbg !889, !tbaa !63
  %95 = add i32 %63, %12, !dbg !890
  %96 = sext i32 %95 to i64, !dbg !891
  %97 = getelementptr inbounds double, ptr %0, i64 %96, !dbg !891
  %98 = load double, ptr %97, align 8, !dbg !891, !tbaa !63
  %99 = fmul contract double %94, %98, !dbg !892
  br label %100

100:                                              ; preds = %87, %90
  %101 = phi double [ %99, %90 ], [ 0.000000e+00, %87 ]
  %102 = fadd contract double %89, %101, !dbg !893
  %103 = add nuw nsw i32 %27, %59
  br i1 %30, label %114, label %104, !dbg !887

104:                                              ; preds = %100
  %105 = add nsw i32 %103, %7, !dbg !888
  %106 = sext i32 %105 to i64, !dbg !889
  %107 = getelementptr inbounds double, ptr %2, i64 %106, !dbg !889
  %108 = load double, ptr %107, align 8, !dbg !889, !tbaa !63
  %109 = add i32 %61, %7, !dbg !890
  %110 = sext i32 %109 to i64, !dbg !891
  %111 = getelementptr inbounds double, ptr %0, i64 %110, !dbg !891
  %112 = load double, ptr %111, align 8, !dbg !891, !tbaa !63
  %113 = fmul contract double %108, %112, !dbg !892
  br label %114

114:                                              ; preds = %104, %100
  %115 = phi double [ %113, %104 ], [ 0.000000e+00, %100 ]
  %116 = fadd contract double %102, %115, !dbg !893
  br i1 %31, label %127, label %117, !dbg !887

117:                                              ; preds = %114
  %118 = add nuw nsw i32 %103, %5, !dbg !888
  %119 = zext nneg i32 %118 to i64, !dbg !889
  %120 = getelementptr inbounds nuw double, ptr %2, i64 %119, !dbg !889
  %121 = load double, ptr %120, align 8, !dbg !889, !tbaa !63
  %122 = add i32 %61, %5, !dbg !890
  %123 = sext i32 %122 to i64, !dbg !891
  %124 = getelementptr inbounds double, ptr %0, i64 %123, !dbg !891
  %125 = load double, ptr %124, align 8, !dbg !891, !tbaa !63
  %126 = fmul contract double %121, %125, !dbg !892
  br label %127

127:                                              ; preds = %117, %114
  %128 = phi double [ %126, %117 ], [ 0.000000e+00, %114 ]
  %129 = fadd contract double %116, %128, !dbg !893
  br i1 %32, label %140, label %130, !dbg !887

130:                                              ; preds = %127
  %131 = add nuw nsw i32 %103, %12, !dbg !888
  %132 = zext nneg i32 %131 to i64, !dbg !889
  %133 = getelementptr inbounds nuw double, ptr %2, i64 %132, !dbg !889
  %134 = load double, ptr %133, align 8, !dbg !889, !tbaa !63
  %135 = add i32 %61, %12, !dbg !890
  %136 = sext i32 %135 to i64, !dbg !891
  %137 = getelementptr inbounds double, ptr %0, i64 %136, !dbg !891
  %138 = load double, ptr %137, align 8, !dbg !891, !tbaa !63
  %139 = fmul contract double %134, %138, !dbg !892
  br label %140

140:                                              ; preds = %130, %127
  %141 = phi double [ %139, %130 ], [ 0.000000e+00, %127 ]
  %142 = fadd contract double %129, %141, !dbg !893
  %143 = add nuw nsw i32 %35, %59
  %144 = add nsw i32 %61, 3
  br i1 %38, label %155, label %145, !dbg !887

145:                                              ; preds = %140
  %146 = add nsw i32 %143, %7, !dbg !888
  %147 = sext i32 %146 to i64, !dbg !889
  %148 = getelementptr inbounds double, ptr %2, i64 %147, !dbg !889
  %149 = load double, ptr %148, align 8, !dbg !889, !tbaa !63
  %150 = add i32 %144, %7, !dbg !890
  %151 = sext i32 %150 to i64, !dbg !891
  %152 = getelementptr inbounds double, ptr %0, i64 %151, !dbg !891
  %153 = load double, ptr %152, align 8, !dbg !891, !tbaa !63
  %154 = fmul contract double %149, %153, !dbg !892
  br label %155

155:                                              ; preds = %145, %140
  %156 = phi double [ %154, %145 ], [ 0.000000e+00, %140 ]
  %157 = fadd contract double %142, %156, !dbg !893
  br i1 %39, label %168, label %158, !dbg !887

158:                                              ; preds = %155
  %159 = add nuw nsw i32 %143, %5, !dbg !888
  %160 = zext nneg i32 %159 to i64, !dbg !889
  %161 = getelementptr inbounds nuw double, ptr %2, i64 %160, !dbg !889
  %162 = load double, ptr %161, align 8, !dbg !889, !tbaa !63
  %163 = add i32 %144, %5, !dbg !890
  %164 = sext i32 %163 to i64, !dbg !891
  %165 = getelementptr inbounds double, ptr %0, i64 %164, !dbg !891
  %166 = load double, ptr %165, align 8, !dbg !891, !tbaa !63
  %167 = fmul contract double %162, %166, !dbg !892
  br label %168

168:                                              ; preds = %158, %155
  %169 = phi double [ %167, %158 ], [ 0.000000e+00, %155 ]
  %170 = fadd contract double %157, %169, !dbg !893
  br i1 %40, label %181, label %171, !dbg !887

171:                                              ; preds = %168
  %172 = add nuw nsw i32 %143, %12, !dbg !888
  %173 = zext nneg i32 %172 to i64, !dbg !889
  %174 = getelementptr inbounds nuw double, ptr %2, i64 %173, !dbg !889
  %175 = load double, ptr %174, align 8, !dbg !889, !tbaa !63
  %176 = add i32 %144, %12, !dbg !890
  %177 = sext i32 %176 to i64, !dbg !891
  %178 = getelementptr inbounds double, ptr %0, i64 %177, !dbg !891
  %179 = load double, ptr %178, align 8, !dbg !891, !tbaa !63
  %180 = fmul contract double %175, %179, !dbg !892
  br label %181

181:                                              ; preds = %171, %168
  %182 = phi double [ %180, %171 ], [ 0.000000e+00, %168 ]
  %183 = fadd contract double %170, %182, !dbg !893
  %184 = fadd contract double %57, %183, !dbg !894
  %185 = add nuw nsw i32 %58, 1, !dbg !895
  %186 = icmp eq i32 %185, 64, !dbg !896
  br i1 %186, label %47, label %56, !dbg !875, !llvm.loop !897
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z17ExecuteTenthLayerPdS_S_(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef writeonly captures(none) %2) local_unnamed_addr #1 !dbg !899 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !900
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !902
  %6 = icmp ne i32 %4, 0, !dbg !904
  %7 = icmp ne i32 %4, 14
  %8 = and i1 %6, %7, !dbg !905
  %9 = icmp ne i32 %5, 0
  %10 = and i1 %9, %8, !dbg !905
  %11 = icmp ne i32 %5, 14
  %12 = and i1 %11, %10, !dbg !905
  br i1 %12, label %13, label %60, !dbg !905

13:                                               ; preds = %3
  %14 = mul nuw nsw i32 %4, 13
  %15 = add nsw i32 %5, -13
  %16 = add i32 %15, %14
  %17 = getelementptr i8, ptr %1, i64 -8
  %18 = mul nuw nsw i32 %4, 15
  %19 = add nuw nsw i32 %18, %5
  br label %20, !dbg !906

20:                                               ; preds = %13, %23
  %21 = phi i32 [ 0, %13 ], [ %30, %23 ]
  %22 = shl nuw nsw i32 %21, 9
  br label %32, !dbg !907

23:                                               ; preds = %32
  %24 = fcmp contract olt double %57, 0.000000e+00, !dbg !908
  %25 = select i1 %24, double 0.000000e+00, double %57, !dbg !908
  %26 = mul nuw nsw i32 %21, 225, !dbg !909
  %27 = add nuw nsw i32 %19, %26, !dbg !910
  %28 = zext nneg i32 %27 to i64, !dbg !911
  %29 = getelementptr inbounds nuw double, ptr %2, i64 %28, !dbg !911
  store double %25, ptr %29, align 8, !dbg !912, !tbaa !63
  %30 = add nuw nsw i32 %21, 1, !dbg !913
  %31 = icmp eq i32 %30, 1000, !dbg !914
  br i1 %31, label %60, label %20, !dbg !906, !llvm.loop !915

32:                                               ; preds = %32, %20
  %33 = phi i32 [ 0, %20 ], [ %58, %32 ]
  %34 = phi double [ 0.000000e+00, %20 ], [ %57, %32 ]
  %35 = mul nuw nsw i32 %33, 169, !dbg !917
  %36 = add i32 %16, %35, !dbg !918
  %37 = sext i32 %36 to i64, !dbg !919
  %38 = getelementptr double, ptr %17, i64 %37, !dbg !919
  %39 = load double, ptr %38, align 8, !dbg !919, !tbaa !63
  %40 = add nuw nsw i32 %33, %22, !dbg !920
  %41 = zext nneg i32 %40 to i64, !dbg !921
  %42 = getelementptr inbounds nuw double, ptr %0, i64 %41, !dbg !921
  %43 = load double, ptr %42, align 8, !dbg !921, !tbaa !63
  %44 = fmul contract double %39, %43, !dbg !922
  %45 = fadd contract double %34, %44, !dbg !923
  %46 = or disjoint i32 %33, 1, !dbg !924
  %47 = mul nuw nsw i32 %46, 169, !dbg !917
  %48 = add i32 %16, %47, !dbg !918
  %49 = sext i32 %48 to i64, !dbg !919
  %50 = getelementptr double, ptr %17, i64 %49, !dbg !919
  %51 = load double, ptr %50, align 8, !dbg !919, !tbaa !63
  %52 = add nuw nsw i32 %46, %22, !dbg !920
  %53 = zext nneg i32 %52 to i64, !dbg !921
  %54 = getelementptr inbounds nuw double, ptr %0, i64 %53, !dbg !921
  %55 = load double, ptr %54, align 8, !dbg !921, !tbaa !63
  %56 = fmul contract double %51, %55, !dbg !922
  %57 = fadd contract double %45, %56, !dbg !923
  %58 = add nuw nsw i32 %33, 2, !dbg !924
  %59 = icmp eq i32 %58, 512, !dbg !925
  br i1 %59, label %23, label %32, !dbg !907, !llvm.loop !926

60:                                               ; preds = %23, %3
  tail call void @llvm.nvvm.barrier0(), !dbg !928
  ret void, !dbg !929
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z14global_poolingPdS_(ptr noundef readonly captures(none) %0, ptr noundef writeonly captures(none) %1) local_unnamed_addr #1 !dbg !930 {
  %3 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !931
  %4 = mul nuw nsw i32 %3, 225
  %5 = getelementptr inbounds nuw i8, ptr %0, i64 8, !dbg !933
  %6 = getelementptr inbounds nuw i8, ptr %0, i64 16, !dbg !933
  %7 = getelementptr inbounds nuw i8, ptr %0, i64 24, !dbg !933
  %8 = getelementptr inbounds nuw i8, ptr %0, i64 32, !dbg !933
  %9 = getelementptr inbounds nuw i8, ptr %0, i64 40, !dbg !933
  %10 = getelementptr inbounds nuw i8, ptr %0, i64 48, !dbg !933
  %11 = getelementptr inbounds nuw i8, ptr %0, i64 56, !dbg !933
  %12 = getelementptr inbounds nuw i8, ptr %0, i64 64, !dbg !933
  %13 = getelementptr inbounds nuw i8, ptr %0, i64 72, !dbg !933
  %14 = getelementptr inbounds nuw i8, ptr %0, i64 80, !dbg !933
  %15 = getelementptr inbounds nuw i8, ptr %0, i64 88, !dbg !933
  %16 = getelementptr inbounds nuw i8, ptr %0, i64 96, !dbg !933
  %17 = getelementptr inbounds nuw i8, ptr %0, i64 104, !dbg !933
  %18 = getelementptr inbounds nuw i8, ptr %0, i64 112, !dbg !933
  %19 = getelementptr inbounds nuw i8, ptr %0, i64 120, !dbg !933
  br label %20, !dbg !933

20:                                               ; preds = %2, %20
  %21 = phi i32 [ 0, %2 ], [ %89, %20 ]
  %22 = phi double [ 0.000000e+00, %2 ], [ %88, %20 ]
  %23 = mul nuw nsw i32 %21, 15
  %24 = add nuw nsw i32 %23, %4
  %25 = zext nneg i32 %24 to i64, !dbg !934
  %26 = getelementptr inbounds nuw double, ptr %0, i64 %25, !dbg !934
  %27 = load double, ptr %26, align 8, !dbg !934, !tbaa !63
  %28 = fadd contract double %22, %27, !dbg !935
  %29 = zext nneg i32 %24 to i64, !dbg !934
  %30 = getelementptr inbounds nuw double, ptr %5, i64 %29, !dbg !934
  %31 = load double, ptr %30, align 8, !dbg !934, !tbaa !63
  %32 = fadd contract double %28, %31, !dbg !935
  %33 = zext nneg i32 %24 to i64, !dbg !934
  %34 = getelementptr inbounds nuw double, ptr %6, i64 %33, !dbg !934
  %35 = load double, ptr %34, align 8, !dbg !934, !tbaa !63
  %36 = fadd contract double %32, %35, !dbg !935
  %37 = zext nneg i32 %24 to i64, !dbg !934
  %38 = getelementptr inbounds nuw double, ptr %7, i64 %37, !dbg !934
  %39 = load double, ptr %38, align 8, !dbg !934, !tbaa !63
  %40 = fadd contract double %36, %39, !dbg !935
  %41 = zext nneg i32 %24 to i64, !dbg !934
  %42 = getelementptr inbounds nuw double, ptr %8, i64 %41, !dbg !934
  %43 = load double, ptr %42, align 8, !dbg !934, !tbaa !63
  %44 = fadd contract double %40, %43, !dbg !935
  %45 = zext nneg i32 %24 to i64, !dbg !934
  %46 = getelementptr inbounds nuw double, ptr %9, i64 %45, !dbg !934
  %47 = load double, ptr %46, align 8, !dbg !934, !tbaa !63
  %48 = fadd contract double %44, %47, !dbg !935
  %49 = zext nneg i32 %24 to i64, !dbg !934
  %50 = getelementptr inbounds nuw double, ptr %10, i64 %49, !dbg !934
  %51 = load double, ptr %50, align 8, !dbg !934, !tbaa !63
  %52 = fadd contract double %48, %51, !dbg !935
  %53 = zext nneg i32 %24 to i64, !dbg !934
  %54 = getelementptr inbounds nuw double, ptr %11, i64 %53, !dbg !934
  %55 = load double, ptr %54, align 8, !dbg !934, !tbaa !63
  %56 = fadd contract double %52, %55, !dbg !935
  %57 = zext nneg i32 %24 to i64, !dbg !934
  %58 = getelementptr inbounds nuw double, ptr %12, i64 %57, !dbg !934
  %59 = load double, ptr %58, align 8, !dbg !934, !tbaa !63
  %60 = fadd contract double %56, %59, !dbg !935
  %61 = zext nneg i32 %24 to i64, !dbg !934
  %62 = getelementptr inbounds nuw double, ptr %13, i64 %61, !dbg !934
  %63 = load double, ptr %62, align 8, !dbg !934, !tbaa !63
  %64 = fadd contract double %60, %63, !dbg !935
  %65 = zext nneg i32 %24 to i64, !dbg !934
  %66 = getelementptr inbounds nuw double, ptr %14, i64 %65, !dbg !934
  %67 = load double, ptr %66, align 8, !dbg !934, !tbaa !63
  %68 = fadd contract double %64, %67, !dbg !935
  %69 = zext nneg i32 %24 to i64, !dbg !934
  %70 = getelementptr inbounds nuw double, ptr %15, i64 %69, !dbg !934
  %71 = load double, ptr %70, align 8, !dbg !934, !tbaa !63
  %72 = fadd contract double %68, %71, !dbg !935
  %73 = zext nneg i32 %24 to i64, !dbg !934
  %74 = getelementptr inbounds nuw double, ptr %16, i64 %73, !dbg !934
  %75 = load double, ptr %74, align 8, !dbg !934, !tbaa !63
  %76 = fadd contract double %72, %75, !dbg !935
  %77 = zext nneg i32 %24 to i64, !dbg !934
  %78 = getelementptr inbounds nuw double, ptr %17, i64 %77, !dbg !934
  %79 = load double, ptr %78, align 8, !dbg !934, !tbaa !63
  %80 = fadd contract double %76, %79, !dbg !935
  %81 = zext nneg i32 %24 to i64, !dbg !934
  %82 = getelementptr inbounds nuw double, ptr %18, i64 %81, !dbg !934
  %83 = load double, ptr %82, align 8, !dbg !934, !tbaa !63
  %84 = fadd contract double %80, %83, !dbg !935
  %85 = zext nneg i32 %24 to i64, !dbg !934
  %86 = getelementptr inbounds nuw double, ptr %19, i64 %85, !dbg !934
  %87 = load double, ptr %86, align 8, !dbg !934, !tbaa !63
  %88 = fadd contract double %84, %87, !dbg !935
  %89 = add nuw nsw i32 %21, 1, !dbg !936
  %90 = icmp eq i32 %89, 15, !dbg !937
  br i1 %90, label %91, label %20, !dbg !933, !llvm.loop !938

91:                                               ; preds = %20
  %92 = fdiv contract double %88, 2.250000e+02, !dbg !940
  %93 = zext nneg i32 %3 to i64, !dbg !941
  %94 = getelementptr inbounds nuw double, ptr %1, i64 %93, !dbg !941
  store double %92, ptr %94, align 8, !dbg !942, !tbaa !63
  tail call void @llvm.nvvm.barrier0(), !dbg !943
  ret void, !dbg !944
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.umin.i32(i32, i32) #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10, !11, !12, !13, !14, !15, !16, !17, !18, !19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34, !35, !36, !37}
!llvm.ident = !{!38, !39}
!nvvmir.version = !{!40}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "SN.cu", directory: "/home/john/nvidia/Tango/GPU/SqueezeNet")
!8 = !{ptr @_Z17ExecuteFirstLayerPdPiS0_S0_S_}
!9 = !{ptr @_Z8pooling1PdS_iiiiiii}
!10 = !{ptr @_Z22Executefire2squeeze1x1PdS_S_}
!11 = !{ptr @_Z21Executefire2expand1x1PdS_S_}
!12 = !{ptr @_Z21Executefire2expand3x3PdS_S_}
!13 = !{ptr @_Z22Executefire3squeeze1x1PdS_S_}
!14 = !{ptr @_Z21Executefire3expand1x1PdS_S_}
!15 = !{ptr @_Z21Executefire3expand3x3PdS_S_}
!16 = !{ptr @_Z22Executefire4squeeze1x1PdS_S_}
!17 = !{ptr @_Z21Executefire4expand1x1PdS_S_}
!18 = !{ptr @_Z21Executefire4expand3x3PdS_S_}
!19 = !{ptr @_Z8pooling4PdS_iiiiiii}
!20 = !{ptr @_Z22Executefire5squeeze1x1PdS_S_}
!21 = !{ptr @_Z21Executefire5expand1x1PdS_S_}
!22 = !{ptr @_Z21Executefire5expand3x3PdS_S_}
!23 = !{ptr @_Z22Executefire6squeeze1x1PdS_S_}
!24 = !{ptr @_Z21Executefire6expand1x1PdS_S_}
!25 = !{ptr @_Z21Executefire6expand3x3PdS_S_}
!26 = !{ptr @_Z22Executefire7squeeze1x1PdS_S_}
!27 = !{ptr @_Z21Executefire7expand1x1PdS_S_}
!28 = !{ptr @_Z21Executefire7expand3x3PdS_S_}
!29 = !{ptr @_Z22Executefire8squeeze1x1PdS_S_}
!30 = !{ptr @_Z21Executefire8expand1x1PdS_S_}
!31 = !{ptr @_Z21Executefire8expand3x3PdS_S_}
!32 = !{ptr @_Z8pooling8PdS_iiiiiii}
!33 = !{ptr @_Z22Executefire9squeeze1x1PdS_S_}
!34 = !{ptr @_Z21Executefire9expand1x1PdS_S_}
!35 = !{ptr @_Z21Executefire9expand3x3PdS_S_}
!36 = !{ptr @_Z17ExecuteTenthLayerPdS_S_}
!37 = !{ptr @_Z14global_poolingPdS_}
!38 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!39 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!40 = !{i32 2, i32 0}
!41 = distinct !DISubprogram(name: "ExecuteFirstLayer", scope: !7, file: !7, line: 1045, type: !42, scopeLine: 1048, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!42 = !DISubroutineType(types: !43)
!43 = !{}
!44 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !47)
!45 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !46, file: !46, line: 53, type: !42, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!46 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!47 = distinct !DILocation(line: 1049, column: 12, scope: !41)
!48 = !DILocation(line: 1049, column: 25, scope: !41)
!49 = !DILocation(line: 1049, column: 29, scope: !41)
!50 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !52)
!51 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !46, file: !46, line: 66, type: !42, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!52 = distinct !DILocation(line: 1050, column: 12, scope: !41)
!53 = !DILocation(line: 1050, column: 24, scope: !41)
!54 = !DILocation(line: 1052, column: 3, scope: !41)
!55 = !DILocation(line: 1054, column: 5, scope: !41)
!56 = !DILocation(line: 1088, column: 1, scope: !41)
!57 = !DILocation(line: 1055, column: 7, scope: !41)
!58 = !DILocation(line: 1080, column: 16, scope: !41)
!59 = !DILocation(line: 1082, column: 29, scope: !41)
!60 = !DILocation(line: 1082, column: 57, scope: !41)
!61 = !DILocation(line: 1082, column: 5, scope: !41)
!62 = !DILocation(line: 1082, column: 74, scope: !41)
!63 = !{!64, !64, i64 0}
!64 = !{!"double", !65, i64 0}
!65 = !{!"omnipotent char", !66, i64 0}
!66 = !{!"Simple C++ TBAA"}
!67 = !DILocation(line: 1052, column: 28, scope: !41)
!68 = !DILocation(line: 1052, column: 21, scope: !41)
!69 = distinct !{!69, !54, !70, !71}
!70 = !DILocation(line: 1085, column: 3, scope: !41)
!71 = !{!"llvm.loop.mustprogress"}
!72 = !DILocation(line: 0, scope: !41)
!73 = !DILocation(line: 1054, column: 38, scope: !41)
!74 = !DILocation(line: 1054, column: 27, scope: !41)
!75 = distinct !{!75, !55, !76, !71}
!76 = !DILocation(line: 1079, column: 5, scope: !41)
!77 = !DILocation(line: 1059, column: 19, scope: !41)
!78 = !DILocation(line: 1058, column: 27, scope: !41)
!79 = !DILocation(line: 1066, column: 70, scope: !41)
!80 = !DILocation(line: 1066, column: 25, scope: !41)
!81 = !{!82, !82, i64 0}
!82 = !{!"int", !65, i64 0}
!83 = !DILocation(line: 1068, column: 50, scope: !41)
!84 = !DILocation(line: 1068, column: 29, scope: !41)
!85 = !DILocation(line: 1067, column: 63, scope: !41)
!86 = !DILocation(line: 1069, column: 25, scope: !41)
!87 = !DILocation(line: 1071, column: 55, scope: !41)
!88 = !DILocation(line: 1071, column: 29, scope: !41)
!89 = !DILocation(line: 1070, column: 63, scope: !41)
!90 = !DILocation(line: 1068, column: 61, scope: !41)
!91 = !DILocation(line: 1072, column: 25, scope: !41)
!92 = !DILocation(line: 1074, column: 55, scope: !41)
!93 = !DILocation(line: 1074, column: 29, scope: !41)
!94 = !DILocation(line: 1073, column: 63, scope: !41)
!95 = !DILocation(line: 1071, column: 66, scope: !41)
!96 = !DILocation(line: 1055, column: 40, scope: !41)
!97 = !DILocation(line: 1055, column: 29, scope: !41)
!98 = distinct !{!98, !57, !99, !71}
!99 = !DILocation(line: 1078, column: 7, scope: !41)
!100 = distinct !DISubprogram(name: "pooling1", scope: !7, file: !7, line: 1090, type: !42, scopeLine: 1092, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!101 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !102)
!102 = distinct !DILocation(line: 1093, column: 13, scope: !100)
!103 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !104)
!104 = distinct !DILocation(line: 1094, column: 13, scope: !100)
!105 = !DILocation(line: 1097, column: 5, scope: !100)
!106 = !DILocation(line: 1118, column: 3, scope: !100)
!107 = !DILocation(line: 1121, column: 1, scope: !100)
!108 = !DILocation(line: 1098, column: 19, scope: !100)
!109 = !DILocation(line: 1100, column: 11, scope: !100)
!110 = !DILocation(line: 1103, column: 13, scope: !100)
!111 = !DILocation(line: 1107, column: 69, scope: !100)
!112 = !DILocation(line: 1107, column: 21, scope: !100)
!113 = !DILocation(line: 1106, column: 23, scope: !100)
!114 = !DILocation(line: 1103, column: 50, scope: !100)
!115 = distinct !{!115, !110, !116, !71}
!116 = !DILocation(line: 1109, column: 13, scope: !100)
!117 = !DILocation(line: 0, scope: !100)
!118 = !DILocation(line: 1100, column: 48, scope: !100)
!119 = distinct !{!119, !109, !120, !71}
!120 = !DILocation(line: 1110, column: 11, scope: !100)
!121 = !DILocation(line: 1095, column: 10, scope: !100)
!122 = !DILocation(line: 1111, column: 39, scope: !100)
!123 = !DILocation(line: 1111, column: 67, scope: !100)
!124 = !DILocation(line: 1111, column: 11, scope: !100)
!125 = !DILocation(line: 1112, column: 42, scope: !100)
!126 = !DILocation(line: 1114, column: 9, scope: !100)
!127 = !DILocation(line: 1097, column: 45, scope: !100)
!128 = !DILocation(line: 1097, column: 33, scope: !100)
!129 = distinct !{!129, !105, !130, !71}
!130 = !DILocation(line: 1116, column: 5, scope: !100)
!131 = distinct !DISubprogram(name: "Executefire2squeeze1x1", scope: !7, file: !7, line: 1123, type: !42, scopeLine: 1125, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!132 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !133)
!133 = distinct !DILocation(line: 1127, column: 11, scope: !131)
!134 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !135)
!135 = distinct !DILocation(line: 1128, column: 11, scope: !131)
!136 = !DILocation(line: 1129, column: 3, scope: !131)
!137 = !DILocation(line: 1131, column: 5, scope: !131)
!138 = !DILocation(line: 1143, column: 3, scope: !131)
!139 = !DILocation(line: 1146, column: 1, scope: !131)
!140 = !DILocation(line: 1138, column: 18, scope: !131)
!141 = !DILocation(line: 1140, column: 37, scope: !131)
!142 = !DILocation(line: 1140, column: 51, scope: !131)
!143 = !DILocation(line: 1140, column: 5, scope: !131)
!144 = !DILocation(line: 1140, column: 56, scope: !131)
!145 = !DILocation(line: 1129, column: 28, scope: !131)
!146 = !DILocation(line: 1129, column: 21, scope: !131)
!147 = distinct !{!147, !136, !148, !71}
!148 = !DILocation(line: 1142, column: 3, scope: !131)
!149 = !DILocation(line: 1134, column: 42, scope: !131)
!150 = !DILocation(line: 1134, column: 56, scope: !131)
!151 = !DILocation(line: 1134, column: 19, scope: !131)
!152 = !DILocation(line: 1135, column: 54, scope: !131)
!153 = !DILocation(line: 1135, column: 19, scope: !131)
!154 = !DILocation(line: 1134, column: 61, scope: !131)
!155 = !DILocation(line: 1134, column: 16, scope: !131)
!156 = !DILocation(line: 1131, column: 30, scope: !131)
!157 = !DILocation(line: 1131, column: 23, scope: !131)
!158 = distinct !{!158, !137, !159, !71}
!159 = !DILocation(line: 1136, column: 5, scope: !131)
!160 = distinct !DISubprogram(name: "Executefire2expand1x1", scope: !7, file: !7, line: 1148, type: !42, scopeLine: 1150, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!161 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !162)
!162 = distinct !DILocation(line: 1152, column: 11, scope: !160)
!163 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !164)
!164 = distinct !DILocation(line: 1153, column: 11, scope: !160)
!165 = !DILocation(line: 1154, column: 3, scope: !160)
!166 = !DILocation(line: 1156, column: 5, scope: !160)
!167 = !DILocation(line: 1169, column: 3, scope: !160)
!168 = !DILocation(line: 1172, column: 1, scope: !160)
!169 = !DILocation(line: 1165, column: 18, scope: !160)
!170 = !DILocation(line: 1167, column: 27, scope: !160)
!171 = !DILocation(line: 1167, column: 41, scope: !160)
!172 = !DILocation(line: 1167, column: 5, scope: !160)
!173 = !DILocation(line: 1167, column: 46, scope: !160)
!174 = !DILocation(line: 1154, column: 28, scope: !160)
!175 = !DILocation(line: 1154, column: 21, scope: !160)
!176 = distinct !{!176, !165, !177, !71}
!177 = !DILocation(line: 1168, column: 3, scope: !160)
!178 = !DILocation(line: 1158, column: 48, scope: !160)
!179 = !DILocation(line: 1158, column: 62, scope: !160)
!180 = !DILocation(line: 1158, column: 16, scope: !160)
!181 = !DILocation(line: 1159, column: 50, scope: !160)
!182 = !DILocation(line: 1159, column: 16, scope: !160)
!183 = !DILocation(line: 1158, column: 67, scope: !160)
!184 = !DILocation(line: 1162, column: 16, scope: !160)
!185 = !DILocation(line: 1156, column: 30, scope: !160)
!186 = !DILocation(line: 1156, column: 23, scope: !160)
!187 = distinct !{!187, !166, !188, !71}
!188 = !DILocation(line: 1163, column: 5, scope: !160)
!189 = distinct !DISubprogram(name: "Executefire2expand3x3", scope: !7, file: !7, line: 1174, type: !42, scopeLine: 1176, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!190 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !191)
!191 = distinct !DILocation(line: 1178, column: 11, scope: !189)
!192 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !193)
!193 = distinct !DILocation(line: 1179, column: 11, scope: !189)
!194 = !DILocation(line: 1180, column: 3, scope: !189)
!195 = !DILocation(line: 1182, column: 5, scope: !189)
!196 = !DILocation(line: 1206, column: 1, scope: !189)
!197 = !DILocation(line: 1202, column: 18, scope: !189)
!198 = !DILocation(line: 1204, column: 27, scope: !189)
!199 = !DILocation(line: 1204, column: 41, scope: !189)
!200 = !DILocation(line: 1204, column: 5, scope: !189)
!201 = !DILocation(line: 1204, column: 46, scope: !189)
!202 = !DILocation(line: 1180, column: 28, scope: !189)
!203 = !DILocation(line: 1180, column: 21, scope: !189)
!204 = distinct !{!204, !194, !205, !71}
!205 = !DILocation(line: 1205, column: 3, scope: !189)
!206 = !DILocation(line: 1189, column: 21, scope: !189)
!207 = !DILocation(line: 1194, column: 69, scope: !189)
!208 = !DILocation(line: 1194, column: 23, scope: !189)
!209 = !DILocation(line: 1195, column: 65, scope: !189)
!210 = !DILocation(line: 1195, column: 23, scope: !189)
!211 = !DILocation(line: 1194, column: 74, scope: !189)
!212 = !DILocation(line: 0, scope: !189)
!213 = !DILocation(line: 1199, column: 16, scope: !189)
!214 = !DILocation(line: 1182, column: 30, scope: !189)
!215 = !DILocation(line: 1182, column: 23, scope: !189)
!216 = distinct !{!216, !195, !217, !71}
!217 = !DILocation(line: 1200, column: 5, scope: !189)
!218 = distinct !DISubprogram(name: "Executefire3squeeze1x1", scope: !7, file: !7, line: 1208, type: !42, scopeLine: 1210, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!219 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !220)
!220 = distinct !DILocation(line: 1212, column: 11, scope: !218)
!221 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !222)
!222 = distinct !DILocation(line: 1213, column: 11, scope: !218)
!223 = !DILocation(line: 1214, column: 3, scope: !218)
!224 = !DILocation(line: 1216, column: 5, scope: !218)
!225 = !DILocation(line: 1228, column: 3, scope: !218)
!226 = !DILocation(line: 1231, column: 1, scope: !218)
!227 = !DILocation(line: 1223, column: 18, scope: !218)
!228 = !DILocation(line: 1225, column: 37, scope: !218)
!229 = !DILocation(line: 1225, column: 51, scope: !218)
!230 = !DILocation(line: 1225, column: 5, scope: !218)
!231 = !DILocation(line: 1225, column: 56, scope: !218)
!232 = !DILocation(line: 1214, column: 28, scope: !218)
!233 = !DILocation(line: 1214, column: 21, scope: !218)
!234 = distinct !{!234, !223, !235, !71}
!235 = !DILocation(line: 1227, column: 3, scope: !218)
!236 = !DILocation(line: 1219, column: 41, scope: !218)
!237 = !DILocation(line: 1219, column: 55, scope: !218)
!238 = !DILocation(line: 1219, column: 19, scope: !218)
!239 = !DILocation(line: 1220, column: 55, scope: !218)
!240 = !DILocation(line: 1220, column: 19, scope: !218)
!241 = !DILocation(line: 1219, column: 60, scope: !218)
!242 = !DILocation(line: 1219, column: 16, scope: !218)
!243 = !DILocation(line: 1216, column: 31, scope: !218)
!244 = !DILocation(line: 1216, column: 23, scope: !218)
!245 = distinct !{!245, !224, !246, !71}
!246 = !DILocation(line: 1221, column: 5, scope: !218)
!247 = distinct !DISubprogram(name: "Executefire3expand1x1", scope: !7, file: !7, line: 1233, type: !42, scopeLine: 1235, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!248 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !249)
!249 = distinct !DILocation(line: 1237, column: 11, scope: !247)
!250 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !251)
!251 = distinct !DILocation(line: 1238, column: 11, scope: !247)
!252 = !DILocation(line: 1239, column: 3, scope: !247)
!253 = !DILocation(line: 1241, column: 5, scope: !247)
!254 = !DILocation(line: 1254, column: 3, scope: !247)
!255 = !DILocation(line: 1257, column: 1, scope: !247)
!256 = !DILocation(line: 1250, column: 18, scope: !247)
!257 = !DILocation(line: 1252, column: 27, scope: !247)
!258 = !DILocation(line: 1252, column: 41, scope: !247)
!259 = !DILocation(line: 1252, column: 5, scope: !247)
!260 = !DILocation(line: 1252, column: 46, scope: !247)
!261 = !DILocation(line: 1239, column: 28, scope: !247)
!262 = !DILocation(line: 1239, column: 21, scope: !247)
!263 = distinct !{!263, !252, !264, !71}
!264 = !DILocation(line: 1253, column: 3, scope: !247)
!265 = !DILocation(line: 1243, column: 48, scope: !247)
!266 = !DILocation(line: 1243, column: 62, scope: !247)
!267 = !DILocation(line: 1243, column: 16, scope: !247)
!268 = !DILocation(line: 1244, column: 50, scope: !247)
!269 = !DILocation(line: 1244, column: 16, scope: !247)
!270 = !DILocation(line: 1243, column: 67, scope: !247)
!271 = !DILocation(line: 1247, column: 16, scope: !247)
!272 = !DILocation(line: 1241, column: 30, scope: !247)
!273 = !DILocation(line: 1241, column: 23, scope: !247)
!274 = distinct !{!274, !253, !275, !71}
!275 = !DILocation(line: 1248, column: 5, scope: !247)
!276 = distinct !DISubprogram(name: "Executefire3expand3x3", scope: !7, file: !7, line: 1259, type: !42, scopeLine: 1261, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!277 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !278)
!278 = distinct !DILocation(line: 1263, column: 11, scope: !276)
!279 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !280)
!280 = distinct !DILocation(line: 1264, column: 11, scope: !276)
!281 = !DILocation(line: 1265, column: 3, scope: !276)
!282 = !DILocation(line: 1267, column: 5, scope: !276)
!283 = !DILocation(line: 1291, column: 3, scope: !276)
!284 = !DILocation(line: 1294, column: 1, scope: !276)
!285 = !DILocation(line: 1287, column: 18, scope: !276)
!286 = !DILocation(line: 1289, column: 27, scope: !276)
!287 = !DILocation(line: 1289, column: 41, scope: !276)
!288 = !DILocation(line: 1289, column: 5, scope: !276)
!289 = !DILocation(line: 1289, column: 46, scope: !276)
!290 = !DILocation(line: 1265, column: 28, scope: !276)
!291 = !DILocation(line: 1265, column: 21, scope: !276)
!292 = distinct !{!292, !281, !293, !71}
!293 = !DILocation(line: 1290, column: 3, scope: !276)
!294 = !DILocation(line: 1274, column: 21, scope: !276)
!295 = !DILocation(line: 1279, column: 69, scope: !276)
!296 = !DILocation(line: 1279, column: 23, scope: !276)
!297 = !DILocation(line: 1280, column: 65, scope: !276)
!298 = !DILocation(line: 1280, column: 23, scope: !276)
!299 = !DILocation(line: 1279, column: 74, scope: !276)
!300 = !DILocation(line: 0, scope: !276)
!301 = !DILocation(line: 1284, column: 16, scope: !276)
!302 = !DILocation(line: 1267, column: 30, scope: !276)
!303 = !DILocation(line: 1267, column: 23, scope: !276)
!304 = distinct !{!304, !282, !305, !71}
!305 = !DILocation(line: 1285, column: 5, scope: !276)
!306 = distinct !DISubprogram(name: "Executefire4squeeze1x1", scope: !7, file: !7, line: 1296, type: !42, scopeLine: 1298, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!307 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !308)
!308 = distinct !DILocation(line: 1300, column: 11, scope: !306)
!309 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !310)
!310 = distinct !DILocation(line: 1301, column: 11, scope: !306)
!311 = !DILocation(line: 1302, column: 3, scope: !306)
!312 = !DILocation(line: 1304, column: 5, scope: !306)
!313 = !DILocation(line: 1316, column: 3, scope: !306)
!314 = !DILocation(line: 1319, column: 1, scope: !306)
!315 = !DILocation(line: 1311, column: 18, scope: !306)
!316 = !DILocation(line: 1313, column: 37, scope: !306)
!317 = !DILocation(line: 1313, column: 51, scope: !306)
!318 = !DILocation(line: 1313, column: 5, scope: !306)
!319 = !DILocation(line: 1313, column: 56, scope: !306)
!320 = !DILocation(line: 1302, column: 28, scope: !306)
!321 = !DILocation(line: 1302, column: 21, scope: !306)
!322 = distinct !{!322, !311, !323, !71}
!323 = !DILocation(line: 1315, column: 3, scope: !306)
!324 = !DILocation(line: 1307, column: 41, scope: !306)
!325 = !DILocation(line: 1307, column: 55, scope: !306)
!326 = !DILocation(line: 1307, column: 19, scope: !306)
!327 = !DILocation(line: 1308, column: 55, scope: !306)
!328 = !DILocation(line: 1308, column: 19, scope: !306)
!329 = !DILocation(line: 1307, column: 60, scope: !306)
!330 = !DILocation(line: 1307, column: 16, scope: !306)
!331 = !DILocation(line: 1304, column: 31, scope: !306)
!332 = !DILocation(line: 1304, column: 23, scope: !306)
!333 = distinct !{!333, !312, !334, !71}
!334 = !DILocation(line: 1309, column: 5, scope: !306)
!335 = distinct !DISubprogram(name: "Executefire4expand1x1", scope: !7, file: !7, line: 1321, type: !42, scopeLine: 1323, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!336 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !337)
!337 = distinct !DILocation(line: 1325, column: 11, scope: !335)
!338 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !339)
!339 = distinct !DILocation(line: 1326, column: 11, scope: !335)
!340 = !DILocation(line: 1327, column: 3, scope: !335)
!341 = !DILocation(line: 1329, column: 5, scope: !335)
!342 = !DILocation(line: 1342, column: 3, scope: !335)
!343 = !DILocation(line: 1345, column: 1, scope: !335)
!344 = !DILocation(line: 1338, column: 18, scope: !335)
!345 = !DILocation(line: 1340, column: 27, scope: !335)
!346 = !DILocation(line: 1340, column: 41, scope: !335)
!347 = !DILocation(line: 1340, column: 5, scope: !335)
!348 = !DILocation(line: 1340, column: 46, scope: !335)
!349 = !DILocation(line: 1327, column: 29, scope: !335)
!350 = !DILocation(line: 1327, column: 21, scope: !335)
!351 = distinct !{!351, !340, !352, !71}
!352 = !DILocation(line: 1341, column: 3, scope: !335)
!353 = !DILocation(line: 1331, column: 48, scope: !335)
!354 = !DILocation(line: 1331, column: 62, scope: !335)
!355 = !DILocation(line: 1331, column: 16, scope: !335)
!356 = !DILocation(line: 1332, column: 50, scope: !335)
!357 = !DILocation(line: 1332, column: 16, scope: !335)
!358 = !DILocation(line: 1331, column: 67, scope: !335)
!359 = !DILocation(line: 1335, column: 16, scope: !335)
!360 = !DILocation(line: 1329, column: 30, scope: !335)
!361 = !DILocation(line: 1329, column: 23, scope: !335)
!362 = distinct !{!362, !341, !363, !71}
!363 = !DILocation(line: 1336, column: 5, scope: !335)
!364 = distinct !DISubprogram(name: "Executefire4expand3x3", scope: !7, file: !7, line: 1347, type: !42, scopeLine: 1349, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!365 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !366)
!366 = distinct !DILocation(line: 1351, column: 11, scope: !364)
!367 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !368)
!368 = distinct !DILocation(line: 1352, column: 11, scope: !364)
!369 = !DILocation(line: 1353, column: 3, scope: !364)
!370 = !DILocation(line: 1355, column: 5, scope: !364)
!371 = !DILocation(line: 1379, column: 3, scope: !364)
!372 = !DILocation(line: 1382, column: 1, scope: !364)
!373 = !DILocation(line: 1375, column: 18, scope: !364)
!374 = !DILocation(line: 1377, column: 27, scope: !364)
!375 = !DILocation(line: 1377, column: 41, scope: !364)
!376 = !DILocation(line: 1377, column: 5, scope: !364)
!377 = !DILocation(line: 1377, column: 46, scope: !364)
!378 = !DILocation(line: 1353, column: 29, scope: !364)
!379 = !DILocation(line: 1353, column: 21, scope: !364)
!380 = distinct !{!380, !369, !381, !71}
!381 = !DILocation(line: 1378, column: 3, scope: !364)
!382 = !DILocation(line: 1362, column: 21, scope: !364)
!383 = !DILocation(line: 1367, column: 69, scope: !364)
!384 = !DILocation(line: 1367, column: 23, scope: !364)
!385 = !DILocation(line: 1368, column: 65, scope: !364)
!386 = !DILocation(line: 1368, column: 23, scope: !364)
!387 = !DILocation(line: 1367, column: 74, scope: !364)
!388 = !DILocation(line: 0, scope: !364)
!389 = !DILocation(line: 1372, column: 16, scope: !364)
!390 = !DILocation(line: 1355, column: 30, scope: !364)
!391 = !DILocation(line: 1355, column: 23, scope: !364)
!392 = distinct !{!392, !370, !393, !71}
!393 = !DILocation(line: 1373, column: 5, scope: !364)
!394 = distinct !DISubprogram(name: "pooling4", scope: !7, file: !7, line: 1384, type: !42, scopeLine: 1386, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!395 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !396)
!396 = distinct !DILocation(line: 1387, column: 13, scope: !394)
!397 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !398)
!398 = distinct !DILocation(line: 1388, column: 13, scope: !394)
!399 = !DILocation(line: 1391, column: 5, scope: !394)
!400 = !DILocation(line: 1411, column: 3, scope: !394)
!401 = !DILocation(line: 1414, column: 1, scope: !394)
!402 = !DILocation(line: 1392, column: 19, scope: !394)
!403 = !DILocation(line: 1394, column: 11, scope: !394)
!404 = !DILocation(line: 1397, column: 13, scope: !394)
!405 = !DILocation(line: 1400, column: 72, scope: !394)
!406 = !DILocation(line: 1400, column: 27, scope: !394)
!407 = !DILocation(line: 1400, column: 23, scope: !394)
!408 = !DILocation(line: 1397, column: 50, scope: !394)
!409 = distinct !{!409, !404, !410, !71}
!410 = !DILocation(line: 1402, column: 13, scope: !394)
!411 = !DILocation(line: 0, scope: !394)
!412 = !DILocation(line: 1394, column: 48, scope: !394)
!413 = distinct !{!413, !403, !414, !71}
!414 = !DILocation(line: 1403, column: 11, scope: !394)
!415 = !DILocation(line: 1389, column: 10, scope: !394)
!416 = !DILocation(line: 1404, column: 39, scope: !394)
!417 = !DILocation(line: 1404, column: 67, scope: !394)
!418 = !DILocation(line: 1404, column: 11, scope: !394)
!419 = !DILocation(line: 1405, column: 42, scope: !394)
!420 = !DILocation(line: 1407, column: 9, scope: !394)
!421 = !DILocation(line: 1391, column: 46, scope: !394)
!422 = !DILocation(line: 1391, column: 33, scope: !394)
!423 = distinct !{!423, !399, !424, !71}
!424 = !DILocation(line: 1409, column: 5, scope: !394)
!425 = distinct !DISubprogram(name: "Executefire5squeeze1x1", scope: !7, file: !7, line: 1416, type: !42, scopeLine: 1418, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!426 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !427)
!427 = distinct !DILocation(line: 1420, column: 11, scope: !425)
!428 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !429)
!429 = distinct !DILocation(line: 1421, column: 11, scope: !425)
!430 = !DILocation(line: 1422, column: 3, scope: !425)
!431 = !DILocation(line: 1424, column: 5, scope: !425)
!432 = !DILocation(line: 1436, column: 3, scope: !425)
!433 = !DILocation(line: 1439, column: 1, scope: !425)
!434 = !DILocation(line: 1431, column: 18, scope: !425)
!435 = !DILocation(line: 1433, column: 37, scope: !425)
!436 = !DILocation(line: 1433, column: 51, scope: !425)
!437 = !DILocation(line: 1433, column: 5, scope: !425)
!438 = !DILocation(line: 1433, column: 56, scope: !425)
!439 = !DILocation(line: 1422, column: 28, scope: !425)
!440 = !DILocation(line: 1422, column: 21, scope: !425)
!441 = distinct !{!441, !430, !442, !71}
!442 = !DILocation(line: 1435, column: 3, scope: !425)
!443 = !DILocation(line: 1427, column: 41, scope: !425)
!444 = !DILocation(line: 1427, column: 55, scope: !425)
!445 = !DILocation(line: 1427, column: 19, scope: !425)
!446 = !DILocation(line: 1428, column: 55, scope: !425)
!447 = !DILocation(line: 1428, column: 19, scope: !425)
!448 = !DILocation(line: 1427, column: 60, scope: !425)
!449 = !DILocation(line: 1427, column: 16, scope: !425)
!450 = !DILocation(line: 1424, column: 31, scope: !425)
!451 = !DILocation(line: 1424, column: 23, scope: !425)
!452 = distinct !{!452, !431, !453, !71}
!453 = !DILocation(line: 1429, column: 5, scope: !425)
!454 = distinct !DISubprogram(name: "Executefire5expand1x1", scope: !7, file: !7, line: 1441, type: !42, scopeLine: 1443, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!455 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !456)
!456 = distinct !DILocation(line: 1445, column: 11, scope: !454)
!457 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !458)
!458 = distinct !DILocation(line: 1446, column: 11, scope: !454)
!459 = !DILocation(line: 1447, column: 3, scope: !454)
!460 = !DILocation(line: 1449, column: 5, scope: !454)
!461 = !DILocation(line: 1462, column: 3, scope: !454)
!462 = !DILocation(line: 1465, column: 1, scope: !454)
!463 = !DILocation(line: 1458, column: 18, scope: !454)
!464 = !DILocation(line: 1460, column: 27, scope: !454)
!465 = !DILocation(line: 1460, column: 41, scope: !454)
!466 = !DILocation(line: 1460, column: 5, scope: !454)
!467 = !DILocation(line: 1460, column: 46, scope: !454)
!468 = !DILocation(line: 1447, column: 29, scope: !454)
!469 = !DILocation(line: 1447, column: 21, scope: !454)
!470 = distinct !{!470, !459, !471, !71}
!471 = !DILocation(line: 1461, column: 3, scope: !454)
!472 = !DILocation(line: 1451, column: 48, scope: !454)
!473 = !DILocation(line: 1451, column: 62, scope: !454)
!474 = !DILocation(line: 1451, column: 16, scope: !454)
!475 = !DILocation(line: 1452, column: 50, scope: !454)
!476 = !DILocation(line: 1452, column: 16, scope: !454)
!477 = !DILocation(line: 1451, column: 67, scope: !454)
!478 = !DILocation(line: 1455, column: 16, scope: !454)
!479 = !DILocation(line: 1449, column: 30, scope: !454)
!480 = !DILocation(line: 1449, column: 23, scope: !454)
!481 = distinct !{!481, !460, !482, !71}
!482 = !DILocation(line: 1456, column: 5, scope: !454)
!483 = distinct !DISubprogram(name: "Executefire5expand3x3", scope: !7, file: !7, line: 1467, type: !42, scopeLine: 1469, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!484 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !485)
!485 = distinct !DILocation(line: 1471, column: 11, scope: !483)
!486 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !487)
!487 = distinct !DILocation(line: 1472, column: 11, scope: !483)
!488 = !DILocation(line: 1473, column: 3, scope: !483)
!489 = !DILocation(line: 1475, column: 5, scope: !483)
!490 = !DILocation(line: 1499, column: 3, scope: !483)
!491 = !DILocation(line: 1502, column: 1, scope: !483)
!492 = !DILocation(line: 1495, column: 18, scope: !483)
!493 = !DILocation(line: 1497, column: 27, scope: !483)
!494 = !DILocation(line: 1497, column: 41, scope: !483)
!495 = !DILocation(line: 1497, column: 5, scope: !483)
!496 = !DILocation(line: 1497, column: 46, scope: !483)
!497 = !DILocation(line: 1473, column: 29, scope: !483)
!498 = !DILocation(line: 1473, column: 21, scope: !483)
!499 = distinct !{!499, !488, !500, !71}
!500 = !DILocation(line: 1498, column: 3, scope: !483)
!501 = !DILocation(line: 1482, column: 21, scope: !483)
!502 = !DILocation(line: 1487, column: 69, scope: !483)
!503 = !DILocation(line: 1487, column: 23, scope: !483)
!504 = !DILocation(line: 1488, column: 65, scope: !483)
!505 = !DILocation(line: 1488, column: 23, scope: !483)
!506 = !DILocation(line: 1487, column: 74, scope: !483)
!507 = !DILocation(line: 0, scope: !483)
!508 = !DILocation(line: 1492, column: 16, scope: !483)
!509 = !DILocation(line: 1475, column: 30, scope: !483)
!510 = !DILocation(line: 1475, column: 23, scope: !483)
!511 = distinct !{!511, !489, !512, !71}
!512 = !DILocation(line: 1493, column: 5, scope: !483)
!513 = distinct !DISubprogram(name: "Executefire6squeeze1x1", scope: !7, file: !7, line: 1504, type: !42, scopeLine: 1506, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!514 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !515)
!515 = distinct !DILocation(line: 1508, column: 11, scope: !513)
!516 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !517)
!517 = distinct !DILocation(line: 1509, column: 11, scope: !513)
!518 = !DILocation(line: 1510, column: 3, scope: !513)
!519 = !DILocation(line: 1512, column: 5, scope: !513)
!520 = !DILocation(line: 1524, column: 3, scope: !513)
!521 = !DILocation(line: 1527, column: 1, scope: !513)
!522 = !DILocation(line: 1519, column: 18, scope: !513)
!523 = !DILocation(line: 1521, column: 37, scope: !513)
!524 = !DILocation(line: 1521, column: 51, scope: !513)
!525 = !DILocation(line: 1521, column: 5, scope: !513)
!526 = !DILocation(line: 1521, column: 56, scope: !513)
!527 = !DILocation(line: 1510, column: 28, scope: !513)
!528 = !DILocation(line: 1510, column: 21, scope: !513)
!529 = distinct !{!529, !518, !530, !71}
!530 = !DILocation(line: 1523, column: 3, scope: !513)
!531 = !DILocation(line: 1515, column: 41, scope: !513)
!532 = !DILocation(line: 1515, column: 55, scope: !513)
!533 = !DILocation(line: 1515, column: 19, scope: !513)
!534 = !DILocation(line: 1516, column: 55, scope: !513)
!535 = !DILocation(line: 1516, column: 19, scope: !513)
!536 = !DILocation(line: 1515, column: 60, scope: !513)
!537 = !DILocation(line: 1515, column: 16, scope: !513)
!538 = !DILocation(line: 1512, column: 31, scope: !513)
!539 = !DILocation(line: 1512, column: 23, scope: !513)
!540 = distinct !{!540, !519, !541, !71}
!541 = !DILocation(line: 1517, column: 5, scope: !513)
!542 = distinct !DISubprogram(name: "Executefire6expand1x1", scope: !7, file: !7, line: 1529, type: !42, scopeLine: 1531, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!543 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !544)
!544 = distinct !DILocation(line: 1533, column: 11, scope: !542)
!545 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !546)
!546 = distinct !DILocation(line: 1534, column: 11, scope: !542)
!547 = !DILocation(line: 1535, column: 3, scope: !542)
!548 = !DILocation(line: 1537, column: 5, scope: !542)
!549 = !DILocation(line: 1550, column: 3, scope: !542)
!550 = !DILocation(line: 1553, column: 1, scope: !542)
!551 = !DILocation(line: 1546, column: 18, scope: !542)
!552 = !DILocation(line: 1548, column: 27, scope: !542)
!553 = !DILocation(line: 1548, column: 41, scope: !542)
!554 = !DILocation(line: 1548, column: 5, scope: !542)
!555 = !DILocation(line: 1548, column: 46, scope: !542)
!556 = !DILocation(line: 1535, column: 29, scope: !542)
!557 = !DILocation(line: 1535, column: 21, scope: !542)
!558 = distinct !{!558, !547, !559, !71}
!559 = !DILocation(line: 1549, column: 3, scope: !542)
!560 = !DILocation(line: 1539, column: 48, scope: !542)
!561 = !DILocation(line: 1539, column: 62, scope: !542)
!562 = !DILocation(line: 1539, column: 16, scope: !542)
!563 = !DILocation(line: 1540, column: 50, scope: !542)
!564 = !DILocation(line: 1540, column: 16, scope: !542)
!565 = !DILocation(line: 1539, column: 67, scope: !542)
!566 = !DILocation(line: 1543, column: 16, scope: !542)
!567 = !DILocation(line: 1537, column: 30, scope: !542)
!568 = !DILocation(line: 1537, column: 23, scope: !542)
!569 = distinct !{!569, !548, !570, !71}
!570 = !DILocation(line: 1544, column: 5, scope: !542)
!571 = distinct !DISubprogram(name: "Executefire6expand3x3", scope: !7, file: !7, line: 1555, type: !42, scopeLine: 1557, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!572 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !573)
!573 = distinct !DILocation(line: 1559, column: 11, scope: !571)
!574 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !575)
!575 = distinct !DILocation(line: 1560, column: 11, scope: !571)
!576 = !DILocation(line: 1561, column: 3, scope: !571)
!577 = !DILocation(line: 1563, column: 5, scope: !571)
!578 = !DILocation(line: 1587, column: 3, scope: !571)
!579 = !DILocation(line: 1590, column: 1, scope: !571)
!580 = !DILocation(line: 1583, column: 18, scope: !571)
!581 = !DILocation(line: 1585, column: 27, scope: !571)
!582 = !DILocation(line: 1585, column: 41, scope: !571)
!583 = !DILocation(line: 1585, column: 5, scope: !571)
!584 = !DILocation(line: 1585, column: 46, scope: !571)
!585 = !DILocation(line: 1561, column: 29, scope: !571)
!586 = !DILocation(line: 1561, column: 21, scope: !571)
!587 = distinct !{!587, !576, !588, !71}
!588 = !DILocation(line: 1586, column: 3, scope: !571)
!589 = !DILocation(line: 1570, column: 21, scope: !571)
!590 = !DILocation(line: 1575, column: 69, scope: !571)
!591 = !DILocation(line: 1575, column: 23, scope: !571)
!592 = !DILocation(line: 1576, column: 65, scope: !571)
!593 = !DILocation(line: 1576, column: 23, scope: !571)
!594 = !DILocation(line: 1575, column: 74, scope: !571)
!595 = !DILocation(line: 0, scope: !571)
!596 = !DILocation(line: 1580, column: 16, scope: !571)
!597 = !DILocation(line: 1563, column: 30, scope: !571)
!598 = !DILocation(line: 1563, column: 23, scope: !571)
!599 = distinct !{!599, !577, !600, !71}
!600 = !DILocation(line: 1581, column: 5, scope: !571)
!601 = distinct !DISubprogram(name: "Executefire7squeeze1x1", scope: !7, file: !7, line: 1592, type: !42, scopeLine: 1594, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!602 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !603)
!603 = distinct !DILocation(line: 1596, column: 11, scope: !601)
!604 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !605)
!605 = distinct !DILocation(line: 1597, column: 11, scope: !601)
!606 = !DILocation(line: 1598, column: 3, scope: !601)
!607 = !DILocation(line: 1600, column: 5, scope: !601)
!608 = !DILocation(line: 1612, column: 3, scope: !601)
!609 = !DILocation(line: 1615, column: 1, scope: !601)
!610 = !DILocation(line: 1607, column: 18, scope: !601)
!611 = !DILocation(line: 1609, column: 37, scope: !601)
!612 = !DILocation(line: 1609, column: 51, scope: !601)
!613 = !DILocation(line: 1609, column: 5, scope: !601)
!614 = !DILocation(line: 1609, column: 56, scope: !601)
!615 = !DILocation(line: 1598, column: 28, scope: !601)
!616 = !DILocation(line: 1598, column: 21, scope: !601)
!617 = distinct !{!617, !606, !618, !71}
!618 = !DILocation(line: 1611, column: 3, scope: !601)
!619 = !DILocation(line: 1603, column: 41, scope: !601)
!620 = !DILocation(line: 1603, column: 55, scope: !601)
!621 = !DILocation(line: 1603, column: 19, scope: !601)
!622 = !DILocation(line: 1604, column: 55, scope: !601)
!623 = !DILocation(line: 1604, column: 19, scope: !601)
!624 = !DILocation(line: 1603, column: 60, scope: !601)
!625 = !DILocation(line: 1603, column: 16, scope: !601)
!626 = !DILocation(line: 1600, column: 31, scope: !601)
!627 = !DILocation(line: 1600, column: 23, scope: !601)
!628 = distinct !{!628, !607, !629, !71}
!629 = !DILocation(line: 1605, column: 5, scope: !601)
!630 = distinct !DISubprogram(name: "Executefire7expand1x1", scope: !7, file: !7, line: 1617, type: !42, scopeLine: 1619, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!631 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !632)
!632 = distinct !DILocation(line: 1621, column: 11, scope: !630)
!633 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !634)
!634 = distinct !DILocation(line: 1622, column: 11, scope: !630)
!635 = !DILocation(line: 1623, column: 3, scope: !630)
!636 = !DILocation(line: 1625, column: 5, scope: !630)
!637 = !DILocation(line: 1638, column: 3, scope: !630)
!638 = !DILocation(line: 1641, column: 1, scope: !630)
!639 = !DILocation(line: 1634, column: 18, scope: !630)
!640 = !DILocation(line: 1636, column: 27, scope: !630)
!641 = !DILocation(line: 1636, column: 41, scope: !630)
!642 = !DILocation(line: 1636, column: 5, scope: !630)
!643 = !DILocation(line: 1636, column: 46, scope: !630)
!644 = !DILocation(line: 1623, column: 29, scope: !630)
!645 = !DILocation(line: 1623, column: 21, scope: !630)
!646 = distinct !{!646, !635, !647, !71}
!647 = !DILocation(line: 1637, column: 3, scope: !630)
!648 = !DILocation(line: 1627, column: 48, scope: !630)
!649 = !DILocation(line: 1627, column: 62, scope: !630)
!650 = !DILocation(line: 1627, column: 16, scope: !630)
!651 = !DILocation(line: 1628, column: 50, scope: !630)
!652 = !DILocation(line: 1628, column: 16, scope: !630)
!653 = !DILocation(line: 1627, column: 67, scope: !630)
!654 = !DILocation(line: 1631, column: 16, scope: !630)
!655 = !DILocation(line: 1625, column: 30, scope: !630)
!656 = !DILocation(line: 1625, column: 23, scope: !630)
!657 = distinct !{!657, !636, !658, !71}
!658 = !DILocation(line: 1632, column: 5, scope: !630)
!659 = distinct !DISubprogram(name: "Executefire7expand3x3", scope: !7, file: !7, line: 1643, type: !42, scopeLine: 1645, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!660 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !661)
!661 = distinct !DILocation(line: 1647, column: 11, scope: !659)
!662 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !663)
!663 = distinct !DILocation(line: 1648, column: 11, scope: !659)
!664 = !DILocation(line: 1649, column: 3, scope: !659)
!665 = !DILocation(line: 1651, column: 5, scope: !659)
!666 = !DILocation(line: 1675, column: 3, scope: !659)
!667 = !DILocation(line: 1678, column: 1, scope: !659)
!668 = !DILocation(line: 1671, column: 18, scope: !659)
!669 = !DILocation(line: 1673, column: 27, scope: !659)
!670 = !DILocation(line: 1673, column: 41, scope: !659)
!671 = !DILocation(line: 1673, column: 5, scope: !659)
!672 = !DILocation(line: 1673, column: 46, scope: !659)
!673 = !DILocation(line: 1649, column: 29, scope: !659)
!674 = !DILocation(line: 1649, column: 21, scope: !659)
!675 = distinct !{!675, !664, !676, !71}
!676 = !DILocation(line: 1674, column: 3, scope: !659)
!677 = !DILocation(line: 1658, column: 21, scope: !659)
!678 = !DILocation(line: 1663, column: 69, scope: !659)
!679 = !DILocation(line: 1663, column: 23, scope: !659)
!680 = !DILocation(line: 1664, column: 65, scope: !659)
!681 = !DILocation(line: 1664, column: 23, scope: !659)
!682 = !DILocation(line: 1663, column: 74, scope: !659)
!683 = !DILocation(line: 0, scope: !659)
!684 = !DILocation(line: 1668, column: 16, scope: !659)
!685 = !DILocation(line: 1651, column: 30, scope: !659)
!686 = !DILocation(line: 1651, column: 23, scope: !659)
!687 = distinct !{!687, !665, !688, !71}
!688 = !DILocation(line: 1669, column: 5, scope: !659)
!689 = distinct !DISubprogram(name: "Executefire8squeeze1x1", scope: !7, file: !7, line: 1708, type: !42, scopeLine: 1710, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!690 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !691)
!691 = distinct !DILocation(line: 1712, column: 11, scope: !689)
!692 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !693)
!693 = distinct !DILocation(line: 1713, column: 11, scope: !689)
!694 = !DILocation(line: 1717, column: 8, scope: !689)
!695 = !DILocation(line: 1717, column: 3, scope: !689)
!696 = !DILocation(line: 1719, column: 5, scope: !689)
!697 = !DILocation(line: 1736, column: 3, scope: !689)
!698 = !DILocation(line: 1739, column: 1, scope: !689)
!699 = !DILocation(line: 1730, column: 18, scope: !689)
!700 = !DILocation(line: 1733, column: 20, scope: !689)
!701 = !DILocation(line: 1733, column: 18, scope: !689)
!702 = !DILocation(line: 1732, column: 37, scope: !689)
!703 = !DILocation(line: 1732, column: 51, scope: !689)
!704 = !DILocation(line: 1732, column: 5, scope: !689)
!705 = !DILocation(line: 1732, column: 56, scope: !689)
!706 = !DILocation(line: 1717, column: 28, scope: !689)
!707 = !DILocation(line: 1717, column: 21, scope: !689)
!708 = distinct !{!708, !695, !709, !71}
!709 = !DILocation(line: 1735, column: 3, scope: !689)
!710 = !DILocation(line: 1722, column: 41, scope: !689)
!711 = !DILocation(line: 1722, column: 55, scope: !689)
!712 = !DILocation(line: 1722, column: 19, scope: !689)
!713 = !DILocation(line: 1723, column: 55, scope: !689)
!714 = !DILocation(line: 1723, column: 19, scope: !689)
!715 = !DILocation(line: 1722, column: 60, scope: !689)
!716 = !DILocation(line: 1722, column: 16, scope: !689)
!717 = !DILocation(line: 1719, column: 31, scope: !689)
!718 = !DILocation(line: 1719, column: 23, scope: !689)
!719 = distinct !{!719, !696, !720, !71}
!720 = !DILocation(line: 1728, column: 5, scope: !689)
!721 = distinct !DISubprogram(name: "Executefire8expand1x1", scope: !7, file: !7, line: 1741, type: !42, scopeLine: 1743, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!722 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !723)
!723 = distinct !DILocation(line: 1745, column: 11, scope: !721)
!724 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !725)
!725 = distinct !DILocation(line: 1746, column: 11, scope: !721)
!726 = !DILocation(line: 1747, column: 3, scope: !721)
!727 = !DILocation(line: 1749, column: 5, scope: !721)
!728 = !DILocation(line: 1762, column: 3, scope: !721)
!729 = !DILocation(line: 1765, column: 1, scope: !721)
!730 = !DILocation(line: 1758, column: 18, scope: !721)
!731 = !DILocation(line: 1760, column: 27, scope: !721)
!732 = !DILocation(line: 1760, column: 41, scope: !721)
!733 = !DILocation(line: 1760, column: 5, scope: !721)
!734 = !DILocation(line: 1760, column: 46, scope: !721)
!735 = !DILocation(line: 1747, column: 29, scope: !721)
!736 = !DILocation(line: 1747, column: 21, scope: !721)
!737 = distinct !{!737, !726, !738, !71}
!738 = !DILocation(line: 1761, column: 3, scope: !721)
!739 = !DILocation(line: 1751, column: 48, scope: !721)
!740 = !DILocation(line: 1751, column: 62, scope: !721)
!741 = !DILocation(line: 1751, column: 16, scope: !721)
!742 = !DILocation(line: 1752, column: 50, scope: !721)
!743 = !DILocation(line: 1752, column: 16, scope: !721)
!744 = !DILocation(line: 1751, column: 67, scope: !721)
!745 = !DILocation(line: 1755, column: 16, scope: !721)
!746 = !DILocation(line: 1749, column: 30, scope: !721)
!747 = !DILocation(line: 1749, column: 23, scope: !721)
!748 = distinct !{!748, !727, !749, !71}
!749 = !DILocation(line: 1756, column: 5, scope: !721)
!750 = distinct !DISubprogram(name: "Executefire8expand3x3", scope: !7, file: !7, line: 1767, type: !42, scopeLine: 1769, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!751 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !752)
!752 = distinct !DILocation(line: 1771, column: 11, scope: !750)
!753 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !754)
!754 = distinct !DILocation(line: 1772, column: 11, scope: !750)
!755 = !DILocation(line: 1773, column: 3, scope: !750)
!756 = !DILocation(line: 1775, column: 5, scope: !750)
!757 = !DILocation(line: 1799, column: 3, scope: !750)
!758 = !DILocation(line: 1802, column: 1, scope: !750)
!759 = !DILocation(line: 1795, column: 18, scope: !750)
!760 = !DILocation(line: 1797, column: 27, scope: !750)
!761 = !DILocation(line: 1797, column: 41, scope: !750)
!762 = !DILocation(line: 1797, column: 5, scope: !750)
!763 = !DILocation(line: 1797, column: 46, scope: !750)
!764 = !DILocation(line: 1773, column: 29, scope: !750)
!765 = !DILocation(line: 1773, column: 21, scope: !750)
!766 = distinct !{!766, !755, !767, !71}
!767 = !DILocation(line: 1798, column: 3, scope: !750)
!768 = !DILocation(line: 1782, column: 21, scope: !750)
!769 = !DILocation(line: 1787, column: 69, scope: !750)
!770 = !DILocation(line: 1787, column: 23, scope: !750)
!771 = !DILocation(line: 1788, column: 65, scope: !750)
!772 = !DILocation(line: 1788, column: 23, scope: !750)
!773 = !DILocation(line: 1787, column: 74, scope: !750)
!774 = !DILocation(line: 0, scope: !750)
!775 = !DILocation(line: 1792, column: 16, scope: !750)
!776 = !DILocation(line: 1775, column: 30, scope: !750)
!777 = !DILocation(line: 1775, column: 23, scope: !750)
!778 = distinct !{!778, !756, !779, !71}
!779 = !DILocation(line: 1793, column: 5, scope: !750)
!780 = distinct !DISubprogram(name: "pooling8", scope: !7, file: !7, line: 1804, type: !42, scopeLine: 1806, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!781 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !782)
!782 = distinct !DILocation(line: 1807, column: 13, scope: !780)
!783 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !784)
!784 = distinct !DILocation(line: 1808, column: 13, scope: !780)
!785 = !DILocation(line: 1811, column: 5, scope: !780)
!786 = !DILocation(line: 1831, column: 3, scope: !780)
!787 = !DILocation(line: 1834, column: 1, scope: !780)
!788 = !DILocation(line: 1812, column: 19, scope: !780)
!789 = !DILocation(line: 1814, column: 11, scope: !780)
!790 = !DILocation(line: 1817, column: 13, scope: !780)
!791 = !DILocation(line: 1820, column: 72, scope: !780)
!792 = !DILocation(line: 1820, column: 27, scope: !780)
!793 = !DILocation(line: 1820, column: 23, scope: !780)
!794 = !DILocation(line: 1817, column: 50, scope: !780)
!795 = distinct !{!795, !790, !796, !71}
!796 = !DILocation(line: 1822, column: 13, scope: !780)
!797 = !DILocation(line: 0, scope: !780)
!798 = !DILocation(line: 1814, column: 48, scope: !780)
!799 = distinct !{!799, !789, !800, !71}
!800 = !DILocation(line: 1823, column: 11, scope: !780)
!801 = !DILocation(line: 1809, column: 10, scope: !780)
!802 = !DILocation(line: 1824, column: 39, scope: !780)
!803 = !DILocation(line: 1824, column: 67, scope: !780)
!804 = !DILocation(line: 1824, column: 11, scope: !780)
!805 = !DILocation(line: 1825, column: 42, scope: !780)
!806 = !DILocation(line: 1827, column: 9, scope: !780)
!807 = !DILocation(line: 1811, column: 46, scope: !780)
!808 = !DILocation(line: 1811, column: 33, scope: !780)
!809 = distinct !{!809, !785, !810, !71}
!810 = !DILocation(line: 1829, column: 5, scope: !780)
!811 = distinct !DISubprogram(name: "Executefire9squeeze1x1", scope: !7, file: !7, line: 1836, type: !42, scopeLine: 1838, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!812 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !813)
!813 = distinct !DILocation(line: 1840, column: 11, scope: !811)
!814 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !815)
!815 = distinct !DILocation(line: 1841, column: 11, scope: !811)
!816 = !DILocation(line: 1845, column: 3, scope: !811)
!817 = !DILocation(line: 1847, column: 5, scope: !811)
!818 = !DILocation(line: 1864, column: 3, scope: !811)
!819 = !DILocation(line: 1867, column: 1, scope: !811)
!820 = !DILocation(line: 1858, column: 18, scope: !811)
!821 = !DILocation(line: 1860, column: 37, scope: !811)
!822 = !DILocation(line: 1860, column: 51, scope: !811)
!823 = !DILocation(line: 1860, column: 5, scope: !811)
!824 = !DILocation(line: 1860, column: 56, scope: !811)
!825 = !DILocation(line: 1845, column: 28, scope: !811)
!826 = !DILocation(line: 1845, column: 21, scope: !811)
!827 = distinct !{!827, !816, !828, !71}
!828 = !DILocation(line: 1863, column: 3, scope: !811)
!829 = !DILocation(line: 1850, column: 41, scope: !811)
!830 = !DILocation(line: 1850, column: 55, scope: !811)
!831 = !DILocation(line: 1850, column: 19, scope: !811)
!832 = !DILocation(line: 1851, column: 55, scope: !811)
!833 = !DILocation(line: 1851, column: 19, scope: !811)
!834 = !DILocation(line: 1850, column: 60, scope: !811)
!835 = !DILocation(line: 1850, column: 16, scope: !811)
!836 = !DILocation(line: 1847, column: 31, scope: !811)
!837 = !DILocation(line: 1847, column: 23, scope: !811)
!838 = distinct !{!838, !817, !839, !71}
!839 = !DILocation(line: 1856, column: 5, scope: !811)
!840 = distinct !DISubprogram(name: "Executefire9expand1x1", scope: !7, file: !7, line: 1869, type: !42, scopeLine: 1871, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!841 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !842)
!842 = distinct !DILocation(line: 1873, column: 11, scope: !840)
!843 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !844)
!844 = distinct !DILocation(line: 1874, column: 11, scope: !840)
!845 = !DILocation(line: 1875, column: 3, scope: !840)
!846 = !DILocation(line: 1877, column: 5, scope: !840)
!847 = !DILocation(line: 1890, column: 3, scope: !840)
!848 = !DILocation(line: 1893, column: 1, scope: !840)
!849 = !DILocation(line: 1886, column: 18, scope: !840)
!850 = !DILocation(line: 1888, column: 27, scope: !840)
!851 = !DILocation(line: 1888, column: 41, scope: !840)
!852 = !DILocation(line: 1888, column: 5, scope: !840)
!853 = !DILocation(line: 1888, column: 46, scope: !840)
!854 = !DILocation(line: 1875, column: 29, scope: !840)
!855 = !DILocation(line: 1875, column: 21, scope: !840)
!856 = distinct !{!856, !845, !857, !71}
!857 = !DILocation(line: 1889, column: 3, scope: !840)
!858 = !DILocation(line: 1879, column: 48, scope: !840)
!859 = !DILocation(line: 1879, column: 62, scope: !840)
!860 = !DILocation(line: 1879, column: 16, scope: !840)
!861 = !DILocation(line: 1880, column: 50, scope: !840)
!862 = !DILocation(line: 1880, column: 16, scope: !840)
!863 = !DILocation(line: 1879, column: 67, scope: !840)
!864 = !DILocation(line: 1883, column: 16, scope: !840)
!865 = !DILocation(line: 1877, column: 30, scope: !840)
!866 = !DILocation(line: 1877, column: 23, scope: !840)
!867 = distinct !{!867, !846, !868, !71}
!868 = !DILocation(line: 1884, column: 5, scope: !840)
!869 = distinct !DISubprogram(name: "Executefire9expand3x3", scope: !7, file: !7, line: 1895, type: !42, scopeLine: 1897, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!870 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !871)
!871 = distinct !DILocation(line: 1899, column: 11, scope: !869)
!872 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !873)
!873 = distinct !DILocation(line: 1900, column: 11, scope: !869)
!874 = !DILocation(line: 1901, column: 3, scope: !869)
!875 = !DILocation(line: 1903, column: 5, scope: !869)
!876 = !DILocation(line: 1927, column: 3, scope: !869)
!877 = !DILocation(line: 1930, column: 1, scope: !869)
!878 = !DILocation(line: 1923, column: 18, scope: !869)
!879 = !DILocation(line: 1925, column: 27, scope: !869)
!880 = !DILocation(line: 1925, column: 41, scope: !869)
!881 = !DILocation(line: 1925, column: 5, scope: !869)
!882 = !DILocation(line: 1925, column: 46, scope: !869)
!883 = !DILocation(line: 1901, column: 29, scope: !869)
!884 = !DILocation(line: 1901, column: 21, scope: !869)
!885 = distinct !{!885, !874, !886, !71}
!886 = !DILocation(line: 1926, column: 3, scope: !869)
!887 = !DILocation(line: 1910, column: 21, scope: !869)
!888 = !DILocation(line: 1915, column: 69, scope: !869)
!889 = !DILocation(line: 1915, column: 23, scope: !869)
!890 = !DILocation(line: 1916, column: 65, scope: !869)
!891 = !DILocation(line: 1916, column: 23, scope: !869)
!892 = !DILocation(line: 1915, column: 74, scope: !869)
!893 = !DILocation(line: 0, scope: !869)
!894 = !DILocation(line: 1920, column: 16, scope: !869)
!895 = !DILocation(line: 1903, column: 30, scope: !869)
!896 = !DILocation(line: 1903, column: 23, scope: !869)
!897 = distinct !{!897, !875, !898, !71}
!898 = !DILocation(line: 1921, column: 5, scope: !869)
!899 = distinct !DISubprogram(name: "ExecuteTenthLayer", scope: !7, file: !7, line: 1932, type: !42, scopeLine: 1934, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!900 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !901)
!901 = distinct !DILocation(line: 1936, column: 11, scope: !899)
!902 = !DILocation(line: 66, column: 3, scope: !51, inlinedAt: !903)
!903 = distinct !DILocation(line: 1937, column: 11, scope: !899)
!904 = !DILocation(line: 1941, column: 9, scope: !899)
!905 = !DILocation(line: 1941, column: 14, scope: !899)
!906 = !DILocation(line: 1942, column: 5, scope: !899)
!907 = !DILocation(line: 1944, column: 7, scope: !899)
!908 = !DILocation(line: 1955, column: 20, scope: !899)
!909 = !DILocation(line: 1957, column: 31, scope: !899)
!910 = !DILocation(line: 1957, column: 45, scope: !899)
!911 = !DILocation(line: 1957, column: 7, scope: !899)
!912 = !DILocation(line: 1957, column: 50, scope: !899)
!913 = !DILocation(line: 1942, column: 32, scope: !899)
!914 = !DILocation(line: 1942, column: 23, scope: !899)
!915 = distinct !{!915, !906, !916, !71}
!916 = !DILocation(line: 1960, column: 5, scope: !899)
!917 = !DILocation(line: 1947, column: 43, scope: !899)
!918 = !DILocation(line: 1947, column: 63, scope: !899)
!919 = !DILocation(line: 1947, column: 21, scope: !899)
!920 = !DILocation(line: 1948, column: 49, scope: !899)
!921 = !DILocation(line: 1948, column: 21, scope: !899)
!922 = !DILocation(line: 1947, column: 72, scope: !899)
!923 = !DILocation(line: 1947, column: 18, scope: !899)
!924 = !DILocation(line: 1944, column: 33, scope: !899)
!925 = !DILocation(line: 1944, column: 25, scope: !899)
!926 = distinct !{!926, !907, !927, !71}
!927 = !DILocation(line: 1953, column: 7, scope: !899)
!928 = !DILocation(line: 1962, column: 3, scope: !899)
!929 = !DILocation(line: 1965, column: 1, scope: !899)
!930 = distinct !DISubprogram(name: "global_pooling", scope: !7, file: !7, line: 1967, type: !42, scopeLine: 1967, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!931 = !DILocation(line: 53, column: 3, scope: !45, inlinedAt: !932)
!932 = distinct !DILocation(line: 1968, column: 13, scope: !930)
!933 = !DILocation(line: 1970, column: 3, scope: !930)
!934 = !DILocation(line: 1972, column: 14, scope: !930)
!935 = !DILocation(line: 1972, column: 11, scope: !930)
!936 = !DILocation(line: 1970, column: 28, scope: !930)
!937 = !DILocation(line: 1970, column: 21, scope: !930)
!938 = distinct !{!938, !933, !939, !71}
!939 = !DILocation(line: 1974, column: 3, scope: !930)
!940 = !DILocation(line: 1975, column: 25, scope: !930)
!941 = !DILocation(line: 1975, column: 3, scope: !930)
!942 = !DILocation(line: 1975, column: 19, scope: !930)
!943 = !DILocation(line: 1976, column: 3, scope: !930)
!944 = !DILocation(line: 1979, column: 1, scope: !930)
