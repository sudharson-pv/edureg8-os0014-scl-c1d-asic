import csv, re, xml.etree.ElementTree as ET, pya

BASE = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"
GDS_PATH = "/home/echiphub/final_folder/EDUREG8_FULLCHIP_ALT_ROUTING_TEST/gds/EDUREG8_OS0014_ALT_ROUTING.gds"
DEF_PATH = f"{BASE}/routing/edureg8_eco_route.def"
LEF_PATH = f"{BASE}/floorplan/core_c1d_grid005.lef"
LYRDB_PATH = f"{BASE}/drc/baseline_86_drc.lyrdb"

# 1. Parse LEF macro sizes
sizes = {}
lef_txt = open(LEF_PATH).read()
for m in re.finditer(r"^\s*MACRO\s+(\S+)(.*?)^\s*END\s+\1", lef_txt, re.M | re.S | re.I):
    sm = re.search(r"SIZE\s+([\d.]+)\s+BY\s+([\d.]+)", m.group(2), re.I)
    if sm:
        sizes[m.group(1)] = (round(float(sm.group(1)) * 1000), round(float(sm.group(2)) * 1000))

# 2. Parse DEF components & nets (vias + segments)
def_txt = open(DEF_PATH).read()
comps = []
m_comp = re.search(r"^COMPONENTS\s+\d+\s*;\n(.*?)^END COMPONENTS", def_txt, re.M | re.S)
for cm in re.finditer(r"-\s+(\S+)\s+(\S+)\s+.*?\+\s+(?:PLACED|FIXED)\s+\(\s*([-\d]+)\s+([-\d]+)\s*\)\s+(\S+)\s*;", m_comp.group(1), re.S):
    inst, macro, px, py, ori = cm.group(1), cm.group(2), int(cm.group(3)), int(cm.group(4)), cm.group(5)
    w, h = sizes.get(macro, (0, 0))
    comps.append((inst, macro, px, py, px + w, py + h, ori))

vias = []  # (vx, vy, net, seg_summary)
segs = []  # (x0, y0, x1, y1, lay, net)
ms = re.search(r"^NETS\s+\d+\s*;\n(.*?)^END NETS", def_txt, re.M | re.S)
for entry in ms.group(1).split(";\n"):
    nm = re.match(r"\s*-\s+(\S+)", entry)
    if not nm: continue
    net = nm.group(1)
    for sp in re.split(r"\b(?:ROUTED|NEW)\b", entry)[1:]:
        toks = sp.replace("(", " ( ").replace(")", " ) ").split()
        if not toks: continue
        lay = toks[0]
        i = 1; prev = None
        if i < len(toks) and toks[i].isdigit(): i += 1
        while i < len(toks):
            t = toks[i]
            if t == "(":
                j = toks.index(")", i + 1); cs = toks[i + 1:j]; i = j + 1
                cx = prev[0] if cs[0] == "*" else int(cs[0])
                cy = prev[1] if cs[1] == "*" else int(cs[1])
                if prev is not None:
                    segs.append((min(prev[0], cx), min(prev[1], cy), max(prev[0], cx), max(prev[1], cy), lay, net))
                prev = (cx, cy)
            elif t.startswith(("VIA12", "M2_M1")) and prev is not None:
                vias.append((prev[0], prev[1], net, sp.strip().replace("\n", " ")))
                i += 1
            elif t == "RECT":
                j = toks.index(")", i + 2); i = j + 1
            else:
                i += 1

# 3. Load GDS for nearby FEOL/BEOL geometry queries
ly = pya.Layout()
ly.read(GDS_PATH)
top = ly.cell("EDUREG8_OS0014_FINAL")
li_diff = ly.layer(2, 0)
li_poly = ly.layer(4, 0)
li_cont = ly.layer(7, 0)
li_m1 = ly.layer(8, 0)
li_v1 = ly.layer(9, 0)
li_m2 = ly.layer(10, 0)

def bbox_of_value(val_str):
    nums = [float(x) for x in re.findall(r"[-+]?\d*\.\d+|\d+", val_str)]
    xs = nums[0::2]; ys = nums[1::2]
    return (round(min(xs) * 1000), round(min(ys) * 1000), round(max(xs) * 1000), round(max(ys) * 1000))

