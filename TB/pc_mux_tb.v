`timescale 1ns/1ps

module pc_mux_tb;

reg BranchTaken;
reg [31:0] pc_plus4;
reg [31:0] branch_address;

wire [31:0] next_pc;

pc_mux uut(

    .BranchTaken(BranchTaken),
    .pc_plus4(pc_plus4),
    .branch_address(branch_address),
    .next_pc(next_pc)

);

initial begin

    pc_plus4       = 32'd104;
    branch_address = 32'd200;

    // Sequential Execution
    BranchTaken = 0;
    #10;

    // Branch Taken
    BranchTaken = 1;
    #10;

    $stop;

end

endmodule