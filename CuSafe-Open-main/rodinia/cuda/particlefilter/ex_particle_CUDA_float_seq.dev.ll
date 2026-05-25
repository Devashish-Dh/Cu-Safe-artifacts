; ModuleID = 'ex_particle_CUDA_float_seq.cu'
source_filename = "ex_particle_CUDA_float_seq.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 = internal unnamed_addr addrspace(3) global double undef, align 8
@_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights = internal unnamed_addr addrspace(3) global double undef, align 8
@_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer = internal unnamed_addr addrspace(3) global [512 x double] undef, align 8
@__cudart_i2opi_d = internal unnamed_addr addrspace(1) constant [18 x i64] [i64 7780917995555872008, i64 4397547296490951402, i64 8441921394348257659, i64 5712322887342352941, i64 7869616827067468215, i64 -1211730484530615009, i64 2303758334597371919, i64 -7168499653074671557, i64 4148332274289687028, i64 -1613291254968254911, i64 -1692731182770600828, i64 -135693905287338178, i64 452944820249399836, i64 -5249950069107600672, i64 -121206125134887583, i64 -2638381946312093631, i64 -277156292786332224, i64 -6703182060581546711], align 8
@__cudart_sin_cos_coeffs = internal unnamed_addr addrspace(1) constant [16 x double] [double 0x3DE5DB65F9785EBA, double 0xBE5AE5F12CB0D246, double 0x3EC71DE369ACE392, double 0xBF2A01A019DB62A1, double 0x3F81111111110818, double 0xBFC5555555555554, double 0.000000e+00, double 0.000000e+00, double 0xBDA8FF8320FD8164, double 0x3E21EEA7C1EF8528, double 0xBE927E4F8E06E6D9, double 0x3EFA01A019DDBCE9, double 0xBF56C16C16C15D47, double 0x3FA5555555555551, double -5.000000e-01, double 1.000000e+00], align 8

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: read)
define dso_local noundef double @_Z17calcLikelihoodSumPhPiii(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2, i32 noundef %3) local_unnamed_addr #0 !dbg !15 {
  %5 = icmp sgt i32 %2, 0, !dbg !18
  br i1 %5, label %6, label %30, !dbg !19

6:                                                ; preds = %4
  %7 = mul nsw i32 %3, %2
  br label %8, !dbg !19

8:                                                ; preds = %6, %8
  %9 = phi i32 [ 0, %6 ], [ %28, %8 ]
  %10 = phi double [ 0.000000e+00, %6 ], [ %27, %8 ]
  %11 = add nsw i32 %9, %7, !dbg !20
  %12 = sext i32 %11 to i64, !dbg !21
  %13 = getelementptr inbounds i32, ptr %1, i64 %12, !dbg !21
  %14 = load i32, ptr %13, align 4, !dbg !21, !tbaa !22
  %15 = sext i32 %14 to i64, !dbg !26
  %16 = getelementptr inbounds i8, ptr %0, i64 %15, !dbg !26
  %17 = load i8, ptr %16, align 1, !dbg !26, !tbaa !27
  %18 = zext i8 %17 to i32, !dbg !26
  %19 = add nsw i32 %18, -100, !dbg !28
  %20 = sitofp i32 %19 to double, !dbg !29
  %21 = fmul double %20, %20, !dbg !30
  %22 = add nsw i32 %18, -228, !dbg !37
  %23 = sitofp i32 %22 to double, !dbg !38
  %24 = fmul double %23, %23, !dbg !39
  %25 = fsub contract double %21, %24, !dbg !42
  %26 = fdiv contract double %25, 5.000000e+01, !dbg !43
  %27 = fadd contract double %10, %26, !dbg !44
  %28 = add nuw nsw i32 %9, 1, !dbg !45
  %29 = icmp eq i32 %28, %2, !dbg !18
  br i1 %29, label %30, label %8, !dbg !19, !llvm.loop !46

30:                                               ; preds = %8, %4
  %31 = phi double [ 0.000000e+00, %4 ], [ %27, %8 ], !dbg !49
  ret double %31, !dbg !50
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local void @_Z7cdfCalcPdS_i(ptr noundef captures(none) initializes((0, 8)) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #1 !dbg !51 {
  %4 = load double, ptr %1, align 8, !dbg !52, !tbaa !53
  store double %4, ptr %0, align 8, !dbg !55, !tbaa !53
  %5 = icmp sgt i32 %2, 1, !dbg !56
  br i1 %5, label %6, label %60, !dbg !57

6:                                                ; preds = %3
  %7 = load double, ptr %0, align 8
  %8 = add nsw i32 %2, -1, !dbg !57
  %9 = add nsw i32 %2, -2, !dbg !57
  %10 = and i32 %8, 3, !dbg !57
  %11 = icmp ult i32 %9, 3, !dbg !57
  br i1 %11, label %44, label %12, !dbg !57

12:                                               ; preds = %6
  %13 = and i32 %8, -4, !dbg !57
  br label %14, !dbg !57

14:                                               ; preds = %14, %12
  %15 = phi double [ %7, %12 ], [ %40, %14 ], !dbg !58
  %16 = phi i32 [ 1, %12 ], [ %41, %14 ]
  %17 = phi i32 [ 0, %12 ], [ %42, %14 ]
  %18 = zext nneg i32 %16 to i64, !dbg !59
  %19 = getelementptr inbounds nuw double, ptr %1, i64 %18, !dbg !59
  %20 = load double, ptr %19, align 8, !dbg !59, !tbaa !53
  %21 = getelementptr double, ptr %0, i64 %18, !dbg !58
  %22 = fadd contract double %20, %15, !dbg !60
  store double %22, ptr %21, align 8, !dbg !61, !tbaa !53
  %23 = add nuw nsw i32 %16, 1, !dbg !62
  %24 = zext nneg i32 %23 to i64, !dbg !59
  %25 = getelementptr inbounds nuw double, ptr %1, i64 %24, !dbg !59
  %26 = load double, ptr %25, align 8, !dbg !59, !tbaa !53
  %27 = getelementptr double, ptr %0, i64 %24, !dbg !58
  %28 = fadd contract double %26, %22, !dbg !60
  store double %28, ptr %27, align 8, !dbg !61, !tbaa !53
  %29 = add nuw nsw i32 %16, 2, !dbg !62
  %30 = zext nneg i32 %29 to i64, !dbg !59
  %31 = getelementptr inbounds nuw double, ptr %1, i64 %30, !dbg !59
  %32 = load double, ptr %31, align 8, !dbg !59, !tbaa !53
  %33 = getelementptr double, ptr %0, i64 %30, !dbg !58
  %34 = fadd contract double %32, %28, !dbg !60
  store double %34, ptr %33, align 8, !dbg !61, !tbaa !53
  %35 = add nuw nsw i32 %16, 3, !dbg !62
  %36 = zext nneg i32 %35 to i64, !dbg !59
  %37 = getelementptr inbounds nuw double, ptr %1, i64 %36, !dbg !59
  %38 = load double, ptr %37, align 8, !dbg !59, !tbaa !53
  %39 = getelementptr double, ptr %0, i64 %36, !dbg !58
  %40 = fadd contract double %38, %34, !dbg !60
  store double %40, ptr %39, align 8, !dbg !61, !tbaa !53
  %41 = add nuw nsw i32 %16, 4, !dbg !62
  %42 = add nuw i32 %17, 4, !dbg !57
  %43 = icmp eq i32 %42, %13, !dbg !57
  br i1 %43, label %44, label %14, !dbg !57, !llvm.loop !63

44:                                               ; preds = %14, %6
  %45 = phi double [ %7, %6 ], [ %40, %14 ]
  %46 = phi i32 [ 1, %6 ], [ %41, %14 ]
  %47 = icmp eq i32 %10, 0, !dbg !57
  br i1 %47, label %60, label %48, !dbg !57

48:                                               ; preds = %44, %48
  %49 = phi double [ %56, %48 ], [ %45, %44 ], !dbg !58
  %50 = phi i32 [ %57, %48 ], [ %46, %44 ]
  %51 = phi i32 [ %58, %48 ], [ 0, %44 ]
  %52 = zext nneg i32 %50 to i64, !dbg !59
  %53 = getelementptr inbounds nuw double, ptr %1, i64 %52, !dbg !59
  %54 = load double, ptr %53, align 8, !dbg !59, !tbaa !53
  %55 = getelementptr double, ptr %0, i64 %52, !dbg !58
  %56 = fadd contract double %54, %49, !dbg !60
  store double %56, ptr %55, align 8, !dbg !61, !tbaa !53
  %57 = add nuw nsw i32 %50, 1, !dbg !62
  %58 = add i32 %51, 1, !dbg !57
  %59 = icmp eq i32 %58, %10, !dbg !57
  br i1 %59, label %60, label %48, !dbg !57, !llvm.loop !65

60:                                               ; preds = %44, %48, %3
  ret void, !dbg !67
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite)
define dso_local noundef double @_Z7d_randuPii(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #2 !dbg !68 {
  %3 = sext i32 %1 to i64, !dbg !69
  %4 = getelementptr inbounds i32, ptr %0, i64 %3, !dbg !69
  %5 = load i32, ptr %4, align 4, !dbg !69, !tbaa !22
  %6 = mul nsw i32 %5, 1103515245, !dbg !70
  %7 = add nsw i32 %6, 12345, !dbg !71
  %8 = srem i32 %7, 2147483647, !dbg !72
  store i32 %8, ptr %4, align 4, !dbg !73, !tbaa !22
  %9 = sitofp i32 %8 to double, !dbg !74
  %10 = fdiv contract double %9, 0x41DFFFFFFFC00000, !dbg !75
  %11 = tail call noundef double @llvm.nvvm.fabs.f64(double %10), !dbg !76
  ret double %11, !dbg !79
}

; Function Attrs: nounwind memory(argmem: readwrite)
define dso_local noundef double @_Z7d_randnPii(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #3 !dbg !80 {
  %3 = alloca i32, align 4
  %4 = sext i32 %1 to i64, !dbg !81
  %5 = getelementptr inbounds i32, ptr %0, i64 %4, !dbg !81
  %6 = load i32, ptr %5, align 4, !dbg !81, !tbaa !22
  %7 = mul nsw i32 %6, 1103515245, !dbg !83
  %8 = add nsw i32 %7, 12345, !dbg !84
  %9 = srem i32 %8, 2147483647, !dbg !85
  %10 = sitofp i32 %9 to double, !dbg !86
  %11 = fdiv contract double %10, 0x41DFFFFFFFC00000, !dbg !87
  %12 = tail call noundef double @llvm.nvvm.fabs.f64(double %11), !dbg !88
  %13 = mul nsw i32 %9, 1103515245, !dbg !90
  %14 = add nsw i32 %13, 12345, !dbg !92
  %15 = srem i32 %14, 2147483647, !dbg !93
  store i32 %15, ptr %5, align 4, !dbg !94, !tbaa !22
  %16 = sitofp i32 %15 to double, !dbg !95
  %17 = fdiv contract double %16, 0x41DFFFFFFFC00000, !dbg !96
  %18 = tail call noundef double @llvm.nvvm.fabs.f64(double %17), !dbg !97
  %19 = fmul contract double %18, 0x401921FB54442D18, !dbg !99
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %3), !dbg !100
  %20 = tail call i32 @llvm.nvvm.d2i.lo(double %19) #16, !dbg !100
  %21 = tail call i32 @llvm.nvvm.d2i.hi(double %19) #16, !dbg !100
  %22 = and i32 %21, 2147483647, !dbg !100
  %23 = icmp eq i32 %22, 2146435072, !dbg !100
  %24 = icmp eq i32 %20, 0, !dbg !100
  %25 = select i1 %23, i1 %24, i1 false, !dbg !100
  br i1 %25, label %26, label %28, !dbg !100

26:                                               ; preds = %2
  %27 = tail call double @llvm.nvvm.mul.rn.d(double %19, double 0.000000e+00) #16, !dbg !100
  br label %45, !dbg !100

28:                                               ; preds = %2
  %29 = fmul double %19, 0x3FE45F306DC9C883, !dbg !100
  %30 = tail call i32 @llvm.nvvm.d2i.rn(double %29) #16, !dbg !100
  store i32 %30, ptr %3, align 4, !dbg !100
  %31 = sitofp i32 %30 to double, !dbg !100
  %32 = fneg double %31, !dbg !100
  %33 = tail call double @llvm.fma.f64(double %32, double 0x3FF921FB54442D18, double %19), !dbg !100
  %34 = tail call double @llvm.fma.f64(double %32, double 0x3C91A62633145C00, double %33), !dbg !100
  %35 = tail call double @llvm.fma.f64(double %32, double 0x397B839A252049C0, double %34), !dbg !100
  %36 = tail call double @llvm.nvvm.fabs.f64(double %19), !dbg !100
  %37 = fcmp ult double %36, 0x41E0000000000000, !dbg !100
  br i1 %37, label %41, label %38, !dbg !100

38:                                               ; preds = %28
  %39 = call fastcc double @__internal_trig_reduction_slowpathd(double %19, ptr %3) #16, !dbg !100
  %40 = load i32, ptr %3, align 4, !dbg !100
  br label %41, !dbg !100

41:                                               ; preds = %38, %28
  %42 = phi i32 [ %40, %38 ], [ %30, %28 ], !dbg !100
  %43 = phi double [ %39, %38 ], [ %35, %28 ], !dbg !100
  %44 = add nsw i32 %42, 1, !dbg !100
  br label %45, !dbg !100

45:                                               ; preds = %26, %41
  %46 = phi i32 [ 1, %26 ], [ %44, %41 ], !dbg !100
  %47 = phi double [ %27, %26 ], [ %43, %41 ], !dbg !100
  %48 = and i32 %46, 1, !dbg !100
  %49 = shl nuw nsw i32 %48, 3, !dbg !100
  %50 = zext nneg i32 %49 to i64, !dbg !100
  %51 = getelementptr inbounds nuw double, ptr addrspace(1) @__cudart_sin_cos_coeffs, i64 %50, !dbg !100
  %52 = getelementptr inbounds nuw i8, ptr addrspace(1) %51, i64 8, !dbg !100
  %53 = load double, ptr addrspace(1) %52, align 8, !dbg !100
  %54 = getelementptr inbounds nuw i8, ptr addrspace(1) %51, i64 16, !dbg !100
  %55 = load double, ptr addrspace(1) %54, align 8, !dbg !100
  %56 = getelementptr inbounds nuw i8, ptr addrspace(1) %51, i64 24, !dbg !100
  %57 = load double, ptr addrspace(1) %56, align 8, !dbg !100
  %58 = getelementptr inbounds nuw i8, ptr addrspace(1) %51, i64 32, !dbg !100
  %59 = load double, ptr addrspace(1) %58, align 8, !dbg !100
  %60 = getelementptr inbounds nuw i8, ptr addrspace(1) %51, i64 40, !dbg !100
  %61 = load double, ptr addrspace(1) %60, align 8, !dbg !100
  %62 = getelementptr inbounds nuw i8, ptr addrspace(1) %51, i64 48, !dbg !100
  %63 = load double, ptr addrspace(1) %62, align 8, !dbg !100
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %3), !dbg !100
  %64 = tail call i32 @llvm.nvvm.d2i.hi(double %12) #16, !dbg !103
  %65 = tail call i32 @llvm.nvvm.d2i.lo(double %12) #16, !dbg !103
  %66 = icmp slt i32 %64, 1048576, !dbg !103
  br i1 %66, label %67, label %71, !dbg !103

67:                                               ; preds = %45
  %68 = fmul double %12, 0x4350000000000000
  %69 = tail call i32 @llvm.nvvm.d2i.lo(double %68) #16
  %70 = tail call i32 @llvm.nvvm.d2i.hi(double %68) #16
  br label %71, !dbg !103

71:                                               ; preds = %67, %45
  %72 = phi double [ %68, %67 ], [ %12, %45 ], !dbg !103
  %73 = phi i32 [ %70, %67 ], [ %64, %45 ], !dbg !103
  %74 = phi i32 [ %69, %67 ], [ %65, %45 ], !dbg !103
  %75 = phi i32 [ -1077, %67 ], [ -1023, %45 ], !dbg !103
  %76 = add i32 %73, -1, !dbg !103
  %77 = icmp ult i32 %76, 2146435071, !dbg !103
  br i1 %77, label %78, label %127, !dbg !103

