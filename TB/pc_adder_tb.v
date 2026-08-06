`timescale 1ns/1ps

module pc_adder_tb;

reg [31:0] pc;

wire [31:0] pc_plus4;

pc_adder uut(

    .pc(pc),
    .pc_plus4(pc_plus4)

);

initial begin

    pc = 32'd0;
    #10;

    pc = 32'd4;
    #10;

    pc = 32'd100;
    #10;

    pc = 32'd252;
    #10;

    $stop;

end

endmodule