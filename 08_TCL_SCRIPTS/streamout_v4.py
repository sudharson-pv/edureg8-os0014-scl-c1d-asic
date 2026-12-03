#!/usr/bin/env python3
"""
Stage 3 ECO Step 6: Clean Core & Full-Chip GDSII Stream-Out via KLayout pya
- Zero hardcoded polygon hacks, zero manual via shifts, zero boron bridge patches.
- Renders exact DEF components (N/S/FN/FS via LEF sizes), SPECIALNETS (including
  FOLLOWPINS, rings, straps, VIA arrays), NETS (M1/M2 routing + RECT patches + VIAs),
  and PINS (M2 port polygons + 8/7 & 10/7 LVS labels).
- Merges untouched frame5mmx5mm_OS0014.gds + edureg8_core + OS0014 ->
  EDUREG8_OS0014_STAGE9_CANDIDATE.gds (top cell: EDUREG8_OS0014_FINAL).
"""
import os
import re
import sys
import pya

WORKDIR   = "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"
DEF_PATH  = "/home/echiphub/final_folder/EDUREG8_STAGE10_TAPEOUT_SUBMISSION/eco_v4/edureg8_v4.def"
CORE_LEF  = "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef/core_c1d.lef"
TECH_LEF  = "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef/tech_c1d.lef"
CORE_GDS  = "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/gds/core_c1d.gds"
FRAME_GDS = f"{WORKDIR}/gds/frame5mmx5mm_OS0014.gds"
LOGO_GDS  = f"{WORKDIR}/gds/OS0014.gds"

OUT_CORE  = "/home/echiphub/final_folder/EDUREG8_STAGE10_TAPEOUT_SUBMISSION/eco_v4/edureg8_core_v4.gds"
OUT_CHIP  = "/home/echiphub/final_folder/EDUREG8_STAGE10_TAPEOUT_SUBMISSION/submission/OS0014_EDUREG8_28112026_v4.gds"

LAYER_MAP = {
    "metal1": (8, 0),
    "via1":   (9, 0),
    "metal2": (10, 0),
}
LABEL_MAP = {
    "metal1": (8, 7),
    "metal2": (10, 7),
}
DEFAULT_WIDTH = {
    "metal1": 2400,
    "metal2": 2500,
}

def parse_core_lef_sizes(lef_path):
    sizes = {}
    txt = open(lef_path).read()
    for m in re.finditer(r"^\s*MACRO\s+(\S+)(.*?)^\s*END\s+\1", txt, re.M | re.S | re.I):
        name, body = m.group(1), m.group(2)
        sm = re.search(r"SIZE\s+([\d.]+)\s+BY\s+([\d.]+)\s*;", body, re.I)
        if sm:
            sizes[name] = (round(float(sm.group(1)) * 1000), round(float(sm.group(2)) * 1000))
    return sizes

def parse_tech_lef_vias(lef_path):
    vias = {}
    txt = open(lef_path).read()
    for m in re.finditer(r"^VIA\s+(\S+).*?\n(.*?)^END\s+\1", txt, re.M | re.S):
        vname, body = m.group(1), m.group(2)
        rects = []
        cur_layer = None
        for line in body.splitlines():
            line = line.strip()
            lm = re.match(r"LAYER\s+(\S+)\s*;", line)
            if lm:
                cur_layer = lm.group(1)
            rm = re.match(r"RECT\s+([-\d.]+)\s+([-\d.]+)\s+([-\d.]+)\s+([-\d.]+)\s*;", line)
            if rm and cur_layer:
                x0, y0, x1, y1 = [round(float(v) * 1000) for v in rm.groups()]
                rects.append((cur_layer, x0, y0, x1, y1))
        if rects:
            vias[vname] = rects
    return vias