78:                                               ; preds = %71
  %79 = lshr i32 %73, 20, !dbg !103
  %80 = add nsw i32 %75, %79, !dbg !103
  %81 = and i32 %73, 1048575, !dbg !103
  %82 = or disjoint i32 %81, 1072693248, !dbg !103
  %83 = tail call double @llvm.nvvm.lohi.i2d(i32 %74, i32 %82) #16, !dbg !103
  %84 = icmp samesign ugt i32 %82, 1073127582, !dbg !103
  %85 = tail call i32 @llvm.nvvm.d2i.lo(double %83) #16
  %86 = tail call i32 @llvm.nvvm.d2i.hi(double %83) #16
  %87 = add i32 %86, -1048576
  %88 = tail call double @llvm.nvvm.lohi.i2d(i32 %85, i32 %87) #16
  %89 = select i1 %84, double %88, double %83, !dbg !103
  %90 = zext i1 %84 to i32, !dbg !103
  %91 = add nsw i32 %80, %90, !dbg !103
  %92 = fadd double %89, -1.000000e+00, !dbg !103
  %93 = fadd double %89, 1.000000e+00, !dbg !103
  %94 = tail call double @llvm.nvvm.rcp.approx.ftz.d(double %93) #16, !dbg !103
  %95 = fneg double %93, !dbg !103
  %96 = tail call double @llvm.fma.f64(double %95, double %94, double 1.000000e+00), !dbg !103
  %97 = tail call double @llvm.fma.f64(double %96, double %96, double %96), !dbg !103
  %98 = tail call double @llvm.fma.f64(double %97, double %94, double %94), !dbg !103
  %99 = fmul double %92, %98, !dbg !103
  %100 = fadd double %99, %99, !dbg !103
  %101 = fmul double %100, %100, !dbg !103
  %102 = tail call double @llvm.fma.f64(double %101, double 0x3EB1380B3AE80F1E, double 0x3ED0EE258B7A8B04), !dbg !103
  %103 = tail call double @llvm.fma.f64(double %102, double %101, double 0x3EF3B2669F02676F), !dbg !103
  %104 = tail call double @llvm.fma.f64(double %103, double %101, double 0x3F1745CBA9AB0956), !dbg !103
  %105 = tail call double @llvm.fma.f64(double %104, double %101, double 0x3F3C71C72D1B5154), !dbg !103
  %106 = tail call double @llvm.fma.f64(double %105, double %101, double 0x3F624924923BE72D), !dbg !103
  %107 = tail call double @llvm.fma.f64(double %106, double %101, double 0x3F8999999999A3C4), !dbg !103
  %108 = tail call double @llvm.fma.f64(double %107, double %101, double 0x3FB5555555555554), !dbg !103
  %109 = fsub double %92, %100, !dbg !103
  %110 = fmul double %109, 2.000000e+00, !dbg !103
  %111 = fneg double %100, !dbg !103
  %112 = tail call double @llvm.fma.f64(double %111, double %92, double %110), !dbg !103
  %113 = fmul double %98, %112, !dbg !103
  %114 = fmul double %101, %108, !dbg !103
  %115 = tail call double @llvm.fma.f64(double %114, double %100, double %113), !dbg !103
  %116 = xor i32 %91, -2147483648, !dbg !103
  %117 = tail call double @llvm.nvvm.lohi.i2d(i32 %116, i32 1127219200) #16, !dbg !103
  %118 = tail call double @llvm.nvvm.lohi.i2d(i32 -2147483648, i32 1127219200) #16, !dbg !103
  %119 = fsub double %117, %118, !dbg !103
  %120 = tail call double @llvm.fma.f64(double %119, double 0x3FE62E42FEFA39EF, double %100), !dbg !103
  %121 = fneg double %119, !dbg !103
  %122 = tail call double @llvm.fma.f64(double %121, double 0x3FE62E42FEFA39EF, double %120), !dbg !103
  %123 = fsub double %122, %100, !dbg !103
  %124 = fsub double %115, %123, !dbg !103
  %125 = tail call double @llvm.fma.f64(double %119, double 0x3C7ABC9E3B39803F, double %124), !dbg !103
  %126 = fadd double %120, %125, !dbg !103
  br label %133, !dbg !103

127:                                              ; preds = %71
  %128 = tail call double @llvm.fma.f64(double %72, double 0x7FF0000000000000, double 0x7FF0000000000000), !dbg !103
  %129 = tail call i32 @llvm.nvvm.d2i.hi(double %72) #16, !dbg !103
  %130 = and i32 %129, 2147483647, !dbg !103
  %131 = icmp eq i32 %130, 0, !dbg !103
  %132 = select i1 %131, double 0xFFF0000000000000, double %128, !dbg !103
  br label %133, !dbg !103

133:                                              ; preds = %78, %127
  %134 = phi double [ %126, %78 ], [ %132, %127 ], !dbg !103
  %135 = and i32 %46, 2, !dbg !100
  %136 = icmp eq i32 %135, 0, !dbg !100
  %137 = icmp eq i32 %48, 0, !dbg !100
  %138 = select i1 %137, double 0x3DE5DB65F9785EBA, double 0xBDA8FF8320FD8164, !dbg !100
  %139 = tail call double @llvm.nvvm.mul.rn.d(double %47, double %47) #16, !dbg !100
  %140 = tail call double @llvm.fma.f64(double %138, double %139, double %53), !dbg !100
  %141 = tail call double @llvm.fma.f64(double %140, double %139, double %55), !dbg !100
  %142 = tail call double @llvm.fma.f64(double %141, double %139, double %57), !dbg !100
  %143 = tail call double @llvm.fma.f64(double %142, double %139, double %59), !dbg !100
  %144 = tail call double @llvm.fma.f64(double %143, double %139, double %61), !dbg !100
  %145 = tail call double @llvm.fma.f64(double %144, double %139, double %63), !dbg !100
  %146 = tail call double @llvm.fma.f64(double %145, double %47, double %47), !dbg !100
  %147 = tail call double @llvm.fma.f64(double %145, double %139, double 1.000000e+00), !dbg !100
  %148 = select i1 %137, double %146, double %147, !dbg !100
  %149 = fsub double 0.000000e+00, %148, !dbg !100
  %150 = select i1 %136, double %148, double %149, !dbg !100
  %151 = fmul contract double %134, -2.000000e+00, !dbg !106
  %152 = tail call noundef double @llvm.sqrt.f64(double %151), !dbg !107
  %153 = fmul contract double %150, %152, !dbg !110
  ret double %153, !dbg !111
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local noundef double @_Z13updateWeightsPdS_i(ptr noundef captures(none) %0, ptr noundef readonly captures(none) %1, i32 noundef %2) local_unnamed_addr #4 !dbg !112 {
  %4 = icmp sgt i32 %2, 0, !dbg !113
  br i1 %4, label %5, label %59, !dbg !114

5:                                                ; preds = %3, %53
  %6 = phi double [ %56, %53 ], [ 0.000000e+00, %3 ]
  %7 = phi i32 [ %57, %53 ], [ 0, %3 ]
  %8 = zext nneg i32 %7 to i64, !dbg !115
  %9 = getelementptr inbounds nuw double, ptr %0, i64 %8, !dbg !115
  %10 = load double, ptr %9, align 8, !dbg !115, !tbaa !53
  %11 = getelementptr inbounds nuw double, ptr %1, i64 %8, !dbg !116
  %12 = load double, ptr %11, align 8, !dbg !116, !tbaa !53
  %13 = tail call double @llvm.fma.f64(double %12, double 0x3FF71547652B82FE, double 0x4338000000000000), !dbg !117
  %14 = tail call i32 @llvm.nvvm.d2i.lo(double %13) #16, !dbg !117
  %15 = tail call double @llvm.nvvm.add.rn.d(double %13, double 0xC338000000000000) #16, !dbg !117
  %16 = tail call double @llvm.fma.f64(double %15, double 0xBFE62E42FEFA39EF, double %12), !dbg !117
  %17 = tail call double @llvm.fma.f64(double %15, double 0xBC7ABC9E3B39803F, double %16), !dbg !117
  %18 = tail call double @llvm.fma.f64(double %17, double 0x3E5ADE1569CE2BDF, double 0x3E928AF3FCA213EA), !dbg !117
  %19 = tail call double @llvm.fma.f64(double %18, double %17, double 0x3EC71DEE62401315), !dbg !117
  %20 = tail call double @llvm.fma.f64(double %19, double %17, double 0x3EFA01997C89EB71), !dbg !117
  %21 = tail call double @llvm.fma.f64(double %20, double %17, double 0x3F2A01A014761F65), !dbg !117
  %22 = tail call double @llvm.fma.f64(double %21, double %17, double 0x3F56C16C1852B7AF), !dbg !117
  %23 = tail call double @llvm.fma.f64(double %22, double %17, double 0x3F81111111122322), !dbg !117
  %24 = tail call double @llvm.fma.f64(double %23, double %17, double 0x3FA55555555502A1), !dbg !117
  %25 = tail call double @llvm.fma.f64(double %24, double %17, double 0x3FC5555555555511), !dbg !117
  %26 = tail call double @llvm.fma.f64(double %25, double %17, double 0x3FE000000000000B), !dbg !117
  %27 = tail call double @llvm.fma.f64(double %26, double %17, double 1.000000e+00), !dbg !117
  %28 = tail call double @llvm.fma.f64(double %27, double %17, double 1.000000e+00), !dbg !117
  %29 = tail call i32 @llvm.nvvm.d2i.lo(double %28) #16, !dbg !117
  %30 = tail call i32 @llvm.nvvm.d2i.hi(double %28) #16, !dbg !117
  %31 = shl i32 %14, 20, !dbg !117
  %32 = add i32 %30, %31, !dbg !117
  %33 = tail call double @llvm.nvvm.lohi.i2d(i32 %29, i32 %32) #16, !dbg !117
  %34 = tail call i32 @llvm.nvvm.d2i.hi(double %12) #16, !dbg !117
  %35 = bitcast i32 %34 to float, !dbg !117
  %36 = tail call float @llvm.nvvm.fabs.f32(float %35), !dbg !117
  %37 = fcmp olt float %36, 0x4010C46560000000, !dbg !117
  br i1 %37, label %53, label %38, !dbg !117

38:                                               ; preds = %5
  %39 = fcmp olt double %12, 0.000000e+00, !dbg !117
  %40 = fadd double %12, 0x7FF0000000000000, !dbg !117
  %41 = select i1 %39, double 0.000000e+00, double %40, !dbg !117
  %42 = fcmp olt float %36, 0x4010E90000000000, !dbg !117
  br i1 %42, label %43, label %53, !dbg !117

43:                                               ; preds = %38
  %44 = sdiv i32 %14, 2, !dbg !117
  %45 = shl i32 %44, 20, !dbg !117
  %46 = add i32 %30, %45, !dbg !117
  %47 = tail call double @llvm.nvvm.lohi.i2d(i32 %29, i32 %46) #16, !dbg !117
  %48 = sub nsw i32 %14, %44, !dbg !117
  %49 = shl i32 %48, 20, !dbg !117
  %50 = add nsw i32 %49, 1072693248, !dbg !117
  %51 = tail call double @llvm.nvvm.lohi.i2d(i32 0, i32 %50) #16, !dbg !117
  %52 = fmul double %51, %47, !dbg !117
  br label %53, !dbg !117

53:                                               ; preds = %5, %38, %43
  %54 = phi double [ %33, %5 ], [ %52, %43 ], [ %41, %38 ], !dbg !117
  %55 = fmul contract double %10, %54, !dbg !120
  store double %55, ptr %9, align 8, !dbg !121, !tbaa !53
  %56 = fadd contract double %6, %55, !dbg !122
  %57 = add nuw nsw i32 %7, 1, !dbg !123
  %58 = icmp eq i32 %57, %2, !dbg !113
  br i1 %58, label %59, label %5, !dbg !114, !llvm.loop !124

59:                                               ; preds = %53, %3
  %60 = phi double [ 0.000000e+00, %3 ], [ %56, %53 ], !dbg !126
  ret double %60, !dbg !127
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read)
define dso_local noundef i32 @_Z12findIndexBinPdiid(ptr noundef readonly captures(none) %0, i32 noundef %1, i32 noundef %2, double noundef %3) local_unnamed_addr #5 !dbg !128 {
  %5 = icmp sgt i32 %2, %1
  br i1 %5, label %6, label %42, !dbg !129

6:                                                ; preds = %4, %35
  %7 = phi i32 [ %40, %35 ], [ %2, %4 ]
  %8 = phi i32 [ %39, %35 ], [ %1, %4 ]
  %9 = sub nsw i32 %7, %8, !dbg !130
  %10 = sdiv i32 %9, 2, !dbg !131
  %11 = add nsw i32 %10, %8, !dbg !132
  %12 = sext i32 %11 to i64, !dbg !133
  %13 = getelementptr inbounds double, ptr %0, i64 %12, !dbg !133
  %14 = load double, ptr %13, align 8, !dbg !133, !tbaa !53
  %15 = fcmp contract ult double %14, %3, !dbg !134
  br i1 %15, label %35, label %16, !dbg !134

16:                                               ; preds = %6
  %17 = icmp eq i32 %11, 0, !dbg !135
  br i1 %17, label %42, label %18, !dbg !135

18:                                               ; preds = %16
  %19 = getelementptr i8, ptr %13, i64 -8, !dbg !136
  %20 = load double, ptr %19, align 8, !dbg !136, !tbaa !53
  %21 = fcmp contract olt double %20, %3, !dbg !137
  br i1 %21, label %42, label %22, !dbg !137

22:                                               ; preds = %18
  %23 = fcmp contract oeq double %20, %3, !dbg !138
  br i1 %23, label %24, label %35, !dbg !138

24:                                               ; preds = %22, %24
  %25 = phi i32 [ %32, %24 ], [ %11, %22 ], !dbg !139
  %26 = sext i32 %25 to i64, !dbg !140
  %27 = getelementptr inbounds double, ptr %0, i64 %26, !dbg !140
  %28 = load double, ptr %27, align 8, !dbg !140, !tbaa !53
  %29 = fcmp contract oeq double %28, %3, !dbg !141
  %30 = icmp sgt i32 %25, -1, !dbg !142
  %31 = and i1 %30, %29, !dbg !142
  %32 = add nsw i32 %25, -1, !dbg !143
  br i1 %31, label %24, label %33, !dbg !144, !llvm.loop !145

33:                                               ; preds = %24
  %34 = add nsw i32 %25, 1, !dbg !146
  br label %42, !dbg !147

35:                                               ; preds = %22, %6
  %36 = fcmp contract ogt double %14, %3, !dbg !148
  %37 = add nsw i32 %11, -1, !dbg !148
  %38 = add nsw i32 %11, 1, !dbg !148
  %39 = select i1 %36, i32 %8, i32 %38, !dbg !148
  %40 = select i1 %36, i32 %37, i32 %7, !dbg !148
  %41 = icmp sgt i32 %40, %39, !dbg !149
  br i1 %41, label %6, label %42, !dbg !150, !llvm.loop !151

42:                                               ; preds = %35, %18, %16, %33, %4
  %43 = phi i32 [ -1, %4 ], [ %34, %33 ], [ 0, %16 ], [ %11, %18 ], [ -1, %35 ], !dbg !139
  ret i32 %43, !dbg !153
}

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local noundef double @_Z16dev_round_doubled(double noundef %0) local_unnamed_addr #6 !dbg !154 {
  %2 = fptosi double %0 to i32, !dbg !155
  %3 = sitofp i32 %2 to double, !dbg !156
  ret double %3, !dbg !157
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z17find_index_kernelPdS_S_S_S_S_S_i(ptr noundef readonly captures(none) %0, ptr noundef readonly captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef writeonly captures(none) %4, ptr noundef writeonly captures(none) %5, ptr noundef readnone captures(none) %6, i32 noundef %7) local_unnamed_addr #7 !dbg !158 {
  %9 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !159
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !163
  %11 = mul i32 %10, %9, !dbg !166
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !167
  %13 = add i32 %11, %12, !dbg !170
  %14 = icmp slt i32 %13, %7, !dbg !171
  br i1 %14, label %15, label %42, !dbg !171

15:                                               ; preds = %8
  %16 = icmp sgt i32 %7, 0, !dbg !172
  %17 = sext i32 %13 to i64
  br i1 %16, label %18, label %30, !dbg !173

18:                                               ; preds = %15
  %19 = getelementptr inbounds double, ptr %3, i64 %17
  %20 = load double, ptr %19, align 8, !tbaa !53
  br label %21, !dbg !173

21:                                               ; preds = %18, %27
  %22 = phi i32 [ 0, %18 ], [ %28, %27 ]
  %23 = zext nneg i32 %22 to i64, !dbg !174
  %24 = getelementptr inbounds nuw double, ptr %2, i64 %23, !dbg !174
  %25 = load double, ptr %24, align 8, !dbg !174, !tbaa !53
  %26 = fcmp contract ult double %25, %20, !dbg !175
  br i1 %26, label %27, label %30, !dbg !175

27:                                               ; preds = %21
  %28 = add nuw nsw i32 %22, 1, !dbg !176
  %29 = icmp eq i32 %28, %7, !dbg !172
  br i1 %29, label %30, label %21, !dbg !173, !llvm.loop !177

