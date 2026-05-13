/*

	File name    : 
	LastEditors  : H
	LastEditTime : 2021-10-28 16:44:49
	Last Version : 1.0
	Description  : 
	
	----------------------------------------------------------------------------------------
	
	Author       : H
	Date         : 2021-10-28 16:44:48
	FilePath     : \MIPS_Single\ALU.v
	Copyright 2021 H, All Rights Reserved. 

*/
`timescale 1ns/1ps
module ALU(
    // System Clock

    // User Interface
    input       [31:0]  A,
    input       [31:0]  B,
    input       [3:0]   ALUControl,
    output  reg [31:0]  Result,
    output              Zero
);

    always @(*) begin
        case (ALUControl)
            // ADD
        4'b0000:
            Result = A + B;

        // SUB
        4'b0001:
            Result = A - B;

        // AND
        4'b0010:
            Result = A & B;

        // OR
        4'b0011:
            Result = A | B;

        // SLT
        4'b0100:
            Result = ($signed(A) < $signed(B)) ? 32'b1 : 32'b0;

        // XOR
        4'b0101:
            Result = A ^ B;

        default:
            Result = 32'b0;
        endcase
    end

    assign Zero = (Result == 32'b0);

endmodule