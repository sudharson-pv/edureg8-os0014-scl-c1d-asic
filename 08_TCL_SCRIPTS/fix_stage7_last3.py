import re, pya
from collections import deque

BASE = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"
GDS = f"{BASE}/gds/EDUREG8_OS0014_STAGE7_CANDIDATE.gds"
IN_DEF = f"{BASE}/routing/edureg8_eco_route_s7final.def"
OUT_DEF = f"{BASE}/routing/edureg8_eco_route_s7zero.def"

ly = pya.Layout(); ly.read(GDS); top = ly.cell("EDUREG8_OS0014_FINAL")
reg_diff = pya.Region(top.begin_shapes_rec(ly.layer(2,0)))
reg_poly = pya.Region(top.begin_shapes_rec(ly.layer(4,0))).sized(1199)
reg_cont = pya.Region(top.begin_shapes_rec(ly.layer(7,0))).sized(1499)
reg_m1 = pya.Region(top.begin_shapes_rec(ly.layer(8,0)))
reg_v1 = pya.Region(top.begin_shapes_rec(ly.layer(9,0)))
reg_m2 = pya.Region(top.begin_shapes_rec(ly.layer(10,0)))
di = reg_diff.sized(-750); do = reg_diff.sized(750)

def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c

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

def_txt = open(IN_DEF).read()

# 1. Fix (1657300, 652000) by shifting _0371_[2] M2 1661100 -> 1661300 (+0.20um) and via -> (1657300, 651850)
m371 = re.search(r"(^\s*-\s+_0371_\[2\]\b.*?;)", def_txt, re.M | re.S)
if m371:
    def_txt = def_txt.replace(m371.group(1), m371.group(1).replace("1661100", "1661300"), 1)
    print("Shifted _0371_[2] 1661100 -> 1661300")
def_txt = def_txt.replace(
    "( 1657300 652000 ) VIA12",
    "( 1657300 652000 ) ( 1657300 651850 ) VIA12\n      NEW metal2 ( 1657300 651850 ) ( 1657300 652000 )",
    1
)
print("Relocated (1657300, 652000) -> (1657300, 651850)")

# 2. 2D BFS for (942900, 3958000) and (2589300, 3382000)
for vx, vy in [(942900, 3958000), (2589300, 3382000)]:
    q = pya.Region(pya.Box(vx-15000,vy-15000,vx+15000,vy+15000))
    fp = reg_poly & q; fc = reg_cont & q
    qdi = di & q; qdo = do & q
    cv = pya.Region(pya.Box(vx-750,vy-750,vx+750,vy+750))
    ov1 = ((reg_v1 & q) - cv).sized(1499)
    lm1 = reg_m1 & q; lm2 = reg_m2 & q
    seed = pya.Box(vx-100,vy-100,vx+100,vy+100)
    nm1 = cc(lm1, seed); nm2 = cc(lm2, seed)
    om1 = (lm1 - nm1).sized(1499); om2 = (lm2 - nm2).sized(1699)
    chosen = None
    for step in (500, 250):
        p1 = bfs((vx,vy), step, 12000, 1200, nm1, om1)
        p2 = bfs((vx,vy), step, 12000, 1250, nm2, om2)
        common = sorted((set(p1.keys()) & set(p2.keys())) - {(vx,vy)}, key=lambda p: abs(p[0]-vx)+abs(p[1]-vy))
        for nx, ny in common:
            vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
            if vb.interacting(fp) or vb.interacting(fc) or vb.interacting(ov1): continue
            pt = pya.Region(pya.Box(nx,ny,nx+1,ny+1))
            if pt.interacting(qdo) and not pt.inside(qdi): continue
            pad = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
            if pad.interacting(om1) or pad.interacting(om2): continue
            chosen = (nx, ny, recon(p1, (nx,ny)), recon(p2, (nx,ny))[::-1])
            break
        if chosen: break
    print(f"BFS ({vx},{vy}) -> {chosen}")
    if chosen:
        nx, ny, m1_pts, m2_pts = chosen
        m1_str = " ".join(f"( {x} {y} )" for x, y in m1_pts)
        m2_str = " ".join(f"( {x} {y} )" for x, y in m2_pts)
        repl = f"{m1_str} VIA12\n      NEW metal2 {m2_str}"
        def_txt = re.sub(rf"\(\s*{vx}\s+{vy}\s*\)\s+VIA12\b", repl, def_txt, count=1)

open(OUT_DEF, "w").write(def_txt)
