`timescale 1ns/1ps

module data_memory_tb;

reg clk;

reg MemRead;
reg MemWrite;

reg [31:0] address;
reg [31:0] write_data;

wire [31:0] read_data;

data_memory uut(

    .clk(clk),

    .MemRead(MemRead),
    .MemWrite(MemWrite),

    .address(address),
    .write_data(write_data),

    .read_data(read_data)

);

// Clock
initial
begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test Sequence
initial
begin

    // Initialize
    MemRead  = 0;
    MemWrite = 0;
    address  = 0;
    write_data = 0;

    // Write 100 to Address 0
    #10;
    MemWrite = 1;
    address = 0;
    write_data = 100;

    #10;
    MemWrite = 0;

    // Read Address 0
    MemRead = 1;

    #10;

    // Write 200 to Address 4
    MemRead = 0;
    MemWrite = 1;
    address = 4;
    write_data = 200;

    #10;

    MemWrite = 0;

    // Read Address 4
    MemRead = 1;

    #10;

    $stop;

end

endmodule