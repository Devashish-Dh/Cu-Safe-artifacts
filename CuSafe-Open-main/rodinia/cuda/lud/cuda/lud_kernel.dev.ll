; ModuleID = 'lud_kernel.cu'
source_filename = "lud_kernel.cu"
target datalayout = "e-p6:32:32-i64:64-i128:128-v16:16-v32:32-n16:32:64"
target triple = "nvptx64-nvidia-cuda"

@_ZZ12lud_diagonalPfiiE6shadow = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ13lud_perimeterPfiiE3dia = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ13lud_perimeterPfiiE8peri_row = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ13lud_perimeterPfiiE8peri_col = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ12lud_internalPfiiE8peri_row = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4
@_ZZ12lud_internalPfiiE8peri_col = internal unnamed_addr addrspace(3) global [16 x [16 x float]] undef, align 4

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z12lud_diagonalPfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !14 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !17
  %5 = add i32 %2, %4, !dbg !21
  %6 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !22
  %7 = add i32 %2, %6, !dbg !25
  %8 = icmp slt i32 %5, %1, !dbg !26
  %9 = icmp slt i32 %7, %1
  %10 = and i1 %8, %9, !dbg !27
  br i1 %10, label %11, label %17, !dbg !27

11:                                               ; preds = %3
  %12 = mul nsw i32 %5, %1, !dbg !28
  %13 = add nsw i32 %12, %7, !dbg !29
  %14 = sext i32 %13 to i64, !dbg !30
  %15 = getelementptr inbounds float, ptr %0, i64 %14, !dbg !30
  %16 = load float, ptr %15, align 4, !dbg !30, !tbaa !31
  br label %17, !dbg !35

17:                                               ; preds = %3, %11
  %18 = phi float [ %16, %11 ], [ 0.000000e+00, %3 ]
  %19 = zext nneg i32 %4 to i64, !dbg !36
  %20 = zext nneg i32 %6 to i64, !dbg !36
  %21 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %19, i64 %20, !dbg !36
  store float %18, ptr %21, align 4, !dbg !36, !tbaa !31
  tail call void @llvm.nvvm.barrier0(), !dbg !37
  %22 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %19, i64 %20
  %23 = icmp eq i32 %4, 0
  %24 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %20, i64 %19
  %25 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %20, i64 %19
  %26 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %20, i64 %19
  %27 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %19, i64 %19
  %28 = and i32 %4, 1
  %29 = icmp eq i32 %4, 1
  %30 = and i32 %4, 1022
  %31 = icmp eq i32 %28, 0
  br label %32, !dbg !38

32:                                               ; preds = %17, %138
  %33 = phi i32 [ 0, %17 ], [ %139, %138 ]
  %34 = icmp samesign ugt i32 %6, %33, !dbg !39
  %35 = icmp eq i32 %4, %33
  %36 = and i1 %34, %35, !dbg !40
  br i1 %36, label %37, label %81, !dbg !40

37:                                               ; preds = %32
  br i1 %23, label %38, label %40, !dbg !41

38:                                               ; preds = %37
  %39 = load float, ptr %25, align 4, !dbg !42, !tbaa !31
  br label %77, !dbg !41

40:                                               ; preds = %37
  %41 = load float, ptr %24, align 4, !tbaa !31
  br i1 %29, label %66, label %42, !dbg !41

42:                                               ; preds = %40, %42
  %43 = phi float [ %60, %42 ], [ %41, %40 ], !dbg !43
  %44 = phi i32 [ %61, %42 ], [ 0, %40 ]
  %45 = phi i32 [ %62, %42 ], [ 0, %40 ]
  %46 = zext nneg i32 %44 to i64, !dbg !43
  %47 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %20, i64 %46, !dbg !43
  %48 = load float, ptr %47, align 4, !dbg !43, !tbaa !31
  %49 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %46, i64 %19, !dbg !44
  %50 = load float, ptr %49, align 4, !dbg !44, !tbaa !31
  %51 = fmul contract float %48, %50, !dbg !45
  %52 = fsub contract float %43, %51, !dbg !46
  store float %52, ptr %24, align 4, !dbg !46, !tbaa !31
  %53 = or disjoint i32 %44, 1, !dbg !47
  %54 = zext nneg i32 %53 to i64, !dbg !43
  %55 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %20, i64 %54, !dbg !43
  %56 = load float, ptr %55, align 4, !dbg !43, !tbaa !31
  %57 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %54, i64 %19, !dbg !44
  %58 = load float, ptr %57, align 4, !dbg !44, !tbaa !31
  %59 = fmul contract float %56, %58, !dbg !45
  %60 = fsub contract float %52, %59, !dbg !46
  store float %60, ptr %24, align 4, !dbg !46, !tbaa !31
  %61 = add nuw nsw i32 %44, 2, !dbg !47
  %62 = add i32 %45, 2, !dbg !41
  %63 = icmp eq i32 %62, %30, !dbg !41
  br i1 %63, label %64, label %42, !dbg !41, !llvm.loop !48

64:                                               ; preds = %42
  %65 = zext nneg i32 %61 to i64, !dbg !43
  br label %66, !dbg !41

66:                                               ; preds = %64, %40
  %67 = phi float [ poison, %40 ], [ %60, %64 ]
  %68 = phi float [ %41, %40 ], [ %60, %64 ]
  %69 = phi i64 [ 0, %40 ], [ %65, %64 ]
  br i1 %31, label %77, label %70, !dbg !41

70:                                               ; preds = %66
  %71 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %20, i64 %69, !dbg !43
  %72 = load float, ptr %71, align 4, !dbg !43, !tbaa !31
  %73 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %69, i64 %19, !dbg !44
  %74 = load float, ptr %73, align 4, !dbg !44, !tbaa !31
  %75 = fmul contract float %72, %74, !dbg !45
  %76 = fsub contract float %68, %75, !dbg !46
  store float %76, ptr %24, align 4, !dbg !46, !tbaa !31
  br label %77, !dbg !51

