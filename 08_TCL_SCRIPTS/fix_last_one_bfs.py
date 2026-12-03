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

def bfs(start, step, rad, hw, net_reg, forb_reg):
    par = {start: None}; qd = deque([start]); sx, sy = start
    while qd:
        x, y = qd.popleft()
        for dx, dy in ((step,0),(-step,0),(0,step),(0,-step)):
            nx, ny = x+dx, y+dy
            if abs(nx-sx)>rad or abs(ny-sy)>rad or (nx,ny) in par: continue
            seg = pya.Region(pya.Box(min(x,nx)-hw,min(y,ny)-hw,max(x,nx)+hw,max(y,ny)+hw)) - net_reg
            if not seg.interacting(forb_reg):
                par[(nx,ny)] = (x,y); qd.append((nx,ny))
    return par

def simplify(pts):
    out = [pts[0]]
    for p in pts[1:]:
        if p == out[-1]: continue
        if len(out)>=2 and ((out[-2][0]==out[-1][0]==p[0]) or (out[-2][1]==out[-1][1]==p[1])):
            out[-1] = p; continue
        out.append(p)
    return out

def recon(par, node):
    p = []
    while node is not None: p.append(node); node = par[node]
    p.reverse()
    return simplify(p)

for step in (250, 200, 100):
    p1 = bfs((vx, vy), step, 12000, 1200, nm1, om1)
    p2 = bfs((vx, vy), step, 12000, 1250, nm2, om2)
    common = sorted((set(p1.keys()) & set(p2.keys())) - {(vx, vy)}, key=lambda p: abs(p[0]-vx)+abs(p[1]-vy))
    print(f"step={step}: m1={len(p1)}, m2={len(p2)}, common={len(common)}")
    chosen = None
    for nx, ny in common:
        vb = pya.Region(pya.Box(nx-750, ny-750, nx+750, ny+750))
        if vb.interacting(reg_poly) or vb.interacting(reg_cont) or vb.interacting(other_v1): continue
        pt = pya.Region(pya.Box(nx, ny, nx+1, ny+1))
        if pt.interacting(do) and not pt.inside(di): continue
        pad = pya.Region(pya.Box(nx-1250, ny-1250, nx+1250, ny+1250))
        if pad.interacting(om1) or pad.interacting(om2): continue
        chosen = (nx, ny, recon(p1, (nx, ny)), recon(p2, (nx, ny))[::-1])
        break
    if chosen:
        print("CHOSEN:", chosen)
        nx, ny, m1_pts, m2_pts = chosen
        def_txt = open(IN_DEF).read()
        m1_str = " ".join(f"( {x} {y} )" for x, y in m1_pts)
        m2_str = " ".join(f"( {x} {y} )" for x, y in m2_pts)
        repl = f"{m1_str} VIA12\n      NEW metal2 {m2_str}"
        def_out = re.sub(rf"\(\s*{vx}\s+{vy}\s*\)\s+VIA12\b", repl, def_txt, count=1)
        open(OUT_DEF, "w").write(def_out)
        print("Wrote", OUT_DEF)
        break