def parse_def_vias(def_text):
    vias = {}
    m = re.search(r"^VIAS\s+\d+\s*;\n(.*?)^END VIAS", def_text, re.M | re.S)
    if not m:
        return vias
    for entry in m.group(1).split(";"):
        entry = entry.strip()
        if not entry:
            continue
        nm = re.match(r"-\s+(\S+)", entry)
        if not nm:
            continue
        vname = nm.group(1)
        rects = []
        for rm in re.finditer(r"\+\s+RECT\s+(\S+)\s+\(\s*([-\d]+)\s+([-\d]+)\s*\)\s+\(\s*([-\d]+)\s+([-\d]+)\s*\)", entry):
            lay, x0, y0, x1, y1 = rm.group(1), int(rm.group(2)), int(rm.group(3)), int(rm.group(4)), int(rm.group(5))
            rects.append((lay, x0, y0, x1, y1))
        # Also support VIARULE generated pattern if no + RECT
        if not rects:
            vr = re.search(r"\+\s+VIARULE\s+(\S+).*?\+\s+CUTSIZE\s+(\d+)\s+(\d+)\s+\+\s+LAYERS\s+(\S+)\s+(\S+)\s+(\S+)\s+\+\s+CUTSPACING\s+(\d+)\s+(\d+)\s+\+\s+ENCLOSURE\s+(\d+)\s+(\d+)\s+(\d+)\s+(\d+)", entry, re.S)
            if vr:
                cw, ch = int(vr.group(2)), int(vr.group(3))
                bot, cut, top = vr.group(4), vr.group(5), vr.group(6)
                sx, sy = int(vr.group(7)), int(vr.group(8))
                ex1, ey1, ex2, ey2 = int(vr.group(9)), int(vr.group(10)), int(vr.group(11)), int(vr.group(12))
                rc = re.search(r"\+\s+ROWCOL\s+(\d+)\s+(\d+)", entry)
                rows, cols = (int(rc.group(1)), int(rc.group(2))) if rc else (1, 1)
                px, py = cw + sx, ch + sy
                tot_w = cols * cw + (cols - 1) * sx
                tot_h = rows * ch + (rows - 1) * sy
                x_start = -tot_w // 2
                y_start = -tot_h // 2
                rects.append((bot, x_start - ex1, y_start - ey1, x_start + tot_w + ex1, y_start + tot_h + ey1))
                rects.append((top, x_start - ex2, y_start - ey2, x_start + tot_w + ex2, y_start + tot_h + ey2))
                for r in range(rows):
                    for c in range(cols):
                        cx0 = x_start + c * px
                        cy0 = y_start + r * py
                        rects.append((cut, cx0, cy0, cx0 + cw, cy0 + ch))
        if rects:
            vias[vname] = rects
    return vias

def add_via(cell, layer_ids, x, y, vname, via_dict):
    if vname not in via_dict:
        raise RuntimeError(f"Unknown VIA in DEF: {vname}")
    for lay, x0, y0, x1, y1 in via_dict[vname]:
        if lay in layer_ids:
            cell.shapes(layer_ids[lay]).insert(pya.Box(x + x0, y + y0, x + x1, y + y1))

def add_wire_segment(cell, lid, x0, y0, x1, y1, width, ext0=None, ext1=None):
    hw = width // 2
    if ext0 is None: ext0 = hw
    if ext1 is None: ext1 = hw
    if x0 == x1:
        ylo, yhi = (y0 - ext0, y1 + ext1) if y0 <= y1 else (y1 - ext1, y0 + ext0)
        cell.shapes(lid).insert(pya.Box(x0 - hw, ylo, x0 + hw, yhi))
    elif y0 == y1:
        xlo, xhi = (x0 - ext0, x1 + ext1) if x0 <= x1 else (x1 - ext1, x0 + ext0)
        cell.shapes(lid).insert(pya.Box(xlo, y0 - hw, xhi, y0 + hw))
    else:
        raise RuntimeError(f"Non-Manhattan segment ({x0},{y0})->({x1},{y1})")

