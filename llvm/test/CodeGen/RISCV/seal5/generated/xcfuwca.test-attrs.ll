; RUN: llc -mtriple=riscv32 -mattr=+xcfuwca %s -o - | FileCheck --check-prefix CHECK-XCFUWCA %s

define void @test() {
; CHECK-XCFUWCA: .attribute 5, "rv32i2p1_xcfuwca1p0"
  ret void
}

