//============================================================
// Module Name : Data Memory
// Project     : 32-bit RISC-V Processor
// Description : 256 x 32-bit Data Memory
//============================================================

module data_memory(

    input wire clk,

    input wire MemRead,
    input wire MemWrite,

    input wire [31:0] address,
    input wire [31:0] write_data,

    output wire [31:0] read_data

);

reg [31:0] memory [0:255];
integer i;

//============================================================
// Initialize Memory
//============================================================

initial begin
    for(i = 0; i < 256; i = i + 1)
        memory[i] = 32'd0;
end

//============================================================
// Synchronous Write
//============================================================

always @(posedge clk)
begin
    if(MemWrite)
        memory[address[31:2]] <= write_data;
end

//============================================================
// Asynchronous Read
//============================================================

assign read_data = (MemRead) ? memory[address[31:2]] : 32'd0;

endmodule