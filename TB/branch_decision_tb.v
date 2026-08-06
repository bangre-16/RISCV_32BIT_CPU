`timescale 1ns/1ps

module branch_decision_tb;

reg Branch;
reg Zero;

wire BranchTaken;

branch_decision uut(

    .Branch(Branch),
    .Zero(Zero),
    .BranchTaken(BranchTaken)

);

initial begin

    // No branch
    Branch = 0;
    Zero = 0;
    #10;

    // Branch signal only
    Branch = 1;
    Zero = 0;
    #10;

    // Zero only
    Branch = 0;
    Zero = 1;
    #10;

    // Branch Taken
    Branch = 1;
    Zero = 1;
    #10;

    $stop;

end

endmodule