def nearby_shapes(li, box, limit=4):
    reg = pya.Region(top.begin_shapes_rec_touching(li, box))
    out = []
    for p in reg.each():
        b = p.bbox()
        out.append(f"({b.left/1000:.3f},{b.bottom/1000:.3f})-({b.right/1000:.3f},{b.top/1000:.3f})")
        if len(out) >= limit: break
    return "; ".join(out) if out else "none"

# 4. Parse 86 markers
items = ET.parse(LYRDB_PATH).getroot().findall("./items/item")
rows = []
unique_objs = {}
by_master = {}
by_rule = {}

for idx, it in enumerate(items, 1):
    cat = it.findtext("category").strip().strip("'")
    rule = cat.split(":")[0].strip() if ":" in cat else "@GUIDELINE-6"
    val = it.findtext("values/value").strip()
    bx0, by0, bx1, by1 = bbox_of_value(val)
    cx, cy = (bx0 + bx1) // 2, (by0 + by1) // 2

    # Find nearest VIA12 (within 2.5 um) for via rules
    best_via = None
    best_d = 10**12
    for vx, vy, vnet, vseg in vias:
        d = abs(vx - cx) + abs(vy - cy)
        if d < best_d:
            best_d = d
            best_via = (vx, vy, vnet, vseg)

    if rule in ("9.4.1", "9.3.1", "@GUIDELINE-6") and best_via and best_d <= 3000:
        vx, vy, net, seg_info = best_via
        via_str = f"({vx/1000:.3f},{vy/1000:.3f})"
        obj_key = f"VIA12@{vx},{vy}({net})"
    else:
        vx, vy = cx, cy
        # Find nearest segment
        near_nets = sorted(set(s[5] for s in segs if s[0]-2000 <= cx <= s[2]+2000 and s[1]-2000 <= cy <= s[3]+2000))
        net = ",".join(near_nets) if near_nets else "UNKNOWN"
        seg_info = "metal_spacing"
        via_str = f"N/A(metal@{cx/1000:.3f},{cy/1000:.3f})"
        obj_key = f"{rule}@{bx0},{by0},{bx1},{by1}"

    # Find enclosing/nearest standard cell
    inst, macro = "NONE", "NONE"
    for c_inst, c_mac, x0, y0, x1, y1, ori in comps:
        if x0 - 2000 <= vx <= x1 + 2000 and y0 - 2000 <= vy <= y1 + 2000:
            inst, macro = c_inst, f"{c_mac}({ori})"
            break

    qbox = pya.Box(vx - 3000, vy - 3000, vx + 3000, vy + 3000)
    n_poly = nearby_shapes(li_poly, qbox, 3)
    n_cont = nearby_shapes(li_cont, qbox, 3)
    n_diff = nearby_shapes(li_diff, qbox, 3)
    n_m1 = nearby_shapes(li_m1, qbox, 3)
    n_m2 = nearby_shapes(li_m2, qbox, 3)

    rows.append([idx, rule, val, via_str, inst, macro, net, n_poly, n_cont, n_diff, n_m1, n_m2, seg_info[:120]])
    unique_objs.setdefault(obj_key, {"rule": set(), "inst": inst, "macro": macro, "net": net, "count": 0})
    unique_objs[obj_key]["rule"].add(rule)
    unique_objs[obj_key]["count"] += 1
    by_master[macro] = by_master.get(macro, 0) + 1
    by_rule[rule] = by_rule.get(rule, 0) + 1

for csv_path in [f"{BASE}/reports/stage5_86_marker_analysis.csv", f"{BASE}/reports/marker_analysis.csv"]:
    with open(csv_path, "w", newline="") as f:
        w = csv.writer(f)
        w.writerow(["id","rule","drc_coords","via12_center_um","instance","master","net","nearby_poly","nearby_contact","nearby_diff","nearby_m1","nearby_m2","route_segment"])
        w.writerows(rows)

print(f"Total markers: {len(rows)}, Unique offending objects/vias: {len(unique_objs)}")
print("By rule:", by_rule)
print("By master (top 15):", sorted(by_master.items(), key=lambda x: -x[1])[:15])
