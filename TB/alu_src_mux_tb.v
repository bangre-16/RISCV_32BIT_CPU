`timescale 1ns/1ps

module alu_src_mux_tb;

reg ALUSrc;
reg [31:0] rs2_data;
reg [31:0] immediate;

wire [31:0] operand_b;

alu_src_mux uut(

    .ALUSrc(ALUSrc),
    .rs2_data(rs2_data),
    .immediate(immediate),
    .operand_b(operand_b)

);

initial begin

    rs2_data  = 32'd100;
    immediate = 32'd5;

    // Select Register
    ALUSrc = 0;
    #10;

    // Select Immediate
    ALUSrc = 1;
    #10;

    $stop;

end

endmodule