30:                                               ; preds = %27, %21, %15
  %31 = phi i32 [ -1, %15 ], [ -1, %27 ], [ %22, %21 ], !dbg !179
  %32 = icmp eq i32 %31, -1, !dbg !180
  %33 = add nsw i32 %7, -1
  %34 = select i1 %32, i32 %33, i32 %31, !dbg !180
  %35 = sext i32 %34 to i64, !dbg !181
  %36 = getelementptr inbounds double, ptr %0, i64 %35, !dbg !181
  %37 = load double, ptr %36, align 8, !dbg !181, !tbaa !53
  %38 = getelementptr inbounds double, ptr %4, i64 %17, !dbg !182
  store double %37, ptr %38, align 8, !dbg !183, !tbaa !53
  %39 = getelementptr inbounds double, ptr %1, i64 %35, !dbg !184
  %40 = load double, ptr %39, align 8, !dbg !184, !tbaa !53
  %41 = getelementptr inbounds double, ptr %5, i64 %17, !dbg !185
  store double %40, ptr %41, align 8, !dbg !186, !tbaa !53
  br label %42, !dbg !187

42:                                               ; preds = %30, %8
  tail call void @llvm.nvvm.barrier0(), !dbg !188
  ret void, !dbg !189
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #8

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z24normalize_weights_kernelPdiS_S_S_Pi(ptr noundef captures(none) %0, i32 noundef %1, ptr noundef readonly captures(none) %2, ptr noundef captures(none) %3, ptr noundef captures(none) %4, ptr noundef captures(none) %5) local_unnamed_addr #7 !dbg !190 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !191
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !193
  %9 = mul i32 %8, %7, !dbg !195
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !196
  %11 = add i32 %9, %10, !dbg !198
  %12 = icmp eq i32 %10, 0, !dbg !199
  br i1 %12, label %13, label %15, !dbg !199

13:                                               ; preds = %6
  %14 = load double, ptr %2, align 8, !dbg !200, !tbaa !53
  store double %14, ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights to ptr), align 8, !dbg !201, !tbaa !53
  br label %15, !dbg !202

15:                                               ; preds = %13, %6
  tail call void @llvm.nvvm.barrier0(), !dbg !203
  %16 = icmp slt i32 %11, %1, !dbg !204
  br i1 %16, label %17, label %23, !dbg !204

17:                                               ; preds = %15
  %18 = sext i32 %11 to i64
  %19 = getelementptr inbounds double, ptr %0, i64 %18
  %20 = load double, ptr %19, align 8, !dbg !205, !tbaa !53
  %21 = load double, ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE10sumWeights to ptr), align 8, !dbg !206, !tbaa !53
  %22 = fdiv contract double %20, %21, !dbg !207
  store double %22, ptr %19, align 8, !dbg !208, !tbaa !53
  br label %23, !dbg !209

23:                                               ; preds = %17, %15
  tail call void @llvm.nvvm.barrier0(), !dbg !210
  %24 = icmp eq i32 %11, 0, !dbg !211
  br i1 %24, label %25, label %93, !dbg !211

25:                                               ; preds = %23
  %26 = load double, ptr %0, align 8, !dbg !212, !tbaa !53
  store double %26, ptr %3, align 8, !dbg !214, !tbaa !53
  %27 = icmp sgt i32 %1, 1, !dbg !215
  br i1 %27, label %28, label %82, !dbg !216

28:                                               ; preds = %25
  %29 = load double, ptr %3, align 8
  %30 = add nsw i32 %1, -1, !dbg !216
  %31 = add nsw i32 %1, -2, !dbg !216
  %32 = and i32 %30, 3, !dbg !216
  %33 = icmp ult i32 %31, 3, !dbg !216
  br i1 %33, label %66, label %34, !dbg !216

34:                                               ; preds = %28
  %35 = and i32 %30, -4, !dbg !216
  br label %36, !dbg !216

36:                                               ; preds = %36, %34
  %37 = phi double [ %29, %34 ], [ %62, %36 ], !dbg !217
  %38 = phi i32 [ 1, %34 ], [ %63, %36 ]
  %39 = phi i32 [ 0, %34 ], [ %64, %36 ]
  %40 = zext nneg i32 %38 to i64, !dbg !218
  %41 = getelementptr inbounds nuw double, ptr %0, i64 %40, !dbg !218
  %42 = load double, ptr %41, align 8, !dbg !218, !tbaa !53
  %43 = getelementptr double, ptr %3, i64 %40, !dbg !217
  %44 = fadd contract double %42, %37, !dbg !219
  store double %44, ptr %43, align 8, !dbg !220, !tbaa !53
  %45 = add nuw nsw i32 %38, 1, !dbg !221
  %46 = zext nneg i32 %45 to i64, !dbg !218
  %47 = getelementptr inbounds nuw double, ptr %0, i64 %46, !dbg !218
  %48 = load double, ptr %47, align 8, !dbg !218, !tbaa !53
  %49 = getelementptr double, ptr %3, i64 %46, !dbg !217
  %50 = fadd contract double %48, %44, !dbg !219
  store double %50, ptr %49, align 8, !dbg !220, !tbaa !53
  %51 = add nuw nsw i32 %38, 2, !dbg !221
  %52 = zext nneg i32 %51 to i64, !dbg !218
  %53 = getelementptr inbounds nuw double, ptr %0, i64 %52, !dbg !218
  %54 = load double, ptr %53, align 8, !dbg !218, !tbaa !53
  %55 = getelementptr double, ptr %3, i64 %52, !dbg !217
  %56 = fadd contract double %54, %50, !dbg !219
  store double %56, ptr %55, align 8, !dbg !220, !tbaa !53
  %57 = add nuw nsw i32 %38, 3, !dbg !221
  %58 = zext nneg i32 %57 to i64, !dbg !218
  %59 = getelementptr inbounds nuw double, ptr %0, i64 %58, !dbg !218
  %60 = load double, ptr %59, align 8, !dbg !218, !tbaa !53
  %61 = getelementptr double, ptr %3, i64 %58, !dbg !217
  %62 = fadd contract double %60, %56, !dbg !219
  store double %62, ptr %61, align 8, !dbg !220, !tbaa !53
  %63 = add nuw nsw i32 %38, 4, !dbg !221
  %64 = add nuw i32 %39, 4, !dbg !216
  %65 = icmp eq i32 %64, %35, !dbg !216
  br i1 %65, label %66, label %36, !dbg !216, !llvm.loop !222

66:                                               ; preds = %36, %28
  %67 = phi double [ %29, %28 ], [ %62, %36 ]
  %68 = phi i32 [ 1, %28 ], [ %63, %36 ]
  %69 = icmp eq i32 %32, 0, !dbg !216
  br i1 %69, label %82, label %70, !dbg !216

70:                                               ; preds = %66, %70
  %71 = phi double [ %78, %70 ], [ %67, %66 ], !dbg !217
  %72 = phi i32 [ %79, %70 ], [ %68, %66 ]
  %73 = phi i32 [ %80, %70 ], [ 0, %66 ]
  %74 = zext nneg i32 %72 to i64, !dbg !218
  %75 = getelementptr inbounds nuw double, ptr %0, i64 %74, !dbg !218
  %76 = load double, ptr %75, align 8, !dbg !218, !tbaa !53
  %77 = getelementptr double, ptr %3, i64 %74, !dbg !217
  %78 = fadd contract double %76, %71, !dbg !219
  store double %78, ptr %77, align 8, !dbg !220, !tbaa !53
  %79 = add nuw nsw i32 %72, 1, !dbg !221
  %80 = add i32 %73, 1, !dbg !216
  %81 = icmp eq i32 %80, %32, !dbg !216
  br i1 %81, label %82, label %70, !dbg !216, !llvm.loop !224

82:                                               ; preds = %66, %70, %25
  %83 = sitofp i32 %1 to double, !dbg !225
  %84 = fdiv contract double 1.000000e+00, %83, !dbg !226
  %85 = load i32, ptr %5, align 4, !dbg !227, !tbaa !22
  %86 = mul nsw i32 %85, 1103515245, !dbg !229
  %87 = add nsw i32 %86, 12345, !dbg !230
  %88 = srem i32 %87, 2147483647, !dbg !231
  store i32 %88, ptr %5, align 4, !dbg !232, !tbaa !22
  %89 = sitofp i32 %88 to double, !dbg !233
  %90 = fdiv contract double %89, 0x41DFFFFFFFC00000, !dbg !234
  %91 = tail call noundef double @llvm.nvvm.fabs.f64(double %90), !dbg !235
  %92 = fmul contract double %84, %91, !dbg !237
  store double %92, ptr %4, align 8, !dbg !238, !tbaa !53
  br label %93, !dbg !239

93:                                               ; preds = %82, %23
  tail call void @llvm.nvvm.barrier0(), !dbg !240
  br i1 %12, label %94, label %96, !dbg !241

94:                                               ; preds = %93
  %95 = load double, ptr %4, align 8, !dbg !242, !tbaa !53
  store double %95, ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 to ptr), align 8, !dbg !243, !tbaa !53
  br label %96, !dbg !244

96:                                               ; preds = %94, %93
  tail call void @llvm.nvvm.barrier0(), !dbg !245
  br i1 %16, label %97, label %105, !dbg !246

97:                                               ; preds = %96
  %98 = load double, ptr addrspacecast (ptr addrspace(3) @_ZZ24normalize_weights_kernelPdiS_S_S_PiE2u1 to ptr), align 8, !dbg !247, !tbaa !53
  %99 = sitofp i32 %11 to double, !dbg !248
  %100 = sitofp i32 %1 to double, !dbg !249
  %101 = fdiv contract double %99, %100, !dbg !250
  %102 = fadd contract double %101, %98, !dbg !251
  %103 = sext i32 %11 to i64, !dbg !252
  %104 = getelementptr inbounds double, ptr %4, i64 %103, !dbg !252
  store double %102, ptr %104, align 8, !dbg !253, !tbaa !53
  br label %105, !dbg !254

105:                                              ; preds = %97, %96
  ret void, !dbg !255
}

; Function Attrs: nofree norecurse nosync nounwind memory(argmem: readwrite)
define dso_local ptx_kernel void @_Z10sum_kernelPdi(ptr noundef captures(none) %0, i32 noundef %1) local_unnamed_addr #9 !dbg !256 {
  %3 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !257
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !259
  %5 = mul i32 %4, %3, !dbg !261
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !262
  %7 = sub nsw i32 0, %6, !dbg !264
  %8 = icmp eq i32 %5, %7, !dbg !264
  br i1 %8, label %9, label %64, !dbg !264

9:                                                ; preds = %2
  %10 = sitofp i32 %1 to double, !dbg !265
  %11 = fmul contract double %10, 0x3F60000000000000, !dbg !266
  %12 = tail call noundef double @llvm.ceil.f64(double %11), !dbg !267
  %13 = fptosi double %12 to i32, !dbg !270
  %14 = icmp sgt i32 %13, 0, !dbg !271
  br i1 %14, label %15, label %62, !dbg !272

15:                                               ; preds = %9
  %16 = and i32 %13, 3, !dbg !272
  %17 = icmp ult i32 %13, 4, !dbg !272
  br i1 %17, label %46, label %18, !dbg !272

18:                                               ; preds = %15
  %19 = and i32 %13, 2147483644, !dbg !272
  %20 = getelementptr inbounds i8, ptr %0, i64 8, !dbg !272
  %21 = getelementptr inbounds i8, ptr %0, i64 16, !dbg !272
  %22 = getelementptr inbounds i8, ptr %0, i64 24, !dbg !272
  br label %23, !dbg !272

23:                                               ; preds = %23, %18
  %24 = phi i32 [ 0, %18 ], [ %43, %23 ]
  %25 = phi double [ 0.000000e+00, %18 ], [ %42, %23 ]
  %26 = phi i32 [ 0, %18 ], [ %44, %23 ]
  %27 = zext nneg i32 %24 to i64, !dbg !273
  %28 = getelementptr inbounds nuw double, ptr %0, i64 %27, !dbg !273
  %29 = load double, ptr %28, align 8, !dbg !273, !tbaa !53
  %30 = fadd contract double %25, %29, !dbg !274
  %31 = zext nneg i32 %24 to i64, !dbg !273
  %32 = getelementptr inbounds double, ptr %20, i64 %31, !dbg !273
  %33 = load double, ptr %32, align 8, !dbg !273, !tbaa !53
  %34 = fadd contract double %30, %33, !dbg !274
  %35 = zext nneg i32 %24 to i64, !dbg !273
  %36 = getelementptr inbounds double, ptr %21, i64 %35, !dbg !273
  %37 = load double, ptr %36, align 8, !dbg !273, !tbaa !53
  %38 = fadd contract double %34, %37, !dbg !274
  %39 = zext nneg i32 %24 to i64, !dbg !273
  %40 = getelementptr inbounds double, ptr %22, i64 %39, !dbg !273
  %41 = load double, ptr %40, align 8, !dbg !273, !tbaa !53
  %42 = fadd contract double %38, %41, !dbg !274
  %43 = add nuw nsw i32 %24, 4, !dbg !275
  %44 = add i32 %26, 4, !dbg !272
  %45 = icmp eq i32 %44, %19, !dbg !272
  br i1 %45, label %46, label %23, !dbg !272, !llvm.loop !276

46:                                               ; preds = %23, %15
  %47 = phi double [ poison, %15 ], [ %42, %23 ]
  %48 = phi i32 [ 0, %15 ], [ %43, %23 ]
  %49 = phi double [ 0.000000e+00, %15 ], [ %42, %23 ]
  %50 = icmp eq i32 %16, 0, !dbg !272
  br i1 %50, label %62, label %51, !dbg !272

51:                                               ; preds = %46, %51
  %52 = phi i32 [ %59, %51 ], [ %48, %46 ]
  %53 = phi double [ %58, %51 ], [ %49, %46 ]
  %54 = phi i32 [ %60, %51 ], [ 0, %46 ]
  %55 = zext nneg i32 %52 to i64, !dbg !273
  %56 = getelementptr inbounds nuw double, ptr %0, i64 %55, !dbg !273
  %57 = load double, ptr %56, align 8, !dbg !273, !tbaa !53
  %58 = fadd contract double %53, %57, !dbg !274
  %59 = add nuw nsw i32 %52, 1, !dbg !275
  %60 = add i32 %54, 1, !dbg !272
  %61 = icmp eq i32 %60, %16, !dbg !272
  br i1 %61, label %62, label %51, !dbg !272, !llvm.loop !278

62:                                               ; preds = %46, %51, %9
  %63 = phi double [ 0.000000e+00, %9 ], [ %47, %46 ], [ %58, %51 ], !dbg !279
  store double %63, ptr %0, align 8, !dbg !280, !tbaa !53
  br label %64, !dbg !281

64:                                               ; preds = %62, %2
  ret void, !dbg !282
}

; Function Attrs: convergent norecurse nounwind
define dso_local ptx_kernel void @_Z17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_(ptr noundef captures(none) %0, ptr noundef captures(none) %1, ptr noundef readonly captures(none) %2, ptr noundef readonly captures(none) %3, ptr noundef readnone captures(none) %4, ptr noundef captures(none) %5, ptr noundef readonly captures(none) %6, ptr noundef writeonly captures(none) %7, ptr noundef readonly captures(none) %8, ptr noundef readnone captures(none) %9, ptr noundef captures(none) %10, i32 noundef %11, i32 noundef %12, i32 noundef %13, i32 noundef %14, i32 noundef %15, i32 noundef %16, ptr noundef captures(none) %17, ptr noundef writeonly captures(none) %18) local_unnamed_addr #10 !dbg !283 {
  %20 = alloca i32, align 4
  %21 = alloca i32, align 4
  %22 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !284
  %23 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !286
  %24 = mul i32 %23, %22, !dbg !288
  %25 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !289
  %26 = add i32 %24, %25, !dbg !291
  %27 = icmp slt i32 %26, %11, !dbg !292
  br i1 %27, label %28, label %343, !dbg !292

