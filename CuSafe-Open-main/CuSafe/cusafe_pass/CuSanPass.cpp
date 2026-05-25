#include "CuSanUtil.h"
#include "llvm/Analysis/ScalarEvolution.h"
#include "llvm/Analysis/ScalarEvolutionExpressions.h"
#include "llvm/Analysis/AliasAnalysis.h"
#include "llvm/CodeGen/MachineFunction.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Value.h"
#include "llvm/IR/Dominators.h"
#include "llvm/Analysis/PostDominators.h"
#include "llvm/Analysis/ValueTracking.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/MDBuilder.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/PassManager.h"
#include "llvm/Transforms/Utils/ScalarEvolutionExpander.h"

#include "llvm/IR/IRBuilder.h"
#include "llvm/Pass.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Support/raw_ostream.h"
#include "llvm/Transforms/Utils/Mem2Reg.h"
#include "llvm/Target/TargetMachine.h"
#include "llvm/MC/TargetRegistry.h"
#include "common.h"
#include <map>

#define CUSAN_DEBUG (0)
#define EVAL_MODE (0)
#define REPORT (0)

using namespace llvm;

namespace {

struct CuSanCheck {
  Instruction *inst = nullptr;
  Value *ptrBaseV = nullptr;
  Value *ptrV = nullptr;
  const SCEV *ptrSCEV = nullptr;
  const SCEV *ptrBaseSCEV = nullptr;
  size_t accessSize = 0;
  bool removed = false;

  CuSanCheck(Instruction *I, ScalarEvolution &SE, bool isArtificial = false) {
    inst = I;
    auto *LI = dyn_cast<LoadInst>(I);
    auto *SI = dyn_cast<StoreInst>(I);
    auto *GEP = dyn_cast<GetElementPtrInst>(I);
    if (LI || SI || GEP) {
      auto idx = I->getOpcode() == Instruction::Store ? 1 : 0;

      ptrSCEV = SE.getSCEV(I->getOperand(idx));
      ptrBaseSCEV = SE.getPointerBase(ptrSCEV);
      ptrBaseV = dyn_cast<SCEVUnknown>(ptrBaseSCEV)
                     ->getValue()
                     ->stripPointerCastsAndAliases();
      ptrV = I->getOperand(idx);
    }
    auto &M = *I->getModule();
    Type *ty = nullptr;
    if (LI)
      ty = LI->getType();
    if (SI)
      ty = SI->getValueOperand()->getType();
    accessSize = ty ? M.getDataLayout().getTypeStoreSize(ty) : 0;
  }
};

class CuSanModulePass : public PassInfoMixin<CuSanModulePass> {
  Function *dummyWarn = nullptr;
  Function *exactWarn = nullptr;
  GlobalVariable *dummy = nullptr;
  void addLocationReport(Module &M, Instruction *I, IRBuilder<> *builder) {
    if (DILocation *Loc = I->getDebugLoc()) {
      std::string filename = Loc->getFilename().str();
      std::string dirname = Loc->getDirectory().str();
      unsigned line = Loc->getLine();
      unsigned col = Loc->getColumn();
      auto int8PtrTy = PointerType::get(builder->getContext(), 0);
      auto locStr = "File: " + filename + ", Dir: " + dirname +
                    ", Line: " + std::to_string(line) +
                    ", Column: " + std::to_string(col) + "\n";
      auto locStrConst = builder->CreateGlobalString(locStr, "cusan_loc");
      auto locPtr =
          builder->CreatePointerCast(locStrConst, int8PtrTy, "cusan_locPtr");
      FunctionType *vprintfTy = FunctionType::get(
          builder->getInt32Ty(), {int8PtrTy, int8PtrTy}, false);
      FunctionCallee vprintf = M.getOrInsertFunction("vprintf", vprintfTy);
      auto nullPtr = ConstantPointerNull::get(int8PtrTy);

      builder->CreateCall(vprintf, {locPtr, nullPtr});
    }
  }
  void addWarning(Module &M) {
    /* shared by gep & exact warns */
    auto int64Ty = Type::getInt64Ty(M.getContext());
    auto int1Ty = Type::getInt1Ty(M.getContext());
    auto voidTy = Type::getVoidTy(M.getContext());

    auto exactFuncTy = FunctionType::get(
        voidTy, {int64Ty, int64Ty, int64Ty, int64Ty, int1Ty, int1Ty, int1Ty},
        false);
    auto dummyFuncTy = FunctionType::get(voidTy, {}, false);
    auto oneInt = ConstantInt::get(int64Ty, 1);
    auto offInt = ConstantInt::get(int64Ty, EXT_OFF);
    auto baseSizeInt = ConstantInt::get(int64Ty, BASE_SIZE_0);
    printf("ADDING WARNING\n");
    dummy = new GlobalVariable(
        M, Type::getInt8Ty(M.getContext()), false, GlobalValue::ExternalLinkage,
        ConstantInt::get(Type::getInt8Ty(M.getContext()), 0), "cusan_dummy");
    // exact size warning function
    // arg1: base arg2: size arg3 exactSize arg4: invalidPtr? arg5: epoch? arg6:
    // sizeVio?
    if (!exactWarn) {
      exactWarn = Function::Create(exactFuncTy, Function::ExternalLinkage,
                                   "cusan_exact_warning", &M);
      exactWarn->addFnAttr(Attribute::AlwaysInline);
      auto Bb = BasicBlock::Create(M.getContext(), "cusan_exact_warning_bb",
                                   exactWarn);
      IRBuilder<> builder(Bb);
      builder.CreateRetVoid();
      insertPrintf({{int64Ty, exactWarn->getArg(0), "base"},
                    {int64Ty, exactWarn->getArg(1), "size"},
                    {int64Ty, exactWarn->getArg(2), "alignedBase"},
                    {int64Ty, exactWarn->getArg(3), "exactSize"},
                    {int1Ty, exactWarn->getArg(4), "invalidPtr"},
                    {int1Ty, exactWarn->getArg(5), "epoch"},
                    {int1Ty, exactWarn->getArg(6), "sizeVio"}},
                   Bb->getTerminator(), "CuSan EXACT:");
    }
    if (!dummyWarn) {
      dummyWarn = Function::Create(dummyFuncTy, Function::ExternalLinkage,
                                   "cusan_dummy_warning", &M);
      dummyWarn->addFnAttr(Attribute::AlwaysInline);
      auto Bb = BasicBlock::Create(M.getContext(), "cusan_dummy_warning_bb",
                                   dummyWarn);
      IRBuilder<> builder(Bb);
      builder.CreateRetVoid();
      insertPrintf({}, Bb->getTerminator(), "CuSan DUMMY warning!");
    }
  }
  inline uint64_t size2tag(uint64_t size) {
    assert(size >= BASE_SIZE);
    return Log2_64_Ceil(size) - Log2_64(BASE_SIZE_0);
  }

  void runMem2Reg(Module &M, ModuleAnalysisManager &MAM) {
    std::string Error;
    auto Target = TargetRegistry::lookupTarget("nvptx64", Error);
    llvm::TargetOptions Options;
    auto TM = Target->createTargetMachine(Triple("nvptx64"), StringRef(),
                                          StringRef(), Options, {});

    PassBuilder PB(TM);

    FunctionPassManager FPM;

    ModulePassManager MPM =
        PB.buildPerModuleDefaultPipeline(llvm::OptimizationLevel::O1);

    FPM.addPass(PromotePass());
    MPM.addPass(createModuleToFunctionPassAdaptor(std::move(FPM)));

    MPM.run(M, MAM);
  }

  void runLoopSimplify(Module &M, ModuleAnalysisManager &MAM) {

    std::string Error;
    auto Target = TargetRegistry::lookupTarget("nvptx64", Error);
    llvm::TargetOptions Options;
    auto TM = Target->createTargetMachine(Triple("nvptx64"), StringRef(),
                                          StringRef(), Options, {});

    PassBuilder PB(TM);
    PB.registerModuleAnalyses(MAM);

    FunctionAnalysisManager FAM;
    PB.registerFunctionAnalyses(FAM);

    MAM.registerPass([&] { return FunctionAnalysisManagerModuleProxy(FAM); });

    FunctionPassManager FPM;

    ModulePassManager MPM =
        PB.buildPerModuleDefaultPipeline(llvm::OptimizationLevel::O1);

    FPM.addPass(PromotePass());
    FPM.addPass(LCSSAPass());
    FPM.addPass(LoopSimplifyPass());
    MPM.addPass(createModuleToFunctionPassAdaptor(std::move(FPM)));

    MPM.run(M, MAM);
  }

