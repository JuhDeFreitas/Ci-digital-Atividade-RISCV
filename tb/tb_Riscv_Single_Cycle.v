`timescale 1ns/1ps

module tb_riscv_instructions_3;

    reg clk;
    reg rst_n;

    integer i;

    // DUT
    riscv_single_cycle_top uut (
        .clk(clk),
        .rst_n(rst_n)
    );

    // Clock 10ns
    always #5 clk = ~clk;

    // task para carregar instrução (byte-addressed memory)
    task load_instr(input integer idx, input [31:0] instr);
    begin
        uut.u_instr_mem.memory[idx*4 + 0] = instr[7:0];
        uut.u_instr_mem.memory[idx*4 + 1] = instr[15:8];
        uut.u_instr_mem.memory[idx*4 + 2] = instr[23:16];
        uut.u_instr_mem.memory[idx*4 + 3] = instr[31:24];
    end
    endtask

    initial begin
        $display("===== RISC-V SINGLE CYCLE TEST =====");

        clk = 0;
        rst_n = 0;

        // reset
        #10;
        rst_n = 1;

        // --------------------------------------------------
        // limpa memória de instruções
        // --------------------------------------------------
        for (i = 0; i < 72; i = i + 1)
            uut.u_instr_mem.memory[i] = 8'h00;

        // --------------------------------------------------
        // CARREGAMENTO DAS INSTRUÇÕES
        // --------------------------------------------------

        load_instr(0,  32'h02100093);
        load_instr(1,  32'h01F00113);
        load_instr(2,  32'h002081B3);
        load_instr(3,  32'h40208233);
        load_instr(4,  32'h0020F2B3);
        load_instr(5,  32'h0020E333);
        load_instr(6,  32'h0020C3B3);
        load_instr(7,  32'h00112433);
        load_instr(8,  32'h06302A23);
        load_instr(9,  32'h07402483);
        load_instr(10, 32'h00348463);
        load_instr(11, 32'h00000513);
        load_instr(12, 32'h00100513);
        load_instr(13, 32'h008005EF);
        load_instr(14, 32'h06300613);
        load_instr(15, 32'h07400693);

        // --------------------------------------------------
        // EXECUÇÃO
        // --------------------------------------------------

        #200;

        // --------------------------------------------------
        // MONITORAMENTO FINAL
        // --------------------------------------------------

        $display("PC final = %h", uut.pc);
        $display("Instr    = %h", uut.instruction);
        $display("ALU res  = %h", uut.alu_result);

        $display("Reg[1]   = %h", uut.u_regfile.ROM[1]);
        $display("Reg[2]   = %h", uut.u_regfile.ROM[2]);
        $display("Reg[10]  = %h", uut.u_regfile.ROM[10]);

        $display("===== FIM =====");
        $stop;
    end

endmodule