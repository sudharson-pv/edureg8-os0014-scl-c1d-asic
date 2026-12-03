#!/bin/bash
set -e
WORKDIR="/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"
C1D_V="/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/verilog/c1d.v"

echo "=== 1. Stage 3 Post-Route Signal Netlist Package Simulation (c1d.v + 26x OPAD04 + 7x IPAD00) ==="
iverilog -g2005 -Dfunctional \
  -o /tmp/stage3_postroute.vvp \
  "$C1D_V" \
  "$WORKDIR/routing/edureg8_eco_route.v" \
  "$WORKDIR/simulation/tb_edureg8_stage3_pkg.v"
vvp /tmp/stage3_postroute.vvp | tee "$WORKDIR/logs/sim_postroute_pkg.log"

echo "=== 2. Stage 3 Post-Route Power-Aware Netlist Simulation (c1d_pwr_sim.v checking VDD=1, VSS=0) ==="
sed -e 's/wire VDD;/wire VDD = 1'\''b1;/' -e 's/wire VSS;/wire VSS = 1'\''b0;/' \
  "$WORKDIR/routing/edureg8_eco_route_pwr.v" > /tmp/edureg8_eco_route_pwr_tied.v
iverilog -g2005 -Dfunctional \
  -o /tmp/stage3_postroute_pwr.vvp \
  "$WORKDIR/simulation/c1d_pwr_sim.v" \
  /tmp/edureg8_eco_route_pwr_tied.v \
  "$WORKDIR/simulation/tb_edureg8_stage3_pkg.v"
vvp /tmp/stage3_postroute_pwr.vvp | tee "$WORKDIR/logs/sim_postroute_pwr_pkg.log"

