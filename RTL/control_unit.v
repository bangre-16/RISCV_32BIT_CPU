//============================================================
// Module Name : Control Unit
// Project     : 32-bit RISC-V Processor
// Description : Main Control Unit for RV32I
//============================================================

module control_unit(

    input  wire [6:0] opcode,

    output reg RegWrite,
    output reg ALUSrc,
    output reg MemRead,
    output reg MemWrite,
    output reg MemToReg,
    output reg Branch,
    output reg Jump,
    output reg [1:0] ALUOp

);

always @(*) begin

    // Default values
    RegWrite = 0;
    ALUSrc   = 0;
    MemRead  = 0;
    MemWrite = 0;
    MemToReg = 0;
    Branch   = 0;
    Jump     = 0;
    ALUOp    = 2'b00;

    case(opcode)

        // R-Type
        7'b0110011:
        begin
            RegWrite = 1;
            ALUSrc   = 0;
            ALUOp    = 2'b10;
        end

        // I-Type (ADDI)
        7'b0010011:
        begin
            RegWrite = 1;
            ALUSrc   = 1;
            ALUOp    = 2'b10;
        end

        // Load (LW)
        7'b0000011:
        begin
            RegWrite = 1;
            ALUSrc   = 1;
            MemRead  = 1;
            MemToReg = 1;
            ALUOp    = 2'b00;
        end

        // Store (SW)
        7'b0100011:
        begin
            ALUSrc   = 1;
            MemWrite = 1;
            ALUOp    = 2'b00;
        end

        // Branch (BEQ)
        7'b1100011:
        begin
            Branch = 1;
            ALUOp  = 2'b01;
        end

        // Jump (JAL)
        7'b1101111:
        begin
            RegWrite = 1;
            Jump     = 1;
        end

        default:
        begin
            // Defaults already assigned
        end

    endcase

end

endmodule