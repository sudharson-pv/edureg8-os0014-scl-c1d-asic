import pya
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
for vx, vy in [(612970,2406000),(979050,2698000),(1012980,2406000),(1564490,1042000),(1568830,652000)]:
    q = pya.Region(pya.Box(vx-25000,vy-25000,vx+25000,vy+25000))
    lm1 = reg_m1 & q; lm2 = reg_m2 & q
    seed = pya.Box(vx-100,vy-100,vx+100,vy+100)
    nm1 = cc(lm1, seed); nm2 = cc(lm2, seed)
    om1 = (lm1 - nm1).sized(1505); om2 = (lm2 - nm2).sized(1705)
    feol_ok = m1_ok = m2_ok = both_ok = 0
    for dx in range(-25000, 25001, 500):
        for dy in range(-25000, 25001, 500):
            nx, ny = vx+dx, vy+dy
            vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
            if vb.interacting(reg_poly & q) or vb.interacting(reg_cont & q): continue
            pt = pya.Region(pya.Box(nx,ny,nx+1,ny+1))
            if pt.interacting(do & q) and not pt.inside(di & q): continue
            feol_ok += 1
            p1 = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
            if not p1.interacting(om1): m1_ok += 1
            if not p1.interacting(om2): m2_ok += 1
            if not p1.interacting(om1) and not p1.interacting(om2): both_ok += 1
    print(f"({vx},{vy}): feol_ok={feol_ok}, m1_pad_ok={m1_ok}, m2_pad_ok={m2_ok}, both_pad_ok={both_ok}")
