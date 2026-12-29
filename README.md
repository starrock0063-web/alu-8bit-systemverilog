# Parameterized 8-Bit ALU (SystemVerilog)

A parameterized RTL Arithmetic Logic Unit (ALU) implemented in SystemVerilog and verified with Icarus Verilog and GTKWave.

## Features
- Parameterized data width (`WIDTH = 8` by default)
- Operations (`op[2:0]`):
  - `3'b000`: Addition (`a + b`)
  - `3'b001`: Subtraction (`a - b`)
  - `3'b010`: Bitwise AND (`a & b`)
  - `3'b011`: Bitwise OR (`a | b`)
  - `3'b100`: Bitwise XOR (`a ^ b`)
  - `3'b101`: Logical Left Shift (`a << 1`)
  - `3'b110`: Logical Right Shift (`a >> 1`)
  - `3'b111`: Arithmetic Right Shift (`$signed(a) >>> 1`)
- Status Flags: `zero`, `carry`, `negative`, `overflow`
- Self-checking testbench (`alu_tb.sv`) with automated PASS/FAIL reporting and VCD waveform dump

## Project Files
- `alu.sv` — ALU RTL design
- `alu_tb.sv` — Self-checking SystemVerilog testbench
- `README.md` — Project documentation

## Simulation & Waveform Viewing (Windows / Icarus Verilog)
```bat
iverilog -g2012 -o alu_sim.out alu.sv alu_tb.sv
vvp alu_sim.out
gtkwave alu.vcd