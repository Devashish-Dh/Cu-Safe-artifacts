; ModuleID = 'gru_host.cu'
source_filename = "gru_host.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

%struct.__cuda_builtin_threadIdx_t = type { i8 }
%struct.__cuda_builtin_blockDim_t = type { i8 }

@threadIdx = extern_weak dso_local addrspace(1) global %struct.__cuda_builtin_threadIdx_t, align 1
@blockDim = extern_weak dso_local addrspace(1) global %struct.__cuda_builtin_blockDim_t, align 1
@_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate = internal addrspace(3) global [100 x float] undef, align 4, !dbg !0
@.str = private unnamed_addr constant [11 x i8] c"__CUDA_FTZ\00", align 1

; Function Attrs: convergent mustprogress noinline nounwind optnone
define dso_local noundef float @_Z12hard_sigmoidf(float noundef %0) #0 !dbg !1092 {
  %2 = alloca float, align 4
  %3 = alloca float, align 4
  store float %0, ptr %3, align 4
    #dbg_declare(ptr %3, !1093, !DIExpression(), !1094)
  %4 = load float, ptr %3, align 4, !dbg !1095
  %5 = fpext contract float %4 to double, !dbg !1095
  %6 = fcmp contract olt double %5, -2.500000e+00, !dbg !1097
  br i1 %6, label %7, label %8, !dbg !1097

7:                                                ; preds = %1
  store float 0.000000e+00, ptr %2, align 4, !dbg !1098
  br label %19, !dbg !1098

8:                                                ; preds = %1
  %9 = load float, ptr %3, align 4, !dbg !1099
  %10 = fpext contract float %9 to double, !dbg !1099
  %11 = fcmp contract ogt double %10, 2.500000e+00, !dbg !1101
  br i1 %11, label %12, label %13, !dbg !1101

12:                                               ; preds = %8
  store float 1.000000e+00, ptr %2, align 4, !dbg !1102
  br label %19, !dbg !1102

13:                                               ; preds = %8
  %14 = load float, ptr %3, align 4, !dbg !1103
  %15 = fpext contract float %14 to double, !dbg !1103
  %16 = fmul contract double 2.000000e-01, %15, !dbg !1104
  %17 = fadd contract double %16, 5.000000e-01, !dbg !1105
  %18 = fptrunc contract double %17 to float, !dbg !1106
  store float %18, ptr %2, align 4, !dbg !1107
  br label %19, !dbg !1107

19:                                               ; preds = %13, %12, %7
  %20 = load float, ptr %2, align 4, !dbg !1108
  ret float %20, !dbg !1108
}

; Function Attrs: convergent noinline nounwind optnone
define dso_local noundef float @_Z11gpu_sigmoidf(float noundef %0) #1 !dbg !1109 {
  %2 = alloca double, align 8
  %3 = alloca float, align 4
  store float %0, ptr %3, align 4
    #dbg_declare(ptr %3, !1110, !DIExpression(), !1111)
  %4 = load float, ptr %3, align 4, !dbg !1112
  %5 = fpext contract float %4 to double, !dbg !1112
  %6 = fmul contract double 5.000000e-01, %5, !dbg !1113
  store double %6, ptr %2, align 8
    #dbg_declare(ptr %2, !1114, !DIExpression(), !1116)
  %7 = load double, ptr %2, align 8, !dbg !1118
  %8 = call i32 @llvm.nvvm.d2i.hi(double %7) #6, !dbg !1119
  %9 = and i32 %8, 2147483647, !dbg !1119
  %10 = call i32 @llvm.nvvm.d2i.lo(double %7) #6, !dbg !1119
  %11 = call double @llvm.nvvm.lohi.i2d(i32 %10, i32 %9) #6, !dbg !1119
  %12 = fcmp oge double %11, 0x3FE4F92224DD2F1A, !dbg !1119
  br i1 %12, label %13, label %55, !dbg !1119

13:                                               ; preds = %1
  %14 = fmul double 2.000000e+00, %11, !dbg !1119
  %15 = fptrunc double %14 to float, !dbg !1119
  %16 = fmul float %15, 0x3FF7154760000000, !dbg !1119
  %17 = call float @llvm.nvvm.round.f(float %16) #6, !dbg !1119
  %18 = fpext float %17 to double, !dbg !1119
  %19 = fsub double -0.000000e+00, %18, !dbg !1119
  %20 = call double @llvm.nvvm.fma.rn.d(double %19, double 0x3FE62E42FEFA39EF, double %14) #6, !dbg !1119
  %21 = call double @llvm.nvvm.fma.rn.d(double 0x3E5AE904A4741B81, double %20, double 0x3E928A27F89B6999) #6, !dbg !1119
  %22 = call double @llvm.nvvm.fma.rn.d(double %21, double %20, double 0x3EC71DE715FF7E07) #6, !dbg !1119
  %23 = call double @llvm.nvvm.fma.rn.d(double %22, double %20, double 0x3EFA019A6B0AC45A) #6, !dbg !1119
  %24 = call double @llvm.nvvm.fma.rn.d(double %23, double %20, double 0x3F2A01A017EED94F) #6, !dbg !1119
  %25 = call double @llvm.nvvm.fma.rn.d(double %24, double %20, double 0x3F56C16C17F2A71B) #6, !dbg !1119
  %26 = call double @llvm.nvvm.fma.rn.d(double %25, double %20, double 0x3F811111111173C4) #6, !dbg !1119
  %27 = call double @llvm.nvvm.fma.rn.d(double %26, double %20, double 0x3FA555555555211A) #6, !dbg !1119
  %28 = call double @llvm.nvvm.fma.rn.d(double %27, double %20, double 0x3FC5555555555540) #6, !dbg !1119
  %29 = call double @llvm.nvvm.fma.rn.d(double %28, double %20, double 0x3FE0000000000005) #6, !dbg !1119
  %30 = fmul double %29, %20, !dbg !1119
  %31 = call double @llvm.nvvm.fma.rn.d(double %30, double %20, double %20) #6, !dbg !1119
  %32 = call float @llvm.nvvm.ex2.approx.ftz.f(float %17) #6, !dbg !1119
  %33 = fpext float %32 to double, !dbg !1119
  %34 = fsub double 1.000000e+00, %33, !dbg !1119
  %35 = fsub double -0.000000e+00, %31, !dbg !1119
  %36 = call double @llvm.nvvm.fma.rn.d(double %35, double %33, double %34) #6, !dbg !1119
  %37 = fsub double 2.000000e+00, %36, !dbg !1119
  %38 = call double @llvm.nvvm.rcp.approx.ftz.d(double %37) #6, !dbg !1119
  %39 = fsub double -0.000000e+00, %37, !dbg !1119
  %40 = call double @llvm.nvvm.fma.rn.d(double %39, double %38, double 1.000000e+00) #6, !dbg !1119
  %41 = call double @llvm.nvvm.fma.rn.d(double %40, double %40, double %40) #6, !dbg !1119
  %42 = call double @llvm.nvvm.fma.rn.d(double %41, double %38, double %38) #6, !dbg !1119
  %43 = fsub double -0.000000e+00, %42, !dbg !1119
  %44 = call double @llvm.nvvm.fma.rn.d(double 2.000000e+00, double %43, double 1.000000e+00) #6, !dbg !1119
  %45 = icmp sge i32 %9, 1077088194, !dbg !1119
  br i1 %45, label %46, label %47, !dbg !1119

46:                                               ; preds = %13
  br label %47, !dbg !1119

47:                                               ; preds = %46, %13
  %48 = phi double [ 1.000000e+00, %46 ], [ %44, %13 ], !dbg !1119
  %49 = call i32 @llvm.nvvm.d2i.hi(double %7) #6, !dbg !1119
  %50 = call i32 @llvm.nvvm.d2i.lo(double %48) #6, !dbg !1119
  %51 = call i32 @llvm.nvvm.d2i.hi(double %48) #6, !dbg !1119
  %52 = and i32 %49, -2147483648, !dbg !1119
  %53 = or i32 %52, %51, !dbg !1119
  %54 = call double @llvm.nvvm.lohi.i2d(i32 %50, i32 %53) #6, !dbg !1119
  br label %69, !dbg !1119

55:                                               ; preds = %1
  %56 = fmul double %7, %7, !dbg !1119
  %57 = call double @llvm.nvvm.fma.rn.d(double 0xBEF0BC46E2F5E964, double %56, double 0x3F14359F420AFC3D) #6, !dbg !1119
  %58 = call double @llvm.nvvm.fma.rn.d(double %57, double %56, double 0xBF2DF9F0728C5D84) #6, !dbg !1119
  %59 = call double @llvm.nvvm.fma.rn.d(double %58, double %56, double 0x3F4337D1CEC4F033) #6, !dbg !1119
  %60 = call double @llvm.nvvm.fma.rn.d(double %59, double %56, double 0xBF57D6E9674335B3) #6, !dbg !1119
  %61 = call double @llvm.nvvm.fma.rn.d(double %60, double %56, double 0x3F6D6D000D7AAD3D) #6, !dbg !1119
  %62 = call double @llvm.nvvm.fma.rn.d(double %61, double %56, double 0xBF8226E1F3CF1EF5) #6, !dbg !1119
  %63 = call double @llvm.nvvm.fma.rn.d(double %62, double %56, double 0x3F9664F47EC0C8CF) #6, !dbg !1119
  %64 = call double @llvm.nvvm.fma.rn.d(double %63, double %56, double 0xBFABA1BA1B80AB40) #6, !dbg !1119
  %65 = call double @llvm.nvvm.fma.rn.d(double %64, double %56, double 0x3FC111111110FA4A) #6, !dbg !1119
  %66 = call double @llvm.nvvm.fma.rn.d(double %65, double %56, double 0xBFD5555555555550) #6, !dbg !1119
  %67 = call double @llvm.nvvm.fma.rn.d(double %66, double %56, double 0.000000e+00) #6, !dbg !1119
  %68 = call double @llvm.nvvm.fma.rn.d(double %67, double %7, double %7) #6, !dbg !1119
  br label %69, !dbg !1119

69:                                               ; preds = %47, %55
  %70 = phi double [ %54, %47 ], [ %68, %55 ], !dbg !1119
  %71 = fmul contract double 5.000000e-01, %70, !dbg !1120
  %72 = fadd contract double %71, 5.000000e-01, !dbg !1121
  %73 = fptrunc contract double %72 to float, !dbg !1122
  ret float %73, !dbg !1123
}

; Function Attrs: convergent noinline norecurse nounwind optnone
define dso_local ptx_kernel void @_Z20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_(ptr noundef %0, ptr noundef %1, ptr noundef %2, ptr noundef %3, ptr noundef %4, ptr noundef %5, ptr noundef %6, ptr noundef %7, ptr noundef %8, ptr noundef %9, ptr noundef %10) #2 !dbg !2 {
  %12 = alloca float, align 4
  %13 = alloca float, align 4
  %14 = alloca ptr, align 8
  %15 = alloca ptr, align 8
  %16 = alloca ptr, align 8
  %17 = alloca ptr, align 8
  %18 = alloca ptr, align 8
  %19 = alloca ptr, align 8
  %20 = alloca ptr, align 8
  %21 = alloca ptr, align 8
  %22 = alloca ptr, align 8
  %23 = alloca ptr, align 8
  %24 = alloca ptr, align 8
  %25 = alloca i32, align 4
  %26 = alloca float, align 4
  %27 = alloca float, align 4
  %28 = alloca i32, align 4
  %29 = alloca float, align 4
  %30 = alloca float, align 4
  %31 = alloca float, align 4
  %32 = alloca i32, align 4
  %33 = alloca i32, align 4
  store ptr %0, ptr %14, align 8
    #dbg_declare(ptr %14, !1124, !DIExpression(), !1125)
  store ptr %1, ptr %15, align 8
    #dbg_declare(ptr %15, !1126, !DIExpression(), !1127)
  store ptr %2, ptr %16, align 8
    #dbg_declare(ptr %16, !1128, !DIExpression(), !1129)
  store ptr %3, ptr %17, align 8
    #dbg_declare(ptr %17, !1130, !DIExpression(), !1131)
  store ptr %4, ptr %18, align 8
    #dbg_declare(ptr %18, !1132, !DIExpression(), !1133)
  store ptr %5, ptr %19, align 8
    #dbg_declare(ptr %19, !1134, !DIExpression(), !1135)
  store ptr %6, ptr %20, align 8
    #dbg_declare(ptr %20, !1136, !DIExpression(), !1137)
  store ptr %7, ptr %21, align 8
    #dbg_declare(ptr %21, !1138, !DIExpression(), !1139)
  store ptr %8, ptr %22, align 8
    #dbg_declare(ptr %22, !1140, !DIExpression(), !1141)
  store ptr %9, ptr %23, align 8
    #dbg_declare(ptr %23, !1142, !DIExpression(), !1143)
  store ptr %10, ptr %24, align 8
    #dbg_declare(ptr %24, !1144, !DIExpression(), !1145)
    #dbg_declare(ptr %25, !1146, !DIExpression(), !1147)
  %34 = call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !1148
  %35 = call noundef i32 @llvm.nvvm.read.ptx.sreg.ntid.x(), !dbg !1151
  %36 = mul i32 %34, %35, !dbg !1154
  %37 = call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !1155
  %38 = add i32 %36, %37, !dbg !1158
  store i32 %38, ptr %25, align 4, !dbg !1147
    #dbg_declare(ptr %26, !1159, !DIExpression(), !1160)
    #dbg_declare(ptr %27, !1161, !DIExpression(), !1162)
    #dbg_declare(ptr %28, !1163, !DIExpression(), !1164)
  store i32 100, ptr %28, align 4, !dbg !1164
    #dbg_declare(ptr %29, !1165, !DIExpression(), !1166)
  store float 0.000000e+00, ptr %29, align 4, !dbg !1166
    #dbg_declare(ptr %30, !1167, !DIExpression(), !1168)
  store float 0.000000e+00, ptr %30, align 4, !dbg !1168
    #dbg_declare(ptr %31, !1169, !DIExpression(), !1170)
  store float 0.000000e+00, ptr %31, align 4, !dbg !1170
    #dbg_declare(ptr %32, !1171, !DIExpression(), !1173)
  store i32 0, ptr %32, align 4, !dbg !1173
  br label %39, !dbg !1174

39:                                               ; preds = %78, %11
  %40 = load i32, ptr %32, align 4, !dbg !1175
  %41 = load i32, ptr %28, align 4, !dbg !1177
  %42 = icmp slt i32 %40, %41, !dbg !1178
  br i1 %42, label %43, label %81, !dbg !1179

43:                                               ; preds = %39
  %44 = load ptr, ptr %15, align 8, !dbg !1180
  %45 = load i32, ptr %32, align 4, !dbg !1182
  %46 = sext i32 %45 to i64, !dbg !1180
  %47 = getelementptr inbounds float, ptr %44, i64 %46, !dbg !1180
  %48 = load float, ptr %47, align 4, !dbg !1180
  %49 = load ptr, ptr %24, align 8, !dbg !1183
  %50 = load i32, ptr %25, align 4, !dbg !1184
  %51 = load i32, ptr %28, align 4, !dbg !1185
  %52 = load i32, ptr %32, align 4, !dbg !1186
  %53 = mul nsw i32 %51, %52, !dbg !1187
  %54 = add nsw i32 %50, %53, !dbg !1188
  %55 = sext i32 %54 to i64, !dbg !1183
  %56 = getelementptr inbounds float, ptr %49, i64 %55, !dbg !1183
  %57 = load float, ptr %56, align 4, !dbg !1183
  %58 = fmul contract float %48, %57, !dbg !1189
  %59 = load float, ptr %29, align 4, !dbg !1190
  %60 = fadd contract float %59, %58, !dbg !1190
  store float %60, ptr %29, align 4, !dbg !1190
  %61 = load ptr, ptr %15, align 8, !dbg !1191
  %62 = load i32, ptr %32, align 4, !dbg !1192
  %63 = sext i32 %62 to i64, !dbg !1191
  %64 = getelementptr inbounds float, ptr %61, i64 %63, !dbg !1191
  %65 = load float, ptr %64, align 4, !dbg !1191
  %66 = load ptr, ptr %23, align 8, !dbg !1193
  %67 = load i32, ptr %25, align 4, !dbg !1194
  %68 = load i32, ptr %28, align 4, !dbg !1195
  %69 = load i32, ptr %32, align 4, !dbg !1196
  %70 = mul nsw i32 %68, %69, !dbg !1197
  %71 = add nsw i32 %67, %70, !dbg !1198
  %72 = sext i32 %71 to i64, !dbg !1193
  %73 = getelementptr inbounds float, ptr %66, i64 %72, !dbg !1193
  %74 = load float, ptr %73, align 4, !dbg !1193
  %75 = fmul contract float %65, %74, !dbg !1199
  %76 = load float, ptr %30, align 4, !dbg !1200
  %77 = fadd contract float %76, %75, !dbg !1200
  store float %77, ptr %30, align 4, !dbg !1200
  br label %78, !dbg !1201

