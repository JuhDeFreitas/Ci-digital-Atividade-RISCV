/*

	File name    : 
	LastEditors  : H
	LastEditTime : 2021-10-29 19:33:47
	Last Version : 1.0
	Description  : 
	
	----------------------------------------------------------------------------------------
	
	Author       : H
	Date         : 2021-10-29 19:33:45
	FilePath     : \MIPS_Single_Cycle\ALU_Control_Unit.v
	Copyright 2021 H, All Rights Reserved. 

*/
`timescale 1ns/1ps
module ALU_Control_Unit(
    // System Clock

    // User Interface
    input       [2:0]   funct3,
    input 			[6:0]   funct7,
    input       [1:0]   ALUOp,
    output  reg [3:0]   ALUControl
);

    always @(*) begin
        case (ALUOp)

	    // LOAD/STORE
            2'b00: 
		ALUControl = 4'b0000;
            
	    // BRANCH
            2'b01:
            	ALUControl = 4'b0001; // SUB

            // R-TYPE / I-TYPE
            2'b10: begin

            	case(funct3)
                	// ADD / SUB / ADDI
                	3'b000: begin

                    	// SUB
                    	if(funct7 == 7'b0100000)
                        	ALUControl = 4'b0001;
                    	// ADD
                    	else
                        	ALUControl = 4'b0000;
                	end

                	// AND / ANDI
                	3'b111:
                    		ALUControl = 4'b0010;

                	// OR / ORI
                	3'b110:
                    		ALUControl = 4'b0011;

                	// XOR / XORI
                	3'b100:
                    		ALUControl = 4'b0101;

                	// SLT / SLTI
                	3'b010:
                    		ALUControl = 4'b0100;

               		 default:
                    	ALUControl = 4'b0000;
            	endcase
        	end

        default:
            ALUControl = 4'b0000;
        endcase
    end
endmodule