28:                                               ; preds = %19
  %29 = sext i32 %26 to i64, !dbg !293
  %30 = getelementptr inbounds double, ptr %2, i64 %29, !dbg !293
  %31 = load double, ptr %30, align 8, !dbg !293, !tbaa !53
  %32 = getelementptr inbounds double, ptr %0, i64 %29, !dbg !294
  store double %31, ptr %32, align 8, !dbg !295, !tbaa !53
  %33 = getelementptr inbounds double, ptr %3, i64 %29, !dbg !296
  %34 = load double, ptr %33, align 8, !dbg !296, !tbaa !53
  %35 = getelementptr inbounds double, ptr %1, i64 %29, !dbg !297
  store double %34, ptr %35, align 8, !dbg !298, !tbaa !53
  %36 = sitofp i32 %11 to double, !dbg !299
  %37 = fdiv contract double 1.000000e+00, %36, !dbg !300
  %38 = getelementptr inbounds double, ptr %10, i64 %29, !dbg !301
  store double %37, ptr %38, align 8, !dbg !302, !tbaa !53
  %39 = load double, ptr %32, align 8, !dbg !303, !tbaa !53
  %40 = fadd contract double %39, 1.000000e+00, !dbg !304
  %41 = getelementptr inbounds i32, ptr %17, i64 %29, !dbg !305
  %42 = load i32, ptr %41, align 4, !dbg !305, !tbaa !22
  %43 = mul nsw i32 %42, 1103515245, !dbg !308
  %44 = add nsw i32 %43, 12345, !dbg !309
  %45 = srem i32 %44, 2147483647, !dbg !310
  %46 = sitofp i32 %45 to double, !dbg !311
  %47 = fdiv contract double %46, 0x41DFFFFFFFC00000, !dbg !312
  %48 = tail call noundef double @llvm.nvvm.fabs.f64(double %47), !dbg !313
  %49 = mul nsw i32 %45, 1103515245, !dbg !315
  %50 = add nsw i32 %49, 12345, !dbg !317
  %51 = srem i32 %50, 2147483647, !dbg !318
  %52 = sitofp i32 %51 to double, !dbg !319
  %53 = fdiv contract double %52, 0x41DFFFFFFFC00000, !dbg !320
  %54 = tail call noundef double @llvm.nvvm.fabs.f64(double %53), !dbg !321
  %55 = fmul contract double %54, 0x401921FB54442D18, !dbg !323
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %21), !dbg !324
  %56 = tail call i32 @llvm.nvvm.d2i.lo(double %55) #16, !dbg !324
  %57 = tail call i32 @llvm.nvvm.d2i.hi(double %55) #16, !dbg !324
  %58 = and i32 %57, 2147483647, !dbg !324
  %59 = icmp eq i32 %58, 2146435072, !dbg !324
  %60 = icmp eq i32 %56, 0, !dbg !324
  %61 = select i1 %59, i1 %60, i1 false, !dbg !324
  br i1 %61, label %62, label %64, !dbg !324

62:                                               ; preds = %28
  %63 = tail call double @llvm.nvvm.mul.rn.d(double %55, double 0.000000e+00) #16, !dbg !324
  br label %81, !dbg !324

64:                                               ; preds = %28
  %65 = fmul double %55, 0x3FE45F306DC9C883, !dbg !324
  %66 = tail call i32 @llvm.nvvm.d2i.rn(double %65) #16, !dbg !324
  store i32 %66, ptr %21, align 4, !dbg !324
  %67 = sitofp i32 %66 to double, !dbg !324
  %68 = fneg double %67, !dbg !324
  %69 = tail call double @llvm.fma.f64(double %68, double 0x3FF921FB54442D18, double %55), !dbg !324
  %70 = tail call double @llvm.fma.f64(double %68, double 0x3C91A62633145C00, double %69), !dbg !324
  %71 = tail call double @llvm.fma.f64(double %68, double 0x397B839A252049C0, double %70), !dbg !324
  %72 = tail call double @llvm.nvvm.fabs.f64(double %55), !dbg !324
  %73 = fcmp ult double %72, 0x41E0000000000000, !dbg !324
  br i1 %73, label %77, label %74, !dbg !324

74:                                               ; preds = %64
  %75 = call fastcc double @__internal_trig_reduction_slowpathd(double %55, ptr %21) #16, !dbg !324
  %76 = load i32, ptr %21, align 4, !dbg !324
  br label %77, !dbg !324

77:                                               ; preds = %74, %64
  %78 = phi i32 [ %76, %74 ], [ %66, %64 ], !dbg !324
  %79 = phi double [ %75, %74 ], [ %71, %64 ], !dbg !324
  %80 = add nsw i32 %78, 1, !dbg !324
  br label %81, !dbg !324

81:                                               ; preds = %77, %62
  %82 = phi i32 [ 1, %62 ], [ %80, %77 ], !dbg !324
  %83 = phi double [ %63, %62 ], [ %79, %77 ], !dbg !324
  %84 = and i32 %82, 1, !dbg !324
  %85 = shl nuw nsw i32 %84, 3, !dbg !324
  %86 = zext nneg i32 %85 to i64, !dbg !324
  %87 = getelementptr inbounds nuw double, ptr addrspace(1) @__cudart_sin_cos_coeffs, i64 %86, !dbg !324
  %88 = getelementptr inbounds nuw i8, ptr addrspace(1) %87, i64 8, !dbg !324
  %89 = load double, ptr addrspace(1) %88, align 8, !dbg !324
  %90 = getelementptr inbounds nuw i8, ptr addrspace(1) %87, i64 16, !dbg !324
  %91 = load double, ptr addrspace(1) %90, align 8, !dbg !324
  %92 = getelementptr inbounds nuw i8, ptr addrspace(1) %87, i64 24, !dbg !324
  %93 = load double, ptr addrspace(1) %92, align 8, !dbg !324
  %94 = getelementptr inbounds nuw i8, ptr addrspace(1) %87, i64 32, !dbg !324
  %95 = load double, ptr addrspace(1) %94, align 8, !dbg !324
  %96 = getelementptr inbounds nuw i8, ptr addrspace(1) %87, i64 40, !dbg !324
  %97 = load double, ptr addrspace(1) %96, align 8, !dbg !324
  %98 = getelementptr inbounds nuw i8, ptr addrspace(1) %87, i64 48, !dbg !324
  %99 = load double, ptr addrspace(1) %98, align 8, !dbg !324
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %21), !dbg !324
  %100 = tail call i32 @llvm.nvvm.d2i.hi(double %48) #16, !dbg !326
  %101 = tail call i32 @llvm.nvvm.d2i.lo(double %48) #16, !dbg !326
  %102 = icmp slt i32 %100, 1048576, !dbg !326
  br i1 %102, label %103, label %107, !dbg !326

103:                                              ; preds = %81
  %104 = fmul double %48, 0x4350000000000000
  %105 = tail call i32 @llvm.nvvm.d2i.hi(double %104) #16
  %106 = tail call i32 @llvm.nvvm.d2i.lo(double %104) #16
  br label %107, !dbg !326

107:                                              ; preds = %103, %81
  %108 = phi double [ %104, %103 ], [ %48, %81 ], !dbg !326
  %109 = phi i32 [ %105, %103 ], [ %100, %81 ], !dbg !326
  %110 = phi i32 [ %106, %103 ], [ %101, %81 ], !dbg !326
  %111 = phi i32 [ -1077, %103 ], [ -1023, %81 ], !dbg !326
  %112 = add i32 %109, -1, !dbg !326
  %113 = icmp ult i32 %112, 2146435071, !dbg !326
  br i1 %113, label %114, label %163, !dbg !326

114:                                              ; preds = %107
  %115 = lshr i32 %109, 20, !dbg !326
  %116 = add nsw i32 %111, %115, !dbg !326
  %117 = and i32 %109, 1048575, !dbg !326
  %118 = or disjoint i32 %117, 1072693248, !dbg !326
  %119 = tail call double @llvm.nvvm.lohi.i2d(i32 %110, i32 %118) #16, !dbg !326
  %120 = icmp samesign ugt i32 %118, 1073127582, !dbg !326
  %121 = tail call i32 @llvm.nvvm.d2i.lo(double %119) #16
  %122 = tail call i32 @llvm.nvvm.d2i.hi(double %119) #16
  %123 = add i32 %122, -1048576
  %124 = tail call double @llvm.nvvm.lohi.i2d(i32 %121, i32 %123) #16
  %125 = select i1 %120, double %124, double %119, !dbg !326
  %126 = zext i1 %120 to i32, !dbg !326
  %127 = add nsw i32 %116, %126, !dbg !326
  %128 = fadd double %125, -1.000000e+00, !dbg !326
  %129 = fadd double %125, 1.000000e+00, !dbg !326
  %130 = tail call double @llvm.nvvm.rcp.approx.ftz.d(double %129) #16, !dbg !326
  %131 = fneg double %129, !dbg !326
  %132 = tail call double @llvm.fma.f64(double %131, double %130, double 1.000000e+00), !dbg !326
  %133 = tail call double @llvm.fma.f64(double %132, double %132, double %132), !dbg !326
  %134 = tail call double @llvm.fma.f64(double %133, double %130, double %130), !dbg !326
  %135 = fmul double %128, %134, !dbg !326
  %136 = fadd double %135, %135, !dbg !326
  %137 = fmul double %136, %136, !dbg !326
  %138 = tail call double @llvm.fma.f64(double %137, double 0x3EB1380B3AE80F1E, double 0x3ED0EE258B7A8B04), !dbg !326
  %139 = tail call double @llvm.fma.f64(double %138, double %137, double 0x3EF3B2669F02676F), !dbg !326
  %140 = tail call double @llvm.fma.f64(double %139, double %137, double 0x3F1745CBA9AB0956), !dbg !326
  %141 = tail call double @llvm.fma.f64(double %140, double %137, double 0x3F3C71C72D1B5154), !dbg !326
  %142 = tail call double @llvm.fma.f64(double %141, double %137, double 0x3F624924923BE72D), !dbg !326
  %143 = tail call double @llvm.fma.f64(double %142, double %137, double 0x3F8999999999A3C4), !dbg !326
  %144 = tail call double @llvm.fma.f64(double %143, double %137, double 0x3FB5555555555554), !dbg !326
  %145 = fsub double %128, %136, !dbg !326
  %146 = fmul double %145, 2.000000e+00, !dbg !326
  %147 = fneg double %136, !dbg !326
  %148 = tail call double @llvm.fma.f64(double %147, double %128, double %146), !dbg !326
  %149 = fmul double %134, %148, !dbg !326
  %150 = fmul double %137, %144, !dbg !326
  %151 = tail call double @llvm.fma.f64(double %150, double %136, double %149), !dbg !326
  %152 = xor i32 %127, -2147483648, !dbg !326
  %153 = tail call double @llvm.nvvm.lohi.i2d(i32 %152, i32 1127219200) #16, !dbg !326
  %154 = tail call double @llvm.nvvm.lohi.i2d(i32 -2147483648, i32 1127219200) #16, !dbg !326
  %155 = fsub double %153, %154, !dbg !326
  %156 = tail call double @llvm.fma.f64(double %155, double 0x3FE62E42FEFA39EF, double %136), !dbg !326
  %157 = fneg double %155, !dbg !326
  %158 = tail call double @llvm.fma.f64(double %157, double 0x3FE62E42FEFA39EF, double %156), !dbg !326
  %159 = fsub double %158, %136, !dbg !326
  %160 = fsub double %151, %159, !dbg !326
  %161 = tail call double @llvm.fma.f64(double %155, double 0x3C7ABC9E3B39803F, double %160), !dbg !326
  %162 = fadd double %156, %161, !dbg !326
  br label %169, !dbg !326

163:                                              ; preds = %107
  %164 = tail call double @llvm.fma.f64(double %108, double 0x7FF0000000000000, double 0x7FF0000000000000), !dbg !326
  %165 = tail call i32 @llvm.nvvm.d2i.hi(double %108) #16, !dbg !326
  %166 = and i32 %165, 2147483647, !dbg !326
  %167 = icmp eq i32 %166, 0, !dbg !326
  %168 = select i1 %167, double 0xFFF0000000000000, double %164, !dbg !326
  br label %169, !dbg !326

169:                                              ; preds = %114, %163
  %170 = phi double [ %162, %114 ], [ %168, %163 ], !dbg !326
  %171 = and i32 %82, 2, !dbg !324
  %172 = icmp eq i32 %171, 0, !dbg !324
  %173 = icmp eq i32 %84, 0, !dbg !324
  %174 = select i1 %173, double 0x3DE5DB65F9785EBA, double 0xBDA8FF8320FD8164, !dbg !324
  %175 = tail call double @llvm.nvvm.mul.rn.d(double %83, double %83) #16, !dbg !324
  %176 = tail call double @llvm.fma.f64(double %174, double %175, double %89), !dbg !324
  %177 = tail call double @llvm.fma.f64(double %176, double %175, double %91), !dbg !324
  %178 = tail call double @llvm.fma.f64(double %177, double %175, double %93), !dbg !324
  %179 = tail call double @llvm.fma.f64(double %178, double %175, double %95), !dbg !324
  %180 = tail call double @llvm.fma.f64(double %179, double %175, double %97), !dbg !324
  %181 = tail call double @llvm.fma.f64(double %180, double %175, double %99), !dbg !324
  %182 = tail call double @llvm.fma.f64(double %181, double %83, double %83), !dbg !324
  %183 = tail call double @llvm.fma.f64(double %181, double %175, double 1.000000e+00), !dbg !324
  %184 = select i1 %173, double %182, double %183, !dbg !324
  %185 = fsub double 0.000000e+00, %184, !dbg !324
  %186 = select i1 %172, double %184, double %185, !dbg !324
  %187 = fmul contract double %170, -2.000000e+00, !dbg !328
  %188 = tail call noundef double @llvm.sqrt.f64(double %187), !dbg !329
  %189 = fmul contract double %186, %188, !dbg !331
  %190 = fmul contract double %189, 5.000000e+00, !dbg !332
  %191 = fadd contract double %40, %190, !dbg !333
  store double %191, ptr %32, align 8, !dbg !334, !tbaa !53
  %192 = load double, ptr %35, align 8, !dbg !335, !tbaa !53
  %193 = fadd contract double %192, -2.000000e+00, !dbg !336
  %194 = mul nsw i32 %51, 1103515245, !dbg !337
  %195 = add nsw i32 %194, 12345, !dbg !340
  %196 = srem i32 %195, 2147483647, !dbg !341
  %197 = sitofp i32 %196 to double, !dbg !342
  %198 = fdiv contract double %197, 0x41DFFFFFFFC00000, !dbg !343
  %199 = tail call noundef double @llvm.nvvm.fabs.f64(double %198), !dbg !344
  %200 = mul nsw i32 %196, 1103515245, !dbg !346
  %201 = add nsw i32 %200, 12345, !dbg !348
  %202 = srem i32 %201, 2147483647, !dbg !349
  store i32 %202, ptr %41, align 4, !dbg !350, !tbaa !22
  %203 = sitofp i32 %202 to double, !dbg !351
  %204 = fdiv contract double %203, 0x41DFFFFFFFC00000, !dbg !352
  %205 = tail call noundef double @llvm.nvvm.fabs.f64(double %204), !dbg !353
  %206 = fmul contract double %205, 0x401921FB54442D18, !dbg !355
  call void @llvm.lifetime.start.p0(i64 4, ptr nonnull %20), !dbg !356
  %207 = tail call i32 @llvm.nvvm.d2i.lo(double %206) #16, !dbg !356
  %208 = tail call i32 @llvm.nvvm.d2i.hi(double %206) #16, !dbg !356
  %209 = and i32 %208, 2147483647, !dbg !356
  %210 = icmp eq i32 %209, 2146435072, !dbg !356
  %211 = icmp eq i32 %207, 0, !dbg !356
  %212 = select i1 %210, i1 %211, i1 false, !dbg !356
  br i1 %212, label %213, label %215, !dbg !356

213:                                              ; preds = %169
  %214 = tail call double @llvm.nvvm.mul.rn.d(double %206, double 0.000000e+00) #16, !dbg !356
  br label %232, !dbg !356

215:                                              ; preds = %169
  %216 = fmul double %206, 0x3FE45F306DC9C883, !dbg !356
  %217 = tail call i32 @llvm.nvvm.d2i.rn(double %216) #16, !dbg !356
  store i32 %217, ptr %20, align 4, !dbg !356
  %218 = sitofp i32 %217 to double, !dbg !356
  %219 = fneg double %218, !dbg !356
  %220 = tail call double @llvm.fma.f64(double %219, double 0x3FF921FB54442D18, double %206), !dbg !356
  %221 = tail call double @llvm.fma.f64(double %219, double 0x3C91A62633145C00, double %220), !dbg !356
  %222 = tail call double @llvm.fma.f64(double %219, double 0x397B839A252049C0, double %221), !dbg !356
  %223 = tail call double @llvm.nvvm.fabs.f64(double %206), !dbg !356
  %224 = fcmp ult double %223, 0x41E0000000000000, !dbg !356
  br i1 %224, label %228, label %225, !dbg !356

225:                                              ; preds = %215
  %226 = call fastcc double @__internal_trig_reduction_slowpathd(double %206, ptr %20) #16, !dbg !356
  %227 = load i32, ptr %20, align 4, !dbg !356
  br label %228, !dbg !356

228:                                              ; preds = %225, %215
  %229 = phi i32 [ %227, %225 ], [ %217, %215 ], !dbg !356
  %230 = phi double [ %226, %225 ], [ %222, %215 ], !dbg !356
  %231 = add nsw i32 %229, 1, !dbg !356
  br label %232, !dbg !356

