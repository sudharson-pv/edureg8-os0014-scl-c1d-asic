# ==============================================================================
# Stage 3 ECO Step 4: Clock Tree Synthesis (CTS) & Post-CTS Optimization
# ==============================================================================

set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $PDK_LEF/core_c1d.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib

read_db $WORKDIR/placement/edureg8_placed.odb
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc
set_wire_rc -signal -layer metal1
set_wire_rc -clock  -layer metal2

set_dont_use [get_lib_cells */TBUF01]
set_dont_touch [get_nets {REG_VALID[*] LED_DATA[*] STEP[*] BUSY ZERO CARRY OVERFLOW ERROR}]

# Enforce 750-site (15.0 um > 7.0 um Nwell spacing) cell padding for CTS/repair buffers
set_placement_padding -global -left 750 -right 750

# CTS using non-inverting clock drivers (CDRI01)
clock_tree_synthesis -root_buf CDRI01 \
                     -buf_list {CDRI01} \
                     -sink_clustering_enable \
                     -sink_clustering_size 6 \
                     -sink_clustering_max_diameter 300

repair_clock_nets
set_max_fanout 4 [current_design]
repair_design -slew_margin 15 -cap_margin 15 -verbose
global_placement -density 0.65 -pad_left 750 -pad_right 750
detailed_placement -use_diamond_legalizer -max_displacement {200 1000}

set_propagated_clock [all_clocks]
estimate_parasitics -placement
repair_timing -hold -verbose
repair_design -slew_margin 15 -cap_margin 15 -verbose
global_placement -density 0.65 -pad_left 750 -pad_right 750
detailed_placement -use_diamond_legalizer -max_displacement {200 1000}
check_placement -verbose

estimate_parasitics -placement
puts "=== POST-CTS CLOCK SKEW & TIMING ==="
report_clock_skew -setup
report_clock_skew -hold
report_checks -path_delay min_max -format summary
puts "=== POST-CTS ELECTRICAL VIOLATORS ==="
report_check_types -max_slew -max_capacitance -max_fanout -violators

write_def $WORKDIR/placement/edureg8_cts.def
write_db  $WORKDIR/placement/edureg8_cts.odb
puts "INFO: CTS complete -> $WORKDIR/placement/edureg8_cts.def"

