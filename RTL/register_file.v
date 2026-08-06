//============================================================
// Module Name : Register File
// Description : 32 x 32-bit Register File
//============================================================

module register_file(

    input wire clk,
    input wire reg_write,

    input wire [4:0] rs1_addr,
    input wire [4:0] rs2_addr,
    input wire [4:0] rd_addr,

    input wire [31:0] rd_data,

    output wire [31:0] rs1_data,
    output wire [31:0] rs2_data

);

    reg [31:0] registers [0:31];

    integer i;

    //========================================================
    // Initialize Registers
    //========================================================
    initial begin
        for(i = 0; i < 32; i = i + 1)
            registers[i] = 32'd0;
    end

    //========================================================
    // Asynchronous Read
    //========================================================
    assign rs1_data = (rs1_addr == 0) ? 32'd0 : registers[rs1_addr];
    assign rs2_data = (rs2_addr == 0) ? 32'd0 : registers[rs2_addr];

    //========================================================
    // Synchronous Write
    //========================================================
    always @(posedge clk) begin

        if(reg_write && (rd_addr != 0))
            registers[rd_addr] <= rd_data;

        // x0 is always zero in RISC-V
        registers[0] <= 32'd0;

    end

endmodule