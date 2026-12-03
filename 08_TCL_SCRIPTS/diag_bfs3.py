import pya
from collections import deque
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE5_CANDIDATE.gds"
ly = pya.Layout(); ly.read(GDS_PATH); top = ly.cell("EDUREG8_OS0014_FINAL")
reg_m1 = pya.Region(top.begin_shapes_rec(ly.layer(8,0)))
reg_m2 = pya.Region(top.begin_shapes_rec(ly.layer(10,0)))
reg_poly = pya.Region(top.begin_shapes_rec(ly.layer(4,0))).sized(1205)
reg_cont = pya.Region(top.begin_shapes_rec(ly.layer(7,0))).sized(1505)
reg_diff = pya.Region(top.begin_shapes_rec(ly.layer(2,0)))
di = reg_diff.sized(-755); do = reg_diff.sized(755)
def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c
def bfs(start, step, rad, hw, net_reg, forb_reg):
    par = {start: None}; q = deque([start]); sx, sy = start
    while q:
        x, y = q.popleft()
        for dx, dy in ((step,0),(-step,0),(0,step),(0,-step)):
            nx, ny = x+dx, y+dy
            if abs(nx-sx)>rad or abs(ny-sy)>rad or (nx,ny) in par: continue
            seg = pya.Region(pya.Box(min(x,nx)-hw,min(y,ny)-hw,max(x,nx)+hw,max(y,ny)+hw)) - net_reg
            if not seg.interacting(forb_reg):
                par[(nx,ny)] = (x,y); q.append((nx,ny))
    return par
for vx, vy in [(612970,2406000),(979050,2698000),(1012980,2406000)]:
    q = pya.Region(pya.Box(vx-25000,vy-25000,vx+25000,vy+25000))
    lm1 = reg_m1 & q; lm2 = reg_m2 & q
    seed = pya.Box(vx-100,vy-100,vx+100,vy+100)
    nm1 = cc(lm1, seed); nm2 = cc(lm2, seed)
    om1 = (lm1 - nm1).sized(1505); om2 = (lm2 - nm2).sized(1705)
    p1 = bfs((vx,vy), 200, 12000, 1200, nm1, om1)
    p2 = bfs((vx,vy), 200, 12000, 1250, nm2, om2)
    common = set(p1.keys()) & set(p2.keys())
    feol_ok = 0
    for nx, ny in common:
        if (nx, ny) == (vx, vy): continue
        vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
        if vb.interacting(reg_poly & q) or vb.interacting(reg_cont & q): continue
        pt = pya.Region(pya.Box(nx,ny,nx+1,ny+1))
        if pt.interacting(do & q) and not pt.inside(di & q): continue
        pad = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
        if pad.interacting(om1) or pad.interacting(om2): continue
        feol_ok += 1
    print(f"({vx},{vy}): m1={len(p1)}, m2={len(p2)}, common={len(common)}, feol+pad_ok={feol_ok}")
