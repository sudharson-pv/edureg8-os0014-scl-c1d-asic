#!/usr/bin/env python3
"""
Stage 3 ECO Step 6c: BFS Maze-Escape VIA12 Relocation for remaining DRC markers
Runs a 1.0 um grid M1/M2 BFS around each remaining offending VIA12 to find
any winding M1 escape path out of dense stdcells into a DRC-clean via spot
and a corresponding M2 return path.
"""
import re
import xml.etree.ElementTree as ET
from collections import deque
import pya

WORKDIR  = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"
DEF_PATH = f"{WORKDIR}/routing/edureg8_eco_route.def"
CORE_GDS = f"{WORKDIR}/gds/edureg8_core_eco.gds"
DRC_RPT  = f"{WORKDIR}/drc/core_eco_drc.lyrdb"

def snap5(v):
    return round(v / 5) * 5

def seg_box(x0, y0, x1, y1, hw):
    return pya.Box(min(x0, x1) - hw, min(y0, y1) - hw, max(x0, x1) + hw, max(y0, y1) + hw)

def simplify_pts(pts):
    if len(pts) <= 2:
        return pts
    out = [pts[0]]
    for p in pts[1:]:
        if len(out) >= 2:
            a, b = out[-2], out[-1]
            if (a[0] == b[0] == p[0]) or (a[1] == b[1] == p[1]):
                out[-1] = p
                continue
        out.append(p)
    return out

def bfs_path(vx, vy, tx, ty, hw, ko_reg, pin_z, step=1000):
    # BFS from (vx, vy) to (tx, ty) on step grid
    gx, gy = round((tx - vx) / step), round((ty - vy) / step)
    q = deque([(0, 0)])
    parent = {(0, 0): None}
    while q and len(parent) < 1500:
        ix, iy = q.popleft()
        if (ix, iy) == (gx, gy):
            path = []
            cur = (ix, iy)
            while cur is not None:
                path.append((vx + cur[0]*step, vy + cur[1]*step))
                cur = parent[cur]
            path.reverse()
            return simplify_pts(path)
        cx, cy = vx + ix*step, vy + iy*step
        # Prefer moving towards target
        dirs = sorted(((1,0),(-1,0),(0,1),(0,-1)),
                      key=lambda d: abs(ix+d[0]-gx) + abs(iy+d[1]-gy))
        for dx, dy in dirs:
            nx_i, ny_i = ix + dx, iy + dy
            if (nx_i, ny_i) in parent or abs(nx_i) > 45 or abs(ny_i) > 25:
                continue
            px, py = vx + nx_i*step, vy + ny_i*step
            if not (330000 <= px <= 4670000 and 330000 <= py <= 4670000):
                continue
            seg = pya.Region(seg_box(cx, cy, px, py, hw)) - pin_z
            if ko_reg.interacting(seg).is_empty():
                parent[(nx_i, ny_i)] = (ix, iy)
                q.append((nx_i, ny_i))
    return None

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
    drc_boxes = []
    for it in tree.getroot().findall("./items/item"):
        coords = []
        for v in it.findall("./values/value"):
            for m in re.finditer(r"(-?\d+(?:\.\d+)?),(-?\d+(?:\.\d+)?)", v.text or ""):
                coords.append((float(m.group(1)), float(m.group(2))))
        if coords:
            xs = [c[0] for c in coords]; ys = [c[1] for c in coords]
            drc_boxes.append(pya.Box(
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
    failed = 0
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
                    vb = pya.Box(vx - 750, vy - 750, vx + 750, vy + 750)
                    if any(vb.overlaps(db) for db in drc_boxes):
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
            win = pya.Region(pya.Box(vx - 55000, vy - 30000, vx + 55000, vy + 30000))
            loc_poly = r_poly_ko.interacting(win)
            loc_cont = r_cont_ko.interacting(win)
            loc_diff = r_diff_edge.interacting(win)
            loc_v1_ko = live_v1.interacting(win).sized(1550)
            loc_m1_raw = live_m1.interacting(win)
            loc_m2_raw = live_m2.interacting(win)
            probe = pya.Region(pya.Box(vx - 200, vy - 200, vx + 200, vy + 200))
            m1_ko = (loc_m1_raw - net_m1_reg - pin_z - loc_m1_raw.interacting(probe)).sized(1499)
            m2_ko = (loc_m2_raw - net_m2_reg - pin_z - loc_m2_raw.interacting(probe)).sized(1699)

            # BFS on M1 to find clean via spots
            step = 1000
            q = deque([(0, 0)])
            parent = {(0, 0): None}
            found = None
            while q and len(parent) < 1200:
                ix, iy = q.popleft()
                nx, ny = vx + ix*step, vy + iy*step
                if ix != 0 or iy != 0:
                    vb = pya.Region(pya.Box(nx-750, ny-750, nx+750, ny+750))
                    m1b = pya.Region(pya.Box(nx-1250, ny-1250, nx+1250, ny+1250))
                    if (loc_poly.interacting(vb).is_empty() and
                        loc_cont.interacting(vb).is_empty() and
                        loc_diff.interacting(vb).is_empty() and
                        loc_v1_ko.interacting(vb).is_empty() and
                        m1_ko.interacting(m1b).is_empty() and
                        m2_ko.interacting(m1b).is_empty()):
                        # Check M2 BFS from (vx, vy) to (nx, ny)
                        m2_pts = bfs_path(vx, vy, nx, ny, 1250, m2_ko, pin_z, step=1000)
                        if m2_pts is not None:
                            m1_pts = []
                            cur = (ix, iy)
                            while cur is not None:
                                m1_pts.append((vx + cur[0]*step, vy + cur[1]*step))
                                cur = parent[cur]
                            m1_pts.reverse()
                            m1_pts = simplify_pts(m1_pts)
                            found = (nx, ny, m1_pts, m2_pts[::-1])
                            break
                for dx, dy in ((1,0),(-1,0),(0,1),(0,-1)):
                    nx_i, ny_i = ix + dx, iy + dy
                    if (nx_i, ny_i) in parent or abs(nx_i) > 45 or abs(ny_i) > 25:
                        continue
                    px, py = vx + nx_i*step, vy + ny_i*step
                    if not (330000 <= px <= 4670000 and 330000 <= py <= 4670000):
                        continue
                    seg = pya.Region(seg_box(nx, ny, px, py, 1200)) - pin_z
                    if m1_ko.interacting(seg).is_empty():
                        parent[(nx_i, ny_i)] = (ix, iy)
                        q.append((nx_i, ny_i))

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
                    out_sp.append(kw + " " + " ".join(out_toks) + "\n      ")
                mod_entry = "".join(out_sp)
                m1_str = " ".join(f"( {px} {py} )" for px, py in m1_pts)
                m2_str = " ".join(f"( {px} {py} )" for px, py in m2_pts)
                extra_routes.append(f"      NEW metal1 {m1_str} VIA12")
                extra_routes.append(f"      NEW metal2 {m2_str}")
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
                live_v1 += own_v
                failed += 1

        if extra_routes:
            mod_entry = mod_entry.rstrip() + "\n" + "\n".join(extra_routes)
        new_entries.append(mod_entry)

    out_txt = def_txt[:m_nets.start()] + nets_hdr + ";\n".join(new_entries) + nets_end + def_txt[m_nets.end():]
    with open(DEF_PATH, "w") as f:
        f.write(out_txt.replace(");\n", ") ;\n"))
    print(f"INFO: BFS Pass 3 relocated {relocated} VIA12s cleanly ({failed} physically trapped) -> {DEF_PATH}")

if __name__ == "__main__":
    main()

