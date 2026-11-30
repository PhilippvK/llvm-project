let Predicates = [HasVendorXCFUWCA, IsRV32] in {
class RVInst_CFU0_PUSH_WEIGHTS_LANE1<dag outs, dag ins> : Instruction, Sched<[]> {
    // General
    let Namespace = "RISCV";
    let DecoderNamespace = "XCFU0Multilane";
    let Size = 4;
    bits<32> SoftFail = 0;
    bits<32> Inst;

    // Operands
    bits<5> rd;
    bits<5> rs1;
    bits<5> rs2;

    // Attributes
    let hasSideEffects = 1;
    let mayLoad = 0;
    let mayStore = 0;
    let isTerminator = 0;
    let Uses = [WCAState];
    let Defs = [WCAState];

    // Encoding

    let Inst{31-25} = 0b0010000;

    let Inst{24-20} = rs2;

    let Inst{19-15} = rs1;

    let Inst{14-12} = 0b001;

    let Inst{11-7} = rd;

    let Inst{6-0} = 0b0001011;

    dag OutOperandList = outs;
    dag InOperandList = ins;

    // Assembly
    let AsmString = "cfu0.push_weights_lane1\t$rd, $rs1, $rs2";

}
def CFU0_PUSH_WEIGHTS_LANE1 : RVInst_CFU0_PUSH_WEIGHTS_LANE1<(outs GPR:$rd), (ins GPR:$rs1, GPR:$rs2)>;
class Pat_CFU0_PUSH_WEIGHTS_LANE1<SDPatternOperator OpNode, Instruction Inst>
: Pat<(OpNode GPR:$rs1, GPR:$rs2), (Inst GPR:$rs1, GPR:$rs2)>;
def : Pat_CFU0_PUSH_WEIGHTS_LANE1<int_riscv_xcfuwca_cfu0_push_weights_lane1, CFU0_PUSH_WEIGHTS_LANE1>;
}
