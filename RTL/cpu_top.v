//============================================================
// Module Name : cpu_top
// Description : Top Level CPU
//============================================================

module cpu_top(

    input wire clk,
    input wire reset,

    // Debug outputs for Quartus
    output wire [31:0] pc_out,
    output wire [31:0] alu_out

);

//============================================================
// Internal Signals
//============================================================

// Program Counter
wire [31:0] pc;
wire [31:0] next_pc;
wire [31:0] pc_plus4;

// Instruction
wire [31:0] instruction;

// Register File
wire [31:0] rs1_data;
wire [31:0] rs2_data;
wire [31:0] writeback_data;

// Immediate
wire [31:0] immediate;

// ALU
wire [31:0] alu_result;
wire        zero;
wire [3:0]  alu_control;

// Data Memory
wire [31:0] memory_data;

// Control Signals
wire RegWrite;
wire ALUSrc;
wire MemRead;
wire MemWrite;
wire MemToReg;
wire Branch;
wire Jump;
wire [1:0] ALUOp;

// Additional Datapath Signals
wire [31:0] alu_operand_b;
wire [31:0] branch_address;
wire        BranchTaken;

//============================================================
// Module Instantiations
//============================================================

//------------------------------------------------------------
// Program Counter
//------------------------------------------------------------
pc PC(

    .clk(clk),
    .reset(reset),
    .next_pc(next_pc),
    .pc(pc)

);

//------------------------------------------------------------
// PC + 4 Adder
//------------------------------------------------------------
pc_adder PC_ADDER(

    .pc(pc),
    .pc_plus4(pc_plus4)

);

//------------------------------------------------------------
// Branch Adder
//------------------------------------------------------------
branch_adder BRANCH_ADDR(

    .pc(pc),
    .immediate(immediate),
    .branch_address(branch_address)

);

//------------------------------------------------------------
// Instruction Memory
//------------------------------------------------------------
instruction_memory IM(

    .addr(pc),
    .instruction(instruction)

);

//------------------------------------------------------------
// Control Unit
//------------------------------------------------------------
control_unit CU(

    .opcode(instruction[6:0]),

    .RegWrite(RegWrite),
    .ALUSrc(ALUSrc),
    .MemRead(MemRead),
    .MemWrite(MemWrite),
    .MemToReg(MemToReg),
    .Branch(Branch),
    .Jump(Jump),
    .ALUOp(ALUOp)

);

//------------------------------------------------------------
// Immediate Generator
//------------------------------------------------------------
immediate_generator IMM(

    .instruction(instruction),
    .immediate(immediate)

);

//------------------------------------------------------------
// Register File
//------------------------------------------------------------
register_file RF(

    .clk(clk),
    .reg_write(RegWrite),

    .rs1_addr(instruction[19:15]),
    .rs2_addr(instruction[24:20]),
    .rd_addr(instruction[11:7]),

    .rd_data(writeback_data),

    .rs1_data(rs1_data),
    .rs2_data(rs2_data)

);

//------------------------------------------------------------
// ALU Control
//------------------------------------------------------------
alu_control ALUCTRL(

    .ALUOp(ALUOp),
    .funct3(instruction[14:12]),
    .funct7(instruction[31:25]),

    .alu_control(alu_control)

);

//------------------------------------------------------------
// ALU Source MUX
//------------------------------------------------------------
alu_src_mux ALU_SRC(

    .ALUSrc(ALUSrc),
    .rs2_data(rs2_data),
    .immediate(immediate),
    .operand_b(alu_operand_b)

);

//------------------------------------------------------------
// ALU
//------------------------------------------------------------
alu ALU(

    .operand_a(rs1_data),
    .operand_b(alu_operand_b),

    .alu_control(alu_control),

    .result(alu_result),
    .zero(zero)

);

//------------------------------------------------------------
// Branch Decision
//------------------------------------------------------------
branch_decision BRANCH_CTRL(

    .Branch(Branch),
    .Zero(zero),
    .BranchTaken(BranchTaken)

);

//------------------------------------------------------------
// Data Memory
//------------------------------------------------------------
data_memory DM(

    .clk(clk),

    .MemRead(MemRead),
    .MemWrite(MemWrite),

    .address(alu_result),
    .write_data(rs2_data),

    .read_data(memory_data)

);

//------------------------------------------------------------
// Write Back MUX (UPDATED)
//------------------------------------------------------------
writeback_mux WBMUX(

    .MemToReg(MemToReg),
    .Jump(Jump),

    .alu_result(alu_result),
    .memory_data(memory_data),
    .pc_plus4(pc_plus4),

    .writeback_data(writeback_data)

);

//------------------------------------------------------------
// PC Selection MUX (UPDATED)
//------------------------------------------------------------
pc_mux NEXT_PC(

    .BranchTaken(BranchTaken),
    .Jump(Jump),

    .pc_plus4(pc_plus4),
    .branch_address(branch_address),

    .next_pc(next_pc)

);

//------------------------------------------------------------
// Debug Outputs for Quartus
//------------------------------------------------------------
assign pc_out  = pc;
assign alu_out = alu_result;

endmodule