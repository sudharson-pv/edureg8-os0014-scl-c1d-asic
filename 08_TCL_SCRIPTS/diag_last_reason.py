import pya
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE5_CANDIDATE.gds"
ly = pya.Layout(); ly.read(GDS_PATH); top = ly.cell("EDUREG8_OS0014_FINAL")
vx, vy = 2409910, 4256000
q = pya.Region(pya.Box(vx-5000, vy-5000, vx+5000, vy+5000))
reg_poly = (pya.Region(top.begin_shapes_rec(ly.layer(4,0))) & q).sized(1199)
reg_cont = (pya.Region(top.begin_shapes_rec(ly.layer(7,0))) & q).sized(1499)
reg_m1   = pya.Region(top.begin_shapes_rec(ly.layer(8,0))) & q
reg_v1   = pya.Region(top.begin_shapes_rec(ly.layer(9,0))) & q
reg_m2   = pya.Region(top.begin_shapes_rec(ly.layer(10,0))) & q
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
for dy in (-1000, -750, -500, -250, 0, 250, 500, 750, 1000):
    nx, ny = vx, vy+dy
    vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
    pad = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
    print(f"dy={dy:5d}: poly={bool(vb.interacting(reg_poly))} cont={bool(vb.interacting(reg_cont))} v1={bool(vb.interacting(other_v1))} m1={bool(pad.interacting(om1))} m2={bool(pad.interacting(om2))}")
