`timescale 1ns/1ps

module tb_Reg_File;

    reg         clk;
    reg [4:0]   A1, A2, A3;
    reg         RegWrite;
    reg [31:0]  WD3;

    wire [31:0] RD1;
    wire [31:0] RD2;

    // DUT
    Reg_File uut (
        .clk(clk),
        .A1(A1),
        .A2(A2),
        .A3(A3),
        .RegWrite(RegWrite),
        .WD3(WD3),
        .RD2(RD2),
        .RD1(RD1)
    );

    // Clock 10ns
    always #5 clk = ~clk;

    // Task para escrever registrador
    task write_reg(input [4:0] addr, input [31:0] data);
    begin
        @(negedge clk);
        A3 = addr;
        WD3 = data;
        RegWrite = 1;

        @(posedge clk); // escrita acontece aqui

        RegWrite = 0;
    end
    endtask

    // Task para leitura
    task read_regs(input [4:0] r1, input [4:0] r2);
    begin
        A1 = r1;
        A2 = r2;
        #1; // estabiliza leitura combinacional

        $display("READ -> A1=%0d RD1=%h | A2=%0d RD2=%h",
                 r1, RD1, r2, RD2);
    end
    endtask

    initial begin
        $display("===== TESTBENCH REG FILE =====");

        clk = 0;
        RegWrite = 0;
        A1 = 0;
        A2 = 0;
        A3 = 0;
        WD3 = 0;

        // espera inicial
        #10;

        // --------------------------------------------------
        // Escreve valores em registradores
        // --------------------------------------------------

        write_reg(1, 32'hAAAA0001);
        write_reg(2, 32'hBBBB0002);
        write_reg(3, 32'hCCCC0003);
        write_reg(4, 32'hDDDD0004);

        // --------------------------------------------------
        // Testa leitura
        // --------------------------------------------------

        read_regs(1, 2);
        read_regs(3, 4);
        read_regs(0, 1); // x0 deve ser sempre 0

        // --------------------------------------------------
        // Overwrite registro
        // --------------------------------------------------

        write_reg(2, 32'h12345678);
        read_regs(2, 3);

        // --------------------------------------------------
        // Teste RegWrite desligado (não deve alterar)
        // --------------------------------------------------

        @(negedge clk);
        A3 = 5;
        WD3 = 32'hFFFFFFFF;
        RegWrite = 0;

        @(posedge clk);

        read_regs(5, 2);

        $display("===== FIM DO TESTE =====");
        $stop;
    end

endmodule