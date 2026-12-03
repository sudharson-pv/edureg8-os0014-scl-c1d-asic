import re, pya
from collections import deque

BASE = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"
GDS_PATH = f"{BASE}/gds/EDUREG8_OS0014_STAGE5_CANDIDATE.gds"
IN_DEF  = f"{BASE}/routing/edureg8_eco_route_stage5_iter2.def"
OUT_DEF = f"{BASE}/routing/edureg8_eco_route_stage5_iter3.def"

ly = pya.Layout(); ly.read(GDS_PATH); top = ly.cell("EDUREG8_OS0014_FINAL")
vx, vy = 2409910, 4256000
q = pya.Region(pya.Box(vx-15000, vy-15000, vx+15000, vy+15000))
reg_diff = pya.Region(top.begin_shapes_rec(ly.layer(2,0))) & q
reg_poly = (pya.Region(top.begin_shapes_rec(ly.layer(4,0))) & q).sized(1199)
reg_cont = (pya.Region(top.begin_shapes_rec(ly.layer(7,0))) & q).sized(1499)
reg_m1   = pya.Region(top.begin_shapes_rec(ly.layer(8,0))) & q
reg_v1   = pya.Region(top.begin_shapes_rec(ly.layer(9,0))) & q
reg_m2   = pya.Region(top.begin_shapes_rec(ly.layer(10,0))) & q

di = reg_diff.sized(-750); do = reg_diff.sized(750)
cur_via = pya.Region(pya.Box(vx-750, vy-750, vx+750, vy+750))
other_v1 = (reg_v1 - cur_via).sized(1499)

def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c

seed = pya.Box(vx-100, vy-100, vx+100, vy+100)
nm1 = cc(reg_m1, seed); nm2 = cc(reg_m2, seed)
om1 = (reg_m1 - nm1).sized(1499); om2 = (reg_m2 - nm2).sized(1699)

def path_reg(pts, hw):
    r = pya.Region()
    for (x0, y0), (x1, y1) in zip(pts, pts[1:]):
        r.insert(pya.Box(min(x0,x1)-hw, min(y0,y1)-hw, max(x0,x1)+hw, max(y0,y1)+hw))
    return r

def l_paths(p0, p1):
    x0, y0 = p0; x1, y1 = p1
    if x0 == x1 or y0 == y1: return [[p0, p1]]
    return [[p0, (x1, y0), p1], [p0, (x0, y1), p1]]

# Search wider +/-12000 in 50 DBU steps
cands = []
for dx in range(-10000, 10001, 100):
    for dy in range(-10000, 10001, 50):
        if dx == 0 and dy == 0: continue
        cands.append((abs(dx)+abs(dy), vx+dx, vy+dy))
cands.sort()

chosen = None
for _, nx, ny in cands:
    vb = pya.Region(pya.Box(nx-750, ny-750, nx+750, ny+750))
    if vb.interacting(reg_poly) or vb.interacting(reg_cont) or vb.interacting(other_v1): continue
    pt = pya.Region(pya.Box(nx, ny, nx+1, ny+1))
    if pt.interacting(do) and not pt.inside(di): continue
    pad = pya.Region(pya.Box(nx-1250, ny-1250, nx+1250, ny+1250))
    if pad.interacting(om1) or pad.interacting(om2): continue
    m1_ok = None
    for lp in l_paths((vx, vy), (nx, ny)):
        if not (path_reg(lp, 1200) - nm1).interacting(om1):
            m1_ok = lp; break
    if not m1_ok: continue
    m2_ok = None
    for lp in l_paths((nx, ny), (vx, vy)):
        if not (path_reg(lp, 1250) - nm2).interacting(om2):
            m2_ok = lp; break
    if not m2_ok: continue
    chosen = (nx, ny, m1_ok, m2_ok)
    break

print("Chosen:", chosen)
if chosen:
    nx, ny, m1_pts, m2_pts = chosen
    def_txt = open(IN_DEF).read()
    m1_str = " ".join(f"( {x} {y} )" for x, y in m1_pts)
    m2_str = " ".join(f"( {x} {y} )" for x, y in m2_pts)
    repl = f"{m1_str} VIA12\n      NEW metal2 {m2_str}"
    def_out = re.sub(rf"\(\s*{vx}\s+{vy}\s*\)\s+VIA12\b", repl, def_txt, count=1)
    open(OUT_DEF, "w").write(def_out)
    print("Wrote", OUT_DEF)