  bool isFromByVal(Value *V) {
    if (!V)
      return false;
    Value *base = V->stripPointerCastsAndAliases()->stripInBoundsOffsets();
    if (auto *arg = dyn_cast<Argument>(base)) {
      return arg->hasByValAttr();
    }
    return false;
  }

  Value *getPtrOp(Instruction *I) {
    if (I->getOpcode() == Instruction::GetElementPtr) {
      return I->getOperand(0);
    } else if (I->getOpcode() == Instruction::Load) {
      return I->getOperand(0);
    } else if (I->getOpcode() == Instruction::Store) {
      return I->getOperand(1);
    }
    return nullptr;
  }

  void collectInst(std::vector<CuSanCheck> &checks, Module &M,
                   ModuleAnalysisManager &MAM) {
    std::set<uint32_t> instSet = {
        Instruction::Alloca,
        Instruction::Load,
        Instruction::Store,
        Instruction::GetElementPtr,
    };
    for (Function &F : M.functions()) {
      if (F.isDeclaration() || F.getName().starts_with("cusan"))
        continue;
      FunctionAnalysisManager &FAM =
          MAM.getResult<FunctionAnalysisManagerModuleProxy>(M).getManager();
      ScalarEvolution &SE = FAM.getResult<ScalarEvolutionAnalysis>(F);
      DominatorTree &DT = FAM.getResult<DominatorTreeAnalysis>(F);
      LoopInfo &LI = FAM.getResult<LoopAnalysis>(F);
      SmallVector<Instruction *> insts;
      for (auto &Bb : F) {
        for (auto &I : Bb) {
          insts.push_back(&I);
        }
      }

      for (auto &Bb : F) {
        for (auto &I : Bb) {
          if (instSet.count(I.getOpcode()) && !isFromByVal(getPtrOp(&I)))
            checks.emplace_back(&I, SE);
        }
      }
    }
  }

  std::set<std::vector<CuSanCheck *>>
  sortChecksSCEV(std::set<CuSanCheck *> checkSet, ScalarEvolution &SE) {
    std::set<std::vector<CuSanCheck *>> SS;
    for (auto &C : checkSet) {
      SS.insert({C});
    }
    // errs() << "Initial checks: " << SS.size() << "\n";
  restart:
    for (auto AAit = SS.begin(); AAit != SS.end(); AAit++) {
      for (auto BBit = std::next(AAit); BBit != SS.end();) {
        bool mergable = true;
        for (auto *Ait : *AAit) {
          for (auto *Bit : *BBit) {
            auto *ASCEV = Ait->ptrSCEV;
            auto *BSCEV = Bit->ptrSCEV;
            auto *diff = SE.getMinusSCEV(ASCEV, BSCEV);
            // errs() << "Checking SCEV diff: " << *diff << "\n";
            if (diff->getSCEVType() == llvm::scCouldNotCompute ||
                (!SE.isKnownNegative(diff) && !SE.isKnownNonNegative(diff)))
              mergable = false;
          }
        }
        // errs() << "Mergable: " << mergable << "\n";
        if (mergable) {
          std::vector<CuSanCheck *> AABB;
          std::merge(AAit->begin(), AAit->end(), BBit->begin(), BBit->end(),
                     std::back_inserter(AABB),
                     [&](CuSanCheck *A, CuSanCheck *B) {
                       auto *ASCEV = A->ptrSCEV;
                       auto *BSCEV = B->ptrSCEV;
                       auto *diff = SE.getMinusSCEV(ASCEV, BSCEV);
                       return SE.isKnownNegative(diff);
                     });
          SS.insert(AABB);
          BBit = SS.erase(BBit);
          AAit = SS.erase(AAit);
          goto restart;
        } else {
          BBit++;
        }
      }
    }
    errs() << "Sorted checks: " << SS.size() << "\n";
    for (auto &S : SS) {
      errs() << "Check set: {";
      for (auto *C : S) {
        errs() << *C->ptrSCEV << " ";
      }
      errs() << "}\n";
    }
    return SS;
  }

  bool isDomOrPostDom(Instruction *A, Instruction *B, DominatorTree &DT,
                      PostDominatorTree &PDT) {
    return DT.dominates(A, B) || PDT.dominates(A, B);
  }

  void optNeighborChecks(std::vector<CuSanCheck> &checks,
                         FunctionAnalysisManager &FAM) {
    std::map<Function *, std::set<std::set<CuSanCheck *>>> neighborSet;
    for (auto &check : checks) {
      auto &LI = FAM.getResult<LoopAnalysis>(*checks[0].inst->getFunction());
      auto I = check.inst;
      if (I->getOpcode() == Instruction::GetElementPtr ||
          I->getOpcode() == Instruction::Alloca || check.removed)
        continue;
      neighborSet[I->getFunction()].insert({&check});
    }
    for (auto &[F, SS] : neighborSet) {
      if (SS.size() <= 1)
        continue;
      auto &AA = FAM.getResult<AAManager>(*F);
    restart:
      for (auto AAit = SS.begin(); AAit != SS.end(); AAit++) {
        for (auto BBit = std::next(AAit); BBit != SS.end();) {
          bool neighbor = false;
          for (auto *Ait : *AAit) {
            for (auto *Bit : *BBit) {
              if (Ait->ptrBaseV == Bit->ptrBaseV ||
                  AA.alias(Ait->ptrBaseV, Bit->ptrBaseV) ==
                      AliasResult::MustAlias) {
                neighbor = true;
                goto endAABB;
              }
            }
          }
        endAABB:
          if (neighbor) {
            std::set<CuSanCheck *> AABB;
            AABB.insert(AAit->begin(), AAit->end());
            AABB.insert(BBit->begin(), BBit->end());
            SS.insert(AABB);
            BBit = SS.erase(BBit);
            AAit = SS.erase(AAit);
            goto restart;
          } else {
            ++BBit;
          }
        }
      }
    }
    for (auto &[F, SS] : neighborSet) {
      auto &DT = FAM.getResult<DominatorTreeAnalysis>(*F);
      auto &PDT = FAM.getResult<PostDominatorTreeAnalysis>(*F);
      auto &SE = FAM.getResult<ScalarEvolutionAnalysis>(*F);
      for (auto &S : SS) {
        if (S.size() <= 2)
          continue;
        auto sortedChains = sortChecksSCEV(S, SE);
        for (auto chain : sortedChains) {
          if (chain.size() <= 2)
            continue;
          for (auto A = chain.begin(); A < chain.end(); A++) {
            if (A == chain.end() - 1 || A == chain.begin())
              continue;
            auto I = chain.begin();
            auto J = chain.end() - 1;
            auto II = (*I)->inst, JI = (*J)->inst;
            while (I != J &&
                   ((*I)->removed || !isDomOrPostDom(II, JI, DT, PDT)))
              I++;
            while (I != J &&
                   ((*J)->removed || !isDomOrPostDom(II, JI, DT, PDT)))
              J--;
            if (I != J)
              (*A)->removed = true;
          }
        }
      }
    }
  }

