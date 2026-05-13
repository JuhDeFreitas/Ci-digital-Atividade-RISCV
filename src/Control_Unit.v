// Retirada do RegDest
// Controle dos sinais de controle de acordo com a opera��o/tipo


module Control_Unit(

    input  [6:0] opcode,

    output reg RegWrite,
    output reg MemRead,
    output reg MemWrite,
    output reg MemtoReg,
    output reg ALUSrc,
    output reg Branch,
    output reg Jump,

    output reg [1:0] ALUOp
);

always @(*) begin
    RegWrite = 0;
    MemRead  = 0;
    MemWrite = 0;
    MemtoReg = 0;
    ALUSrc   = 0;
    Branch   = 0;
    Jump     = 0;
    ALUOp    = 2'b00;

    case(opcode)

        // R-Type
        // add, sub, and, or, xor, slt
        7'b0110011: begin
            RegWrite = 1;
            ALUSrc   = 0;
            ALUOp    = 2'b10;
        end

        // I-Type
        // addi, andi, ori, xori, slti
        7'b0010011: begin
            RegWrite = 1;
            ALUSrc   = 1;
            ALUOp    = 2'b10;
        end

        // LW
        7'b0000011: begin
            RegWrite = 1;
            MemRead  = 1;
            MemtoReg = 1;
            ALUSrc   = 1;
            ALUOp    = 2'b00;
        end


        // SW
        7'b0100011: begin
            MemWrite = 1;
            ALUSrc   = 1;
            ALUOp    = 2'b00;

        end

        // BEQ / BNE
        7'b1100011: begin
            Branch = 1;
            ALUOp  = 2'b01;
        end


        // JAL
        7'b1101111: begin
            RegWrite = 1;
            Jump     = 1;
        end

        // LUI
        7'b0110111: begin
            RegWrite = 1;
            ALUSrc   = 1;
        end
        default: begin

            RegWrite = 0;
            MemRead  = 0;
            MemWrite = 0;
            MemtoReg = 0;
            ALUSrc   = 0;
            Branch   = 0;
            Jump     = 0;
            ALUOp    = 2'b00;
        end
    endcase
end
endmodule