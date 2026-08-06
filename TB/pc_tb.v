`timescale 1ns/1ps

//============================================================
// Module Name : pc_tb
// Project     : 32-bit RISC-V Processor
// Description : Testbench for Program Counter
//============================================================

module pc_tb;

    // Inputs
    reg clk;
    reg reset;
    reg [31:0] next_pc;

    // Output
    wire [31:0] pc;

    // Instantiate the Program Counter
    pc uut (
        .clk(clk),
        .reset(reset),
        .next_pc(next_pc),
        .pc(pc)
    );

    // Clock Generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;   // 10 ns clock period
    end

    // Test Sequence
    initial begin

        // Initialize inputs
        reset = 1;
        next_pc = 32'd0;

        // Hold reset for one clock cycle
        #10;
        reset = 0;

        // Apply test values
        #10 next_pc = 32'd4;
        #10 next_pc = 32'd8;
        #10 next_pc = 32'd12;
        #10 next_pc = 32'd16;
        #10 next_pc = 32'd20;

        // Stop simulation
        #20;
        $stop;

    end

endmodule