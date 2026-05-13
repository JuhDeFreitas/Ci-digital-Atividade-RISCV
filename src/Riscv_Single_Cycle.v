`timescale 1ns/1ps

module riscv_single_cycle_top(

    input clk,
    input rst_n
);

    // =========================================================
    // PC
    // =========================================================

    wire [31:0] pc;
    wire [31:0] pc_plus4;

    assign pc_plus4 = pc + 32'd4;

    // =========================================================
    // INSTRUCTION MEMORY
    // =========================================================

    wire [31:0] instruction;

    Instr_Memory u_instr_mem(
        .A  (pc),
        .RD (instruction)
    );

    // =========================================================
    // FIELDS
    // =========================================================

    wire [6:0] opcode  = instruction[6:0];
    wire [4:0] rd      = instruction[11:7];
    wire [2:0] funct3  = instruction[14:12];
    wire [4:0] rs1     = instruction[19:15];
    wire [4:0] rs2     = instruction[24:20];
    wire [6:0] funct7  = instruction[31:25];

    // =========================================================
    // CONTROL UNIT
    // =========================================================

    wire reg_write;
    wire mem_read;
    wire mem_write;
    wire mem_to_reg;
    wire alu_src;
    wire branch;
    wire jump;
    wire [1:0] alu_op;

    Control_Unit u_control(
        .opcode    (opcode),
        .RegWrite  (reg_write),
        .MemRead   (mem_read),
        .MemWrite  (mem_write),
        .MemtoReg  (mem_to_reg),
        .ALUSrc    (alu_src),
        .Branch    (branch),
        .Jump      (jump),
        .ALUOp     (alu_op)
    );

    // =========================================================
    // REGISTER FILE
    // =========================================================

    wire [31:0] rd1;
    wire [31:0] rd2;
    wire [31:0] write_data;

    Reg_File u_regfile(
        .clk      (clk),
        .A1       (rs1),
        .A2       (rs2),
        .A3       (rd),
        .WD3      (write_data),
        .RegWrite (reg_write),
        .RD1      (rd1),
        .RD2      (rd2)
    );

    // =========================================================
    // IMMEDIATE GENERATOR
    // =========================================================

    wire [31:0] imm_ext;

    immediate_generator u_imm_gen(
        .instr   (instruction),
        .imm_out (imm_ext)
    );

    // =========================================================
    // ALU INPUT MUX
    // =========================================================

    wire [31:0] alu_src_b;

    assign alu_src_b = (alu_src) ? imm_ext : rd2;

    // =========================================================
    // ALU CONTROL
    // =========================================================

    wire [3:0] alu_ctrl;

    ALU_Control_Unit u_alu_control(
        .ALUOp       (alu_op),
        .funct3      (funct3),
        .funct7      (funct7),
        .ALUControl  (alu_ctrl)
    );

    // =========================================================
    // ALU
    // =========================================================

    wire [31:0] alu_result;
    wire zero;

    ALU u_alu(
        .A          (rd1),
        .B          (alu_src_b),
        .ALUControl (alu_ctrl),
        .Result     (alu_result),
        .Zero       (zero)
    );

    // =========================================================
    // DATA MEMORY
    // =========================================================

    wire [31:0] mem_data;

    Data_Memory u_data_mem(
        .clk   (clk),
        .rst_n (rst_n),
        .A     (alu_result),
        .WD    (rd2),
        .WE    (mem_write),
        .RD    (mem_data)
    );

    // =========================================================
    // WRITE BACK
    // =========================================================

    assign write_data = (mem_to_reg) ? mem_data : alu_result;

    // =========================================================
    // BRANCH LOGIC
    // =========================================================

    wire branch_taken = branch & zero;

    // =========================================================
    // NEXT PC LOGIC (corrigido)
    // =========================================================

    wire [31:0] branch_target;
    wire [31:0] jump_target;

    assign branch_target = pc + imm_ext;
    assign jump_target   = pc + imm_ext;

    wire [31:0] next_pc;

    assign next_pc =
            (jump)         ? jump_target   :
            (branch_taken) ? branch_target :
                             pc_plus4;

    // =========================================================
    // PC REGISTER
    // =========================================================

    PC_Counter u_pc(
        .clk     (clk),
        .rst_n   (rst_n),
        .next_pc (next_pc),
        .PC      (pc)
    );

endmodule