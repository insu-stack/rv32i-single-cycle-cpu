# RV32I Single Cycle CPU (SystemVerilog)

RV32I Single Cycle CPU를 SystemVerilog로 설계하고, 명령어 타입별 검증과 C 프로그램 실행 검증을 수행한 개인 프로젝트입니다.

## Architecture
PC, Instruction Memory, Control Unit, Register File, Imm Extend, ALU, Data Memory, write-back mux로 구성된 단일 사이클 데이터패스입니다. 명령어 메모리와 데이터 메모리는 분리되어 있습니다.

## Verification
| 구분 | 내용 |
|---|---|
| 타입별 검증 (type-test) | R / I / S / Load / B / U 타입의 제어 신호와 데이터 경로를 시나리오별 기대값과 파형으로 확인 |
| C 프로그램 검증 (c-program) | 루프 + 함수 호출(JAL/JALR) + 스택 + LUI 프로그램을 실행, 최종 메모리 값 a=0xA, sum=0x37, lui=0x12345678 일치 |

## Findings
- 모든 명령어가 한 클럭에 끝나므로, 클럭 주기는 가장 긴 경로(lw)에 맞춰집니다.
- 한 사이클에 명령어와 데이터를 모두 접근해야 해서 메모리를 둘로 나눠야 합니다.

## My Role
개인 프로젝트로 CPU 설계, 타입별 검증, C 프로그램 실행 검증, 발표 자료 작성을 직접 수행했습니다.

## Structure
```
c-program/   C 프로그램 실행 검증 (rtl, tb, makefile)
type-test/   명령어 타입별 검증 (rtl, tb, makefile)
docs/        발표 자료 (PDF)
```

## Environment
Synopsys VCS + Verdi (각 폴더에서 make 실행)

## Docs
발표 자료(파형 · 시나리오 · 결과 포함): [docs/RV32I_Single_Cycle.pdf](docs/RV32I_Single_Cycle.pdf)
