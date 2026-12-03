set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set S9 "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"
set S10 "/home/echiphub/final_folder/EDUREG8_STAGE10_TAPEOUT_SUBMISSION"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $S9/floorplan/core_c1d_grid005.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib
read_def $S9/routing/edureg8_eco_route.def

# Insert FILLER1-4 only (exclude FILLER5 due to 0.01um LEF vs 8.0um GDS defect)
filler_placement -prefix FILLER [list "FILLER1" "FILLER2" "FILLER3" "FILLER4"]

add_global_connection -net VDD -pin_pattern {^VDD$} -power
add_global_connection -net VSS -pin_pattern {^VSS$} -ground
global_connect

write_def $S10/eco_v4/edureg8_v4.def
write_db  $S10/eco_v4/edureg8_v4.odb
write_verilog -remove_cells {FILLER1 FILLER2 FILLER3 FILLER4 FILLER5} $S10/eco_v4/edureg8_v4.v
write_verilog -remove_cells {FILLER1 FILLER2 FILLER3 FILLER4 FILLER5} -include_pwr_gnd $S10/eco_v4/edureg8_v4_pwr.v
exit
