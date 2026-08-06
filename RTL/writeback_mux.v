//============================================================
// Module Name : Write Back MUX
// Project     : 32-bit RISC-V Processor
// Description : Selects ALU result, Memory data or PC+4
//============================================================

module writeback_mux(

    input  wire        MemToReg,
    input  wire        Jump,

    input  wire [31:0] alu_result,
    input  wire [31:0] memory_data,
    input  wire [31:0] pc_plus4,

    output wire [31:0] writeback_data

);

//------------------------------------------------------------
// Write Back Selection
//------------------------------------------------------------

assign writeback_data =
        (Jump)     ? pc_plus4 :
        (MemToReg) ? memory_data :
                     alu_result;

endmodule