77:                                               ; preds = %70, %66, %38
  %78 = phi float [ %39, %38 ], [ %67, %66 ], [ %76, %70 ], !dbg !42
  %79 = load float, ptr %27, align 4, !dbg !51, !tbaa !31
  %80 = fdiv contract float %78, %79, !dbg !52
  store float %80, ptr %26, align 4, !dbg !53, !tbaa !31
  br label %81, !dbg !54

81:                                               ; preds = %77, %32
  tail call void @llvm.nvvm.barrier0(), !dbg !55
  %82 = icmp samesign uge i32 %6, %33, !dbg !56
  %83 = icmp samesign ugt i32 %4, %33
  %84 = and i1 %82, %83, !dbg !57
  br i1 %84, label %85, label %138, !dbg !57

85:                                               ; preds = %81
  %86 = icmp eq i32 %33, 0, !dbg !58
  %87 = load float, ptr %22, align 4, !dbg !59, !tbaa !31
  br i1 %86, label %129, label %88, !dbg !60

88:                                               ; preds = %85
  %89 = and i32 %33, 1, !dbg !60
  %90 = icmp eq i32 %33, 1, !dbg !60
  br i1 %90, label %117, label %91, !dbg !60

91:                                               ; preds = %88
  %92 = and i32 %33, 2147483646, !dbg !60
  br label %93, !dbg !60

93:                                               ; preds = %93, %91
  %94 = phi float [ %87, %91 ], [ %111, %93 ], !dbg !61
  %95 = phi i32 [ 0, %91 ], [ %112, %93 ]
  %96 = phi i32 [ 0, %91 ], [ %113, %93 ]
  %97 = zext nneg i32 %95 to i64, !dbg !61
  %98 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %19, i64 %97, !dbg !61
  %99 = load float, ptr %98, align 4, !dbg !61, !tbaa !31
  %100 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %97, i64 %20, !dbg !62
  %101 = load float, ptr %100, align 4, !dbg !62, !tbaa !31
  %102 = fmul contract float %99, %101, !dbg !63
  %103 = fsub contract float %94, %102, !dbg !64
  store float %103, ptr %22, align 4, !dbg !64, !tbaa !31
  %104 = or disjoint i32 %95, 1, !dbg !65
  %105 = zext nneg i32 %104 to i64, !dbg !61
  %106 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %19, i64 %105, !dbg !61
  %107 = load float, ptr %106, align 4, !dbg !61, !tbaa !31
  %108 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %105, i64 %20, !dbg !62
  %109 = load float, ptr %108, align 4, !dbg !62, !tbaa !31
  %110 = fmul contract float %107, %109, !dbg !63
  %111 = fsub contract float %103, %110, !dbg !64
  store float %111, ptr %22, align 4, !dbg !64, !tbaa !31
  %112 = add nuw nsw i32 %95, 2, !dbg !65
  %113 = add i32 %96, 2, !dbg !60
  %114 = icmp eq i32 %113, %92, !dbg !60
  br i1 %114, label %115, label %93, !dbg !60, !llvm.loop !66

115:                                              ; preds = %93
  %116 = zext nneg i32 %112 to i64, !dbg !61
  br label %117, !dbg !60

117:                                              ; preds = %115, %88
  %118 = phi float [ poison, %88 ], [ %111, %115 ]
  %119 = phi float [ %87, %88 ], [ %111, %115 ]
  %120 = phi i64 [ 0, %88 ], [ %116, %115 ]
  %121 = icmp eq i32 %89, 0, !dbg !60
  br i1 %121, label %129, label %122, !dbg !60

122:                                              ; preds = %117
  %123 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %19, i64 %120, !dbg !61
  %124 = load float, ptr %123, align 4, !dbg !61, !tbaa !31
  %125 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %120, i64 %20, !dbg !62
  %126 = load float, ptr %125, align 4, !dbg !62, !tbaa !31
  %127 = fmul contract float %124, %126, !dbg !63
  %128 = fsub contract float %119, %127, !dbg !64
  store float %128, ptr %22, align 4, !dbg !64, !tbaa !31
  br label %129, !dbg !68

129:                                              ; preds = %122, %117, %85
  %130 = phi float [ %87, %85 ], [ %118, %117 ], [ %128, %122 ], !dbg !59
  %131 = zext nneg i32 %33 to i64, !dbg !68
  %132 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %19, i64 %131, !dbg !68
  %133 = load float, ptr %132, align 4, !dbg !68, !tbaa !31
  %134 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_diagonalPfiiE6shadow to ptr), i64 0, i64 %131, i64 %20, !dbg !69
  %135 = load float, ptr %134, align 4, !dbg !69, !tbaa !31
  %136 = fmul contract float %133, %135, !dbg !70
  %137 = fsub contract float %130, %136, !dbg !59
  store float %137, ptr %22, align 4, !dbg !59, !tbaa !31
  br label %138, !dbg !71

138:                                              ; preds = %129, %81
  tail call void @llvm.nvvm.barrier0(), !dbg !72
  %139 = add nuw nsw i32 %33, 1, !dbg !73
  %140 = icmp eq i32 %139, 16, !dbg !74
  br i1 %140, label %141, label %32, !dbg !38, !llvm.loop !75

141:                                              ; preds = %138
  br i1 %10, label %142, label %148, !dbg !77

142:                                              ; preds = %141
  %143 = mul nsw i32 %5, %1
  %144 = add nsw i32 %143, %7
  %145 = sext i32 %144 to i64
  %146 = getelementptr inbounds float, ptr %0, i64 %145
  %147 = load float, ptr %22, align 4, !dbg !78, !tbaa !31
  store float %147, ptr %146, align 4, !dbg !79, !tbaa !31
  br label %148, !dbg !80