  void optRecurChecks(std::vector<CuSanCheck> &checks,
                      FunctionAnalysisManager &FAM) {
    // F = {{ptr1, ptr2, ...}, {ptr3, ptr4, ...}, ...}
    // each set has a set of checks that are must-aliased
    std::map<Function *, std::set<std::set<CuSanCheck *>>> aliasSet;
    for (auto &check : checks) {
      auto I = check.inst;
      auto &LI = FAM.getResult<LoopAnalysis>(*I->getFunction());
      // for now we ignore the GEP
      if (I->getOpcode() == Instruction::GetElementPtr ||
          I->getOpcode() == Instruction::Alloca || check.removed)
        continue;
      aliasSet[I->getFunction()].insert({&check});
    }
    // {{ptr1}, {ptr2}, ...} -> {{ptr1, ptr2}, {ptr3, ptr4}, ...}
    // merge singletons
    for (auto &[F, SS] : aliasSet) {
      if (SS.size() <= 1)
        continue;
      auto &AA = FAM.getResult<AAManager>(*F);
    restart:
      for (auto AAit = SS.begin(); AAit != SS.end(); AAit++) {
        for (auto BBit = std::next(AAit); BBit != SS.end();) {
          bool alias = false;
          for (auto *Ait : *AAit) {
            for (auto *Bit : *BBit) {
              if (Ait->ptrV == Bit->ptrV ||
                  AA.alias(Ait->ptrV, Bit->ptrV) == AliasResult::MustAlias) {
                alias = true;
                goto endAABB;
              }
            }
          }
        endAABB:
          if (alias) {
            std::set<CuSanCheck *> AABB;
            AABB.insert(AAit->begin(), AAit->end());
            AABB.insert(BBit->begin(), BBit->end());
            SS.insert(AABB);
            BBit = SS.erase(BBit);
            AAit = SS.erase(AAit);
            goto restart;
          } else {
            ++BBit;
          }
        }
      }
    }
    for (auto &[F, SS] : aliasSet) {
      auto &DT = FAM.getResult<DominatorTreeAnalysis>(*F);
      for (auto &S : SS) {
        for (auto *A : S) {
          for (auto *B : S) {
            auto AI = dyn_cast<Instruction>(A->inst);
            auto BI = dyn_cast<Instruction>(B->inst);
            if (A == B || A->removed || B->removed)
              continue;
            if (A->accessSize >= B->accessSize && DT.dominates(AI, BI))
              B->removed = true;
          }
        }
      }
    }
  }

  bool loopsInSCEV(
      const SCEV *S,
      std::vector<std::tuple<const SCEVAddRecExpr *, const Loop *, Value *>>
          &loops,
      ScalarEvolution &SE) {
    if (auto *AR = dyn_cast<SCEVAddRecExpr>(S)) {
      if (AR->getLoop()) {
        auto Lit = loops.begin();
        for (; Lit != loops.end(); Lit++) {
          if (!std::get<1>(*Lit)->contains(AR->getLoop())) {
            ++Lit; // insert after the first loop that does not contain
                   // AR->getLoop()
            break;
          }
        }
        loops.insert(Lit, std::make_tuple(AR, AR->getLoop(), nullptr));
        return true;
      }
    } else {
      if (S->getSCEVType() == llvm::scCouldNotCompute)
        return false;
      for (auto *Op : S->operands()) {
        if (!loopsInSCEV(Op, loops, SE)) {
          return false;
        }
      }
    }
    return true;
  }

  const SCEV *resolveLoopSCEV(const SCEV *origSCEV, std::vector<Loop *> &loops,
                              ScalarEvolution &SE, bool isUpper = false) {
    auto int64Ty = Type::getInt64Ty(SE.getContext());
    if (auto *AR = dyn_cast<SCEVAddRecExpr>(origSCEV)) {
      auto resolvedStart = resolveLoopSCEV(AR->getStart(), loops, SE, isUpper);
      auto resolvedStep =
          resolveLoopSCEV(AR->getStepRecurrence(SE), loops, SE, isUpper);
      if (!resolvedStart || !resolvedStep) {
        errs() << *AR->getStart() << *AR->getStepRecurrence(SE) << "\n";
        errs() << resolvedStart << " " << resolvedStep << "\n";
        return nullptr;
      }
      auto *newAR = dyn_cast<SCEVAddRecExpr>(SE.getAddRecExpr(
          resolvedStart, resolvedStep, AR->getLoop(), AR->getNoWrapFlags()));

      auto loop = std::find_if(loops.begin(), loops.end(),
                               [&](Loop *L) { return L == AR->getLoop(); });
      if (loop == loops.end())
        // if the loop is not in the list, we can not resolve it
        return nullptr;
      const SCEV *loopTaken =
          isUpper ? SE.getBackedgeTakenCount(*loop)
                  : SE.getConstant(ConstantInt::get(int64Ty, 0));
      if (loopTaken->getSCEVType() != scConstant)
        return nullptr;
      return newAR->evaluateAtIteration(loopTaken, SE);
    }
    SmallVector<const SCEV *> ops;
    for (auto *Op : origSCEV->operands()) {
      auto resolved = resolveLoopSCEV(Op, loops, SE);
      if (!resolved)
        return nullptr;
      ops.push_back(resolved);
    }
    switch (origSCEV->getSCEVType()) {
    case scUnknown:
    case scConstant:
      return origSCEV;
    case scTruncate:
      return SE.getTruncateExpr(ops[0], origSCEV->getType());
    case scZeroExtend:
      return SE.getZeroExtendExpr(ops[0], origSCEV->getType());
    case scSignExtend:
      return SE.getSignExtendExpr(ops[0], origSCEV->getType());
    case scPtrToInt:
      return SE.getPtrToIntExpr(ops[0], origSCEV->getType());
    case scAddExpr:
      return SE.getAddExpr(ops);
    case scMulExpr:
      return SE.getMulExpr(ops);
    case scUDivExpr:
      return SE.getUDivExpr(ops[0], ops[1]);
    case scSMaxExpr:
      return SE.getSMaxExpr(ops);
    case scUMaxExpr:
      return SE.getUMaxExpr(ops);
    case scSMinExpr:
      return SE.getSMinExpr(ops);
    case scUMinExpr:
      return SE.getUMinExpr(ops);
    case scCouldNotCompute:
    case scAddRecExpr:
    case scSequentialUMinExpr:
    case scVScale:
    defatult:
      return nullptr;
    }
    return nullptr;
  }

