//============================================================
// Module Name : PC Selection MUX
// Project     : 32-bit RISC-V Processor
// Description : Selects next PC for Sequential, Branch or Jump
//============================================================

module pc_mux(

    input  wire        BranchTaken,
    input  wire        Jump,

    input  wire [31:0] pc_plus4,
    input  wire [31:0] branch_address,

    output wire [31:0] next_pc

);

//------------------------------------------------------------
// Next PC Selection
//------------------------------------------------------------

assign next_pc =
        (Jump)        ? branch_address :
        (BranchTaken) ? branch_address :
                        pc_plus4;

endmodule