def render_route_tokens(body, is_special, cell, layer_ids, via_dict):
    # Tokenize DEF wire paths: (+ ROUTED | + NEW) layer [width] [+ SHAPE ...] pts/VIAs
    # Parse each sub-path starting with ROUTED or NEW
    subpaths = re.split(r"\b(?:ROUTED|NEW)\b", body)
    for sp in subpaths[1:]:
        toks = sp.replace("(", " ( ").replace(")", " ) ").split()
        i = 0
        if i >= len(toks): continue
        layer = toks[i]; i += 1
        width = DEFAULT_WIDTH.get(layer, 0)
        if is_special and i < len(toks) and re.match(r"^\d+$", toks[i]):
            width = int(toks[i]); i += 1
        # Skip optional + SHAPE <kind> / + STYLE / TAPER
        while i < len(toks) and toks[i] in ("+", "SHAPE", "TAPER", "TAPERRULE", "MASK"):
            if toks[i] == "+":
                i += 1
                if i < len(toks) and toks[i] in ("SHAPE",):
                    i += 2
                elif i < len(toks) and toks[i] in ("STYLE", "TAPERRULE"):
                    i += 2
                else:
                    break
            else:
                i += 1
        prev_pt = None
        while i < len(toks):
            t = toks[i]
            if t == "(":
                # Could be ( x y ) or ( x y ext ) or ( * y ) or ( x * )
                j = toks.index(")", i + 1)
                coords = toks[i+1:j]
                i = j + 1
                cx = prev_pt[0] if coords[0] == "*" else int(coords[0])
                cy = prev_pt[1] if coords[1] == "*" else int(coords[1])
                ext = int(coords[2]) if len(coords) >= 3 else None
                cur_pt = (cx, cy, ext)
                if prev_pt is not None and width > 0 and layer in layer_ids:
                    add_wire_segment(cell, layer_ids[layer], prev_pt[0], prev_pt[1],
                                     cur_pt[0], cur_pt[1], width, prev_pt[2], cur_pt[2])
                prev_pt = cur_pt
            elif t == "RECT":
                # RECT ( dx0 dy0 dx1 dy1 ) at prev_pt
                assert toks[i+1] == "(", f"Unexpected RECT token: {toks[i:i+8]}"
                j = toks.index(")", i + 2)
                dx0, dy0, dx1, dy1 = [int(v) for v in toks[i+2:j]]
                i = j + 1
                if prev_pt is not None and layer in layer_ids:
                    cell.shapes(layer_ids[layer]).insert(
                        pya.Box(prev_pt[0] + dx0, prev_pt[1] + dy0, prev_pt[0] + dx1, prev_pt[1] + dy1)
                    )
            elif t == "VIRTUAL":
                i += 1
            elif t == "MASK":
                i += 2
            elif t in via_dict:
                if prev_pt is not None:
                    add_via(cell, layer_ids, prev_pt[0], prev_pt[1], t, via_dict)
                i += 1
            elif t == "+":
                i += 1
            else:
                # Could be via name or unknown token
                raise RuntimeError(f"Unhandled DEF route token '{t}' in layer {layer}: {toks[max(0,i-3):i+5]}")

def copy_cell_recursive(src_cell, dst_layout, dst_map):
    if src_cell.cell_index() in dst_map:
        return dst_map[src_cell.cell_index()]
    dst_cell = dst_layout.create_cell(src_cell.name)
    dst_map[src_cell.cell_index()] = dst_cell
    for li in src_cell.layout().layer_indexes():
        linfo = src_cell.layout().get_info(li)
        if not src_cell.shapes(li).is_empty():
            dli = dst_layout.layer(linfo)
            for sh in src_cell.shapes(li).each():
                dst_cell.shapes(dli).insert(sh)
    for inst in src_cell.each_inst():
        sub_dst = copy_cell_recursive(inst.cell, dst_layout, dst_map)
        dst_cell.insert(pya.CellInstArray(sub_dst.cell_index(), inst.trans))
    return dst_cell