  void optAndInstrumentMonoLoopChecks(std::vector<CuSanCheck> &checks,
                                      FunctionAnalysisManager &FAM) {
    if (checks.size() == 0)
      return;
    std::vector<std::tuple<Loop *, CuSanCheck *, std::vector<Loop *>>>
        toProcess;
    for (auto &check : checks) {
      if (check.inst->getOpcode() == Instruction::GetElementPtr ||
          check.inst->getOpcode() == Instruction::Alloca || check.removed)
        continue;
      auto *I = check.inst;
      auto &F = *I->getFunction();
      auto &LI = FAM.getResult<LoopAnalysis>(F);
      auto &SE = FAM.getResult<ScalarEvolutionAnalysis>(F);
      auto &DT = FAM.getResult<DominatorTreeAnalysis>(F);
      auto &PDT = FAM.getResult<PostDominatorTreeAnalysis>(F);
      auto loop = LI.getLoopFor(I->getParent());
      // invariant case is handled elsewhere
      if (loop && loop->isLoopSimplifyForm() &&
          PDT.dominates(I->getParent(), loop->getHeader()) &&
          SE.getBackedgeTakenCount(loop)->getSCEVType() == scConstant) {
        auto *initLoop = loop;
        auto *outerLoop = loop->getParentLoop();
        std::vector<Loop *> outerLoops = {loop};
        while (outerLoop && outerLoop->isLoopSimplifyForm() &&
               PDT.dominates(loop->getHeader(), outerLoop->getHeader()) &&
               SE.getBackedgeTakenCount(outerLoop)->getSCEVType() ==
                   scConstant) {
          outerLoops.push_back(outerLoop);
          loop = outerLoop;
          outerLoop = outerLoop->getParentLoop();
        }
        // 1. If header is executed => access is executed
        // 2. Has constant #iteration
        // 3. ptr is not loop invariant
        toProcess.push_back(std::make_tuple(initLoop, &check, outerLoops));
      }
    }
    errs() << "Mono Loop checks to process: " << toProcess.size() << "\n";
    auto &M = *checks[0].inst->getModule();
    std::vector<std::tuple<Value *, Value *, Value *, Value *, Value *, Value *,
                           Value *>>
        isInvalidSet;
    for (auto &[L, C, O] : toProcess) {
      C->removed = true; // mark as removed, we will instrument it
      auto *I = C->inst;
      auto &F = *I->getFunction();
      auto &SE = FAM.getResult<ScalarEvolutionAnalysis>(F);
      auto &LI = FAM.getResult<LoopAnalysis>(F);
      auto DL = M.getDataLayout();
      auto int64Ty = Type::getInt64Ty(I->getContext());
      auto int1Ty = Type::getInt1Ty(I->getContext());
      IRBuilder<> builder(&*F.getEntryBlock().begin());
      SmallVector<BasicBlock *> exitBbs;
      // get the outmost loop's exit blocks
      auto outmostLoop = O.at(O.size() - 1);
      outmostLoop->getExitBlocks(exitBbs);
      auto globalBaseV = dyn_cast<GlobalVariable>(C->ptrBaseV);
      for (auto *Bb : exitBbs) {
        auto prevBb = Bb->getSinglePredecessor();
        if (!outmostLoop->contains(prevBb)) {
          continue;
        }
        builder.SetInsertPoint(&*Bb->getFirstInsertionPt());

        auto *lowerSCEV = resolveLoopSCEV(C->ptrSCEV, O, SE, false);
        auto *upperSCEV = resolveLoopSCEV(C->ptrSCEV, O, SE, true);
        // errs() << "Prior SCEV: " << *C->ptrSCEV << "\n";
        // if (lowerSCEV)
        //   errs() << "Resolved SCEV: " << *lowerSCEV << "\n";
        // if (upperSCEV)
        //   errs() << "Resolved SCEV: " << *upperSCEV << "\n";
        SCEVExpander expander(SE, DL, "cusan_expander");
        auto *lowerV = expander.expandCodeFor(lowerSCEV, int64Ty,
                                              builder.GetInsertPoint());
        auto *upperV = expander.expandCodeFor(upperSCEV, int64Ty,
                                              builder.GetInsertPoint());
        upperV = builder.CreateAdd(
            upperV, ConstantInt::get(int64Ty, C->accessSize), "cusan_upperV");
        // errs() << *builder.GetInsertBlock() << "\n";
        if (globalBaseV) {
          auto genericPtrType = PointerType::get(M.getContext(), 0);
          auto global = builder.CreateAddrSpaceCast(globalBaseV, genericPtrType,
                                                    "shared.gep");
          auto exactSize = ConstantInt::get(
              int64Ty, DL.getTypeAllocSize(globalBaseV->getValueType()));
          auto globalBaseInt =
              builder.CreatePtrToInt(global, int64Ty, "cusan_globalBaseInt");
          auto sizeBound = builder.CreateAdd(globalBaseInt, exactSize);
          auto isInvalidRight =
              builder.CreateICmpUGT(upperV, sizeBound, "cusan_isInvalidRight");
          auto accessOff =
              builder.CreateSub(lowerV, globalBaseInt, "cusan_accessOff");
          auto isInvalidLeft = builder.CreateICmpSLT(
              accessOff, ConstantInt::get(int64Ty, 0), "cusan_isInvalidLeft");
          auto isInvalid = builder.CreateOr(isInvalidRight, isInvalidLeft,
                                            "cusan_isInvalid");
          if (CUSAN_DEBUG) {
            insertPrintf({{int64Ty, lowerV, "lowerV"},
                          {int64Ty, upperV, "upperV"},
                          {int64Ty, globalBaseInt, "globalBaseInt"},
                          {int64Ty, exactSize, "exactSize"}},
                         dyn_cast<Instruction>(isInvalid), "CuSan Mono Loop:");
          }
          isInvalidSet.push_back(
              std::make_tuple(isInvalid, lowerV, globalBaseInt, exactSize,
                              ConstantInt::get(int1Ty, 0),
                              ConstantInt::get(int1Ty, 0), isInvalid));
        } else {
          auto oneInt = ConstantInt::get(int64Ty, 1);
          auto negOneInt = ConstantInt::get(int64Ty, -1);
          auto baseSizeInt = ConstantInt::get(int64Ty, BASE_SIZE_0);
          auto idx = I->getOpcode() == Instruction::Load ? 0 : 1;
          auto ptr = I->getOperand(idx);
          auto ptrInt = builder.CreatePtrToInt(ptr, int64Ty, "cusan_ptrInt");

          auto isInvalidPtr = builder.CreateICmpUGE(
              ptrInt, ConstantInt::get(int64Ty, IS_INVALID_MASK),
              "cusan_isInvalidPtrInLoop");
          // isInvalidSet.push_back(
          //     std::make_tuple(isInvalidPtr, ptrInt, oneInt, oneInt));
          upperV = builder.CreateAnd(upperV,
                                     ConstantInt::get(int64Ty, ~LOCAL_ALL_MASK),
                                     "cusan_upperVAndMask");
          lowerV = builder.CreateAnd(lowerV,
                                     ConstantInt::get(int64Ty, ~LOCAL_ALL_MASK),
                                     "cusan_lowerVAndMask");

          /* create rawPtr by clearing 49-63 bits */
          auto rawPtrInt = builder.CreateAnd(
              ptrInt, ConstantInt::get(int64Ty, ~LOCAL_ALL_MASK),
              "cusan_rawPtrInt");
          auto rawPtr =
              builder.CreateIntToPtr(rawPtrInt, ptr->getType(), "cusan_rawPtr");
          auto isLocal = builder.CreateLShr(
              ptrInt, ConstantInt::get(int64Ty, IS_LOCAL_OFF),
              "cusan_isLocalShifted");
          isLocal = builder.CreateAnd(isLocal, oneInt, "cusan_isLocal");
          auto dynOff = builder.CreateMul(
              isLocal, ConstantInt::get(int64Ty, LOCAL_OFF - EXT_OFF),
              "cusan_dynOff");
          dynOff = builder.CreateAdd(dynOff, ConstantInt::get(int64Ty, EXT_OFF),
                                     "cusan_dynOff");

          /* Compute the pointer epoch */
          auto ptrEpoch = builder.CreateLShr(
              ptrInt, ConstantInt::get(int64Ty, EPOCH_OFF), "cusan_ptrEpoch");
          ptrEpoch =
              builder.CreateIntCast(ptrEpoch, Type::getInt8Ty(M.getContext()),
                                    false, "cusan_ptrEpochCast");
          auto epoch = epochMap[&F];
          auto isEpochInvalid =
              builder.CreateICmpUGT(ptrEpoch, epoch, "cusan_isEpochInvalid");
          auto isLocali1 =
              builder.CreateIntCast(isLocal, Type::getInt1Ty(M.getContext()),
                                    false, "cusan_isLocali1");
          isEpochInvalid = builder.CreateAnd(isEpochInvalid, isLocali1,
                                             "cusan_isEpochInvalidOrPtr");

          /* Extract tag use PTR */
          auto tagPart = builder.CreateLShr(ptrInt, dynOff, "cusan_tagPart");
          auto tag = builder.CreateAnd(
              tagPart, ConstantInt::get(int64Ty, BIT_MASK), "cusan_tag");
          /* Create mask based on the tag */
          auto alignMask =
              builder.CreateShl(baseSizeInt, tag, "cusan_alignMask");
          alignMask = builder.CreateSub(alignMask, oneInt, "cusan_alignMask");
          auto invAlignMask =
              builder.CreateXor(alignMask, negOneInt, "cusan_alignMask");
          /* ptr: 0x?????? -> 0x????00 w. tag = 8 */
          auto alignedPtrInt =
              builder.CreateAnd(rawPtrInt, invAlignMask, "cusan_alignedPtrInt");
          auto alignedPtr = builder.CreateIntToPtr(
              alignedPtrInt, ptr->getType(), "cusan_alignedPtr");
          /* *0x????00 => exact_size */
          auto exactSize =
              builder.CreateLoad(int64Ty, alignedPtr, "cusan_exactSize");
          /* size >= exact_size ? invalid : valid */

          auto sizeBound =
              builder.CreateAdd(alignedPtrInt, exactSize, "cusan_sizeBound");
          auto isInvalidRight =
              builder.CreateICmpUGT(upperV, sizeBound, "cusan_isInvalid");
          /* ensure OFF > 0x8 (Exact Size) */
          auto accessOff =
              builder.CreateSub(lowerV, alignedPtrInt, "cusan_accessOff");
          auto isInvalidLeft = builder.CreateICmpSLT(
              accessOff, ConstantInt::get(int64Ty, 8), "cusan_isInvalidLeft");
          auto isInvalid = builder.CreateOr(isInvalidRight, isInvalidLeft,
                                            "cusan_isInvalid");
          isInvalid =
              builder.CreateOr(isInvalid, isInvalidPtr, "cusan_isInvalidOrPtr");

          isInvalid = builder.CreateOr(isInvalid, isEpochInvalid,
                                       "cusan_isInvalidOrEpoch");
          if (CUSAN_DEBUG) {
            insertPrintf({{int64Ty, ptrInt, "ptrInt"},
                          {int64Ty, lowerV, "lowerV"},
                          {int64Ty, upperV, "upperV"},
                          {int64Ty, exactSize, "exactSize"},
                          {int64Ty, sizeBound, "sizeBound"},
                          {int64Ty, accessOff, "accessOff"}},
                         dyn_cast<Instruction>(isInvalid), "CuSan Mono Loop:");
          }

          isInvalidSet.push_back(
              std::make_tuple(isInvalid, ptrInt, alignedPtrInt, exactSize,
                              isInvalidPtr, isEpochInvalid, isInvalid));
        }
        for (auto &[isInvalid, ptrInt, alignedPtrInt, exactSize, isInvalidPtr,
                    isEpochInvalid, isInvalidSize] : isInvalidSet) {
          auto *I = dyn_cast<Instruction>(isInvalid);
          auto *Bb = I->getParent();
          auto &F = *I->getFunction();
          auto *trueBb = BasicBlock::Create(M.getContext(), "cusan_warn", &F);
          // we cannot mark this as cusan block, as the rest code still
          // requires instrumentation
          // errs() << *Bb << "\n";
          BasicBlock *falseBb =
              Bb->splitBasicBlock(I->getNextNode(), "mem.cont");
          Bb->getTerminator()->eraseFromParent();
          builder.SetCurrentDebugLocation(I->getDebugLoc());
          builder.SetInsertPoint(&*Bb);
          auto mdBuilder = MDBuilder(M.getContext());
          builder.CreateCondBr(isInvalid, trueBb, falseBb,
                               mdBuilder.createBranchWeights(0, 1));
          /* add warnings */
          builder.SetInsertPoint(trueBb);
          // errs() << "CuSan: Instrumenting delayed MONO loop check: " <<
          // *C->inst
          //       << "\n";
          // addLocationReport(M, &*C->inst, &builder);

          if (REPORT) {
            builder.CreateCall(
                exactWarn, {ptrInt, ConstantInt::get(int64Ty, C->accessSize),
                            alignedPtrInt, exactSize, isInvalidPtr,
                            isEpochInvalid, isInvalidSize});
          } else {
            auto dummyI = builder.CreateStore(
                ConstantInt::get(Type::getInt8Ty(M.getContext()), 0), dummy, true);
            dummyI->setMetadata("cusan_instrumented",
                                MDNode::get(M.getContext(), {}));
          }
          builder.CreateBr(falseBb);
          I->setMetadata("cusan_instrumented", MDNode::get(M.getContext(), {}));
        }
      }
    }
  }

