# FPGA Stopwatch Design in VHDL

A digital stopwatch developed as a team-based ECE coursework project at JIIT, Noida. It measures time from 00.00 to 99.99 seconds using a four-digit seven-segment display.

## Features
- Start, stop, resume and reset
- 100 MHz system clock
- 10 ms timing resolution
- Four-digit display multiplexing
- Automatic counter rollover
- Behavioral simulation in Vivado

## Technologies
VHDL | FPGA | Xilinx Vivado | Digital Logic | RTL Design

## Project Files
- [VHDL Source Code](stopwatch_4digit.vhd)
- [Simulation Testbench](stopwatch_4digit_tb.vhd)
- [RTL Schematic](schematic.pdf)

## Simulation Waveform
![Vivado simulation](vivado-waveform.jpg)

## Verification
The original design was simulated in Vivado. The reconstructed source also passed six behavioral checks in GHDL. Physical FPGA board validation remains future work.

## My Contribution
This was a twelve-member team project. My contribution was the VHDL testbench clock generation, producing a 100 MHz simulated clock with a 10 ns period. Other design blocks were contributed by teammates.

## Concepts Learned
Synchronous counters, clock division, seven-segment decoding, display multiplexing and testbench verification.