78:                                               ; preds = %43
  %79 = load i32, ptr %32, align 4, !dbg !1202
  %80 = add nsw i32 %79, 1, !dbg !1202
  store i32 %80, ptr %32, align 4, !dbg !1202
  br label %39, !dbg !1203, !llvm.loop !1204

81:                                               ; preds = %39
  %82 = load ptr, ptr %14, align 8, !dbg !1207
  %83 = getelementptr inbounds float, ptr %82, i64 0, !dbg !1207
  %84 = load float, ptr %83, align 4, !dbg !1207
  %85 = load ptr, ptr %18, align 8, !dbg !1208
  %86 = load i32, ptr %25, align 4, !dbg !1209
  %87 = sext i32 %86 to i64, !dbg !1208
  %88 = getelementptr inbounds float, ptr %85, i64 %87, !dbg !1208
  %89 = load float, ptr %88, align 4, !dbg !1208
  %90 = fmul contract float %84, %89, !dbg !1210
  %91 = load float, ptr %29, align 4, !dbg !1211
  %92 = fadd contract float %90, %91, !dbg !1212
  %93 = load ptr, ptr %21, align 8, !dbg !1213
  %94 = load i32, ptr %25, align 4, !dbg !1214
  %95 = sext i32 %94 to i64, !dbg !1213
  %96 = getelementptr inbounds float, ptr %93, i64 %95, !dbg !1213
  %97 = load float, ptr %96, align 4, !dbg !1213
  %98 = fadd contract float %92, %97, !dbg !1215
  %99 = call contract noundef float @_Z12hard_sigmoidf(float noundef %98) #7, !dbg !1216
  store float %99, ptr %26, align 4, !dbg !1217
  %100 = load ptr, ptr %14, align 8, !dbg !1218
  %101 = getelementptr inbounds float, ptr %100, i64 0, !dbg !1218
  %102 = load float, ptr %101, align 4, !dbg !1218
  %103 = load ptr, ptr %17, align 8, !dbg !1219
  %104 = load i32, ptr %25, align 4, !dbg !1220
  %105 = sext i32 %104 to i64, !dbg !1219
  %106 = getelementptr inbounds float, ptr %103, i64 %105, !dbg !1219
  %107 = load float, ptr %106, align 4, !dbg !1219
  %108 = fmul contract float %102, %107, !dbg !1221
  %109 = load float, ptr %30, align 4, !dbg !1222
  %110 = fadd contract float %108, %109, !dbg !1223
  %111 = load ptr, ptr %20, align 8, !dbg !1224
  %112 = load i32, ptr %25, align 4, !dbg !1225
  %113 = sext i32 %112 to i64, !dbg !1224
  %114 = getelementptr inbounds float, ptr %111, i64 %113, !dbg !1224
  %115 = load float, ptr %114, align 4, !dbg !1224
  %116 = fadd contract float %110, %115, !dbg !1226
  %117 = call contract noundef float @_Z12hard_sigmoidf(float noundef %116) #7, !dbg !1227
  %118 = load i32, ptr %25, align 4, !dbg !1228
  %119 = sext i32 %118 to i64, !dbg !1229
  %120 = getelementptr inbounds [100 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate to ptr), i64 0, i64 %119, !dbg !1229
  store float %117, ptr %120, align 4, !dbg !1230
  call void @llvm.nvvm.barrier0(), !dbg !1231
    #dbg_declare(ptr %33, !1232, !DIExpression(), !1234)
  store i32 0, ptr %33, align 4, !dbg !1234
  br label %121, !dbg !1235

121:                                              ; preds = %148, %81
  %122 = load i32, ptr %33, align 4, !dbg !1236
  %123 = load i32, ptr %28, align 4, !dbg !1238
  %124 = icmp slt i32 %122, %123, !dbg !1239
  br i1 %124, label %125, label %151, !dbg !1240

125:                                              ; preds = %121
  %126 = load i32, ptr %33, align 4, !dbg !1241
  %127 = sext i32 %126 to i64, !dbg !1243
  %128 = getelementptr inbounds [100 x float], ptr addrspacecast (ptr addrspace(3) @_ZZ20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_E11update_gate to ptr), i64 0, i64 %127, !dbg !1243
  %129 = load float, ptr %128, align 4, !dbg !1243
  %130 = load ptr, ptr %15, align 8, !dbg !1244
  %131 = load i32, ptr %33, align 4, !dbg !1245
  %132 = sext i32 %131 to i64, !dbg !1244
  %133 = getelementptr inbounds float, ptr %130, i64 %132, !dbg !1244
  %134 = load float, ptr %133, align 4, !dbg !1244
  %135 = fmul contract float %129, %134, !dbg !1246
  %136 = load ptr, ptr %22, align 8, !dbg !1247
  %137 = load i32, ptr %25, align 4, !dbg !1248
  %138 = load i32, ptr %28, align 4, !dbg !1249
  %139 = load i32, ptr %33, align 4, !dbg !1250
  %140 = mul nsw i32 %138, %139, !dbg !1251
  %141 = add nsw i32 %137, %140, !dbg !1252
  %142 = sext i32 %141 to i64, !dbg !1247
  %143 = getelementptr inbounds float, ptr %136, i64 %142, !dbg !1247
  %144 = load float, ptr %143, align 4, !dbg !1247
  %145 = fmul contract float %135, %144, !dbg !1253
  %146 = load float, ptr %31, align 4, !dbg !1254
  %147 = fadd contract float %146, %145, !dbg !1254
  store float %147, ptr %31, align 4, !dbg !1254
  br label %148, !dbg !1255

148:                                              ; preds = %125
  %149 = load i32, ptr %33, align 4, !dbg !1256
  %150 = add nsw i32 %149, 1, !dbg !1256
  store i32 %150, ptr %33, align 4, !dbg !1256
  br label %121, !dbg !1257, !llvm.loop !1258

151:                                              ; preds = %121
  %152 = load ptr, ptr %14, align 8, !dbg !1260
  %153 = getelementptr inbounds float, ptr %152, i64 0, !dbg !1260
  %154 = load float, ptr %153, align 4, !dbg !1260
  %155 = load ptr, ptr %16, align 8, !dbg !1261
  %156 = load i32, ptr %25, align 4, !dbg !1262
  %157 = sext i32 %156 to i64, !dbg !1261
  %158 = getelementptr inbounds float, ptr %155, i64 %157, !dbg !1261
  %159 = load float, ptr %158, align 4, !dbg !1261
  %160 = fmul contract float %154, %159, !dbg !1263
  %161 = load float, ptr %31, align 4, !dbg !1264
  %162 = fadd contract float %160, %161, !dbg !1265
  %163 = load ptr, ptr %19, align 8, !dbg !1266
  %164 = load i32, ptr %25, align 4, !dbg !1267
  %165 = sext i32 %164 to i64, !dbg !1266
  %166 = getelementptr inbounds float, ptr %163, i64 %165, !dbg !1266
  %167 = load float, ptr %166, align 4, !dbg !1266
  %168 = fadd contract float %162, %167, !dbg !1268
  store float %168, ptr %13, align 4
    #dbg_declare(ptr %13, !1269, !DIExpression(), !1270)
  %169 = load float, ptr %13, align 4, !dbg !1272
  store float %169, ptr %12, align 4
    #dbg_declare(ptr %12, !1273, !DIExpression(), !1274)
  %170 = load float, ptr %12, align 4, !dbg !1276
  %171 = call float @llvm.nvvm.fabs.f32(float %170), !dbg !1277
  %172 = fmul float %171, 0x4007154760000000, !dbg !1277
  %173 = call float @llvm.nvvm.ex2.approx.ftz.f(float %172) #6, !dbg !1277
  %174 = fadd float 1.000000e+00, %173, !dbg !1277
  %175 = call float asm "rcp.approx.ftz.f32 $0,$1;", "=f,f"(float %174) #8, !dbg !1277, !srcloc !1278
  %176 = call float @llvm.nvvm.fma.rn.f(float %175, float -2.000000e+00, float 1.000000e+00) #6, !dbg !1277
  %177 = fcmp oge float %171, 0x4022059680000000, !dbg !1277
  br i1 %177, label %178, label %179, !dbg !1277

178:                                              ; preds = %151
  br label %179, !dbg !1277

179:                                              ; preds = %178, %151
  %180 = phi float [ 1.000000e+00, %178 ], [ %176, %151 ], !dbg !1277
  %181 = bitcast float %180 to i32, !dbg !1277
  %182 = bitcast float %170 to i32, !dbg !1277
  %183 = and i32 %182, -2147483648, !dbg !1277
  %184 = or i32 %181, %183, !dbg !1277
  %185 = bitcast i32 %184 to float, !dbg !1277
  %186 = fmul float %170, %170, !dbg !1277
  %187 = call float @llvm.nvvm.fma.rn.f(float 0x3F901E1040000000, float %186, float 0xBFAAC795C0000000) #6, !dbg !1277
  %188 = call float @llvm.nvvm.fma.rn.f(float %187, float %186, float 0x3FC10B2820000000) #6, !dbg !1277
  %189 = call float @llvm.nvvm.fma.rn.f(float %188, float %186, float 0xBFD5553DA0000000) #6, !dbg !1277
  %190 = call float @llvm.nvvm.fma.rn.f(float %189, float %186, float 0.000000e+00) #6, !dbg !1277
  %191 = call float @llvm.nvvm.fma.rn.f(float %190, float %170, float %170) #6, !dbg !1277
  %192 = fcmp oge float %171, 0x3FE3333340000000, !dbg !1277
  br i1 %192, label %193, label %194, !dbg !1277

193:                                              ; preds = %179
  br label %195, !dbg !1277

194:                                              ; preds = %179
  br label %195, !dbg !1277

195:                                              ; preds = %193, %194
  %196 = phi float [ %185, %193 ], [ %191, %194 ], !dbg !1277
  store float %196, ptr %27, align 4, !dbg !1279
  %197 = load float, ptr %26, align 4, !dbg !1280
  %198 = fsub contract float 1.000000e+00, %197, !dbg !1281
  %199 = load ptr, ptr %15, align 8, !dbg !1282
  %200 = load i32, ptr %25, align 4, !dbg !1283
  %201 = sext i32 %200 to i64, !dbg !1282
  %202 = getelementptr inbounds float, ptr %199, i64 %201, !dbg !1282
  %203 = load float, ptr %202, align 4, !dbg !1282
  %204 = fmul contract float %198, %203, !dbg !1284
  %205 = load float, ptr %26, align 4, !dbg !1285
  %206 = load float, ptr %27, align 4, !dbg !1286
  %207 = fmul contract float %205, %206, !dbg !1287
  %208 = fadd contract float %204, %207, !dbg !1288
  %209 = load ptr, ptr %15, align 8, !dbg !1289
  %210 = load i32, ptr %25, align 4, !dbg !1290
  %211 = sext i32 %210 to i64, !dbg !1289
  %212 = getelementptr inbounds float, ptr %209, i64 %211, !dbg !1289
  store float %208, ptr %212, align 4, !dbg !1291
  ret void, !dbg !1292
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 1, 1025) i32 @llvm.nvvm.read.ptx.sreg.ntid.x() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.ftz.f32(float) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fabs.f32(float) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare float @llvm.nvvm.ex2.approx.ftz.f(float) #5

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rn.ftz.f(float, float, float) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.fma.rn.f(float, float, float) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.hi(double) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.nvvm.d2i.lo(double) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.lohi.i2d(i32, i32) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.nvvm.round.f(float) #4

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare double @llvm.nvvm.fma.rn.d(double, double, double) #4

; Function Attrs: nocallback nofree nosync nounwind willreturn memory(none)
declare double @llvm.nvvm.rcp.approx.ftz.d(double) #5

attributes #0 = { convergent mustprogress noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { convergent noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #2 = { convergent noinline norecurse nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #3 = { convergent nocallback nounwind }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #5 = { nocallback nofree nosync nounwind willreturn memory(none) }
attributes #6 = { nounwind }
attributes #7 = { convergent nounwind }
attributes #8 = { nounwind memory(none) }

