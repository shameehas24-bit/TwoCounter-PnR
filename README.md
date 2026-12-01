Two Counter – RTL to GDSII Using Synopsys ICC2
Overview

This project demonstrates the RTL-to-GDSII implementation flow of a two-counter digital design using Synopsys EDA tools and the SAED32nm technology library.

The project covers RTL design, functional verification, logic synthesis, floorplanning, placement, Clock Tree Synthesis (CTS), routing, and post-route analysis.

Project Structure
text
Two-Counter-ICC2/
│
├── rtl/
│   └── two_counter.v
│
├── constraints/
│   └── two_counter.sdc
│
├── testbench/
│   └── two_counter_tb.v
│
├── scripts/
│   ├── synth.tcl
│   └── icc2_pnr.tcl
│
├── .gitignore
└── README.md

Tools and Technology
Synopsys Design Compiler: RTL synthesis
Synopsys IC Compiler II (ICC2): Physical design implementation
SAED32nm EDK: Standard-cell technology library
Verilog HDL: RTL design and functional verification
Tcl: EDA flow automation
Synopsys VCS: Functional and gate-level simulation
Design Flow

The project follows these implementation stages:

RTL design using Verilog HDL.
Functional verification using a Verilog testbench.
Timing constraint definition using SDC.
Logic synthesis using Design Compiler.
Floorplan initialization using ICC2.
Standard-cell placement and optimization.
Clock Tree Synthesis (CTS).
Routing and post-route optimization.
Timing analysis and physical design checks.
Generation of final implementation files.
Timing Constraints

The design uses an SDC constraint file located at:

constraints/two_counter.sdc

Current clock constraints:

Clock period: 10 ns
Clock waveform: 50% duty cycle
Clock uncertainty: 0.1 ns
Running the Flow
1. Configure the EDA Environment

Configure the local Synopsys tool installations and SAED32nm technology library.

Set the following environment variables according to your installation:

bash
export SAED32_ROOT="/path/to/SAED32_EDK"
export ICC2_HOME="/path/to/ICC2"

2. Run RTL Synthesis
bash
dc_shell -f scripts/synth.tcl

3. Run Physical Design

After successful synthesis and confirming the required input files and libraries:

bash
icc2_shell -f scripts/icc2_pnr.tcl

Expected Outputs

The implementation flow is configured to generate:

Synthesized Verilog netlist
Synthesis reports
Placement reports
Clock Tree Synthesis reports
Post-route timing reports
Final DEF
Final SDC
Final SDF
Final GDSII
Repository Notes
EDA installation paths are configured locally.
License-server information and credentials are intentionally excluded.
Proprietary technology libraries and PDK files are not included.
Generated reports, tool databases, and implementation outputs are excluded from version control.
Users must have authorized access to the required EDA tools and technology libraries.

Author

VLSI Physical Design Project

Focus Areas: RTL Design | Logic Synthesis | Static Timing Analysis | Floorplanning | Placement | CTS | Routing | RTL-to-GDSII
