#!/usr/bin/env python3
"""
Stage 3 ECO Step 6b: Deterministic Post-Route DRC Via Relocation in DEF
Relocates any signal VIA12 in routing/edureg8_eco_route.def that violates:
  - 9.1.1 / 9.2.1 (via1 width / overlap / spacing to internal via1)
  - 9.3.1 (via1 to contact < 1.5 um)
  - 9.4.1 (via1 to poly < 1.2 um)
  - @GUIDELINE-6 (via1 on diff edge)
  - 8.1.1 (via1 M1 pad to neighboring M1 < 1.5 um)
by replacing the offending VIA12 at (vx, vy) with a clean M1 dogleg to a nearby
DRC-clean via spot (nx, ny) (typically in the 48.7 um empty channel or cell gap),
dropping VIA12 at (nx, ny), and returning on M2 to (vx, vy).

All edits are made directly in routing/edureg8_eco_route.def so GDS streamout,
KLayout LVS, OpenRCX SPEF, OpenSTA, and Verilog netlists remain 100% consistent.
"""
import os
import re
import shutil
import xml.etree.ElementTree as ET
import pya

WORKDIR  = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"
DEF_PATH = f"{WORKDIR}/routing/edureg8_eco_route.def"
DEF_BAK  = f"{WORKDIR}/routing/edureg8_eco_route_pre_drc_fix.def"
CORE_GDS = f"{WORKDIR}/gds/edureg8_core_eco.gds"
DRC_RPT  = f"{WORKDIR}/drc/core_eco_drc.lyrdb"

def snap5(v):
    return round(v / 5) * 5

def seg_box(x0, y0, x1, y1, hw):
    return pya.Box(min(x0, x1) - hw, min(y0, y1) - hw, max(x0, x1) + hw, max(y0, y1) + hw)

