`timescale 1ns / 1ps

// 전체 RV32I 명령어 테스트용 ROM (reset 직후 레지스터는 xN = N)
module instruction_mem(
    input  logic [31:0] instr_addr,
    output logic [31:0] instr
    );

    logic [31:0] instr_rom [0:63];

    initial begin
        // add x7,x5,x6     : R-type
        instr_rom[0] = 32'h0062_83b3;

        // sub x8,x5,x6     : R-type
        instr_rom[1] = 32'h4062_8433;

        // sll x9,x1,x31    : R-type  : SLL
        instr_rom[2] = 32'h01f0_94b3;

        // srl x10,x9,x4    : R-type  : SRL (0으로 채움)
        instr_rom[3] = 32'h0044_d533;

        // sra x11,x9,x4    : R-type  : SRA (부호 유지)
        instr_rom[4] = 32'h4044_d5b3;

        // slt x12,x8,x5    : R-type  : SLT (signed)
        instr_rom[5] = 32'h0054_2633;

        // sltu x13,x8,x5   : R-type  : SLTU (unsigned)
        instr_rom[6] = 32'h0054_36b3;

        // addi x14,x5,6    : I-type  : ADDI (R-type ADD와 같은 5+6)
        instr_rom[7] = 32'h0062_8713;

        // srai x15,x9,4    : I-type  : SRAI (funct7[5] 사용)
        instr_rom[8] = 32'h4044_d793;

        // srli x16,x9,4    : I-type  : SRLI
        instr_rom[9] = 32'h0044_d813;

        // sw x7,32(x0)     : S-type  : SW, M[32..35] = 0B 00 00 00
        instr_rom[10] = 32'h0270_2023;

        // lw x17,32(x0)    : Load    : LW, x17 = 0x0000000B
        instr_rom[11] = 32'h0200_2883;

        // sb x8,36(x0)     : S-type  : SB, M[36] = FF
        instr_rom[12] = 32'h0280_0223;

        // lb x18,36(x0)    : Load    : LB, 부호 확장 -> 0xFFFFFFFF
        instr_rom[13] = 32'h0240_0903;

        // lbu x19,36(x0)   : Load    : LBU, 제로 확장 -> 0x000000FF
        instr_rom[14] = 32'h0240_4983;

        // beq x7,x17,8     : B-type  : BEQ taken (x7 == x17) -> 다음 명령 건너뜀
        instr_rom[15] = 32'h0113_8463;

        // addi x20,x0,1    :   (건너뜀) x20 = 20 그대로
        instr_rom[16] = 32'h0010_0a13;

        // bne x7,x17,8     : B-type  : BNE not-taken (x7 == x17)
        instr_rom[17] = 32'h0113_9463;

        // addi x21,x0,2    :   (실행) x21 = 2
        instr_rom[18] = 32'h0020_0a93;

        // blt x8,x5,8      : B-type  : BLT taken (-1 < 5, signed) -> 건너뜀
        instr_rom[19] = 32'h0054_4463;

        // addi x22,x0,1    :   (건너뜀) x22 = 22 그대로
        instr_rom[20] = 32'h0010_0b13;

        // bltu x8,x5,8     : B-type  : BLTU not-taken (0xFFFFFFFF < 5 거짓)
        instr_rom[21] = 32'h0054_6463;

        // addi x23,x0,2    :   (실행) x23 = 2
        instr_rom[22] = 32'h0020_0b93;

        // lui x24,0x12345  : U-type  : LUI  x24 = 0x12345000
        instr_rom[23] = 32'h1234_5c37;

        // auipc x25,0x0    : U-type  : AUIPC x25 = PC(0x60) + 0
        instr_rom[24] = 32'h0000_0c97;

        // xor x26,x5,x6    : R-type  : XOR  x26 = 5 ^ 6 = 3
        instr_rom[25] = 32'h0062_cd33;

        // or x27,x5,x6     : R-type  : OR   x27 = 5 | 6 = 7
        instr_rom[26] = 32'h0062_edb3;

        // and x28,x5,x6    : R-type  : AND  x28 = 5 & 6 = 4
        instr_rom[27] = 32'h0062_fe33;

        // slti x29,x8,5    : I-type  : SLTI  x29 = (-1 < 5, signed) = 1
        instr_rom[28] = 32'h0054_2e93;

        // sltiu x30,x8,5   : I-type  : SLTIU x30 = (0xFFFFFFFF < 5, unsigned) = 0
        instr_rom[29] = 32'h0054_3f13;

        // xori x31,x5,15   : I-type  : XORI  x31 = 5 ^ 15 = 0xA
        instr_rom[30] = 32'h00f2_cf93;

        // ori x21,x5,16    : I-type  : ORI   x21 = 5 | 16 = 0x15
        instr_rom[31] = 32'h0102_ea93;

        // andi x23,x5,4    : I-type  : ANDI  x23 = 5 & 4 = 4
        instr_rom[32] = 32'h0042_fb93;

        // slli x6,x5,4     : I-type  : SLLI  x6 = 5 << 4 = 0x50
        instr_rom[33] = 32'h0042_9313;

        // sh x8,38(x0)     : S-type  : SH, M[38..39] = FF FF (하위 2바이트만 저장)
        instr_rom[34] = 32'h0280_1323;

        // lh x2,38(x0)     : Load    : LH,  x2 = 0xFFFFFFFF (부호 확장)
        instr_rom[35] = 32'h0260_1103;

        // lhu x3,38(x0)    : Load    : LHU, x3 = 0x0000FFFF (제로 확장)
        instr_rom[36] = 32'h0260_5183;

        // bge x8,x5,8      : B-type  : BGE not-taken (-1 >= 5 거짓, signed) -> 순차 진행
        instr_rom[37] = 32'h0054_5463;

        // bgeu x8,x5,8     : B-type  : BGEU taken (0xFFFFFFFF >= 5, unsigned) -> 다음 명령 건너뜀
        instr_rom[38] = 32'h0054_7463;

        // addi x22,x0,1    :   (건너뜀) x22 = 22 그대로
        instr_rom[39] = 32'h0010_0b13;

        // jal x1,8         : J-type  : JAL x1,8 -> x1 = PC+4 = 0xA4, 한 칸 건너뜀
        instr_rom[40] = 32'h0080_00ef;

        // addi x27,x0,1    :   (건너뜀) x27 = 27 그대로
        instr_rom[41] = 32'h0010_0d93;

        // jalr x17,x25,80  : I-type  : JALR x17,x25,80 -> x17 = PC+4 = 0xAC, x25(0x60)+80 = 0xB0으로 점프
        instr_rom[42] = 32'h050c_88e7;

        // addi x28,x0,1    :   (건너뜀) x28 = 28 그대로
        instr_rom[43] = 32'h0010_0e13;

        // jal x0,0         : J-type  : JAL x0,0 (자기 자신으로 점프 -> 프로그램 끝)
        instr_rom[44] = 32'h0000_006f;
    end

    assign instr = instr_rom[instr_addr[31:2]];

endmodule