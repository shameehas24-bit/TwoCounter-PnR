
# TwoCounter-PnR

### RTL-to-GDSII Physical Design Implementation | Synopsys ICC2 | SAED32nm

A digital VLSI physical design project demonstrating the implementation of a **Two Counter design** using Verilog HDL and Synopsys EDA tools.

---

## Overview

This repository contains the RTL design, functional testbench, timing constraints, and automation scripts required for the synthesis and physical design implementation of a two-counter circuit.

The project explores the digital ASIC implementation flow, covering the stages from RTL development and functional verification to physical design implementation and timing analysis.

## Design Flow

The project follows a standard RTL-to-GDSII physical design flow:

```text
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
    Static Timing Analysis (STA)
                |
                v
          GDSII Output
```

## Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| Verilog HDL | RTL design |
| Synopsys VCS | Functional verification and simulation |
| Synopsys Design Compiler | Logic synthesis |
| Synopsys IC Compiler II (ICC2) | Physical design implementation |
| SAED32nm Technology Library | Standard-cell technology library |
| Tcl Scripting | Flow automation |
| Synopsys Design Constraints (SDC) | Timing constraint definition |

## Repository Structure

```text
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
```

## Design Constraints

| Parameter | Specification |
|---|---|
| Design | Two Counter |
| Clock Signal | `clk` |
| Clock Period | 10 ns |
| Clock Frequency | 100 MHz |
| Clock Uncertainty | 0.1 ns |
| Technology Node | SAED32nm |
| Cell Library | RVT (Regular Threshold Voltage) |

## Implementation Scripts

### 1. Logic Synthesis

The Design Compiler synthesis script is located at:

```text
scripts/synth.tcl
```

This script performs logic synthesis and technology mapping of the RTL design using the SAED32nm standard-cell library.

### 2. Physical Design

The ICC2 physical design script is located at:

```text
scripts/icc2_pnr.tcl
```

This script automates the physical implementation stages, including:

- Floorplan creation
- Standard-cell placement
- Placement optimization
- Clock Tree Synthesis (CTS)
- Signal routing
- Post-route optimization
- Timing analysis

### 3. Timing Constraints

The Synopsys Design Constraints (SDC) file is located at:

```text
constraints/two_counter.sdc
```

It defines the clock and other timing requirements used during synthesis and physical design implementation.

## Running the Flow

Before executing the scripts, configure the Synopsys EDA environment and SAED32nm technology library paths.

### 1. RTL Simulation

Run functional simulation using Synopsys VCS:

```bash
vcs -full64 -sverilog rtl/two_counter.v testbench/two_counter_tb.v -o simv

./simv
```

### 2. Logic Synthesis

Run the Design Compiler synthesis script:

```bash
dc_shell -f scripts/synth.tcl
```

### 3. Physical Design Implementation

Run the ICC2 physical design script:

```bash
icc2_shell -f scripts/icc2_pnr.tcl
```

> **Note:** The scripts require appropriate local configuration, installed Synopsys tools, valid software licenses, and authorized access to the SAED32nm technology library.

## Technology Library

This project uses the **SAED32nm educational standard-cell library** with Regular Threshold Voltage (RVT) cells.

The technology library provides the standard-cell models and technology information required for synthesis and physical design implementation.

Technology files and proprietary library files are not included in this repository due to licensing restrictions.

## Project Scope

The project covers the following aspects of digital ASIC implementation:

- RTL development using Verilog HDL
- Functional verification through testbench simulation
- Logic synthesis and technology mapping
- Floorplan creation
- Standard-cell placement
- Clock Tree Synthesis (CTS)
- Signal routing
- Static Timing Analysis (STA)
- Physical design optimization
- RTL-to-GDSII implementation flow

## Disclaimer

This repository is intended for **educational and learning purposes**.

Synopsys EDA tools and SAED32nm technology files are subject to their respective licensing agreements. Users must independently obtain authorized access to these resources.

---

### Focus Areas

`RTL Design` · `Logic Synthesis` · `Physical Design` · `Static Timing Analysis` · `Clock Tree Synthesis` · `ASIC Implementation`
