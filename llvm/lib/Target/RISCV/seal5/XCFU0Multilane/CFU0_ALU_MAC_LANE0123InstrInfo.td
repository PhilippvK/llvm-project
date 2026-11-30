let Predicates = [HasVendorXCFUWCA, IsRV32] in {
class RVInst_CFU0_ALU_MAC_LANE0123<dag outs, dag ins> : Instruction, Sched<[]> {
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

    let Inst{31-25} = 0b1000000;

    let Inst{24-20} = rs2;

    let Inst{19-15} = rs1;

    let Inst{14-12} = 0b110;

    let Inst{11-7} = rd;

    let Inst{6-0} = 0b0001011;

    dag OutOperandList = outs;
    dag InOperandList = ins;

    // Assembly
    let AsmString = "cfu0.alu_mac_lane0123\t$rd, $rs1, $rs2";

}
def CFU0_ALU_MAC_LANE0123 : RVInst_CFU0_ALU_MAC_LANE0123<(outs GPR:$rd), (ins GPR:$rs1, GPR:$rs2)>;
class Pat_CFU0_ALU_MAC_LANE0123<SDPatternOperator OpNode, Instruction Inst>
: Pat<(OpNode GPR:$rs1, GPR:$rs2), (Inst GPR:$rs1, GPR:$rs2)>;
def : Pat_CFU0_ALU_MAC_LANE0123<int_riscv_xcfuwca_cfu0_alu_mac_lane0123, CFU0_ALU_MAC_LANE0123>;
}
