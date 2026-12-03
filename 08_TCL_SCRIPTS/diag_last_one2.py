import pya
from collections import deque
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE5_CANDIDATE.gds"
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
# Check fine 50 DBU FEOL+M1_pad+M2_pad spots
hits = []
for dx in range(-15000, 15001, 200):
    for dy in range(-15000, 15001, 200):
        nx, ny = vx+dx, vy+dy
        vb = pya.Region(pya.Box(nx-750, ny-750, nx+750, ny+750))
        if vb.interacting(reg_poly) or vb.interacting(reg_cont) or vb.interacting(other_v1): continue
        pt = pya.Region(pya.Box(nx, ny, nx+1, ny+1))
        if pt.interacting(do) and not pt.inside(di): continue
        pad = pya.Region(pya.Box(nx-1250, ny-1250, nx+1250, ny+1250))
        m1_ok = not pad.interacting(om1)
        m2_ok = not pad.interacting(om2)
        if m1_ok and m2_ok:
            hits.append((dx, dy))
print(f"Legal FEOL+M1+M2 pad spots within +/-4um: {len(hits)}, sample={hits[:10]}")
