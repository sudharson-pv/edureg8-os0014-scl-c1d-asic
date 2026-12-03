#!/bin/bash
set -e
WORKDIR="/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"
CDL_LIB="/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/cdl/core_iolib_c1d.cdl"
V2SP="/labroot/pdk_c1d_overlay/sclc1d/libs.tech/klayout/verilog2spice.py"
LVS_DECK="/labroot/pdk_c1d_overlay/sclc1d/libs.tech/klayout/tech/lvs/lvs_os_scl_c1d.lvs"

echo "=== 1. Converting post-route power-aware Verilog to SPICE CDL ==="
# Sanitize Verilog escaped identifiers (\u_core/... ) so verilog2spice.py never
# truncates/merges distinct hierarchical nets onto a single '\U_COR' node!
python3 - << 'EOF'
import re
txt = open("/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE/routing/edureg8_eco_route_pwr.v").read()
def clean_esc(m):
    s = m.group(1)
    s = re.sub(r"[^A-Za-z0-9_]", "_", s)
    return "esc_" + s
txt_clean = re.sub(r"\\(\S+)\s", clean_esc, txt)
txt_clean = re.sub(r"(INVR01\s+(clkload\d+)\s*\([^;]+?)\);", r"\1, .OUT1(\2_nc));", txt_clean)
open("/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE/lvs/edureg8_eco_route_pwr_clean.v", "w").write(txt_clean)
EOF

python3 "$V2SP" \
  -spice "$CDL_LIB" \
  -verilog "$WORKDIR/lvs/edureg8_eco_route_pwr_clean.v" \
  -output "$WORKDIR/lvs/edureg8_eco_route_raw.cdl" \
  -pos_pwr VDD \
  -neg_pwr VSS

# Rename top subckt edureg8_chip -> edureg8_core to match GDS top cell
sed 's/^\.subckt edureg8_chip /.subckt edureg8_core /I' \
  "$WORKDIR/lvs/edureg8_eco_route_raw.cdl" > "$WORKDIR/lvs/edureg8_eco_route.cdl"
# Rename top subckt edureg8_chip -> edureg8_core and expose VDD/VSS ports to match GDS
python3 - << 'EOF'
txt = open("/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE/lvs/edureg8_eco_route_raw.cdl").read()
import re
txt = re.sub(r"^\.subckt edureg8_chip\s+", ".subckt edureg8_core VDD VSS ", txt, flags=re.M | re.I)
open("/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE/lvs/edureg8_eco_route.cdl", "w").write(txt)
EOF

echo "=== 2. Running official KLayout LVS on Core GDS (edureg8_core) ==="
klayout -zz -r "$LVS_DECK" \
  -rd input="$WORKDIR/gds/edureg8_core_eco.gds" \
  -rd top_cell="edureg8_core" \
  -rd schematic="$WORKDIR/lvs/edureg8_eco_route.cdl" \
  -rd target_netlist="$WORKDIR/lvs/edureg8_core_extracted.cir" \
  -rd report="$WORKDIR/lvs/edureg8_core_lvs.lvsdb" \
  -rd schematic1="$WORKDIR/lvs/edureg8_eco_route.cdl" \
  -rd target_netlist1="$WORKDIR/lvs/edureg8_core_extracted.cir" \
  -rd report_lvs="$WORKDIR/lvs/edureg8_core_lvs.lvsdb" \
  > "$WORKDIR/logs/lvs_core.log" 2>&1 || true

tail -n 25 "$WORKDIR/logs/lvs_core.log"

echo "=== 3. Running Full-Chip M1/V1/M2 Geometric & Power Connectivity Verification ==="
klayout -zz -r "$WORKDIR/scripts/verify_fullchip_connectivity.lvs" \
  -rd input="$WORKDIR/gds/EDUREG8_OS0014_STAGE9_CANDIDATE.gds" \
  -rd top_cell="EDUREG8_OS0014_FINAL" \
  -rd report="$WORKDIR/lvs/stage3_power_connectivity_report.md" \
  > "$WORKDIR/logs/lvs_fullchip_conn.log" 2>&1
cat "$WORKDIR/logs/lvs_fullchip_conn.log"

