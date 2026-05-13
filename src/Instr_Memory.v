`timescale 1ns/1ps

module Instr_Memory(
    input  [31:0] A,
    output [31:0] RD
);

    reg [7:0] memory [0:71];

    initial begin
        $readmemh("program.mem", memory);
    end

    // RISC-V (little-endian)
    assign RD = {memory[A+3],
                 memory[A+2],
                 memory[A+1],
                 memory[A]};
endmodule