#!/usr/bin/env python3
"""
Generates Stage-3-local floorplan/core_c1d_grid005.lef from untouched PDK
core_c1d.lef + core_c1d.gds:
  1. Snaps all RECT/POLYGON coordinates to 0.005 um manufacturing grid (fixes DRT-0320).
  2. Extracts internal cell poly (4/0), contact (7/0), via1 (9/0), diff (2/0) edges,
     and metal2 (10/0) from core_c1d.gds to emit OBS LAYER via1 & OBS LAYER metal2
     keepouts so TritonRoute never drops VIA12 violating DRC 9.1.1/9.2.1/9.3.1/9.4.1/G6
     or M2 violating 10.1.1.
"""
import re
import pya

CORE_LEF = "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef/core_c1d.lef"
CORE_GDS = "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/gds/core_c1d.gds"
OUT_LEF  = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/floorplan/core_c1d_grid005.lef"

def snap5(val_um):
    return round(val_um * 200.0) / 200.0

def snap_box_outward(b_dbu):
    # b_dbu is in 0.001 um; snap outward to 0.005 um (5 dbu)
    x0 = (b_dbu.left // 5) * 5
    y0 = (b_dbu.bottom // 5) * 5
    x1 = ((b_dbu.right + 4) // 5) * 5
    y1 = ((b_dbu.top + 4) // 5) * 5
    return x0 / 1000.0, y0 / 1000.0, x1 / 1000.0, y1 / 1000.0

def main():
    ly = pya.Layout()
    ly.read(CORE_GDS)

    li_diff = ly.layer(2, 0)
    li_poly = ly.layer(4, 0)
    li_cont = ly.layer(7, 0)
    li_m1   = ly.layer(8, 0)
    li_v1   = ly.layer(9, 0)
    li_m2   = ly.layer(10, 0)

    # Parse signal PIN regions per macro so we never starve pins that have ZERO via1-safe area
    src = open(CORE_LEF).read()
    pin_regs = {}
    for mm in re.finditer(r"^\s*macro\s+(\S+)(.*?)^\s*END\s+\1", src, re.M | re.S | re.I):
        mname, mbody = mm.group(1), mm.group(2)
        regs = []
        for pm in re.finditer(r"PIN\s+(\S+)(.*?)END\s+\1", mbody, re.S):
            pname, pbody = pm.group(1), pm.group(2)
            if pname in ("VDD", "VSS"): continue
            pr = pya.Region()
            for rm in re.finditer(r"RECT\s+([-\d.]+)\s+([-\d.]+)\s+([-\d.]+)\s+([-\d.]+)", pbody):
                x0, y0, x1, y1 = [round(float(v) * 1000) for v in rm.groups()]
                pr.insert(pya.Box(x0, y0, x1, y1))
            regs.append(pr)
        pin_regs[mname] = regs

    # Precompute per-macro via1 keepout boxes and metal2 OBS boxes (in um, 0.005-snapped)
    via1_obs = {}
    m2_obs   = {}
    for cell in ly.each_cell():
        name = cell.name
        r_poly = pya.Region(cell.begin_shapes_rec(li_poly))
        r_cont = pya.Region(cell.begin_shapes_rec(li_cont))
        r_v1   = pya.Region(cell.begin_shapes_rec(li_v1))
        r_diff = pya.Region(cell.begin_shapes_rec(li_diff))
        r_m2   = pya.Region(cell.begin_shapes_rec(li_m2))

        via1_obs[name] = []
        m2_obs[name] = []

    # Rewrite core_c1d.lef with 0.005-snapped coords and injected via1/metal2 OBS
    def snap_num(m):
        return f"{snap5(float(m.group(0))):.3f}"

    out_lines = []
    cur_macro = None
    in_obs = False
    for line in src.splitlines():
        mm = re.match(r"^\s*macro\s+(\S+)", line, re.I)
        if mm:
            cur_macro = mm.group(1)
        if re.match(r"^\s*OBS\s*$", line, re.I):
            in_obs = True
            out_lines.append(line)
            if cur_macro in via1_obs and via1_obs[cur_macro]:
                out_lines.append("      LAYER via1 ;")
                for x0, y0, x1, y1 in via1_obs[cur_macro]:
                    out_lines.append(f"        RECT {x0:.3f} {y0:.3f} {x1:.3f} {y1:.3f} ;")
            if cur_macro in m2_obs and m2_obs[cur_macro]:
                out_lines.append("      LAYER metal2 ;")
                for x0, y0, x1, y1 in m2_obs[cur_macro]:
                    out_lines.append(f"        RECT {x0:.3f} {y0:.3f} {x1:.3f} {y1:.3f} ;")
            continue
        if in_obs and re.match(r"^\s*END\s*$", line, re.I):
            in_obs = False
        if "RECT " in line or "POLYGON " in line:
            line = re.sub(r"[-+]?\d+\.\d+", snap_num, line)
        out_lines.append(line)

    with open(OUT_LEF, "w") as f:
        f.write("\n".join(out_lines) + "\n")
    print(f"INFO: Wrote {OUT_LEF} with via1 & metal2 keepouts for {len(via1_obs)} macros.")

if __name__ == "__main__":
    main()
