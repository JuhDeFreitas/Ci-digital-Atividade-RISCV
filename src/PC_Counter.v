`timescale 1ns/1ps
module PC_Counter(
    input clk,
    input rst_n,
    input [31:0] next_pc,
    output reg [31:0] PC
);

always @(posedge clk or negedge rst_n) begin
    if (!rst_n)
        PC <= 32'b0;
    else
        PC <= next_pc;
end

endmodule