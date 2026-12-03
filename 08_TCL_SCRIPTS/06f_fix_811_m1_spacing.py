#!/usr/bin/env python3
"""
Stage 4 Final Step 6f: Deterministic 0.05 um (50 dbu) VIA12 shift for Rule 8.1.1
Resolves Metal1 spacing (< 1.5 um) violations around DEF VIA12 M1 pads by
shifting the offending VIA12 to the nearest 0.05 um-aligned spot that satisfies
M1 (>= 1.505 um) and M2 (>= 1.705 um) spacing without adding FEOL/V1 conflicts,
preserving complete M1 and M2 connectivity.
"""
import re
import xml.etree.ElementTree as ET
import pya

WORKDIR  = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"
DEF_PATH = f"{WORKDIR}/routing/edureg8_eco_route.def"
CORE_GDS = f"{WORKDIR}/gds/edureg8_core_eco.gds"
DRC_RPT  = f"{WORKDIR}/drc/core_eco_drc.lyrdb"

def snap5(v):
    return round(v / 5) * 5

def seg_box(x0, y0, x1, y1, hw):
    return pya.Box(min(x0, x1) - hw, min(y0, y1) - hw, max(x0, x1) + hw, max(y0, y1) + hw)

def main():
    ly = pya.Layout()
    ly.read(CORE_GDS)
    tc = ly.cell("edureg8_core")

    r_diff = pya.Region(tc.begin_shapes_rec(ly.layer(2, 0)))
    r_poly = pya.Region(tc.begin_shapes_rec(ly.layer(4, 0)))
    r_cont = pya.Region(tc.begin_shapes_rec(ly.layer(7, 0)))
    r_m1_all = pya.Region(tc.begin_shapes_rec(ly.layer(8, 0)))
    r_v1_all = pya.Region(tc.begin_shapes_rec(ly.layer(9, 0)))
    r_m2_all = pya.Region(tc.begin_shapes_rec(ly.layer(10, 0)))

    r_poly_ko = r_poly.sized(1250)
    r_cont_ko = r_cont.sized(1550)
    r_diff_edge = r_diff.sized(60) - r_diff.sized(-60)

    tree = ET.parse(DRC_RPT)
    m1_boxes = []
    for it in tree.getroot().findall("./items/item"):
        if "8.1.1" not in (it.findtext("category") or ""):
            continue
        coords = []
        for v in it.findall("./values/value"):
            for m in re.finditer(r"(-?\d+(?:\.\d+)?),(-?\d+(?:\.\d+)?)", v.text or ""):
                coords.append((float(m.group(1)), float(m.group(2))))
        if coords:
            xs = [c[0] for c in coords]; ys = [c[1] for c in coords]
            m1_boxes.append(pya.Box(
                round(min(xs)*1000) - 500, round(min(ys)*1000) - 500,
                round(max(xs)*1000) + 500, round(max(ys)*1000) + 500
            ))

    def_txt = open(DEF_PATH).read()
    m_nets = re.search(r"^(NETS\s+\d+\s*;\n)(.*?)(^END NETS)", def_txt, re.M | re.S)
    nets_hdr, nets_body, nets_end = m_nets.group(1), m_nets.group(2), m_nets.group(3)

    live_v1 = r_v1_all.dup()
    live_m1 = r_m1_all.dup()
    live_m2 = r_m2_all.dup()

    relocated = 0
    new_entries = []
    for entry in nets_body.split(";\n"):
        if not entry.strip() or "+ ROUTED" not in entry or "VIA12" not in entry:
            new_entries.append(entry)
            continue

        net_m1_reg = pya.Region()
        net_m2_reg = pya.Region()
        bad_vias = []
        for sp in re.split(r"\b(?:ROUTED|NEW)\b", entry)[1:]:
            toks = sp.replace("(", " ( ").replace(")", " ) ").split()
            if not toks: continue
            lay = toks[0]
            hw = 1200 if lay == "metal1" else (1250 if lay == "metal2" else 0)
            i = 1; prev = None
            while i < len(toks):
                t = toks[i]
                if t == "(":
                    j = toks.index(")", i + 1); cs = toks[i+1:j]; i = j + 1
                    cx = prev[0] if cs[0] == "*" else int(cs[0])
                    cy = prev[1] if cs[1] == "*" else int(cs[1])
                    if prev is not None and hw > 0:
                        b = seg_box(prev[0], prev[1], cx, cy, hw)
                        if lay == "metal1": net_m1_reg.insert(b)
                        else: net_m2_reg.insert(b)
                    prev = (cx, cy)
                elif t == "VIA12" and prev is not None:
                    vx, vy = prev
                    m1_pad = pya.Box(vx - 1250, vy - 1250, vx + 1250, vy + 1250)
                    if any(m1_pad.overlaps(db) for db in m1_boxes):
                        if (vx, vy) not in bad_vias:
                            bad_vias.append((vx, vy))
                    i += 1
                elif t == "RECT":
                    j = toks.index(")", i + 2)
                    dx0, dy0, dx1, dy1 = [int(x) for x in toks[i+2:j]]
                    i = j + 1
                    if prev is not None:
                        b = pya.Box(prev[0]+dx0, prev[1]+dy0, prev[0]+dx1, prev[1]+dy1)
                        if lay == "metal1": net_m1_reg.insert(b)
                        else: net_m2_reg.insert(b)
                else:
                    i += 1

        if not bad_vias:
            new_entries.append(entry)
            continue

        net_m1_reg.merge(); net_m2_reg.merge()
        extra_routes = []
        mod_entry = entry

        for vx, vy in bad_vias:
            own_v = pya.Region(pya.Box(vx - 750, vy - 750, vx + 750, vy + 750))
            live_v1 -= own_v
            pin_z = pya.Region(pya.Box(vx - 1300, vy - 1300, vx + 1300, vy + 1300))
            win = pya.Region(pya.Box(vx - 10000, vy - 10000, vx + 10000, vy + 10000))
            probe = pya.Region(pya.Box(vx - 200, vy - 200, vx + 200, vy + 200))

            loc_poly = r_poly_ko.interacting(win)
            loc_cont = r_cont_ko.interacting(win)
            loc_diff = r_diff_edge.interacting(win)
            loc_v1_ko = live_v1.interacting(win).sized(1550)

            loc_m1_raw = live_m1.interacting(win)
            loc_m2_raw = live_m2.interacting(win)
            own_m1 = loc_m1_raw.interacting(probe)
            own_m2 = loc_m2_raw.interacting(probe)
            m1_ko = (loc_m1_raw - net_m1_reg - pin_z - own_m1).sized(1505)
            m2_ko = (loc_m2_raw - net_m2_reg - pin_z - own_m2).sized(1705)

            # Check whether original (vx, vy) already had FEOL issues
            orig_vb = pya.Region(pya.Box(vx - 750, vy - 750, vx + 750, vy + 750))
            orig_feol_bad = (
                not loc_poly.interacting(orig_vb).is_empty() or
                not loc_cont.interacting(orig_vb).is_empty() or
                not loc_diff.interacting(orig_vb).is_empty()
            )

            cands = []
            for dy in range(-2000, 2050, 50):
                for dx in range(-2000, 2050, 50):
                    if dx == 0 and dy == 0: continue
                    cands.append((abs(dx) + abs(dy), snap5(vx + dx), snap5(vy + dy)))
            cands.sort()

            found = None
            for _, nx, ny in cands:
                vb = pya.Region(pya.Box(nx - 750, ny - 750, nx + 750, ny + 750))
                m1b = pya.Region(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
                if not loc_v1_ko.interacting(vb).is_empty(): continue
                if not m1_ko.interacting(m1b).is_empty(): continue
                if not m2_ko.interacting(m1b).is_empty(): continue
                # Never introduce FEOL violations if original was clean; prefer clean even if orig was bad
                feol_bad = (
                    not loc_poly.interacting(vb).is_empty() or
                    not loc_cont.interacting(vb).is_empty() or
                    not loc_diff.interacting(vb).is_empty()
                )
                if feol_bad:
                    continue
                # Check M1 and M2 bridge
                m1_pts = [(vx, vy), (nx, ny)] if (vx == nx or vy == ny) else [(vx, vy), (nx, vy), (nx, ny)]
                m2_pts = m1_pts[::-1]
                r1 = pya.Region()
                for k in range(len(m1_pts)-1):
                    r1.insert(seg_box(m1_pts[k][0], m1_pts[k][1], m1_pts[k+1][0], m1_pts[k+1][1], 1200))
                r2 = pya.Region()
                for k in range(len(m2_pts)-1):
                    r2.insert(seg_box(m2_pts[k][0], m2_pts[k][1], m2_pts[k+1][0], m2_pts[k+1][1], 1250))
                if m1_ko.interacting(r1 - pin_z).is_empty() and m2_ko.interacting(r2 - pin_z).is_empty():
                    found = (nx, ny, m1_pts, m2_pts)
                    break

            if found:
                nx, ny, m1_pts, m2_pts = found
                sps = re.split(r"(\b(?:ROUTED|NEW)\b)", mod_entry)
                out_sp = [sps[0]]
                idx = 1
                while idx < len(sps):
                    kw, sp = sps[idx], sps[idx + 1]; idx += 2
                    toks = sp.replace("(", " ( ").replace(")", " ) ").split()
                    out_toks = []; ti = 0; prev = None
                    while ti < len(toks):
                        tk = toks[ti]
                        if tk == "(":
                            tj = toks.index(")", ti + 1); cs = toks[ti+1:tj]
                            cx = prev[0] if cs[0] == "*" else int(cs[0])
                            cy = prev[1] if cs[1] == "*" else int(cs[1])
                            prev = (cx, cy)
                            out_toks.extend(toks[ti:tj+1]); ti = tj + 1
                        elif tk == "VIA12" and prev == (vx, vy):
                            ti += 1
                        else:
                            out_toks.append(tk); ti += 1
                    out_sp.append(kw + " " + " ".join(out_toks) + " ")
                mod_entry = "".join(out_sp)
                m1_str = " ".join(f"( {px} {py} )" for px, py in m1_pts)
                m2_str = " ".join(f"( {px} {py} )" for px, py in m2_pts)
                extra_routes.append(f"      NEW metal1 {m1_str} VIA12")
                extra_routes.append(f"      NEW metal2 {m2_str}")
                live_v1.insert(pya.Box(nx - 750, ny - 750, nx + 750, ny + 750))
                live_m1.insert(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
                live_m2.insert(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
                relocated += 1
            else:
                live_v1 += own_v

        if extra_routes:
            mod_entry = mod_entry.rstrip() + "\n" + "\n".join(extra_routes)
        new_entries.append(mod_entry)

    out_txt = def_txt[:m_nets.start()] + nets_hdr + ";\n".join(new_entries) + nets_end + def_txt[m_nets.end():]
    open(DEF_PATH, "w").write(out_txt.replace(");\n", ") ;\n"))
    print(f"INFO: Rule 8.1.1 Pass 6f relocated {relocated} VIA12s cleanly -> {DEF_PATH}")

if __name__ == "__main__":
    main()

