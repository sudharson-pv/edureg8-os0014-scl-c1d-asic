import pya
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE5_CANDIDATE.gds"
ly = pya.Layout(); ly.read(GDS_PATH); top = ly.cell("EDUREG8_OS0014_FINAL")
reg_m1 = pya.Region(top.begin_shapes_rec(ly.layer(8,0)))
reg_m2 = pya.Region(top.begin_shapes_rec(ly.layer(10,0)))
reg_poly = pya.Region(top.begin_shapes_rec(ly.layer(4,0))).sized(1199)
reg_cont = pya.Region(top.begin_shapes_rec(ly.layer(7,0))).sized(1499)
reg_diff = pya.Region(top.begin_shapes_rec(ly.layer(2,0)))
di = reg_diff.sized(-750); do = reg_diff.sized(750)
def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c
for vx, vy in [(2409910,4256000)]:
    q = pya.Region(pya.Box(vx-5000,vy-5000,vx+5000,vy+5000))
    lm1 = reg_m1 & q; lm2 = reg_m2 & q
    seed = pya.Box(vx-100,vy-100,vx+100,vy+100)
    nm1 = cc(lm1, seed); nm2 = cc(lm2, seed)
    om1 = (lm1 - nm1).sized(1499); om2 = (lm2 - nm2).sized(1699)
    # Test dy = -950 (or -750) straight down in Y
    hits = []
    for dx in range(-1500, 1501, 50):
      for dy in range(-3000, 3001, 50):
        nx, ny = vx + dx, vy + dy
        vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
        if vb.interacting(reg_poly & q) or vb.interacting(reg_cont & q): continue
        pt = pya.Region(pya.Box(nx,ny,nx+1,ny+1))
        if pt.interacting(do & q) and not pt.inside(di & q): continue
        pad = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
        if pad.interacting(om1) or pad.interacting(om2): continue
        hits.append((dx, dy))
    print(f"({vx},{vy}): legal straight-Y dy offsets = {hits[:10]} (total {len(hits)})")
