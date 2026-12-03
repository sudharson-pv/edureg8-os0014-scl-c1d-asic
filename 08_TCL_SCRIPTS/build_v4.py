import re, math

S9 = "/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE"
S10 = "/home/echiphub/final_folder/EDUREG8_STAGE10_TAPEOUT_SUBMISSION"

# 1. Parse cell widths from core_c1d_grid005.lef (in DBU, 1 um = 1000 DBU)
lef_txt = open(f"{S9}/floorplan/core_c1d_grid005.lef").read()
widths = {}
for m in re.finditer(r'macro\s+(\S+).*?SIZE\s+([0-9.]+)\s+BY\s+([0-9.]+)', lef_txt, re.I | re.S):
    widths[m.group(1)] = int(round(float(m.group(2)) * 1000))

def_txt = open(f"{S9}/routing/edureg8_eco_route.def").read()

# 2. Parse ROWs: ROW name site x y orient DO numX BY numY STEP dx dy
rows = {}
for m in re.finditer(r'^ROW\s+(\S+)\s+\S+\s+(\d+)\s+(\d+)\s+(\S+)\s+DO\s+(\d+)\s+BY\s+\d+\s+STEP\s+(\d+)', def_txt, re.M):
    rname, rx, ry, ror, n_sites, step = m.group(1), int(m.group(2)), int(m.group(3)), m.group(4), int(m.group(5)), int(m.group(6))
    rows[ry] = (rx, rx + n_sites * step, ror)

# 3. Parse placed components per row
m_comp = re.search(r'(^COMPONENTS\s+\d+\s*;\n)(.*?)(^END COMPONENTS)', def_txt, re.M | re.S)
comp_lines = m_comp.group(2)
occ = {ry: [] for ry in rows}
for m in re.finditer(r'^\s*-\s+(\S+)\s+(\S+)\s+\+\s+(?:PLACED|FIXED)\s+\(\s*(\d+)\s+(\d+)\s*\)\s+(\S+)', comp_lines, re.M):
    inst, master, x, y = m.group(1), m.group(2), int(m.group(3)), int(m.group(4))
    w = widths[master]
    if y in occ:
        occ[y].append((x, x + w))

# 3b. Block M1 signal wires within 2.5 um of filler VDD/VSS rails (y..y+9000, y+39700..y+48700)
m_nets = re.search(r'^NETS\s+\d+\s*;\n(.*?)^END NETS', def_txt, re.M | re.S)
for ent in m_nets.group(1).split(";\n"):
    for seg in re.finditer(r'metal1\s+\(\s*(\d+)\s+(\d+)\s*\)\s+\(\s*(\d+|\*)\s+(\d+|\*)', ent):
        x0, y0 = int(seg.group(1)), int(seg.group(2))
        x1 = x0 if seg.group(3) == '*' else int(seg.group(3))
        y1 = y0 if seg.group(4) == '*' else int(seg.group(4))
        xa, xb = min(x0, x1) - 10000, max(x0, x1) + 10000
        ya, yb = min(y0, y1) - 3500, max(y0, y1) + 3500
        for ry in rows:
            # Check overlap with VSS rail [ry, ry+9000] or VDD rail [ry+39700, ry+48700]
            if (ya <= ry + 9000 and yb >= ry) or (ya <= ry + 48700 and yb >= ry + 39700):
                occ[ry].append((xa, xb))

# 4. Greedily fill gaps >= 1000 DBU (1.0 um) with FILLER1..FILLER4
fillers = [("FILLER1", 8000), ("FILLER2", 4000), ("FILLER3", 2000), ("FILLER4", 1000)]
counts = {f[0]: 0 for f in fillers}
new_comps = []
idx = 0
for ry in sorted(rows):
    rx0, rx1, ror = rows[ry]
    intervals = sorted(occ[ry])
    cur = rx0
    gaps = []
    for a, b in intervals:
        if a > cur:
            gaps.append((cur, a))
        cur = max(cur, b)
    if rx1 > cur:
        gaps.append((cur, rx1))
    for ga, gb in gaps:
        ga2 = ga + 15000
        gb2 = gb - 15000
        if gb2 - ga2 < 8000:
            continue
        pos = ga2
        rem = gb2 - ga2
        for fname, fw in fillers:
            while rem >= fw:
                idx += 1
                counts[fname] += 1
                new_comps.append(f"    - FILLER_v4_{idx} {fname} + PLACED ( {pos} {ry} ) {ror} ;")
                pos += fw
                rem -= fw

print("Inserted fillers:", counts, "Total:", sum(counts.values()))

# 5. Update COMPONENTS count and append new filler lines
old_cnt = int(re.search(r'^COMPONENTS\s+(\d+)\s*;', def_txt, re.M).group(1))
new_cnt = old_cnt + len(new_comps)
new_body = comp_lines.rstrip() + "\n" + "\n".join(new_comps) + "\n"
new_def = def_txt[:m_comp.start()] + f"COMPONENTS {new_cnt} ;\n" + new_body + m_comp.group(3) + def_txt[m_comp.end():]
open(f"{S10}/eco_v4/edureg8_v4.def", "w").write(new_def)
print(f"Wrote {S10}/eco_v4/edureg8_v4.def ({new_cnt} components)")
