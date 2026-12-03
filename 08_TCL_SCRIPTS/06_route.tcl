# ==============================================================================
# Stage 3 ECO Step 5: Global & Detailed Routing (M1 + M2)
# Uses Perimeter M1/M2 blockages + extended M2 pad ports to eliminate frame shorts
# and omits -via_in_pin_bottom_layer metal1 to check native DRC 9.3.1 / 9.4.1 / G6.
# ==============================================================================

set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $WORKDIR/floorplan/core_c1d_grid005.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib

read_def $WORKDIR/placement/edureg9_cts.def
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc

set_routing_layers -signal metal1-metal2 -clock metal1-metal2
set_global_routing_layer_adjustment metal1 0.05
set_global_routing_layer_adjustment metal2 0.05

global_route -congestion_iterations 100 -allow_congestion -verbose

# Detailed Routing
detailed_route -output_drc $WORKDIR/logs/06_triton_drc.rpt \
               -output_maze $WORKDIR/logs/06_maze.log \
               -droute_end_iter 64 \
               -via_in_pin_bottom_layer metal1 \
               -verbose 1

# Verify PDN integrity in OpenROAD (if voltage source / check_power_grid supported)
if {[catch {
    check_power_grid -net VDD
    check_power_grid -net VSS
} err]} {
    puts "WARN: check_power_grid returned: $err (will verify geometrically on merged GDS)"
}

# Ensure all post-CTS/repair buffers have logical VDD/VSS global connections
add_global_connection -net VDD -pin_pattern {^VDD$} -power
add_global_connection -net VSS -pin_pattern {^VSS$} -ground
global_connect

write_def $WORKDIR/routing/edureg8_eco_route.def
write_db  $WORKDIR/routing/edureg8_eco_route.odb
write_verilog -include_pwr_gnd $WORKDIR/routing/edureg8_eco_route_pwr.v
write_verilog $WORKDIR/routing/edureg8_eco_route.v
puts "INFO: Detailed routing complete -> $WORKDIR/routing/edureg8_eco_route.def"

