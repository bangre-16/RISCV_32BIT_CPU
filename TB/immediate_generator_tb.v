`timescale 1ns/1ps

module immediate_generator_tb;

reg [31:0] instruction;

wire [31:0] immediate;

immediate_generator uut(

    .instruction(instruction),
    .immediate(immediate)

);

initial begin

    // I-Type (ADDI x1,x0,5)
    instruction = 32'h00500093;
    #10;

    // S-Type (SW)
    instruction = 32'h00302023;
    #10;

    // B-Type (BEQ)
    instruction = 32'h00208463;
    #10;

    // U-Type (LUI)
    instruction = 32'h123450B7;
    #10;

    // J-Type (JAL)
    instruction = 32'h008000EF;
    #10;

    $stop;

end

endmodule