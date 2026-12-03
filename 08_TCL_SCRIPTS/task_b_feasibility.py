import csv, re, xml.etree.ElementTree as ET, pya

BASE = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_FULLCHIP_ALT_ROUTING_TEST/gds/EDUREG8_OS0014_ALT_ROUTING.gds"
DEF_PATH = f"{BASE}/routing/edureg8_eco_route.def"
LYRDB_PATH = f"{BASE}/drc/baseline_86_drc.lyrdb"

ly = pya.Layout()
ly.read(GDS_PATH)
top = ly.cell("EDUREG8_OS0014_FINAL")

reg_diff = pya.Region(top.begin_shapes_rec(ly.layer(2, 0)))
reg_poly = pya.Region(top.begin_shapes_rec(ly.layer(4, 0)))
reg_cont = pya.Region(top.begin_shapes_rec(ly.layer(7, 0)))
reg_m1   = pya.Region(top.begin_shapes_rec(ly.layer(8, 0)))
reg_v1   = pya.Region(top.begin_shapes_rec(ly.layer(9, 0)))
reg_m2   = pya.Region(top.begin_shapes_rec(ly.layer(10, 0)))

# Build forbidden regions for VIA12 center (nx, ny):
# A 1500x1500 DBU via centered at (nx,ny) must be >= 1200 from poly => center >= 1950 from poly
# >= 1500 from contact => center >= 2250 from contact
# >= 1500 from other via => center >= 2250 from other via (approx using reg_v1 minus current via)
forb_poly = reg_poly.sized(1950)
forb_cont = reg_cont.sized(2250)
# Diffusion edge straddling: via must be either completely inside diff (diff.sized(-750)) or completely outside (not touching diff.sized(750))
diff_inner = reg_diff.sized(-750)
diff_outer = reg_diff.sized(750)

# Parse unique offending vias from stage5_86_marker_analysis.csv
vias_todo = {}
metal_todo = []
with open(f"{BASE}/reports/stage5_86_marker_analysis.csv") as f:
    for r in csv.DictReader(f):
        if r["via12_center_um"].startswith("("):
            m = re.match(r"\(([-.\d]+),([-.\d]+)\)", r["via12_center_um"])
            vx, vy = round(float(m.group(1))*1000), round(float(m.group(2))*1000)
            vias_todo.setdefault((vx, vy, r["net"]), []).append(r["rule"])
        else:
            metal_todo.append(r)

print(f"Unique offending VIA12s: {len(vias_todo)}, Metal spacing markers: {len(metal_todo)}")
for mr in metal_todo:
    print(f"  METAL {mr['rule']}: {mr['drc_coords']} | nets={mr['net']} | inst={mr['instance']} {mr['master']}")

# Check for each offending VIA12 if a legal FEOL+via-to-via spot exists nearby
found = 0
for (vx, vy, net), rules in sorted(vias_todo.items()):
    # Local region excluding this via itself
    cur_via = pya.Region(pya.Box(vx-750, vy-750, vx+750, vy+750))
    local_box = pya.Box(vx-25000, vy-25000, vx+25000, vy+25000)
    other_v1 = (reg_v1 & pya.Region(local_box)) - cur_via
    forb_v1 = other_v1.sized(2250)

    best = None
    # Search spiral in 500 DBU (0.5 um) steps out to 20 um
    for r in range(500, 20500, 500):
        cands = []
        for dx in range(-r, r+1, 500):
            for dy in (-r, r):
                cands.append((vx+dx, vy+dy))
        for dy in range(-r+500, r, 500):
            for dx in (-r, r):
                cands.append((vx+dx, vy+dy))
        for nx, ny in cands:
            pt = pya.Region(pya.Box(nx, ny, nx+1, ny+1))
            if pt.interacting(forb_poly) or pt.interacting(forb_cont) or pt.interacting(forb_v1):
                continue
            # Check diff edge straddling
            if pt.interacting(diff_outer) and not pt.inside(diff_inner):
                continue
            best = (nx, ny)
            break
        if best:
            break
    if best:
        found += 1
    else:
        print(f"  NO_FEOL_SPOT within 20um for ({vx/1000:.3f},{vy/1000:.3f}) net={net} rules={rules}")

print(f"FEOL-legal candidate spots found within 20um: {found}/{len(vias_todo)}")
