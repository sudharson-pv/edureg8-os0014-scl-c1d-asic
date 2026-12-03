import pya
GDS = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE7_CANDIDATE.gds"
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
for vx, vy in [(942900,3958000),(2589300,3382000)]:
    q = pya.Region(pya.Box(vx-6000,vy-6000,vx+6000,vy+6000))
    fp = reg_poly & q; fc = reg_cont & q; qdi = di & q; qdo = do & q
    ov1 = ((reg_v1 & q) - pya.Region(pya.Box(vx-750,vy-750,vx+750,vy+750))).sized(1499)
    lm1 = reg_m1 & q; lm2 = reg_m2 & q
    nm1 = cc(lm1, pya.Box(vx-100,vy-100,vx+100,vy+100))
    nm2 = cc(lm2, pya.Box(vx-100,vy-100,vx+100,vy+100))
    om1 = (lm1 - nm1).sized(1499); om2 = (lm2 - nm2).sized(1699)
    print(f"=== ({vx},{vy}) ===")
    print("  om1:", [str(p.bbox()) for p in (lm1-nm1).each()])
    for dx in range(-2000, 2001, 500):
        for dy in range(-2000, 2001, 500):
            nx, ny = vx+dx, vy+dy
            vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
            if vb.interacting(fp) or vb.interacting(fc) or vb.interacting(ov1): continue
            pt = pya.Region(pya.Box(nx,ny,nx+1,ny+1))
            if pt.interacting(qdo) and not pt.inside(qdi): continue
            pad = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
            if not pad.interacting(om1) and not pad.interacting(om2):
                print("  CLEAN_PAD:", (dx, dy))