148:                                              ; preds = %142, %141
  ret void, !dbg !81
}

; Function Attrs: convergent nocallback nounwind
declare void @llvm.nvvm.barrier0() #1

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z13lud_perimeterPfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !82 {
  %4 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !83
  %5 = add i32 %2, %4, !dbg !85
  %6 = icmp slt i32 %5, %1, !dbg !86
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !87
  %8 = add i32 %2, %7, !dbg !88
  %9 = icmp ult i32 %8, %1
  %10 = and i1 %6, %9, !dbg !89
  br i1 %10, label %11, label %17, !dbg !89

11:                                               ; preds = %3
  %12 = mul i32 %8, %1, !dbg !90
  %13 = add i32 %5, %12, !dbg !91
  %14 = zext i32 %13 to i64, !dbg !92
  %15 = getelementptr inbounds nuw float, ptr %0, i64 %14, !dbg !92
  %16 = load float, ptr %15, align 4, !dbg !92, !tbaa !31
  br label %17, !dbg !93

17:                                               ; preds = %3, %11
  %18 = phi float [ %16, %11 ], [ 0.000000e+00, %3 ]
  %19 = zext nneg i32 %7 to i64, !dbg !88
  %20 = zext nneg i32 %4 to i64, !dbg !88
  %21 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %19, i64 %20, !dbg !88
  store float %18, ptr %21, align 4, !dbg !88, !tbaa !31
  tail call void @llvm.nvvm.barrier0(), !dbg !94
  %22 = add i32 %5, 16, !dbg !95
  %23 = icmp slt i32 %8, %1, !dbg !96
  %24 = icmp slt i32 %22, %1
  %25 = and i1 %23, %24, !dbg !97
  br i1 %25, label %26, label %40, !dbg !97

26:                                               ; preds = %17
  %27 = mul nsw i32 %8, %1, !dbg !98
  %28 = add nsw i32 %27, %22, !dbg !99
  %29 = sext i32 %28 to i64, !dbg !100
  %30 = getelementptr inbounds float, ptr %0, i64 %29, !dbg !100
  %31 = load float, ptr %30, align 4, !dbg !100, !tbaa !31
  %32 = zext nneg i32 %7 to i64, !dbg !88
  %33 = zext nneg i32 %4 to i64, !dbg !88
  %34 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %32, i64 %33, !dbg !88
  store float %31, ptr %34, align 4, !dbg !88, !tbaa !31
  %35 = mul nsw i32 %22, %1, !dbg !101
  %36 = add nsw i32 %35, %8, !dbg !102
  %37 = sext i32 %36 to i64, !dbg !103
  %38 = getelementptr inbounds float, ptr %0, i64 %37, !dbg !103
  %39 = load float, ptr %38, align 4, !dbg !103, !tbaa !31
  br label %44, !dbg !104

40:                                               ; preds = %17
  %41 = zext nneg i32 %7 to i64, !dbg !88
  %42 = zext nneg i32 %4 to i64, !dbg !88
  %43 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %41, i64 %42, !dbg !88
  store float 0.000000e+00, ptr %43, align 4, !dbg !88, !tbaa !31
  br label %44, !dbg !105

44:                                               ; preds = %40, %26
  %45 = phi float [ %39, %26 ], [ 0.000000e+00, %40 ]
  %46 = zext nneg i32 %4 to i64, !dbg !88
  %47 = zext nneg i32 %7 to i64, !dbg !88
  %48 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr), i64 0, i64 %46, i64 %47, !dbg !88
  store float %45, ptr %48, align 4, !dbg !88, !tbaa !31
  tail call void @llvm.nvvm.barrier0(), !dbg !106
  %49 = icmp samesign ult i32 %4, 16
  %50 = zext nneg i32 %7 to i64
  %51 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %50, i64 %46
  %52 = and i32 %7, 1
  %53 = icmp eq i32 %7, 1
  %54 = and i32 %7, 1022
  %55 = icmp eq i32 %52, 0
  br label %60, !dbg !107

56:                                               ; preds = %100
  %57 = zext nneg i32 %7 to i64
  %58 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr), i64 0, i64 %46, i64 %57
  %59 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %57, i64 %57
  br label %103, !dbg !108

60:                                               ; preds = %44, %100
  %61 = phi i32 [ 1, %44 ], [ %101, %100 ]
  %62 = icmp eq i32 %7, %61, !dbg !109
  %63 = and i1 %49, %62, !dbg !110
  br i1 %63, label %64, label %100, !dbg !110

64:                                               ; preds = %60
  %65 = load float, ptr %51, align 4, !tbaa !31
  br i1 %53, label %90, label %66, !dbg !111

66:                                               ; preds = %64, %66
  %67 = phi i32 [ %85, %66 ], [ 0, %64 ]
  %68 = phi float [ %84, %66 ], [ %65, %64 ]
  %69 = phi i32 [ %86, %66 ], [ 0, %64 ]
  %70 = zext nneg i32 %67 to i64, !dbg !112
  %71 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %50, i64 %70, !dbg !112
  %72 = load float, ptr %71, align 4, !dbg !112, !tbaa !31
  %73 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %70, i64 %46, !dbg !113
  %74 = load float, ptr %73, align 4, !dbg !113, !tbaa !31
  %75 = fmul contract float %72, %74, !dbg !114
  %76 = fsub contract float %68, %75, !dbg !115
  store float %76, ptr %51, align 4, !dbg !115, !tbaa !31
  %77 = or disjoint i32 %67, 1, !dbg !116
  %78 = zext nneg i32 %77 to i64, !dbg !112
  %79 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %50, i64 %78, !dbg !112
  %80 = load float, ptr %79, align 4, !dbg !112, !tbaa !31
  %81 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %78, i64 %46, !dbg !113
  %82 = load float, ptr %81, align 4, !dbg !113, !tbaa !31
  %83 = fmul contract float %80, %82, !dbg !114
  %84 = fsub contract float %76, %83, !dbg !115
  store float %84, ptr %51, align 4, !dbg !115, !tbaa !31
  %85 = add nuw nsw i32 %67, 2, !dbg !116
  %86 = add i32 %69, 2, !dbg !111
  %87 = icmp eq i32 %86, %54, !dbg !111
  br i1 %87, label %88, label %66, !dbg !111, !llvm.loop !117