!llvm.module.flags = !{!1082, !1083, !1084, !1085, !1086, !1087}
!llvm.dbg.cu = !{!8}
!nvvm.annotations = !{!1088}
!llvm.ident = !{!1089, !1090}
!nvvmir.version = !{!1091}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression(DW_OP_constu, 8, DW_OP_swap, DW_OP_xderef))
!1 = distinct !DIGlobalVariable(name: "update_gate", scope: !2, file: !3, line: 66, type: !1079, isLocal: true, isDefinition: true)
!2 = distinct !DISubprogram(name: "GPU_forward_pass_gru", linkageName: "_Z20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_", scope: !3, file: !3, line: 60, type: !4, scopeLine: 61, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, retainedNodes: !317)
!3 = !DIFile(filename: "./gru_kernel.cu", directory: "/home/john/nvidia/Tango/GPU/GRU")
!4 = !DISubroutineType(types: !5)
!5 = !{null, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6, !6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "float", size: 32, encoding: DW_ATE_float)
!8 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !9, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !10, retainedTypes: !35, globals: !127, imports: !128, splitDebugInlining: false, nameTableKind: None)
!9 = !DIFile(filename: "gru_host.cu", directory: "/home/john/nvidia/Tango/GPU/GRU")
!10 = !{!11}
!11 = !DICompositeType(tag: DW_TAG_enumeration_type, name: "sm_selector", scope: !13, file: !12, line: 84, baseType: !16, size: 64, flags: DIFlagEnumClass, elements: !18, identifier: "_ZTSN2nv6target6detail11sm_selectorE")
!12 = !DIFile(filename: "/opt/cuda/include/nv/target", directory: "")
!13 = !DINamespace(name: "detail", scope: !14)
!14 = !DINamespace(name: "target", scope: !15)
!15 = !DINamespace(name: "nv", scope: null)
!16 = !DIDerivedType(tag: DW_TAG_typedef, name: "base_int_t", scope: !13, file: !12, line: 47, baseType: !17)
!17 = !DIBasicType(name: "unsigned long long", size: 64, encoding: DW_ATE_unsigned)
!18 = !{!19, !20, !21, !22, !23, !24, !25, !26, !27, !28, !29, !30, !31, !32, !33, !34}
!19 = !DIEnumerator(name: "sm_35", value: 35, isUnsigned: true)
!20 = !DIEnumerator(name: "sm_37", value: 37, isUnsigned: true)
!21 = !DIEnumerator(name: "sm_50", value: 50, isUnsigned: true)
!22 = !DIEnumerator(name: "sm_52", value: 52, isUnsigned: true)
!23 = !DIEnumerator(name: "sm_53", value: 53, isUnsigned: true)
!24 = !DIEnumerator(name: "sm_60", value: 60, isUnsigned: true)
!25 = !DIEnumerator(name: "sm_61", value: 61, isUnsigned: true)
!26 = !DIEnumerator(name: "sm_62", value: 62, isUnsigned: true)
!27 = !DIEnumerator(name: "sm_70", value: 70, isUnsigned: true)
!28 = !DIEnumerator(name: "sm_72", value: 72, isUnsigned: true)
!29 = !DIEnumerator(name: "sm_75", value: 75, isUnsigned: true)
!30 = !DIEnumerator(name: "sm_80", value: 80, isUnsigned: true)
!31 = !DIEnumerator(name: "sm_86", value: 86, isUnsigned: true)
!32 = !DIEnumerator(name: "sm_87", value: 87, isUnsigned: true)
!33 = !DIEnumerator(name: "sm_89", value: 89, isUnsigned: true)
!34 = !DIEnumerator(name: "sm_90", value: 90, isUnsigned: true)
!35 = !{!36, !43, !68, !99}
!36 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "target_description", scope: !13, file: !12, line: 74, size: 64, flags: DIFlagTypePassByValue | DIFlagNonTrivial, elements: !37, identifier: "_ZTSN2nv6target6detail18target_descriptionE")
!37 = !{!38, !39}
!38 = !DIDerivedType(tag: DW_TAG_member, name: "targets", scope: !36, file: !12, line: 76, baseType: !16, size: 64)
!39 = !DISubprogram(name: "target_description", scope: !36, file: !12, line: 78, type: !40, scopeLine: 78, flags: DIFlagPrototyped, spFlags: 0)
!40 = !DISubroutineType(types: !41)
!41 = !{null, !42, !16}
!42 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !36, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "dim3", file: !44, line: 426, size: 96, flags: DIFlagTypePassByValue | DIFlagNonTrivial, elements: !45, identifier: "_ZTS4dim3")
!44 = !DIFile(filename: "/opt/cuda/include/vector_types.h", directory: "")
!45 = !{!46, !48, !49, !50, !54, !63}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !43, file: !44, line: 428, baseType: !47, size: 32)
!47 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!48 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !43, file: !44, line: 428, baseType: !47, size: 32, offset: 32)
!49 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !43, file: !44, line: 428, baseType: !47, size: 32, offset: 64)
!50 = !DISubprogram(name: "dim3", scope: !43, file: !44, line: 431, type: !51, scopeLine: 431, flags: DIFlagPrototyped, spFlags: 0)
!51 = !DISubroutineType(types: !52)
!52 = !{null, !53, !47, !47, !47}
!53 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!54 = !DISubprogram(name: "dim3", scope: !43, file: !44, line: 432, type: !55, scopeLine: 432, flags: DIFlagPrototyped, spFlags: 0)
!55 = !DISubroutineType(types: !56)
!56 = !{null, !53, !57}
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint3", file: !44, line: 388, baseType: !58)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "uint3", file: !44, line: 196, size: 96, flags: DIFlagTypePassByValue, elements: !59, identifier: "_ZTS5uint3")
!59 = !{!60, !61, !62}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "x", scope: !58, file: !44, line: 198, baseType: !47, size: 32)
!61 = !DIDerivedType(tag: DW_TAG_member, name: "y", scope: !58, file: !44, line: 198, baseType: !47, size: 32, offset: 32)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "z", scope: !58, file: !44, line: 198, baseType: !47, size: 32, offset: 64)
!63 = !DISubprogram(name: "operator uint3", linkageName: "_ZNK4dim3cv5uint3Ev", scope: !43, file: !44, line: 433, type: !64, scopeLine: 433, flags: DIFlagPrototyped, spFlags: 0)
!64 = !DISubroutineType(types: !65)
!65 = !{!57, !66}
!66 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !67, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!67 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !43)
!68 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__cuda_builtin_threadIdx_t", file: !69, line: 52, size: 8, flags: DIFlagTypePassByReference, elements: !70, identifier: "_ZTS26__cuda_builtin_threadIdx_t")
!69 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!70 = !{!71, !74, !75, !76, !81, !84, !88, !92, !95}
!71 = !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_xEv", scope: !68, file: !69, line: 53, type: !72, scopeLine: 53, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!72 = !DISubroutineType(types: !73)
!73 = !{!47}
!74 = !DISubprogram(name: "__fetch_builtin_y", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_yEv", scope: !68, file: !69, line: 54, type: !72, scopeLine: 54, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!75 = !DISubprogram(name: "__fetch_builtin_z", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_zEv", scope: !68, file: !69, line: 55, type: !72, scopeLine: 55, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!76 = !DISubprogram(name: "operator dim3", linkageName: "_ZNK26__cuda_builtin_threadIdx_tcv4dim3Ev", scope: !68, file: !69, line: 58, type: !77, scopeLine: 58, flags: DIFlagPrototyped, spFlags: 0)
!77 = !DISubroutineType(types: !78)
!78 = !{!43, !79}
!79 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !80, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!80 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !68)
!81 = !DISubprogram(name: "operator uint3", linkageName: "_ZNK26__cuda_builtin_threadIdx_tcv5uint3Ev", scope: !68, file: !69, line: 59, type: !82, scopeLine: 59, flags: DIFlagPrototyped, spFlags: 0)
!82 = !DISubroutineType(types: !83)
!83 = !{!58, !79}
!84 = !DISubprogram(name: "__cuda_builtin_threadIdx_t", scope: !68, file: !69, line: 62, type: !85, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!85 = !DISubroutineType(types: !86)
!86 = !{null, !87}
!87 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!88 = !DISubprogram(name: "__cuda_builtin_threadIdx_t", scope: !68, file: !69, line: 62, type: !89, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!89 = !DISubroutineType(types: !90)
!90 = !{null, !87, !91}
!91 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !80, size: 64)
!92 = !DISubprogram(name: "operator=", linkageName: "_ZNK26__cuda_builtin_threadIdx_taSERKS_", scope: !68, file: !69, line: 62, type: !93, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!93 = !DISubroutineType(types: !94)
!94 = !{null, !79, !91}
!95 = !DISubprogram(name: "operator&", linkageName: "_ZNK26__cuda_builtin_threadIdx_tadEv", scope: !68, file: !69, line: 62, type: !96, scopeLine: 62, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!96 = !DISubroutineType(types: !97)
!97 = !{!98, !79}
!98 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!99 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__cuda_builtin_blockDim_t", file: !69, line: 78, size: 8, flags: DIFlagTypePassByReference, elements: !100, identifier: "_ZTS25__cuda_builtin_blockDim_t")
!100 = !{!101, !102, !103, !104, !109, !112, !116, !120, !123}
!101 = !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN25__cuda_builtin_blockDim_t17__fetch_builtin_xEv", scope: !99, file: !69, line: 79, type: !72, scopeLine: 79, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!102 = !DISubprogram(name: "__fetch_builtin_y", linkageName: "_ZN25__cuda_builtin_blockDim_t17__fetch_builtin_yEv", scope: !99, file: !69, line: 80, type: !72, scopeLine: 80, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!103 = !DISubprogram(name: "__fetch_builtin_z", linkageName: "_ZN25__cuda_builtin_blockDim_t17__fetch_builtin_zEv", scope: !99, file: !69, line: 81, type: !72, scopeLine: 81, flags: DIFlagPrototyped | DIFlagStaticMember, spFlags: 0)
!104 = !DISubprogram(name: "operator dim3", linkageName: "_ZNK25__cuda_builtin_blockDim_tcv4dim3Ev", scope: !99, file: !69, line: 84, type: !105, scopeLine: 84, flags: DIFlagPrototyped, spFlags: 0)
!105 = !DISubroutineType(types: !106)
!106 = !{!43, !107}
!107 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !108, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!108 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !99)
!109 = !DISubprogram(name: "operator uint3", linkageName: "_ZNK25__cuda_builtin_blockDim_tcv5uint3Ev", scope: !99, file: !69, line: 85, type: !110, scopeLine: 85, flags: DIFlagPrototyped, spFlags: 0)
!110 = !DISubroutineType(types: !111)
!111 = !{!58, !107}
!112 = !DISubprogram(name: "__cuda_builtin_blockDim_t", scope: !99, file: !69, line: 88, type: !113, scopeLine: 88, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!113 = !DISubroutineType(types: !114)
!114 = !{null, !115}
!115 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64, flags: DIFlagArtificial | DIFlagObjectPointer)
!116 = !DISubprogram(name: "__cuda_builtin_blockDim_t", scope: !99, file: !69, line: 88, type: !117, scopeLine: 88, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!117 = !DISubroutineType(types: !118)
!118 = !{null, !115, !119}
!119 = !DIDerivedType(tag: DW_TAG_reference_type, baseType: !108, size: 64)
!120 = !DISubprogram(name: "operator=", linkageName: "_ZNK25__cuda_builtin_blockDim_taSERKS_", scope: !99, file: !69, line: 88, type: !121, scopeLine: 88, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!121 = !DISubroutineType(types: !122)
!122 = !{null, !107, !119}
!123 = !DISubprogram(name: "operator&", linkageName: "_ZNK25__cuda_builtin_blockDim_tadEv", scope: !99, file: !69, line: 88, type: !124, scopeLine: 88, flags: DIFlagPrivate | DIFlagPrototyped, spFlags: DISPFlagDeleted)
!124 = !DISubroutineType(types: !125)
!125 = !{!126, !107}
!126 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !99, size: 64)
!127 = !{!0}
!128 = !{!129, !136, !140, !142, !144, !146, !148, !152, !154, !156, !158, !160, !162, !164, !166, !168, !170, !172, !174, !176, !178, !180, !184, !186, !188, !190, !194, !199, !201, !203, !208, !212, !214, !216, !218, !220, !222, !224, !226, !228, !233, !237, !239, !244, !248, !250, !252, !254, !256, !258, !262, !264, !266, !270, !278, !282, !284, !286, !288, !290, !294, !296, !298, !302, !304, !306, !308, !310, !312, !314, !318, !320, !322, !326, !332, !334, !336, !340, !342, !344, !346, !348, !350, !352, !354, !358, !362, !364, !366, !371, !373, !375, !377, !379, !381, !383, !385, !390, !392, !394, !396, !398, !400, !404, !406, !408, !410, !412, !414, !416, !418, !420, !422, !424, !426, !428, !430, !432, !434, !438, !440, !444, !446, !448, !450, !452, !454, !459, !461, !463, !465, !467, !469, !471, !473, !475, !477, !479, !481, !483, !486, !488, !490, !492, !494, !496, !498, !500, !502, !504, !506, !508, !510, !512, !514, !516, !518, !520, !522, !524, !526, !528, !530, !532, !534, !536, !538, !540, !542, !544, !546, !548, !552, !554, !558, !560, !562, !564, !566, !568, !570, !572, !574, !576, !580, !582, !586, !588, !590, !592, !596, !598, !602, !604, !606, !608, !610, !612, !614, !616, !618, !620, !622, !624, !626, !630, !632, !636, !638, !640, !642, !644, !646, !650, !652, !654, !656, !658, !660, !662, !666, !670, !672, !674, !676, !678, !682, !684, !688, !690, !692, !694, !696, !698, !700, !704, !706, !710, !712, !714, !716, !718, !720, !722, !724, !726, !728, !732, !736, !742, !746, !754, !759, !761, !763, !767, !771, !781, !783, !787, !791, !795, !800, !802, !806, !810, !814, !822, !826, !830, !832, !836, !840, !844, !850, !854, !858, !860, !868, !872, !879, !881, !883, !887, !891, !895, !899, !903, !907, !908, !909, !910, !912, !913, !914, !915, !916, !917, !918, !920, !921, !922, !923, !924, !925, !926, !927, !932, !933, !934, !935, !936, !937, !938, !939, !940, !941, !942, !943, !944, !945, !946, !947, !948, !949, !950, !951, !952, !953, !954, !955, !956, !959, !961, !963, !965, !967, !969, !971, !973, !975, !977, !979, !981, !983, !985, !987, !989, !991, !993, !995, !997, !999, !1001, !1003, !1005, !1007, !1009, !1011, !1013, !1015, !1017, !1019, !1021, !1023, !1025, !1027, !1029, !1031, !1033, !1035, !1037, !1039, !1041, !1043, !1045, !1047, !1049, !1051, !1053, !1055, !1057, !1059, !1061, !1063, !1065, !1067, !1068, !1069, !1073, !1075, !1077}
!129 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !131, file: !132, line: 200)
!130 = !DINamespace(name: "std", scope: null)
!131 = !DISubprogram(name: "abs", linkageName: "_ZL3absi", scope: !132, file: !132, line: 30, type: !133, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!132 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math_forward_declares.h", directory: "/home/john")
!133 = !DISubroutineType(types: !134)
!134 = !{!135, !135}
!135 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!136 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !137, file: !132, line: 201)
!137 = !DISubprogram(name: "acos", linkageName: "_ZL4acosf", scope: !132, file: !132, line: 32, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!138 = !DISubroutineType(types: !139)
!139 = !{!7, !7}
!140 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !141, file: !132, line: 202)
!141 = !DISubprogram(name: "acosh", linkageName: "_ZL5acoshf", scope: !132, file: !132, line: 34, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!142 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !143, file: !132, line: 203)
!143 = !DISubprogram(name: "asin", linkageName: "_ZL4asinf", scope: !132, file: !132, line: 36, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!144 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !145, file: !132, line: 204)
!145 = !DISubprogram(name: "asinh", linkageName: "_ZL5asinhf", scope: !132, file: !132, line: 38, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!146 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !147, file: !132, line: 205)
!147 = !DISubprogram(name: "atan", linkageName: "_ZL4atanf", scope: !132, file: !132, line: 42, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!148 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !149, file: !132, line: 206)
!149 = !DISubprogram(name: "atan2", linkageName: "_ZL5atan2ff", scope: !132, file: !132, line: 40, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!150 = !DISubroutineType(types: !151)
!151 = !{!7, !7, !7}
!152 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !153, file: !132, line: 207)
!153 = !DISubprogram(name: "atanh", linkageName: "_ZL5atanhf", scope: !132, file: !132, line: 44, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!154 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !155, file: !132, line: 208)
!155 = !DISubprogram(name: "cbrt", linkageName: "_ZL4cbrtf", scope: !132, file: !132, line: 46, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!156 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !157, file: !132, line: 209)
!157 = !DISubprogram(name: "ceil", linkageName: "_ZL4ceilf", scope: !132, file: !132, line: 48, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!158 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !159, file: !132, line: 210)
!159 = !DISubprogram(name: "copysign", linkageName: "_ZL8copysignff", scope: !132, file: !132, line: 50, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!160 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !161, file: !132, line: 211)
!161 = !DISubprogram(name: "cos", linkageName: "_ZL3cosf", scope: !132, file: !132, line: 52, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!162 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !163, file: !132, line: 212)
!163 = !DISubprogram(name: "cosh", linkageName: "_ZL4coshf", scope: !132, file: !132, line: 54, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!164 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !165, file: !132, line: 213)
!165 = !DISubprogram(name: "erf", linkageName: "_ZL3erff", scope: !132, file: !132, line: 58, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!166 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !167, file: !132, line: 214)
!167 = !DISubprogram(name: "erfc", linkageName: "_ZL4erfcf", scope: !132, file: !132, line: 56, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!168 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !169, file: !132, line: 215)
!169 = !DISubprogram(name: "exp", linkageName: "_ZL3expf", scope: !132, file: !132, line: 62, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!170 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !171, file: !132, line: 216)
!171 = !DISubprogram(name: "exp2", linkageName: "_ZL4exp2f", scope: !132, file: !132, line: 60, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!172 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !173, file: !132, line: 217)
!173 = !DISubprogram(name: "expm1", linkageName: "_ZL5expm1f", scope: !132, file: !132, line: 64, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!174 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !175, file: !132, line: 218)
!175 = !DISubprogram(name: "fabs", linkageName: "_ZL4fabsf", scope: !132, file: !132, line: 66, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!176 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !177, file: !132, line: 219)
!177 = !DISubprogram(name: "fdim", linkageName: "_ZL4fdimff", scope: !132, file: !132, line: 68, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!178 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !179, file: !132, line: 220)
!179 = !DISubprogram(name: "floor", linkageName: "_ZL5floorf", scope: !132, file: !132, line: 70, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!180 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !181, file: !132, line: 221)
!181 = !DISubprogram(name: "fma", linkageName: "_ZL3fmafff", scope: !132, file: !132, line: 72, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!182 = !DISubroutineType(types: !183)
!183 = !{!7, !7, !7, !7}
!184 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !185, file: !132, line: 222)
!185 = !DISubprogram(name: "fmax", linkageName: "_ZL4fmaxff", scope: !132, file: !132, line: 74, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!186 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !187, file: !132, line: 223)
!187 = !DISubprogram(name: "fmin", linkageName: "_ZL4fminff", scope: !132, file: !132, line: 76, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!188 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !189, file: !132, line: 224)
!189 = !DISubprogram(name: "fmod", linkageName: "_ZL4fmodff", scope: !132, file: !132, line: 78, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!190 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !191, file: !132, line: 225)
!191 = !DISubprogram(name: "fpclassify", linkageName: "_ZL10fpclassifyf", scope: !132, file: !132, line: 80, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!192 = !DISubroutineType(types: !193)
!193 = !{!135, !7}
!194 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !195, file: !132, line: 226)
!195 = !DISubprogram(name: "frexp", linkageName: "_ZL5frexpfPi", scope: !132, file: !132, line: 82, type: !196, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!196 = !DISubroutineType(types: !197)
!197 = !{!7, !7, !198}
!198 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !135, size: 64)
!199 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !200, file: !132, line: 227)
!200 = !DISubprogram(name: "hypot", linkageName: "_ZL5hypotff", scope: !132, file: !132, line: 84, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!201 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !202, file: !132, line: 228)
!202 = !DISubprogram(name: "ilogb", linkageName: "_ZL5ilogbf", scope: !132, file: !132, line: 86, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!203 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !204, file: !132, line: 229)
!204 = !DISubprogram(name: "isfinite", linkageName: "_ZL8isfinitef", scope: !132, file: !132, line: 91, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!205 = !DISubroutineType(types: !206)
!206 = !{!207, !7}
!207 = !DIBasicType(name: "bool", size: 8, encoding: DW_ATE_boolean)
!208 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !209, file: !132, line: 230)
!209 = !DISubprogram(name: "isgreater", linkageName: "_ZL9isgreaterff", scope: !132, file: !132, line: 95, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!210 = !DISubroutineType(types: !211)
!211 = !{!207, !7, !7}
!212 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !213, file: !132, line: 231)
!213 = !DISubprogram(name: "isgreaterequal", linkageName: "_ZL14isgreaterequalff", scope: !132, file: !132, line: 94, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!214 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !215, file: !132, line: 232)
!215 = !DISubprogram(name: "isinf", linkageName: "_ZL5isinff", scope: !132, file: !132, line: 100, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!216 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !217, file: !132, line: 233)
!217 = !DISubprogram(name: "isless", linkageName: "_ZL6islessff", scope: !132, file: !132, line: 104, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!218 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !219, file: !132, line: 234)
!219 = !DISubprogram(name: "islessequal", linkageName: "_ZL11islessequalff", scope: !132, file: !132, line: 103, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!220 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !221, file: !132, line: 235)
!221 = !DISubprogram(name: "islessgreater", linkageName: "_ZL13islessgreaterff", scope: !132, file: !132, line: 106, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!222 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !223, file: !132, line: 236)
!223 = !DISubprogram(name: "isnan", linkageName: "_ZL5isnanf", scope: !132, file: !132, line: 111, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!224 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !225, file: !132, line: 237)
!225 = !DISubprogram(name: "isnormal", linkageName: "_ZL8isnormalf", scope: !132, file: !132, line: 113, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!226 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !227, file: !132, line: 238)
!227 = !DISubprogram(name: "isunordered", linkageName: "_ZL11isunorderedff", scope: !132, file: !132, line: 115, type: !210, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!228 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !229, file: !132, line: 239)
!229 = !DISubprogram(name: "labs", linkageName: "_ZL4labsl", scope: !132, file: !132, line: 116, type: !230, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!230 = !DISubroutineType(types: !231)
!231 = !{!232, !232}
!232 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!233 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !234, file: !132, line: 240)
!234 = !DISubprogram(name: "ldexp", linkageName: "_ZL5ldexpfi", scope: !132, file: !132, line: 118, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!235 = !DISubroutineType(types: !236)
!236 = !{!7, !7, !135}
!237 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !238, file: !132, line: 241)
!238 = !DISubprogram(name: "lgamma", linkageName: "_ZL6lgammaf", scope: !132, file: !132, line: 120, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!239 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !240, file: !132, line: 242)
!240 = !DISubprogram(name: "llabs", linkageName: "_ZL5llabsx", scope: !132, file: !132, line: 121, type: !241, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!241 = !DISubroutineType(types: !242)
!242 = !{!243, !243}
!243 = !DIBasicType(name: "long long", size: 64, encoding: DW_ATE_signed)
!244 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !245, file: !132, line: 243)
!245 = !DISubprogram(name: "llrint", linkageName: "_ZL6llrintf", scope: !132, file: !132, line: 123, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!246 = !DISubroutineType(types: !247)
!247 = !{!243, !7}
!248 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !249, file: !132, line: 244)
!249 = !DISubprogram(name: "log", linkageName: "_ZL3logf", scope: !132, file: !132, line: 133, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!250 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !251, file: !132, line: 245)
!251 = !DISubprogram(name: "log10", linkageName: "_ZL5log10f", scope: !132, file: !132, line: 125, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!252 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !253, file: !132, line: 246)
!253 = !DISubprogram(name: "log1p", linkageName: "_ZL5log1pf", scope: !132, file: !132, line: 127, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!254 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !255, file: !132, line: 247)
!255 = !DISubprogram(name: "log2", linkageName: "_ZL4log2f", scope: !132, file: !132, line: 129, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!256 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !257, file: !132, line: 248)
!257 = !DISubprogram(name: "logb", linkageName: "_ZL4logbf", scope: !132, file: !132, line: 131, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!258 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !259, file: !132, line: 249)
!259 = !DISubprogram(name: "lrint", linkageName: "_ZL5lrintf", scope: !132, file: !132, line: 135, type: !260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!260 = !DISubroutineType(types: !261)
!261 = !{!232, !7}
!262 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !263, file: !132, line: 250)
!263 = !DISubprogram(name: "lround", linkageName: "_ZL6lroundf", scope: !132, file: !132, line: 137, type: !260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!264 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !265, file: !132, line: 251)
!265 = !DISubprogram(name: "llround", linkageName: "_ZL7llroundf", scope: !132, file: !132, line: 138, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!266 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !267, file: !132, line: 252)
!267 = !DISubprogram(name: "modf", linkageName: "_ZL4modffPf", scope: !132, file: !132, line: 140, type: !268, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!268 = !DISubroutineType(types: !269)
!269 = !{!7, !7, !6}
!270 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !271, file: !132, line: 253)
!271 = !DISubprogram(name: "nan", linkageName: "_ZL3nanPKc", scope: !132, file: !132, line: 141, type: !272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!272 = !DISubroutineType(types: !273)
!273 = !{!274, !275}
!274 = !DIBasicType(name: "double", size: 64, encoding: DW_ATE_float)
!275 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !276, size: 64)
!276 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !277)
!277 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!278 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !279, file: !132, line: 254)
!279 = !DISubprogram(name: "nanf", linkageName: "_ZL4nanfPKc", scope: !132, file: !132, line: 142, type: !280, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!280 = !DISubroutineType(types: !281)
!281 = !{!7, !275}
!282 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !283, file: !132, line: 255)
!283 = !DISubprogram(name: "nearbyint", linkageName: "_ZL9nearbyintf", scope: !132, file: !132, line: 144, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!284 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !285, file: !132, line: 256)
!285 = !DISubprogram(name: "nextafter", linkageName: "_ZL9nextafterff", scope: !132, file: !132, line: 146, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!286 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !287, file: !132, line: 257)
!287 = !DISubprogram(name: "pow", linkageName: "_ZL3powfi", scope: !132, file: !132, line: 150, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!288 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !289, file: !132, line: 258)
!289 = !DISubprogram(name: "remainder", linkageName: "_ZL9remainderff", scope: !132, file: !132, line: 152, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!290 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !291, file: !132, line: 259)
!291 = !DISubprogram(name: "remquo", linkageName: "_ZL6remquoffPi", scope: !132, file: !132, line: 154, type: !292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!292 = !DISubroutineType(types: !293)
!293 = !{!7, !7, !7, !198}
!294 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !295, file: !132, line: 260)
!295 = !DISubprogram(name: "rint", linkageName: "_ZL4rintf", scope: !132, file: !132, line: 156, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!296 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !297, file: !132, line: 261)
!297 = !DISubprogram(name: "round", linkageName: "_ZL5roundf", scope: !132, file: !132, line: 158, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!298 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !299, file: !132, line: 262)
!299 = !DISubprogram(name: "scalbln", linkageName: "_ZL7scalblnfl", scope: !132, file: !132, line: 160, type: !300, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!300 = !DISubroutineType(types: !301)
!301 = !{!7, !7, !232}
!302 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !303, file: !132, line: 263)
!303 = !DISubprogram(name: "scalbn", linkageName: "_ZL6scalbnfi", scope: !132, file: !132, line: 162, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!304 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !305, file: !132, line: 264)
!305 = !DISubprogram(name: "signbit", linkageName: "_ZL7signbitf", scope: !132, file: !132, line: 167, type: !205, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!306 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !307, file: !132, line: 265)
!307 = !DISubprogram(name: "sin", linkageName: "_ZL3sinf", scope: !132, file: !132, line: 169, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!308 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !309, file: !132, line: 266)
!309 = !DISubprogram(name: "sinh", linkageName: "_ZL4sinhf", scope: !132, file: !132, line: 171, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!310 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !311, file: !132, line: 267)
!311 = !DISubprogram(name: "sqrt", linkageName: "_ZL4sqrtf", scope: !132, file: !132, line: 173, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!312 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !313, file: !132, line: 268)
!313 = !DISubprogram(name: "tan", linkageName: "_ZL3tanf", scope: !132, file: !132, line: 175, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!314 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !315, file: !132, line: 269)
!315 = distinct !DISubprogram(name: "tanh", linkageName: "_ZL4tanhf", scope: !316, file: !316, line: 176, type: !138, scopeLine: 176, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !8, retainedNodes: !317)
!316 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_cmath.h", directory: "/home/john")
!317 = !{}
!318 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !319, file: !132, line: 270)
!319 = !DISubprogram(name: "tgamma", linkageName: "_ZL6tgammaf", scope: !132, file: !132, line: 179, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!320 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !321, file: !132, line: 271)
!321 = !DISubprogram(name: "trunc", linkageName: "_ZL5truncf", scope: !132, file: !132, line: 181, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!322 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !323, file: !325, line: 52)
!323 = !DISubprogram(name: "abs", scope: !324, file: !324, line: 980, type: !133, flags: DIFlagPrototyped, spFlags: 0)
!324 = !DIFile(filename: "/usr/include/stdlib.h", directory: "")
!325 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/bits/std_abs.h", directory: "")
!326 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !327, file: !331, line: 89)
!327 = !DISubprogram(name: "acos", scope: !328, file: !328, line: 53, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!328 = !DIFile(filename: "/usr/include/bits/mathcalls.h", directory: "")
!329 = !DISubroutineType(types: !330)
!330 = !{!274, !274}
!331 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cmath", directory: "")
!332 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !333, file: !331, line: 108)
!333 = !DISubprogram(name: "asin", scope: !328, file: !328, line: 55, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!334 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !335, file: !331, line: 127)
!335 = !DISubprogram(name: "atan", scope: !328, file: !328, line: 57, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!336 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !337, file: !331, line: 146)
!337 = !DISubprogram(name: "atan2", scope: !328, file: !328, line: 59, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!338 = !DISubroutineType(types: !339)
!339 = !{!274, !274, !274}
!340 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !341, file: !331, line: 158)
!341 = !DISubprogram(name: "ceil", scope: !328, file: !328, line: 174, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!342 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !343, file: !331, line: 177)
!343 = !DISubprogram(name: "cos", scope: !328, file: !328, line: 62, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!344 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !345, file: !331, line: 196)
!345 = !DISubprogram(name: "cosh", scope: !328, file: !328, line: 71, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!346 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !347, file: !331, line: 215)
!347 = !DISubprogram(name: "exp", scope: !328, file: !328, line: 95, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!348 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !349, file: !331, line: 234)
!349 = !DISubprogram(name: "fabs", scope: !328, file: !328, line: 177, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!350 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !351, file: !331, line: 253)
!351 = !DISubprogram(name: "floor", scope: !328, file: !328, line: 180, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!352 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !353, file: !331, line: 272)
!353 = !DISubprogram(name: "fmod", scope: !328, file: !328, line: 183, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!354 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !355, file: !331, line: 284)
!355 = !DISubprogram(name: "frexp", scope: !328, file: !328, line: 98, type: !356, flags: DIFlagPrototyped, spFlags: 0)
!356 = !DISubroutineType(types: !357)
!357 = !{!274, !274, !198}
!358 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !359, file: !331, line: 303)
!359 = !DISubprogram(name: "ldexp", scope: !328, file: !328, line: 101, type: !360, flags: DIFlagPrototyped, spFlags: 0)
!360 = !DISubroutineType(types: !361)
!361 = !{!274, !274, !135}
!362 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !363, file: !331, line: 322)
!363 = !DISubprogram(name: "log", scope: !328, file: !328, line: 104, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!364 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !365, file: !331, line: 341)
!365 = !DISubprogram(name: "log10", scope: !328, file: !328, line: 107, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!366 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !367, file: !331, line: 360)
!367 = !DISubprogram(name: "modf", scope: !328, file: !328, line: 110, type: !368, flags: DIFlagPrototyped, spFlags: 0)
!368 = !DISubroutineType(types: !369)
!369 = !{!274, !274, !370}
!370 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !274, size: 64)
!371 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !372, file: !331, line: 372)
!372 = !DISubprogram(name: "pow", scope: !328, file: !328, line: 155, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!373 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !374, file: !331, line: 400)
!374 = !DISubprogram(name: "sin", scope: !328, file: !328, line: 64, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!375 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !376, file: !331, line: 419)
!376 = !DISubprogram(name: "sinh", scope: !328, file: !328, line: 73, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!377 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !378, file: !331, line: 438)
!378 = !DISubprogram(name: "sqrt", scope: !328, file: !328, line: 158, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!379 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !380, file: !331, line: 457)
!380 = !DISubprogram(name: "tan", scope: !328, file: !328, line: 66, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!381 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !382, file: !331, line: 476)
!382 = !DISubprogram(name: "tanh", scope: !328, file: !328, line: 75, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!383 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !384, file: !331, line: 1820)
!384 = !DISubprogram(name: "acosf", scope: !328, file: !328, line: 53, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!385 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !386, file: !331, line: 1823)
!386 = !DISubprogram(name: "acosl", scope: !328, file: !328, line: 53, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!387 = !DISubroutineType(types: !388)
!388 = !{!389, !389}
!389 = !DIBasicType(name: "long double", size: 64, encoding: DW_ATE_float)
!390 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !391, file: !331, line: 1827)
!391 = !DISubprogram(name: "asinf", scope: !328, file: !328, line: 55, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!392 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !393, file: !331, line: 1830)
!393 = !DISubprogram(name: "asinl", scope: !328, file: !328, line: 55, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!394 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !395, file: !331, line: 1834)
!395 = !DISubprogram(name: "atanf", scope: !328, file: !328, line: 57, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!396 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !397, file: !331, line: 1837)
!397 = !DISubprogram(name: "atanl", scope: !328, file: !328, line: 57, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!398 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !399, file: !331, line: 1841)
!399 = !DISubprogram(name: "atan2f", scope: !328, file: !328, line: 59, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!400 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !401, file: !331, line: 1844)
!401 = !DISubprogram(name: "atan2l", scope: !328, file: !328, line: 59, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!402 = !DISubroutineType(types: !403)
!403 = !{!389, !389, !389}
!404 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !405, file: !331, line: 1848)
!405 = !DISubprogram(name: "ceilf", scope: !328, file: !328, line: 174, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!406 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !407, file: !331, line: 1851)
!407 = !DISubprogram(name: "ceill", scope: !328, file: !328, line: 174, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!408 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !409, file: !331, line: 1855)
!409 = !DISubprogram(name: "cosf", scope: !328, file: !328, line: 62, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!410 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !411, file: !331, line: 1858)
!411 = !DISubprogram(name: "cosl", scope: !328, file: !328, line: 62, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!412 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !413, file: !331, line: 1862)
!413 = !DISubprogram(name: "coshf", scope: !328, file: !328, line: 71, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!414 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !415, file: !331, line: 1865)
!415 = !DISubprogram(name: "coshl", scope: !328, file: !328, line: 71, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!416 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !417, file: !331, line: 1869)
!417 = !DISubprogram(name: "expf", scope: !328, file: !328, line: 95, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!418 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !419, file: !331, line: 1872)
!419 = !DISubprogram(name: "expl", scope: !328, file: !328, line: 95, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!420 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !421, file: !331, line: 1876)
!421 = !DISubprogram(name: "fabsf", scope: !328, file: !328, line: 177, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!422 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !423, file: !331, line: 1879)
!423 = !DISubprogram(name: "fabsl", scope: !328, file: !328, line: 177, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!424 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !425, file: !331, line: 1883)
!425 = !DISubprogram(name: "floorf", scope: !328, file: !328, line: 180, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!426 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !427, file: !331, line: 1886)
!427 = !DISubprogram(name: "floorl", scope: !328, file: !328, line: 180, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!428 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !429, file: !331, line: 1890)
!429 = !DISubprogram(name: "fmodf", scope: !328, file: !328, line: 183, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!430 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !431, file: !331, line: 1893)
!431 = !DISubprogram(name: "fmodl", scope: !328, file: !328, line: 183, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!432 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !433, file: !331, line: 1897)
!433 = !DISubprogram(name: "frexpf", scope: !328, file: !328, line: 98, type: !196, flags: DIFlagPrototyped, spFlags: 0)
!434 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !435, file: !331, line: 1900)
!435 = !DISubprogram(name: "frexpl", scope: !328, file: !328, line: 98, type: !436, flags: DIFlagPrototyped, spFlags: 0)
!436 = !DISubroutineType(types: !437)
!437 = !{!389, !389, !198}
!438 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !439, file: !331, line: 1904)
!439 = !DISubprogram(name: "ldexpf", scope: !328, file: !328, line: 101, type: !235, flags: DIFlagPrototyped, spFlags: 0)
!440 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !441, file: !331, line: 1907)
!441 = !DISubprogram(name: "ldexpl", scope: !328, file: !328, line: 101, type: !442, flags: DIFlagPrototyped, spFlags: 0)
!442 = !DISubroutineType(types: !443)
!443 = !{!389, !389, !135}
!444 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !445, file: !331, line: 1911)
!445 = !DISubprogram(name: "logf", scope: !328, file: !328, line: 104, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!446 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !447, file: !331, line: 1914)
!447 = !DISubprogram(name: "logl", scope: !328, file: !328, line: 104, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!448 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !449, file: !331, line: 1918)
!449 = !DISubprogram(name: "log10f", scope: !328, file: !328, line: 107, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!450 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !451, file: !331, line: 1921)
!451 = !DISubprogram(name: "log10l", scope: !328, file: !328, line: 107, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!452 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !453, file: !331, line: 1925)
!453 = !DISubprogram(name: "modff", scope: !328, file: !328, line: 110, type: !268, flags: DIFlagPrototyped, spFlags: 0)
!454 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !455, file: !331, line: 1928)
!455 = !DISubprogram(name: "modfl", scope: !328, file: !328, line: 110, type: !456, flags: DIFlagPrototyped, spFlags: 0)
!456 = !DISubroutineType(types: !457)
!457 = !{!389, !389, !458}
!458 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !389, size: 64)
!459 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !460, file: !331, line: 1932)
!460 = !DISubprogram(name: "powf", scope: !328, file: !328, line: 155, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!461 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !462, file: !331, line: 1935)
!462 = !DISubprogram(name: "powl", scope: !328, file: !328, line: 155, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!463 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !464, file: !331, line: 1939)
!464 = !DISubprogram(name: "sinf", scope: !328, file: !328, line: 64, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!465 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !466, file: !331, line: 1942)
!466 = !DISubprogram(name: "sinl", scope: !328, file: !328, line: 64, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!467 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !468, file: !331, line: 1946)
!468 = !DISubprogram(name: "sinhf", scope: !328, file: !328, line: 73, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!469 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !470, file: !331, line: 1949)
!470 = !DISubprogram(name: "sinhl", scope: !328, file: !328, line: 73, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!471 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !472, file: !331, line: 1953)
!472 = !DISubprogram(name: "sqrtf", scope: !328, file: !328, line: 158, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!473 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !474, file: !331, line: 1956)
!474 = !DISubprogram(name: "sqrtl", scope: !328, file: !328, line: 158, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!475 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !476, file: !331, line: 1960)
!476 = !DISubprogram(name: "tanf", scope: !328, file: !328, line: 66, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!477 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !478, file: !331, line: 1963)
!478 = !DISubprogram(name: "tanl", scope: !328, file: !328, line: 66, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!479 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !480, file: !331, line: 1967)
!480 = !DISubprogram(name: "tanhf", scope: !328, file: !328, line: 75, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!481 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !482, file: !331, line: 1970)
!482 = !DISubprogram(name: "tanhl", scope: !328, file: !328, line: 75, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!483 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !484, file: !331, line: 2085)
!484 = !DIDerivedType(tag: DW_TAG_typedef, name: "double_t", file: !485, line: 164, baseType: !274)
!485 = !DIFile(filename: "/usr/include/math.h", directory: "")
!486 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !487, file: !331, line: 2086)
!487 = !DIDerivedType(tag: DW_TAG_typedef, name: "float_t", file: !485, line: 163, baseType: !7)
!488 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !489, file: !331, line: 2090)
!489 = !DISubprogram(name: "acosh", scope: !328, file: !328, line: 85, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!490 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !491, file: !331, line: 2091)
!491 = !DISubprogram(name: "acoshf", scope: !328, file: !328, line: 85, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!492 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !493, file: !331, line: 2092)
!493 = !DISubprogram(name: "acoshl", scope: !328, file: !328, line: 85, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!494 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !495, file: !331, line: 2094)
!495 = !DISubprogram(name: "asinh", scope: !328, file: !328, line: 87, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!496 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !497, file: !331, line: 2095)
!497 = !DISubprogram(name: "asinhf", scope: !328, file: !328, line: 87, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!498 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !499, file: !331, line: 2096)
!499 = !DISubprogram(name: "asinhl", scope: !328, file: !328, line: 87, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!500 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !501, file: !331, line: 2098)
!501 = !DISubprogram(name: "atanh", scope: !328, file: !328, line: 89, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!502 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !503, file: !331, line: 2099)
!503 = !DISubprogram(name: "atanhf", scope: !328, file: !328, line: 89, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!504 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !505, file: !331, line: 2100)
!505 = !DISubprogram(name: "atanhl", scope: !328, file: !328, line: 89, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!506 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !507, file: !331, line: 2102)
!507 = !DISubprogram(name: "cbrt", scope: !328, file: !328, line: 167, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!508 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !509, file: !331, line: 2103)
!509 = !DISubprogram(name: "cbrtf", scope: !328, file: !328, line: 167, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!510 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !511, file: !331, line: 2104)
!511 = !DISubprogram(name: "cbrtl", scope: !328, file: !328, line: 167, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!512 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !513, file: !331, line: 2106)
!513 = !DISubprogram(name: "copysign", scope: !328, file: !328, line: 213, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!514 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !515, file: !331, line: 2107)
!515 = !DISubprogram(name: "copysignf", scope: !328, file: !328, line: 213, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!516 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !517, file: !331, line: 2108)
!517 = !DISubprogram(name: "copysignl", scope: !328, file: !328, line: 213, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!518 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !519, file: !331, line: 2110)
!519 = !DISubprogram(name: "erf", scope: !328, file: !328, line: 246, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!520 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !521, file: !331, line: 2111)
!521 = !DISubprogram(name: "erff", scope: !328, file: !328, line: 246, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!522 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !523, file: !331, line: 2112)
!523 = !DISubprogram(name: "erfl", scope: !328, file: !328, line: 246, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!524 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !525, file: !331, line: 2114)
!525 = !DISubprogram(name: "erfc", scope: !328, file: !328, line: 247, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!526 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !527, file: !331, line: 2115)
!527 = !DISubprogram(name: "erfcf", scope: !328, file: !328, line: 247, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!528 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !529, file: !331, line: 2116)
!529 = !DISubprogram(name: "erfcl", scope: !328, file: !328, line: 247, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!530 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !531, file: !331, line: 2118)
!531 = !DISubprogram(name: "exp2", scope: !328, file: !328, line: 145, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!532 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !533, file: !331, line: 2119)
!533 = !DISubprogram(name: "exp2f", scope: !328, file: !328, line: 145, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!534 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !535, file: !331, line: 2120)
!535 = !DISubprogram(name: "exp2l", scope: !328, file: !328, line: 145, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!536 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !537, file: !331, line: 2122)
!537 = !DISubprogram(name: "expm1", scope: !328, file: !328, line: 134, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!538 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !539, file: !331, line: 2123)
!539 = !DISubprogram(name: "expm1f", scope: !328, file: !328, line: 134, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!540 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !541, file: !331, line: 2124)
!541 = !DISubprogram(name: "expm1l", scope: !328, file: !328, line: 134, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!542 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !543, file: !331, line: 2126)
!543 = !DISubprogram(name: "fdim", scope: !328, file: !328, line: 344, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!544 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !545, file: !331, line: 2127)
!545 = !DISubprogram(name: "fdimf", scope: !328, file: !328, line: 344, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!546 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !547, file: !331, line: 2128)
!547 = !DISubprogram(name: "fdiml", scope: !328, file: !328, line: 344, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!548 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !549, file: !331, line: 2130)
!549 = !DISubprogram(name: "fma", scope: !328, file: !328, line: 355, type: !550, flags: DIFlagPrototyped, spFlags: 0)
!550 = !DISubroutineType(types: !551)
!551 = !{!274, !274, !274, !274}
!552 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !553, file: !331, line: 2131)
!553 = !DISubprogram(name: "fmaf", scope: !328, file: !328, line: 355, type: !182, flags: DIFlagPrototyped, spFlags: 0)
!554 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !555, file: !331, line: 2132)
!555 = !DISubprogram(name: "fmal", scope: !328, file: !328, line: 355, type: !556, flags: DIFlagPrototyped, spFlags: 0)
!556 = !DISubroutineType(types: !557)
!557 = !{!389, !389, !389, !389}
!558 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !559, file: !331, line: 2134)
!559 = !DISubprogram(name: "fmax", scope: !328, file: !328, line: 348, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!560 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !561, file: !331, line: 2135)
!561 = !DISubprogram(name: "fmaxf", scope: !328, file: !328, line: 348, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!562 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !563, file: !331, line: 2136)
!563 = !DISubprogram(name: "fmaxl", scope: !328, file: !328, line: 348, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!564 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !565, file: !331, line: 2138)
!565 = !DISubprogram(name: "fmin", scope: !328, file: !328, line: 351, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!566 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !567, file: !331, line: 2139)
!567 = !DISubprogram(name: "fminf", scope: !328, file: !328, line: 351, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!568 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !569, file: !331, line: 2140)
!569 = !DISubprogram(name: "fminl", scope: !328, file: !328, line: 351, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!570 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !571, file: !331, line: 2142)
!571 = !DISubprogram(name: "hypot", scope: !328, file: !328, line: 162, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!572 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !573, file: !331, line: 2143)
!573 = !DISubprogram(name: "hypotf", scope: !328, file: !328, line: 162, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!574 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !575, file: !331, line: 2144)
!575 = !DISubprogram(name: "hypotl", scope: !328, file: !328, line: 162, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!576 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !577, file: !331, line: 2146)
!577 = !DISubprogram(name: "ilogb", scope: !328, file: !328, line: 298, type: !578, flags: DIFlagPrototyped, spFlags: 0)
!578 = !DISubroutineType(types: !579)
!579 = !{!135, !274}
!580 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !581, file: !331, line: 2147)
!581 = !DISubprogram(name: "ilogbf", scope: !328, file: !328, line: 298, type: !192, flags: DIFlagPrototyped, spFlags: 0)
!582 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !583, file: !331, line: 2148)
!583 = !DISubprogram(name: "ilogbl", scope: !328, file: !328, line: 298, type: !584, flags: DIFlagPrototyped, spFlags: 0)
!584 = !DISubroutineType(types: !585)
!585 = !{!135, !389}
!586 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !587, file: !331, line: 2150)
!587 = !DISubprogram(name: "lgamma", scope: !328, file: !328, line: 248, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!588 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !589, file: !331, line: 2151)
!589 = !DISubprogram(name: "lgammaf", scope: !328, file: !328, line: 248, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!590 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !591, file: !331, line: 2152)
!591 = !DISubprogram(name: "lgammal", scope: !328, file: !328, line: 248, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!592 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !593, file: !331, line: 2155)
!593 = !DISubprogram(name: "llrint", scope: !328, file: !328, line: 334, type: !594, flags: DIFlagPrototyped, spFlags: 0)
!594 = !DISubroutineType(types: !595)
!595 = !{!243, !274}
!596 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !597, file: !331, line: 2156)
!597 = !DISubprogram(name: "llrintf", scope: !328, file: !328, line: 334, type: !246, flags: DIFlagPrototyped, spFlags: 0)
!598 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !599, file: !331, line: 2157)
!599 = !DISubprogram(name: "llrintl", scope: !328, file: !328, line: 334, type: !600, flags: DIFlagPrototyped, spFlags: 0)
!600 = !DISubroutineType(types: !601)
!601 = !{!243, !389}
!602 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !603, file: !331, line: 2159)
!603 = !DISubprogram(name: "llround", scope: !328, file: !328, line: 340, type: !594, flags: DIFlagPrototyped, spFlags: 0)
!604 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !605, file: !331, line: 2160)
!605 = !DISubprogram(name: "llroundf", scope: !328, file: !328, line: 340, type: !246, flags: DIFlagPrototyped, spFlags: 0)
!606 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !607, file: !331, line: 2161)
!607 = !DISubprogram(name: "llroundl", scope: !328, file: !328, line: 340, type: !600, flags: DIFlagPrototyped, spFlags: 0)
!608 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !609, file: !331, line: 2164)
!609 = !DISubprogram(name: "log1p", scope: !328, file: !328, line: 137, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!610 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !611, file: !331, line: 2165)
!611 = !DISubprogram(name: "log1pf", scope: !328, file: !328, line: 137, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!612 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !613, file: !331, line: 2166)
!613 = !DISubprogram(name: "log1pl", scope: !328, file: !328, line: 137, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!614 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !615, file: !331, line: 2168)
!615 = !DISubprogram(name: "log2", scope: !328, file: !328, line: 148, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!616 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !617, file: !331, line: 2169)
!617 = !DISubprogram(name: "log2f", scope: !328, file: !328, line: 148, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!618 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !619, file: !331, line: 2170)
!619 = !DISubprogram(name: "log2l", scope: !328, file: !328, line: 148, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!620 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !621, file: !331, line: 2172)
!621 = !DISubprogram(name: "logb", scope: !328, file: !328, line: 140, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!622 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !623, file: !331, line: 2173)
!623 = !DISubprogram(name: "logbf", scope: !328, file: !328, line: 140, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!624 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !625, file: !331, line: 2174)
!625 = !DISubprogram(name: "logbl", scope: !328, file: !328, line: 140, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!626 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !627, file: !331, line: 2176)
!627 = !DISubprogram(name: "lrint", scope: !328, file: !328, line: 332, type: !628, flags: DIFlagPrototyped, spFlags: 0)
!628 = !DISubroutineType(types: !629)
!629 = !{!232, !274}
!630 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !631, file: !331, line: 2177)
!631 = !DISubprogram(name: "lrintf", scope: !328, file: !328, line: 332, type: !260, flags: DIFlagPrototyped, spFlags: 0)
!632 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !633, file: !331, line: 2178)
!633 = !DISubprogram(name: "lrintl", scope: !328, file: !328, line: 332, type: !634, flags: DIFlagPrototyped, spFlags: 0)
!634 = !DISubroutineType(types: !635)
!635 = !{!232, !389}
!636 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !637, file: !331, line: 2180)
!637 = !DISubprogram(name: "lround", scope: !328, file: !328, line: 338, type: !628, flags: DIFlagPrototyped, spFlags: 0)
!638 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !639, file: !331, line: 2181)
!639 = !DISubprogram(name: "lroundf", scope: !328, file: !328, line: 338, type: !260, flags: DIFlagPrototyped, spFlags: 0)
!640 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !641, file: !331, line: 2182)
!641 = !DISubprogram(name: "lroundl", scope: !328, file: !328, line: 338, type: !634, flags: DIFlagPrototyped, spFlags: 0)
!642 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !643, file: !331, line: 2184)
!643 = !DISubprogram(name: "nan", scope: !328, file: !328, line: 218, type: !272, flags: DIFlagPrototyped, spFlags: 0)
!644 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !645, file: !331, line: 2185)
!645 = !DISubprogram(name: "nanf", scope: !328, file: !328, line: 218, type: !280, flags: DIFlagPrototyped, spFlags: 0)
!646 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !647, file: !331, line: 2186)
!647 = !DISubprogram(name: "nanl", scope: !328, file: !328, line: 218, type: !648, flags: DIFlagPrototyped, spFlags: 0)
!648 = !DISubroutineType(types: !649)
!649 = !{!389, !275}
!650 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !651, file: !331, line: 2188)
!651 = !DISubprogram(name: "nearbyint", scope: !328, file: !328, line: 312, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!652 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !653, file: !331, line: 2189)
!653 = !DISubprogram(name: "nearbyintf", scope: !328, file: !328, line: 312, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!654 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !655, file: !331, line: 2190)
!655 = !DISubprogram(name: "nearbyintl", scope: !328, file: !328, line: 312, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!656 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !657, file: !331, line: 2192)
!657 = !DISubprogram(name: "nextafter", scope: !328, file: !328, line: 277, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!658 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !659, file: !331, line: 2193)
!659 = !DISubprogram(name: "nextafterf", scope: !328, file: !328, line: 277, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!660 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !661, file: !331, line: 2194)
!661 = !DISubprogram(name: "nextafterl", scope: !328, file: !328, line: 277, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!662 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !663, file: !331, line: 2196)
!663 = !DISubprogram(name: "nexttoward", scope: !328, file: !328, line: 279, type: !664, flags: DIFlagPrototyped, spFlags: 0)
!664 = !DISubroutineType(types: !665)
!665 = !{!274, !274, !389}
!666 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !667, file: !331, line: 2197)
!667 = !DISubprogram(name: "nexttowardf", scope: !328, file: !328, line: 279, type: !668, flags: DIFlagPrototyped, spFlags: 0)
!668 = !DISubroutineType(types: !669)
!669 = !{!7, !7, !389}
!670 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !671, file: !331, line: 2198)
!671 = !DISubprogram(name: "nexttowardl", scope: !328, file: !328, line: 279, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!672 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !673, file: !331, line: 2200)
!673 = !DISubprogram(name: "remainder", scope: !328, file: !328, line: 290, type: !338, flags: DIFlagPrototyped, spFlags: 0)
!674 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !675, file: !331, line: 2201)
!675 = !DISubprogram(name: "remainderf", scope: !328, file: !328, line: 290, type: !150, flags: DIFlagPrototyped, spFlags: 0)
!676 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !677, file: !331, line: 2202)
!677 = !DISubprogram(name: "remainderl", scope: !328, file: !328, line: 290, type: !402, flags: DIFlagPrototyped, spFlags: 0)
!678 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !679, file: !331, line: 2204)
!679 = !DISubprogram(name: "remquo", scope: !328, file: !328, line: 325, type: !680, flags: DIFlagPrototyped, spFlags: 0)
!680 = !DISubroutineType(types: !681)
!681 = !{!274, !274, !274, !198}
!682 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !683, file: !331, line: 2205)
!683 = !DISubprogram(name: "remquof", scope: !328, file: !328, line: 325, type: !292, flags: DIFlagPrototyped, spFlags: 0)
!684 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !685, file: !331, line: 2206)
!685 = !DISubprogram(name: "remquol", scope: !328, file: !328, line: 325, type: !686, flags: DIFlagPrototyped, spFlags: 0)
!686 = !DISubroutineType(types: !687)
!687 = !{!389, !389, !389, !198}
!688 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !689, file: !331, line: 2208)
!689 = !DISubprogram(name: "rint", scope: !328, file: !328, line: 274, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!690 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !691, file: !331, line: 2209)
!691 = !DISubprogram(name: "rintf", scope: !328, file: !328, line: 274, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!692 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !693, file: !331, line: 2210)
!693 = !DISubprogram(name: "rintl", scope: !328, file: !328, line: 274, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!694 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !695, file: !331, line: 2212)
!695 = !DISubprogram(name: "round", scope: !328, file: !328, line: 316, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!696 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !697, file: !331, line: 2213)
!697 = !DISubprogram(name: "roundf", scope: !328, file: !328, line: 316, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!698 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !699, file: !331, line: 2214)
!699 = !DISubprogram(name: "roundl", scope: !328, file: !328, line: 316, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!700 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !701, file: !331, line: 2216)
!701 = !DISubprogram(name: "scalbln", scope: !328, file: !328, line: 308, type: !702, flags: DIFlagPrototyped, spFlags: 0)
!702 = !DISubroutineType(types: !703)
!703 = !{!274, !274, !232}
!704 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !705, file: !331, line: 2217)
!705 = !DISubprogram(name: "scalblnf", scope: !328, file: !328, line: 308, type: !300, flags: DIFlagPrototyped, spFlags: 0)
!706 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !707, file: !331, line: 2218)
!707 = !DISubprogram(name: "scalblnl", scope: !328, file: !328, line: 308, type: !708, flags: DIFlagPrototyped, spFlags: 0)
!708 = !DISubroutineType(types: !709)
!709 = !{!389, !389, !232}
!710 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !711, file: !331, line: 2220)
!711 = !DISubprogram(name: "scalbn", scope: !328, file: !328, line: 294, type: !360, flags: DIFlagPrototyped, spFlags: 0)
!712 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !713, file: !331, line: 2221)
!713 = !DISubprogram(name: "scalbnf", scope: !328, file: !328, line: 294, type: !235, flags: DIFlagPrototyped, spFlags: 0)
!714 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !715, file: !331, line: 2222)
!715 = !DISubprogram(name: "scalbnl", scope: !328, file: !328, line: 294, type: !442, flags: DIFlagPrototyped, spFlags: 0)
!716 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !717, file: !331, line: 2224)
!717 = !DISubprogram(name: "tgamma", scope: !328, file: !328, line: 253, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!718 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !719, file: !331, line: 2225)
!719 = !DISubprogram(name: "tgammaf", scope: !328, file: !328, line: 253, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!720 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !721, file: !331, line: 2226)
!721 = !DISubprogram(name: "tgammal", scope: !328, file: !328, line: 253, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!722 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !723, file: !331, line: 2228)
!723 = !DISubprogram(name: "trunc", scope: !328, file: !328, line: 320, type: !329, flags: DIFlagPrototyped, spFlags: 0)
!724 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !725, file: !331, line: 2229)
!725 = !DISubprogram(name: "truncf", scope: !328, file: !328, line: 320, type: !138, flags: DIFlagPrototyped, spFlags: 0)
!726 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !727, file: !331, line: 2230)
!727 = !DISubprogram(name: "truncl", scope: !328, file: !328, line: 320, type: !387, flags: DIFlagPrototyped, spFlags: 0)
!728 = !DIImportedEntity(tag: DW_TAG_imported_module, scope: !729, entity: !730, file: !731, line: 58)
!729 = !DINamespace(name: "__gnu_debug", scope: null)
!730 = !DINamespace(name: "__debug", scope: !130)
!731 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/debug/debug.h", directory: "")
!732 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !733, file: !735, line: 131)
!733 = !DIDerivedType(tag: DW_TAG_typedef, name: "div_t", file: !324, line: 63, baseType: !734)
!734 = !DICompositeType(tag: DW_TAG_structure_type, file: !324, line: 59, size: 64, flags: DIFlagFwdDecl, identifier: "_ZTS5div_t")
!735 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/cstdlib", directory: "")
!736 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !737, file: !735, line: 132)
!737 = !DIDerivedType(tag: DW_TAG_typedef, name: "ldiv_t", file: !324, line: 71, baseType: !738)
!738 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !324, line: 67, size: 128, flags: DIFlagTypePassByValue, elements: !739, identifier: "_ZTS6ldiv_t")
!739 = !{!740, !741}
!740 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !738, file: !324, line: 69, baseType: !232, size: 64)
!741 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !738, file: !324, line: 70, baseType: !232, size: 64, offset: 64)
!742 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !743, file: !735, line: 134)
!743 = !DISubprogram(name: "abort", scope: !324, file: !324, line: 730, type: !744, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!744 = !DISubroutineType(types: !745)
!745 = !{null}
!746 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !747, file: !735, line: 136)
!747 = !DISubprogram(name: "aligned_alloc", scope: !324, file: !324, line: 724, type: !748, flags: DIFlagPrototyped, spFlags: 0)
!748 = !DISubroutineType(types: !749)
!749 = !{!750, !751, !751}
!750 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!751 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !752, line: 18, baseType: !753)
!752 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__stddef_size_t.h", directory: "/home/john")
!753 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!754 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !755, file: !735, line: 138)
!755 = !DISubprogram(name: "atexit", scope: !324, file: !324, line: 734, type: !756, flags: DIFlagPrototyped, spFlags: 0)
!756 = !DISubroutineType(types: !757)
!757 = !{!135, !758}
!758 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !744, size: 64)
!759 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !760, file: !735, line: 141)
!760 = !DISubprogram(name: "at_quick_exit", scope: !324, file: !324, line: 739, type: !756, flags: DIFlagPrototyped, spFlags: 0)
!761 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !762, file: !735, line: 144)
!762 = !DISubprogram(name: "atof", scope: !324, file: !324, line: 102, type: !272, flags: DIFlagPrototyped, spFlags: 0)
!763 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !764, file: !735, line: 145)
!764 = !DISubprogram(name: "atoi", scope: !324, file: !324, line: 105, type: !765, flags: DIFlagPrototyped, spFlags: 0)
!765 = !DISubroutineType(types: !766)
!766 = !{!135, !275}
!767 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !768, file: !735, line: 146)
!768 = !DISubprogram(name: "atol", scope: !324, file: !324, line: 108, type: !769, flags: DIFlagPrototyped, spFlags: 0)
!769 = !DISubroutineType(types: !770)
!770 = !{!232, !275}
!771 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !772, file: !735, line: 147)
!772 = !DISubprogram(name: "bsearch", scope: !324, file: !324, line: 960, type: !773, flags: DIFlagPrototyped, spFlags: 0)
!773 = !DISubroutineType(types: !774)
!774 = !{!750, !775, !775, !751, !751, !777}
!775 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !776, size: 64)
!776 = !DIDerivedType(tag: DW_TAG_const_type, baseType: null)
!777 = !DIDerivedType(tag: DW_TAG_typedef, name: "__compar_fn_t", file: !324, line: 948, baseType: !778)
!778 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !779, size: 64)
!779 = !DISubroutineType(types: !780)
!780 = !{!135, !775, !775}
!781 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !782, file: !735, line: 148)
!782 = !DISubprogram(name: "calloc", scope: !324, file: !324, line: 675, type: !748, flags: DIFlagPrototyped, spFlags: 0)
!783 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !784, file: !735, line: 149)
!784 = !DISubprogram(name: "div", scope: !324, file: !324, line: 992, type: !785, flags: DIFlagPrototyped, spFlags: 0)
!785 = !DISubroutineType(types: !786)
!786 = !{!733, !135, !135}
!787 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !788, file: !735, line: 150)
!788 = !DISubprogram(name: "exit", scope: !324, file: !324, line: 756, type: !789, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!789 = !DISubroutineType(types: !790)
!790 = !{null, !135}
!791 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !792, file: !735, line: 151)
!792 = !DISubprogram(name: "free", scope: !324, file: !324, line: 687, type: !793, flags: DIFlagPrototyped, spFlags: 0)
!793 = !DISubroutineType(types: !794)
!794 = !{null, !750}
!795 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !796, file: !735, line: 152)
!796 = !DISubprogram(name: "getenv", scope: !324, file: !324, line: 773, type: !797, flags: DIFlagPrototyped, spFlags: 0)
!797 = !DISubroutineType(types: !798)
!798 = !{!799, !275}
!799 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !277, size: 64)
!800 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !801, file: !735, line: 153)
!801 = !DISubprogram(name: "labs", scope: !324, file: !324, line: 981, type: !230, flags: DIFlagPrototyped, spFlags: 0)
!802 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !803, file: !735, line: 154)
!803 = !DISubprogram(name: "ldiv", scope: !324, file: !324, line: 994, type: !804, flags: DIFlagPrototyped, spFlags: 0)
!804 = !DISubroutineType(types: !805)
!805 = !{!737, !232, !232}
!806 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !807, file: !735, line: 155)
!807 = !DISubprogram(name: "malloc", scope: !324, file: !324, line: 672, type: !808, flags: DIFlagPrototyped, spFlags: 0)
!808 = !DISubroutineType(types: !809)
!809 = !{!750, !751}
!810 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !811, file: !735, line: 157)
!811 = !DISubprogram(name: "mblen", scope: !324, file: !324, line: 1062, type: !812, flags: DIFlagPrototyped, spFlags: 0)
!812 = !DISubroutineType(types: !813)
!813 = !{!135, !275, !751}
!814 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !815, file: !735, line: 158)
!815 = !DISubprogram(name: "mbstowcs", scope: !324, file: !324, line: 1073, type: !816, flags: DIFlagPrototyped, spFlags: 0)
!816 = !DISubroutineType(types: !817)
!817 = !{!751, !818, !821, !751}
!818 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !819)
!819 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !820, size: 64)
!820 = !DIBasicType(name: "wchar_t", size: 32, encoding: DW_ATE_signed)
!821 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !275)
!822 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !823, file: !735, line: 159)
!823 = !DISubprogram(name: "mbtowc", scope: !324, file: !324, line: 1065, type: !824, flags: DIFlagPrototyped, spFlags: 0)
!824 = !DISubroutineType(types: !825)
!825 = !{!135, !818, !821, !751}
!826 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !827, file: !735, line: 161)
!827 = !DISubprogram(name: "qsort", scope: !324, file: !324, line: 970, type: !828, flags: DIFlagPrototyped, spFlags: 0)
!828 = !DISubroutineType(types: !829)
!829 = !{null, !750, !751, !751, !777}
!830 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !831, file: !735, line: 164)
!831 = !DISubprogram(name: "quick_exit", scope: !324, file: !324, line: 762, type: !789, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!832 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !833, file: !735, line: 167)
!833 = !DISubprogram(name: "rand", scope: !324, file: !324, line: 573, type: !834, flags: DIFlagPrototyped, spFlags: 0)
!834 = !DISubroutineType(types: !835)
!835 = !{!135}
!836 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !837, file: !735, line: 168)
!837 = !DISubprogram(name: "realloc", scope: !324, file: !324, line: 683, type: !838, flags: DIFlagPrototyped, spFlags: 0)
!838 = !DISubroutineType(types: !839)
!839 = !{!750, !750, !751}
!840 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !841, file: !735, line: 169)
!841 = !DISubprogram(name: "srand", scope: !324, file: !324, line: 575, type: !842, flags: DIFlagPrototyped, spFlags: 0)
!842 = !DISubroutineType(types: !843)
!843 = !{null, !47}
!844 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !845, file: !735, line: 170)
!845 = !DISubprogram(name: "strtod", scope: !324, file: !324, line: 118, type: !846, flags: DIFlagPrototyped, spFlags: 0)
!846 = !DISubroutineType(types: !847)
!847 = !{!274, !821, !848}
!848 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !849)
!849 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !799, size: 64)
!850 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !851, file: !735, line: 171)
!851 = !DISubprogram(name: "strtol", linkageName: "__isoc23_strtol", scope: !324, file: !324, line: 215, type: !852, flags: DIFlagPrototyped, spFlags: 0)
!852 = !DISubroutineType(types: !853)
!853 = !{!232, !821, !848, !135}
!854 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !855, file: !735, line: 172)
!855 = !DISubprogram(name: "strtoul", linkageName: "__isoc23_strtoul", scope: !324, file: !324, line: 219, type: !856, flags: DIFlagPrototyped, spFlags: 0)
!856 = !DISubroutineType(types: !857)
!857 = !{!753, !821, !848, !135}
!858 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !859, file: !735, line: 173)
!859 = !DISubprogram(name: "system", scope: !324, file: !324, line: 923, type: !765, flags: DIFlagPrototyped, spFlags: 0)
!860 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !861, file: !735, line: 175)
!861 = !DISubprogram(name: "wcstombs", scope: !324, file: !324, line: 1077, type: !862, flags: DIFlagPrototyped, spFlags: 0)
!862 = !DISubroutineType(types: !863)
!863 = !{!751, !864, !865, !751}
!864 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !799)
!865 = !DIDerivedType(tag: DW_TAG_restrict_type, baseType: !866)
!866 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !867, size: 64)
!867 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !820)
!868 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !869, file: !735, line: 176)
!869 = !DISubprogram(name: "wctomb", scope: !324, file: !324, line: 1069, type: !870, flags: DIFlagPrototyped, spFlags: 0)
!870 = !DISubroutineType(types: !871)
!871 = !{!135, !799, !820}
!872 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !874, file: !735, line: 204)
!873 = !DINamespace(name: "__gnu_cxx", scope: null)
!874 = !DIDerivedType(tag: DW_TAG_typedef, name: "lldiv_t", file: !324, line: 81, baseType: !875)
!875 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !324, line: 77, size: 128, flags: DIFlagTypePassByValue, elements: !876, identifier: "_ZTS7lldiv_t")
!876 = !{!877, !878}
!877 = !DIDerivedType(tag: DW_TAG_member, name: "quot", scope: !875, file: !324, line: 79, baseType: !243, size: 64)
!878 = !DIDerivedType(tag: DW_TAG_member, name: "rem", scope: !875, file: !324, line: 80, baseType: !243, size: 64, offset: 64)
!879 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !880, file: !735, line: 210)
!880 = !DISubprogram(name: "_Exit", scope: !324, file: !324, line: 768, type: !789, flags: DIFlagPrototyped | DIFlagNoReturn, spFlags: 0)
!881 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !882, file: !735, line: 214)
!882 = !DISubprogram(name: "llabs", scope: !324, file: !324, line: 984, type: !241, flags: DIFlagPrototyped, spFlags: 0)
!883 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !884, file: !735, line: 220)
!884 = !DISubprogram(name: "lldiv", scope: !324, file: !324, line: 998, type: !885, flags: DIFlagPrototyped, spFlags: 0)
!885 = !DISubroutineType(types: !886)
!886 = !{!874, !243, !243}
!887 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !888, file: !735, line: 231)
!888 = !DISubprogram(name: "atoll", scope: !324, file: !324, line: 113, type: !889, flags: DIFlagPrototyped, spFlags: 0)
!889 = !DISubroutineType(types: !890)
!890 = !{!243, !275}
!891 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !892, file: !735, line: 232)
!892 = !DISubprogram(name: "strtoll", linkageName: "__isoc23_strtoll", scope: !324, file: !324, line: 238, type: !893, flags: DIFlagPrototyped, spFlags: 0)
!893 = !DISubroutineType(types: !894)
!894 = !{!243, !821, !848, !135}
!895 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !896, file: !735, line: 233)
!896 = !DISubprogram(name: "strtoull", linkageName: "__isoc23_strtoull", scope: !324, file: !324, line: 243, type: !897, flags: DIFlagPrototyped, spFlags: 0)
!897 = !DISubroutineType(types: !898)
!898 = !{!17, !821, !848, !135}
!899 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !900, file: !735, line: 235)
!900 = !DISubprogram(name: "strtof", scope: !324, file: !324, line: 124, type: !901, flags: DIFlagPrototyped, spFlags: 0)
!901 = !DISubroutineType(types: !902)
!902 = !{!7, !821, !848}
!903 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !873, entity: !904, file: !735, line: 236)
!904 = !DISubprogram(name: "strtold", scope: !324, file: !324, line: 127, type: !905, flags: DIFlagPrototyped, spFlags: 0)
!905 = !DISubroutineType(types: !906)
!906 = !{!389, !821, !848}
!907 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !874, file: !735, line: 244)
!908 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !880, file: !735, line: 246)
!909 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !882, file: !735, line: 248)
!910 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !911, file: !735, line: 249)
!911 = !DISubprogram(name: "div", linkageName: "_ZN9__gnu_cxx3divExx", scope: !873, file: !735, line: 217, type: !885, flags: DIFlagPrototyped, spFlags: 0)
!912 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !884, file: !735, line: 250)
!913 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !888, file: !735, line: 252)
!914 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !900, file: !735, line: 253)
!915 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !892, file: !735, line: 254)
!916 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !896, file: !735, line: 255)
!917 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !904, file: !735, line: 256)
!918 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !743, file: !919, line: 38)
!919 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/stdlib.h", directory: "")
!920 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !755, file: !919, line: 39)
!921 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !788, file: !919, line: 40)
!922 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !760, file: !919, line: 43)
!923 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !831, file: !919, line: 46)
!924 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !880, file: !919, line: 49)
!925 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !733, file: !919, line: 54)
!926 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !737, file: !919, line: 55)
!927 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !928, file: !919, line: 57)
!928 = !DISubprogram(name: "abs", linkageName: "_ZSt3absg", scope: !130, file: !325, line: 137, type: !929, flags: DIFlagPrototyped, spFlags: 0)
!929 = !DISubroutineType(types: !930)
!930 = !{!931, !931}
!931 = !DIBasicType(name: "__float128", size: 128, encoding: DW_ATE_float)
!932 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !762, file: !919, line: 58)
!933 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !764, file: !919, line: 59)
!934 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !768, file: !919, line: 60)
!935 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !772, file: !919, line: 61)
!936 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !782, file: !919, line: 62)
!937 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !911, file: !919, line: 63)
!938 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !792, file: !919, line: 64)
!939 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !796, file: !919, line: 65)
!940 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !801, file: !919, line: 66)
!941 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !803, file: !919, line: 67)
!942 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !807, file: !919, line: 68)
!943 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !811, file: !919, line: 70)
!944 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !815, file: !919, line: 71)
!945 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !823, file: !919, line: 72)
!946 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !827, file: !919, line: 74)
!947 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !833, file: !919, line: 75)
!948 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !837, file: !919, line: 76)
!949 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !841, file: !919, line: 77)
!950 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !845, file: !919, line: 78)
!951 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !851, file: !919, line: 79)
!952 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !855, file: !919, line: 80)
!953 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !859, file: !919, line: 81)
!954 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !861, file: !919, line: 83)
!955 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !869, file: !919, line: 84)
!956 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !957, file: !316, line: 443)
!957 = !DISubprogram(name: "acosf", linkageName: "_ZL5acosff", scope: !958, file: !958, line: 63, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!958 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_math.h", directory: "/home/john")
!959 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !960, file: !316, line: 444)
!960 = !DISubprogram(name: "acoshf", linkageName: "_ZL6acoshff", scope: !958, file: !958, line: 65, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!961 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !962, file: !316, line: 445)
!962 = !DISubprogram(name: "asinf", linkageName: "_ZL5asinff", scope: !958, file: !958, line: 67, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!963 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !964, file: !316, line: 446)
!964 = !DISubprogram(name: "asinhf", linkageName: "_ZL6asinhff", scope: !958, file: !958, line: 69, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!965 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !966, file: !316, line: 447)
!966 = !DISubprogram(name: "atan2f", linkageName: "_ZL6atan2fff", scope: !958, file: !958, line: 72, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!967 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !968, file: !316, line: 448)
!968 = !DISubprogram(name: "atanf", linkageName: "_ZL5atanff", scope: !958, file: !958, line: 73, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!969 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !970, file: !316, line: 449)
!970 = !DISubprogram(name: "atanhf", linkageName: "_ZL6atanhff", scope: !958, file: !958, line: 75, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!971 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !972, file: !316, line: 450)
!972 = !DISubprogram(name: "cbrtf", linkageName: "_ZL5cbrtff", scope: !958, file: !958, line: 77, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!973 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !974, file: !316, line: 451)
!974 = !DISubprogram(name: "ceilf", linkageName: "_ZL5ceilff", scope: !958, file: !958, line: 79, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!975 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !976, file: !316, line: 452)
!976 = !DISubprogram(name: "copysignf", linkageName: "_ZL9copysignfff", scope: !958, file: !958, line: 83, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!977 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !978, file: !316, line: 453)
!978 = !DISubprogram(name: "cosf", linkageName: "_ZL4cosff", scope: !958, file: !958, line: 87, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!979 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !980, file: !316, line: 454)
!980 = !DISubprogram(name: "coshf", linkageName: "_ZL5coshff", scope: !958, file: !958, line: 91, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!981 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !982, file: !316, line: 455)
!982 = !DISubprogram(name: "erfcf", linkageName: "_ZL5erfcff", scope: !958, file: !958, line: 100, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!983 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !984, file: !316, line: 456)
!984 = !DISubprogram(name: "erff", linkageName: "_ZL4erfff", scope: !958, file: !958, line: 105, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!985 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !986, file: !316, line: 457)
!986 = !DISubprogram(name: "exp2f", linkageName: "_ZL5exp2ff", scope: !958, file: !958, line: 112, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!987 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !988, file: !316, line: 458)
!988 = !DISubprogram(name: "expf", linkageName: "_ZL4expff", scope: !958, file: !958, line: 113, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!989 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !990, file: !316, line: 459)
!990 = !DISubprogram(name: "expm1f", linkageName: "_ZL6expm1ff", scope: !958, file: !958, line: 115, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!991 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !992, file: !316, line: 460)
!992 = !DISubprogram(name: "fabsf", linkageName: "_ZL5fabsff", scope: !958, file: !958, line: 116, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!993 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !994, file: !316, line: 461)
!994 = !DISubprogram(name: "fdimf", linkageName: "_ZL5fdimfff", scope: !958, file: !958, line: 118, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!995 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !996, file: !316, line: 462)
!996 = !DISubprogram(name: "floorf", linkageName: "_ZL6floorff", scope: !958, file: !958, line: 128, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!997 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !998, file: !316, line: 463)
!998 = !DISubprogram(name: "fmaf", linkageName: "_ZL4fmaffff", scope: !958, file: !958, line: 132, type: !182, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!999 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1000, file: !316, line: 464)
!1000 = !DISubprogram(name: "fmaxf", linkageName: "_ZL5fmaxfff", scope: !958, file: !958, line: 136, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1001 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1002, file: !316, line: 465)
!1002 = !DISubprogram(name: "fminf", linkageName: "_ZL5fminfff", scope: !958, file: !958, line: 138, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1003 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1004, file: !316, line: 466)
!1004 = !DISubprogram(name: "fmodf", linkageName: "_ZL5fmodfff", scope: !958, file: !958, line: 140, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1005 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1006, file: !316, line: 467)
!1006 = !DISubprogram(name: "frexpf", linkageName: "_ZL6frexpffPi", scope: !958, file: !958, line: 142, type: !196, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1007 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1008, file: !316, line: 468)
!1008 = !DISubprogram(name: "hypotf", linkageName: "_ZL6hypotfff", scope: !958, file: !958, line: 144, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1009 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1010, file: !316, line: 469)
!1010 = !DISubprogram(name: "ilogbf", linkageName: "_ZL6ilogbff", scope: !958, file: !958, line: 146, type: !192, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1011 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1012, file: !316, line: 470)
!1012 = !DISubprogram(name: "ldexpf", linkageName: "_ZL6ldexpffi", scope: !958, file: !958, line: 159, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1013 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1014, file: !316, line: 471)
!1014 = !DISubprogram(name: "lgammaf", linkageName: "_ZL7lgammaff", scope: !958, file: !958, line: 161, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1015 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1016, file: !316, line: 472)
!1016 = !DISubprogram(name: "llrintf", linkageName: "_ZL7llrintff", scope: !958, file: !958, line: 170, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1017 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1018, file: !316, line: 473)
!1018 = !DISubprogram(name: "llroundf", linkageName: "_ZL8llroundff", scope: !958, file: !958, line: 172, type: !246, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1019 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1020, file: !316, line: 474)
!1020 = !DISubprogram(name: "log10f", linkageName: "_ZL6log10ff", scope: !958, file: !958, line: 177, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1021 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1022, file: !316, line: 475)
!1022 = !DISubprogram(name: "log1pf", linkageName: "_ZL6log1pff", scope: !958, file: !958, line: 179, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1023 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1024, file: !316, line: 476)
!1024 = !DISubprogram(name: "log2f", linkageName: "_ZL5log2ff", scope: !958, file: !958, line: 181, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1025 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1026, file: !316, line: 477)
!1026 = !DISubprogram(name: "logbf", linkageName: "_ZL5logbff", scope: !958, file: !958, line: 185, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1027 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1028, file: !316, line: 478)
!1028 = !DISubprogram(name: "logf", linkageName: "_ZL4logff", scope: !958, file: !958, line: 186, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1029 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1030, file: !316, line: 479)
!1030 = !DISubprogram(name: "lrintf", linkageName: "_ZL6lrintff", scope: !958, file: !958, line: 191, type: !260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1031 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1032, file: !316, line: 480)
!1032 = !DISubprogram(name: "lroundf", linkageName: "_ZL7lroundff", scope: !958, file: !958, line: 193, type: !260, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1033 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1034, file: !316, line: 481)
!1034 = !DISubprogram(name: "modff", linkageName: "_ZL5modfffPf", scope: !958, file: !958, line: 203, type: !268, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1035 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1036, file: !316, line: 482)
!1036 = !DISubprogram(name: "nearbyintf", linkageName: "_ZL10nearbyintff", scope: !958, file: !958, line: 205, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1037 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1038, file: !316, line: 483)
!1038 = !DISubprogram(name: "nextafterf", linkageName: "_ZL10nextafterfff", scope: !958, file: !958, line: 209, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1039 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1040, file: !316, line: 484)
!1040 = !DISubprogram(name: "powf", linkageName: "_ZL4powfff", scope: !958, file: !958, line: 235, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1041 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1042, file: !316, line: 485)
!1042 = !DISubprogram(name: "remainderf", linkageName: "_ZL10remainderfff", scope: !958, file: !958, line: 243, type: !150, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1043 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1044, file: !316, line: 486)
!1044 = !DISubprogram(name: "remquof", linkageName: "_ZL7remquofffPi", scope: !958, file: !958, line: 249, type: !292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1045 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1046, file: !316, line: 487)
!1046 = !DISubprogram(name: "rintf", linkageName: "_ZL5rintff", scope: !958, file: !958, line: 260, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1047 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1048, file: !316, line: 488)
!1048 = !DISubprogram(name: "roundf", linkageName: "_ZL6roundff", scope: !958, file: !958, line: 174, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1049 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1050, file: !316, line: 489)
!1050 = !DISubprogram(name: "scalblnf", linkageName: "_ZL8scalblnffl", scope: !958, file: !958, line: 290, type: !300, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1051 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1052, file: !316, line: 490)
!1052 = !DISubprogram(name: "scalbnf", linkageName: "_ZL7scalbnffi", scope: !958, file: !958, line: 282, type: !235, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1053 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1054, file: !316, line: 491)
!1054 = !DISubprogram(name: "sinf", linkageName: "_ZL4sinff", scope: !958, file: !958, line: 310, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1055 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1056, file: !316, line: 492)
!1056 = !DISubprogram(name: "sinhf", linkageName: "_ZL5sinhff", scope: !958, file: !958, line: 314, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1057 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1058, file: !316, line: 493)
!1058 = !DISubprogram(name: "sqrtf", linkageName: "_ZL5sqrtff", scope: !958, file: !958, line: 318, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1059 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1060, file: !316, line: 494)
!1060 = !DISubprogram(name: "tanf", linkageName: "_ZL4tanff", scope: !958, file: !958, line: 320, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1061 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1062, file: !316, line: 495)
!1062 = distinct !DISubprogram(name: "tanhf", linkageName: "_ZL5tanhff", scope: !958, file: !958, line: 322, type: !138, scopeLine: 322, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !8, retainedNodes: !317)
!1063 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1064, file: !316, line: 496)
!1064 = !DISubprogram(name: "tgammaf", linkageName: "_ZL7tgammaff", scope: !958, file: !958, line: 324, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1065 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !130, entity: !1066, file: !316, line: 497)
!1066 = !DISubprogram(name: "truncf", linkageName: "_ZL6truncff", scope: !958, file: !958, line: 326, type: !138, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit)
!1067 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !14, entity: !11, file: !12, line: 181)
!1068 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !14, entity: !36, file: !12, line: 182)
!1069 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !14, entity: !1070, file: !12, line: 208)
!1070 = !DISubprogram(name: "is_exactly", linkageName: "_ZN2nv6target6detail10is_exactlyENS1_11sm_selectorE", scope: !13, file: !12, line: 153, type: !1071, flags: DIFlagPrototyped, spFlags: 0)
!1071 = !DISubroutineType(types: !1072)
!1072 = !{!36, !11}
!1073 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !14, entity: !1074, file: !12, line: 209)
!1074 = !DISubprogram(name: "provides", linkageName: "_ZN2nv6target6detail8providesENS1_11sm_selectorE", scope: !13, file: !12, line: 158, type: !1071, flags: DIFlagPrototyped, spFlags: 0)
!1075 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !928, file: !1076, line: 38)
!1076 = !DIFile(filename: "/usr/lib/gcc/x86_64-pc-linux-gnu/14/include/g++-v14/math.h", directory: "")
!1077 = !DIImportedEntity(tag: DW_TAG_imported_declaration, scope: !8, entity: !1078, file: !1076, line: 54)
!1078 = !DISubprogram(name: "modf", linkageName: "_ZSt4modfePe", scope: !130, file: !331, line: 368, type: !456, flags: DIFlagPrototyped, spFlags: 0)
!1079 = !DICompositeType(tag: DW_TAG_array_type, baseType: !7, size: 3200, elements: !1080)
!1080 = !{!1081}
!1081 = !DISubrange(count: 100)
!1082 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1083 = !{i32 7, !"Dwarf Version", i32 2}
!1084 = !{i32 2, !"Debug Info Version", i32 3}
!1085 = !{i32 1, !"wchar_size", i32 4}
!1086 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!1087 = !{i32 7, !"frame-pointer", i32 2}
!1088 = !{ptr @_Z20GPU_forward_pass_gruPfS_S_S_S_S_S_S_S_S_S_}
!1089 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!1090 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!1091 = !{i32 2, i32 0}
!1092 = distinct !DISubprogram(name: "hard_sigmoid", linkageName: "_Z12hard_sigmoidf", scope: !3, file: !3, line: 21, type: !138, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, retainedNodes: !317)
!1093 = !DILocalVariable(name: "x", arg: 1, scope: !1092, file: !3, line: 21, type: !7)
!1094 = !DILocation(line: 21, column: 37, scope: !1092)
!1095 = !DILocation(line: 23, column: 9, scope: !1096)
!1096 = distinct !DILexicalBlock(scope: !1092, file: !3, line: 23, column: 9)
!1097 = !DILocation(line: 23, column: 10, scope: !1096)
!1098 = !DILocation(line: 24, column: 9, scope: !1096)
!1099 = !DILocation(line: 26, column: 12, scope: !1100)
!1100 = distinct !DILexicalBlock(scope: !1096, file: !3, line: 26, column: 12)
!1101 = !DILocation(line: 26, column: 13, scope: !1100)
!1102 = !DILocation(line: 27, column: 13, scope: !1100)
!1103 = !DILocation(line: 29, column: 24, scope: !1100)
!1104 = !DILocation(line: 29, column: 23, scope: !1100)
!1105 = !DILocation(line: 29, column: 26, scope: !1100)
!1106 = !DILocation(line: 29, column: 19, scope: !1100)
!1107 = !DILocation(line: 29, column: 13, scope: !1100)
!1108 = !DILocation(line: 30, column: 1, scope: !1092)
!1109 = distinct !DISubprogram(name: "gpu_sigmoid", linkageName: "_Z11gpu_sigmoidf", scope: !3, file: !3, line: 32, type: !138, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, retainedNodes: !317)
!1110 = !DILocalVariable(name: "x", arg: 1, scope: !1109, file: !3, line: 32, type: !7)
!1111 = !DILocation(line: 32, column: 36, scope: !1109)
!1112 = !DILocation(line: 34, column: 25, scope: !1109)
!1113 = !DILocation(line: 34, column: 24, scope: !1109)
!1114 = !DILocalVariable(name: "__a", arg: 1, scope: !1115, file: !958, line: 321, type: !274)
!1115 = distinct !DISubprogram(name: "tanh", linkageName: "_ZL4tanhd", scope: !958, file: !958, line: 321, type: !329, scopeLine: 321, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !8, retainedNodes: !317)
!1116 = !DILocation(line: 321, column: 31, scope: !1115, inlinedAt: !1117)
!1117 = distinct !DILocation(line: 34, column: 16, scope: !1109)
!1118 = !DILocation(line: 321, column: 55, scope: !1115, inlinedAt: !1117)
!1119 = !DILocation(line: 321, column: 45, scope: !1115, inlinedAt: !1117)
!1120 = !DILocation(line: 34, column: 15, scope: !1109)
!1121 = !DILocation(line: 34, column: 28, scope: !1109)
!1122 = !DILocation(line: 34, column: 12, scope: !1109)
!1123 = !DILocation(line: 34, column: 5, scope: !1109)
!1124 = !DILocalVariable(name: "x_t", arg: 1, scope: !2, file: !3, line: 60, type: !6)
!1125 = !DILocation(line: 60, column: 45, scope: !2)
!1126 = !DILocalVariable(name: "GPU_states", arg: 2, scope: !2, file: !3, line: 60, type: !6)
!1127 = !DILocation(line: 60, column: 57, scope: !2)
!1128 = !DILocalVariable(name: "GPU_kernel_h_w", arg: 3, scope: !2, file: !3, line: 60, type: !6)
!1129 = !DILocation(line: 60, column: 76, scope: !2)
!1130 = !DILocalVariable(name: "GPU_kernel_r_w", arg: 4, scope: !2, file: !3, line: 60, type: !6)
!1131 = !DILocation(line: 60, column: 98, scope: !2)
!1132 = !DILocalVariable(name: "GPU_kernel_z_w", arg: 5, scope: !2, file: !3, line: 60, type: !6)
!1133 = !DILocation(line: 60, column: 120, scope: !2)
!1134 = !DILocalVariable(name: "GPU_bias_h", arg: 6, scope: !2, file: !3, line: 60, type: !6)
!1135 = !DILocation(line: 60, column: 142, scope: !2)
!1136 = !DILocalVariable(name: "GPU_bias_r", arg: 7, scope: !2, file: !3, line: 60, type: !6)
!1137 = !DILocation(line: 60, column: 160, scope: !2)
!1138 = !DILocalVariable(name: "GPU_bias_z", arg: 8, scope: !2, file: !3, line: 60, type: !6)
!1139 = !DILocation(line: 60, column: 178, scope: !2)
!1140 = !DILocalVariable(name: "GPU_rec_h_w", arg: 9, scope: !2, file: !3, line: 60, type: !6)
!1141 = !DILocation(line: 60, column: 196, scope: !2)
!1142 = !DILocalVariable(name: "GPU_rec_r_w", arg: 10, scope: !2, file: !3, line: 60, type: !6)
!1143 = !DILocation(line: 60, column: 215, scope: !2)
!1144 = !DILocalVariable(name: "GPU_rec_z_w", arg: 11, scope: !2, file: !3, line: 60, type: !6)
!1145 = !DILocation(line: 60, column: 234, scope: !2)
!1146 = !DILocalVariable(name: "index", scope: !2, file: !3, line: 62, type: !135)
!1147 = !DILocation(line: 62, column: 9, scope: !2)
!1148 = !DILocation(line: 53, column: 3, scope: !1149, inlinedAt: !1150)
!1149 = distinct !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_xEv", scope: !68, file: !69, line: 53, type: !72, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, declaration: !71)
!1150 = distinct !DILocation(line: 62, column: 17, scope: !2)
!1151 = !DILocation(line: 79, column: 3, scope: !1152, inlinedAt: !1153)
!1152 = distinct !DISubprogram(name: "__fetch_builtin_x", linkageName: "_ZN25__cuda_builtin_blockDim_t17__fetch_builtin_xEv", scope: !99, file: !69, line: 79, type: !72, scopeLine: 79, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, declaration: !101)
!1153 = distinct !DILocation(line: 62, column: 31, scope: !2)
!1154 = !DILocation(line: 62, column: 29, scope: !2)
!1155 = !DILocation(line: 54, column: 3, scope: !1156, inlinedAt: !1157)
!1156 = distinct !DISubprogram(name: "__fetch_builtin_y", linkageName: "_ZN26__cuda_builtin_threadIdx_t17__fetch_builtin_yEv", scope: !68, file: !69, line: 54, type: !72, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !8, declaration: !74)
!1157 = distinct !DILocation(line: 62, column: 44, scope: !2)
!1158 = !DILocation(line: 62, column: 42, scope: !2)
!1159 = !DILocalVariable(name: "z", scope: !2, file: !3, line: 63, type: !7)
!1160 = !DILocation(line: 63, column: 11, scope: !2)
!1161 = !DILocalVariable(name: "h", scope: !2, file: !3, line: 63, type: !7)
!1162 = !DILocation(line: 63, column: 13, scope: !2)
!1163 = !DILocalVariable(name: "num_units", scope: !2, file: !3, line: 65, type: !135)
!1164 = !DILocation(line: 65, column: 9, scope: !2)
!1165 = !DILocalVariable(name: "rec_z", scope: !2, file: !3, line: 68, type: !7)
!1166 = !DILocation(line: 68, column: 8, scope: !2)
!1167 = !DILocalVariable(name: "rec_r", scope: !2, file: !3, line: 68, type: !7)
!1168 = !DILocation(line: 68, column: 20, scope: !2)
!1169 = !DILocalVariable(name: "rec_h", scope: !2, file: !3, line: 68, type: !7)
!1170 = !DILocation(line: 68, column: 32, scope: !2)
!1171 = !DILocalVariable(name: "i", scope: !1172, file: !3, line: 71, type: !135)
!1172 = distinct !DILexicalBlock(scope: !2, file: !3, line: 71, column: 5)
!1173 = !DILocation(line: 71, column: 13, scope: !1172)
!1174 = !DILocation(line: 71, column: 9, scope: !1172)
!1175 = !DILocation(line: 71, column: 17, scope: !1176)
!1176 = distinct !DILexicalBlock(scope: !1172, file: !3, line: 71, column: 5)
!1177 = !DILocation(line: 71, column: 21, scope: !1176)
!1178 = !DILocation(line: 71, column: 19, scope: !1176)
!1179 = !DILocation(line: 71, column: 5, scope: !1172)
!1180 = !DILocation(line: 73, column: 19, scope: !1181)
!1181 = distinct !DILexicalBlock(scope: !1176, file: !3, line: 72, column: 2)
!1182 = !DILocation(line: 73, column: 30, scope: !1181)
!1183 = !DILocation(line: 73, column: 35, scope: !1181)
!1184 = !DILocation(line: 73, column: 47, scope: !1181)
!1185 = !DILocation(line: 73, column: 55, scope: !1181)
!1186 = !DILocation(line: 73, column: 67, scope: !1181)
!1187 = !DILocation(line: 73, column: 65, scope: !1181)
!1188 = !DILocation(line: 73, column: 53, scope: !1181)
!1189 = !DILocation(line: 73, column: 33, scope: !1181)
!1190 = !DILocation(line: 73, column: 16, scope: !1181)
!1191 = !DILocation(line: 74, column: 19, scope: !1181)
!1192 = !DILocation(line: 74, column: 30, scope: !1181)
!1193 = !DILocation(line: 74, column: 35, scope: !1181)
!1194 = !DILocation(line: 74, column: 47, scope: !1181)
!1195 = !DILocation(line: 74, column: 55, scope: !1181)
!1196 = !DILocation(line: 74, column: 67, scope: !1181)
!1197 = !DILocation(line: 74, column: 65, scope: !1181)
!1198 = !DILocation(line: 74, column: 53, scope: !1181)
!1199 = !DILocation(line: 74, column: 33, scope: !1181)
!1200 = !DILocation(line: 74, column: 16, scope: !1181)
!1201 = !DILocation(line: 76, column: 2, scope: !1181)
!1202 = !DILocation(line: 71, column: 33, scope: !1176)
!1203 = !DILocation(line: 71, column: 5, scope: !1176)
!1204 = distinct !{!1204, !1179, !1205, !1206}
!1205 = !DILocation(line: 76, column: 2, scope: !1172)
!1206 = !{!"llvm.loop.mustprogress"}
!1207 = !DILocation(line: 79, column: 20, scope: !2)
!1208 = !DILocation(line: 79, column: 29, scope: !2)
!1209 = !DILocation(line: 79, column: 44, scope: !2)
!1210 = !DILocation(line: 79, column: 27, scope: !2)
!1211 = !DILocation(line: 80, column: 11, scope: !2)
!1212 = !DILocation(line: 80, column: 9, scope: !2)
!1213 = !DILocation(line: 80, column: 19, scope: !2)
!1214 = !DILocation(line: 80, column: 30, scope: !2)
!1215 = !DILocation(line: 80, column: 17, scope: !2)
!1216 = !DILocation(line: 79, column: 6, scope: !2)
!1217 = !DILocation(line: 79, column: 4, scope: !2)
!1218 = !DILocation(line: 83, column: 37, scope: !2)
!1219 = !DILocation(line: 83, column: 46, scope: !2)
!1220 = !DILocation(line: 83, column: 61, scope: !2)
!1221 = !DILocation(line: 83, column: 44, scope: !2)
!1222 = !DILocation(line: 84, column: 28, scope: !2)
!1223 = !DILocation(line: 84, column: 26, scope: !2)
!1224 = !DILocation(line: 84, column: 36, scope: !2)
!1225 = !DILocation(line: 84, column: 47, scope: !2)
!1226 = !DILocation(line: 84, column: 34, scope: !2)
!1227 = !DILocation(line: 83, column: 23, scope: !2)
!1228 = !DILocation(line: 83, column: 14, scope: !2)
!1229 = !DILocation(line: 83, column: 2, scope: !2)
!1230 = !DILocation(line: 83, column: 21, scope: !2)
!1231 = !DILocation(line: 86, column: 2, scope: !2)
!1232 = !DILocalVariable(name: "i", scope: !1233, file: !3, line: 89, type: !135)
!1233 = distinct !DILexicalBlock(scope: !2, file: !3, line: 89, column: 5)
!1234 = !DILocation(line: 89, column: 13, scope: !1233)
!1235 = !DILocation(line: 89, column: 9, scope: !1233)
!1236 = !DILocation(line: 89, column: 17, scope: !1237)
!1237 = distinct !DILexicalBlock(scope: !1233, file: !3, line: 89, column: 5)
!1238 = !DILocation(line: 89, column: 21, scope: !1237)
!1239 = !DILocation(line: 89, column: 19, scope: !1237)
!1240 = !DILocation(line: 89, column: 5, scope: !1233)
!1241 = !DILocation(line: 91, column: 31, scope: !1242)
!1242 = distinct !DILexicalBlock(scope: !1237, file: !3, line: 90, column: 2)
!1243 = !DILocation(line: 91, column: 19, scope: !1242)
!1244 = !DILocation(line: 91, column: 36, scope: !1242)
!1245 = !DILocation(line: 91, column: 47, scope: !1242)
!1246 = !DILocation(line: 91, column: 34, scope: !1242)
!1247 = !DILocation(line: 91, column: 52, scope: !1242)
!1248 = !DILocation(line: 91, column: 64, scope: !1242)
!1249 = !DILocation(line: 91, column: 72, scope: !1242)
!1250 = !DILocation(line: 91, column: 84, scope: !1242)
!1251 = !DILocation(line: 91, column: 82, scope: !1242)
!1252 = !DILocation(line: 91, column: 70, scope: !1242)
!1253 = !DILocation(line: 91, column: 50, scope: !1242)
!1254 = !DILocation(line: 91, column: 16, scope: !1242)
!1255 = !DILocation(line: 92, column: 2, scope: !1242)
!1256 = !DILocation(line: 89, column: 33, scope: !1237)
!1257 = !DILocation(line: 89, column: 5, scope: !1237)
!1258 = distinct !{!1258, !1240, !1259, !1206}
!1259 = !DILocation(line: 92, column: 2, scope: !1233)
!1260 = !DILocation(line: 95, column: 12, scope: !2)
!1261 = !DILocation(line: 95, column: 21, scope: !2)
!1262 = !DILocation(line: 95, column: 36, scope: !2)
!1263 = !DILocation(line: 95, column: 19, scope: !2)
!1264 = !DILocation(line: 95, column: 47, scope: !2)
!1265 = !DILocation(line: 95, column: 44, scope: !2)
!1266 = !DILocation(line: 95, column: 55, scope: !2)
!1267 = !DILocation(line: 95, column: 66, scope: !2)
!1268 = !DILocation(line: 95, column: 53, scope: !2)
!1269 = !DILocalVariable(name: "__x", arg: 1, scope: !315, file: !316, line: 176, type: !7)
!1270 = !DILocation(line: 176, column: 29, scope: !315, inlinedAt: !1271)
!1271 = distinct !DILocation(line: 95, column: 6, scope: !2)
!1272 = !DILocation(line: 176, column: 51, scope: !315, inlinedAt: !1271)
!1273 = !DILocalVariable(name: "__a", arg: 1, scope: !1062, file: !958, line: 322, type: !7)
!1274 = !DILocation(line: 322, column: 30, scope: !1062, inlinedAt: !1275)
!1275 = distinct !DILocation(line: 176, column: 43, scope: !315, inlinedAt: !1271)
!1276 = !DILocation(line: 322, column: 55, scope: !1062, inlinedAt: !1275)
!1277 = !DILocation(line: 322, column: 44, scope: !1062, inlinedAt: !1275)
!1278 = !{i32 21684}
!1279 = !DILocation(line: 95, column: 4, scope: !2)
!1280 = !DILocation(line: 98, column: 27, scope: !2)
!1281 = !DILocation(line: 98, column: 25, scope: !2)
!1282 = !DILocation(line: 98, column: 32, scope: !2)
!1283 = !DILocation(line: 98, column: 43, scope: !2)
!1284 = !DILocation(line: 98, column: 30, scope: !2)
!1285 = !DILocation(line: 98, column: 53, scope: !2)
!1286 = !DILocation(line: 98, column: 58, scope: !2)
!1287 = !DILocation(line: 98, column: 56, scope: !2)
!1288 = !DILocation(line: 98, column: 50, scope: !2)
!1289 = !DILocation(line: 98, column: 2, scope: !2)
!1290 = !DILocation(line: 98, column: 13, scope: !2)
!1291 = !DILocation(line: 98, column: 20, scope: !2)
!1292 = !DILocation(line: 99, column: 1, scope: !2)
