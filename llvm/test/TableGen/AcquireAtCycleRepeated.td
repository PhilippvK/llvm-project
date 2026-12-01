// RUN: llvm-tblgen -gen-subtarget -I %p/../../include %s | FileCheck %s
// RUN: not llvm-tblgen -gen-subtarget -DDIFFERENT -I %p/../../include %s 2>&1 | FileCheck %s --check-prefix=DIFFERENT

include "llvm/Target/Target.td"
def MyTarget : Target;
def Mem : ProcResource<1>;
def Model : SchedMachineModel { let CompleteModel = false; }
def CPU : ProcessorModel<"cpu", Model, []>;

let OutOperandList = (outs), InOperandList = (ins) in {
def InstSingle : Instruction;
def InstPair : Instruction;
def InstStackPop : Instruction;
def InstZero : Instruction;
#ifdef DIFFERENT
def InstDifferent : Instruction;
#endif
}

let SchedModel = Model in {
def Delayed : SchedWriteRes<[Mem]> {
  let Latency = 3;
  let AcquireAtCycles = [2];
  let ReleaseAtCycles = [3];
}
def Zero : SchedWriteRes<[Mem]>;
def : InstRW<[Delayed], (instrs InstSingle)>;
def : InstRW<[Delayed, Delayed], (instrs InstPair)>;
def : InstRW<[Delayed, Delayed, Delayed, Delayed, Delayed, Delayed,
              Delayed, Delayed, Delayed, Delayed, Delayed, Delayed, Delayed],
             (instrs InstStackPop)>;
def : InstRW<[Zero, Zero], (instrs InstZero)>;

#ifdef DIFFERENT
def Later : SchedWriteRes<[Mem]> {
  let AcquireAtCycles = [3];
  let ReleaseAtCycles = [4];
}
def : InstRW<[Delayed, Later], (instrs InstDifferent)>;
#endif
}

// Repeated uses follow the existing sequential resource-accounting policy:
// two one-cycle uses starting at 2 occupy [2,4), not [2,6).
// A 13-load stack pop occupies [2,15); ordinary zero-start uses remain [0,2).
// CHECK: MCWriteProcResEntry MyTargetWriteProcResTable[] = {
// CHECK-DAG: { 1, 3, 2}
// CHECK-DAG: { 1, 4, 2}
// CHECK-DAG: { 1, 15, 2}
// CHECK-DAG: { 1, 2, 0}
// DIFFERENT: error: Cannot combine repeated resource uses with different delayed acquisition cycles