88:                                               ; preds = %66
  %89 = zext nneg i32 %85 to i64, !dbg !112
  br label %90, !dbg !111

90:                                               ; preds = %88, %64
  %91 = phi i64 [ 0, %64 ], [ %89, %88 ]
  %92 = phi float [ %65, %64 ], [ %84, %88 ]
  br i1 %55, label %100, label %93, !dbg !111

93:                                               ; preds = %90
  %94 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %50, i64 %91, !dbg !112
  %95 = load float, ptr %94, align 4, !dbg !112, !tbaa !31
  %96 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %91, i64 %46, !dbg !113
  %97 = load float, ptr %96, align 4, !dbg !113, !tbaa !31
  %98 = fmul contract float %95, %97, !dbg !114
  %99 = fsub contract float %92, %98, !dbg !115
  store float %99, ptr %51, align 4, !dbg !115, !tbaa !31
  br label %100, !dbg !119

100:                                              ; preds = %93, %90, %60
  tail call void @llvm.nvvm.barrier0(), !dbg !119
  %101 = add nuw nsw i32 %61, 1, !dbg !120
  %102 = icmp eq i32 %101, 16, !dbg !121
  br i1 %102, label %56, label %60, !dbg !107, !llvm.loop !122

103:                                              ; preds = %56, %123
  %104 = phi i32 [ 0, %56 ], [ %124, %123 ]
  %105 = icmp eq i32 %7, %104, !dbg !124
  %106 = and i1 %49, %105, !dbg !125
  br i1 %106, label %107, label %111, !dbg !125

107:                                              ; preds = %103
  %108 = load float, ptr %59, align 4, !dbg !126, !tbaa !31
  %109 = load float, ptr %58, align 4, !dbg !127, !tbaa !31
  %110 = fdiv contract float %109, %108, !dbg !127
  store float %110, ptr %58, align 4, !dbg !127, !tbaa !31
  br label %111, !dbg !128

111:                                              ; preds = %107, %103
  tail call void @llvm.nvvm.barrier0(), !dbg !129
  %112 = icmp samesign ugt i32 %7, %104, !dbg !130
  %113 = and i1 %49, %112, !dbg !131
  br i1 %113, label %114, label %123, !dbg !131

114:                                              ; preds = %111
  %115 = zext nneg i32 %104 to i64, !dbg !132
  %116 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_col to ptr), i64 0, i64 %46, i64 %115, !dbg !132
  %117 = load float, ptr %116, align 4, !dbg !132, !tbaa !31
  %118 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE3dia to ptr), i64 0, i64 %115, i64 %57, !dbg !133
  %119 = load float, ptr %118, align 4, !dbg !133, !tbaa !31
  %120 = fmul contract float %117, %119, !dbg !134
  %121 = load float, ptr %58, align 4, !dbg !135, !tbaa !31
  %122 = fsub contract float %121, %120, !dbg !135
  store float %122, ptr %58, align 4, !dbg !135, !tbaa !31
  br label %123, !dbg !136

123:                                              ; preds = %114, %111
  tail call void @llvm.nvvm.barrier0(), !dbg !137
  %124 = add nuw nsw i32 %104, 1, !dbg !138
  %125 = icmp eq i32 %124, 16, !dbg !139
  br i1 %125, label %126, label %103, !dbg !108, !llvm.loop !140

126:                                              ; preds = %123
  br i1 %25, label %127, label %139, !dbg !142

127:                                              ; preds = %126
  %128 = mul nsw i32 %8, %1
  %129 = add nsw i32 %128, %22
  %130 = sext i32 %129 to i64
  %131 = getelementptr inbounds float, ptr %0, i64 %130
  %132 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ13lud_perimeterPfiiE8peri_row to ptr), i64 0, i64 %57, i64 %46
  %133 = load float, ptr %132, align 4, !dbg !143, !tbaa !31
  store float %133, ptr %131, align 4, !dbg !144, !tbaa !31
  %134 = mul nsw i32 %22, %1
  %135 = add nsw i32 %134, %8
  %136 = sext i32 %135 to i64
  %137 = getelementptr inbounds float, ptr %0, i64 %136
  %138 = load float, ptr %58, align 4, !dbg !145, !tbaa !31
  store float %138, ptr %137, align 4, !dbg !146, !tbaa !31
  br label %139, !dbg !147

139:                                              ; preds = %126, %127
  ret void, !dbg !148
}

; Function Attrs: convergent mustprogress norecurse nounwind
define dso_local ptx_kernel void @_Z12lud_internalPfii(ptr noundef captures(none) %0, i32 noundef %1, i32 noundef %2) local_unnamed_addr #0 !dbg !149 {
  %4 = add nsw i32 %2, 16, !dbg !150
  %5 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.y(), !dbg !151
  %6 = shl nuw nsw i32 %5, 4, !dbg !154
  %7 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.y(), !dbg !155
  %8 = add nuw nsw i32 %6, %7, !dbg !157
  %9 = add i32 %8, %4, !dbg !158
  %10 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.ctaid.x(), !dbg !159
  %11 = shl i32 %10, 4, !dbg !162
  %12 = tail call noundef i32 @llvm.nvvm.read.ptx.sreg.tid.x(), !dbg !163
  %13 = add i32 %11, %12, !dbg !165
  %14 = add i32 %13, %4, !dbg !166
  %15 = icmp slt i32 %9, %1, !dbg !167
  %16 = add i32 %2, %12
  %17 = icmp ult i32 %16, %1
  %18 = and i1 %17, %15, !dbg !168
  br i1 %18, label %19, label %25, !dbg !168

