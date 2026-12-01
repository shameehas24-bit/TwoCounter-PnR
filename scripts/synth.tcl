#####################################################################
# Two Counter - Design Compiler Synthesis
# Technology: SAED32nm
#####################################################################

# Project configuration
set DESIGN_NAME "two_counter"

set SCRIPT_DIR [file dirname [file normalize [info script]]]
set PROJECT_ROOT [file normalize "$SCRIPT_DIR/.."]

if {![info exists ::env(SAED32_ROOT)]} {
    error "SAED32_ROOT is not configured. Source your local EDA environment."
}

set SAED32_ROOT $::env(SAED32_ROOT)
set LIB_DIR "$SAED32_ROOT/lib/stdcell_rvt/db_nldm"

# Directories
set RTL_DIR "$PROJECT_ROOT/rtl"
set REPORT_DIR "$PROJECT_ROOT/reports/synthesis"
set OUTPUT_DIR "$PROJECT_ROOT/results"

file mkdir $REPORT_DIR
file mkdir $OUTPUT_DIR
file mkdir "$PROJECT_ROOT/work"

# Libraries
set search_path [list $RTL_DIR $LIB_DIR]

set target_library [list saed32rvt_ss0p95v125c.db]
set link_library [list * saed32rvt_ss0p95v125c.db]

# Working library
define_design_lib WORK -path "$PROJECT_ROOT/work"

# Read RTL
analyze -format sverilog [list "$RTL_DIR/${DESIGN_NAME}.v"]

elaborate $DESIGN_NAME
current_design $DESIGN_NAME
link

# Timing constraints
source "$PROJECT_ROOT/constraints/${DESIGN_NAME}.sdc"

# Design checks
check_design > "$REPORT_DIR/synth_check_design.rpt"

# Synthesis
uniquify

compile -area_effort medium -map_effort high

# Reports
report_area > "$REPORT_DIR/synth_area.rpt"
report_design > "$REPORT_DIR/synth_design.rpt"
report_cell > "$REPORT_DIR/synth_cells.rpt"
report_resource > "$REPORT_DIR/synth_resources.rpt"

report_timing -max_paths 3 \
    > "$REPORT_DIR/synth_timing.rpt"

report_power -analysis_effort medium \
    > "$REPORT_DIR/synth_power.rpt"

# Outputs
write -f ddc -hierarchy \
    -output "$OUTPUT_DIR/${DESIGN_NAME}.ddc"

write -hierarchy -format verilog \
    -output "$OUTPUT_DIR/${DESIGN_NAME}_netlist.v"

puts "=========================================================="
puts "SYNTHESIS COMPLETE"
puts "Netlist: $OUTPUT_DIR/${DESIGN_NAME}_netlist.v"
puts "=========================================================="

exit
