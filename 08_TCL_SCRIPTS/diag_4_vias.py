import pya
GDS = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE7_CANDIDATE.gds"
ly = pya.Layout(); ly.read(GDS); top = ly.cell("EDUREG8_OS0014_FINAL")
reg_diff = pya.Region(top.begin_shapes_rec(ly.layer(2,0)))
reg_poly = pya.Region(top.begin_shapes_rec(ly.layer(4,0)))
reg_cont = pya.Region(top.begin_shapes_rec(ly.layer(7,0)))
reg_m1 = pya.Region(top.begin_shapes_rec(ly.layer(8,0)))
reg_v1 = pya.Region(top.begin_shapes_rec(ly.layer(9,0)))
reg_m2 = pya.Region(top.begin_shapes_rec(ly.layer(10,0)))
def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c
for vx, vy in [(942900,3958000),(1657300,652000),(2589300,3382000),(2669930,4256000)]:
    q = pya.Region(pya.Box(vx-5000,vy-5000,vx+5000,vy+5000))
    fp = (reg_poly & q).sized(1199); fc = (reg_cont & q).sized(1499)
    di = (reg_diff & q).sized(-750); do = (reg_diff & q).sized(750)
    cv = pya.Region(pya.Box(vx-750,vy-750,vx+750,vy+750))
    ov1 = ((reg_v1 & q) - cv).sized(1499)
    lm1 = reg_m1 & q; lm2 = reg_m2 & q
    seed = pya.Box(vx-100,vy-100,vx+100,vy+100)
    nm1 = cc(lm1, seed); nm2 = cc(lm2, seed)
    om1 = (lm1 - nm1).sized(1499); om2 = (lm2 - nm2).sized(1699)
    feol_only = []; all_ok = []
    for dx in range(-2500, 2501, 50):
        for dy in range(-3000, 3001, 50):
            nx, ny = vx+dx, vy+dy
            vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
            if vb.interacting(fp) or vb.interacting(fc) or vb.interacting(ov1): continue
            pt = pya.Region(pya.Box(nx,ny,nx+1,ny+1))
            if pt.interacting(do) and not pt.inside(di): continue
            pad = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
            m1_hit = bool(pad.interacting(om1)); m2_hit = bool(pad.interacting(om2))
            if not m1_hit: feol_only.append((dx, dy, m2_hit))
            if not m1_hit and not m2_hit: all_ok.append((dx, dy))
    print(f"({vx},{vy}): feol+m1_ok={len(feol_only)} (sample={feol_only[:4]}), all_ok={len(all_ok)} {all_ok[:4]}")
