import pya
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE5_CANDIDATE.gds"
ly = pya.Layout(); ly.read(GDS_PATH); top = ly.cell("EDUREG8_OS0014_FINAL")
reg_m1 = pya.Region(top.begin_shapes_rec(ly.layer(8,0)))
reg_poly = pya.Region(top.begin_shapes_rec(ly.layer(4,0))).sized(1200)
reg_cont = pya.Region(top.begin_shapes_rec(ly.layer(7,0))).sized(1500)
def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c
for vx, vy in [(612970,2406000),(979050,2698000),(1012980,2406000),(1564490,1042000),(1568830,652000)]:
    q = pya.Region(pya.Box(vx-6000,vy-6000,vx+6000,vy+6000))
    lm1 = reg_m1 & q
    seed = pya.Box(vx-100,vy-100,vx+100,vy+100)
    nm1 = cc(lm1, seed)
    om1 = (lm1 - nm1).sized(1500)
    # Check 50 DBU grid inside nm1 bbox
    b = nm1.bbox()
    feol_in_pin = 0
    for nx in range(b.left, b.right+1, 50):
        for ny in range(b.bottom, b.top+1, 50):
            vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
            if not vb.interacting(reg_poly & q) and not vb.interacting(reg_cont & q):
                pad = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
                if not pad.interacting(om1):
                    feol_in_pin += 1
    print(f"({vx},{vy}): pin_bbox=({b.left},{b.bottom})-({b.right},{b.top}) w={(b.right-b.left)/1000:.2f} h={(b.top-b.bottom)/1000:.2f}, feol+m1_ok_50dbu={feol_in_pin}")
