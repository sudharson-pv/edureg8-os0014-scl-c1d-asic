import re, xml.etree.ElementTree as ET, pya

BASE = "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"
GDS_PATH = f"{BASE}/gds/EDUREG8_OS0014_STAGE9_CANDIDATE.gds"
LYRDB_PATH = f"{BASE}/drc/fullchip_eco_drc.lyrdb"
IN_DEF  = f"{BASE}/routing/edureg8_eco_route.def"
OUT_DEF = f"{BASE}/routing/edureg8_eco_route_s7clean.def"

ly = pya.Layout()
ly.read(GDS_PATH)
top = ly.cell("EDUREG8_OS0014_FINAL")

reg_diff = pya.Region(top.begin_shapes_rec(ly.layer(2, 0)))
reg_poly = pya.Region(top.begin_shapes_rec(ly.layer(4, 0)))
reg_cont = pya.Region(top.begin_shapes_rec(ly.layer(7, 0)))
reg_m1   = pya.Region(top.begin_shapes_rec(ly.layer(8, 0)))
reg_v1   = pya.Region(top.begin_shapes_rec(ly.layer(9, 0)))
reg_m2   = pya.Region(top.begin_shapes_rec(ly.layer(10, 0)))

forb_poly = reg_poly.sized(1199)
forb_cont = reg_cont.sized(1499)
diff_inner = reg_diff.sized(-750)
diff_outer = reg_diff.sized(750)

def path_region(pts, hw):
    r = pya.Region()
    for (x0, y0), (x1, y1) in zip(pts, pts[1:]):
        r.insert(pya.Box(min(x0, x1) - hw, min(y0, y1) - hw, max(x0, x1) + hw, max(y0, y1) + hw))
    return r

def l_paths(p0, p1):
    x0, y0 = p0; x1, y1 = p1
    if x0 == x1 or y0 == y1: return [[p0, p1]]
    return [[p0, (x1, y0), p1], [p0, (x0, y1), p1]]

def connected_component(region, pt_box):
    cur = region & pya.Region(pt_box)
    if cur.is_empty(): return cur
    while True:
        nxt = region.interacting(cur)
        if nxt.count() == cur.count(): return nxt
        cur = nxt

def_txt = open(IN_DEF).read()
ms = re.search(r"(^NETS\s+\d+\s*;\n)(.*?)(^END NETS)", def_txt, re.M | re.S)
nets_pre, nets_body, nets_post = ms.group(1), ms.group(2), ms.group(3)
net_entries = nets_body.split(";\n")

all_vias = []
for idx, ent in enumerate(net_entries):
    for m in re.finditer(r"\(\s*([-\d]+)\s+([-\d]+)\s*\)\s+VIA12\b", ent):
        all_vias.append((int(m.group(1)), int(m.group(2)), idx))

items = ET.parse(LYRDB_PATH).getroot().findall("./items/item")
vias_todo = set()
for it in items:
    cat = it.findtext("category")
    nums = [float(x) for x in re.findall(r"[-+]?\d*\.\d+|\d+", it.findtext("values/value"))]
    cx = round((min(nums[0::2]) + max(nums[0::2])) * 500)
    cy = round((min(nums[1::2]) + max(nums[1::2])) * 500)
    best = min(all_vias, key=lambda v: abs(v[0] - cx) + abs(v[1] - cy))
    if abs(best[0] - cx) + abs(best[1] - cy) <= 4000:
        vias_todo.add(best)
    else:
        print("NON-VIA MARKER:", cat, it.findtext("values/value"))

print(f"Unique offending VIA12s: {len(vias_todo)}")

fixed = 0
failed = []
for vx, vy, entry_idx in sorted(vias_todo):
    qbox = pya.Box(vx - 20000, vy - 20000, vx + 20000, vy + 20000)
    qreg = pya.Region(qbox)
    loc_m1 = reg_m1 & qreg
    loc_m2 = reg_m2 & qreg
    loc_v1 = reg_v1 & qreg
    loc_poly = forb_poly & qreg
    loc_cont = forb_cont & qreg
    loc_di = diff_inner & qreg
    loc_do = diff_outer & qreg

    cur_via = pya.Region(pya.Box(vx - 750, vy - 750, vx + 750, vy + 750))
    other_v1 = (loc_v1 - cur_via).sized(1499)
    seed = pya.Box(vx - 100, vy - 100, vx + 100, vy + 100)
    net_m1 = connected_component(loc_m1, seed)
    net_m2 = connected_component(loc_m2, seed)
    other_m1_forb = (loc_m1 - net_m1).sized(1499)
    other_m2_forb = (loc_m2 - net_m2).sized(1699)

    chosen = None
    # Pass 1: 50 DBU fine search within +/-3000 x +/-3500; Pass 2: 250 DBU out to +/-18000
    for step, rx, ry in [(50, 3000, 3500), (250, 18000, 18000)]:
        cands = []
        for dx in range(-rx, rx + 1, step):
            for dy in range(-ry, ry + 1, step):
                if dx == 0 and dy == 0: continue
                cands.append((abs(dx) + abs(dy), vx + dx, vy + dy))
        cands.sort()
        for _, nx, ny in cands:
            vbox = pya.Region(pya.Box(nx - 750, ny - 750, nx + 750, ny + 750))
            if vbox.interacting(loc_poly) or vbox.interacting(loc_cont) or vbox.interacting(other_v1):
                continue
            pt = pya.Region(pya.Box(nx, ny, nx + 1, ny + 1))
            if pt.interacting(loc_do) and not pt.inside(loc_di):
                continue
            pad = pya.Region(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
            if pad.interacting(other_m1_forb) or pad.interacting(other_m2_forb):
                continue
            m1_ok = None
            for lp in l_paths((vx, vy), (nx, ny)):
                if not (path_region(lp, 1200) - net_m1).interacting(other_m1_forb):
                    m1_ok = lp; break
            if not m1_ok: continue
            m2_ok = None
            for lp in l_paths((nx, ny), (vx, vy)):
                if not (path_region(lp, 1250) - net_m2).interacting(other_m2_forb):
                    m2_ok = lp; break
            if not m2_ok: continue
            chosen = (nx, ny, m1_ok, m2_ok)
            break
        if chosen:
            break

    if not chosen:
        failed.append((vx, vy))
        continue

    nx, ny, m1_pts, m2_pts = chosen
    pat = rf"\(\s*{vx}\s+{vy}\s*\)\s+VIA12\b"
    m1_str = " ".join(f"( {x} {y} )" for x, y in m1_pts)
    m2_str = " ".join(f"( {x} {y} )" for x, y in m2_pts)
    repl = f"{m1_str} VIA12\n      NEW metal2 {m2_str}"
    net_entries[entry_idx] = re.sub(pat, repl, net_entries[entry_idx], count=1)

    reg_v1 = (reg_v1 - cur_via) + pya.Region(pya.Box(nx - 750, ny - 750, nx + 750, ny + 750))
    reg_m1 = reg_m1 + path_region(m1_pts, 1200) + pya.Region(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
    reg_m2 = reg_m2 + path_region(m2_pts, 1250) + pya.Region(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
    fixed += 1

def_out = def_txt[:ms.start()] + nets_pre + ";\n".join(net_entries) + nets_post + def_txt[ms.end():]
open(OUT_DEF, "w").write(def_out)
print(f"Stage 7 Relocated VIA12s: {fixed}/{len(vias_todo)}, Failed: {len(failed)}")
for x in failed:
    print("  FAILED:", x)
