`timescale 1ns/1ps

module alu_tb;

reg [31:0] operand_a;
reg [31:0] operand_b;
reg [3:0] alu_control;

wire [31:0] result;
wire zero;

alu uut(

    .operand_a(operand_a),
    .operand_b(operand_b),
    .alu_control(alu_control),

    .result(result),
    .zero(zero)

);

initial begin

    // ADD
    operand_a = 20;
    operand_b = 10;
    alu_control = 4'b0000;
    #10;

    // SUB
    alu_control = 4'b0001;
    #10;

    // AND
    alu_control = 4'b0010;
    #10;

    // OR
    alu_control = 4'b0011;
    #10;

    // XOR
    alu_control = 4'b0100;
    #10;

    // SLT
    operand_a = 5;
    operand_b = 10;
    alu_control = 4'b0101;
    #10;

    // SLL
    operand_a = 4;
    operand_b = 2;
    alu_control = 4'b0110;
    #10;

    // SRL
    operand_a = 32;
    operand_b = 2;
    alu_control = 4'b0111;
    #10;

    // SRA
    operand_a = -16;
    operand_b = 2;
    alu_control = 4'b1000;
    #10;

    $stop;

end

endmodule