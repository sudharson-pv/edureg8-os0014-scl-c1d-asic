import pya
GDS = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE7_CANDIDATE.gds"
ly = pya.Layout(); ly.read(GDS); top = ly.cell("EDUREG8_OS0014_FINAL")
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
    lm2 = reg_m2 & q
    nm2 = cc(lm2, pya.Box(vx-100,vy-100,vx+100,vy+100))
    print(f"({vx},{vy}) om2:", [str(p.bbox()) for p in (lm2 - nm2).each()])
