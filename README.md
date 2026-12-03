# EduReg-8 (OS0014) — Final ASIC Project & Tapeout Package

- **Project:** EduReg-8 (`EDUREG8`) — 8-bit Educational Register-Based Microprocessor ASIC
- **Silicon Number:** `OS0014`
- **Technology:** SCL C1D 1.2 µm CMOS, 5 V (2-Poly / 2-Metal)
- **Die Size & Origin:** `5 mm × 5 mm` (`(0, 0)` to `(5000, 5000)` µm, `DBU = 0.001 µm`)
- **Top Cell:** `OS0014`
- **Clock Frequency:** `1.0 MHz` (`1000.0 ns` period; `WNS = 0.00 ns`, `TNS = 0.00 ns`)
- **Filler Inventory:** `11,648` `FILLER1`–`FILLER4` instances (`FILLER5` excluded)
- **Physical & Functional Status:** Core DRC = `0`, Full-Chip DRC = `0`, Core LVS = `PASS`, Power & 33-Signal Connectivity = `PASS`, Post-Fill STA = `MET`, Functional & Package Regression = `8/8 PASS`
- **External Foundry Status:** `TECHNICALLY VERIFIED — EXTERNAL APPROVAL PENDING` (pending signed form, `frame5mmx5mm_OS0014.cdl`, SCL package/bond map, `OPAD04` DC approval, `OS0014` portal receipt, and dummy-metal density clarification)

---

## Folder Structure

| Folder | Contents |
|---|---|
| `01_RTL/` | Final Verilog-2001 RTL (`edureg8_top.v`, `edureg8_chip.v`, `alu_8bit.v`, `register_file_8x8.v`, `instruction_fsm.v`, `instruction_decoder.v`, `synchronizer_debounce.v`, `input_capture.v`, `writeback_unit.v`, `display_controller.v`) |
| `02_TESTBENCH/` | All RTL, board I/O, and post-layout signal/power-aware testbenches + reference model |
| `03_SYNTHESIS/` | Yosys synthesis script (`00_synth.ys`), synthesized gate-level netlist, and synthesis log |
| `04_LAYOUT_FILES/` | Post-fill DEF (`edureg8_v4.def`), gate/power Verilog (`edureg8_v4.v`, `edureg8_v4_pwr.v`), Stage 9 ODB/SPEF, SDC (`edureg8_core_eco.sdc`), LEF, and OpenRCX/OpenSTA logs |
| `05_FINAL_GDS/` | Final portal GDS (`OS0014_EDUREG8_02122026_v0.gds`, `MD5: 7b660d96d5c72b182a82bdd59399b357`, `SHA-256: 100be4c8730188d706a749a24b5555a28a54177dab00ccd3cbdbf02268dc1bfa`), `edureg8_core_v4.gds`, `frame5mmx5mm_OS0014.gds`, `OS0014.gds` |
| `06_DRC/` | Official SCL C1D DRC databases (`v4_core_drc.lyrdb`, `v4_fullchip_drc.lyrdb` — `0` errors each), `OS0014_EDUREG8_02122026_v0_drc.txt`, and DRC logs |
| `07_LVS/` | Core LVS database (`v4_core_lvs.lvsdb` — `Netlists match`), extracted netlist, CDL, and full-chip M1/V1/M2 power & 33-signal connectivity report |
| `08_TCL_SCRIPTS/` | OpenROAD Tcl, KLayout Python/LVS, and shell verification scripts |
| `09_REPORTS_AND_CHECKSUMS/` | Stage 11 post-fill signoff, hierarchy, LVS, STA, filler/density, and tapeout form guides + MD5/SHA-256 manifests |

