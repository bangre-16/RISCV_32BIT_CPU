<div align="center">



\# 🚀 32-bit Single-Cycle RISC-V Processor



\### Verilog HDL • RV32I ISA • ModelSim • Intel Quartus Prime



!\[Verilog](https://img.shields.io/badge/Verilog-HDL-red?style=for-the-badge\&logo=verilog)

!\[RISC-V](https://img.shields.io/badge/RISC--V-RV32I-blue?style=for-the-badge)

!\[ModelSim](https://img.shields.io/badge/Simulation-ModelSim-success?style=for-the-badge)

!\[Quartus](https://img.shields.io/badge/Synthesis-Quartus\_Prime-orange?style=for-the-badge)

!\[FPGA](https://img.shields.io/badge/Target-Cyclone\_IV\_E-green?style=for-the-badge)

!\[License](https://img.shields.io/badge/License-MIT-purple?style=for-the-badge)



\*\*A complete RTL implementation of a 32-bit Single-Cycle RISC-V Processor supporting the RV32I instruction subset, functionally verified using ModelSim and synthesized using Intel Quartus Prime.\*\*



</div>



\---



\# 📖 Project Overview



This project presents the design and implementation of a \*\*32-bit Single-Cycle RISC-V Processor\*\* based on the \*\*RV32I Instruction Set Architecture (ISA)\*\* using \*\*Verilog HDL\*\*.



The processor performs instruction fetch, decode, execute, memory access, and write-back operations within a \*\*single clock cycle\*\*, providing a simple and efficient CPU architecture for learning computer organization and digital design.



The complete processor was:



\- ✔ Designed using Verilog HDL

\- ✔ Functionally verified in ModelSim

\- ✔ Synthesized using Intel Quartus Prime Lite Edition

\- ✔ Implemented for an Intel Cyclone IV E FPGA

\- ✔ Verified through five progressive development phases



\---



\# ✨ Key Features



\- 32-bit Single-Cycle Processor

\- RV32I Instruction Set Support

\- Modular RTL Architecture

\- Separate Control Unit and ALU Control

\- Register File with 32 General Purpose Registers

\- Arithmetic Logic Unit (ALU)

\- Immediate Generator

\- Program Counter (PC)

\- Instruction Memory

\- Data Memory

\- Branch Decision Logic

\- Jump (JAL) Support

\- Load and Store Instructions

\- Functional Verification using ModelSim

\- FPGA Synthesis using Intel Quartus Prime

\- RTL Viewer

\- Technology Map Viewer

\- Chip Planner Implementation



\---



\# 🛠 Development Tools



| Tool | Purpose |

|------|---------|

| Verilog HDL | RTL Design |

| ModelSim | Functional Simulation |

| Intel Quartus Prime Lite Edition | FPGA Synthesis |

| Intel Cyclone IV E FPGA | Target Device |

| Git \& GitHub | Version Control |



\---



\# 📌 Supported RV32I Instructions



| Category | Instructions |

|----------|--------------|

| Arithmetic | ADD, SUB, ADDI |

| Logical | AND, OR, XOR |

| Comparison | SLT |

| Memory | LW, SW |

| Branch | BEQ |

| Jump | JAL |



\---



\# 🏗 CPU Architecture



The processor consists of the following RTL modules:



\- Program Counter (PC)

\- PC Adder

\- Branch Adder

\- PC Selection Multiplexer

\- Instruction Memory

\- Control Unit

\- Immediate Generator

\- Register File

\- ALU Control

\- ALU Source Multiplexer

\- Arithmetic Logic Unit (ALU)

\- Branch Decision Unit

\- Data Memory

\- Write Back Multiplexer



\---



\# 📂 Project Structure



```text

RISCV\_32BIT\_CPU/

│

├── RTL/

│   ├── alu.v

│   ├── alu\_control.v

│   ├── alu\_src\_mux.v

│   ├── branch\_adder.v

│   ├── branch\_decision.v

│   ├── control\_unit.v

│   ├── cpu\_top.v

│   ├── data\_memory.v

│   ├── immediate\_generator.v

│   ├── instruction\_memory.v

│   ├── pc.v

│   ├── pc\_adder.v

│   ├── pc\_mux.v

│   ├── register\_file.v

│   └── writeback\_mux.v

│

├── TB/

│   ├── alu\_tb.v

│   ├── alu\_control\_tb.v

│   ├── alu\_src\_mux\_tb.v

│   ├── branch\_adder\_tb.v

│   ├── branch\_decision\_tb.v

│   ├── control\_unit\_tb.v

│   ├── cpu\_top\_tb.v

│   ├── data\_memory\_tb.v

│   ├── immediate\_generator\_tb.v

│   ├── instruction\_memory\_tb.v

│   ├── pc\_tb.v

│   ├── pc\_adder\_tb.v

│   ├── pc\_mux\_tb.v

│   ├── register\_file\_tb.v

│   └── writeback\_mux\_tb.v

│

├── Assembly/

│   ├── program.S

│   └── program.o

│

├── Results/

│   ├── Phase1\_Basic\_CPU/

│   ├── Phase2\_ALU\_Verification/

│   ├── Phase3\_BEQ\_Verification/

│   ├── Phase4\_JAL\_Verification/

│   ├── Phase5\_Final\_CPU\_Verification/

│   └── Quartus\_Results/

│

├── Block Diagram/

│

├── Synthesis/

│

├── README.md

├── LICENSE

└── .gitignore

```



\---



\# 🧩 High-Level Datapath



```text

&#x20;                +-----------------------+

&#x20;                |    Program Counter    |

&#x20;                +-----------+-----------+

&#x20;                            |

&#x20;                            v

&#x20;                +-----------------------+

&#x20;                |  Instruction Memory   |

&#x20;                +-----------+-----------+

&#x20;                            |

&#x20;                +-----------v-----------+

&#x20;                |    Control Unit       |

&#x20;                +-----------+-----------+

&#x20;                            |

&#x20;        +-------------------+-------------------+

&#x20;        |                                       |

&#x20;        v                                       v

+-------------------+                 +----------------------+

|   Register File   |                 | Immediate Generator  |

+---------+---------+                 +----------+-----------+

&#x20;         |                                       |

&#x20;         +----------------+----------------------+

&#x20;                          |

&#x20;                          v

&#x20;                  +---------------+

&#x20;                  |      ALU      |

&#x20;                  +-------+-------+

&#x20;                          |

&#x20;              +-----------+------------+

&#x20;              |                        |

&#x20;              v                        v

&#x20;     +----------------+       +----------------+

&#x20;     | Data Memory    |       | Branch Logic   |

&#x20;     +--------+-------+       +-------+--------+

&#x20;              |                       |

&#x20;              +-----------+-----------+

&#x20;                          |

&#x20;                          v

&#x20;                   Write Back MUX

&#x20;                          |

&#x20;                          v

&#x20;                   Register File

```



\---



> \*\*Status:\*\* ✅ Design Completed • ✅ Functional Verification Completed • ✅ FPGA Synthesis Completed



\---



\# 🧪 Functional Verification



The processor was verified incrementally through five development phases using \*\*ModelSim\*\*.



| Phase | Description | Status |

|-------|-------------|--------|

| Phase 1 | Basic CPU Verification | ✅ Passed |

| Phase 2 | ALU Operations Verification | ✅ Passed |

| Phase 3 | Branch (BEQ) Verification | ✅ Passed |

| Phase 4 | Jump (JAL) Verification | ✅ Passed |

| Phase 5 | Complete CPU Verification | ✅ Passed |



\---



\# ⚙️ Quartus Prime Synthesis



The RTL design was synthesized using \*\*Intel Quartus Prime Lite Edition\*\* targeting an \*\*Intel Cyclone IV E FPGA\*\*.



\### Synthesis Outputs



\- RTL Viewer

\- Technology Map Viewer

\- Chip Planner

\- Successful Compilation



\---



\# 📊 Project Results



| Verification | Status |

|--------------|--------|

| RTL Design | ✅ Completed |

| Functional Simulation | ✅ Passed |

| ALU Verification | ✅ Passed |

| Branch Verification | ✅ Passed |

| Jump Verification | ✅ Passed |

| Memory Operations | ✅ Passed |

| FPGA Synthesis | ✅ Successful |

| RTL Viewer | ✅ Generated |

| Technology Map | ✅ Generated |

| Chip Planner | ✅ Generated |



\---



\# 🚀 Getting Started



\## Prerequisites



\- Intel Quartus Prime Lite Edition

\- ModelSim

\- Git



\---



\## Clone Repository



```bash

git clone https://github.com/your-username/RISCV\_32BIT\_CPU.git

cd RISCV\_32BIT\_CPU

```



\---



\## Run Simulation



1\. Open ModelSim.

2\. Compile all RTL and testbench files.

3\. Run the desired testbench.

4\. Observe the waveform and transcript.



\---



\## Synthesize the Design



1\. Open the project in Intel Quartus Prime.

2\. Select the target FPGA device (Cyclone IV E).

3\. Start Compilation.

4\. View the RTL Viewer, Technology Map Viewer, and Chip Planner.



\---



\# 📈 Future Improvements



\- Five-stage pipelined RISC-V processor

\- Hazard Detection Unit

\- Data Forwarding Unit

\- Branch Prediction

\- Instruction \& Data Cache

\- CSR Instruction Support

\- RV32M Extension (Multiply/Divide)

\- UART Interface

\- AXI/AHB Bus Interface



\---



\# 📚 References



\- RISC-V Unprivileged ISA Specification

\- Intel Quartus Prime Lite Edition Documentation

\- ModelSim User Guide

\- Computer Organization and Design – Patterson \& Hennessy



\---



\# 👨‍💻 Author



Darshan N S



Bachelor of Engineering (B.E.) – Electrical and Electronics Engineering (EEE)



Dayananda Sagar Academy of Technology and Management (DSATM), Bengaluru

