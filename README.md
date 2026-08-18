# 8-bit ALU Design and Synthesis using Verilog

## Overview

This project implements an 8-bit Arithmetic Logic Unit (ALU) using Verilog HDL. The design was simulated using Icarus Verilog, synthesized and optimized using Yosys, and verified using gate-level simulation and GTKWave.

## ALU Operations

| ALU Select | Operation | Description |
|------------|-----------|-------------|
| 000 | ADD | A + B |
| 001 | SUB | A - B |
| 010 | AND | A & B |
| 011 | OR | A \| B |
| 100 | XOR | A ^ B |
| 101 | NOT | ~A |
| 110 | SHL | A << 1 |
| 111 | SHR | A >> 1 |

## Tools Used

- Verilog HDL
- Icarus Verilog
- Yosys
- GTKWave
- Ubuntu Linux

## Design Flow

Verilog RTL
→ RTL Simulation
→ Yosys Synthesis
→ Logic Optimization
→ Technology Mapping
→ Gate-Level Netlist
→ Gate-Level Simulation
→ Functional Verification

## Simulation Results

The ALU was tested with:

- A = 15 (0x0F)
- B = 3 (0x03)

| Operation | Expected Result | Verified Result |
|-----------|-----------------|-----------------|
| ADD | 18 | 18 |
| SUB | 12 | 12 |
| AND | 3 | 3 |
| OR | 15 | 15 |
| XOR | 12 | 12 |
| NOT | 240 | 240 |
| SHL | 30 | 30 |
| SHR | 7 | 7 |

All operations produced the expected results.

## Yosys Synthesis

Before technology mapping, Yosys reported:

- Number of wires: 35
- Number of wire bits: 136
- Number of cells: 24

After optimization and technology mapping:

- Number of wires: 85
- Number of wire bits: 326
- Number of mapped cells: 274

The mapped cells consisted of:

- AND gates: 103
- OR gates: 104
- XOR gates: 30
- NOT gates: 28
- MUX gates: 9

## Verification

The synthesized gate-level netlist was simulated using the same testbench. The gate-level simulation produced the same results as the original RTL simulation for all eight ALU operations.

Therefore, the synthesized design was functionally verified.

## Files

- `alu.v` – ALU RTL design
- `alu_tb.v` – Verilog testbench
- `alu_optimized.v` – optimized netlist
- `alu_gatelevel.v` – gate-level netlist
- `alu.vcd` – simulation waveform
- `alu_sim` – RTL simulation executable
- `alu_opt_sim` – optimized simulation executable
- `gate_sim` – gate-level simulation executable

## Conclusion

An 8-bit ALU was successfully designed, simulated, synthesized, optimized, technology-mapped, and verified at the gate level using an open-source EDA flow on Ubuntu Linux.
