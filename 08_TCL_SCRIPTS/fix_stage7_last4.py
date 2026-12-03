import re, pya

BASE = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION"
GDS = f"{BASE}/gds/EDUREG8_OS0014_STAGE7_CANDIDATE.gds"
IN_DEF = f"{BASE}/routing/edureg8_eco_route_s7clean.def"
OUT_DEF = f"{BASE}/routing/edureg8_eco_route_s7final.def"

ly = pya.Layout(); ly.read(GDS); top = ly.cell("EDUREG8_OS0014_FINAL")
reg_diff = pya.Region(top.begin_shapes_rec(ly.layer(2,0)))
reg_poly = pya.Region(top.begin_shapes_rec(ly.layer(4,0))).sized(1199)
reg_cont = pya.Region(top.begin_shapes_rec(ly.layer(7,0))).sized(1499)
reg_m1 = pya.Region(top.begin_shapes_rec(ly.layer(8,0)))
reg_v1 = pya.Region(top.begin_shapes_rec(ly.layer(9,0)))
reg_m2 = pya.Region(top.begin_shapes_rec(ly.layer(10,0)))
di = reg_diff.sized(-750); do = reg_diff.sized(750)

def cc(reg, box):
    c = reg & pya.Region(box)
    while not c.is_empty():
        n = reg.interacting(c)
        if n.count() == c.count(): return n
        c = n
    return c

def path_reg(pts, hw):
    r = pya.Region()
    for (x0, y0), (x1, y1) in zip(pts, pts[1:]):
        r.insert(pya.Box(min(x0,x1)-hw, min(y0,y1)-hw, max(x0,x1)+hw, max(y0,y1)+hw))
    return r

def l_paths(p0, p1):
    x0, y0 = p0; x1, y1 = p1
    if x0 == x1 or y0 == y1: return [[p0, p1]]
    return [[p0, (x1, y0), p1], [p0, (x0, y1), p1]]

def_txt = open(IN_DEF).read()

# 1. Fix 8.1.1 on LED_DATA[1] (4554900 -> 4555400)
m_led1 = re.search(r"(^\s*-\s+LED_DATA\[1\].*?;)", def_txt, re.M | re.S)
b_led1 = m_led1.group(1).replace("4554900", "4555400")
def_txt = def_txt.replace(m_led1.group(1), b_led1, 1)
print("Fixed 8.1.1 on LED_DATA[1] (4554900 -> 4555400)")

# 2. Search wider +/-8000 in 50 DBU for the 3 vias
for vx, vy in [(942900,3958000),(1657300,652000),(2589300,3382000)]:
    q = pya.Region(pya.Box(vx-12000,vy-12000,vx+12000,vy+12000))
    fp = reg_poly & q; fc = reg_cont & q
    qdi = di & q; qdo = do & q
    cv = pya.Region(pya.Box(vx-750,vy-750,vx+750,vy+750))
    ov1 = ((reg_v1 & q) - cv).sized(1499)
    lm1 = reg_m1 & q; lm2 = reg_m2 & q
    seed = pya.Box(vx-100,vy-100,vx+100,vy+100)
    nm1 = cc(lm1, seed); nm2 = cc(lm2, seed)
    om1 = (lm1 - nm1).sized(1499); om2 = (lm2 - nm2).sized(1699)
    cands = []
    for dx in range(-6000, 6001, 50):
        for dy in range(-6000, 6001, 50):
            if dx==0 and dy==0: continue
            cands.append((abs(dx)+abs(dy), vx+dx, vy+dy))
    cands.sort()
    chosen = None
    for _, nx, ny in cands:
        vb = pya.Region(pya.Box(nx-750,ny-750,nx+750,ny+750))
        if vb.interacting(fp) or vb.interacting(fc) or vb.interacting(ov1): continue
        pt = pya.Region(pya.Box(nx,ny,nx+1,ny+1))
        if pt.interacting(qdo) and not pt.inside(qdi): continue
        pad = pya.Region(pya.Box(nx-1250,ny-1250,nx+1250,ny+1250))
        if pad.interacting(om1) or pad.interacting(om2): continue
        m1_ok = None
        for lp in l_paths((vx,vy),(nx,ny)):
            if not (path_reg(lp,1200)-nm1).interacting(om1): m1_ok=lp; break
        if not m1_ok: continue
        m2_ok = None
        for lp in l_paths((nx,ny),(vx,vy)):
            if not (path_reg(lp,1250)-nm2).interacting(om2): m2_ok=lp; break
        if not m2_ok: continue
        chosen = (nx, ny, m1_ok, m2_ok)
        break
    print(f"({vx},{vy}) -> {chosen}")
    if chosen:
        nx, ny, m1_pts, m2_pts = chosen
        m1_str = " ".join(f"( {x} {y} )" for x, y in m1_pts)
        m2_str = " ".join(f"( {x} {y} )" for x, y in m2_pts)
        repl = f"{m1_str} VIA12\n      NEW metal2 {m2_str}"
        def_txt = re.sub(rf"\(\s*{vx}\s+{vy}\s*\)\s+VIA12\b", repl, def_txt, count=1)


m480 = re.search(r"(^\s*-\s+net480\b.*?;)", def_txt, re.M | re.S)
if m480:
    def_txt = def_txt.replace(m480.group(1), m480.group(1).replace("4251650", "4251150"), 1)
    print("Shifted net480 M2 4251650 -> 4251150")
m1090 = re.search(r"(^\s*-\s+net1090\b.*?;)", def_txt, re.M | re.S)
if m1090:
    b = m1090.group(1).replace("( 2669930 4256000 ) VIA12", "( 2669930 4256000 ) ( 2669930 4255650 ) VIA12\n      NEW metal2 ( 2669930 4255650 ) ( 2669930 4256000 )")
    def_txt = def_txt.replace(m1090.group(1), b, 1)
    print("Relocated net1090 VIA12 -> (2669930, 4255650)")

open(OUT_DEF, "w").write(def_txt)
