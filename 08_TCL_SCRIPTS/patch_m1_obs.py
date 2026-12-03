S10 = "/home/echiphub/final_folder/EDUREG8_STAGE10_TAPEOUT_SUBMISSION"
p = f"{S10}/eco_v4/build_v4.py"
txt = open(p).read()

# Inject M1 signal-wire interval blocking near filler VDD/VSS rails
target = "# 4. Greedily fill gaps >= 1000 DBU (1.0 um) with FILLER1..FILLER4"
add = """# 3b. Block M1 signal wires within 2.5 um of filler VDD/VSS rails (y..y+9000, y+39700..y+48700)
m_nets = re.search(r'^NETS\\s+\\d+\\s*;\\n(.*?)^END NETS', def_txt, re.M | re.S)
for ent in m_nets.group(1).split(";\\n"):
    for seg in re.finditer(r'metal1\\s+\\(\\s*(\\d+)\\s+(\\d+)\\s*\\)\\s+\\(\\s*(\\d+|\\*)\\s+(\\d+|\\*)', ent):
        x0, y0 = int(seg.group(1)), int(seg.group(2))
        x1 = x0 if seg.group(3) == '*' else int(seg.group(3))
        y1 = y0 if seg.group(4) == '*' else int(seg.group(4))
        xa, xb = min(x0, x1) - 3500, max(x0, x1) + 3500
        ya, yb = min(y0, y1) - 3500, max(y0, y1) + 3500
        for ry in rows:
            # Check overlap with VSS rail [ry, ry+9000] or VDD rail [ry+39700, ry+48700]
            if (ya <= ry + 9000 and yb >= ry) or (ya <= ry + 48700 and yb >= ry + 39700):
                occ[ry].append((xa, xb))

# 4. Greedily fill gaps >= 1000 DBU (1.0 um) with FILLER1..FILLER4"""
assert target in txt
open(p, "w").write(txt.replace(target, add, 1))
