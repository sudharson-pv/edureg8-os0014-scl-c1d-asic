# ==============================================================================
# Stage 3 ECO Step 1: Floorplan, Track Initialization, and Perimeter Blockages
# EduReg-8 (OS0014) | SCL C1D 1.2 um CMOS (5,000 x 5,000 um die)
# ==============================================================================

set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $PDK_LEF/core_c1d.lef

read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib

read_verilog $WORKDIR/synthesis/edureg8_chip_eco_syn.v
link_design edureg8_chip

read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc

# Initialize 5000 x 5000 um die, 4000 x 4000 um core
initialize_floorplan -die_area "0 0 5000 5000" \
                     -core_area "500 515 4500 4515" \
                     -site CORE

# Destroy alternating rows to create 48.7 um vertical routing/Nwell/Boron channels
set block [ord::get_db_block]
set rows [$block getRows]
set idx 0
set destroyed 0
foreach row $rows {
    if {$idx % 2 == 1} {
        odb::dbRow_destroy $row
        incr destroyed
    }
    incr idx
}
puts "INFO: Total rows=$idx, destroyed=$destroyed, remaining=[expr {$idx - $destroyed}] alternating active rows"

# Add routing tracks matching tech_c1d.lef (M1: 4.0 um, M2: 4.2 um)
add_global_connection -net VDD -pin_pattern {^VDD$} -power
add_global_connection -net VSS -pin_pattern {^VSS$} -ground

make_tracks metal1 -x_offset 2.0 -x_pitch 4.0 -y_offset 2.0 -y_pitch 4.0
make_tracks metal2 -x_offset 2.1 -x_pitch 4.2 -y_offset 2.1 -y_pitch 4.2

# Placement buffer zones & perimeter routing blockages:
# Frame M1 inner cavity is (304.900, 304.900) .. (4695.155, 4695.100).
# Block ALL signal metal1 routing outside [320, 4680]^2 so core signal M1
# stays >= 15.1 um clear of Frame VDD M1 (zero M1 core-to-frame shorts!).
# Note: Explicit PVDD01 M1 straps and PIN M2 ports will be added cleanly in
# scripts/02b_snap_pins_to_pads.py & scripts/02c_connect_pad_power.py.
set m1 [[ord::get_db_tech] findLayer metal1]
set m2 [[ord::get_db_tech] findLayer metal2]
# dbu = 1000 per um
odb::dbObstruction_create $block $m1 0 0 5000000 320000
odb::dbObstruction_create $block $m1 0 4680000 5000000 5000000
odb::dbObstruction_create $block $m1 0 320000 320000 4680000
odb::dbObstruction_create $block $m1 4680000 320000 5000000 4680000

# Block placement outside core [500, 515, 4500, 4515] is automatic via rows,
# also add placement blockage rings in the periphery for cleanliness.
odb::dbBlockage_create $block 0 0 5000000 500000
odb::dbBlockage_create $block 0 4515000 5000000 5000000
odb::dbBlockage_create $block 0 500000 500000 4515000
odb::dbBlockage_create $block 4500000 500000 5000000 4515000

# Initial pin placement (overwritten with exact pad-stem M2 geometry by 02b)
place_pins -hor_layers metal1 -ver_layers metal2 -corner_avoidance 350

write_def $WORKDIR/floorplan/edureg8_fp_raw.def
write_db  $WORKDIR/floorplan/edureg8_fp_raw.odb
puts "INFO: Raw floorplan complete -> $WORKDIR/floorplan/edureg8_fp_raw.def"