  void desugarExternalFunc(Module &M) {
    auto int64Ty = Type::getInt64Ty(M.getContext());
    for (auto &F : M) {
      for (auto &Bb : F) {
        if (F.getName().starts_with("cusan"))
          continue;
        for (auto &I : Bb) {
          if (Bb.getName().starts_with("cusan"))
            continue;
          if (auto callInst = dyn_cast<CallInst>(&I)) {
            // external function call
            auto called = callInst->getCalledFunction();
            if (called && called->isDeclaration() &&
                !(called->getName().starts_with("llvm.lifetime.end") ||
                  called->getName().starts_with("llvm.lifetime.start"))) {
              IRBuilder<> builder(&I);
              for (auto &arg : callInst->args()) {
                if (arg->getType()->isPointerTy()) {
                  auto argPtrInt =
                      builder.CreatePtrToInt(arg, int64Ty, "cusan_argPtrInt");
                  auto rawArgPtrInt = builder.CreateAnd(
                      argPtrInt, ConstantInt::get(int64Ty, ~LOCAL_ALL_MASK),
                      "cusan_rawArgPtrInt");
                  auto rawArgPtr = builder.CreateIntToPtr(
                      rawArgPtrInt, arg->getType(), "cusan_rawArgPtr");
                  callInst->setArgOperand(arg.getOperandNo(), rawArgPtr);
                }
              }
            } else if (called &&
                       (called->getName().starts_with("llvm.lifetime.end") ||
                        called->getName().starts_with("llvm.lifetime.start"))) {
              auto mdVal = callInst->getMetadata("origUse" + std::to_string(1))
                               ->getOperand(0)
                               .get();
              auto constMD = dyn_cast<ConstantAsMetadata>(mdVal);
              auto constInt = dyn_cast<ConstantInt>(constMD->getValue());
              uintptr_t allocPtrInt = constInt->getZExtValue();
              auto allocPtr = reinterpret_cast<AllocaInst *>(allocPtrInt);
              callInst->setArgOperand(1, allocPtr);

              // end stack object life in CuSan
              if (called->getName().starts_with("llvm.lifetime.end")) {
                IRBuilder<> builder(&I);
                builder.CreateStore(
                    ConstantInt::get(Type::getInt64Ty(M.getContext()), 0),
                    allocPtr, "cusan_lifetime_end_store");
              }
            }
          }
        }
      }
    }
  }

  GlobalVariable *createEpochArray(Module &M) {
    const int epochSize = 256 * 2048;
    auto int8Ty = Type::getInt8Ty(M.getContext());
    auto arrayTy = ArrayType::get(int8Ty, epochSize);
    auto *epochArray = new llvm::GlobalVariable(
        M, arrayTy,
        /*isConstant=*/false,
        llvm::GlobalValue::WeakAnyLinkage,     // weak
        llvm::Constant::getNullValue(arrayTy), // initializer: zeroinitializer
        "epoch_array");
    return epochArray;
  }

  std::map<Function *, Value *> epochMap;
  std::map<Function *, Value *> shiftedEpochMap;
  std::map<Function *, Value *> epochPtrMap;

