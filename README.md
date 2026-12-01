TwoCounter-PnR

RTL-to-GDSII Physical Design Implementation | Synopsys ICC2 | SAED32nm

A digital VLSI physical design project demonstrating the implementation of a two-counter design using Verilog HDL and Synopsys EDA tools.

Overview

This repository contains the RTL design, functional testbench, timing constraints, and automation scripts for the synthesis and physical design implementation of a two-counter circuit.

The project explores the digital ASIC implementation flow, from RTL design to physical design analysis.

Design Flow
text
RTL Design (Verilog)
        |
        v
Functional Verification
        |
        v
Logic Synthesis
        |
        v
Floorplanning
        |
        v
Placement Optimization
        |
        v
Clock Tree Synthesis
        |
        v
Routing
        |
        v
Post-Route Optimization
        |
        v
Static Timing Analysis

Tools and Technologies
Verilog HDL
Synopsys VCS
Synopsys Design Compiler
Synopsys IC Compiler II (ICC2)
SAED32nm Technology Library
Tcl Scripting
Synopsys Design Constraints (SDC)
Repository Structure
text
TwoCounter-PnR/
│
├── rtl/
│   └── two_counter.v
│
├── testbench/
│   └── two_counter_tb.v
│
├── constraints/
│   └── two_counter.sdc
│
├── scripts/
│   ├── synth.tcl
│   └── icc2_pnr.tcl
│
├── .gitignore
└── README.md

Design Constraints
Parameter	Specification
Design	Two Counter
Clock	clk
Clock Period	10 ns
Clock Frequency	100 MHz
Clock Uncertainty	0.1 ns
Technology	SAED32nm
Cell Library	RVT
Implementation Scripts

Synthesis

The Design Compiler script is located at:

scripts/synth.tcl

Physical Design

The ICC2 implementation script is located at:

scripts/icc2_pnr.tcl

Timing Constraints

The SDC file is located at:

constraints/two_counter.sdc

Running the Flow

Configure the Synopsys EDA environment and SAED32nm technology library paths before execution.

Run RTL simulation:

bash
vcs -full64 -sverilog rtl/two_counter.v testbench/two_counter_tb.v -o simv
./simv


Run synthesis:

bash
dc_shell -f scripts/synth.tcl


Run physical design:

bash
icc2_shell -f scripts/icc2_pnr.tcl


Note: The scripts require appropriate local configuration, installed Synopsys tools, valid licenses, and authorized access to the technology library.

Technology Library

The project uses the SAED32nm educational standard-cell library with Regular Threshold Voltage (RVT) cells.

Technology files and proprietary libraries are not included in this repository.

Project Scope
RTL development and functional verification
Logic synthesis and technology mapping
Floorplan creation
Standard-cell placement
Clock tree synthesis
Signal routing
Timing analysis
Physical design optimization
Disclaimer

This repository is intended for educational and learning purposes.

Synopsys tools and SAED32nm technology files are subject to their respective licensing agreements. Users must obtain authorized access to these resources independently.

Focus Areas: RTL Design | Logic Synthesis | Physical Design | Static Timing Analysis | ASIC Implementation
