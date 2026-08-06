//============================================================
// Module Name : Instruction Memory
// Project     : 32-bit RISC-V Processor
// Description : Final Integrated CPU Verification Program
//============================================================

module instruction_memory (

    input  wire [31:0] addr,
    output wire [31:0] instruction

);

    // 256 x 32-bit instruction memory
    reg [31:0] memory [0:255];

    integer i;

    initial begin

        // Initialize all memory with NOP
        for(i = 0; i < 256; i = i + 1)
            memory[i] = 32'h00000013;

        //====================================================
        // Phase 5 : Final CPU Verification Program
        //====================================================

        // x1 = 5
        memory[0]  = 32'h00500093;   // addi x1,x0,5

        // x2 = 10
        memory[1]  = 32'h00A00113;   // addi x2,x0,10

        // x3 = x1 + x2 = 15
        memory[2]  = 32'h002081B3;   // add x3,x1,x2

        // x4 = x2 - x1 = 5
        memory[3]  = 32'h40110233;   // sub x4,x2,x1

        // x5 = x1 & x2 = 0
        memory[4]  = 32'h0020F2B3;   // and x5,x1,x2

        // x6 = x1 | x2 = 15
        memory[5]  = 32'h0020E333;   // or x6,x1,x2

        // x7 = x1 ^ x2 = 15
        memory[6]  = 32'h0020C3B3;   // xor x7,x1,x2

        // x8 = (x1 < x2) = 1
        memory[7]  = 32'h0020A433;   // slt x8,x1,x2

        // Branch should be taken
        memory[8]  = 32'h00108463;   // beq x1,x1,label

        // Should be skipped
        memory[9]  = 32'h06400493;   // addi x9,x0,100

        // label:
        // x9 = 20
        memory[10] = 32'h01400493;   // addi x9,x0,20

        // Jump to next_label
        memory[11] = 32'h0080056F;   // jal x10,next_label

        // Should be skipped
        memory[12] = 32'h03200593;   // addi x11,x0,50

        // next_label:

        // Store x9 to Memory[0]
        memory[13] = 32'h00902023;   // sw x9,0(x0)

        // Load Memory[0] to x12
        memory[14] = 32'h00002603;   // lw x12,0(x0)

    end

    assign instruction = memory[addr[31:2]];

endmodule