  void instrumentEpoch(Module &M) {
    auto epochArray = createEpochArray(M);
    std::string prefix = "llvm.nvvm.read.ptx.sreg.";
    const char *regfix[] = {"ctaid.", "nctaid.", "tid.", "ntid."};
    const char *axisfix[] = {"x", "y", "z"};
    for (auto R : regfix) {
      for (auto A : axisfix) {
        M.getOrInsertFunction(std::string(prefix) + R + A,
                              Type::getInt32Ty(M.getContext()));
      }
    }
    for (auto &F : M) {
      if (F.getName().starts_with("cusan") || F.isDeclaration())
        continue;

      IRBuilder<> builder(&*F.getEntryBlock().begin());
      auto tidx = builder.CreateCall(M.getFunction(prefix + "tid.x"), {},
                                     "cusan_tid_x");
      auto tidy = builder.CreateCall(M.getFunction(prefix + "tid.y"), {},
                                     "cusan_tid_y");
      auto tidz = builder.CreateCall(M.getFunction(prefix + "tid.z"), {},
                                     "cusan_tid_z");
      auto ntidx = builder.CreateCall(M.getFunction(prefix + "ntid.x"), {},
                                      "cusan_ntid_x");
      auto ntidy = builder.CreateCall(M.getFunction(prefix + "ntid.y"), {},
                                      "cusan_ntid_y");
      auto ntidz = builder.CreateCall(M.getFunction(prefix + "ntid.z"), {},
                                      "cusan_ntid_z");
      auto blkx = builder.CreateCall(M.getFunction(prefix + "ctaid.x"), {},
                                     "cusan_blk_x");
      auto blky = builder.CreateCall(M.getFunction(prefix + "ctaid.y"), {},
                                     "cusan_blk_y");
      auto blkz = builder.CreateCall(M.getFunction(prefix + "ctaid.z"), {},
                                     "cusan_blk_z");
      auto nblkx = builder.CreateCall(M.getFunction(prefix + "nctaid.x"), {},
                                      "cusan_nblk_x");
      auto nblky = builder.CreateCall(M.getFunction(prefix + "nctaid.y"), {},
                                      "cusan_nblk_y");
      auto nblkz = builder.CreateCall(M.getFunction(prefix + "nctaid.z"), {},
                                      "cusan_nblk_z");

      auto ntidx_ntidy = builder.CreateMul(ntidx, ntidy, "ntidx_ntidy");
      auto blockSize = builder.CreateMul(ntidx_ntidy, ntidz, "blockSize");
      auto threadInBlock = builder.CreateAdd(
          tidx, builder.CreateAdd(builder.CreateMul(tidy, ntidx),
                                  builder.CreateMul(tidz, ntidx_ntidy)));
      auto blockInGrid = builder.CreateAdd(
          blkx, builder.CreateAdd(
                    builder.CreateMul(blky, nblkx),
                    builder.CreateMul(blkz, builder.CreateMul(nblkx, nblky))));
      auto globalTid = builder.CreateAdd(
          threadInBlock, builder.CreateMul(blockInGrid, blockSize));

      auto epochIdx = builder.CreateURem(
          globalTid,
          ConstantInt::get(Type::getInt32Ty(M.getContext()), 256 * 2048),
          "cusan_epochIdx");
      auto epochPtr = builder.CreateGEP(
          epochArray->getValueType(), epochArray,
          {ConstantInt::get(Type::getInt32Ty(M.getContext()), 0), epochIdx},
          "cusan_epochPtr");
      Value *epoch = builder.CreateLoad(Type::getInt8Ty(M.getContext()),
                                        epochPtr, "cusan_epochLoad");
      epoch = builder.CreateAdd(
          epoch, ConstantInt::get(Type::getInt8Ty(M.getContext()), 1),
          "cusan_epochInc");
      epoch = builder.CreateURem(
          epoch, ConstantInt::get(Type::getInt8Ty(M.getContext()), 64),
          "cusan_epochRem");
      builder.CreateStore(epoch, epochPtr, "cusan_epochStore");
      epochMap[&F] = epoch;
      epochPtrMap[&F] = epochPtr;
      auto epoch64 = builder.CreateZExt(epoch, Type::getInt64Ty(M.getContext()),
                                        "cusan_epoch64");
      auto shiftedEpoch = builder.CreateShl(
          epoch64,
          ConstantInt::get(Type::getInt64Ty(M.getContext()), EPOCH_OFF),
          "cusan_epochShifted");
      shiftedEpochMap[&F] = shiftedEpoch;
    }
  }

public:
  PreservedAnalyses run(Module &M, ModuleAnalysisManager &MAM) {
    addWarning(M);
    runLoopSimplify(M, MAM);
    instrumentEpoch(M);
    auto &FAM =
        MAM.getResult<FunctionAnalysisManagerModuleProxy>(M).getManager();

    std::vector<CuSanCheck> checks;
    collectInst(checks, M, MAM);

    //optRecurChecks(checks, FAM);
    //optNeighborChecks(checks, FAM);
    //optAndInstrumentMonoLoopChecks(checks, FAM);

    errs() << checks.size() << " checks\n";
    errs() << std::count_if(checks.begin(), checks.end(), [](CuSanCheck &C) {
      return !C.removed;
    }) << " valid checks\n";

    for (auto &check : checks) {
      auto I = check.inst;
      auto &F = *I->getFunction();
      auto Bb = I->getParent();
      if (I->getOpcode() == Instruction::Alloca) {
        if (I->getMetadata("cusan_inserted") ||
            I->getMetadata("cusan_instrumented") ||
            I->getName().starts_with("cusan_"))
          continue;
        instrumentAlloca(I);
      }
    }
    for (auto &check : checks) {
      auto I = check.inst;
      if (I->getMetadata("cusan_inserted") ||
          I->getMetadata("cusan_instrumented") ||
          I->getName().starts_with("cusan_"))
        continue;
      auto &F = *I->getFunction();
      auto Bb = I->getParent();
      if (I->getOpcode() == Instruction::GetElementPtr &&
          !isa<GlobalVariable>(check.ptrBaseV)) {
        instrumentGEP(I, FAM);
      }
    }
    for (auto &check : checks) {
      auto I = check.inst;
      if (I->getMetadata("cusan_inserted") ||
          I->getMetadata("cusan_instrumented") ||
          I->getName().starts_with("cusan_"))
        continue;
      auto &F = *I->getFunction();
      auto Bb = I->getParent();
      if (I->getOpcode() == Instruction::Store ||
          I->getOpcode() == Instruction::Load) {
        if (isa<GlobalVariable>(check.ptrBaseV)) {
          IRBuilder<> builder(I);
          instrumentGlobalCheck(check,
                                dyn_cast<GlobalVariable>(check.ptrBaseV));
        } else {
          instrumentMemoryAccess(check);
        }
      }
    }
    desugarExternalFunc(M);

    // runLoopSimplify(M, MAM);
    return PreservedAnalyses::none();
  }

  static bool isRequired() { return true; }

private:
  void getAllTransitiveUses(Value *V, std::set<User *> &Result) {
    std::vector<User *> WorkList;

    for (Use &U : V->uses()) {
      User *UserInst = U.getUser();
      if (Result.insert(UserInst).second) {
        WorkList.push_back(UserInst);
      }
    }

    while (!WorkList.empty()) {
      User *Current = WorkList.back();
      WorkList.pop_back();

      for (Use &U : Current->uses()) {
        User *NextUser = U.getUser();
        if (dyn_cast<GetElementPtrInst>(NextUser) &&
            Result.insert(NextUser).second) {
          WorkList.push_back(NextUser);
        }
      }
    }
  }

  void instrumentAlloca(Instruction *I) {
    errs() << *I->getFunction() << "\n";
    auto &M = *I->getModule();
    auto int64Ty = Type::getInt64Ty(I->getContext());
    auto allocaI = dyn_cast<AllocaInst>(I);
    size_t tySize =
        M.getDataLayout().getTypeStoreSize(allocaI->getAllocatedType());
    uint64_t alignedSize = 0, exactSize = 0;
    alignedSize = tySize + 8;
    alignedSize = alignedSize < BASE_SIZE ? BASE_SIZE : alignedSize;
    alignedSize = (1UL << Log2_64_Ceil(alignedSize));
    exactSize = tySize + 8; // leave 8 bytes for exactSize
    allocaI->setAlignment(Align(alignedSize));
    llvm::Type *i8Ty = llvm::Type::getInt8Ty(M.getContext());
    llvm::ArrayType *arrTy = llvm::ArrayType::get(i8Ty, exactSize); // N bytes
    allocaI->setAllocatedType(arrTy);

    // errs() << "Instrumenting Alloca @" << *(I->getNextNode()) << "\n";
    auto builder = IRBuilder<>(I->getNextNode());
    auto initExactSize =
        builder.CreateStore(ConstantInt::get(int64Ty, exactSize), allocaI);

    auto shiftedEpoch = shiftedEpochMap[I->getFunction()];
    auto tagIntConst = ConstantInt::get(
        int64Ty, (size2tag(alignedSize) << LOCAL_OFF) | IS_LOCAL_MASK);
    auto tagInt =
        builder.CreateOr(shiftedEpoch, tagIntConst, "cusan_allocaTagInt");
    auto ptrInt =
        builder.CreatePtrToInt(allocaI, int64Ty, "cusan_allocaPtrInt");

    auto shiftedPtrInt = builder.CreateAdd(ptrInt, ConstantInt::get(int64Ty, 8),
                                           "cusan_allocaShiftedPtrInt");
    auto shiftedPtr = builder.CreateIntToPtr(shiftedPtrInt, allocaI->getType(),
                                             "cusan_allocaShiftedPtr");
    auto taggedShiftedInt =
        builder.CreateOr(shiftedPtrInt, tagInt, "cusan_allocaTaggedShiftedInt");
    auto taggedShiftedPtr = builder.CreateIntToPtr(
        taggedShiftedInt, allocaI->getType(), "cusan_allocaTaggedShiftedPtr");

    initExactSize->setMetadata(
        "cusan_inserted",
        MDNode::get(M.getContext(), {})); // avoid LOAD/STORE check

    // errs() << "instrumented " << *I->getParent() << "\n";
    //  Replace all uses of the alloca pointer with the tagged + shifted
    //  pointer EXCEPT: external function calls

    std::vector<User *> users(allocaI->users().begin(), allocaI->users().end());
    for (auto user : users) {
      // errs() << *allocaI << " user: " << *user << "\n";
      if (auto inst = dyn_cast<Instruction>(user)) {
        if (inst->getName().starts_with("cusan_allocaPtrInt") ||
            inst->getMetadata("cusan_inserted")) {
          continue;
        }
        for (unsigned i = 0; i < user->getNumOperands(); ++i) {
          if (user->getOperand(i) == allocaI) {
            uintptr_t allocPtr = reinterpret_cast<uintptr_t>(I);
            ConstantInt *constInt = ConstantInt::get(int64Ty, allocPtr);
            Metadata *mdVal = ConstantAsMetadata::get(constInt);
            inst->setMetadata("origUse" + std::to_string(i),
                              MDNode::get(inst->getContext(), mdVal));
            user->replaceUsesOfWith(allocaI, taggedShiftedPtr);
          }
        }
      }
    }
    // insertPrintf({{int64Ty, ptrInt, "ptr"}},
    //              dyn_cast<Instruction>(taggedShiftedPtr)->getNextNode(),
    //              "CuSan Alloca DEBUG:");

    if (CUSAN_DEBUG) {
      insertPrintf(
          {{int64Ty, ptrInt, "ptr"},
           {int64Ty, shiftedPtrInt, "shiftedPtr"},
           {int64Ty, taggedShiftedPtr, "taggedShiftedPtr"},
           {int64Ty, ConstantInt::get(int64Ty, alignedSize), "alignedSize"},
           {int64Ty, ConstantInt::get(int64Ty, exactSize), "exactSize"}},
          dyn_cast<Instruction>(taggedShiftedPtr)->getNextNode(),
          "CuSan Alloca DEBUG:");
    }
  }

