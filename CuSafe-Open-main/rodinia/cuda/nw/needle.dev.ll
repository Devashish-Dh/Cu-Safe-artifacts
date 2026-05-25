; ModuleID = 'needle.cu'
source_filename = "needle.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ20needle_cuda_shared_1PiS_iiiiE4temp = internal unnamed_addr addrspace(3) global [17 x [17 x i32]] undef, align 4
@_ZZ20needle_cuda_shared_1PiS_iiiiE3ref = internal unnamed_addr addrspace(3) global [16 x [16 x i32]] undef, align 4
@_ZZ20needle_cuda_shared_2PiS_iiiiE4temp = internal unnamed_addr addrspace(3) global [17 x [17 x i32]] undef, align 4
@_ZZ20needle_cuda_shared_2PiS_iiiiE3ref = internal unnamed_addr addrspace(3) global [16 x [16 x i32]] undef, align 4

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(none)
define dso_local noundef i32 @_Z7maximumiii(i32 noundef %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !13 {
  %4 = tail call i32 @llvm.smax.i32(i32 %0, i32 %1)
  %5 = tail call i32 @llvm.smax.i32(i32 %4, i32 %2), !dbg !17
  ret i32 %5, !dbg !18
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z20needle_cuda_shared_1PiS_iiii(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !19 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !20
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !24
  %9 = xor i32 %7, -1, !dbg !27
  %10 = add i32 %4, %9, !dbg !27
  %11 = shl nsw i32 %2, 4, !dbg !28
  %12 = mul nsw i32 %11, %10, !dbg !29
  %13 = shl nsw i32 %7, 4, !dbg !30
  %14 = add nsw i32 %12, %13, !dbg !31
  %15 = add nsw i32 %14, %8, !dbg !32
  %16 = add nsw i32 %2, 1, !dbg !33
  %17 = add nsw i32 %16, %15, !dbg !34
  %18 = icmp eq i32 %8, 0, !dbg !35
  br i1 %18, label %19, label %23, !dbg !35

19:                                               ; preds = %6
  %20 = sext i32 %14 to i64
  %21 = getelementptr inbounds i32, ptr %1, i64 %20
  %22 = load i32, ptr %21, align 4, !dbg !36, !tbaa !37
  store i32 %22, ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), align 4, !dbg !41, !tbaa !37
  br label %23, !dbg !42

23:                                               ; preds = %19, %6
  %24 = zext nneg i32 %8 to i64
  %25 = sext i32 %17 to i64, !dbg !43
  %26 = getelementptr inbounds i32, ptr %0, i64 %25, !dbg !43
  %27 = load i32, ptr %26, align 4, !dbg !43, !tbaa !37
  %28 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 0, i64 %24, !dbg !44
  store i32 %27, ptr %28, align 4, !dbg !45, !tbaa !37
  %29 = add nsw i32 %2, %17, !dbg !46
  %30 = sext i32 %29 to i64, !dbg !43
  %31 = getelementptr inbounds i32, ptr %0, i64 %30, !dbg !43
  %32 = load i32, ptr %31, align 4, !dbg !43, !tbaa !37
  %33 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 1, i64 %24, !dbg !44
  store i32 %32, ptr %33, align 4, !dbg !45, !tbaa !37
  %34 = shl nsw i32 %2, 1, !dbg !47
  %35 = add nsw i32 %34, %17, !dbg !46
  %36 = sext i32 %35 to i64, !dbg !43
  %37 = getelementptr inbounds i32, ptr %0, i64 %36, !dbg !43
  %38 = load i32, ptr %37, align 4, !dbg !43, !tbaa !37
  %39 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 2, i64 %24, !dbg !44
  store i32 %38, ptr %39, align 4, !dbg !45, !tbaa !37
  %40 = mul nsw i32 %2, 3, !dbg !47
  %41 = add nsw i32 %40, %17, !dbg !46
  %42 = sext i32 %41 to i64, !dbg !43
  %43 = getelementptr inbounds i32, ptr %0, i64 %42, !dbg !43
  %44 = load i32, ptr %43, align 4, !dbg !43, !tbaa !37
  %45 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 3, i64 %24, !dbg !44
  store i32 %44, ptr %45, align 4, !dbg !45, !tbaa !37
  %46 = shl nsw i32 %2, 2, !dbg !47
  %47 = add nsw i32 %46, %17, !dbg !46
  %48 = sext i32 %47 to i64, !dbg !43
  %49 = getelementptr inbounds i32, ptr %0, i64 %48, !dbg !43
  %50 = load i32, ptr %49, align 4, !dbg !43, !tbaa !37
  %51 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 4, i64 %24, !dbg !44
  store i32 %50, ptr %51, align 4, !dbg !45, !tbaa !37
  %52 = mul nsw i32 %2, 5, !dbg !47
  %53 = add nsw i32 %52, %17, !dbg !46
  %54 = sext i32 %53 to i64, !dbg !43
  %55 = getelementptr inbounds i32, ptr %0, i64 %54, !dbg !43
  %56 = load i32, ptr %55, align 4, !dbg !43, !tbaa !37
  %57 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 5, i64 %24, !dbg !44
  store i32 %56, ptr %57, align 4, !dbg !45, !tbaa !37
  %58 = mul nsw i32 %2, 6, !dbg !47
  %59 = add nsw i32 %58, %17, !dbg !46
  %60 = sext i32 %59 to i64, !dbg !43
  %61 = getelementptr inbounds i32, ptr %0, i64 %60, !dbg !43
  %62 = load i32, ptr %61, align 4, !dbg !43, !tbaa !37
  %63 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 6, i64 %24, !dbg !44
  store i32 %62, ptr %63, align 4, !dbg !45, !tbaa !37
  %64 = mul nsw i32 %2, 7, !dbg !47
  %65 = add nsw i32 %64, %17, !dbg !46
  %66 = sext i32 %65 to i64, !dbg !43
  %67 = getelementptr inbounds i32, ptr %0, i64 %66, !dbg !43
  %68 = load i32, ptr %67, align 4, !dbg !43, !tbaa !37
  %69 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 7, i64 %24, !dbg !44
  store i32 %68, ptr %69, align 4, !dbg !45, !tbaa !37
  %70 = shl nsw i32 %2, 3, !dbg !47
  %71 = add nsw i32 %70, %17, !dbg !46
  %72 = sext i32 %71 to i64, !dbg !43
  %73 = getelementptr inbounds i32, ptr %0, i64 %72, !dbg !43
  %74 = load i32, ptr %73, align 4, !dbg !43, !tbaa !37
  %75 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 8, i64 %24, !dbg !44
  store i32 %74, ptr %75, align 4, !dbg !45, !tbaa !37
  %76 = mul nsw i32 %2, 9, !dbg !47
  %77 = add nsw i32 %76, %17, !dbg !46
  %78 = sext i32 %77 to i64, !dbg !43
  %79 = getelementptr inbounds i32, ptr %0, i64 %78, !dbg !43
  %80 = load i32, ptr %79, align 4, !dbg !43, !tbaa !37
  %81 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 9, i64 %24, !dbg !44
  store i32 %80, ptr %81, align 4, !dbg !45, !tbaa !37
  %82 = mul nsw i32 %2, 10, !dbg !47
  %83 = add nsw i32 %82, %17, !dbg !46
  %84 = sext i32 %83 to i64, !dbg !43
  %85 = getelementptr inbounds i32, ptr %0, i64 %84, !dbg !43
  %86 = load i32, ptr %85, align 4, !dbg !43, !tbaa !37
  %87 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 10, i64 %24, !dbg !44
  store i32 %86, ptr %87, align 4, !dbg !45, !tbaa !37
  %88 = mul nsw i32 %2, 11, !dbg !47
  %89 = add nsw i32 %88, %17, !dbg !46
  %90 = sext i32 %89 to i64, !dbg !43
  %91 = getelementptr inbounds i32, ptr %0, i64 %90, !dbg !43
  %92 = load i32, ptr %91, align 4, !dbg !43, !tbaa !37
  %93 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 11, i64 %24, !dbg !44
  store i32 %92, ptr %93, align 4, !dbg !45, !tbaa !37
  %94 = mul nsw i32 %2, 12, !dbg !47
  %95 = add nsw i32 %94, %17, !dbg !46
  %96 = sext i32 %95 to i64, !dbg !43
  %97 = getelementptr inbounds i32, ptr %0, i64 %96, !dbg !43
  %98 = load i32, ptr %97, align 4, !dbg !43, !tbaa !37
  %99 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 12, i64 %24, !dbg !44
  store i32 %98, ptr %99, align 4, !dbg !45, !tbaa !37
  %100 = mul nsw i32 %2, 13, !dbg !47
  %101 = add nsw i32 %100, %17, !dbg !46
  %102 = sext i32 %101 to i64, !dbg !43
  %103 = getelementptr inbounds i32, ptr %0, i64 %102, !dbg !43
  %104 = load i32, ptr %103, align 4, !dbg !43, !tbaa !37
  %105 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 13, i64 %24, !dbg !44
  store i32 %104, ptr %105, align 4, !dbg !45, !tbaa !37
  %106 = mul nsw i32 %2, 14, !dbg !47
  %107 = add nsw i32 %106, %17, !dbg !46
  %108 = sext i32 %107 to i64, !dbg !43
  %109 = getelementptr inbounds i32, ptr %0, i64 %108, !dbg !43
  %110 = load i32, ptr %109, align 4, !dbg !43, !tbaa !37
  %111 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 14, i64 %24, !dbg !44
  store i32 %110, ptr %111, align 4, !dbg !45, !tbaa !37
  %112 = mul nsw i32 %2, 15, !dbg !47
  %113 = add nsw i32 %112, %17, !dbg !46
  %114 = sext i32 %113 to i64, !dbg !43
  %115 = getelementptr inbounds i32, ptr %0, i64 %114, !dbg !43
  %116 = load i32, ptr %115, align 4, !dbg !43, !tbaa !37
  %117 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 15, i64 %24, !dbg !44
  store i32 %116, ptr %117, align 4, !dbg !45, !tbaa !37
  tail call void @llvm.nvvm.barrier0(), !dbg !48
  %118 = add nuw nsw i32 %8, 1, !dbg !49
  %119 = mul i32 %2, %118, !dbg !49
  %120 = add i32 %119, %14, !dbg !50
  %121 = sext i32 %120 to i64, !dbg !51
  %122 = getelementptr inbounds i32, ptr %1, i64 %121, !dbg !51
  %123 = load i32, ptr %122, align 4, !dbg !51, !tbaa !37
  %124 = zext nneg i32 %118 to i64, !dbg !52
  %125 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %124, !dbg !52
  store i32 %123, ptr %125, align 4, !dbg !53, !tbaa !37
  tail call void @llvm.nvvm.barrier0(), !dbg !54
  %126 = sext i32 %15 to i64, !dbg !55
  %127 = getelementptr i32, ptr %1, i64 %126, !dbg !55
  %128 = getelementptr i8, ptr %127, i64 4, !dbg !55
  %129 = load i32, ptr %128, align 4, !dbg !55, !tbaa !37
  %130 = getelementptr inbounds nuw [17 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %124, !dbg !56
  store i32 %129, ptr %130, align 4, !dbg !57, !tbaa !37
  tail call void @llvm.nvvm.barrier0(), !dbg !58
  br label %138, !dbg !59

131:                                              ; preds = %160
  %132 = add nuw nsw i32 %8, 16
  %133 = sub nsw i32 16, %8
  %134 = sub nsw i32 15, %8
  %135 = sext i32 %134 to i64
  %136 = add nuw nsw i32 %8, 15, !dbg !60
  %137 = sext i32 %133 to i64
  br label %163, !dbg !60

138:                                              ; preds = %23, %160
  %139 = phi i32 [ 0, %23 ], [ %161, %160 ]
  %140 = icmp samesign ugt i32 %8, %139, !dbg !61
  br i1 %140, label %160, label %141, !dbg !61

141:                                              ; preds = %138
  %142 = sub nuw nsw i32 %139, %8, !dbg !62
  %143 = add nuw nsw i32 %142, 1, !dbg !63
  %144 = zext nneg i32 %142 to i64, !dbg !64
  %145 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %144, i64 %24, !dbg !64
  %146 = load i32, ptr %145, align 4, !dbg !64, !tbaa !37
  %147 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 %144, i64 %24, !dbg !65
  %148 = load i32, ptr %147, align 4, !dbg !65, !tbaa !37
  %149 = add nsw i32 %148, %146, !dbg !66
  %150 = zext nneg i32 %143 to i64, !dbg !67
  %151 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %150, i64 %24, !dbg !67
  %152 = load i32, ptr %151, align 4, !dbg !67, !tbaa !37
  %153 = sub nsw i32 %152, %3, !dbg !68
  %154 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %144, i64 %124, !dbg !69
  %155 = load i32, ptr %154, align 4, !dbg !69, !tbaa !37
  %156 = sub nsw i32 %155, %3, !dbg !70
  %157 = tail call i32 @llvm.smax.i32(i32 %149, i32 %153)
  %158 = tail call noundef i32 @llvm.smax.i32(i32 %157, i32 %156), !dbg !71
  %159 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %150, i64 %124, !dbg !73
  store i32 %158, ptr %159, align 4, !dbg !74, !tbaa !37
  br label %160, !dbg !75

160:                                              ; preds = %141, %138
  tail call void @llvm.nvvm.barrier0(), !dbg !76
  %161 = add nuw nsw i32 %139, 1, !dbg !77
  %162 = icmp eq i32 %161, 16, !dbg !78
  br i1 %162, label %131, label %138, !dbg !59, !llvm.loop !79

163:                                              ; preds = %131, %185
  %164 = phi i32 [ 14, %131 ], [ %186, %185 ]
  %165 = icmp samesign ugt i32 %8, %164, !dbg !82
  br i1 %165, label %185, label %166, !dbg !82

166:                                              ; preds = %163
  %167 = sub nuw nsw i32 %132, %164, !dbg !83
  %168 = sub nuw nsw i32 %136, %164
  %169 = zext nneg i32 %168 to i64, !dbg !84
  %170 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %135, i64 %169, !dbg !84
  %171 = load i32, ptr %170, align 4, !dbg !84, !tbaa !37
  %172 = getelementptr inbounds [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE3ref to ptr), i64 0, i64 %135, i64 %169, !dbg !85
  %173 = load i32, ptr %172, align 4, !dbg !85, !tbaa !37
  %174 = add nsw i32 %173, %171, !dbg !86
  %175 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %137, i64 %169, !dbg !87
  %176 = load i32, ptr %175, align 4, !dbg !87, !tbaa !37
  %177 = sub nsw i32 %176, %3, !dbg !88
  %178 = zext nneg i32 %167 to i64, !dbg !89
  %179 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %135, i64 %178, !dbg !89
  %180 = load i32, ptr %179, align 4, !dbg !89, !tbaa !37
  %181 = sub nsw i32 %180, %3, !dbg !90
  %182 = tail call i32 @llvm.smax.i32(i32 %174, i32 %177)
  %183 = tail call noundef i32 @llvm.smax.i32(i32 %182, i32 %181), !dbg !91
  %184 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 %137, i64 %178, !dbg !93
  store i32 %183, ptr %184, align 4, !dbg !94, !tbaa !37
  br label %185, !dbg !95

185:                                              ; preds = %166, %163
  tail call void @llvm.nvvm.barrier0(), !dbg !96
  %186 = add nsw i32 %164, -1, !dbg !97
  %187 = icmp eq i32 %164, 0, !dbg !98
  br i1 %187, label %188, label %163, !dbg !60, !llvm.loop !99

188:                                              ; preds = %185
  %189 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 1, i64 %124, !dbg !101
  %190 = load i32, ptr %189, align 4, !dbg !101, !tbaa !37
  %191 = getelementptr inbounds i32, ptr %1, i64 %25, !dbg !102
  store i32 %190, ptr %191, align 4, !dbg !103, !tbaa !37
  %192 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 2, i64 %124, !dbg !101
  %193 = load i32, ptr %192, align 4, !dbg !101, !tbaa !37
  %194 = getelementptr inbounds i32, ptr %1, i64 %30, !dbg !102
  store i32 %193, ptr %194, align 4, !dbg !103, !tbaa !37
  %195 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 3, i64 %124, !dbg !101
  %196 = load i32, ptr %195, align 4, !dbg !101, !tbaa !37
  %197 = getelementptr inbounds i32, ptr %1, i64 %36, !dbg !102
  store i32 %196, ptr %197, align 4, !dbg !103, !tbaa !37
  %198 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 4, i64 %124, !dbg !101
  %199 = load i32, ptr %198, align 4, !dbg !101, !tbaa !37
  %200 = getelementptr inbounds i32, ptr %1, i64 %42, !dbg !102
  store i32 %199, ptr %200, align 4, !dbg !103, !tbaa !37
  %201 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 5, i64 %124, !dbg !101
  %202 = load i32, ptr %201, align 4, !dbg !101, !tbaa !37
  %203 = getelementptr inbounds i32, ptr %1, i64 %48, !dbg !102
  store i32 %202, ptr %203, align 4, !dbg !103, !tbaa !37
  %204 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 6, i64 %124, !dbg !101
  %205 = load i32, ptr %204, align 4, !dbg !101, !tbaa !37
  %206 = getelementptr inbounds i32, ptr %1, i64 %54, !dbg !102
  store i32 %205, ptr %206, align 4, !dbg !103, !tbaa !37
  %207 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 7, i64 %124, !dbg !101
  %208 = load i32, ptr %207, align 4, !dbg !101, !tbaa !37
  %209 = getelementptr inbounds i32, ptr %1, i64 %60, !dbg !102
  store i32 %208, ptr %209, align 4, !dbg !103, !tbaa !37
  %210 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 8, i64 %124, !dbg !101
  %211 = load i32, ptr %210, align 4, !dbg !101, !tbaa !37
  %212 = getelementptr inbounds i32, ptr %1, i64 %66, !dbg !102
  store i32 %211, ptr %212, align 4, !dbg !103, !tbaa !37
  %213 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 9, i64 %124, !dbg !101
  %214 = load i32, ptr %213, align 4, !dbg !101, !tbaa !37
  %215 = getelementptr inbounds i32, ptr %1, i64 %72, !dbg !102
  store i32 %214, ptr %215, align 4, !dbg !103, !tbaa !37
  %216 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 10, i64 %124, !dbg !101
  %217 = load i32, ptr %216, align 4, !dbg !101, !tbaa !37
  %218 = getelementptr inbounds i32, ptr %1, i64 %78, !dbg !102
  store i32 %217, ptr %218, align 4, !dbg !103, !tbaa !37
  %219 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 11, i64 %124, !dbg !101
  %220 = load i32, ptr %219, align 4, !dbg !101, !tbaa !37
  %221 = getelementptr inbounds i32, ptr %1, i64 %84, !dbg !102
  store i32 %220, ptr %221, align 4, !dbg !103, !tbaa !37
  %222 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 12, i64 %124, !dbg !101
  %223 = load i32, ptr %222, align 4, !dbg !101, !tbaa !37
  %224 = getelementptr inbounds i32, ptr %1, i64 %90, !dbg !102
  store i32 %223, ptr %224, align 4, !dbg !103, !tbaa !37
  %225 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 13, i64 %124, !dbg !101
  %226 = load i32, ptr %225, align 4, !dbg !101, !tbaa !37
  %227 = getelementptr inbounds i32, ptr %1, i64 %96, !dbg !102
  store i32 %226, ptr %227, align 4, !dbg !103, !tbaa !37
  %228 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 14, i64 %124, !dbg !101
  %229 = load i32, ptr %228, align 4, !dbg !101, !tbaa !37
  %230 = getelementptr inbounds i32, ptr %1, i64 %102, !dbg !102
  store i32 %229, ptr %230, align 4, !dbg !103, !tbaa !37
  %231 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 15, i64 %124, !dbg !101
  %232 = load i32, ptr %231, align 4, !dbg !101, !tbaa !37
  %233 = getelementptr inbounds i32, ptr %1, i64 %108, !dbg !102
  store i32 %232, ptr %233, align 4, !dbg !103, !tbaa !37
  %234 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_1PiS_iiiiE4temp to ptr), i64 0, i64 16, i64 %124, !dbg !101
  %235 = load i32, ptr %234, align 4, !dbg !101, !tbaa !37
  %236 = getelementptr inbounds i32, ptr %1, i64 %114, !dbg !102
  store i32 %235, ptr %236, align 4, !dbg !103, !tbaa !37
  ret void, !dbg !104
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #2

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z20needle_cuda_shared_2PiS_iiii(ptr noundef readonly captures(none) %0, ptr noundef captures(none) %1, i32 noundef %2, i32 noundef %3, i32 noundef %4, i32 noundef %5) local_unnamed_addr #1 !dbg !105 {
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !106
  %8 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !108
  %9 = sub i32 %7, %4, !dbg !110
  %10 = add i32 %9, %5, !dbg !111
  %11 = xor i32 %7, -1, !dbg !112
  %12 = add i32 %5, %11, !dbg !112
  %13 = shl nsw i32 %2, 4, !dbg !113
  %14 = mul nsw i32 %13, %12, !dbg !114
  %15 = shl nsw i32 %10, 4, !dbg !115
  %16 = add nsw i32 %14, %15, !dbg !116
  %17 = add nsw i32 %16, %8, !dbg !117
  %18 = add nsw i32 %2, 1, !dbg !118
  %19 = add nsw i32 %18, %17, !dbg !119
  %20 = zext nneg i32 %8 to i64
  %21 = sext i32 %19 to i64, !dbg !120
  %22 = getelementptr inbounds i32, ptr %0, i64 %21, !dbg !120
  %23 = load i32, ptr %22, align 4, !dbg !120, !tbaa !37
  %24 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 0, i64 %20, !dbg !121
  store i32 %23, ptr %24, align 4, !dbg !122, !tbaa !37
  %25 = add nsw i32 %2, %19, !dbg !123
  %26 = sext i32 %25 to i64, !dbg !120
  %27 = getelementptr inbounds i32, ptr %0, i64 %26, !dbg !120
  %28 = load i32, ptr %27, align 4, !dbg !120, !tbaa !37
  %29 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 1, i64 %20, !dbg !121
  store i32 %28, ptr %29, align 4, !dbg !122, !tbaa !37
  %30 = shl nsw i32 %2, 1, !dbg !124
  %31 = add nsw i32 %30, %19, !dbg !123
  %32 = sext i32 %31 to i64, !dbg !120
  %33 = getelementptr inbounds i32, ptr %0, i64 %32, !dbg !120
  %34 = load i32, ptr %33, align 4, !dbg !120, !tbaa !37
  %35 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 2, i64 %20, !dbg !121
  store i32 %34, ptr %35, align 4, !dbg !122, !tbaa !37
  %36 = mul nsw i32 %2, 3, !dbg !124
  %37 = add nsw i32 %36, %19, !dbg !123
  %38 = sext i32 %37 to i64, !dbg !120
  %39 = getelementptr inbounds i32, ptr %0, i64 %38, !dbg !120
  %40 = load i32, ptr %39, align 4, !dbg !120, !tbaa !37
  %41 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 3, i64 %20, !dbg !121
  store i32 %40, ptr %41, align 4, !dbg !122, !tbaa !37
  %42 = shl nsw i32 %2, 2, !dbg !124
  %43 = add nsw i32 %42, %19, !dbg !123
  %44 = sext i32 %43 to i64, !dbg !120
  %45 = getelementptr inbounds i32, ptr %0, i64 %44, !dbg !120
  %46 = load i32, ptr %45, align 4, !dbg !120, !tbaa !37
  %47 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 4, i64 %20, !dbg !121
  store i32 %46, ptr %47, align 4, !dbg !122, !tbaa !37
  %48 = mul nsw i32 %2, 5, !dbg !124
  %49 = add nsw i32 %48, %19, !dbg !123
  %50 = sext i32 %49 to i64, !dbg !120
  %51 = getelementptr inbounds i32, ptr %0, i64 %50, !dbg !120
  %52 = load i32, ptr %51, align 4, !dbg !120, !tbaa !37
  %53 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 5, i64 %20, !dbg !121
  store i32 %52, ptr %53, align 4, !dbg !122, !tbaa !37
  %54 = mul nsw i32 %2, 6, !dbg !124
  %55 = add nsw i32 %54, %19, !dbg !123
  %56 = sext i32 %55 to i64, !dbg !120
  %57 = getelementptr inbounds i32, ptr %0, i64 %56, !dbg !120
  %58 = load i32, ptr %57, align 4, !dbg !120, !tbaa !37
  %59 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 6, i64 %20, !dbg !121
  store i32 %58, ptr %59, align 4, !dbg !122, !tbaa !37
  %60 = mul nsw i32 %2, 7, !dbg !124
  %61 = add nsw i32 %60, %19, !dbg !123
  %62 = sext i32 %61 to i64, !dbg !120
  %63 = getelementptr inbounds i32, ptr %0, i64 %62, !dbg !120
  %64 = load i32, ptr %63, align 4, !dbg !120, !tbaa !37
  %65 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 7, i64 %20, !dbg !121
  store i32 %64, ptr %65, align 4, !dbg !122, !tbaa !37
  %66 = shl nsw i32 %2, 3, !dbg !124
  %67 = add nsw i32 %66, %19, !dbg !123
  %68 = sext i32 %67 to i64, !dbg !120
  %69 = getelementptr inbounds i32, ptr %0, i64 %68, !dbg !120
  %70 = load i32, ptr %69, align 4, !dbg !120, !tbaa !37
  %71 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 8, i64 %20, !dbg !121
  store i32 %70, ptr %71, align 4, !dbg !122, !tbaa !37
  %72 = mul nsw i32 %2, 9, !dbg !124
  %73 = add nsw i32 %72, %19, !dbg !123
  %74 = sext i32 %73 to i64, !dbg !120
  %75 = getelementptr inbounds i32, ptr %0, i64 %74, !dbg !120
  %76 = load i32, ptr %75, align 4, !dbg !120, !tbaa !37
  %77 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 9, i64 %20, !dbg !121
  store i32 %76, ptr %77, align 4, !dbg !122, !tbaa !37
  %78 = mul nsw i32 %2, 10, !dbg !124
  %79 = add nsw i32 %78, %19, !dbg !123
  %80 = sext i32 %79 to i64, !dbg !120
  %81 = getelementptr inbounds i32, ptr %0, i64 %80, !dbg !120
  %82 = load i32, ptr %81, align 4, !dbg !120, !tbaa !37
  %83 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 10, i64 %20, !dbg !121
  store i32 %82, ptr %83, align 4, !dbg !122, !tbaa !37
  %84 = mul nsw i32 %2, 11, !dbg !124
  %85 = add nsw i32 %84, %19, !dbg !123
  %86 = sext i32 %85 to i64, !dbg !120
  %87 = getelementptr inbounds i32, ptr %0, i64 %86, !dbg !120
  %88 = load i32, ptr %87, align 4, !dbg !120, !tbaa !37
  %89 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 11, i64 %20, !dbg !121
  store i32 %88, ptr %89, align 4, !dbg !122, !tbaa !37
  %90 = mul nsw i32 %2, 12, !dbg !124
  %91 = add nsw i32 %90, %19, !dbg !123
  %92 = sext i32 %91 to i64, !dbg !120
  %93 = getelementptr inbounds i32, ptr %0, i64 %92, !dbg !120
  %94 = load i32, ptr %93, align 4, !dbg !120, !tbaa !37
  %95 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 12, i64 %20, !dbg !121
  store i32 %94, ptr %95, align 4, !dbg !122, !tbaa !37
  %96 = mul nsw i32 %2, 13, !dbg !124
  %97 = add nsw i32 %96, %19, !dbg !123
  %98 = sext i32 %97 to i64, !dbg !120
  %99 = getelementptr inbounds i32, ptr %0, i64 %98, !dbg !120
  %100 = load i32, ptr %99, align 4, !dbg !120, !tbaa !37
  %101 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 13, i64 %20, !dbg !121
  store i32 %100, ptr %101, align 4, !dbg !122, !tbaa !37
  %102 = mul nsw i32 %2, 14, !dbg !124
  %103 = add nsw i32 %102, %19, !dbg !123
  %104 = sext i32 %103 to i64, !dbg !120
  %105 = getelementptr inbounds i32, ptr %0, i64 %104, !dbg !120
  %106 = load i32, ptr %105, align 4, !dbg !120, !tbaa !37
  %107 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 14, i64 %20, !dbg !121
  store i32 %106, ptr %107, align 4, !dbg !122, !tbaa !37
  %108 = mul nsw i32 %2, 15, !dbg !124
  %109 = add nsw i32 %108, %19, !dbg !123
  %110 = sext i32 %109 to i64, !dbg !120
  %111 = getelementptr inbounds i32, ptr %0, i64 %110, !dbg !120
  %112 = load i32, ptr %111, align 4, !dbg !120, !tbaa !37
  %113 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 15, i64 %20, !dbg !121
  store i32 %112, ptr %113, align 4, !dbg !122, !tbaa !37
  tail call void @llvm.nvvm.barrier0(), !dbg !125
  %114 = icmp eq i32 %8, 0, !dbg !126
  br i1 %114, label %115, label %119, !dbg !126

115:                                              ; preds = %6
  %116 = sext i32 %16 to i64
  %117 = getelementptr inbounds i32, ptr %1, i64 %116
  %118 = load i32, ptr %117, align 4, !dbg !127, !tbaa !37
  store i32 %118, ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), align 4, !dbg !128, !tbaa !37
  br label %119, !dbg !129

119:                                              ; preds = %115, %6
  %120 = add nuw nsw i32 %8, 1, !dbg !130
  %121 = mul i32 %2, %120, !dbg !130
  %122 = add i32 %121, %16, !dbg !131
  %123 = sext i32 %122 to i64, !dbg !132
  %124 = getelementptr inbounds i32, ptr %1, i64 %123, !dbg !132
  %125 = load i32, ptr %124, align 4, !dbg !132, !tbaa !37
  %126 = zext nneg i32 %120 to i64, !dbg !133
  %127 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %126, !dbg !133
  store i32 %125, ptr %127, align 4, !dbg !134, !tbaa !37
  tail call void @llvm.nvvm.barrier0(), !dbg !135
  %128 = sext i32 %17 to i64, !dbg !136
  %129 = getelementptr i32, ptr %1, i64 %128, !dbg !136
  %130 = getelementptr i8, ptr %129, i64 4, !dbg !136
  %131 = load i32, ptr %130, align 4, !dbg !136, !tbaa !37
  %132 = getelementptr inbounds nuw [17 x i32], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %126, !dbg !137
  store i32 %131, ptr %132, align 4, !dbg !138, !tbaa !37
  tail call void @llvm.nvvm.barrier0(), !dbg !139
  br label %140, !dbg !140

133:                                              ; preds = %162
  %134 = add nuw nsw i32 %8, 16
  %135 = sub nsw i32 16, %8
  %136 = sub nsw i32 15, %8
  %137 = sext i32 %136 to i64
  %138 = add nuw nsw i32 %8, 15, !dbg !141
  %139 = sext i32 %135 to i64
  br label %165, !dbg !141

140:                                              ; preds = %119, %162
  %141 = phi i32 [ 0, %119 ], [ %163, %162 ]
  %142 = icmp samesign ugt i32 %8, %141, !dbg !142
  br i1 %142, label %162, label %143, !dbg !142

143:                                              ; preds = %140
  %144 = sub nuw nsw i32 %141, %8, !dbg !143
  %145 = add nuw nsw i32 %144, 1, !dbg !144
  %146 = zext nneg i32 %144 to i64, !dbg !145
  %147 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %146, i64 %20, !dbg !145
  %148 = load i32, ptr %147, align 4, !dbg !145, !tbaa !37
  %149 = getelementptr inbounds nuw [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 %146, i64 %20, !dbg !146
  %150 = load i32, ptr %149, align 4, !dbg !146, !tbaa !37
  %151 = add nsw i32 %150, %148, !dbg !147
  %152 = zext nneg i32 %145 to i64, !dbg !148
  %153 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %152, i64 %20, !dbg !148
  %154 = load i32, ptr %153, align 4, !dbg !148, !tbaa !37
  %155 = sub nsw i32 %154, %3, !dbg !149
  %156 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %146, i64 %126, !dbg !150
  %157 = load i32, ptr %156, align 4, !dbg !150, !tbaa !37
  %158 = sub nsw i32 %157, %3, !dbg !151
  %159 = tail call i32 @llvm.smax.i32(i32 %151, i32 %155)
  %160 = tail call noundef i32 @llvm.smax.i32(i32 %159, i32 %158), !dbg !152
  %161 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %152, i64 %126, !dbg !154
  store i32 %160, ptr %161, align 4, !dbg !155, !tbaa !37
  br label %162, !dbg !156

162:                                              ; preds = %143, %140
  tail call void @llvm.nvvm.barrier0(), !dbg !157
  %163 = add nuw nsw i32 %141, 1, !dbg !158
  %164 = icmp eq i32 %163, 16, !dbg !159
  br i1 %164, label %133, label %140, !dbg !140, !llvm.loop !160

165:                                              ; preds = %133, %187
  %166 = phi i32 [ 14, %133 ], [ %188, %187 ]
  %167 = icmp samesign ugt i32 %8, %166, !dbg !162
  br i1 %167, label %187, label %168, !dbg !162

168:                                              ; preds = %165
  %169 = sub nuw nsw i32 %134, %166, !dbg !163
  %170 = sub nuw nsw i32 %138, %166
  %171 = zext nneg i32 %170 to i64, !dbg !164
  %172 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %137, i64 %171, !dbg !164
  %173 = load i32, ptr %172, align 4, !dbg !164, !tbaa !37
  %174 = getelementptr inbounds [16 x [16 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE3ref to ptr), i64 0, i64 %137, i64 %171, !dbg !165
  %175 = load i32, ptr %174, align 4, !dbg !165, !tbaa !37
  %176 = add nsw i32 %175, %173, !dbg !166
  %177 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %139, i64 %171, !dbg !167
  %178 = load i32, ptr %177, align 4, !dbg !167, !tbaa !37
  %179 = sub nsw i32 %178, %3, !dbg !168
  %180 = zext nneg i32 %169 to i64, !dbg !169
  %181 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %137, i64 %180, !dbg !169
  %182 = load i32, ptr %181, align 4, !dbg !169, !tbaa !37
  %183 = sub nsw i32 %182, %3, !dbg !170
  %184 = tail call i32 @llvm.smax.i32(i32 %176, i32 %179)
  %185 = tail call noundef i32 @llvm.smax.i32(i32 %184, i32 %183), !dbg !171
  %186 = getelementptr inbounds [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 %139, i64 %180, !dbg !173
  store i32 %185, ptr %186, align 4, !dbg !174, !tbaa !37
  br label %187, !dbg !175

187:                                              ; preds = %168, %165
  tail call void @llvm.nvvm.barrier0(), !dbg !176
  %188 = add nsw i32 %166, -1, !dbg !177
  %189 = icmp eq i32 %166, 0, !dbg !178
  br i1 %189, label %190, label %165, !dbg !141, !llvm.loop !179

190:                                              ; preds = %187
  %191 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 1, i64 %126, !dbg !181
  %192 = load i32, ptr %191, align 4, !dbg !181, !tbaa !37
  %193 = getelementptr inbounds i32, ptr %1, i64 %21, !dbg !182
  store i32 %192, ptr %193, align 4, !dbg !183, !tbaa !37
  %194 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 2, i64 %126, !dbg !181
  %195 = load i32, ptr %194, align 4, !dbg !181, !tbaa !37
  %196 = getelementptr inbounds i32, ptr %1, i64 %26, !dbg !182
  store i32 %195, ptr %196, align 4, !dbg !183, !tbaa !37
  %197 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 3, i64 %126, !dbg !181
  %198 = load i32, ptr %197, align 4, !dbg !181, !tbaa !37
  %199 = getelementptr inbounds i32, ptr %1, i64 %32, !dbg !182
  store i32 %198, ptr %199, align 4, !dbg !183, !tbaa !37
  %200 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 4, i64 %126, !dbg !181
  %201 = load i32, ptr %200, align 4, !dbg !181, !tbaa !37
  %202 = getelementptr inbounds i32, ptr %1, i64 %38, !dbg !182
  store i32 %201, ptr %202, align 4, !dbg !183, !tbaa !37
  %203 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 5, i64 %126, !dbg !181
  %204 = load i32, ptr %203, align 4, !dbg !181, !tbaa !37
  %205 = getelementptr inbounds i32, ptr %1, i64 %44, !dbg !182
  store i32 %204, ptr %205, align 4, !dbg !183, !tbaa !37
  %206 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 6, i64 %126, !dbg !181
  %207 = load i32, ptr %206, align 4, !dbg !181, !tbaa !37
  %208 = getelementptr inbounds i32, ptr %1, i64 %50, !dbg !182
  store i32 %207, ptr %208, align 4, !dbg !183, !tbaa !37
  %209 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 7, i64 %126, !dbg !181
  %210 = load i32, ptr %209, align 4, !dbg !181, !tbaa !37
  %211 = getelementptr inbounds i32, ptr %1, i64 %56, !dbg !182
  store i32 %210, ptr %211, align 4, !dbg !183, !tbaa !37
  %212 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 8, i64 %126, !dbg !181
  %213 = load i32, ptr %212, align 4, !dbg !181, !tbaa !37
  %214 = getelementptr inbounds i32, ptr %1, i64 %62, !dbg !182
  store i32 %213, ptr %214, align 4, !dbg !183, !tbaa !37
  %215 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 9, i64 %126, !dbg !181
  %216 = load i32, ptr %215, align 4, !dbg !181, !tbaa !37
  %217 = getelementptr inbounds i32, ptr %1, i64 %68, !dbg !182
  store i32 %216, ptr %217, align 4, !dbg !183, !tbaa !37
  %218 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 10, i64 %126, !dbg !181
  %219 = load i32, ptr %218, align 4, !dbg !181, !tbaa !37
  %220 = getelementptr inbounds i32, ptr %1, i64 %74, !dbg !182
  store i32 %219, ptr %220, align 4, !dbg !183, !tbaa !37
  %221 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 11, i64 %126, !dbg !181
  %222 = load i32, ptr %221, align 4, !dbg !181, !tbaa !37
  %223 = getelementptr inbounds i32, ptr %1, i64 %80, !dbg !182
  store i32 %222, ptr %223, align 4, !dbg !183, !tbaa !37
  %224 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 12, i64 %126, !dbg !181
  %225 = load i32, ptr %224, align 4, !dbg !181, !tbaa !37
  %226 = getelementptr inbounds i32, ptr %1, i64 %86, !dbg !182
  store i32 %225, ptr %226, align 4, !dbg !183, !tbaa !37
  %227 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 13, i64 %126, !dbg !181
  %228 = load i32, ptr %227, align 4, !dbg !181, !tbaa !37
  %229 = getelementptr inbounds i32, ptr %1, i64 %92, !dbg !182
  store i32 %228, ptr %229, align 4, !dbg !183, !tbaa !37
  %230 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 14, i64 %126, !dbg !181
  %231 = load i32, ptr %230, align 4, !dbg !181, !tbaa !37
  %232 = getelementptr inbounds i32, ptr %1, i64 %98, !dbg !182
  store i32 %231, ptr %232, align 4, !dbg !183, !tbaa !37
  %233 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 15, i64 %126, !dbg !181
  %234 = load i32, ptr %233, align 4, !dbg !181, !tbaa !37
  %235 = getelementptr inbounds i32, ptr %1, i64 %104, !dbg !182
  store i32 %234, ptr %235, align 4, !dbg !183, !tbaa !37
  %236 = getelementptr inbounds nuw [17 x [17 x i32]], ptr addrspacecast (ptr addrspace(3) @_ZZ20needle_cuda_shared_2PiS_iiiiE4temp to ptr), i64 0, i64 16, i64 %126, !dbg !181
  %237 = load i32, ptr %236, align 4, !dbg !181, !tbaa !37
  %238 = getelementptr inbounds i32, ptr %1, i64 %110, !dbg !182
  store i32 %237, ptr %238, align 4, !dbg !183, !tbaa !37
  ret void, !dbg !184
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #3

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #3

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i32 @llvm.smax.i32(i32, i32) #4

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" }
attributes #1 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #2 = { convergent nocallback nounwind }
attributes #3 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #4 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
!7 = !DIFile(filename: "needle.cu", directory: "/home/john/nvidia/rodinia/cuda/nw")
!8 = !{ptr @_Z20needle_cuda_shared_1PiS_iiii}
!9 = !{ptr @_Z20needle_cuda_shared_2PiS_iiii}
!10 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!11 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!12 = !{i32 2, i32 0}
!13 = distinct !DISubprogram(name: "maximum", scope: !14, file: !14, line: 9, type: !15, scopeLine: 11, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!14 = !DIFile(filename: "./needle_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/nw")
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 19, column: 7, scope: !13)
!18 = !DILocation(line: 24, column: 1, scope: !13)
!19 = distinct !DISubprogram(name: "needle_cuda_shared_1", scope: !14, file: !14, line: 27, type: !15, scopeLine: 33, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!20 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !23)
!21 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !22, file: !22, line: 66, type: !15, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!22 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!23 = distinct !DILocation(line: 34, column: 12, scope: !19)
!24 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !26)
!25 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !22, file: !22, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!26 = distinct !DILocation(line: 35, column: 12, scope: !19)
!27 = !DILocation(line: 38, column: 25, scope: !19)
!28 = !DILocation(line: 40, column: 22, scope: !19)
!29 = !DILocation(line: 40, column: 35, scope: !19)
!30 = !DILocation(line: 40, column: 60, scope: !19)
!31 = !DILocation(line: 40, column: 47, scope: !19)
!32 = !DILocation(line: 40, column: 72, scope: !19)
!33 = !DILocation(line: 40, column: 86, scope: !19)
!34 = !DILocation(line: 40, column: 77, scope: !19)
!35 = !DILocation(line: 48, column: 11, scope: !19)
!36 = !DILocation(line: 49, column: 19, scope: !19)
!37 = !{!38, !38, i64 0}
!38 = !{!"int", !39, i64 0}
!39 = !{!"omnipotent char", !40, i64 0}
!40 = !{!"Simple C++ TBAA"}
!41 = !DILocation(line: 49, column: 17, scope: !19)
!42 = !DILocation(line: 49, column: 5, scope: !19)
!43 = !DILocation(line: 53, column: 17, scope: !19)
!44 = !DILocation(line: 53, column: 3, scope: !19)
!45 = !DILocation(line: 53, column: 15, scope: !19)
!46 = !DILocation(line: 53, column: 34, scope: !19)
!47 = !DILocation(line: 53, column: 41, scope: !19)
!48 = !DILocation(line: 55, column: 3, scope: !19)
!49 = !DILocation(line: 42, column: 74, scope: !19)
!50 = !DILocation(line: 57, column: 41, scope: !19)
!51 = !DILocation(line: 57, column: 21, scope: !19)
!52 = !DILocation(line: 57, column: 3, scope: !19)
!53 = !DILocation(line: 57, column: 19, scope: !19)
!54 = !DILocation(line: 59, column: 3, scope: !19)
!55 = !DILocation(line: 61, column: 21, scope: !19)
!56 = !DILocation(line: 61, column: 3, scope: !19)
!57 = !DILocation(line: 61, column: 19, scope: !19)
!58 = !DILocation(line: 63, column: 3, scope: !19)
!59 = !DILocation(line: 66, column: 3, scope: !19)
!60 = !DILocation(line: 85, column: 2, scope: !19)
!61 = !DILocation(line: 68, column: 12, scope: !19)
!62 = !DILocation(line: 71, column: 24, scope: !19)
!63 = !DILocation(line: 71, column: 29, scope: !19)
!64 = !DILocation(line: 73, column: 49, scope: !19)
!65 = !DILocation(line: 73, column: 82, scope: !19)
!66 = !DILocation(line: 73, column: 80, scope: !19)
!67 = !DILocation(line: 74, column: 43, scope: !19)
!68 = !DILocation(line: 74, column: 73, scope: !19)
!69 = !DILocation(line: 75, column: 13, scope: !19)
!70 = !DILocation(line: 75, column: 43, scope: !19)
!71 = !DILocation(line: 19, column: 7, scope: !13, inlinedAt: !72)
!72 = distinct !DILocation(line: 73, column: 40, scope: !19)
!73 = !DILocation(line: 73, column: 11, scope: !19)
!74 = !DILocation(line: 73, column: 38, scope: !19)
!75 = !DILocation(line: 79, column: 4, scope: !19)
!76 = !DILocation(line: 81, column: 4, scope: !19)
!77 = !DILocation(line: 66, column: 38, scope: !19)
!78 = !DILocation(line: 66, column: 22, scope: !19)
!79 = distinct !{!79, !59, !80, !81}
!80 = !DILocation(line: 83, column: 5, scope: !19)
!81 = !{!"llvm.loop.mustprogress"}
!82 = !DILocation(line: 87, column: 12, scope: !19)
!83 = !DILocation(line: 89, column: 38, scope: !19)
!84 = !DILocation(line: 92, column: 49, scope: !19)
!85 = !DILocation(line: 92, column: 82, scope: !19)
!86 = !DILocation(line: 92, column: 80, scope: !19)
!87 = !DILocation(line: 93, column: 43, scope: !19)
!88 = !DILocation(line: 93, column: 73, scope: !19)
!89 = !DILocation(line: 94, column: 13, scope: !19)
!90 = !DILocation(line: 94, column: 43, scope: !19)
!91 = !DILocation(line: 19, column: 7, scope: !13, inlinedAt: !92)
!92 = distinct !DILocation(line: 92, column: 40, scope: !19)
!93 = !DILocation(line: 92, column: 11, scope: !19)
!94 = !DILocation(line: 92, column: 38, scope: !19)
!95 = !DILocation(line: 96, column: 4, scope: !19)
!96 = !DILocation(line: 98, column: 4, scope: !19)
!97 = !DILocation(line: 85, column: 41, scope: !19)
!98 = !DILocation(line: 85, column: 34, scope: !19)
!99 = distinct !{!99, !60, !100, !81}
!100 = !DILocation(line: 99, column: 3, scope: !19)
!101 = !DILocation(line: 102, column: 36, scope: !19)
!102 = !DILocation(line: 102, column: 3, scope: !19)
!103 = !DILocation(line: 102, column: 34, scope: !19)
!104 = !DILocation(line: 104, column: 1, scope: !19)
!105 = distinct !DISubprogram(name: "needle_cuda_shared_2", scope: !14, file: !14, line: 108, type: !15, scopeLine: 115, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!106 = !DILocation(line: 66, column: 3, scope: !21, inlinedAt: !107)
!107 = distinct !DILocation(line: 117, column: 12, scope: !105)
!108 = !DILocation(line: 53, column: 3, scope: !25, inlinedAt: !109)
!109 = distinct !DILocation(line: 118, column: 12, scope: !105)
!110 = !DILocation(line: 120, column: 22, scope: !105)
!111 = !DILocation(line: 120, column: 36, scope: !105)
!112 = !DILocation(line: 121, column: 36, scope: !105)
!113 = !DILocation(line: 123, column: 22, scope: !105)
!114 = !DILocation(line: 123, column: 35, scope: !105)
!115 = !DILocation(line: 123, column: 60, scope: !105)
!116 = !DILocation(line: 123, column: 47, scope: !105)
!117 = !DILocation(line: 123, column: 72, scope: !105)
!118 = !DILocation(line: 123, column: 86, scope: !105)
!119 = !DILocation(line: 123, column: 77, scope: !105)
!120 = !DILocation(line: 132, column: 17, scope: !105)
!121 = !DILocation(line: 132, column: 3, scope: !105)
!122 = !DILocation(line: 132, column: 15, scope: !105)
!123 = !DILocation(line: 132, column: 34, scope: !105)
!124 = !DILocation(line: 132, column: 41, scope: !105)
!125 = !DILocation(line: 134, column: 3, scope: !105)
!126 = !DILocation(line: 136, column: 11, scope: !105)
!127 = !DILocation(line: 137, column: 19, scope: !105)
!128 = !DILocation(line: 137, column: 17, scope: !105)
!129 = !DILocation(line: 137, column: 5, scope: !105)
!130 = !DILocation(line: 125, column: 74, scope: !105)
!131 = !DILocation(line: 140, column: 41, scope: !105)
!132 = !DILocation(line: 140, column: 21, scope: !105)
!133 = !DILocation(line: 140, column: 3, scope: !105)
!134 = !DILocation(line: 140, column: 19, scope: !105)
!135 = !DILocation(line: 142, column: 3, scope: !105)
!136 = !DILocation(line: 144, column: 21, scope: !105)
!137 = !DILocation(line: 144, column: 3, scope: !105)
!138 = !DILocation(line: 144, column: 19, scope: !105)
!139 = !DILocation(line: 146, column: 3, scope: !105)
!140 = !DILocation(line: 149, column: 3, scope: !105)
!141 = !DILocation(line: 167, column: 2, scope: !105)
!142 = !DILocation(line: 151, column: 12, scope: !105)
!143 = !DILocation(line: 154, column: 24, scope: !105)
!144 = !DILocation(line: 154, column: 29, scope: !105)
!145 = !DILocation(line: 156, column: 49, scope: !105)
!146 = !DILocation(line: 156, column: 82, scope: !105)
!147 = !DILocation(line: 156, column: 80, scope: !105)
!148 = !DILocation(line: 157, column: 43, scope: !105)
!149 = !DILocation(line: 157, column: 73, scope: !105)
!150 = !DILocation(line: 158, column: 13, scope: !105)
!151 = !DILocation(line: 158, column: 43, scope: !105)
!152 = !DILocation(line: 19, column: 7, scope: !13, inlinedAt: !153)
!153 = distinct !DILocation(line: 156, column: 40, scope: !105)
!154 = !DILocation(line: 156, column: 11, scope: !105)
!155 = !DILocation(line: 156, column: 38, scope: !105)
!156 = !DILocation(line: 160, column: 4, scope: !105)
!157 = !DILocation(line: 162, column: 4, scope: !105)
!158 = !DILocation(line: 149, column: 38, scope: !105)
!159 = !DILocation(line: 149, column: 22, scope: !105)
!160 = distinct !{!160, !140, !161, !81}
!161 = !DILocation(line: 164, column: 5, scope: !105)
!162 = !DILocation(line: 169, column: 12, scope: !105)
!163 = !DILocation(line: 171, column: 38, scope: !105)
!164 = !DILocation(line: 174, column: 49, scope: !105)
!165 = !DILocation(line: 174, column: 82, scope: !105)
!166 = !DILocation(line: 174, column: 80, scope: !105)
!167 = !DILocation(line: 175, column: 43, scope: !105)
!168 = !DILocation(line: 175, column: 73, scope: !105)
!169 = !DILocation(line: 176, column: 13, scope: !105)
!170 = !DILocation(line: 176, column: 43, scope: !105)
!171 = !DILocation(line: 19, column: 7, scope: !13, inlinedAt: !172)
!172 = distinct !DILocation(line: 174, column: 40, scope: !105)
!173 = !DILocation(line: 174, column: 11, scope: !105)
!174 = !DILocation(line: 174, column: 38, scope: !105)
!175 = !DILocation(line: 179, column: 4, scope: !105)
!176 = !DILocation(line: 181, column: 4, scope: !105)
!177 = !DILocation(line: 167, column: 41, scope: !105)
!178 = !DILocation(line: 167, column: 34, scope: !105)
!179 = distinct !{!179, !141, !180, !81}
!180 = !DILocation(line: 182, column: 3, scope: !105)
!181 = !DILocation(line: 186, column: 36, scope: !105)
!182 = !DILocation(line: 186, column: 3, scope: !105)
!183 = !DILocation(line: 186, column: 34, scope: !105)
!184 = !DILocation(line: 188, column: 1, scope: !105)