19:                                               ; preds = %3
  %20 = mul nsw i32 %9, %1, !dbg !169
  %21 = add i32 %16, %20, !dbg !170
  %22 = zext i32 %21 to i64, !dbg !171
  %23 = getelementptr inbounds nuw float, ptr %0, i64 %22, !dbg !171
  %24 = load float, ptr %23, align 4, !dbg !171, !tbaa !31
  br label %25, !dbg !172

25:                                               ; preds = %3, %19
  %26 = phi float [ %24, %19 ], [ 0.000000e+00, %3 ]
  %27 = zext nneg i32 %7 to i64, !dbg !173
  %28 = zext nneg i32 %12 to i64, !dbg !173
  %29 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %27, i64 %28, !dbg !173
  store float %26, ptr %29, align 4, !dbg !173, !tbaa !31
  %30 = add i32 %2, %7, !dbg !174
  %31 = icmp ult i32 %30, %1, !dbg !175
  %32 = icmp slt i32 %14, %1
  %33 = and i1 %31, %32, !dbg !176
  br i1 %33, label %34, label %40, !dbg !176

34:                                               ; preds = %25
  %35 = mul i32 %30, %1, !dbg !177
  %36 = add i32 %14, %35, !dbg !178
  %37 = zext i32 %36 to i64, !dbg !179
  %38 = getelementptr inbounds nuw float, ptr %0, i64 %37, !dbg !179
  %39 = load float, ptr %38, align 4, !dbg !179, !tbaa !31
  br label %40, !dbg !180

40:                                               ; preds = %25, %34
  %41 = phi float [ %39, %34 ], [ 0.000000e+00, %25 ]
  %42 = zext nneg i32 %7 to i64, !dbg !173
  %43 = zext nneg i32 %12 to i64, !dbg !173
  %44 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 %42, i64 %43, !dbg !173
  store float %41, ptr %44, align 4, !dbg !173, !tbaa !31
  tail call void @llvm.nvvm.barrier0(), !dbg !181
  %45 = and i1 %15, %32, !dbg !182
  br i1 %45, label %46, label %149, !dbg !182

46:                                               ; preds = %40
  %47 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 0, !dbg !183
  %48 = load float, ptr %47, align 4, !dbg !183, !tbaa !31
  %49 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 0, i64 %43, !dbg !184
  %50 = load float, ptr %49, align 4, !dbg !184, !tbaa !31
  %51 = fmul contract float %48, %50, !dbg !185
  %52 = fadd contract float %51, 0.000000e+00, !dbg !186
  %53 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 1, !dbg !183
  %54 = load float, ptr %53, align 4, !dbg !183, !tbaa !31
  %55 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 1, i64 %43, !dbg !184
  %56 = load float, ptr %55, align 4, !dbg !184, !tbaa !31
  %57 = fmul contract float %54, %56, !dbg !185
  %58 = fadd contract float %52, %57, !dbg !186
  %59 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 2, !dbg !183
  %60 = load float, ptr %59, align 4, !dbg !183, !tbaa !31
  %61 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 2, i64 %43, !dbg !184
  %62 = load float, ptr %61, align 4, !dbg !184, !tbaa !31
  %63 = fmul contract float %60, %62, !dbg !185
  %64 = fadd contract float %58, %63, !dbg !186
  %65 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 3, !dbg !183
  %66 = load float, ptr %65, align 4, !dbg !183, !tbaa !31
  %67 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 3, i64 %43, !dbg !184
  %68 = load float, ptr %67, align 4, !dbg !184, !tbaa !31
  %69 = fmul contract float %66, %68, !dbg !185
  %70 = fadd contract float %64, %69, !dbg !186
  %71 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 4, !dbg !183
  %72 = load float, ptr %71, align 4, !dbg !183, !tbaa !31
  %73 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 4, i64 %43, !dbg !184
  %74 = load float, ptr %73, align 4, !dbg !184, !tbaa !31
  %75 = fmul contract float %72, %74, !dbg !185
  %76 = fadd contract float %70, %75, !dbg !186
  %77 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 5, !dbg !183
  %78 = load float, ptr %77, align 4, !dbg !183, !tbaa !31
  %79 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 5, i64 %43, !dbg !184
  %80 = load float, ptr %79, align 4, !dbg !184, !tbaa !31
  %81 = fmul contract float %78, %80, !dbg !185
  %82 = fadd contract float %76, %81, !dbg !186
  %83 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 6, !dbg !183
  %84 = load float, ptr %83, align 4, !dbg !183, !tbaa !31
  %85 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 6, i64 %43, !dbg !184
  %86 = load float, ptr %85, align 4, !dbg !184, !tbaa !31
  %87 = fmul contract float %84, %86, !dbg !185
  %88 = fadd contract float %82, %87, !dbg !186
  %89 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 7, !dbg !183
  %90 = load float, ptr %89, align 4, !dbg !183, !tbaa !31
  %91 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 7, i64 %43, !dbg !184
  %92 = load float, ptr %91, align 4, !dbg !184, !tbaa !31
  %93 = fmul contract float %90, %92, !dbg !185
  %94 = fadd contract float %88, %93, !dbg !186
  %95 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 8, !dbg !183
  %96 = load float, ptr %95, align 4, !dbg !183, !tbaa !31
  %97 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 8, i64 %43, !dbg !184
  %98 = load float, ptr %97, align 4, !dbg !184, !tbaa !31
  %99 = fmul contract float %96, %98, !dbg !185
  %100 = fadd contract float %94, %99, !dbg !186
  %101 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 9, !dbg !183
  %102 = load float, ptr %101, align 4, !dbg !183, !tbaa !31
  %103 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 9, i64 %43, !dbg !184
  %104 = load float, ptr %103, align 4, !dbg !184, !tbaa !31
  %105 = fmul contract float %102, %104, !dbg !185
  %106 = fadd contract float %100, %105, !dbg !186
  %107 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 10, !dbg !183
  %108 = load float, ptr %107, align 4, !dbg !183, !tbaa !31
  %109 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 10, i64 %43, !dbg !184
  %110 = load float, ptr %109, align 4, !dbg !184, !tbaa !31
  %111 = fmul contract float %108, %110, !dbg !185
  %112 = fadd contract float %106, %111, !dbg !186
  %113 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 11, !dbg !183
  %114 = load float, ptr %113, align 4, !dbg !183, !tbaa !31
  %115 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 11, i64 %43, !dbg !184
  %116 = load float, ptr %115, align 4, !dbg !184, !tbaa !31
  %117 = fmul contract float %114, %116, !dbg !185
  %118 = fadd contract float %112, %117, !dbg !186
  %119 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 12, !dbg !183
  %120 = load float, ptr %119, align 4, !dbg !183, !tbaa !31
  %121 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 12, i64 %43, !dbg !184
  %122 = load float, ptr %121, align 4, !dbg !184, !tbaa !31
  %123 = fmul contract float %120, %122, !dbg !185
  %124 = fadd contract float %118, %123, !dbg !186
  %125 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 13, !dbg !183
  %126 = load float, ptr %125, align 4, !dbg !183, !tbaa !31
  %127 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 13, i64 %43, !dbg !184
  %128 = load float, ptr %127, align 4, !dbg !184, !tbaa !31
  %129 = fmul contract float %126, %128, !dbg !185
  %130 = fadd contract float %124, %129, !dbg !186
  %131 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 14, !dbg !183
  %132 = load float, ptr %131, align 4, !dbg !183, !tbaa !31
  %133 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 14, i64 %43, !dbg !184
  %134 = load float, ptr %133, align 4, !dbg !184, !tbaa !31
  %135 = fmul contract float %132, %134, !dbg !185
  %136 = fadd contract float %130, %135, !dbg !186
  %137 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_col to ptr), i64 0, i64 %42, i64 15, !dbg !183
  %138 = load float, ptr %137, align 4, !dbg !183, !tbaa !31
  %139 = getelementptr inbounds nuw [16 x [16 x float]], ptr addrspacecast (ptr addrspace(3) @_ZZ12lud_internalPfiiE8peri_row to ptr), i64 0, i64 15, i64 %43, !dbg !184
  %140 = load float, ptr %139, align 4, !dbg !184, !tbaa !31
  %141 = fmul contract float %138, %140, !dbg !185
  %142 = fadd contract float %136, %141, !dbg !186
  %143 = mul nsw i32 %9, %1
  %144 = add nsw i32 %143, %14
  %145 = sext i32 %144 to i64
  %146 = getelementptr inbounds float, ptr %0, i64 %145
  %147 = load float, ptr %146, align 4, !dbg !187, !tbaa !31
  %148 = fsub contract float %147, %142, !dbg !187
  store float %148, ptr %146, align 4, !dbg !187, !tbaa !31
  br label %149, !dbg !188

