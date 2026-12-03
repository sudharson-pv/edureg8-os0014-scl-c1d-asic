# ==============================================================================
# Stage 3 ECO Step 8: Post-Route OpenSTA Timing, Skew, Power & Electrical Audit
# Runs across:
#   1) Core-level TYP/MAX/MIN with real 0.9937 pF OPAD04/IN1 port loads
#   2) Full-chip Package-level wrapper (7x IPAD00 + 26x OPAD04 driving 15.0 pF)
# ==============================================================================

set LIB_DIR "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"

puts "=================================================================="
puts "1. CORE-LEVEL POST-ROUTE STA (TYP, 0.9937 pF OPAD04/IN1 load)"
puts "=================================================================="
read_liberty $LIB_DIR/c1d_core_typ.lib
read_verilog $WORKDIR/routing/edureg8_eco_route.v
link_design edureg8_chip
read_spef $WORKDIR/pex/edureg8_eco.spef
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc
set_propagated_clock [all_clocks]

puts "--- SETUP (MAX) ---"
report_checks -path_delay max -fields {slew cap input_pins nets} -digits 3
puts "--- HOLD (MIN) ---"
report_checks -path_delay min -fields {slew cap input_pins nets} -digits 3
puts "--- WNS / TNS / CLOCK SKEW ---"
report_wns
report_tns
report_clock_skew -setup
report_clock_skew -hold
puts "--- ELECTRICAL VIOLATORS (SLEW / CAP / FANOUT) ---"
report_check_types -max_slew -max_capacitance -max_fanout -violators
puts "--- POWER ESTIMATE ---"
report_power

puts "=================================================================="
puts "2. CORE-LEVEL WORST-CASE SLOW (MAX) & FAST (MIN) CORNERS"
puts "=================================================================="
foreach corner {max min} {
    puts "--- CORNER: $corner ---"
    read_liberty $LIB_DIR/c1d_core_${corner}.lib
    read_verilog $WORKDIR/routing/edureg8_eco_route.v
    link_design edureg8_chip
    read_spef $WORKDIR/pex/edureg8_eco.spef
    read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc
    set_propagated_clock [all_clocks]
    report_wns
    report_tns
    report_checks -path_delay max -format summary
    report_checks -path_delay min -format summary
}

puts "=================================================================="
puts "3. PACKAGE-LEVEL STA (7x IPAD00 + 26x OPAD04 driving 15.0 pF)"
puts "=================================================================="
read_liberty $LIB_DIR/c1d_core_typ.lib
read_liberty $LIB_DIR/scl1u_pads_typ.lib
read_verilog $WORKDIR/routing/edureg8_eco_route.v
read_verilog $WORKDIR/sta/edureg8_pkg_wrapper.v
link_design edureg8_pkg_top
read_spef -path u_core $WORKDIR/pex/edureg8_eco.spef
read_sdc $WORKDIR/sta/edureg8_pkg_eco.sdc
set_propagated_clock [all_clocks]

puts "--- PKG SETUP / HOLD / WNS / TNS ---"
report_wns
report_tns
report_checks -path_delay max -format summary
report_checks -path_delay min -format summary
puts "--- PKG OUTPUT PATHS (15 pF EXTERNAL LOAD) ---"
report_checks -to [get_ports {PAD_LED_DATA[*] PAD_STEP[*] PAD_REG_VALID[*] PAD_ERROR}] -format summary
puts "--- PKG ELECTRICAL VIOLATORS ---"
report_check_types -max_slew -max_capacitance -max_fanout -violators
exit

