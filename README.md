
# 💻 Single-Cycle RISC-V RV32I Processor

**Verilog HDL | Intel Quartus Prime | e-Yantra 2026**

## 📖 About the Project

This project was part of the e-Yantra competition, where we were provided with a basic Single-Cycle RISC-V CPU (boilerplate) that already supported a few instructions.

Our task was to understand the existing processor design, study how different instructions were executed, and extend its functionality by adding support for additional instructions from the RV32I instruction set.

This involved modifying the existing Verilog modules and working with instruction decoding, control logic, ALU operations and the processor datapath.

## 🎯 What I Worked On

- Studied the provided CPU architecture and existing Verilog code.
- Understood the working of the instruction decoder and control unit.
- Added support for additional RV32I instructions.
- Modified instruction decoding and control logic.
- Worked on ALU operations and datapath integration.
- Extended the functionality of the existing processor.

## ⚙️ Instruction Categories

The project involved extending instruction support across the following categories:

| Type | Function |
|---|---|
| R-Type | Register-based arithmetic and logical operations |
| I-Type | Immediate-based operations |
| Load | Reading data from memory |
| Store | Writing data to memory |
| Branch | Conditional branching |

*The exact instructions implemented depend on the final Verilog modules.*

## 🏗️ Basic Processor Architecture

A single-cycle processor generally consists of these major components:

1. **Program Counter (PC):** Holds the address of the current instruction.
2. **Instruction Decoder:** Identifies the instruction and its fields.
3. **Control Unit:** Generates the required control signals.
4. **Register File:** Stores and provides operand values.
5. **ALU:** Performs arithmetic and logical operations.
6. **Immediate Generator:** Extracts immediate values from instructions.
7. **Memory:** Handles load and store operations.
8. **Datapath:** Connects all the components for instruction execution.

## 🔄 How I Approached the Project

1. Started by understanding the provided CPU boilerplate.
2. Studied the existing supported instructions.
3. Analyzed the changes required to implement additional instructions.
4. Modified the necessary Verilog modules.
5. Integrated the new instruction logic with the existing processor.
6. Checked the functionality using the available development and testing setup.

## 🛠️ Tools & Technologies

- Verilog HDL
- Intel Quartus Prime
- RISC-V RV32I
- Digital Logic Design
- Computer Architecture
- RTL Design

## 📂 Project Structure

```text
RISC-V-Processor/
│
├── src/
│   └── Verilog source modules
│
├── testbench/
│   └── Simulation files
│
└── README.md
```

## 🌱 Future Improvements

- Add support for more RV32I instructions.
- Develop individual testbenches for different instructions.
- Perform detailed simulation and waveform analysis.
- Explore FPGA implementation and testing.

## 👨‍💻 About

**Udit Sethi**  
National Institute of Technology, Rourkela

Developed as part of the e-Yantra competition.

