import csv, re, pya

BASE = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_FULLCHIP_ALT_ROUTING_TEST/gds/EDUREG8_OS0014_ALT_ROUTING.gds"
IN_DEF  = f"{BASE}/routing/edureg8_eco_route.def"
OUT_DEF = f"{BASE}/routing/edureg8_eco_route_stage5.def"

ly = pya.Layout()
ly.read(GDS_PATH)
top = ly.cell("EDUREG8_OS0014_FINAL")

reg_diff = pya.Region(top.begin_shapes_rec(ly.layer(2, 0)))
reg_poly = pya.Region(top.begin_shapes_rec(ly.layer(4, 0)))
reg_cont = pya.Region(top.begin_shapes_rec(ly.layer(7, 0)))
reg_m1   = pya.Region(top.begin_shapes_rec(ly.layer(8, 0)))
reg_v1   = pya.Region(top.begin_shapes_rec(ly.layer(9, 0)))
reg_m2   = pya.Region(top.begin_shapes_rec(ly.layer(10, 0)))

forb_poly = reg_poly.sized(1205)  # >= 1.205um from poly
forb_cont = reg_cont.sized(1505)  # >= 1.505um from contact
diff_inner = reg_diff.sized(-755)
diff_outer = reg_diff.sized(755)

def path_region(pts, hw):
    r = pya.Region()
    for (x0, y0), (x1, y1) in zip(pts, pts[1:]):
        r.insert(pya.Box(min(x0, x1) - hw, min(y0, y1) - hw, max(x0, x1) + hw, max(y0, y1) + hw))
    return r

def l_paths(p0, p1):
    x0, y0 = p0; x1, y1 = p1
    if x0 == x1 or y0 == y1:
        return [[p0, p1]]
    return [[p0, (x1, y0), p1], [p0, (x0, y1), p1]]

def connected_component(region, pt_box):
    cur = region & pya.Region(pt_box)
    if cur.is_empty():
        return cur
    while True:
        nxt = region.interacting(cur)
        if nxt.count() == cur.count():
            return nxt
        cur = nxt

# Collect unique offending vias
vias_todo = {}
with open(f"{BASE}/reports/stage5_86_marker_analysis.csv") as f:
    for r in csv.DictReader(f):
        if r["via12_center_um"].startswith("("):
            m = re.match(r"\(([-.\d]+),([-.\d]+)\)", r["via12_center_um"])
            vx, vy = round(float(m.group(1))*1000), round(float(m.group(2))*1000)
            vias_todo.setdefault((vx, vy), []).append((r["net"], r["rule"]))

def_txt = open(IN_DEF).read()

# 1. Targeted fix for 10.1.1 (net1236 M2 at y=3087000 -> y=3086100)
m_n1236 = re.search(r"(^\s*-\s+net1236\b.*?;)", def_txt, re.M | re.S)
if m_n1236:
    blk = m_n1236.group(1)
    def_txt = def_txt.replace(blk, blk.replace("3087000", "3086100"), 1)
    print("Fixed 10.1.1 on net1236 (y=3087000 -> 3086100)")

# 2. Targeted fix for 8.1.1 (net1020 corner at 3131100 3678000 -> 3131100 3679000)
m_n1020 = re.search(r"(^\s*-\s+net1020\b.*?;)", def_txt, re.M | re.S)
if m_n1020:
    blk = m_n1020.group(1)
    blk2 = blk.replace("( 3131100 3672000 ) ( * 3678000 )", "( 3131100 3672000 ) ( * 3679000 )")
    blk2 = blk2.replace("NEW metal1 ( 3105900 3678000 ) ( 3131100 * )", "NEW metal1 ( 3105900 3679000 ) ( 3131100 * )")
    blk2 = blk2.replace("NEW metal2 ( 3105900 3674750 ) ( * 3678000 )", "NEW metal2 ( 3105900 3674750 ) ( * 3679000 )")
    blk2 = blk2.replace("NEW metal1 ( 3131100 3678000 ) VIA12", "NEW metal1 ( 3131100 3679000 ) VIA12")
    def_txt = def_txt.replace(blk, blk2, 1)
    print("Fixed 8.1.1 on net1020 (y=3678000 -> 3679000)")

# Split NETS section for exact via-coordinate lookup
ms = re.search(r"(^NETS\s+\d+\s*;\n)(.*?)(^END NETS)", def_txt, re.M | re.S)
nets_pre, nets_body, nets_post = ms.group(1), ms.group(2), ms.group(3)
net_entries = nets_body.split(";\n")

