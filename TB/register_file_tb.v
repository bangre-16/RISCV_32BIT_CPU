`timescale 1ns/1ps

module register_file_tb;

    reg clk;
    reg reg_write;

    reg [4:0] rs1_addr;
    reg [4:0] rs2_addr;
    reg [4:0] rd_addr;

    reg [31:0] rd_data;

    wire [31:0] rs1_data;
    wire [31:0] rs2_data;

    register_file uut(

        .clk(clk),
        .reg_write(reg_write),

        .rs1_addr(rs1_addr),
        .rs2_addr(rs2_addr),
        .rd_addr(rd_addr),

        .rd_data(rd_data),

        .rs1_data(rs1_data),
        .rs2_data(rs2_data)

    );

    // Clock
    initial
    begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Test
    initial
    begin

        reg_write = 1;

        // Write x1 = 100
        rd_addr = 5'd1;
        rd_data = 32'd100;
        #10;

        // Write x2 = 200
        rd_addr = 5'd2;
        rd_data = 32'd200;
        #10;

        // Read x1 and x2
        reg_write = 0;

        rs1_addr = 5'd1;
        rs2_addr = 5'd2;
        #10;

        // Try writing x0 (should remain zero)
        reg_write = 1;
        rd_addr = 5'd0;
        rd_data = 32'd999;
        #10;

        rs1_addr = 5'd0;
        #10;

        $stop;

    end

endmodule