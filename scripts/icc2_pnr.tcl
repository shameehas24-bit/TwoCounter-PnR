#####################################################################
# two_counter - ICC2 U-2022.12-SP3 P&R flow
# Technology : SAED32nm
# Library    : RVT
#####################################################################

set DESIGN       "two_counter"

#---------------------------------------------------------------
# Directories
#---------------------------------------------------------------
set SCRIPT_DIR [file dirname [file normalize [info script]]]
set PROJECT_ROOT [file normalize "$SCRIPT_DIR/.."]

set NETLIST "$PROJECT_ROOT/results/${DESIGN}_netlist.v"
set SDC "$PROJECT_ROOT/constraints/${DESIGN}.sdc"

set WORK "$PROJECT_ROOT/work/icc2"
set REPORTS "$PROJECT_ROOT/reports/icc2"
set OUTPUTS "$PROJECT_ROOT/results/icc2"
set LOGS "$PROJECT_ROOT/logs/icc2"

file mkdir $WORK
file mkdir $REPORTS
file mkdir $OUTPUTS
file mkdir $LOGS

file mkdir $WORK
file mkdir $REPORTS
file mkdir $OUTPUTS
file mkdir $LOGS

#---------------------------------------------------------------
# ICC2 installation
#---------------------------------------------------------------
if {![info exists ::env(ICC2_HOME)]} {
    error "ICC2_HOME is not configured"
}
set ICC2_HOME $::env(ICC2_HOME)

#---------------------------------------------------------------
# SAED32nm technology
#---------------------------------------------------------------
if {![info exists ::env(SAED32_ROOT)]} {
    error "SAED32_ROOT is not configured"
}
set SAED32 $::env(SAED32_ROOT)

set TECH_FILE \
"$SAED32/tech/tf/saed32nm_1p9m.tf"

#---------------------------------------------------------------
# Reference NDM library
# IMPORTANT:
# Use the .ndm DIRECTORY, NOT reflib.ndm
#---------------------------------------------------------------
set REF_LIB \
"$SAED32/lib/stdcell_rvt/ndm/saed32rvt_base_frame_timing.ndm"
set LIB_DIR \
"$SAED32/lib/stdcell_rvt/db_nldm"

set LIB_FF \
"$LIB_DIR/saed32rvt_ff0p95v125c.db"

set LIB_TT \
"$LIB_DIR/saed32rvt_tt1p05v125c.db"

set LIB_SS \
"$LIB_DIR/saed32rvt_ss0p95v125c.db"

#create_library_set -name LIB_FF \
    -timing [list \
    $LIB_FF]

#create_library_set -name LIB_TT \
    -timing [list \
    $LIB_TT]

#create_library_set -name LIB_SS \
    -timing [list \
    $LIB_SS]

#---------------------------------------------------------------
# TLUPlus parasitic technology
#---------------------------------------------------------------
set TLU_MAX \
"$SAED32/tech/starrc/max/saed32nm_1p9m_Cmax.tluplus"

set TLU_MIN \
"$SAED32/tech/starrc/min/saed32nm_1p9m_Cmin.tluplus"

set TLU_NOM \
"$SAED32/tech/starrc/nominal/saed32nm_1p9m_nominal.tluplus"

set TLU_MAP "$SAED32/tech/starrc/saed32nm_tf_itf_tluplus.map"


#---------------------------------------------------------------
# Open/create design library
#---------------------------------------------------------------
set DLIB "$WORK/${DESIGN}.dlib"

puts "=========================================================="
puts "Creating ICC2 design library"
puts "=========================================================="

if {[file exists $DLIB]} {
    puts "Design library already exists: $DLIB"
} else {
    create_lib \
        -technology $TECH_FILE \
        -ref_libs [list $REF_LIB] \
        $DLIB
}

open_lib $DLIB

#---------------------------------------------------------------
# Read netlist
#---------------------------------------------------------------
puts "=========================================================="
puts "Reading synthesized netlist"
puts "=========================================================="

read_verilog $NETLIST

#---------------------------------------------------------------
# Create design block
#---------------------------------------------------------------
puts "=========================================================="
puts "Creating design block"
puts "=========================================================="

if {[llength [get_blocks -quiet ${DESIGN}]] == 0} {
    create_block -name $DESIGN
}

current_block $DESIGN

#---------------------------------------------------------------
# Link
#---------------------------------------------------------------
puts "=========================================================="
puts "Linking design"
puts "=========================================================="

link_block

#---------------------------------------------------------------
# Create design block
#---------------------------------------------------------------
puts "=========================================================="
puts "Creating design block"
puts "=========================================================="

if {[llength [get_blocks -quiet ${DESIGN}]] == 0} {
    create_block -name $DESIGN
}

current_block $DESIGN

#---------------------------------------------------------------
# Link
#---------------------------------------------------------------
puts "=========================================================="
puts "Linking design"
puts "=========================================================="

link_block