  void instrumentMemoryAccess(CuSanCheck &C) {
    auto I = C.inst;
    auto int64Ty = Type::getInt64Ty(I->getContext());
    auto oneInt = ConstantInt::get(int64Ty, 1UL);
    auto baseSizeInt = ConstantInt::get(int64Ty, BASE_SIZE_0);
    auto negOneInt = ConstantInt::get(int64Ty, -1UL);
    auto &M = *I->getModule();
    auto &F = *I->getFunction();
    auto Bb = I->getParent();

    int idx = I->getOpcode() == Instruction::Store ? 1 : 0;
    auto ptr = I->getOperand(idx);
    auto builder = IRBuilder<>(&*I);

    auto ptrInt = builder.CreatePtrToInt(ptr, int64Ty, "cusan_ptrInt");
    auto isInvalidPtr = builder.CreateICmpUGE(
        ptrInt, ConstantInt::get(int64Ty, IS_INVALID_MASK),
        "cusan_isInvalidPtr");

    auto mdBuilder = MDBuilder(M.getContext());
    /* create rawPtr by clearing 49-63 bits */
    auto rawPtrInt = builder.CreateAnd(
        ptrInt, ConstantInt::get(int64Ty, ~LOCAL_ALL_MASK), "cusan_rawPtrInt");
    auto rawPtr =
        builder.CreateIntToPtr(rawPtrInt, ptr->getType(), "cusan_rawPtr");
    // replace ptr with rawPtr in the instruction
    I->setOperand(idx, rawPtr);

    if (C.removed)
      return; // only clear metadata if the check is removed

    /* determine if it's a local memory access */
    // builder.SetInsertPoint(I);
    auto isLocal =
        builder.CreateLShr(ptrInt, ConstantInt::get(int64Ty, IS_LOCAL_OFF),
                           "cusan_isLocalShifted");
    isLocal = builder.CreateAnd(isLocal, oneInt, "cusan_isLocal");
    auto dynOff = builder.CreateMul(
        isLocal, ConstantInt::get(int64Ty, LOCAL_OFF - EXT_OFF),
        "cusan_dynOff");
    dynOff = builder.CreateAdd(dynOff, ConstantInt::get(int64Ty, EXT_OFF),
                               "cusan_dynOff");

    /* Compute the pointer epoch */
    auto ptrEpoch = builder.CreateLShr(
        ptrInt, ConstantInt::get(int64Ty, EPOCH_OFF), "cusan_ptrEpoch");
    ptrEpoch = builder.CreateIntCast(ptrEpoch, Type::getInt8Ty(M.getContext()),
                                     false, "cusan_ptrEpochCast");
    auto epoch = epochMap[&F];
    auto isEpochInvalid =
        builder.CreateICmpUGT(ptrEpoch, epoch, "cusan_isEpochInvalid");
    auto isLocali1 = builder.CreateIntCast(
        isLocal, Type::getInt1Ty(M.getContext()), false, "cusan_isLocali1");
    isEpochInvalid = builder.CreateAnd(isEpochInvalid, isLocali1,
                                       "cusan_isEpochInvalidOrPtr");

    /* Extract tag use PTR */
    auto tagPart = builder.CreateLShr(ptrInt, dynOff, "cusan_tagPart");
    auto tag = builder.CreateAnd(tagPart, ConstantInt::get(int64Ty, BIT_MASK),
                                 "cusan_tag");
    /* Create mask based on the tag */
    auto alignMask = builder.CreateShl(baseSizeInt, tag, "cusan_alignMask");
    alignMask = builder.CreateSub(alignMask, oneInt, "cusan_alignMask");
    auto invAlignMask =
        builder.CreateXor(alignMask, negOneInt, "cusan_alignMask");
    /* ptr: 0x?????? -> 0x????00 w. tag = 8 */
    auto alignedPtrInt =
        builder.CreateAnd(rawPtrInt, invAlignMask, "cusan_alignedPtrInt");
    auto alignedPtr = builder.CreateIntToPtr(alignedPtrInt, ptr->getType(),
                                             "cusan_alignedPtr");
    /* *0x????00 => exact_size */
    auto exactSize = builder.CreateLoad(int64Ty, alignedPtr, "cusan_exactSize");
    /* size >= exact_size ? invalid : valid */

    /* ensure OFF < BOUND */
    auto accessBound = builder.CreateAdd(
        rawPtrInt, ConstantInt::get(int64Ty, C.accessSize), "cusan_bound");
    auto sizeBound =
        builder.CreateAdd(alignedPtrInt, exactSize, "cusan_sizeBound");
    auto isInvalidRight =
        builder.CreateICmpUGT(accessBound, sizeBound, "cusan_isInvalid");
    /* ensure OFF > 0x8 (Exact Size) */
    auto accessOff =
        builder.CreateSub(rawPtrInt, alignedPtrInt, "cusan_accessOff");
    auto isInvalidLeft = builder.CreateICmpSLT(
        accessOff, ConstantInt::get(int64Ty, 8), "cusan_isInvalidLeft");
    auto isInvalid =
        builder.CreateOr(isInvalidRight, isInvalidLeft, "cusan_isInvalid");

    isInvalid =
        builder.CreateOr(isInvalid, isInvalidPtr, "cusan_isInvalidFinal");
    isInvalid =
        builder.CreateOr(isInvalid, isEpochInvalid, "cusan_isInvalidOrEpoch");

    if (CUSAN_DEBUG) {
      insertPrintf({{int64Ty, tag, "tag"},
                    {int64Ty, ptr, "ptr"},
                    {int64Ty, rawPtrInt, "rawPtr"},
                    {int64Ty, alignedPtrInt, "alignedPtr"},
                    {int64Ty, exactSize, "exactSize"},
                    {int64Ty, accessBound, "accessBound"},
                    {int64Ty, sizeBound, "sizeBound"}},
                   &*I, "CuSan Load/Store DEBUG:");
    }
    auto *trueBb = BasicBlock::Create(M.getContext(), "cusan_warn", &F);
    // we cannot mark this as cusan block, as the rest code still
    // requires instrumentation
    auto *falseBb = Bb->splitBasicBlock(I, "mem.cont");
    Bb->getTerminator()->eraseFromParent();
    builder.SetInsertPoint(&*Bb);
    builder.CreateCondBr(isInvalid, trueBb, falseBb,
                         mdBuilder.createBranchWeights(0, 1));
    /* add warnings */
    builder.SetInsertPoint(trueBb);
    // addLocationReport(M, &*I, &builder);
    if (REPORT) {
      builder.CreateCall(exactWarn,
                         {ptrInt, ConstantInt::get(int64Ty, C.accessSize),
                          alignedPtrInt, exactSize, isInvalidPtr,
                          isEpochInvalid, isInvalid});
    } else {
      auto dummyI = builder.CreateStore(
          ConstantInt::get(Type::getInt8Ty(M.getContext()), 1), dummy, true);
      dummyI->setMetadata("cusan_instrumented",
                          MDNode::get(M.getContext(), {}));
    }
    builder.CreateBr(falseBb);
    I->setMetadata("cusan_instrumented", MDNode::get(M.getContext(), {}));
  }

