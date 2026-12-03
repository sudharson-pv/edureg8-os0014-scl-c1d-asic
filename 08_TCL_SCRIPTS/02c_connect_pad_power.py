#!/usr/bin/env python3
"""
Stage 3 ECO Step 2c: Connect Core PDN rings to all 8 frame5mmx5mm_OS0014.gds
power pads cleanly without any VDD/VSS shorts or perimeter M1 shorts.

Verified Frame Power Pad Architecture (frame5mmx5mm_OS0014.gds):
- Frame perimeter M1 up to 304.900 / 4695.100 is ALL VDD (including over PVSS01!).
- PVDD01 pads (South X=3213, North X=1813, West Y=1813, East Y=3213) accept
  VDD on BOTH M1 and M2 at the core edge (304.90 / 4695.10).
- PVSS01 pads (South X=1813, North X=3213, West Y=3213, East Y=1813) accept
  VSS on M2 ONLY at the core edge (304.90 / 4695.10).

Core PDN Rings (from 02_pdn.tcl):
- OUTER ring = VDD: W/E on M2 (X=423000 / 4577000), S/N on M1 (Y=458700 / 4557400)
- INNER ring = VSS: W/E on M2 (X=465000 / 4535000), S/N on M1 (Y=500700 / 4515400)

Routing Plan:
- 4x PVDD01: M1+M2 30 um straps from Core VDD ring out to 304000 / 4696000,
  with VIA12_10_10_3000_3000 placed strictly ON the Core VDD ring (none near pads).
- 4x PVSS01 (S/N): M2-only 30 um straps crossing OVER the Core VDD M1 ring out
  to 304000 / 4696000, with VIA12_10_10_3000_3000 ONLY on Core VSS M1 ring.
- 4x PVSS01 (W/E): Cut a 70 um M2 window in Core VDD W/E M2 ring around Y=3213/1813,
  bridge Core VDD across that window via M1 + 2x VIA12_10_10_3000_3000 (12 um clear
  of VSS followpins which stop at 450/4550), and run VSS M2-only 30 um strap cleanly
  from Core VSS M2 ring (465/4535) out to 304000 / 4696000.
"""
import re

DEF_IN  = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/pdn/edureg8_pdn_raw.def"
DEF_OUT = "/home/echiphub/final_folder/EDUREG8_STAGE8_TAPEOUT_PREPARATION/pdn/edureg8_pdn.def"