#---------------------------------------------------------------
# MCMM SETUP
#---------------------------------------------------------------
puts "=========================================================="
puts "Creating MCMM scenarios"
puts "=========================================================="

# Remove automatically created default MCMM objects
remove_scenarios -all
remove_corners -all
remove_modes -all

#---------------------------------------------------------------
# Functional mode
#---------------------------------------------------------------
create_mode FUNC

#---------------------------------------------------------------
# Create timing corners
#---------------------------------------------------------------
create_corner FAST
create_corner TYP
create_corner SLOW

#---------------------------------------------------------------
# Read TLUPlus parasitic technology
#---------------------------------------------------------------
puts "=========================================================="
puts "Reading TLUPlus"
puts "=========================================================="

read_parasitic_tech \
    -tlup $TLU_MIN \
    -layermap $TLU_MAP \
    -name CMIN

read_parasitic_tech \
    -tlup $TLU_NOM \
    -layermap $TLU_MAP \
    -name CNOM

read_parasitic_tech \
    -tlup $TLU_MAX \
    -layermap $TLU_MAP \
    -name CMAX

#---------------------------------------------------------------
# FAST corner
# FF 0.95V 125C + CMIN
# NDM:
#   process = 1.01
#   voltage = 0.95
#   temperature = 125
#---------------------------------------------------------------
current_corner FAST

set_process_number 1.01
set_voltage 0.95
set_temperature 125

set_parasitic_parameters \
    -corners FAST \
    -early_spec CMIN \
    -late_spec CMIN

#---------------------------------------------------------------
# TYP corner
# TT 1.05V 125C + CNOM
# NDM:
#   process = 1.00
#   voltage = 1.05
#   temperature = 125
#---------------------------------------------------------------
current_corner TYP

set_process_number 1.00
set_voltage 1.05
set_temperature 125

set_parasitic_parameters \
    -corners TYP \
    -early_spec CNOM \
    -late_spec CNOM

#---------------------------------------------------------------
# SLOW corner
# SS 0.95V 125C + CMAX
# NDM:
#   process = 0.99
#   voltage = 0.95
#   temperature = 125
#---------------------------------------------------------------
current_corner SLOW

set_process_number 0.99
set_voltage 0.95
set_temperature 125

set_parasitic_parameters \
    -corners SLOW \
    -early_spec CMAX \
    -late_spec CMAX

#---------------------------------------------------------------
# Create scenarios
#---------------------------------------------------------------

create_scenario \
    -mode FUNC \
    -corner FAST \
    -name FUNC_FAST

create_scenario \
    -mode FUNC \
    -corner TYP \
    -name FUNC_TYP

create_scenario \
    -mode FUNC \
    -corner SLOW \
    -name FUNC_SLOW

#---------------------------------------------------------------
# Scenario analysis status
#---------------------------------------------------------------

# FAST = hold / minimum delay
set_scenario_status \
    -setup false \
    -hold true \
    FUNC_FAST

# TYP = both setup and hold
set_scenario_status \
    -setup true \
    -hold true \
    FUNC_TYP

# SLOW = setup / maximum delay
set_scenario_status \
    -setup true \
    -hold false \
    FUNC_SLOW

#---------------------------------------------------------------
# Read SDC into each scenario
#---------------------------------------------------------------
puts "=========================================================="
puts "Reading SDC"
puts "=========================================================="

current_scenario FUNC_FAST
read_sdc $SDC

current_scenario FUNC_TYP
read_sdc $SDC

current_scenario FUNC_SLOW
read_sdc $SDC

#---------------------------------------------------------------
# Verify MCMM
#---------------------------------------------------------------
puts "=========================================================="
puts "MCMM verification"
puts "=========================================================="

puts "Modes:"
get_modes

puts "Corners:"
get_corners

puts "Scenarios:"
get_scenarios

report_scenarios

#---------------------------------------------------------------
# Basic design checks
#---------------------------------------------------------------
puts "=========================================================="
puts "Initial design checks"
puts "=========================================================="

check_design -check dp_pre_floorplan
check_timing

report_clocks \
    > "$REPORTS/01_clocks.rpt"

# Report setup timing in SLOW
current_scenario FUNC_SLOW

report_timing \
    -max_paths 10 \
    > "$REPORTS/01_initial_timing_slow.rpt"

# Report hold timing in FAST
current_scenario FUNC_FAST

report_timing \
    -delay_type min \
    -max_paths 10 \
    > "$REPORTS/01_initial_timing_fast.rpt"

#---------------------------------------------------------------
# Read SDC
#---------------------------------------------------------------
puts "=========================================================="
puts "Reading SDC"
puts "=========================================================="

read_sdc $SDC

#---------------------------------------------------------------
# Floorplan
#
# Small design:
# 500 x 500 um die/core is deliberately conservative.
# Adjust after checking utilization.
#---------------------------------------------------------------
puts "=========================================================="
puts "Initializing floorplan"
puts "=========================================================="

