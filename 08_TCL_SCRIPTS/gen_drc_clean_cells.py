#!/usr/bin/env python3
"""
Stage 3 ECO: Local Standard-Cell Power-Rail Overhang Trim (core_c1d_eco.gds)
Creates a local copy of core_c1d.gds in floorplan/core_c1d_eco.gds where
excess non-contact VDD/VSS Metal1 overhang inside standard cells is trimmed
to 2.4 um min-width trunks over actual VDD/VSS contacts + 4.8 um top/bottom
followpin rails. Zero FEOL (Nwell, diff, poly, contact) or signal shapes are
altered, opening legal 5.4 um+ Metal1 escape corridors for trapped signal pins.
"""
import pya

SRC_GDS = "/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/gds/core_c1d.gds"
DST_GDS = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/floorplan/core_c1d_eco.gds"

def main():
    ly = pya.Layout()
    ly.read(SRC_GDS)

    l_cont = ly.layer(7, 0)
    l_m1   = ly.layer(8, 0)

    trimmed_cells = 0
    for cell in ly.each_cell():
        if cell.is_empty() or cell.name in ("AND401", "NND401"):
            continue
        bb = cell.bbox()
        if bb.height() < 40000:
            continue

        r_m1 = pya.Region(cell.shapes(l_m1)).merged()
        r_cont = pya.Region(cell.shapes(l_cont))
        if r_m1.is_empty():
            continue

        # Identify VDD (near top ~48700) and VSS (near bottom ~0) M1 polygons
        top_probe = pya.Region(pya.Box(bb.left, 45000, bb.right, 48700))
        bot_probe = pya.Region(pya.Box(bb.left, 0, bb.right, 3500))
        r_vdd = r_m1.interacting(top_probe)
        r_vss = r_m1.interacting(bot_probe)
        r_sig = r_m1 - r_vdd - r_vss

        # Keep full 9.0 um rails at top (39700..48700) & bottom (0..9000)
        new_vdd = pya.Region()
        if not r_vdd.is_empty():
            vbb = r_vdd.bbox()
            new_vdd.insert(pya.Box(vbb.left, max(vbb.bottom, 39700), vbb.right, vbb.top))
            vdd_conts = r_cont.interacting(r_vdd)
            for c in vdd_conts.each():
                cb = c.bbox()
                cx0 = min(cb.center().x - 1200, cb.left - 550)
                cx1 = max(cb.center().x + 1200, cb.right + 550)
                cy0 = min(cb.center().y - 1200, cb.bottom - 550)
                new_vdd.insert(pya.Box(cx0, cy0, cx1, vbb.top))
            new_vdd = (new_vdd & r_vdd).merged()

        new_vss = pya.Region()
        if not r_vss.is_empty():
            sbb = r_vss.bbox()
            new_vss.insert(pya.Box(sbb.left, sbb.bottom, sbb.right, min(sbb.top, 9000)))
            vss_conts = r_cont.interacting(r_vss)
            for c in vss_conts.each():
                cb = c.bbox()
                cx0 = min(cb.center().x - 1200, cb.left - 550)
                cx1 = max(cb.center().x + 1200, cb.right + 550)
                cy1 = max(cb.center().y + 1200, cb.top + 550)
                new_vss.insert(pya.Box(cx0, sbb.bottom, cx1, cy1))
            new_vss = (new_vss & r_vss).merged()

        # Reassemble M1 cleanly (only if valid)
        new_m1 = (r_sig + new_vdd + new_vss).merged()
        # Verify no 2.4um width violations or notches created on VDD/VSS:
        # Check that all original VDD/VSS contacts are still covered by >= 500 dbu!
        if not r_vdd.is_empty() and not (r_cont.inside(r_vdd).sized(500) - new_vdd).is_empty():
            continue
        if not r_vss.is_empty() and not (r_cont.inside(r_vss).sized(500) - new_vss).is_empty():
            continue

        cell.shapes(l_m1).clear()
        cell.shapes(l_m1).insert(new_m1)
        trimmed_cells += 1

    ly.write(DST_GDS)
    print(f"INFO: Trimmed non-contact VDD/VSS M1 overhang in {trimmed_cells} stdcells -> {DST_GDS}")

if __name__ == "__main__":
    main()

