# ==============================================================================
# Stage 3 ECO Step 2: PDN Ring & Row Followpin Generation
# Generates Core OUTER VDD ring & INNER VSS ring inside [400..4600],
# plus core standard-cell row followpins (no outer pad-ring shorts).
# ==============================================================================

set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $PDK_LEF/core_c1d.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib

read_def $WORKDIR/floorplan/edureg8_fp.def
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc

add_global_connection -net VDD -pin_pattern {^VDD$} -power
add_global_connection -net VSS -pin_pattern {^VSS$} -ground
global_connect

set_voltage_domain -name CORE -power VDD -ground VSS

define_pdn_grid -name core_grid -voltage_domains CORE
# Inner core followpins on metal1 along every active CORE row, extending to the M2 vertical rings
add_pdn_stripe -grid core_grid -layer metal1 -width 4.8 -followpins -extend_to_core_ring

# Dual core rings around [500, 535.7, 4500, 4480.4]
# Test -starts_with POWER vs GROUND and verify exact inner/outer net in log/def
add_pdn_ring -grid core_grid -layers {metal1 metal2} \
    -widths {30.0 30.0} -spacings {12.0 12.0} -core_offsets {20.0 20.0} \
    -starts_with GROUND -add_connect

pdngen -failed_via_report $WORKDIR/logs/02_pdn_failed_vias.rpt

write_def $WORKDIR/pdn/edureg8_pdn_raw.def
write_db  $WORKDIR/pdn/edureg8_pdn_raw.odb
puts "INFO: Raw PDN generation complete -> $WORKDIR/pdn/edureg8_pdn_raw.def"
