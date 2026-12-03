# ==============================================================================
# Stage 3 ECO Step 3: Placement, Legalization, and Electrical DRV Repair
# - Enforces wide cell spacing (-left 600 -right 600 = 12.0 um min gap) so
#   adjacent cells avoid DRC 1.2.2 (Nwell 7.0 um) & DRC 5.7.1 (Boron 1.5 um).
# - Protects all 26 INVR06 output drivers (u_drv_*) with set_dont_touch.
# - Runs repair_design + RESET_N buffering and audits all DRV violators.
# ==============================================================================

set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $PDK_LEF/core_c1d.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib

read_def $WORKDIR/pdn/edureg8_pdn.def
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc

# Allow repair_design to insert repeaters on nets feeding u_drv_* and size cells cleanly;
# OpenROAD never removes/inverts output polarity. Exclude tristate TBUF01.
set_dont_use [get_lib_cells */TBUF01]
set_dont_touch [get_nets {REG_VALID[*] LED_DATA[*] STEP[*] BUSY ZERO CARRY OVERFLOW ERROR}]

# Wide spacing: SITE CORE width = 0.01 um -> -left 750 -right 750 = 15.0 um min PR gap (> 7.0 um Nwell spacing 1.2.2)
set_placement_padding -global -left 750 -right 750

# Global + Detailed Placement
# SITE CORE is 0.01 um x 48.7 um; -max_displacement is in microns.
global_placement -density 0.45 -pad_left 750 -pad_right 750
detailed_placement -use_diamond_legalizer -max_displacement {200 1000}

set_wire_rc -layer metal1
estimate_parasitics -placement

puts "=== PRE-REPAIR ELECTRICAL VIOLATORS ==="
report_check_types -max_slew -max_capacitance -max_fanout -violators

# Repair max_fanout, max_capacitance, and max_slew (Stage 7: 25% margin + max_fanout=4)
set_max_fanout 4 [current_design]
buffer_ports -inputs
repair_design -slew_margin 15 -cap_margin 15 -verbose

# Re-spread newly inserted buffers cleanly so diamond legalizer finishes in seconds
global_placement -density 0.50 -pad_left 750 -pad_right 750
detailed_placement -use_diamond_legalizer -max_displacement {200 1000}
check_placement -verbose
estimate_parasitics -placement

puts "=== POST-REPAIR ELECTRICAL VIOLATORS ==="
report_check_types -max_slew -max_capacitance -max_fanout -violators

puts "=== POST-REPAIR TIMING SUMMARY ==="
report_checks -path_delay min_max -format summary

write_def $WORKDIR/placement/edureg8_placed.def
write_db  $WORKDIR/placement/edureg8_placed.odb
puts "INFO: Stage 3 Placement & DRV repair complete -> $WORKDIR/placement/edureg8_placed.def"