def main():
    with open(DEF_IN, "r") as f:
        text = f.read()

    m_sp = re.search(r"SPECIALNETS\s+2\s*;\n(.*?)END SPECIALNETS", text, re.S)
    if not m_sp:
        raise RuntimeError("Could not find SPECIALNETS 2 section!")
    sp_body = m_sp.group(1)

    # Split VDD and VSS blocks
    parts = re.split(r"(^\s*-\s+(?:VDD|VSS)\s+.*?;)", sp_body, flags=re.M | re.S)
    vdd_block = None
    vss_block = None
    for p in parts:
        if re.match(r"^\s*-\s+VDD\b", p):
            vdd_block = p
        elif re.match(r"^\s*-\s+VSS\b", p):
            vss_block = p
    if not vdd_block or not vss_block:
        raise RuntimeError("Could not locate both VDD and VSS blocks in SPECIALNETS!")

    # Verify expected ring anchors exist verbatim
    assert "( 423000 443700 ) ( 423000 4572400 )" in vdd_block, "Missing West VDD M2 ring"
    assert "( 4577000 443700 ) ( 4577000 4572400 )" in vdd_block, "Missing East VDD M2 ring"
    assert "( 408000 458700 ) ( 4592000 458700 )" in vdd_block, "Missing South VDD M1 ring"
    assert "( 408000 4557400 ) ( 4592000 4557400 )" in vdd_block, "Missing North VDD M1 ring"
    assert "( 450000 500700 ) ( 4550000 500700 )" in vss_block, "Missing South VSS M1 ring"
    assert "( 450000 4515400 ) ( 4550000 4515400 )" in vss_block, "Missing North VSS M1 ring"
    assert "( 465000 485700 ) ( 465000 4530400 )" in vss_block, "Missing West VSS M2 ring"
    assert "( 4535000 485700 ) ( 4535000 4530400 )" in vss_block, "Missing East VSS M2 ring"

    # 1. Cut 70 um M2 windows in West (Y=3213000) & East (Y=1813000) VDD M2 rings
    #    so VSS M2 straps pass at 20 um M2 clearance; bridge VDD vertically via M1.
    #    Place VIA12_10_10 strictly at midpoints between VDD followpins (>=33 um from
    #    followpin VIA12_1_10 arrays) to guarantee 0 DRC 9.2.1 via-to-via spacing errors!
    #    VDD followpins near West Y=3213: 3116800, 3214200, 3311600 -> midpoints 3165500 & 3262900
    #    VDD followpins near East Y=1813: 1753200, 1850600 -> midpoints 1704500 & 1899300
    vdd_mod = vdd_block.replace(
        "NEW metal2 30000 + SHAPE RING ( 423000 443700 ) ( 423000 4572400 )",
        "NEW metal2 30000 + SHAPE RING ( 423000 443700 ) ( 423000 3178000 )\n"
        "      NEW metal2 30000 + SHAPE RING ( 423000 3248000 ) ( 423000 4572400 )\n"
        "      NEW metal1 30000 + SHAPE STRIPE ( 423000 3150000 ) ( 423000 3278000 )\n"
        "      NEW metal1 0 + SHAPE STRIPE ( 423000 3165500 ) VIA12_10_10_3000_3000\n"
        "      NEW metal1 0 + SHAPE STRIPE ( 423000 3262900 ) VIA12_10_10_3000_3000"
    )
    vdd_mod = vdd_mod.replace(
        "NEW metal2 30000 + SHAPE RING ( 4577000 443700 ) ( 4577000 4572400 )",
        "NEW metal2 30000 + SHAPE RING ( 4577000 443700 ) ( 4577000 1778000 )\n"
        "      NEW metal2 30000 + SHAPE RING ( 4577000 1848000 ) ( 4577000 4572400 )\n"
        "      NEW metal1 30000 + SHAPE STRIPE ( 4577000 1689500 ) ( 4577000 1914300 )\n"
        "      NEW metal1 0 + SHAPE STRIPE ( 4577000 1704500 ) VIA12_10_10_3000_3000\n"
        "      NEW metal1 0 + SHAPE STRIPE ( 4577000 1899300 ) VIA12_10_10_3000_3000"
    )

    # Remove redundant followpin VIA12_1_10 inside West PVSS01 M2 crossing window (Y=3214200)
    # since followpin Y=3214200 connects via M1 directly into our West VDD M1 jumper.
    vdd_mod = vdd_mod.replace(
        "      NEW metal1 0 + SHAPE STRIPE ( 423000 3214200 ) VIA12_1_10_3000_3000\n",
        ""
    )

    # 2. Add 4x PVDD01 pad straps (M1 + M2; VIA12 strictly on Core VDD ring / followpin-clear)
    pvdd_straps = [
        # South PVDD01 (X=3213000, Y=304000..458700)
        "      NEW metal1 30000 + SHAPE STRIPE ( 3213000 304000 ) ( 3213000 458700 )",
        "      NEW metal2 30000 + SHAPE STRIPE ( 3213000 304000 ) ( 3213000 458700 )",
        "      NEW metal1 0 + SHAPE STRIPE ( 3213000 458700 ) VIA12_10_10_3000_3000",
        # North PVDD01 (X=1813000, Y=4557400..4696000)
        "      NEW metal1 30000 + SHAPE STRIPE ( 1813000 4557400 ) ( 1813000 4696000 )",
        "      NEW metal2 30000 + SHAPE STRIPE ( 1813000 4557400 ) ( 1813000 4696000 )",
        "      NEW metal1 0 + SHAPE STRIPE ( 1813000 4557400 ) VIA12_10_10_3000_3000",
        # West PVDD01 (Y=1813000, X=304000..423000) - VIA12_10_10 at midpoint 1801900 (clear of 1753200/1850600)
        "      NEW metal1 30000 + SHAPE STRIPE ( 304000 1813000 ) ( 423000 1813000 )",
        "      NEW metal2 30000 + SHAPE STRIPE ( 304000 1813000 ) ( 423000 1813000 )",
        "      NEW metal1 0 + SHAPE STRIPE ( 423000 1801900 ) VIA12_10_10_3000_3000",
        # East PVDD01 (Y=3213000, X=4577000..4696000) - VIA12_10_10 at midpoint 3165500 (clear of 3214200)
        "      NEW metal1 30000 + SHAPE STRIPE ( 4577000 3213000 ) ( 4696000 3213000 )",
        "      NEW metal2 30000 + SHAPE STRIPE ( 4577000 3213000 ) ( 4696000 3213000 )",
        "      NEW metal1 30000 + SHAPE STRIPE ( 4577000 3165500 ) ( 4577000 3213000 )",
        "      NEW metal1 0 + SHAPE STRIPE ( 4577000 3165500 ) VIA12_10_10_3000_3000",
    ]
    vdd_mod = vdd_mod[:-1] + "\n" + "\n".join(pvdd_straps) + " ;"

    # 3. Add 4x PVSS01 pad straps (M2 ONLY across perimeter & VDD ring; VIA12 on Core VSS ring only)
    pvss_straps = [
        # South PVSS01 (X=1813000, Y=304000..500700)
        "      NEW metal2 30000 + SHAPE STRIPE ( 1813000 304000 ) ( 1813000 500700 )",
        "      NEW metal1 0 + SHAPE STRIPE ( 1813000 500700 ) VIA12_10_10_3000_3000",
        # North PVSS01 (X=3213000, Y=4515400..4696000)
        "      NEW metal2 30000 + SHAPE STRIPE ( 3213000 4515400 ) ( 3213000 4696000 )",
        "      NEW metal1 0 + SHAPE STRIPE ( 3213000 4515400 ) VIA12_10_10_3000_3000",
        # West PVSS01 (Y=3213000, X=304000..465000) - pure M2 over VDD M1 bridge
        "      NEW metal2 30000 + SHAPE STRIPE ( 304000 3213000 ) ( 465000 3213000 )",
        # East PVSS01 (Y=1813000, X=4535000..4696000) - pure M2 over VDD M1 bridge
        "      NEW metal2 30000 + SHAPE STRIPE ( 4535000 1813000 ) ( 4696000 1813000 )",
    ]
    vss_mod = vss_block[:-1] + "\n" + "\n".join(pvss_straps) + " ;"

    new_sp = f"SPECIALNETS 2 ;\n{vdd_mod}\n{vss_mod}\nEND SPECIALNETS"
    out_text = text[:m_sp.start()] + new_sp + text[m_sp.end():]
    with open(DEF_OUT, "w") as f:
        f.write(out_text)
    print(f"INFO: Connected Core VDD (4x PVDD01 M1+M2) & Core VSS (4x PVSS01 M2-only) -> {DEF_OUT}")

if __name__ == "__main__":
    main()

