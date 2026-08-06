`timescale 1ns/1ps

module cpu_top_tb;

reg clk;
reg reset;

//============================================================
// Instantiate CPU
//============================================================

cpu_top uut (
    .clk(clk),
    .reset(reset)
);

//============================================================
// Clock Generation
//============================================================

always #5 clk = ~clk;

//============================================================
// Test Sequence
//============================================================

initial begin

    clk   = 0;
    reset = 1;

    #10;
    reset = 0;

    // Execute complete program
    #250;

    $display("\n========================================");
    $display("    RISC-V CPU FINAL Verification");
    $display("========================================");

    // ADDI
    if (uut.RF.registers[1] == 32'd5)
        $display("PASS : x1 (ADDI) = %0d", uut.RF.registers[1]);
    else
        $display("FAIL : x1 = %0d", uut.RF.registers[1]);

    if (uut.RF.registers[2] == 32'd10)
        $display("PASS : x2 (ADDI) = %0d", uut.RF.registers[2]);
    else
        $display("FAIL : x2 = %0d", uut.RF.registers[2]);

    // ADD
    if (uut.RF.registers[3] == 32'd15)
        $display("PASS : x3 (ADD) = %0d", uut.RF.registers[3]);
    else
        $display("FAIL : x3 = %0d", uut.RF.registers[3]);

    // SUB
    if (uut.RF.registers[4] == 32'd5)
        $display("PASS : x4 (SUB) = %0d", uut.RF.registers[4]);
    else
        $display("FAIL : x4 = %0d", uut.RF.registers[4]);

    // AND
    if (uut.RF.registers[5] == 32'd0)
        $display("PASS : x5 (AND) = %0d", uut.RF.registers[5]);
    else
        $display("FAIL : x5 = %0d", uut.RF.registers[5]);

    // OR
    if (uut.RF.registers[6] == 32'd15)
        $display("PASS : x6 (OR) = %0d", uut.RF.registers[6]);
    else
        $display("FAIL : x6 = %0d", uut.RF.registers[6]);

    // XOR
    if (uut.RF.registers[7] == 32'd15)
        $display("PASS : x7 (XOR) = %0d", uut.RF.registers[7]);
    else
        $display("FAIL : x7 = %0d", uut.RF.registers[7]);

    // SLT
    if (uut.RF.registers[8] == 32'd1)
        $display("PASS : x8 (SLT) = %0d", uut.RF.registers[8]);
    else
        $display("FAIL : x8 = %0d", uut.RF.registers[8]);

    // BEQ
    if (uut.RF.registers[9] == 32'd20)
        $display("PASS : BEQ Executed, x9 = %0d", uut.RF.registers[9]);
    else
        $display("FAIL : BEQ Failed, x9 = %0d", uut.RF.registers[9]);

    // JAL
    if (uut.RF.registers[10] == 32'd48)
        $display("PASS : x10 (JAL Return Address) = %0d", uut.RF.registers[10]);
    else
        $display("FAIL : x10 = %0d", uut.RF.registers[10]);

    // JAL skip verification
    if (uut.RF.registers[11] == 32'd0)
        $display("PASS : x11 Skipped = %0d", uut.RF.registers[11]);
    else
        $display("FAIL : x11 = %0d", uut.RF.registers[11]);

    // LW
    if (uut.RF.registers[12] == 32'd20)
        $display("PASS : x12 (LW) = %0d", uut.RF.registers[12]);
    else
        $display("FAIL : x12 = %0d", uut.RF.registers[12]);

    // Memory
    if (uut.DM.memory[0] == 32'd20)
        $display("PASS : Memory[0] = %0d", uut.DM.memory[0]);
    else
        $display("FAIL : Memory[0] = %0d", uut.DM.memory[0]);

    $display("========================================");
    $display("Phase 5 Final CPU Verification Completed");
    $display("========================================\n");

    $stop;

end

endmodule