149:                                              ; preds = %46, %40
  ret void, !dbg !189
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 1024) i32 @llvm.nvvm.read.ptx.sreg.tid.x() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 65535) i32 @llvm.nvvm.read.ptx.sreg.ctaid.y() #2

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare noundef range(i32 0, 2147483647) i32 @llvm.nvvm.read.ptx.sreg.ctaid.x() #2

attributes #0 = { convergent mustprogress norecurse nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="sm_120" "target-features"="+ptx87,+sm_120" "uniform-work-group-size"="true" }
attributes #1 = { convergent nocallback nounwind }
attributes #2 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0, !1, !2, !3, !4, !5}
!llvm.dbg.cu = !{!6}
!nvvm.annotations = !{!8, !9, !10}
!llvm.ident = !{!11, !12}
!nvvmir.version = !{!13}

!0 = !{i32 2, !"SDK Version", [2 x i32] [i32 12, i32 8]}
!1 = !{i32 7, !"Dwarf Version", i32 2}
!2 = !{i32 2, !"Debug Info Version", i32 3}
!3 = !{i32 1, !"wchar_size", i32 4}
!4 = !{i32 4, !"nvvm-reflect-ftz", i32 0}
!5 = !{i32 7, !"frame-pointer", i32 2}
!6 = distinct !DICompileUnit(language: DW_LANG_C_plus_plus_14, file: !7, producer: "clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)", isOptimized: true, runtimeVersion: 0, emissionKind: DebugDirectivesOnly, splitDebugInlining: false, nameTableKind: None)
!7 = !DIFile(filename: "lud_kernel.cu", directory: "/home/john/nvidia/rodinia/cuda/lud/cuda")
!8 = !{ptr @_Z12lud_diagonalPfii}
!9 = !{ptr @_Z13lud_perimeterPfii}
!10 = !{ptr @_Z12lud_internalPfii}
!11 = !{!"clang version 21.0.0git (https://github.com/llvm/llvm-project.git 6d9ce6767d259a5231ae312a19459f8fea3bd0ca)"}
!12 = !{!"clang version 3.8.0 (tags/RELEASE_380/final)"}
!13 = !{i32 2, i32 0}
!14 = distinct !DISubprogram(name: "lud_diagonal", scope: !7, file: !7, line: 7, type: !15, scopeLine: 7, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!15 = !DISubroutineType(types: !16)
!16 = !{}
!17 = !DILocation(line: 54, column: 3, scope: !18, inlinedAt: !20)
!18 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 54, type: !15, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!19 = !DIFile(filename: "llvm-project/output/lib/clang/21/include/__clang_cuda_builtin_vars.h", directory: "/home/john")
!20 = distinct !DILocation(line: 11, column: 31, scope: !14)
!21 = !DILocation(line: 11, column: 29, scope: !14)
!22 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !24)
!23 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 53, type: !15, scopeLine: 53, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!24 = distinct !DILocation(line: 12, column: 31, scope: !14)
!25 = !DILocation(line: 12, column: 29, scope: !14)
!26 = !DILocation(line: 14, column: 20, scope: !14)
!27 = !DILocation(line: 14, column: 33, scope: !14)
!28 = !DILocation(line: 15, column: 57, scope: !14)
!29 = !DILocation(line: 15, column: 70, scope: !14)
!30 = !DILocation(line: 15, column: 44, scope: !14)
!31 = !{!32, !32, i64 0}
!32 = !{!"float", !33, i64 0}
!33 = !{!"omnipotent char", !34, i64 0}
!34 = !{!"Simple C++ TBAA"}
!35 = !DILocation(line: 16, column: 5, scope: !14)
!36 = !DILocation(line: 0, scope: !14)
!37 = !DILocation(line: 20, column: 5, scope: !14)
!38 = !DILocation(line: 22, column: 5, scope: !14)
!39 = !DILocation(line: 23, column: 26, scope: !14)
!40 = !DILocation(line: 23, column: 31, scope: !14)
!41 = !DILocation(line: 24, column: 13, scope: !14)
!42 = !DILocation(line: 26, column: 38, scope: !14)
!43 = !DILocation(line: 25, column: 43, scope: !14)
!44 = !DILocation(line: 25, column: 68, scope: !14)
!45 = !DILocation(line: 25, column: 66, scope: !14)
!46 = !DILocation(line: 25, column: 40, scope: !14)
!47 = !DILocation(line: 24, column: 33, scope: !14)
!48 = distinct !{!48, !41, !49, !50}
!49 = !DILocation(line: 25, column: 79, scope: !14)
!50 = !{!"llvm.loop.mustprogress"}
!51 = !DILocation(line: 26, column: 63, scope: !14)
!52 = !DILocation(line: 26, column: 61, scope: !14)
!53 = !DILocation(line: 26, column: 36, scope: !14)
!54 = !DILocation(line: 27, column: 9, scope: !14)
!55 = !DILocation(line: 28, column: 9, scope: !14)
!56 = !DILocation(line: 30, column: 26, scope: !14)
!57 = !DILocation(line: 30, column: 32, scope: !14)
!58 = !DILocation(line: 31, column: 27, scope: !14)
!59 = !DILocation(line: 33, column: 46, scope: !14)
!60 = !DILocation(line: 31, column: 13, scope: !14)
!61 = !DILocation(line: 32, column: 53, scope: !14)
!62 = !DILocation(line: 32, column: 78, scope: !14)
!63 = !DILocation(line: 32, column: 76, scope: !14)
!64 = !DILocation(line: 32, column: 50, scope: !14)
!65 = !DILocation(line: 31, column: 33, scope: !14)
!66 = distinct !{!66, !60, !67, !50}
!67 = !DILocation(line: 32, column: 99, scope: !14)
!68 = !DILocation(line: 33, column: 49, scope: !14)
!69 = !DILocation(line: 33, column: 74, scope: !14)
!70 = !DILocation(line: 33, column: 72, scope: !14)
!71 = !DILocation(line: 34, column: 9, scope: !14)
!72 = !DILocation(line: 35, column: 9, scope: !14)
!73 = !DILocation(line: 22, column: 34, scope: !14)
!74 = !DILocation(line: 22, column: 19, scope: !14)
!75 = distinct !{!75, !38, !76, !50}
!76 = !DILocation(line: 36, column: 5, scope: !14)
!77 = !DILocation(line: 38, column: 33, scope: !14)
!78 = !DILocation(line: 39, column: 51, scope: !14)
!79 = !DILocation(line: 39, column: 49, scope: !14)
!80 = !DILocation(line: 40, column: 5, scope: !14)
!81 = !DILocation(line: 41, column: 1, scope: !14)
!82 = distinct !DISubprogram(name: "lud_perimeter", scope: !7, file: !7, line: 43, type: !15, scopeLine: 43, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!83 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !84)
!84 = distinct !DILocation(line: 48, column: 14, scope: !82)
!85 = !DILocation(line: 52, column: 16, scope: !82)
!86 = !DILocation(line: 52, column: 21, scope: !82)
!87 = !DILocation(line: 54, column: 3, scope: !18, inlinedAt: !88)
!88 = !DILocation(line: 0, scope: !82)
!89 = !DILocation(line: 52, column: 34, scope: !82)
!90 = !DILocation(line: 53, column: 57, scope: !82)
!91 = !DILocation(line: 53, column: 79, scope: !82)
!92 = !DILocation(line: 53, column: 32, scope: !82)
!93 = !DILocation(line: 53, column: 9, scope: !82)
!94 = !DILocation(line: 57, column: 5, scope: !82)
!95 = !DILocation(line: 62, column: 44, scope: !82)
!96 = !DILocation(line: 64, column: 22, scope: !82)
!97 = !DILocation(line: 64, column: 35, scope: !82)
!98 = !DILocation(line: 65, column: 53, scope: !82)
!99 = !DILocation(line: 65, column: 66, scope: !82)
!100 = !DILocation(line: 65, column: 38, scope: !82)
!101 = !DILocation(line: 73, column: 53, scope: !82)
!102 = !DILocation(line: 73, column: 66, scope: !82)
!103 = !DILocation(line: 73, column: 38, scope: !82)
!104 = !DILocation(line: 73, column: 9, scope: !82)
!105 = !DILocation(line: 72, column: 35, scope: !82)
!106 = !DILocation(line: 77, column: 5, scope: !82)
!107 = !DILocation(line: 79, column: 5, scope: !82)
!108 = !DILocation(line: 87, column: 5, scope: !82)
!109 = !DILocation(line: 80, column: 25, scope: !82)
!110 = !DILocation(line: 80, column: 30, scope: !82)
!111 = !DILocation(line: 81, column: 13, scope: !82)
!112 = !DILocation(line: 82, column: 37, scope: !82)
!113 = !DILocation(line: 82, column: 49, scope: !82)
!114 = !DILocation(line: 82, column: 47, scope: !82)
!115 = !DILocation(line: 82, column: 34, scope: !82)
!116 = !DILocation(line: 81, column: 33, scope: !82)
!117 = distinct !{!117, !111, !118, !50}
!118 = !DILocation(line: 82, column: 64, scope: !82)
!119 = !DILocation(line: 84, column: 9, scope: !82)
!120 = !DILocation(line: 79, column: 34, scope: !82)
!121 = !DILocation(line: 79, column: 19, scope: !82)
!122 = distinct !{!122, !107, !123, !50}
!123 = !DILocation(line: 85, column: 5, scope: !82)
!124 = !DILocation(line: 88, column: 25, scope: !82)
!125 = !DILocation(line: 88, column: 30, scope: !82)
!126 = !DILocation(line: 89, column: 33, scope: !82)
!127 = !DILocation(line: 89, column: 30, scope: !82)
!128 = !DILocation(line: 90, column: 9, scope: !82)
!129 = !DILocation(line: 91, column: 9, scope: !82)
!130 = !DILocation(line: 93, column: 25, scope: !82)
!131 = !DILocation(line: 93, column: 29, scope: !82)
!132 = !DILocation(line: 94, column: 43, scope: !82)
!133 = !DILocation(line: 94, column: 62, scope: !82)
!134 = !DILocation(line: 94, column: 60, scope: !82)
!135 = !DILocation(line: 94, column: 40, scope: !82)
!136 = !DILocation(line: 95, column: 9, scope: !82)
!137 = !DILocation(line: 96, column: 9, scope: !82)
!138 = !DILocation(line: 87, column: 34, scope: !82)
!139 = !DILocation(line: 87, column: 19, scope: !82)
!140 = distinct !{!140, !108, !141, !50}
!141 = !DILocation(line: 97, column: 5, scope: !82)
!142 = !DILocation(line: 100, column: 35, scope: !82)
!143 = !DILocation(line: 101, column: 55, scope: !82)
!144 = !DILocation(line: 101, column: 53, scope: !82)
!145 = !DILocation(line: 104, column: 55, scope: !82)
!146 = !DILocation(line: 104, column: 53, scope: !82)
!147 = !DILocation(line: 104, column: 9, scope: !82)
!148 = !DILocation(line: 105, column: 1, scope: !82)
!149 = distinct !DISubprogram(name: "lud_internal", scope: !7, file: !7, line: 107, type: !15, scopeLine: 107, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!150 = !DILocation(line: 112, column: 29, scope: !149)
!151 = !DILocation(line: 67, column: 3, scope: !152, inlinedAt: !153)
!152 = distinct !DISubprogram(name: "__fetch_builtin_y", scope: !19, file: !19, line: 67, type: !15, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!153 = distinct !DILocation(line: 112, column: 44, scope: !149)
!154 = !DILocation(line: 112, column: 55, scope: !149)
!155 = !DILocation(line: 54, column: 3, scope: !18, inlinedAt: !156)
!156 = distinct !DILocation(line: 112, column: 70, scope: !149)
!157 = !DILocation(line: 112, column: 42, scope: !149)
!158 = !DILocation(line: 112, column: 68, scope: !149)
!159 = !DILocation(line: 66, column: 3, scope: !160, inlinedAt: !161)
!160 = distinct !DISubprogram(name: "__fetch_builtin_x", scope: !19, file: !19, line: 66, type: !15, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !6)
!161 = distinct !DILocation(line: 113, column: 44, scope: !149)
!162 = !DILocation(line: 113, column: 55, scope: !149)
!163 = !DILocation(line: 53, column: 3, scope: !23, inlinedAt: !164)
!164 = distinct !DILocation(line: 113, column: 70, scope: !149)
!165 = !DILocation(line: 113, column: 42, scope: !149)
!166 = !DILocation(line: 113, column: 68, scope: !149)
!167 = !DILocation(line: 115, column: 20, scope: !149)
!168 = !DILocation(line: 115, column: 33, scope: !149)
!169 = !DILocation(line: 116, column: 59, scope: !149)
!170 = !DILocation(line: 116, column: 81, scope: !149)
!171 = !DILocation(line: 116, column: 46, scope: !149)
!172 = !DILocation(line: 116, column: 9, scope: !149)
!173 = !DILocation(line: 0, scope: !149)
!174 = !DILocation(line: 120, column: 17, scope: !149)
!175 = !DILocation(line: 120, column: 32, scope: !149)
!176 = !DILocation(line: 120, column: 45, scope: !149)
!177 = !DILocation(line: 121, column: 71, scope: !149)
!178 = !DILocation(line: 121, column: 84, scope: !149)
!179 = !DILocation(line: 121, column: 46, scope: !149)
!180 = !DILocation(line: 121, column: 9, scope: !149)
!181 = !DILocation(line: 125, column: 5, scope: !149)
!182 = !DILocation(line: 132, column: 33, scope: !149)
!183 = !DILocation(line: 129, column: 16, scope: !149)
!184 = !DILocation(line: 129, column: 43, scope: !149)
!185 = !DILocation(line: 129, column: 41, scope: !149)
!186 = !DILocation(line: 129, column: 13, scope: !149)
!187 = !DILocation(line: 133, column: 49, scope: !149)
!188 = !DILocation(line: 133, column: 9, scope: !149)
!189 = !DILocation(line: 134, column: 1, scope: !149)
