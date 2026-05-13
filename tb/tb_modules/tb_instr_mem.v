`timescale 1ns/1ps

module tb_Instr_Memory;

    reg  [31:0] A;
    wire [31:0] RD;

    Instr_Memory uut (
        .A(A),
        .RD(RD)
    );

    integer i;

    // função para carregar 32-bit em 4 bytes (little-endian)
    task load_instr(input integer idx, input [31:0] instr);
    begin
        uut.memory[idx*4 + 0] = instr[7:0];
        uut.memory[idx*4 + 1] = instr[15:8];
        uut.memory[idx*4 + 2] = instr[23:16];
        uut.memory[idx*4 + 3] = instr[31:24];
    end
    endtask

    task show;
    begin
        #1;
        $display("A = %0d | RD = 0x%h", A, RD);
    end
    endtask

    initial begin
        $display("===== MANUAL INSTRUCTION MEMORY TEST =====");

        // limpa memória
        for (i = 0; i < 72; i = i + 1)
            uut.memory[i] = 8'h00;

        // --------------------------------------------------
        // Carregamento manual das instruções
        // --------------------------------------------------

        load_instr(0, 32'h02100093);
        load_instr(1, 32'h01F00113);
        load_instr(2, 32'h002081B3);
        load_instr(3, 32'h40208233);
        load_instr(4, 32'h0020F2B3);
        load_instr(5, 32'h0020E333);
        load_instr(6, 32'h0020C3B3);
        load_instr(7, 32'h00112433);
        load_instr(8, 32'h06302A23);
        load_instr(9, 32'h07402483);
        load_instr(10,32'h00348463);
        load_instr(11,32'h00000513);
        load_instr(12,32'h00100513);
        load_instr(13,32'h008005EF);
        load_instr(14,32'h06300613);
        load_instr(15,32'h07400693);

        // --------------------------------------------------
        // Leitura sequencial (fetch simulation)
        // --------------------------------------------------

        A = 0;   show();
        A = 4;   show();
        A = 8;   show();
        A = 12;  show();
        A = 16;  show();
        A = 20;  show();
        A = 24;  show();
        A = 28;  show();
        A = 32;  show();
        A = 36;  show();
        A = 40;  show();
        A = 44;  show();
        A = 48;  show();
        A = 52;  show();
        A = 56;  show();
        A = 60;  show();

        $display("===== END =====");
        $stop;
    end

endmodule