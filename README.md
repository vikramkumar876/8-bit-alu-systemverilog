# 8-bit ALU Design and Verification

## Project Overview
An 8-bit arithmetic logic unit (ALU) designed in SystemVerilog and verified using a self-checking testbench.

## Features
- 16 operations selected by a 4-bit opcode.
- Addition, subtraction, increment and decrement.
- Bitwise AND, OR, XOR and NOT.
- Logical shifts, arithmetic right shift and left and right rotations.
- Equality checks and signed and unsigned comparisons.
- Zero, Negative, Carry and Overflow flags.

## Design Specifications
- Inputs: Two 8-bit operands and a 4-bit opcode
- Outputs: An 8-bit result and four status flags
- Design type: Combinational logic with no clock or reset

## Tools Used
- Xilinx Vivado 2022.2
- SystemVerilog
- Verilator

## Repository Structure
| File | Description |
|---|---|
| [alu_8bit.sv](alu_8bit.sv) | Main RTL design |
| [tb_alu8.sv](tb_alu8.sv) | Self-checking testbench |
| [simulation_waveform.png](simulation_waveform.png) | Simulation screenshot |
| [elaborated_design.png](elaborated_design.png) | Vivado elaborated RTL design |

## Elaborated Design
The Vivado elaborated view shows the RTL structure of the 8-bit ALU.

![8-bit ALU elaborated design in Vivado](elaborated_design.png)

## Simulation
The testbench checks all 16 operations and four additional cases covering carry, borrow and signed overflow. All **20 test cases passed** in Verilator.

In Vivado, add both `.sv` files as **SystemVerilog** sources (RTL design and simulation testbench, respectively) and select `tb_alu8` as the simulation top.

![8-bit ALU simulation waveform](simulation_waveform.png)

## Future Improvements
- Add exhaustive testing for all operand and opcode combinations.
- Support variable shift amounts.
- Implement the ALU on an FPGA.

## Author
Vikram Kumar
