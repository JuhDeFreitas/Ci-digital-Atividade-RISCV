`timescale 1ns/1ps

module tb_Control_Unit;

    reg  [6:0] opcode;

    wire RegWrite;
    wire MemRead;
    wire MemWrite;
    wire MemtoReg;
    wire ALUSrc;
    wire Branch;
    wire Jump;
    wire [1:0] ALUOp;

    // Instancia o DUT (Device Under Test)
    Control_Unit uut (
        .opcode(opcode),
        .RegWrite(RegWrite),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .MemtoReg(MemtoReg),
        .ALUSrc(ALUSrc),
        .Branch(Branch),
        .Jump(Jump),
        .ALUOp(ALUOp)
    );

    // Task para mostrar resultados
    task print_outputs;
    begin
        $display("--------------------------------------------------");
        $display("opcode   = %b", opcode);
        $display("RegWrite = %b | MemRead = %b | MemWrite = %b", RegWrite, MemRead, MemWrite);
        $display("MemtoReg = %b | ALUSrc  = %b | Branch   = %b | Jump = %b", 
                  MemtoReg, ALUSrc, Branch, Jump);
        $display("ALUOp    = %b", ALUOp);
        $display("--------------------------------------------------\n");
    end
    endtask

    initial begin

        $display("===== TESTBENCH CONTROL UNIT =====");

        // RESET / default
        opcode = 7'b0000000; #10;
        print_outputs();

        // R-Type (add, sub, and, or, xor, slt)
        opcode = 7'b0110011; #10;
        print_outputs();

        // I-Type (addi, andi, ori, xori, slti)
        opcode = 7'b0010011; #10;
        print_outputs();

        // LW
        opcode = 7'b0000011; #10;
        print_outputs();

        // SW
        opcode = 7'b0100011; #10;
        print_outputs();

        // BEQ / BNE
        opcode = 7'b1100011; #10;
        print_outputs();

        // JAL
        opcode = 7'b1101111; #10;
        print_outputs();

        // LUI
        opcode = 7'b0110111; #10;
        print_outputs();

        // Opcode inválido (teste default)
        opcode = 7'b1111111; #10;
        print_outputs();

        $display("===== FIM DO TESTE =====");
        $stop;
    end

endmodule