#include "CuSanUtil.h"
using namespace llvm;

void insertPrintf(std::vector<std::tuple<Type *, Value *, std::string>> params,
                  Instruction *insertBefore, std::string prefixStr) {
  IRBuilder<> builder(insertBefore);
  Module *M = insertBefore->getModule();
  LLVMContext &ctx = M->getContext();

  std::vector<Value *> convertedArgs;
  auto int8PtrTy = PointerType::get(ctx, 0);
  for (auto &[ty, val, word] : params) {
    prefixStr += word;
    prefixStr += " ";
    if (ty->isIntegerTy()) {
      unsigned bitWidth = ty->getIntegerBitWidth();
      if (bitWidth < 64) {
        val = builder.CreateZExt(val, builder.getInt64Ty());
      }
      prefixStr += "0x%lx";
    } else if (ty->isFloatTy()) {
      val = builder.CreateFPExt(val, builder.getDoubleTy());
      prefixStr += "%f";
    } else if (ty->isDoubleTy()) {
      prefixStr += "%f";
    } else if (ty->isPointerTy()) {
      val = builder.CreatePointerCast(val, int8PtrTy);
      prefixStr += "%s";
    } else {
      prefixStr += "<unk>";
    }
    convertedArgs.push_back(val);
    prefixStr += " ";
  }
  prefixStr += "\n";

  GlobalVariable *fmtStr = builder.CreateGlobalString(prefixStr, "cusan_fmt");
  Value *fmtPtr = builder.CreatePointerCast(fmtStr, int8PtrTy);

  const size_t argCount = convertedArgs.size();
  Type *bufferTy = ArrayType::get(builder.getInt64Ty(), argCount);
  AllocaInst *vaBuffer = builder.CreateAlloca(bufferTy, nullptr, "cusan_vaBuf");
  vaBuffer->setAlignment(Align(8));

  for (size_t i = 0; i < argCount; ++i) {
    Value *arg = convertedArgs[i];
    Type *argTy = arg->getType();

    Value *slotPtr = builder.CreateGEP(
        bufferTy, vaBuffer, {builder.getInt32(0), builder.getInt32(i)},
        "cusan_printf");

    if (argTy->isDoubleTy()) {
      slotPtr = builder.CreateBitCast(slotPtr, PointerType::get(ctx, 0));
    }

    auto store = builder.CreateStore(arg, slotPtr);
    store->setMetadata(
        "cusan_inserted",
        MDNode::get(ctx, {})); // mark as inserted for later analysis
  }

  Value *vaList = builder.CreateBitCast(vaBuffer, int8PtrTy);

  FunctionType *vprintfTy =
      FunctionType::get(builder.getInt32Ty(), {int8PtrTy, int8PtrTy}, false);
  FunctionCallee vprintf = M->getOrInsertFunction("vprintf", vprintfTy);

  builder.CreateCall(vprintf, {fmtPtr, vaList});
}
