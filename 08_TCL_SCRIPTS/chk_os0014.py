import pya
ly=pya.Layout(); ly.read("/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/gds/OS0014.gds")
for c in ly.each_cell(): print("CELL:", repr(c.name), "bbox_um:", c.bbox().left/1000, c.bbox().bottom/1000, c.bbox().right/1000, c.bbox().top/1000)
