`timescale 1ns/1ps

module writeback_mux_tb;

reg MemToReg;
reg [31:0] alu_result;
reg [31:0] memory_data;

wire [31:0] writeback_data;

writeback_mux uut(

    .MemToReg(MemToReg),
    .alu_result(alu_result),
    .memory_data(memory_data),
    .writeback_data(writeback_data)

);

initial begin

    alu_result  = 32'd100;
    memory_data = 32'd200;

    // Select ALU
    MemToReg = 0;
    #10;

    // Select Memory
    MemToReg = 1;
    #10;

    $stop;

end

endmodule