`timescale 1ns/1ps

module branch_adder_tb;

reg [31:0] pc;
reg [31:0] immediate;

wire [31:0] branch_address;

branch_adder uut(

    .pc(pc),
    .immediate(immediate),
    .branch_address(branch_address)

);

initial begin

    // Test Case 1
    pc = 32'd100;
    immediate = 32'd20;
    #10;

    // Test Case 2
    pc = 32'd200;
    immediate = 32'd40;
    #10;

    // Test Case 3
    pc = 32'd400;
    immediate = -32'd16;
    #10;

    $stop;

end

endmodule