232:                                              ; preds = %228, %213
  %233 = phi i32 [ 1, %213 ], [ %231, %228 ], !dbg !356
  %234 = phi double [ %214, %213 ], [ %230, %228 ], !dbg !356
  %235 = and i32 %233, 1, !dbg !356
  %236 = shl nuw nsw i32 %235, 3, !dbg !356
  %237 = zext nneg i32 %236 to i64, !dbg !356
  %238 = getelementptr inbounds nuw double, ptr addrspace(1) @__cudart_sin_cos_coeffs, i64 %237, !dbg !356
  %239 = getelementptr inbounds nuw i8, ptr addrspace(1) %238, i64 8, !dbg !356
  %240 = load double, ptr addrspace(1) %239, align 8, !dbg !356
  %241 = getelementptr inbounds nuw i8, ptr addrspace(1) %238, i64 16, !dbg !356
  %242 = load double, ptr addrspace(1) %241, align 8, !dbg !356
  %243 = getelementptr inbounds nuw i8, ptr addrspace(1) %238, i64 24, !dbg !356
  %244 = load double, ptr addrspace(1) %243, align 8, !dbg !356
  %245 = getelementptr inbounds nuw i8, ptr addrspace(1) %238, i64 32, !dbg !356
  %246 = load double, ptr addrspace(1) %245, align 8, !dbg !356
  %247 = getelementptr inbounds nuw i8, ptr addrspace(1) %238, i64 40, !dbg !356
  %248 = load double, ptr addrspace(1) %247, align 8, !dbg !356
  %249 = getelementptr inbounds nuw i8, ptr addrspace(1) %238, i64 48, !dbg !356
  %250 = load double, ptr addrspace(1) %249, align 8, !dbg !356
  call void @llvm.lifetime.end.p0(i64 4, ptr nonnull %20), !dbg !356
  %251 = tail call i32 @llvm.nvvm.d2i.hi(double %199) #16, !dbg !358
  %252 = tail call i32 @llvm.nvvm.d2i.lo(double %199) #16, !dbg !358
  %253 = icmp slt i32 %251, 1048576, !dbg !358
  br i1 %253, label %254, label %258, !dbg !358

254:                                              ; preds = %232
  %255 = fmul double %199, 0x4350000000000000
  %256 = tail call i32 @llvm.nvvm.d2i.hi(double %255) #16
  %257 = tail call i32 @llvm.nvvm.d2i.lo(double %255) #16
  br label %258, !dbg !358

258:                                              ; preds = %254, %232
  %259 = phi double [ %255, %254 ], [ %199, %232 ], !dbg !358
  %260 = phi i32 [ %256, %254 ], [ %251, %232 ], !dbg !358
  %261 = phi i32 [ %257, %254 ], [ %252, %232 ], !dbg !358
  %262 = phi i32 [ -1077, %254 ], [ -1023, %232 ], !dbg !358
  %263 = add i32 %260, -1, !dbg !358
  %264 = icmp ult i32 %263, 2146435071, !dbg !358
  br i1 %264, label %265, label %314, !dbg !358

265:                                              ; preds = %258
  %266 = lshr i32 %260, 20, !dbg !358
  %267 = add nsw i32 %262, %266, !dbg !358
  %268 = and i32 %260, 1048575, !dbg !358
  %269 = or disjoint i32 %268, 1072693248, !dbg !358
  %270 = tail call double @llvm.nvvm.lohi.i2d(i32 %261, i32 %269) #16, !dbg !358
  %271 = icmp samesign ugt i32 %269, 1073127582, !dbg !358
  %272 = tail call i32 @llvm.nvvm.d2i.lo(double %270) #16
  %273 = tail call i32 @llvm.nvvm.d2i.hi(double %270) #16
  %274 = add i32 %273, -1048576
  %275 = tail call double @llvm.nvvm.lohi.i2d(i32 %272, i32 %274) #16
  %276 = select i1 %271, double %275, double %270, !dbg !358
  %277 = zext i1 %271 to i32, !dbg !358
  %278 = add nsw i32 %267, %277, !dbg !358
  %279 = fadd double %276, -1.000000e+00, !dbg !358
  %280 = fadd double %276, 1.000000e+00, !dbg !358
  %281 = tail call double @llvm.nvvm.rcp.approx.ftz.d(double %280) #16, !dbg !358
  %282 = fneg double %280, !dbg !358
  %283 = tail call double @llvm.fma.f64(double %282, double %281, double 1.000000e+00), !dbg !358
  %284 = tail call double @llvm.fma.f64(double %283, double %283, double %283), !dbg !358
  %285 = tail call double @llvm.fma.f64(double %284, double %281, double %281), !dbg !358
  %286 = fmul double %279, %285, !dbg !358
  %287 = fadd double %286, %286, !dbg !358
  %288 = fmul double %287, %287, !dbg !358
  %289 = tail call double @llvm.fma.f64(double %288, double 0x3EB1380B3AE80F1E, double 0x3ED0EE258B7A8B04), !dbg !358
  %290 = tail call double @llvm.fma.f64(double %289, double %288, double 0x3EF3B2669F02676F), !dbg !358
  %291 = tail call double @llvm.fma.f64(double %290, double %288, double 0x3F1745CBA9AB0956), !dbg !358
  %292 = tail call double @llvm.fma.f64(double %291, double %288, double 0x3F3C71C72D1B5154), !dbg !358
  %293 = tail call double @llvm.fma.f64(double %292, double %288, double 0x3F624924923BE72D), !dbg !358
  %294 = tail call double @llvm.fma.f64(double %293, double %288, double 0x3F8999999999A3C4), !dbg !358
  %295 = tail call double @llvm.fma.f64(double %294, double %288, double 0x3FB5555555555554), !dbg !358
  %296 = fsub double %279, %287, !dbg !358
  %297 = fmul double %296, 2.000000e+00, !dbg !358
  %298 = fneg double %287, !dbg !358
  %299 = tail call double @llvm.fma.f64(double %298, double %279, double %297), !dbg !358
  %300 = fmul double %285, %299, !dbg !358
  %301 = fmul double %288, %295, !dbg !358
  %302 = tail call double @llvm.fma.f64(double %301, double %287, double %300), !dbg !358
  %303 = xor i32 %278, -2147483648, !dbg !358
  %304 = tail call double @llvm.nvvm.lohi.i2d(i32 %303, i32 1127219200) #16, !dbg !358
  %305 = tail call double @llvm.nvvm.lohi.i2d(i32 -2147483648, i32 1127219200) #16, !dbg !358
  %306 = fsub double %304, %305, !dbg !358
  %307 = tail call double @llvm.fma.f64(double %306, double 0x3FE62E42FEFA39EF, double %287), !dbg !358
  %308 = fneg double %306, !dbg !358
  %309 = tail call double @llvm.fma.f64(double %308, double 0x3FE62E42FEFA39EF, double %307), !dbg !358
  %310 = fsub double %309, %287, !dbg !358
  %311 = fsub double %302, %310, !dbg !358
  %312 = tail call double @llvm.fma.f64(double %306, double 0x3C7ABC9E3B39803F, double %311), !dbg !358
  %313 = fadd double %307, %312, !dbg !358
  br label %320, !dbg !358

314:                                              ; preds = %258
  %315 = tail call double @llvm.fma.f64(double %259, double 0x7FF0000000000000, double 0x7FF0000000000000), !dbg !358
  %316 = tail call i32 @llvm.nvvm.d2i.hi(double %259) #16, !dbg !358
  %317 = and i32 %316, 2147483647, !dbg !358
  %318 = icmp eq i32 %317, 0, !dbg !358
  %319 = select i1 %318, double 0xFFF0000000000000, double %315, !dbg !358
  br label %320, !dbg !358

320:                                              ; preds = %265, %314
  %321 = phi double [ %313, %265 ], [ %319, %314 ], !dbg !358
  %322 = and i32 %233, 2, !dbg !356
  %323 = icmp eq i32 %322, 0, !dbg !356
  %324 = icmp eq i32 %235, 0, !dbg !356
  %325 = select i1 %324, double 0x3DE5DB65F9785EBA, double 0xBDA8FF8320FD8164, !dbg !356
  %326 = tail call double @llvm.nvvm.mul.rn.d(double %234, double %234) #16, !dbg !356
  %327 = tail call double @llvm.fma.f64(double %325, double %326, double %240), !dbg !356
  %328 = tail call double @llvm.fma.f64(double %327, double %326, double %242), !dbg !356
  %329 = tail call double @llvm.fma.f64(double %328, double %326, double %244), !dbg !356
  %330 = tail call double @llvm.fma.f64(double %329, double %326, double %246), !dbg !356
  %331 = tail call double @llvm.fma.f64(double %330, double %326, double %248), !dbg !356
  %332 = tail call double @llvm.fma.f64(double %331, double %326, double %250), !dbg !356
  %333 = tail call double @llvm.fma.f64(double %332, double %234, double %234), !dbg !356
  %334 = tail call double @llvm.fma.f64(double %332, double %326, double 1.000000e+00), !dbg !356
  %335 = select i1 %324, double %333, double %334, !dbg !356
  %336 = fsub double 0.000000e+00, %335, !dbg !356
  %337 = select i1 %323, double %335, double %336, !dbg !356
  %338 = fmul contract double %321, -2.000000e+00, !dbg !360
  %339 = tail call noundef double @llvm.sqrt.f64(double %338), !dbg !361
  %340 = fmul contract double %337, %339, !dbg !363
  %341 = fmul contract double %340, 2.000000e+00, !dbg !364
  %342 = fadd contract double %193, %341, !dbg !365
  store double %342, ptr %35, align 8, !dbg !366, !tbaa !53
  br label %343, !dbg !367

343:                                              ; preds = %320, %19
  tail call void @llvm.nvvm.barrier0(), !dbg !368
  br i1 %27, label %344, label %452, !dbg !369

344:                                              ; preds = %343
  %345 = icmp sgt i32 %12, 0, !dbg !370
  br i1 %345, label %346, label %401, !dbg !371

346:                                              ; preds = %344
  %347 = sext i32 %26 to i64
  %348 = getelementptr inbounds double, ptr %0, i64 %347
  %349 = load double, ptr %348, align 8, !tbaa !53
  %350 = fptosi double %349 to i32
  %351 = getelementptr inbounds double, ptr %1, i64 %347
  %352 = load double, ptr %351, align 8, !tbaa !53
  %353 = fptosi double %352 to i32
  %354 = mul nsw i32 %12, %26
  br label %355, !dbg !371

355:                                              ; preds = %346, %355
  %356 = phi i32 [ 0, %346 ], [ %375, %355 ]
  %357 = shl nuw nsw i32 %356, 1, !dbg !372
  %358 = zext nneg i32 %357 to i64, !dbg !373
  %359 = getelementptr inbounds nuw i32, ptr %6, i64 %358, !dbg !373
  %360 = getelementptr inbounds nuw i8, ptr %359, i64 4, !dbg !373
  %361 = load i32, ptr %360, align 4, !dbg !373, !tbaa !22
  %362 = add i32 %361, %350, !dbg !374
  %363 = load i32, ptr %359, align 4, !dbg !375, !tbaa !22
  %364 = add i32 %363, %353, !dbg !376
  %365 = mul nsw i32 %15, %362, !dbg !377
  %366 = add i32 %365, %364, !dbg !378
  %367 = mul i32 %366, %16, !dbg !378
  %368 = add nsw i32 %367, %14, !dbg !379
  %369 = tail call noundef i32 @llvm.abs.i32(i32 %368, i1 false), !dbg !380
  %370 = add nsw i32 %356, %354, !dbg !383
  %371 = sext i32 %370 to i64, !dbg !384
  %372 = getelementptr inbounds i32, ptr %5, i64 %371, !dbg !384
  %373 = icmp slt i32 %369, %13, !dbg !385
  %374 = select i1 %373, i32 %369, i32 0, !dbg !385
  store i32 %374, ptr %372, align 4, !dbg !386, !tbaa !22
  %375 = add nuw nsw i32 %356, 1, !dbg !387
  %376 = icmp eq i32 %375, %12, !dbg !370
  br i1 %376, label %377, label %355, !dbg !371, !llvm.loop !388

377:                                              ; preds = %355
  %378 = mul nsw i32 %12, %26
  br label %379, !dbg !390

379:                                              ; preds = %379, %377
  %380 = phi i32 [ 0, %377 ], [ %399, %379 ]
  %381 = phi double [ 0.000000e+00, %377 ], [ %398, %379 ]
  %382 = add nsw i32 %380, %378, !dbg !392
  %383 = sext i32 %382 to i64, !dbg !393
  %384 = getelementptr inbounds i32, ptr %5, i64 %383, !dbg !393
  %385 = load i32, ptr %384, align 4, !dbg !393, !tbaa !22
  %386 = sext i32 %385 to i64, !dbg !394
  %387 = getelementptr inbounds i8, ptr %8, i64 %386, !dbg !394
  %388 = load i8, ptr %387, align 1, !dbg !394, !tbaa !27
  %389 = zext i8 %388 to i32, !dbg !394
  %390 = add nsw i32 %389, -100, !dbg !395
  %391 = sitofp i32 %390 to double, !dbg !396
  %392 = fmul double %391, %391, !dbg !397
  %393 = add nsw i32 %389, -228, !dbg !400
  %394 = sitofp i32 %393 to double, !dbg !401
  %395 = fmul double %394, %394, !dbg !402
  %396 = fsub contract double %392, %395, !dbg !405
  %397 = fdiv contract double %396, 5.000000e+01, !dbg !406
  %398 = fadd contract double %381, %397, !dbg !407
  %399 = add nuw nsw i32 %380, 1, !dbg !408
  %400 = icmp eq i32 %399, %12, !dbg !409
  br i1 %400, label %401, label %379, !dbg !390, !llvm.loop !410

401:                                              ; preds = %379, %344
  %402 = phi double [ 0.000000e+00, %344 ], [ %398, %379 ], !dbg !412
  %403 = sext i32 %26 to i64, !dbg !413
  %404 = getelementptr inbounds double, ptr %7, i64 %403, !dbg !413
  %405 = sitofp i32 %12 to double, !dbg !414
  %406 = fdiv contract double %402, %405, !dbg !415
  store double %406, ptr %404, align 8, !dbg !416, !tbaa !53
  %407 = getelementptr inbounds double, ptr %10, i64 %403, !dbg !417
  %408 = load double, ptr %407, align 8, !dbg !417, !tbaa !53
  %409 = tail call double @llvm.fma.f64(double %406, double 0x3FF71547652B82FE, double 0x4338000000000000), !dbg !418
  %410 = tail call i32 @llvm.nvvm.d2i.lo(double %409) #16, !dbg !418
  %411 = tail call double @llvm.nvvm.add.rn.d(double %409, double 0xC338000000000000) #16, !dbg !418
  %412 = tail call double @llvm.fma.f64(double %411, double 0xBFE62E42FEFA39EF, double %406), !dbg !418
  %413 = tail call double @llvm.fma.f64(double %411, double 0xBC7ABC9E3B39803F, double %412), !dbg !418
  %414 = tail call double @llvm.fma.f64(double %413, double 0x3E5ADE1569CE2BDF, double 0x3E928AF3FCA213EA), !dbg !418
  %415 = tail call double @llvm.fma.f64(double %414, double %413, double 0x3EC71DEE62401315), !dbg !418
  %416 = tail call double @llvm.fma.f64(double %415, double %413, double 0x3EFA01997C89EB71), !dbg !418
  %417 = tail call double @llvm.fma.f64(double %416, double %413, double 0x3F2A01A014761F65), !dbg !418
  %418 = tail call double @llvm.fma.f64(double %417, double %413, double 0x3F56C16C1852B7AF), !dbg !418
  %419 = tail call double @llvm.fma.f64(double %418, double %413, double 0x3F81111111122322), !dbg !418
  %420 = tail call double @llvm.fma.f64(double %419, double %413, double 0x3FA55555555502A1), !dbg !418
  %421 = tail call double @llvm.fma.f64(double %420, double %413, double 0x3FC5555555555511), !dbg !418
  %422 = tail call double @llvm.fma.f64(double %421, double %413, double 0x3FE000000000000B), !dbg !418
  %423 = tail call double @llvm.fma.f64(double %422, double %413, double 1.000000e+00), !dbg !418
  %424 = tail call double @llvm.fma.f64(double %423, double %413, double 1.000000e+00), !dbg !418
  %425 = tail call i32 @llvm.nvvm.d2i.lo(double %424) #16, !dbg !418
  %426 = tail call i32 @llvm.nvvm.d2i.hi(double %424) #16, !dbg !418
  %427 = shl i32 %410, 20, !dbg !418
  %428 = add i32 %426, %427, !dbg !418
  %429 = tail call double @llvm.nvvm.lohi.i2d(i32 %425, i32 %428) #16, !dbg !418
  %430 = tail call i32 @llvm.nvvm.d2i.hi(double %406) #16, !dbg !418
  %431 = bitcast i32 %430 to float, !dbg !418
  %432 = tail call float @llvm.nvvm.fabs.f32(float %431), !dbg !418
  %433 = fcmp olt float %432, 0x4010C46560000000, !dbg !418
  br i1 %433, label %449, label %434, !dbg !418