def main():
    def_text = open(DEF_PATH).read()
    lef_sizes = parse_core_lef_sizes(CORE_LEF)
    via_dict = parse_tech_lef_vias(TECH_LEF)
    via_dict.update(parse_def_vias(def_text))

    # Build Core GDS
    core_lib = pya.Layout()
    core_lib.read(CORE_GDS)

    out_layout = pya.Layout()
    out_layout.dbu = 0.001
    core_top = out_layout.create_cell("edureg8_core")

    layer_ids = {k: out_layout.layer(v[0], v[1]) for k, v in LAYER_MAP.items()}
    label_ids = {k: out_layout.layer(v[0], v[1]) for k, v in LABEL_MAP.items()}

    dst_map = {}
    def get_stdcell(macro):
        c = core_lib.cell(macro)
        if c is None:
            raise RuntimeError(f"Macro '{macro}' missing from {CORE_GDS}")
        return copy_cell_recursive(c, out_layout, dst_map)

    # 1. COMPONENTS
    m_comp = re.search(r"^COMPONENTS\s+\d+\s*;\n(.*?)^END COMPONENTS", def_text, re.M | re.S)
    comp_cnt = 0
    for cm in re.finditer(r"-\s+(\S+)\s+(\S+)\s+.*?\+\s+(?:PLACED|FIXED)\s+\(\s*([-\d]+)\s+([-\d]+)\s*\)\s+(\S+)\s*;", m_comp.group(1), re.S):
        inst_name, macro, px, py, orient = cm.group(1), cm.group(2), int(cm.group(3)), int(cm.group(4)), cm.group(5)
        W, H = lef_sizes[macro]
        c_idx = get_stdcell(macro).cell_index()
        if orient == "N":
            t = pya.Trans(0, False, px, py)
        elif orient == "S":
            t = pya.Trans(2, False, px + W, py + H)
        elif orient == "FS":
            t = pya.Trans(0, True, px, py + H)
        elif orient == "FN":
            t = pya.Trans(2, True, px + W, py)
        else:
            raise RuntimeError(f"Unsupported orientation {orient} for {inst_name}")
        core_top.insert(pya.CellInstArray(c_idx, t))
        comp_cnt += 1

    # 2. PINS (metal2 ports + metal2 text labels 10/7)
    m_pins = re.search(r"^PINS\s+\d+\s*;\n(.*?)^END PINS", def_text, re.M | re.S)
    pin_cnt = 0
    for entry in m_pins.group(1).split(";"):
        entry = entry.strip()
        if not entry: continue
        pm = re.match(r"-\s+(\S+)", entry)
        lm = re.search(r"\+\s+LAYER\s+(\S+)\s+\(\s*([-\d]+)\s+([-\d]+)\s*\)\s+\(\s*([-\d]+)\s+([-\d]+)\s*\)", entry)
        fm = re.search(r"\+\s+(?:FIXED|PLACED)\s+\(\s*([-\d]+)\s+([-\d]+)\s*\)\s+(\S+)", entry)
        if pm and lm and fm:
            pname = pm.group(1)
            lay = lm.group(1)
            x0, y0, x1, y1 = int(lm.group(2)), int(lm.group(3)), int(lm.group(4)), int(lm.group(5))
            fx, fy = int(fm.group(1)), int(fm.group(2))
            core_top.shapes(layer_ids[lay]).insert(pya.Box(fx + x0, fy + y0, fx + x1, fy + y1))
            core_top.shapes(label_ids[lay]).insert(pya.Text(pname, pya.Trans(fx, fy)))
            pin_cnt += 1

    # 3. SPECIALNETS (VDD / VSS rings, followpins, pad straps, VIAs + ring labels)
    m_sp = re.search(r"^SPECIALNETS\s+\d+\s*;\n(.*?)^END SPECIALNETS", def_text, re.M | re.S)
    for entry in m_sp.group(1).split(";"):
        entry = entry.strip()
        if not entry: continue
        render_route_tokens(entry, True, core_top, layer_ids, via_dict)
    # Add power port labels on core rings for clean LVS recognition
    core_top.shapes(label_ids["metal2"]).insert(pya.Text("VDD", pya.Trans(423000, 1813000)))
    core_top.shapes(label_ids["metal2"]).insert(pya.Text("VSS", pya.Trans(465000, 3213000)))

    # 4. NETS (signal & clock routing)
    m_nets = re.search(r"^NETS\s+\d+\s*;\n(.*?)^END NETS", def_text, re.M | re.S)
    net_cnt = 0
    for entry in m_nets.group(1).split(";"):
        entry = entry.strip()
        if not entry: continue
        if "+ ROUTED" in entry:
            render_route_tokens(entry, False, core_top, layer_ids, via_dict)
            net_cnt += 1

    out_layout.write(OUT_CORE)
    print(f"INFO: Wrote core GDS {OUT_CORE}: {comp_cnt} comps, {pin_cnt} pins, {net_cnt} routed nets")

    # Build Full-Chip GDS: EDUREG8_OS0014_FINAL -> frame5mmx5mm_OS0014 + edureg8_core + OS0014
    chip_layout = pya.Layout()
    chip_layout.dbu = 0.001
    chip_top = chip_layout.create_cell("EDUREG8_OS0014_FINAL")

    def import_top_cell(gds_path, expected_name):
        tmp = pya.Layout()
        tmp.read(gds_path)
        tc = tmp.cell(expected_name)
        if tc is None:
            raise RuntimeError(f"{expected_name} not found in {gds_path}")
        return copy_cell_recursive(tc, chip_layout, {})

    c_frame = import_top_cell(FRAME_GDS, "frame5mmx5mm_OS0014")
    c_core  = import_top_cell(OUT_CORE,  "edureg8_core")
    c_logo  = import_top_cell(LOGO_GDS,  "OS0014")

    chip_top.insert(pya.CellInstArray(c_frame.cell_index(), pya.Trans(0, 0)))
    chip_top.insert(pya.CellInstArray(c_core.cell_index(),  pya.Trans(0, 0)))
    logo_inst = chip_top.insert(pya.CellInstArray(c_logo.cell_index(),  pya.Trans(700000, 380000)))
    logo_inst.flatten(1)
    chip_layout.delete_cell(c_logo.cell_index())
    chip_top.name = "OS0014"

    chip_layout.write(OUT_CHIP)
    print("INFO: Wrote full-chip GDS", OUT_CHIP, "top_cells=", [c.name for c in chip_layout.top_cells()], "bbox=", chip_top.dbbox())

if __name__ == "__main__":
    main()
