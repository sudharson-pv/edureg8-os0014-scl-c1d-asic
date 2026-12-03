import pya
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/EDUREG8_OS0014_STAGE5_CANDIDATE.gds"
ly = pya.Layout(); ly.read(GDS_PATH); top = ly.cell("EDUREG8_OS0014_FINAL")
vx, vy = 2409910, 4256000
q = pya.Region(pya.Box(vx-5000, vy-5000, vx+5000, vy+5000))
reg_m1 = pya.Region(top.begin_shapes_rec(ly.layer(8,0))) & q
reg_m2 = pya.Region(top.begin_shapes_rec(ly.layer(10,0))) & q
def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c
seed = pya.Box(vx-100, vy-100, vx+100, vy+100)
nm1 = cc(reg_m1, seed); nm2 = cc(reg_m2, seed)
print("nm1 bboxes:", [str(p.bbox()) for p in nm1.each()])
print("om1 bboxes:", [str(p.bbox()) for p in (reg_m1 - nm1).each()])
print("om2 bboxes:", [str(p.bbox()) for p in (reg_m2 - nm2).each()])
