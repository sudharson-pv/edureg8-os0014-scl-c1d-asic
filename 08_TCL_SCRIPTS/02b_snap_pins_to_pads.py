#!/usr/bin/env python3
"""
Stage 3 ECO Step 1b: Snap all 33 I/O pins onto exact pad M2 stems and add
Metal2 perimeter routing obstructions everywhere outside pin corridors and
power-strap corridors.

Fixes Defect A & Defect B & Defect C root causes:
- edureg8_chip_eco_syn.v has ZERO bare Verilog 'assign' statements, so DEF PINS
  names match OpenDB net names 1:1 (no detached core_led_data / LED_DATA nets!).
- Each PIN gets a Metal2 port rectangle extending from the exact padframe edge
  (304.900 um or 4695.100 um) inward to 320.000 / 4680.000 um, while Metal1 is
  completely blocked outside [320, 4680]^2. Thus TritonRoute enters every signal
  pad cleanly on Metal2 only and places VIA12 strictly inside [320, 4680]^2!
- Metal2 obstructions cover the entire [0..314] / [4686..5000] ring EXCEPT
  a narrow window around each of the 33 signal pins and each of the 8 power
  pad trunks so signal M2 never wanders into neighboring frame M2 or pads.
"""
import re
import sys

DEF_IN  = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/floorplan/edureg8_fp_raw.def"
DEF_OUT = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/floorplan/edureg8_fp.def"

# Exact pad stem coordinates from frame5mmx5mm_OS0014.gds (DBU = 1000 per um)
# Format: name -> (side, center_coord_dbu, width_dbu)
PAD_PINS = {
    # WEST EDGE (x = 304900)
    'ERROR':        ('W',  892525, 4150),
    'OVERFLOW':     ('W', 1592525, 4150),
    'CARRY':        ('W', 2642525, 4150),
    'ZERO':         ('W', 3692525, 4150),
    'BUSY':         ('W', 4392525, 4150),

    # EAST EDGE (x = 4695100)
    'ENTRY[2]':     ('E',  521050, 2500),
    'REG_VALID[6]': ('E',  892525, 4150),
    'ENTRY[3]':     ('E', 1221050, 2500),
    'REG_VALID[7]': ('E', 1592525, 4150),
    'LED_DATA[0]':  ('E', 2642525, 4150),
    'LED_DATA[1]':  ('E', 3692525, 4150),
    'LED_DATA[2]':  ('E', 4392525, 4150),

    # SOUTH EDGE (y = 304900)
    'REG_VALID[0]': ('S',  542525, 4150),
    'CLK':          ('S',  871050, 2500),
    'REG_VALID[1]': ('S', 1242525, 4150),
    'RESET_N':      ('S', 1571050, 2500),
    'REG_VALID[2]': ('S', 2292525, 4150),
    'LOAD':         ('S', 2621050, 2500),
    'REG_VALID[3]': ('S', 2992525, 4150),
    'ENTRY[0]':     ('S', 3671050, 2500),
    'REG_VALID[4]': ('S', 4042525, 4150),
    'ENTRY[1]':     ('S', 4371050, 2500),
    'REG_VALID[5]': ('S', 4742525, 4150),

    # NORTH EDGE (y = 4695100)
    'STEP[4]':      ('N',  542525, 4150),
    'STEP[3]':      ('N', 1242525, 4150),
    'STEP[2]':      ('N', 1592575, 4150),
    'STEP[1]':      ('N', 2292525, 4150),
    'STEP[0]':      ('N', 2642575, 4150),
    'LED_DATA[7]':  ('N', 2992525, 4150),
    'LED_DATA[6]':  ('N', 3692575, 4150),
    'LED_DATA[5]':  ('N', 4042525, 4150),
    'LED_DATA[4]':  ('N', 4392475, 4150),
    'LED_DATA[3]':  ('N', 4742525, 4150),
}

# Power pad M2 clear zones (allow power straps cleanly through M2 perimeter blockage)
PWR_OPENINGS = {
    'S': [(1760000, 1860000), (3160000, 3260000)],
    'N': [(1760000, 1860000), (3160000, 3260000)],
    'W': [(1760000, 1860000), (3160000, 3260000)],
    'E': [(1760000, 1860000), (3160000, 3260000)],
}

def make_complement_intervals(lo_bound, hi_bound, openings):
    """Return disjoint blocked intervals in [lo_bound, hi_bound] excluding sorted openings."""
    ops = sorted(openings)
    res = []
    cur = lo_bound
    for a, b in ops:
        if a > cur:
            res.append((cur, min(a, hi_bound)))
        cur = max(cur, b)
    if cur < hi_bound:
        res.append((cur, hi_bound))
    return res

