let Predicates = [HasVendorXCFUWCA, IsRV32] in {
class RVInst_CFU0_SET_CODEBOOK_16B_HI<dag outs, dag ins> : Instruction, Sched<[]> {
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

    let Inst{31-25} = 0b0111000;

    let Inst{24-20} = rs2;

    let Inst{19-15} = rs1;

    let Inst{14-12} = 0b001;

    let Inst{11-7} = rd;

    let Inst{6-0} = 0b0001011;

    dag OutOperandList = outs;
    dag InOperandList = ins;

    // Assembly
    let AsmString = "cfu0.set_codebook_16b_hi\t$rd, $rs1, $rs2";

}
def CFU0_SET_CODEBOOK_16B_HI : RVInst_CFU0_SET_CODEBOOK_16B_HI<(outs GPR:$rd), (ins GPR:$rs1, GPR:$rs2)>;
class Pat_CFU0_SET_CODEBOOK_16B_HI<SDPatternOperator OpNode, Instruction Inst>
: Pat<(OpNode GPR:$rs1, GPR:$rs2), (Inst GPR:$rs1, GPR:$rs2)>;
def : Pat_CFU0_SET_CODEBOOK_16B_HI<int_riscv_xcfuwca_cfu0_set_codebook_16b_hi, CFU0_SET_CODEBOOK_16B_HI>;
}
