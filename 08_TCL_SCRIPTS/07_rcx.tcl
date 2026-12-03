# ==============================================================================
# Stage 3 ECO Step 7: OpenRCX Parasitic Extraction (edureg8_eco.spef)
# Uses SCL C1D OpenRCX patterns (/labroot/pdk_c1d_overlay/sclc1d/libs.tech/openrcx/scl_c1d.rcx.lib)
# Note: As documented in Stage 2, scl_c1d.rcx.lib provides basic resistance/capacitance
# rules with uncalibrated RESOVER/MOS tables; Magic SCL_C1D.tech is also run for cross-check.
# ==============================================================================

set PDK_LEF "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef"
set WORKDIR "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"
set RCX_RULES "/labroot/pdk_c1d_overlay/sclc1d/libs.tech/openrcx/scl_c1d.rcx.lib"

read_lef $PDK_LEF/tech_c1d.lef
read_lef $WORKDIR/floorplan/core_c1d_grid005.lef
read_liberty /labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lib/c1d_core_typ.lib

read_def $WORKDIR/routing/edureg8_eco_route.def
read_sdc $WORKDIR/floorplan/edureg8_core_eco.sdc

define_process_corner -ext_model_index 0 X
extract_parasitics -ext_model_file $RCX_RULES
write_spef $WORKDIR/pex/edureg8_eco.spef
puts "INFO: Wrote OpenRCX SPEF -> $WORKDIR/pex/edureg8_eco.spef"

