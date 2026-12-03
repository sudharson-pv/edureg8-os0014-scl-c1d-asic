import pya
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE5_CANDIDATE.gds"
ly = pya.Layout(); ly.read(GDS_PATH); top = ly.cell("EDUREG8_OS0014_FINAL")
reg_m1 = pya.Region(top.begin_shapes_rec(ly.layer(8,0)))
reg_m2 = pya.Region(top.begin_shapes_rec(ly.layer(10,0)))
def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c
for vx, vy in [(612970,2406000),(979050,2698000),(1012980,2406000)]:
    q = pya.Region(pya.Box(vx-15000,vy-15000,vx+15000,vy+15000))
    lm1 = reg_m1 & q; lm2 = reg_m2 & q
    seed = pya.Box(vx-100,vy-100,vx+100,vy+100)
    nm1 = cc(lm1, seed); nm2 = cc(lm2, seed)
    om1 = (lm1 - nm1).sized(1505); om2 = (lm2 - nm2).sized(1705)
    print(f"=== ({vx},{vy}) ===")
    for d in [(500,0),(-500,0),(0,500),(0,-500),(1000,0),(-1000,0),(0,1000),(0,-1000)]:
        nx, ny = vx+d[0], vy+d[1]
        s1 = pya.Region(pya.Box(min(vx,nx)-1200,min(vy,ny)-1200,max(vx,nx)+1200,max(vy,ny)+1200)) - nm1
        s2 = pya.Region(pya.Box(min(vx,nx)-1250,min(vy,ny)-1250,max(vx,nx)+1250,max(vy,ny)+1250)) - nm2
        print(f"  d={d}: m1_hit={s1.interacting(om1)}, m2_hit={s2.interacting(om2)}")
