# ==============================================================================
# Stage 3 ECO Step 7b: Magic VLSI Parasitic Extraction (Core GDS)
# Uses official SCL C1D Magic technology file (SCL_C1D.tech)
# ==============================================================================
drc off
gds readonly true
gds rescale false
gds read /home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/edureg8_core_eco.gds
load edureg8_core
select top cell
extract all
ext2spice lvs
ext2spice cthresh 0.01
ext2spice -o /home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/pex/edureg8_core_magic_C.spice
quit -noprompt

