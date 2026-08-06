//============================================================
// Module Name : ALU Source MUX
// Project     : 32-bit Single Cycle RISC-V Processor
// Description : Selects ALU Operand B
//============================================================

module alu_src_mux(

    input  wire        ALUSrc,
    input  wire [31:0] rs2_data,
    input  wire [31:0] immediate,

    output wire [31:0] operand_b

);

assign operand_b = (ALUSrc) ? immediate : rs2_data;

endmodule