def main():
    if not os.path.exists(DEF_BAK):
        shutil.copyfile(DEF_PATH, DEF_BAK)

    # 1. Load untouched stdcell + SPECIALNETS geometry from pre-fix DEF via core_c1d.gds + DEF
    # (Re-read pre-fix DEF -> streamout shapes, or use CORE_GDS after restoring pre-fix DEF?
    # Better: read pre-fix GDS shapes directly from CORE_GDS if fresh, or build stdcell+SPECIALNETS
    # directly? Note CORE_GDS currently is from 512/514 run with same components & SPECIALNETS!)
    # Check DRC directly against FEOL + cell/specialnet regions so it never depends on stale lyrdb!
    ly = pya.Layout()
    ly.read(CORE_GDS)
    tc = ly.cell("edureg8_core")

    r_diff = pya.Region(tc.begin_shapes_rec(ly.layer(2, 0)))
    r_poly = pya.Region(tc.begin_shapes_rec(ly.layer(4, 0)))
    r_cont = pya.Region(tc.begin_shapes_rec(ly.layer(7, 0)))
    r_m1_all = pya.Region(tc.begin_shapes_rec(ly.layer(8, 0)))
    r_v1_all = pya.Region(tc.begin_shapes_rec(ly.layer(9, 0)))
    r_m2_all = pya.Region(tc.begin_shapes_rec(ly.layer(10, 0)))

    # Keepout for a 1.5x1.5 um via1 cut (750 dbu half-width):
    r_poly_ko = r_poly.sized(1250)
    r_cont_ko = r_cont.sized(1550)
    r_diff_edge = r_diff.sized(60) - r_diff.sized(-60)

    # Also build pure background (stdcell internal M1/V1) by subtracting DEF NETS from r_v1_all?
    # Easier: load DRC boxes from lyrdb PLUS check r_poly_ko/r_cont_ko/r_diff_edge directly!
    tree = ET.parse(DRC_RPT)
    drc_boxes = []
    for it in tree.getroot().findall("./items/item"):
        coords = []
        for v in it.findall("./values/value"):
            for m in re.finditer(r"([-\d.]+),([-\d.]+)", v.text):
                coords.append((float(m.group(1)), float(m.group(2))))
        if coords:
            xs = [c[0] for c in coords]
            ys = [c[1] for c in coords]
            drc_boxes.append(pya.Box(
                round(min(xs)*1000) - 500, round(min(ys)*1000) - 500,
                round(max(xs)*1000) + 500, round(max(ys)*1000) + 500
            ))

    # Build DEF NETS geometry per net and locate offending VIA12s
    def_txt = open(DEF_PATH).read()
    m_nets = re.search(r"^(NETS\s+\d+\s*;\n)(.*?)(^END NETS)", def_txt, re.M | re.S)
    nets_hdr, nets_body, nets_end = m_nets.group(1), m_nets.group(2), m_nets.group(3)

    # Track all existing M1/M2/V1 shapes per net so we check inter-net spacing cleanly
    # Also build background (stdcell + SPECIALNETS) M1/M2/V1 by subtracting DEF NETS?
    # Even simpler & exact: parse all DEF NETS shapes into net_m1, net_m2, net_v1,
    # and stdcell + SPECIALNETS shapes from raw cell instances + SPECIALNETS!
    # For fast, safe clearance: a candidate (nx, ny) is checked against:
    #   - r_v1_all (existing all vias, minus removed offending via, plus newly added vias)
    #   - r_m1_all (for M1 bridge/pad, we only allow touching net's own pin/wire near (vx, vy)!)
    #   - r_m2_all (for M2 bridge/pad, we only allow touching net's own wire near (vx, vy)!)
    # Check using an exclusion radius around (vx, vy) of 1300 dbu for own pin/wire?
    # Better: subtract exact net_m1[net] & net_m2[net] from r_m1_all / r_m2_all?
    # Note: cell pin M1 at (vx, vy) is INSIDE r_m1_all (from core_c1d.gds), so around (vx, vy)
    # within 1300 dbu it's the net's own pin, while elsewhere outside 1300 dbu we check against
    # full r_m1_all.sized(1550) and r_m2_all.sized(1750)!

    net_entries = nets_body.split(";\n")
    # Global live regions (bloated for fast overlap queries? Better keep exact regions and query box.sized)
    live_v1 = r_v1_all.dup()
    live_m1 = r_m1_all.dup()
    live_m2 = r_m2_all.dup()

    def is_via_spot_clean(nx, ny, loc_poly, loc_cont, loc_diff, loc_v1_ko, m1_ko, m2_ko):
        if not (330000 <= nx <= 4670000 and 330000 <= ny <= 4670000):
            return False
        vb = pya.Region(pya.Box(nx - 750, ny - 750, nx + 750, ny + 750))
        if not loc_poly.interacting(vb).is_empty(): return False
        if not loc_cont.interacting(vb).is_empty(): return False
        if not loc_diff.interacting(vb).is_empty(): return False
        if not loc_v1_ko.interacting(vb).is_empty(): return False

        m1b = pya.Region(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
        if not m1_ko.interacting(m1b).is_empty(): return False
        if not m2_ko.interacting(m1b).is_empty(): return False
        return True

    def check_bridge_clean(pts, layer_hw, other_ko, pin_zone_pad):
        bridge_reg = pya.Region()
        for k in range(len(pts) - 1):
            bridge_reg.insert(seg_box(pts[k][0], pts[k][1], pts[k+1][0], pts[k+1][1], layer_hw))
        added_chk = bridge_reg - pin_zone_pad
        if added_chk.is_empty():
            return True
        return other_ko.interacting(added_chk).is_empty()

    def find_clean_bridge(vx, vy, nx, ny, hw, other_ko, pin_zone_pad):
        cands = []
        if vx == nx or vy == ny:
            cands.append([(vx, vy), (nx, ny)])
        else:
            cands.append([(vx, vy), (nx, vy), (nx, ny)])
            cands.append([(vx, vy), (vx, ny), (nx, ny)])
        for d in (2500, -2500, 3500, -3500, 5000, -5000):
            ex, ey = snap5(vx + d), snap5(vy + d)
            if 330000 <= ex <= 4670000:
                cands.append([(vx, vy), (ex, vy), (ex, ny), (nx, ny)])
            if 330000 <= ey <= 4670000:
                cands.append([(vx, vy), (vx, ey), (nx, ey), (nx, ny)])
        for pts in cands:
            if check_bridge_clean(pts, hw, other_ko, pin_zone_pad):
                return pts
        return None

    relocated = 0
    failed = 0
    new_entries = []

    for entry in net_entries:
        if not entry.strip():
            new_entries.append(entry)
            continue
        if "+ ROUTED" not in entry or "VIA12" not in entry:
            new_entries.append(entry)
            continue

        # Collect all M1/M2 shapes of this net so we don't flag self-intersection!
        net_m1_reg = pya.Region()
        net_m2_reg = pya.Region()
        bad_vias_in_net = []

        subpaths = re.split(r"\b(?:ROUTED|NEW)\b", entry)
        for sp in subpaths[1:]:
            toks = sp.replace("(", " ( ").replace(")", " ) ").split()
            if not toks: continue
            lay = toks[0]
            hw = 1200 if lay == "metal1" else (1250 if lay == "metal2" else 0)
            i = 1
            prev = None
            while i < len(toks):
                t = toks[i]
                if t == "(":
                    j = toks.index(")", i + 1)
                    cs = toks[i+1:j]
                    i = j + 1
                    cx = prev[0] if cs[0] == "*" else int(cs[0])
                    cy = prev[1] if cs[1] == "*" else int(cs[1])
                    if prev is not None and hw > 0:
                        b = seg_box(prev[0], prev[1], cx, cy, hw)
                        if lay == "metal1": net_m1_reg.insert(b)
                        else: net_m2_reg.insert(b)
                    prev = (cx, cy)
                elif t == "VIA12" and prev is not None:
                    vx, vy = prev
                    vb = pya.Box(vx - 750, vy - 750, vx + 750, vy + 750)
                    if any(vb.overlaps(db) for db in drc_boxes):
                        bad_vias_in_net.append((vx, vy))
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

        if not bad_vias_in_net:
            new_entries.append(entry)
            continue

        # Remove duplicated (vx, vy) in same net
        bad_unique = []
        for v in bad_vias_in_net:
            if v not in bad_unique:
                bad_unique.append(v)

        net_m1_reg.merge()
        net_m2_reg.merge()

        # Process each bad via in this net
        extra_routes = []
        mod_entry = entry
        for vx, vy in bad_unique:
            # Exclude this via's own 1.5x1.5 cut from live_v1 temporarily
            own_v = pya.Region(pya.Box(vx - 750, vy - 750, vx + 750, vy + 750))
            live_v1 -= own_v
            # Exclusion for this net's M1/M2 + immediate pin box around (vx, vy)
            cur_m1_excl = net_m1_reg + pya.Region(pya.Box(vx - 1300, vy - 1300, vx + 1300, vy + 1300))
            cur_m2_excl = net_m2_reg + pya.Region(pya.Box(vx - 1300, vy - 1300, vx + 1300, vy + 1300))

            # Clip all regions once to a 60 um window around (vx, vy) for O(1) fast checks!
            win = pya.Region(pya.Box(vx - 60000, vy - 60000, vx + 60000, vy + 60000))
            loc_poly = r_poly_ko.interacting(win)
            loc_cont = r_cont_ko.interacting(win)
            loc_diff = r_diff_edge.interacting(win)
            loc_v1   = live_v1.interacting(win)
            loc_m1_raw = live_m1.interacting(win)
            loc_m2_raw = live_m2.interacting(win)
            # Exclude the exact connected M1/M2 polygon(s) at (vx, vy) AND net's own wires!
            probe_pt = pya.Region(pya.Box(vx - 200, vy - 200, vx + 200, vy + 200))
            own_m1_poly = loc_m1_raw.interacting(probe_pt)
            own_m2_poly = loc_m2_raw.interacting(probe_pt)
            m1_other = loc_m1_raw - cur_m1_excl - own_m1_poly
            m2_other = loc_m2_raw - cur_m2_excl - own_m2_poly
            loc_v1_ko = loc_v1.sized(1550)
            m1_ko = m1_other.sized(1499)
            m2_ko = m2_other.sized(1699)
            pin_zone_pad = pya.Region(pya.Box(vx - 1300, vy - 1300, vx + 1300, vy + 1300))

            # Candidate search: first small local shifts (1..4 um), then empty channel (6..48 um)
            found = None
            offsets = []
            for dy in list(range(-4000, 5000, 1000)) + list(range(-46000, -4000, 4000)) + list(range(8000, 50000, 4000)):
                for dx in [0, -1000, 1000, -2000, 2000, -3000, 3000, -4000, 4000, -6000, 6000, -10000, 10000, -14000, 14000]:
                    if dx == 0 and dy == 0: continue
                    offsets.append((abs(dx) + abs(dy), dx, dy))
            offsets.sort()

            for _, dx, dy in offsets:
                nx, ny = snap5(vx + dx), snap5(vy + dy)
                if not is_via_spot_clean(nx, ny, loc_poly, loc_cont, loc_diff, loc_v1_ko, m1_ko, m2_ko):
                    continue
                m1_pts = find_clean_bridge(vx, vy, nx, ny, 1200, m1_ko, pin_zone_pad)
                if not m1_pts:
                    continue
                m2_pts = find_clean_bridge(vx, vy, nx, ny, 1250, m2_ko, pin_zone_pad)
                if not m2_pts:
                    continue
                found = (nx, ny, m1_pts, m2_pts[::-1])
                break

            if found:
                nx, ny, m1_pts, m2_pts = found
                # Remove (vx, vy) VIA12 from mod_entry tokens (handling * wildcard coordinates!)
                # Replace `( vx vy ) VIA12` or `( * vy ) VIA12` or `( vx * ) VIA12` cleanly:
                # Reconstruct subpath or token-strip `VIA12` at (vx, vy)
                new_subpaths = []
                sps = re.split(r"(\b(?:ROUTED|NEW)\b)", mod_entry)
                out_sp = [sps[0]]
                idx = 1
                while idx < len(sps):
                    kw = sps[idx]
                    sp = sps[idx + 1]
                    idx += 2
                    toks = sp.replace("(", " ( ").replace(")", " ) ").split()
                    out_toks = []
                    ti = 0
                    prev = None
                    while ti < len(toks):
                        tk = toks[ti]
                        if tk == "(":
                            tj = toks.index(")", ti + 1)
                            cs = toks[ti+1:tj]
                            cx = prev[0] if cs[0] == "*" else int(cs[0])
                            cy = prev[1] if cs[1] == "*" else int(cs[1])
                            prev = (cx, cy)
                            out_toks.extend(toks[ti:tj+1])
                            ti = tj + 1
                        elif tk == "VIA12" and prev == (vx, vy):
                            # Drop this offending VIA12!
                            ti += 1
                        else:
                            out_toks.append(tk)
                            ti += 1
                    # Reformat cleanly preserving trailing space before next NEW/ROUTED
                    sp_str = " " + " ".join(out_toks) + "\n      "
                    out_sp.append(kw + sp_str)
                mod_entry = "".join(out_sp)

                # Add M1 bridge + VIA12 at (nx,ny) + M2 return bridge
                m1_str = " ".join(f"( {px} {py} )" for px, py in m1_pts)
                m2_str = " ".join(f"( {px} {py} )" for px, py in m2_pts)
                extra_routes.append(f"      NEW metal1 {m1_str} VIA12")
                extra_routes.append(f"      NEW metal2 {m2_str}")

                # Update live regions
                live_v1.insert(pya.Box(nx - 750, ny - 750, nx + 750, ny + 750))
                for k in range(len(m1_pts) - 1):
                    b = seg_box(m1_pts[k][0], m1_pts[k][1], m1_pts[k+1][0], m1_pts[k+1][1], 1200)
                    live_m1.insert(b); net_m1_reg.insert(b)
                live_m1.insert(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
                for k in range(len(m2_pts) - 1):
                    b = seg_box(m2_pts[k][0], m2_pts[k][1], m2_pts[k+1][0], m2_pts[k+1][1], 1250)
                    live_m2.insert(b); net_m2_reg.insert(b)
                live_m2.insert(pya.Box(nx - 1250, ny - 1250, nx + 1250, ny + 1250))
                relocated += 1
            else:
                # Restore own_v if not relocated
                live_v1 += own_v
                failed += 1

        if extra_routes:
            mod_entry = mod_entry.rstrip() + "\n" + "\n".join(extra_routes)
        new_entries.append(mod_entry)

    out_txt = def_txt[:m_nets.start()] + nets_hdr + ";\n".join(new_entries) + nets_end + def_txt[m_nets.end():]
    with open(DEF_PATH, "w") as f:
        f.write(out_txt)
    print(f"INFO: Relocated {relocated} offending VIA12s cleanly ({failed} unmoved) -> {DEF_PATH}")

if __name__ == "__main__":
    main()

