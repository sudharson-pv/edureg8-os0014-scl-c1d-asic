#!/bin/bash
set -e
WORKDIR="/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"
DECK="/labroot/pdk_c1d_overlay/sclc1d/libs.tech/klayout/tech/drc/c1d_drc.drc"

echo "=== Running official SCL C1D DRC on Core GDS ==="
klayout -zz -r "$DECK" \
  -rd input="$WORKDIR/gds/edureg8_core_eco.gds" \
  -rd top_cell="edureg8_core" \
  -rd report1="$WORKDIR/drc/core_eco_drc.lyrdb" \
  > "$WORKDIR/logs/drc_core.log" 2>&1

echo "=== Running official SCL C1D DRC on Full-Chip GDS ==="
klayout -zz -r "$DECK" \
  -rd input="$WORKDIR/gds/EDUREG8_OS0014_STAGE9_CANDIDATE.gds" \
  -rd top_cell="EDUREG8_OS0014_FINAL" \
  -rd report1="$WORKDIR/drc/fullchip_eco_drc.lyrdb" \
  > "$WORKDIR/logs/drc_fullchip.log" 2>&1

python3 - << 'EOF'
import xml.etree.ElementTree as ET
for label, path in [
    ("CORE", "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE/drc/core_eco_drc.lyrdb"),
    ("FULLCHIP", "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE/drc/fullchip_eco_drc.lyrdb"),
]:
    tree = ET.parse(path)
    root = tree.getroot()
    cats = {}
    for c in root.findall("./categories/category"):
        cats[c.findtext("name")] = c.findtext("description") or ""
    counts = {}
    items = root.findall("./items/item")
    for it in items:
        cat = it.findtext("category")
        counts[cat] = counts.get(cat, 0) + 1
    print(f"=== DRC {label}: total items = {len(items)} ===")
    for k, v in sorted(counts.items(), key=lambda kv: -kv[1]):
        print(f"  {v:5d}  {k}  ({cats.get(k,'')})")
EOF
