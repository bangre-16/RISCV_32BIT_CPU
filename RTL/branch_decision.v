//============================================================
// Module Name : Branch Decision Unit
// Description : Decides whether a branch should be taken
//============================================================

module branch_decision(

    input  wire Branch,
    input  wire Zero,

    output wire BranchTaken

);

assign BranchTaken = Branch & Zero;

endmodule