fixed_count = 0
failed = []

for (vx, vy), info_list in sorted(vias_todo.items()):
    net = info_list[0][0]
    rules = [x[1] for x in info_list]

    # Locate net entry containing ( vx vy ) VIA12
    pat = rf"\(\s*{vx}\s+{vy}\s*\)\s+VIA12\b"
    entry_idx = None
    for idx, ent in enumerate(net_entries):
        if re.search(pat, ent):
            entry_idx = idx
            break
    if entry_idx is None:
        failed.append((vx, vy, net, ["VIA_NOT_IN_NETS"]))
        continue

    qbox = pya.Box(vx - 30000, vy - 30000, vx + 30000, vy + 30000)
    qreg = pya.Region(qbox)
    loc_m1 = reg_m1 & qreg
    loc_m2 = reg_m2 & qreg
    loc_v1 = reg_v1 & qreg
    loc_poly = forb_poly & qreg
    loc_cont = forb_cont & qreg
    loc_di = diff_inner & qreg
    loc_do = diff_outer & qreg

    cur_via = pya.Region(pya.Box(vx - 750, vy - 750, vx + 750, vy + 750))
    other_v1 = (loc_v1 - cur_via).sized(1505)

    seed = pya.Box(vx - 100, vy - 100, vx + 100, vy + 100)
    net_m1 = connected_component(loc_m1, seed)
    net_m2 = connected_component(loc_m2, seed)
    other_m1_forb = (loc_m1 - net_m1).sized(1505)
    other_m2_forb = (loc_m2 - net_m2).sized(1705)

    chosen = None
    for r in range(250, 26000, 250):
        cands = []
        for dx in range(-r, r + 1, 250):
            for dy in (-r, r):
                cands.append((vx + dx, vy + dy))
        for dy in range(-r + 250, r, 250):
            for dx in (-r, r):
                cands.append((vx + dx, vy + dy))
        for nx, ny in cands:
            vbox = pya.Region(pya.Box(nx - 750, ny - 750, nx + 750, ny + 750))
            if vbox.interacting(loc_poly) or vbox.interacting(loc_cont) or vbox.interacting(other_v1):
                continue
            pt = pya.Region(pya.Box(nx, ny, nx + 1, ny + 1))
            if pt.interacting(loc_do) and not pt.inside(loc_di):
                continue

            v_m1_pad = pya.Region(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
            if v_m1_pad.interacting(other_m1_forb):
                continue
            v_m2_pad = pya.Region(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
            if v_m2_pad.interacting(other_m2_forb):
                continue

            # Check M1 dogleg delta (new M1 minus existing net_m1)
            m1_ok = None
            for lp in l_paths((vx, vy), (nx, ny)):
                pr = path_region(lp, 1200) - net_m1
                if not pr.interacting(other_m1_forb):
                    m1_ok = lp
                    break
            if not m1_ok:
                continue

            # Check M2 dogleg delta (new M2 minus existing net_m2)
            m2_ok = None
            for lp in l_paths((nx, ny), (vx, vy)):
                pr = path_region(lp, 1250) - net_m2
                if not pr.interacting(other_m2_forb):
                    m2_ok = lp
                    break
            if not m2_ok:
                continue

            chosen = (nx, ny, m1_ok, m2_ok)
            break
        if chosen:
            break

    if not chosen:
        failed.append((vx, vy, net, rules))
        continue

    nx, ny, m1_pts, m2_pts = chosen
    m1_str = " ".join(f"( {x} {y} )" for x, y in m1_pts)
    m2_str = " ".join(f"( {x} {y} )" for x, y in m2_pts)
    repl = f"{m1_str} VIA12\n      NEW metal2 {m2_str}"
    net_entries[entry_idx] = re.sub(pat, repl, net_entries[entry_idx], count=1)

    reg_v1 = (reg_v1 - cur_via) + pya.Region(pya.Box(nx - 750, ny - 750, nx + 750, ny + 750))
    reg_m1 = reg_m1 + path_region(m1_pts, 1200) + pya.Region(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
    reg_m2 = reg_m2 + path_region(m2_pts, 1250) + pya.Region(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
    fixed_count += 1

def_out = def_txt[:ms.start()] + nets_pre + ";\n".join(net_entries) + nets_post + def_txt[ms.end():]
open(OUT_DEF, "w").write(def_out)
print(f"Relocated VIA12s: {fixed_count}/{len(vias_todo)}, Failed: {len(failed)}")
for x in failed:
    print("  FAILED:", x)
