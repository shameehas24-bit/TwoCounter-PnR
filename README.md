TwoCounter-PnR
RTL-to-GDSII Implementation Using Synopsys ICC2 | SAED32nm

A complete digital VLSI physical design project demonstrating the RTL-to-GDSII implementation flow of a two-counter design using Synopsys EDA tools and the SAED32nm technology library.

Project Overview

This project implements and verifies a two-counter digital design, followed by logic synthesis and physical design implementation.

The project demonstrates key stages of the VLSI design flow, including:

RTL Design using Verilog HDL
Functional Verification using a Verilog Testbench
Timing Constraint Definition using SDC
Logic Synthesis using Synopsys Design Compiler
Floorplanning using Synopsys IC Compiler II (ICC2)
Standard Cell Placement and Optimization
Clock Tree Synthesis (CTS)
Routing and Post-Route Optimization
Static Timing Analysis (STA)
Physical Design Verification and Reporting

The primary objective is to understand and demonstrate the complete RTL-to-GDSII implementation methodology.

Tools & Technologies
Tool / Technology	Application
Verilog HDL	RTL Design
Synopsys VCS	Functional Simulation
Synopsys Design Compiler	Logic Synthesis
Synopsys IC Compiler II	Physical Design
SAED32nm EDK	Standard Cell Technology Library
Tcl	EDA Flow Automation
SDC	Timing Constraints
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

Design Specifications

The project uses a two-counter RTL design implemented in Verilog.

Timing Constraints

The design is constrained using the Synopsys Design Constraints (SDC) format.

Parameter	Value
Clock Name	clk
Clock Period	10 ns
Clock Frequency	100 MHz
Clock Duty Cycle	50%
Clock Uncertainty	0.1 ns

Constraint file:

constraints/two_counter.sdc

Implementation Flow

The project follows a conventional digital VLSI implementation flow.

text
       RTL Design
           │
           ▼
   Functional Verification
           │
           ▼
     Logic Synthesis
           │
           ▼
       Floorplanning
           │
           ▼
    Placement Optimization
           │
           ▼
  Clock Tree Synthesis (CTS)
           │
           ▼
         Routing
           │
           ▼
   Post-Route Optimization
           │
           ▼
    Static Timing Analysis
           │
           ▼
   Physical Design Reports
           │
           ▼
       GDSII Output

Running the Project
1. Configure the EDA Environment

Install and configure the required Synopsys tools and SAED32nm technology library.

Set the environment variables according to your local installation:

bash
export SAED32_ROOT="/path/to/SAED32_EDK"
export ICC2_HOME="/path/to/ICC2"


Make sure the required tool licenses and technology libraries are available.

2. RTL Simulation

Run functional simulation using Synopsys VCS.

bash
vcs -full64 -sverilog \
    rtl/two_counter.v \
    testbench/two_counter_tb.v \
    -o simv

./simv

3. Logic Synthesis

Run Synopsys Design Compiler:

bash
dc_shell -f scripts/synth.tcl


The synthesis flow generates the mapped netlist and synthesis reports.

4. Physical Design Implementation

After successful synthesis and configuration of the required input files, libraries, and constraints, run:

bash
icc2_shell -f scripts/icc2_pnr.tcl


The ICC2 script automates the physical design implementation stages.

Expected Outputs

The implementation flow is configured to generate outputs such as:

Synthesized Verilog Netlist
Synthesis Reports
Floorplan Data
Placement Reports
Clock Tree Synthesis Reports
Routing Reports
Post-Route Timing Reports
Final DEF
Final SDC
Final SDF
GDSII Layout Database

Actual outputs depend on successful execution of the configured EDA flow.

Technology Library

This project uses the SAED32nm educational technology library.

Technology: 32nm
Cell Type: Standard Cells
Threshold Voltage: RVT (Regular Vt)

The proprietary technology files and libraries are not included in this repository.

Users must obtain authorized access to the required technology library and EDA tools.

Repository Notes
EDA installation paths are configured locally.
License-server details and credentials are intentionally excluded.
Proprietary technology libraries and PDK files are not included.
Generated tool databases and temporary files are excluded from version control.
Users must configure their own EDA environment before running the scripts.
Author

VLSI Physical Design Project

Focus Areas:

RTL Design | Logic Synthesis | Static Timing Analysis | Floorplanning | Placement | CTS | Routing | RTL-to-GDSII

This project is intended for educational purposes and practical exploration of digital VLSI physical design methodologies.