434:                                              ; preds = %401
  %435 = fcmp olt double %406, 0.000000e+00, !dbg !418
  %436 = fadd double %406, 0x7FF0000000000000, !dbg !418
  %437 = select i1 %435, double 0.000000e+00, double %436, !dbg !418
  %438 = fcmp olt float %432, 0x4010E90000000000, !dbg !418
  br i1 %438, label %439, label %449, !dbg !418

439:                                              ; preds = %434
  %440 = sdiv i32 %410, 2, !dbg !418
  %441 = shl i32 %440, 20, !dbg !418
  %442 = add i32 %426, %441, !dbg !418
  %443 = tail call double @llvm.nvvm.lohi.i2d(i32 %425, i32 %442) #16, !dbg !418
  %444 = sub nsw i32 %410, %440, !dbg !418
  %445 = shl i32 %444, 20, !dbg !418
  %446 = add nsw i32 %445, 1072693248, !dbg !418
  %447 = tail call double @llvm.nvvm.lohi.i2d(i32 0, i32 %446) #16, !dbg !418
  %448 = fmul double %447, %443, !dbg !418
  br label %449, !dbg !418

449:                                              ; preds = %401, %434, %439
  %450 = phi double [ %429, %401 ], [ %448, %439 ], [ %437, %434 ], !dbg !418
  %451 = fmul contract double %408, %450, !dbg !420
  store double %451, ptr %407, align 8, !dbg !421, !tbaa !53
  br label %452, !dbg !422

452:                                              ; preds = %449, %343
  %453 = zext nneg i32 %25 to i64, !dbg !423
  %454 = getelementptr inbounds nuw [512 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr), i64 0, i64 %453, !dbg !423
  store double 0.000000e+00, ptr %454, align 8, !dbg !424, !tbaa !53
  tail call void @llvm.nvvm.barrier0(), !dbg !425
  br i1 %27, label %455, label %459, !dbg !426

455:                                              ; preds = %452
  %456 = sext i32 %26 to i64
  %457 = getelementptr inbounds double, ptr %10, i64 %456
  %458 = load double, ptr %457, align 8, !dbg !427, !tbaa !53
  store double %458, ptr %454, align 8, !dbg !428, !tbaa !53
  br label %459, !dbg !429

459:                                              ; preds = %455, %452
  tail call void @llvm.nvvm.barrier0(), !dbg !430
  %460 = icmp samesign ult i32 %23, 2, !dbg !431
  br i1 %460, label %461, label %463, !dbg !432

461:                                              ; preds = %474, %459
  %462 = icmp eq i32 %25, 0, !dbg !433
  br i1 %462, label %476, label %480, !dbg !433

463:                                              ; preds = %459, %474
  %464 = phi i32 [ %465, %474 ], [ %23, %459 ]
  %465 = lshr i32 %464, 1, !dbg !434
  %466 = icmp samesign ult i32 %25, %465, !dbg !435
  br i1 %466, label %467, label %474, !dbg !435

467:                                              ; preds = %463
  %468 = add nuw nsw i32 %465, %25
  %469 = zext nneg i32 %468 to i64
  %470 = getelementptr inbounds nuw [512 x double], ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr), i64 0, i64 %469
  %471 = load double, ptr %470, align 8, !dbg !436, !tbaa !53
  %472 = load double, ptr %454, align 8, !dbg !437, !tbaa !53
  %473 = fadd contract double %471, %472, !dbg !437
  store double %473, ptr %454, align 8, !dbg !437, !tbaa !53
  br label %474, !dbg !438

474:                                              ; preds = %467, %463
  tail call void @llvm.nvvm.barrier0(), !dbg !439
  %475 = icmp samesign ult i32 %464, 4, !dbg !431
  br i1 %475, label %461, label %463, !dbg !432, !llvm.loop !440

476:                                              ; preds = %461
  %477 = zext nneg i32 %22 to i64
  %478 = getelementptr inbounds nuw double, ptr %18, i64 %477
  %479 = load double, ptr addrspacecast (ptr addrspace(3) @_ZZ17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_E6buffer to ptr), align 8, !dbg !442, !tbaa !53
  store double %479, ptr %478, align 8, !dbg !443, !tbaa !53
  br label %480, !dbg !444

