; RUN: clang --target=riscv32 --print-supported-extensions | FileCheck --check-prefix CHECK %s

; CHECK: xcfuwca{{.*}}1.0 'XCFUWCA' (XCFU0Multilane Extension)