  void instrumentGEP(Instruction *I, FunctionAnalysisManager &FAM) {
    auto int64Ty = Type::getInt64Ty(I->getContext());
    auto oneInt = ConstantInt::get(int64Ty, 1UL);
    auto zeroInt = ConstantInt::get(int64Ty, 0);
    auto &M = *I->getModule();
    auto &F = *I->getFunction();
    auto Bb = I->getParent();

    auto nextI = I->getNextNode();
    auto gepI = dyn_cast<GetElementPtrInst>(I);

    auto builder = IRBuilder<>(nextI);
    auto origPtr = gepI->getOperand(0);
    auto origPtrInt =
        builder.CreatePtrToInt(origPtr, int64Ty, "cusan_origPtrInt");
    auto gepPtrInt = builder.CreatePtrToInt(gepI, int64Ty, "cusan_gepPtrInt");

    /* determine if it's a local memory access */
    auto isLocal =
        builder.CreateLShr(origPtrInt, ConstantInt::get(int64Ty, IS_LOCAL_OFF),
                           "cusan_isLocalShifted");
    isLocal = builder.CreateAnd(isLocal, oneInt, "cusan_isLocal");
    auto dynOff = builder.CreateMul(
        isLocal, ConstantInt::get(int64Ty, LOCAL_OFF - EXT_OFF),
        "cusan_dynOff");
    dynOff = builder.CreateAdd(dynOff, ConstantInt::get(int64Ty, EXT_OFF),
                               "cusan_dynOff");

    /* Extract tag use PTR */
    auto tagPart = builder.CreateLShr(origPtrInt, dynOff, "cusan_tagPart");
    auto tag = builder.CreateAnd(tagPart, ConstantInt::get(int64Ty, BIT_MASK),
                                 "cusan_tag");

    auto alignedSize =
        builder.CreateAdd(tag, ConstantInt::get(int64Ty, BASE_SIZE_LOG2 - 1),
                          "cusan_shiftBaseSize");
    auto diff = builder.CreateXor(origPtrInt, gepPtrInt, "cusan_leastBits");
    auto isInvalid = builder.CreateLShr(diff, alignedSize, "cusan_isInvalid");

    if (CUSAN_DEBUG) {
      std::string tagStr;
      raw_string_ostream temp(tagStr);
      temp.flush();

      I->print(temp);
      insertPrintf({{int64Ty, origPtrInt, "origPtr"},
                    {int64Ty, gepPtrInt, "gepPtr"},
                    {int64Ty, tag, "tag"},
                    {int64Ty, alignedSize, "alignedSizeLog2"},
                    {int64Ty, diff, "diff"},
                    {int64Ty, isInvalid, tagStr}},
                   &*nextI, "CuSan GEP DEBUG:");
    }

    isInvalid = builder.CreateICmpUGT(isInvalid, ConstantInt::get(int64Ty, 0),
                                      "cusan_isInvalidCmp");
    isInvalid = builder.CreateZExt(isInvalid, int64Ty, "cusan_isInvalidZExt");
    isInvalid =
        builder.CreateShl(isInvalid, ConstantInt::get(int64Ty, IS_INVALID_OFF),
                          "cusan_isInvalidShifted");
    auto newGEPI = builder.CreateOr(gepPtrInt, isInvalid, "cusan_newGEPInt");
    newGEPI = builder.CreateIntToPtr(newGEPI, gepI->getType(), "cusan_newGEP");

    auto &DT = FAM.getResult<DominatorTreeAnalysis>(F);
    for (auto *U : gepI->users()) {
      if (auto *inst = dyn_cast<Instruction>(U)) {
        if (inst != gepPtrInt) {
          inst->replaceUsesOfWith(gepI, newGEPI);
        } else {
          continue;
        }
      }
    }
  }

  void instrumentGlobalCheck(CuSanCheck &C, GlobalVariable *globalBase) {
    if (C.removed)
      return;
    auto I = C.inst;
    auto &M = *I->getModule();
    auto int64Ty = Type::getInt64Ty(M.getContext());
    auto int1Ty = Type::getInt1Ty(M.getContext());
    auto oneInt = ConstantInt::get(int64Ty, 1);
    auto baseSizeInt = ConstantInt::get(int64Ty, BASE_SIZE_0);
    auto negOneInt = ConstantInt::get(int64Ty, -1UL);
    auto &F = *I->getFunction();
    auto Bb = I->getParent();
    auto DL = M.getDataLayout();

    auto builder = IRBuilder<>(I);
    auto mdBuilder = MDBuilder(M.getContext());

    Bb = I->getParent();
    builder.SetInsertPoint(I);
    Value *lowerV, *upperV;
    lowerV = C.ptrV;
    lowerV = builder.CreatePtrToInt(lowerV, int64Ty, "cusan_lowerV");

    upperV = builder.CreateAdd(
        lowerV, ConstantInt::get(int64Ty, C.accessSize, "cusan_upperV"));

    auto genericPtrType = PointerType::get(M.getContext(), 0);
    auto global =
        builder.CreateAddrSpaceCast(globalBase, genericPtrType, "shared.gep");

    auto exactSize = ConstantInt::get(
        int64Ty, DL.getTypeAllocSize(globalBase->getValueType()));
    if (!exactSize->uge(8))
      return;
    auto globalBaseInt =
        builder.CreatePtrToInt(global, int64Ty, "cusan_globalBaseInt");
    auto sizeBound = builder.CreateAdd(globalBaseInt, exactSize);
    auto isInvalidRight =
        builder.CreateICmpUGT(upperV, sizeBound, "cusan_isInvalidRight");

    auto accessOff =
        builder.CreateSub(lowerV, globalBaseInt, "cusan_accessOff");
    auto isInvalidLeft = builder.CreateICmpSLT(
        accessOff, ConstantInt::get(int64Ty, 0), "cusan_isInvalidLeft");
    auto isInvalid =
        builder.CreateOr(isInvalidRight, isInvalidLeft, "cusan_isInvalid");
    auto *trueBb = BasicBlock::Create(M.getContext(), "cusan_warn", &F);
    auto *falseBb = I->getParent()->splitBasicBlock(I, "mem.cont");
    Bb->getTerminator()->eraseFromParent();
    builder.SetInsertPoint(&*Bb);
    builder.CreateCondBr(isInvalid, trueBb, falseBb,
                         mdBuilder.createBranchWeights(0, 1));
    builder.SetInsertPoint(trueBb);
    // addLocationReport(M, &*I, &builder);
    if (REPORT) {
      builder.CreateCall(exactWarn,
                         {lowerV, ConstantInt::get(int64Ty, C.accessSize),
                          globalBaseInt, exactSize, ConstantInt::get(int1Ty, 0),
                          ConstantInt::get(int1Ty, 0),
                          ConstantInt::get(int1Ty, 1)});
    } else {
      auto dummyI = builder.CreateStore(
          ConstantInt::get(Type::getInt8Ty(M.getContext()), 2), dummy, true);

      dummyI->setMetadata("cusan_instrumented",
                          MDNode::get(M.getContext(), {}));
    }
    builder.CreateBr(falseBb);
  }
};
} // namespace
  //
llvm::PassPluginLibraryInfo getLamPassInfo() {
  return {LLVM_PLUGIN_API_VERSION, "CuSan", LLVM_VERSION_STRING,
          [](PassBuilder &PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, ModulePassManager &MPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "cusan-module") {
                    MPM.addPass(CuSanModulePass());
                    return true;
                  }
                  return false;
                });
          }};
}

extern "C" LLVM_ATTRIBUTE_WEAK ::llvm::PassPluginLibraryInfo
llvmGetPassPluginInfo() {
  return getLamPassInfo();
}