480:                                              ; preds = %476, %461
  tail call void @llvm.nvvm.barrier0(), !dbg !445
  ret void, !dbg !446
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.fabs.f64(double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.lo(double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.hi(double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.mul.rn.d(double, double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.rn(double) #11

; Function Attrs: noinline nounwind memory(argmem: write)
define internal fastcc double @__internal_trig_reduction_slowpathd(double %0, ptr nonnull writeonly captures(none) %1) unnamed_addr #12 {
  %3 = alloca [5 x i64], align 8
  %4 = tail call i32 @llvm.nvvm.d2i.hi(double %0) #16
  %5 = and i32 %4, -2147483648
  %6 = lshr i32 %4, 20
  %7 = and i32 %6, 2047
  %8 = icmp eq i32 %7, 2047
  br i1 %8, label %106, label %9

9:                                                ; preds = %2
  %10 = add nsw i32 %7, -1024
  %11 = bitcast double %0 to i64
  %12 = shl i64 %11, 11
  %13 = or i64 %12, -9223372036854775808
  %14 = lshr i32 %10, 6
  %15 = sub nsw i32 15, %14
  %16 = sub nsw i32 19, %14
  %17 = icmp ult i32 %10, 128
  %18 = select i1 %17, i32 18, i32 %16
  %19 = icmp slt i32 %15, %18
  br i1 %19, label %20, label %34

20:                                               ; preds = %9, %20
  %21 = phi i32 [ %32, %20 ], [ %15, %9 ]
  %22 = phi i64 [ %28, %20 ], [ 0, %9 ]
  %23 = sext i32 %21 to i64
  %24 = getelementptr inbounds [18 x i64], ptr addrspace(1) @__cudart_i2opi_d, i64 0, i64 %23
  %25 = load i64, ptr addrspace(1) %24, align 8
  %26 = tail call { i64, i64 } asm "{\0A\09.reg .u32 r0, r1, r2, r3, alo, ahi, blo, bhi, clo, chi;\0A\09mov.b64         {alo,ahi}, $2;    \0A\09mov.b64         {blo,bhi}, $3;    \0A\09mov.b64         {clo,chi}, $4;    \0A\09mad.lo.cc.u32   r0, alo, blo, clo;\0A\09madc.hi.cc.u32  r1, alo, blo, chi;\0A\09madc.hi.u32     r2, alo, bhi,   0;\0A\09mad.lo.cc.u32   r1, alo, bhi,  r1;\0A\09madc.hi.cc.u32  r2, ahi, blo,  r2;\0A\09madc.hi.u32     r3, ahi, bhi,   0;\0A\09mad.lo.cc.u32   r1, ahi, blo,  r1;\0A\09madc.lo.cc.u32  r2, ahi, bhi,  r2;\0A\09addc.u32        r3,  r3,   0;     \0A\09mov.b64         $0, {r0,r1};      \0A\09mov.b64         $1, {r2,r3};      \0A\09}", "=l,=l,l,l,l"(i64 %25, i64 %13, i64 %22) #17, !srcloc !447
  %27 = extractvalue { i64, i64 } %26, 0
  %28 = extractvalue { i64, i64 } %26, 1
  %29 = sub nsw i32 %21, %15
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds [5 x i64], ptr %3, i64 0, i64 %30
  store i64 %27, ptr %31, align 8
  %32 = add nsw i32 %21, 1
  %33 = icmp eq i32 %32, %18
  br i1 %33, label %34, label %20, !llvm.loop !448

34:                                               ; preds = %20, %9
  %35 = phi i64 [ 0, %9 ], [ %28, %20 ]
  %36 = phi i32 [ %15, %9 ], [ %18, %20 ]
  %37 = sub nsw i32 %36, %15
  %38 = sext i32 %37 to i64
  %39 = getelementptr inbounds [5 x i64], ptr %3, i64 0, i64 %38
  store i64 %35, ptr %39, align 8
  %40 = and i32 %6, 63
  %41 = getelementptr inbounds nuw i8, ptr %3, i64 16
  %42 = load i64, ptr %41, align 8
  %43 = getelementptr inbounds nuw i8, ptr %3, i64 24
  %44 = load i64, ptr %43, align 8
  %45 = icmp eq i32 %40, 0
  br i1 %45, label %58, label %46

46:                                               ; preds = %34
  %47 = sub nuw nsw i32 64, %40
  %48 = zext nneg i32 %40 to i64
  %49 = shl i64 %44, %48
  %50 = zext nneg i32 %47 to i64
  %51 = lshr i64 %42, %50
  %52 = or i64 %49, %51
  %53 = shl i64 %42, %48
  %54 = getelementptr inbounds nuw i8, ptr %3, i64 8
  %55 = load i64, ptr %54, align 8
  %56 = lshr i64 %55, %50
  %57 = or i64 %56, %53
  br label %58

58:                                               ; preds = %46, %34
  %59 = phi i64 [ %52, %46 ], [ %44, %34 ]
  %60 = phi i64 [ %57, %46 ], [ %42, %34 ]
  %61 = lshr i64 %59, 62
  %62 = trunc nuw nsw i64 %61 to i32
  %63 = tail call i64 @llvm.fshl.i64(i64 %59, i64 %60, i64 2)
  %64 = shl i64 %60, 2
  %65 = lshr i64 %63, 63
  %66 = trunc nuw nsw i64 %65 to i32
  %67 = add nuw nsw i32 %66, %62
  %68 = icmp eq i32 %5, 0
  %69 = sub nsw i32 0, %67
  %70 = select i1 %68, i32 %67, i32 %69
  store i32 %70, ptr %1, align 4
  %71 = icmp sgt i64 %63, -1
  br i1 %71, label %77, label %72

72:                                               ; preds = %58
  %73 = xor i32 %5, -2147483648
  %74 = tail call { i64, i64 } asm "{\0A\09.reg .u32 r0, r1, r2, r3, a0, a1, a2, a3, b0, b1, b2, b3;\0A\09mov.b64         {a0,a1}, $2;\0A\09mov.b64         {a2,a3}, $3;\0A\09mov.b64         {b0,b1}, $4;\0A\09mov.b64         {b2,b3}, $5;\0A\09sub.cc.u32      r0, a0, b0; \0A\09subc.cc.u32     r1, a1, b1; \0A\09subc.cc.u32     r2, a2, b2; \0A\09subc.u32        r3, a3, b3; \0A\09mov.b64         $0, {r0,r1};\0A\09mov.b64         $1, {r2,r3};\0A\09}", "=l,=l,l,l,l,l"(i64 0, i64 0, i64 %64, i64 %63) #17, !srcloc !450
  %75 = extractvalue { i64, i64 } %74, 0
  %76 = extractvalue { i64, i64 } %74, 1
  br label %77

77:                                               ; preds = %72, %58
  %78 = phi i64 [ %76, %72 ], [ %63, %58 ]
  %79 = phi i64 [ %75, %72 ], [ %64, %58 ]
  %80 = phi i32 [ %73, %72 ], [ %5, %58 ]
  %81 = tail call range(i64 0, 65) i64 @llvm.ctlz.i64(i64 %78, i1 false)
  %82 = freeze i64 %79
  %83 = tail call i64 @llvm.fshl.i64(i64 %78, i64 %82, i64 %81)
  %84 = tail call { i64, i64 } asm "{\0A\09.reg .u32 r0, r1, r2, r3, alo, ahi, blo, bhi;\0A\09mov.b64         {alo,ahi}, $2;   \0A\09mov.b64         {blo,bhi}, $3;   \0A\09mul.lo.u32      r0, alo, blo;    \0A\09mul.hi.u32      r1, alo, blo;    \0A\09mad.lo.cc.u32   r1, alo, bhi, r1;\0A\09madc.hi.u32     r2, alo, bhi,  0;\0A\09mad.lo.cc.u32   r1, ahi, blo, r1;\0A\09madc.hi.cc.u32  r2, ahi, blo, r2;\0A\09madc.hi.u32     r3, ahi, bhi,  0;\0A\09mad.lo.cc.u32   r2, ahi, bhi, r2;\0A\09addc.u32        r3, r3,  0;      \0A\09mov.b64         $0, {r0,r1};     \0A\09mov.b64         $1, {r2,r3};     \0A\09}", "=l,=l,l,l"(i64 %83, i64 -3958705157555305931) #17, !srcloc !451
  %85 = extractvalue { i64, i64 } %84, 1
  %86 = icmp sgt i64 %85, 0
  br i1 %86, label %87, label %92

87:                                               ; preds = %77
  %88 = add nuw nsw i64 %81, 1
  %89 = extractvalue { i64, i64 } %84, 0
  %90 = tail call { i64, i64 } asm "{\0A\09.reg .u32 r0, r1, r2, r3, a0, a1, a2, a3, b0, b1, b2, b3;\0A\09mov.b64         {a0,a1}, $2;\0A\09mov.b64         {a2,a3}, $3;\0A\09mov.b64         {b0,b1}, $4;\0A\09mov.b64         {b2,b3}, $5;\0A\09add.cc.u32      r0, a0, b0; \0A\09addc.cc.u32     r1, a1, b1; \0A\09addc.cc.u32     r2, a2, b2; \0A\09addc.u32        r3, a3, b3; \0A\09mov.b64         $0, {r0,r1};\0A\09mov.b64         $1, {r2,r3};\0A\09}", "=l,=l,l,l,l,l"(i64 %89, i64 %85, i64 %89, i64 %85) #17, !srcloc !452
  %91 = extractvalue { i64, i64 } %90, 1
  br label %92

92:                                               ; preds = %87, %77
  %93 = phi i64 [ %91, %87 ], [ %85, %77 ]
  %94 = phi i64 [ %88, %87 ], [ %81, %77 ]
  %95 = zext i32 %80 to i64
  %96 = shl nuw i64 %95, 32
  %97 = add i64 %93, 1
  %98 = lshr i64 %97, 10
  %99 = add nuw nsw i64 %98, 1
  %100 = lshr i64 %99, 1
  %101 = shl nuw nsw i64 %94, 52
  %102 = sub nsw i64 %100, %101
  %103 = add nsw i64 %102, 4602678819172646912
  %104 = or i64 %103, %96
  %105 = bitcast i64 %104 to double
  br label %106

106:                                              ; preds = %2, %92
  %107 = phi double [ %105, %92 ], [ %0, %2 ]
  ret double %107
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.lohi.i2d(i32, i32) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.ctlz.i64(i64, i1 immarg) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind willreturn memory(none)
declare double @llvm.nvvm.rcp.approx.ftz.d(double) #13

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.add.rn.d(double, double) #11

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #11

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.abs.i32(i32, i1 immarg) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.ceil.f64(double) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.sqrt.f64(double) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.fma.f64(double, double, double) #14

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #14

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.start.p0(i64 immarg, ptr captures(none)) #15

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(argmem: readwrite)
declare void @llvm.lifetime.end.p0(i64 immarg, ptr captures(none)) #15

attributes #0 = { nofree norecurse nosync nounwind memory(argmem: read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { mustprogress nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #2 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #3 = { nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #4 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #5 = { mustprogress nofree norecurse nosync nounwind willreturn memory(argmem: read) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #6 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #7 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #8 = { convergent nocallback nounwind }
attributes #9 = { nofree norecurse nosync nounwind memory(argmem: readwrite) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #10 = { convergent norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #11 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #12 = { noinline nounwind memory(argmem: write) "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #13 = { mustprogress nocallback nofree nosync nounwind willreturn memory(none) }
attributes #14 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #15 = { nocallback nofree nosync nounwind willreturn memory(argmem: readwrite) }
attributes #16 = { nounwind }
attributes #17 = { nounwind memory(none) }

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
!7 = !DIFile(filename: "ex_particle_CUDA_float_seq.cu", directory: "/home/john/nvidia/rodinia/cuda/particlefilter")
!8 = !{ptr @_Z17find_index_kernelPdS_S_S_S_S_S_i}
!9 = !{ptr @_Z24normalize_weights_kernelPdiS_S_S_Pi}
!10 = !{ptr @_Z10sum_kernelPdi}
!11 = !{ptr @_Z17likelihood_kernelPdS_S_S_S_PiS0_S_PhS_S_iiiiiiS0_S_}
!12 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!13 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!14 = !{i32 2, i32 0}
!15 = distinct !DISubprogram(name: "calcLikelihoodSum", scope: !7, file: !7, line: 85, type: !16, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!16 = !DISubroutineType(types: !17)
!17 = !{}
!18 = !DILocation(line: 88, column: 19, scope: !15)
!19 = !DILocation(line: 88, column: 5, scope: !15)
!20 = !DILocation(line: 89, column: 63, scope: !15)
!21 = !DILocation(line: 89, column: 43, scope: !15)
!22 = !{!23, !23, i64 0}
!23 = !{!"int", !24, i64 0}
!24 = !{!"omnipotent char", !25, i64 0}
!25 = !{!"Simple C++ TBAA"}
!26 = !DILocation(line: 89, column: 41, scope: !15)
!27 = !{!24, !24, i64 0}
!28 = !DILocation(line: 89, column: 69, scope: !15)
!29 = !DILocation(line: 89, column: 40, scope: !15)
!30 = !DILocation(line: 236, column: 54, scope: !31, inlinedAt: !33)
!31 = distinct !DISubprogram(name: "powi", scope: !32, file: !32, line: 236, type: !16, scopeLine: 236, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!32 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!33 = distinct !DILocation(line: 168, column: 10, scope: !34, inlinedAt: !36)
!34 = distinct !DISubprogram(name: "pow", scope: !35, file: !35, line: 167, type: !16, scopeLine: 167, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!35 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!36 = distinct !DILocation(line: 89, column: 27, scope: !15)
!37 = !DILocation(line: 89, column: 124, scope: !15)
!38 = !DILocation(line: 89, column: 95, scope: !15)
!39 = !DILocation(line: 236, column: 54, scope: !31, inlinedAt: !40)
!40 = distinct !DILocation(line: 168, column: 10, scope: !34, inlinedAt: !41)
!41 = distinct !DILocation(line: 89, column: 82, scope: !15)
!42 = !DILocation(line: 89, column: 80, scope: !15)
!43 = !DILocation(line: 89, column: 136, scope: !15)
!44 = !DILocation(line: 89, column: 23, scope: !15)
!45 = !DILocation(line: 88, column: 31, scope: !15)
!46 = distinct !{!46, !19, !47, !48}
!47 = !DILocation(line: 89, column: 138, scope: !15)
!48 = !{!"llvm.loop.mustprogress"}
!49 = !DILocation(line: 0, scope: !15)
!50 = !DILocation(line: 90, column: 5, scope: !15)
!51 = distinct !DISubprogram(name: "cdfCalc", scope: !7, file: !7, line: 100, type: !16, scopeLine: 100, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!52 = !DILocation(line: 102, column: 14, scope: !51)
!53 = !{!54, !54, i64 0}
!54 = !{!"double", !24, i64 0}
!55 = !DILocation(line: 102, column: 12, scope: !51)
!56 = !DILocation(line: 103, column: 19, scope: !51)
!57 = !DILocation(line: 103, column: 5, scope: !51)
!58 = !DILocation(line: 104, column: 31, scope: !51)
!59 = !DILocation(line: 104, column: 18, scope: !51)
!60 = !DILocation(line: 104, column: 29, scope: !51)
!61 = !DILocation(line: 104, column: 16, scope: !51)
!62 = !DILocation(line: 103, column: 34, scope: !51)
!63 = distinct !{!63, !57, !64, !48}
!64 = !DILocation(line: 105, column: 5, scope: !51)
!65 = distinct !{!65, !66}
!66 = !{!"llvm.loop.unroll.disable"}
!67 = !DILocation(line: 106, column: 1, scope: !51)
!68 = distinct !DISubprogram(name: "d_randu", scope: !7, file: !7, line: 113, type: !16, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!69 = !DILocation(line: 118, column: 19, scope: !68)
!70 = !DILocation(line: 118, column: 17, scope: !68)
!71 = !DILocation(line: 118, column: 31, scope: !68)
!72 = !DILocation(line: 119, column: 23, scope: !68)
!73 = !DILocation(line: 119, column: 17, scope: !68)
!74 = !DILocation(line: 121, column: 17, scope: !68)
!75 = !DILocation(line: 121, column: 29, scope: !68)
!76 = !DILocation(line: 61, column: 45, scope: !77, inlinedAt: !78)
!77 = distinct !DISubprogram(name: "fabs", scope: !32, file: !32, line: 61, type: !16, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!78 = distinct !DILocation(line: 121, column: 12, scope: !68)
!79 = !DILocation(line: 121, column: 5, scope: !68)
!80 = distinct !DISubprogram(name: "d_randn", scope: !7, file: !7, line: 164, type: !16, scopeLine: 164, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!81 = !DILocation(line: 118, column: 19, scope: !68, inlinedAt: !82)
!82 = distinct !DILocation(line: 167, column: 16, scope: !80)
!83 = !DILocation(line: 118, column: 17, scope: !68, inlinedAt: !82)
!84 = !DILocation(line: 118, column: 31, scope: !68, inlinedAt: !82)
!85 = !DILocation(line: 119, column: 23, scope: !68, inlinedAt: !82)
!86 = !DILocation(line: 121, column: 17, scope: !68, inlinedAt: !82)
!87 = !DILocation(line: 121, column: 29, scope: !68, inlinedAt: !82)
!88 = !DILocation(line: 61, column: 45, scope: !77, inlinedAt: !89)
!89 = distinct !DILocation(line: 121, column: 12, scope: !68, inlinedAt: !82)
!90 = !DILocation(line: 118, column: 17, scope: !68, inlinedAt: !91)
!91 = distinct !DILocation(line: 168, column: 16, scope: !80)
!92 = !DILocation(line: 118, column: 31, scope: !68, inlinedAt: !91)
!93 = !DILocation(line: 119, column: 23, scope: !68, inlinedAt: !91)
!94 = !DILocation(line: 119, column: 17, scope: !68, inlinedAt: !91)
!95 = !DILocation(line: 121, column: 17, scope: !68, inlinedAt: !91)
!96 = !DILocation(line: 121, column: 29, scope: !68, inlinedAt: !91)
!97 = !DILocation(line: 61, column: 45, scope: !77, inlinedAt: !98)
!98 = distinct !DILocation(line: 121, column: 12, scope: !68, inlinedAt: !91)
!99 = !DILocation(line: 169, column: 32, scope: !80)
!100 = !DILocation(line: 86, column: 44, scope: !101, inlinedAt: !102)
!101 = distinct !DISubprogram(name: "cos", scope: !32, file: !32, line: 86, type: !16, scopeLine: 86, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!102 = distinct !DILocation(line: 169, column: 21, scope: !80)
!103 = !DILocation(line: 175, column: 44, scope: !104, inlinedAt: !105)
!104 = distinct !DISubprogram(name: "log", scope: !32, file: !32, line: 175, type: !16, scopeLine: 175, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!105 = distinct !DILocation(line: 170, column: 22, scope: !80)
!106 = !DILocation(line: 170, column: 20, scope: !80)
!107 = !DILocation(line: 317, column: 45, scope: !108, inlinedAt: !109)
!108 = distinct !DISubprogram(name: "sqrt", scope: !32, file: !32, line: 317, type: !16, scopeLine: 317, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!109 = distinct !DILocation(line: 171, column: 12, scope: !80)
!110 = !DILocation(line: 171, column: 21, scope: !80)
!111 = !DILocation(line: 171, column: 5, scope: !80)
!112 = distinct !DISubprogram(name: "updateWeights", scope: !7, file: !7, line: 181, type: !16, scopeLine: 181, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!113 = !DILocation(line: 184, column: 19, scope: !112)
!114 = !DILocation(line: 184, column: 5, scope: !112)
!115 = !DILocation(line: 185, column: 22, scope: !112)
!116 = !DILocation(line: 185, column: 39, scope: !112)
!117 = !DILocation(line: 108, column: 44, scope: !118, inlinedAt: !119)
!118 = distinct !DISubprogram(name: "exp", scope: !32, file: !32, line: 108, type: !16, scopeLine: 108, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!119 = distinct !DILocation(line: 185, column: 35, scope: !112)
!120 = !DILocation(line: 185, column: 33, scope: !112)
!121 = !DILocation(line: 185, column: 20, scope: !112)
!122 = !DILocation(line: 186, column: 13, scope: !112)
!123 = !DILocation(line: 184, column: 34, scope: !112)
!124 = distinct !{!124, !114, !125, !48}
!125 = !DILocation(line: 187, column: 5, scope: !112)
!126 = !DILocation(line: 0, scope: !112)
!127 = !DILocation(line: 188, column: 5, scope: !112)
!128 = distinct !DISubprogram(name: "findIndexBin", scope: !7, file: !7, line: 191, type: !16, scopeLine: 191, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!129 = !DILocation(line: 192, column: 18, scope: !128)
!130 = !DILocation(line: 196, column: 47, scope: !128)
!131 = !DILocation(line: 196, column: 61, scope: !128)
!132 = !DILocation(line: 196, column: 34, scope: !128)
!133 = !DILocation(line: 197, column: 13, scope: !128)
!134 = !DILocation(line: 197, column: 30, scope: !128)
!135 = !DILocation(line: 198, column: 29, scope: !128)
!136 = !DILocation(line: 200, column: 22, scope: !128)
!137 = !DILocation(line: 200, column: 43, scope: !128)
!138 = !DILocation(line: 202, column: 43, scope: !128)
!139 = !DILocation(line: 0, scope: !128)
!140 = !DILocation(line: 203, column: 24, scope: !128)
!141 = !DILocation(line: 203, column: 41, scope: !128)
!142 = !DILocation(line: 203, column: 50, scope: !128)
!143 = !DILocation(line: 204, column: 32, scope: !128)
!144 = !DILocation(line: 203, column: 17, scope: !128)
!145 = distinct !{!145, !144, !143, !48}
!146 = !DILocation(line: 205, column: 28, scope: !128)
!147 = !DILocation(line: 206, column: 17, scope: !128)
!148 = !DILocation(line: 209, column: 30, scope: !128)
!149 = !DILocation(line: 195, column: 21, scope: !128)
!150 = !DILocation(line: 195, column: 5, scope: !128)
!151 = distinct !{!151, !150, !152, !48}
!152 = !DILocation(line: 213, column: 5, scope: !128)
!153 = !DILocation(line: 215, column: 1, scope: !128)
!154 = distinct !DISubprogram(name: "dev_round_double", scope: !7, file: !7, line: 221, type: !16, scopeLine: 221, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!155 = !DILocation(line: 222, column: 26, scope: !154)
!156 = !DILocation(line: 223, column: 17, scope: !154)
!157 = !DILocation(line: 227, column: 1, scope: !154)
!158 = distinct !DISubprogram(name: "find_index_kernel", scope: !7, file: !7, line: 240, type: !16, scopeLine: 240, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!159 = !DILocation(line: 66, column: 3, scope: !160, inlinedAt: !162)
!160 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !161, file: !161, line: 66, type: !16, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!161 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!162 = distinct !DILocation(line: 241, column: 20, scope: !158)
!163 = !DILocation(line: 79, column: 3, scope: !164, inlinedAt: !165)
!164 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !161, file: !161, line: 79, type: !16, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!165 = distinct !DILocation(line: 242, column: 13, scope: !158)
!166 = !DILocation(line: 242, column: 24, scope: !158)
!167 = !DILocation(line: 53, column: 3, scope: !168, inlinedAt: !169)
!168 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !161, file: !161, line: 53, type: !16, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!169 = distinct !DILocation(line: 242, column: 37, scope: !158)
!170 = !DILocation(line: 242, column: 35, scope: !158)
!171 = !DILocation(line: 244, column: 11, scope: !158)
!172 = !DILocation(line: 249, column: 23, scope: !158)
!173 = !DILocation(line: 249, column: 9, scope: !158)
!174 = !DILocation(line: 250, column: 17, scope: !158)
!175 = !DILocation(line: 250, column: 24, scope: !158)
!176 = !DILocation(line: 249, column: 38, scope: !158)
!177 = distinct !{!177, !173, !178, !48}
!178 = !DILocation(line: 254, column: 9, scope: !158)
!179 = !DILocation(line: 0, scope: !158)
!180 = !DILocation(line: 255, column: 19, scope: !158)
!181 = !DILocation(line: 259, column: 17, scope: !158)
!182 = !DILocation(line: 259, column: 9, scope: !158)
!183 = !DILocation(line: 259, column: 15, scope: !158)
!184 = !DILocation(line: 260, column: 17, scope: !158)
!185 = !DILocation(line: 260, column: 9, scope: !158)
!186 = !DILocation(line: 260, column: 15, scope: !158)
!187 = !DILocation(line: 264, column: 5, scope: !158)
!188 = !DILocation(line: 265, column: 5, scope: !158)
!189 = !DILocation(line: 266, column: 1, scope: !158)
!190 = distinct !DISubprogram(name: "normalize_weights_kernel", scope: !7, file: !7, line: 268, type: !16, scopeLine: 268, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!191 = !DILocation(line: 66, column: 3, scope: !160, inlinedAt: !192)
!192 = distinct !DILocation(line: 269, column: 20, scope: !190)
!193 = !DILocation(line: 79, column: 3, scope: !164, inlinedAt: !194)
!194 = distinct !DILocation(line: 270, column: 13, scope: !190)
!195 = !DILocation(line: 270, column: 24, scope: !190)
!196 = !DILocation(line: 53, column: 3, scope: !168, inlinedAt: !197)
!197 = distinct !DILocation(line: 270, column: 37, scope: !190)
!198 = !DILocation(line: 270, column: 35, scope: !190)
!199 = !DILocation(line: 273, column: 10, scope: !190)
!200 = !DILocation(line: 274, column: 22, scope: !190)
!201 = !DILocation(line: 274, column: 20, scope: !190)
!202 = !DILocation(line: 274, column: 9, scope: !190)
!203 = !DILocation(line: 276, column: 5, scope: !190)
!204 = !DILocation(line: 278, column: 11, scope: !190)
!205 = !DILocation(line: 279, column: 22, scope: !190)
!206 = !DILocation(line: 279, column: 35, scope: !190)
!207 = !DILocation(line: 279, column: 33, scope: !190)
!208 = !DILocation(line: 279, column: 20, scope: !190)
!209 = !DILocation(line: 280, column: 5, scope: !190)
!210 = !DILocation(line: 282, column: 5, scope: !190)
!211 = !DILocation(line: 284, column: 11, scope: !190)
!212 = !DILocation(line: 102, column: 14, scope: !51, inlinedAt: !213)
!213 = distinct !DILocation(line: 285, column: 9, scope: !190)
!214 = !DILocation(line: 102, column: 12, scope: !51, inlinedAt: !213)
!215 = !DILocation(line: 103, column: 19, scope: !51, inlinedAt: !213)
!216 = !DILocation(line: 103, column: 5, scope: !51, inlinedAt: !213)
!217 = !DILocation(line: 104, column: 31, scope: !51, inlinedAt: !213)
!218 = !DILocation(line: 104, column: 18, scope: !51, inlinedAt: !213)
!219 = !DILocation(line: 104, column: 29, scope: !51, inlinedAt: !213)
!220 = !DILocation(line: 104, column: 16, scope: !51, inlinedAt: !213)
!221 = !DILocation(line: 103, column: 34, scope: !51, inlinedAt: !213)
!222 = distinct !{!222, !216, !223, !48}
!223 = !DILocation(line: 105, column: 5, scope: !51, inlinedAt: !213)
!224 = distinct !{!224, !66}
!225 = !DILocation(line: 286, column: 31, scope: !190)
!226 = !DILocation(line: 286, column: 19, scope: !190)
!227 = !DILocation(line: 118, column: 19, scope: !68, inlinedAt: !228)
!228 = distinct !DILocation(line: 286, column: 48, scope: !190)
!229 = !DILocation(line: 118, column: 17, scope: !68, inlinedAt: !228)
!230 = !DILocation(line: 118, column: 31, scope: !68, inlinedAt: !228)
!231 = !DILocation(line: 119, column: 23, scope: !68, inlinedAt: !228)
!232 = !DILocation(line: 119, column: 17, scope: !68, inlinedAt: !228)
!233 = !DILocation(line: 121, column: 17, scope: !68, inlinedAt: !228)
!234 = !DILocation(line: 121, column: 29, scope: !68, inlinedAt: !228)
!235 = !DILocation(line: 61, column: 45, scope: !77, inlinedAt: !236)
!236 = distinct !DILocation(line: 121, column: 12, scope: !68, inlinedAt: !228)
!237 = !DILocation(line: 286, column: 46, scope: !190)
!238 = !DILocation(line: 286, column: 14, scope: !190)
!239 = !DILocation(line: 287, column: 5, scope: !190)
!240 = !DILocation(line: 289, column: 5, scope: !190)
!241 = !DILocation(line: 291, column: 10, scope: !190)
!242 = !DILocation(line: 292, column: 14, scope: !190)
!243 = !DILocation(line: 292, column: 12, scope: !190)
!244 = !DILocation(line: 292, column: 9, scope: !190)
!245 = !DILocation(line: 294, column: 5, scope: !190)
!246 = !DILocation(line: 296, column: 11, scope: !190)
!247 = !DILocation(line: 297, column: 16, scope: !190)
!248 = !DILocation(line: 297, column: 21, scope: !190)
!249 = !DILocation(line: 297, column: 35, scope: !190)
!250 = !DILocation(line: 297, column: 23, scope: !190)
!251 = !DILocation(line: 297, column: 19, scope: !190)
!252 = !DILocation(line: 297, column: 9, scope: !190)
!253 = !DILocation(line: 297, column: 14, scope: !190)
!254 = !DILocation(line: 298, column: 5, scope: !190)
!255 = !DILocation(line: 299, column: 1, scope: !190)
!256 = distinct !DISubprogram(name: "sum_kernel", scope: !7, file: !7, line: 301, type: !16, scopeLine: 301, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!257 = !DILocation(line: 66, column: 3, scope: !160, inlinedAt: !258)
!258 = distinct !DILocation(line: 302, column: 20, scope: !256)
!259 = !DILocation(line: 79, column: 3, scope: !164, inlinedAt: !260)
!260 = distinct !DILocation(line: 303, column: 13, scope: !256)
!261 = !DILocation(line: 303, column: 24, scope: !256)
!262 = !DILocation(line: 53, column: 3, scope: !168, inlinedAt: !263)
!263 = distinct !DILocation(line: 303, column: 37, scope: !256)
!264 = !DILocation(line: 305, column: 11, scope: !256)
!265 = !DILocation(line: 308, column: 40, scope: !256)
!266 = !DILocation(line: 308, column: 51, scope: !256)
!267 = !DILocation(line: 78, column: 45, scope: !268, inlinedAt: !269)
!268 = distinct !DISubprogram(name: "ceil", scope: !32, file: !32, line: 78, type: !16, scopeLine: 78, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!269 = distinct !DILocation(line: 308, column: 26, scope: !256)
!270 = !DILocation(line: 308, column: 26, scope: !256)
!271 = !DILocation(line: 309, column: 23, scope: !256)
!272 = !DILocation(line: 309, column: 9, scope: !256)
!273 = !DILocation(line: 310, column: 20, scope: !256)
!274 = !DILocation(line: 310, column: 17, scope: !256)
!275 = !DILocation(line: 309, column: 38, scope: !256)
!276 = distinct !{!276, !272, !277, !48}
!277 = !DILocation(line: 311, column: 9, scope: !256)
!278 = distinct !{!278, !66}
!279 = !DILocation(line: 0, scope: !256)
!280 = !DILocation(line: 312, column: 25, scope: !256)
!281 = !DILocation(line: 313, column: 5, scope: !256)
!282 = !DILocation(line: 314, column: 1, scope: !256)
!283 = distinct !DISubprogram(name: "likelihood_kernel", scope: !7, file: !7, line: 334, type: !16, scopeLine: 334, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!284 = !DILocation(line: 66, column: 3, scope: !160, inlinedAt: !285)
!285 = distinct !DILocation(line: 335, column: 20, scope: !283)
!286 = !DILocation(line: 79, column: 3, scope: !164, inlinedAt: !287)
!287 = distinct !DILocation(line: 336, column: 13, scope: !283)
!288 = !DILocation(line: 336, column: 24, scope: !283)
!289 = !DILocation(line: 53, column: 3, scope: !168, inlinedAt: !290)
!290 = distinct !DILocation(line: 336, column: 37, scope: !283)
!291 = !DILocation(line: 336, column: 35, scope: !283)
!292 = !DILocation(line: 341, column: 11, scope: !283)
!293 = !DILocation(line: 342, column: 21, scope: !283)
!294 = !DILocation(line: 342, column: 9, scope: !283)
!295 = !DILocation(line: 342, column: 19, scope: !283)
!296 = !DILocation(line: 343, column: 21, scope: !283)
!297 = !DILocation(line: 343, column: 9, scope: !283)
!298 = !DILocation(line: 343, column: 19, scope: !283)
!299 = !DILocation(line: 345, column: 36, scope: !283)
!300 = !DILocation(line: 345, column: 24, scope: !283)
!301 = !DILocation(line: 345, column: 9, scope: !283)
!302 = !DILocation(line: 345, column: 20, scope: !283)
!303 = !DILocation(line: 347, column: 21, scope: !283)
!304 = !DILocation(line: 347, column: 31, scope: !283)
!305 = !DILocation(line: 118, column: 19, scope: !68, inlinedAt: !306)
!306 = distinct !DILocation(line: 167, column: 16, scope: !80, inlinedAt: !307)
!307 = distinct !DILocation(line: 347, column: 45, scope: !283)
!308 = !DILocation(line: 118, column: 17, scope: !68, inlinedAt: !306)
!309 = !DILocation(line: 118, column: 31, scope: !68, inlinedAt: !306)
!310 = !DILocation(line: 119, column: 23, scope: !68, inlinedAt: !306)
!311 = !DILocation(line: 121, column: 17, scope: !68, inlinedAt: !306)
!312 = !DILocation(line: 121, column: 29, scope: !68, inlinedAt: !306)
!313 = !DILocation(line: 61, column: 45, scope: !77, inlinedAt: !314)
!314 = distinct !DILocation(line: 121, column: 12, scope: !68, inlinedAt: !306)
!315 = !DILocation(line: 118, column: 17, scope: !68, inlinedAt: !316)
!316 = distinct !DILocation(line: 168, column: 16, scope: !80, inlinedAt: !307)
!317 = !DILocation(line: 118, column: 31, scope: !68, inlinedAt: !316)
!318 = !DILocation(line: 119, column: 23, scope: !68, inlinedAt: !316)
!319 = !DILocation(line: 121, column: 17, scope: !68, inlinedAt: !316)
!320 = !DILocation(line: 121, column: 29, scope: !68, inlinedAt: !316)
!321 = !DILocation(line: 61, column: 45, scope: !77, inlinedAt: !322)
!322 = distinct !DILocation(line: 121, column: 12, scope: !68, inlinedAt: !316)
!323 = !DILocation(line: 169, column: 32, scope: !80, inlinedAt: !307)
!324 = !DILocation(line: 86, column: 44, scope: !101, inlinedAt: !325)
!325 = distinct !DILocation(line: 169, column: 21, scope: !80, inlinedAt: !307)
!326 = !DILocation(line: 175, column: 44, scope: !104, inlinedAt: !327)
!327 = distinct !DILocation(line: 170, column: 22, scope: !80, inlinedAt: !307)
!328 = !DILocation(line: 170, column: 20, scope: !80, inlinedAt: !307)
!329 = !DILocation(line: 317, column: 45, scope: !108, inlinedAt: !330)
!330 = distinct !DILocation(line: 171, column: 12, scope: !80, inlinedAt: !307)
!331 = !DILocation(line: 171, column: 21, scope: !80, inlinedAt: !307)
!332 = !DILocation(line: 347, column: 43, scope: !283)
!333 = !DILocation(line: 347, column: 37, scope: !283)
!334 = !DILocation(line: 347, column: 19, scope: !283)
!335 = !DILocation(line: 348, column: 21, scope: !283)
!336 = !DILocation(line: 348, column: 31, scope: !283)
!337 = !DILocation(line: 118, column: 17, scope: !68, inlinedAt: !338)
!338 = distinct !DILocation(line: 167, column: 16, scope: !80, inlinedAt: !339)
!339 = distinct !DILocation(line: 348, column: 45, scope: !283)
!340 = !DILocation(line: 118, column: 31, scope: !68, inlinedAt: !338)
!341 = !DILocation(line: 119, column: 23, scope: !68, inlinedAt: !338)
!342 = !DILocation(line: 121, column: 17, scope: !68, inlinedAt: !338)
!343 = !DILocation(line: 121, column: 29, scope: !68, inlinedAt: !338)
!344 = !DILocation(line: 61, column: 45, scope: !77, inlinedAt: !345)
!345 = distinct !DILocation(line: 121, column: 12, scope: !68, inlinedAt: !338)
!346 = !DILocation(line: 118, column: 17, scope: !68, inlinedAt: !347)
!347 = distinct !DILocation(line: 168, column: 16, scope: !80, inlinedAt: !339)
!348 = !DILocation(line: 118, column: 31, scope: !68, inlinedAt: !347)
!349 = !DILocation(line: 119, column: 23, scope: !68, inlinedAt: !347)
!350 = !DILocation(line: 119, column: 17, scope: !68, inlinedAt: !347)
!351 = !DILocation(line: 121, column: 17, scope: !68, inlinedAt: !347)
!352 = !DILocation(line: 121, column: 29, scope: !68, inlinedAt: !347)
!353 = !DILocation(line: 61, column: 45, scope: !77, inlinedAt: !354)
!354 = distinct !DILocation(line: 121, column: 12, scope: !68, inlinedAt: !347)
!355 = !DILocation(line: 169, column: 32, scope: !80, inlinedAt: !339)
!356 = !DILocation(line: 86, column: 44, scope: !101, inlinedAt: !357)
!357 = distinct !DILocation(line: 169, column: 21, scope: !80, inlinedAt: !339)
!358 = !DILocation(line: 175, column: 44, scope: !104, inlinedAt: !359)
!359 = distinct !DILocation(line: 170, column: 22, scope: !80, inlinedAt: !339)
!360 = !DILocation(line: 170, column: 20, scope: !80, inlinedAt: !339)
!361 = !DILocation(line: 317, column: 45, scope: !108, inlinedAt: !362)
!362 = distinct !DILocation(line: 171, column: 12, scope: !80, inlinedAt: !339)
!363 = !DILocation(line: 171, column: 21, scope: !80, inlinedAt: !339)
!364 = !DILocation(line: 348, column: 43, scope: !283)
!365 = !DILocation(line: 348, column: 37, scope: !283)
!366 = !DILocation(line: 348, column: 19, scope: !283)
!367 = !DILocation(line: 350, column: 5, scope: !283)
!368 = !DILocation(line: 352, column: 5, scope: !283)
!369 = !DILocation(line: 354, column: 11, scope: !283)
!370 = !DILocation(line: 355, column: 23, scope: !283)
!371 = !DILocation(line: 355, column: 9, scope: !283)
!372 = !DILocation(line: 357, column: 58, scope: !283)
!373 = !DILocation(line: 357, column: 50, scope: !283)
!374 = !DILocation(line: 357, column: 48, scope: !283)
!375 = !DILocation(line: 358, column: 50, scope: !283)
!376 = !DILocation(line: 358, column: 48, scope: !283)
!377 = !DILocation(line: 360, column: 47, scope: !283)
!378 = !DILocation(line: 360, column: 60, scope: !283)
!379 = !DILocation(line: 360, column: 73, scope: !283)
!380 = !DILocation(line: 60, column: 38, scope: !381, inlinedAt: !382)
!381 = distinct !DISubprogram(name: "abs", scope: !32, file: !32, line: 60, type: !16, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!382 = distinct !DILocation(line: 360, column: 38, scope: !283)
!383 = !DILocation(line: 360, column: 31, scope: !283)
!384 = !DILocation(line: 360, column: 13, scope: !283)
!385 = !DILocation(line: 361, column: 40, scope: !283)
!386 = !DILocation(line: 0, scope: !283)
!387 = !DILocation(line: 355, column: 37, scope: !283)
!388 = distinct !{!388, !371, !389, !48}
!389 = !DILocation(line: 363, column: 9, scope: !283)
!390 = !DILocation(line: 88, column: 5, scope: !15, inlinedAt: !391)
!391 = distinct !DILocation(line: 364, column: 25, scope: !283)
!392 = !DILocation(line: 89, column: 63, scope: !15, inlinedAt: !391)
!393 = !DILocation(line: 89, column: 43, scope: !15, inlinedAt: !391)
!394 = !DILocation(line: 89, column: 41, scope: !15, inlinedAt: !391)
!395 = !DILocation(line: 89, column: 69, scope: !15, inlinedAt: !391)
!396 = !DILocation(line: 89, column: 40, scope: !15, inlinedAt: !391)
!397 = !DILocation(line: 236, column: 54, scope: !31, inlinedAt: !398)
!398 = distinct !DILocation(line: 168, column: 10, scope: !34, inlinedAt: !399)
!399 = distinct !DILocation(line: 89, column: 27, scope: !15, inlinedAt: !391)
!400 = !DILocation(line: 89, column: 124, scope: !15, inlinedAt: !391)
!401 = !DILocation(line: 89, column: 95, scope: !15, inlinedAt: !391)
!402 = !DILocation(line: 236, column: 54, scope: !31, inlinedAt: !403)
!403 = distinct !DILocation(line: 168, column: 10, scope: !34, inlinedAt: !404)
!404 = distinct !DILocation(line: 89, column: 82, scope: !15, inlinedAt: !391)
!405 = !DILocation(line: 89, column: 80, scope: !15, inlinedAt: !391)
!406 = !DILocation(line: 89, column: 136, scope: !15, inlinedAt: !391)
!407 = !DILocation(line: 89, column: 23, scope: !15, inlinedAt: !391)
!408 = !DILocation(line: 88, column: 31, scope: !15, inlinedAt: !391)
!409 = !DILocation(line: 88, column: 19, scope: !15, inlinedAt: !391)
!410 = distinct !{!410, !390, !411, !48}
!411 = !DILocation(line: 89, column: 138, scope: !15, inlinedAt: !391)
!412 = !DILocation(line: 0, scope: !15, inlinedAt: !391)
!413 = !DILocation(line: 364, column: 9, scope: !283)
!414 = !DILocation(line: 366, column: 41, scope: !283)
!415 = !DILocation(line: 366, column: 39, scope: !283)
!416 = !DILocation(line: 366, column: 23, scope: !283)
!417 = !DILocation(line: 368, column: 22, scope: !283)
!418 = !DILocation(line: 108, column: 44, scope: !118, inlinedAt: !419)
!419 = distinct !DILocation(line: 368, column: 35, scope: !283)
!420 = !DILocation(line: 368, column: 33, scope: !283)
!421 = !DILocation(line: 368, column: 20, scope: !283)
!422 = !DILocation(line: 370, column: 5, scope: !283)
!423 = !DILocation(line: 372, column: 5, scope: !283)
!424 = !DILocation(line: 372, column: 25, scope: !283)
!425 = !DILocation(line: 374, column: 5, scope: !283)
!426 = !DILocation(line: 376, column: 11, scope: !283)
!427 = !DILocation(line: 378, column: 31, scope: !283)
!428 = !DILocation(line: 378, column: 29, scope: !283)
!429 = !DILocation(line: 379, column: 5, scope: !283)
!430 = !DILocation(line: 381, column: 5, scope: !283)
!431 = !DILocation(line: 384, column: 45, scope: !283)
!432 = !DILocation(line: 384, column: 5, scope: !283)
!433 = !DILocation(line: 392, column: 21, scope: !283)
!434 = !DILocation(line: 384, scope: !283)
!435 = !DILocation(line: 385, column: 25, scope: !283)
!436 = !DILocation(line: 386, column: 36, scope: !283)
!437 = !DILocation(line: 386, column: 33, scope: !283)
!438 = !DILocation(line: 387, column: 9, scope: !283)
!439 = !DILocation(line: 389, column: 9, scope: !283)
!440 = distinct !{!440, !432, !441, !48}
!441 = !DILocation(line: 391, column: 5, scope: !283)
!442 = !DILocation(line: 393, column: 36, scope: !283)
!443 = !DILocation(line: 393, column: 34, scope: !283)
!444 = !DILocation(line: 394, column: 5, scope: !283)
!445 = !DILocation(line: 396, column: 5, scope: !283)
!446 = !DILocation(line: 399, column: 1, scope: !283)
!447 = !{i32 157615, i32 157619, i32 157688, i32 157736, i32 157784, i32 157832, i32 157880, i32 157928, i32 157976, i32 158024, i32 158072, i32 158120, i32 158168, i32 158216, i32 158264, i32 158312, i32 158360}
!448 = distinct !{!448, !449}
!449 = !{!"llvm.loop.unroll.count", i32 1}
!450 = !{i32 155349, i32 155353, i32 155424, i32 155466, i32 155508, i32 155550, i32 155592, i32 155634, i32 155676, i32 155718, i32 155760, i32 155802, i32 155844}
!451 = !{i32 156390, i32 156394, i32 156453, i32 156500, i32 156547, i32 156594, i32 156641, i32 156688, i32 156735, i32 156782, i32 156829, i32 156876, i32 156923, i32 156970, i32 157017, i32 157064}
!452 = !{i32 154151, i32 154155, i32 154226, i32 154268, i32 154310, i32 154352, i32 154394, i32 154436, i32 154478, i32 154520, i32 154562, i32 154604, i32 154646}