def main():
    with open(DEF_IN, "r") as f:
        text = f.read()

    # Parse existing PINS block to verify exact direction, net matching, and count
    m_pins = re.search(r"PINS\s+(\d+)\s*;\n(.*?)END PINS", text, re.S)
    if not m_pins:
        raise RuntimeError("Could not find PINS section in DEF!")
    n_pins = int(m_pins.group(1))
    pins_body = m_pins.group(2)

    pin_entries = re.findall(
        r"-\s+(\S+)\s+\+\s+NET\s+(\S+)\s+\+\s+DIRECTION\s+(INPUT|OUTPUT|INOUT)\s+\+\s+USE\s+(\S+)",
        pins_body
    )
    if len(pin_entries) != len(PAD_PINS) or n_pins != len(PAD_PINS):
        raise RuntimeError(f"Expected {len(PAD_PINS)} pins, found {len(pin_entries)} (header {n_pins})")

    new_pin_lines = []
    openings_by_side = {'S': list(PWR_OPENINGS['S']), 'N': list(PWR_OPENINGS['N']),
                        'W': list(PWR_OPENINGS['W']), 'E': list(PWR_OPENINGS['E'])}

    for pname, netname, direction, use in pin_entries:
        if pname != netname:
            raise RuntimeError(f"Defect A guard failed: pin '{pname}' != net '{netname}'")
        if pname not in PAD_PINS:
            raise RuntimeError(f"Missing pad coordinate for '{pname}'")
        side, c, w = PAD_PINS[pname]
        hw = w // 2
        # Extend pin M2 port 15 um inward (past the M1 blockage edge 320 / 4680)
        # so OpenROAD connects on M2 without crossing into [0..320]/[4680..5000] on M1.
        if side == 'W':
            x0, y0, x1, y1 = 304900, c - hw, 320000, c + hw
            px, py, orient = 304900, c, 'N'
        elif side == 'E':
            x0, y0, x1, y1 = 4680000, c - hw, 4695100, c + hw
            px, py, orient = 4695100, c, 'N'
        elif side == 'S':
            x0, y0, x1, y1 = c - hw, 304900, c + hw, 320000
            px, py, orient = c, 304900, 'N'
        elif side == 'N':
            x0, y0, x1, y1 = c - hw, 4680000, c + hw, 4695100
            px, py, orient = c, 4695100, 'N'

        # Leave 10 um corridor on either side of M2 pin in M2 perimeter blockage
        openings_by_side[side].append((c - hw - 2000, c + hw + 2000))

        rect_w = x1 - x0
        rect_h = y1 - y0
        cx = (x0 + x1) // 2
        cy = (y0 + y1) // 2
        hx = rect_w // 2
        hy = rect_h // 2
        new_pin_lines.append(
            f"    - {pname} + NET {netname} + DIRECTION {direction} + USE {use}\n"
            f"      + PORT\n"
            f"        + LAYER metal2 ( {-hx} {-hy} ) ( {hx} {hy} )\n"
            f"        + FIXED ( {cx} {cy} ) {orient} ;"
        )

    new_pins_sec = f"PINS {len(new_pin_lines)} ;\n" + "\n".join(new_pin_lines) + "\nEND PINS"
    text_out = text[:m_pins.start()] + new_pins_sec + text[m_pins.end():]

    # Add M2 perimeter obstructions into BLOCKAGES section
    blk_rects = []
    for x0, x1 in make_complement_intervals(0, 5000000, openings_by_side['S']):
        blk_rects.append((x0, 0, x1, 314000))
    for x0, x1 in make_complement_intervals(0, 5000000, openings_by_side['N']):
        blk_rects.append((x0, 4686000, x1, 5000000))
    for y0, y1 in make_complement_intervals(314000, 4686000, openings_by_side['W']):
        blk_rects.append((0, y0, 314000, y1))
    for y0, y1 in make_complement_intervals(314000, 4686000, openings_by_side['E']):
        blk_rects.append((4686000, y0, 5000000, y1))

    m_blk = re.search(r"BLOCKAGES\s+(\d+)\s*;\n(.*?)END BLOCKAGES", text_out, re.S)
    if not m_blk:
        raise RuntimeError("Could not find BLOCKAGES section in DEF!")
    old_n_blk = int(m_blk.group(1))
    old_blk_body = m_blk.group(2)
    extra_blk = "\n".join(
        f"    - LAYER metal2 RECT ( {x0} {y0} ) ( {x1} {y1} ) ;"
        for (x0, y0, x1, y1) in blk_rects
    )
    new_blk_sec = f"BLOCKAGES {old_n_blk + len(blk_rects)} ;\n{old_blk_body}{extra_blk}\nEND BLOCKAGES"
    text_out = text_out[:m_blk.start()] + new_blk_sec + text_out[m_blk.end():]

    with open(DEF_OUT, "w") as f:
        f.write(text_out)
    print(f"INFO: Wrote {DEF_OUT}: {len(new_pin_lines)} pins snapped on M2, +{len(blk_rects)} M2 perimeter blockages.")

if __name__ == "__main__":
    main()