initialize_floorplan \
    -control_type core \
    -core_utilization 0.70 \
    -core_offset {10 10 10 10}

#---------------------------------------------------------------
# Placement
#---------------------------------------------------------------
puts "=========================================================="
puts "Placement optimization"
puts "=========================================================="

place_opt

#---------------------------------------------------------------
# Placement reports
#---------------------------------------------------------------
report_utilization \
    > "$REPORTS/02_place_utilization.rpt"

report_timing \
    -max_paths 20 \
    > "$REPORTS/02_place_timing.rpt"

report_qor \
    > "$REPORTS/02_place_qor.rpt"

#---------------------------------------------------------------
# Save placement checkpoint
#---------------------------------------------------------------
save_block \
    -as "${DESIGN}_placed"

#---------------------------------------------------------------
# Clock Tree Synthesis
#---------------------------------------------------------------
puts "=========================================================="
puts "Clock tree synthesis / clock optimization"
puts "=========================================================="

clock_opt

#---------------------------------------------------------------
# CTS reports
#---------------------------------------------------------------
report_clock_qor \
    > "$REPORTS/03_clock_qor.rpt"

report_timing \
    -max_paths 20 \
    > "$REPORTS/03_cts_timing.rpt"

#---------------------------------------------------------------
# Save CTS checkpoint
#---------------------------------------------------------------
save_block \
    -as "${DESIGN}_cts"

#---------------------------------------------------------------
# Routing
#---------------------------------------------------------------
puts "=========================================================="
puts "Routing"
puts "=========================================================="

route_opt

#---------------------------------------------------------------
# Post-route reports
#---------------------------------------------------------------
puts "=========================================================="
puts "Post-route analysis"
puts "=========================================================="

report_timing \
    -max_paths 50 \
    > "$REPORTS/04_route_timing.rpt"

report_timing \
    -delay_type max \
    -max_paths 50 \
    > "$REPORTS/04_setup_timing.rpt"

report_timing \
    -delay_type min \
    -max_paths 50 \
    > "$REPORTS/04_hold_timing.rpt"

report_qor \
    > "$REPORTS/04_route_qor.rpt"

report_utilization \
    > "$REPORTS/04_route_utilization.rpt"

#---------------------------------------------------------------
# Routing / design checks
#---------------------------------------------------------------
puts "=========================================================="
puts "Design checks"
puts "=========================================================="

check_routes > "$REPORTS/05_check_routes.rpt"

check_legality > "$REPORTS/05_check_legality.rpt"

check_design -checks {dp_pre_timing_estimation} > $REPORTS/05_check_design.rpt
#---------------------------------------------------------------
# Write final DEF
#---------------------------------------------------------------
puts "=========================================================="
puts "Writing final DEF"
puts "=========================================================="

write_def "$OUTPUTS/${DESIGN}_final.def"

#---------------------------------------------------------------
# Write final netlist
#---------------------------------------------------------------
puts "=========================================================="
puts "Writing final netlist"
puts "=========================================================="

write_verilog "$OUTPUTS/${DESIGN}_final.v"

#---------------------------------------------------------------
# Write final SDC
#---------------------------------------------------------------
write_sdc -output $OUTPUTS/${DESIGN}_final.sdc

#---------------------------------------------------------------
# Write final floorplan
#---------------------------------------------------------------
write_floorplan -output "$OUTPUTS/${DESIGN}_final.fp" -force

#---------------------------------------------------------------
# Save final block
#---------------------------------------------------------------
save_block -as "${DESIGN}_route"

#---------------------------------------------------------------
# GDSII
#---------------------------------------------------------------
puts "=========================================================="
puts "Writing GDSII"
puts "=========================================================="

write_gds "$OUTPUTS/${DESIGN}_final.gds"


current_scenario FUNC_FAST
update_timing
write_sdf $OUTPUTS/${DESIGN}_min.sdf

# MAX / SLOW
current_scenario FUNC_SLOW
update_timing
write_sdf $OUTPUTS/${DESIGN}_max.sdf

current_scenario FUNC_TYP
update_timing
write_sdf $OUTPUTS/${DESIGN}_typ.sdf
start_gui

#---------------------------------------------------------------
# Final summary
#---------------------------------------------------------------
puts "=========================================================="
puts "FINAL TIMING"
puts "=========================================================="

report_timing -max_paths 20

puts "=========================================================="
puts "FINAL UTILIZATION"
puts "=========================================================="

report_utilization

puts "=========================================================="
puts "FINAL CLOCKS"
puts "=========================================================="

report_clocks

puts "=========================================================="
puts "two_counter P&R COMPLETE"
puts "=========================================================="

puts "GDS : $OUTPUTS/${DESIGN}_final.gds"
puts "DEF : $OUTPUTS/${DESIGN}_final.def"
puts "V   : $OUTPUTS/${DESIGN}_final.v"
puts "SDC : $OUTPUTS/${DESIGN}_final.sdc"

exit
