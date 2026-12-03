import pya
GDS = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE7_CANDIDATE.gds"
ly = pya.Layout(); ly.read(GDS); top = ly.cell("EDUREG8_OS0014_FINAL")
vx, vy = 2589300, 3382000
q = pya.Region(pya.Box(vx-6000,vy-6000,vx+6000,vy+6000))
fp = (pya.Region(top.begin_shapes_rec(ly.layer(4,0))) & q).sized(1199)
fc = (pya.Region(top.begin_shapes_rec(ly.layer(7,0))) & q).sized(1499)
rd = pya.Region(top.begin_shapes_rec(ly.layer(2,0))) & q
di = rd.sized(-750); do = rd.sized(750)
rm1 = pya.Region(top.begin_shapes_rec(ly.layer(8,0))) & q
rm2 = pya.Region(top.begin_shapes_rec(ly.layer(10,0))) & q
def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c
nm1 = cc(rm1, pya.Box(vx-100,vy-100,vx+100,vy+100))
nm2 = cc(rm2, pya.Box(vx-100,vy-100,vx+100,vy+100))
om1 = (rm1-nm1).sized(1499); om2 = (rm2-nm2).sized(1699)
for dx in range(-3000, 3001, 500):
    for dy in range(-5000, -1500, 500):
        nx, ny = vx+dx, vy+dy
        vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
        if vb.interacting(fp) or vb.interacting(fc): continue
        pt = pya.Region(pya.Box(nx,ny,nx+1,ny+1))
        if pt.interacting(do) and not pt.inside(di): continue
        pad = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
        if not pad.interacting(om1) and not pad.interacting(om2):
            print("CLEAN_2589:", (nx, ny), "d=", (dx, dy))
            break
