# SCL eChipHub Tapeout Submission Form — Field-by-Field Guide (EduReg-8 / OS0014)

**Design:** EduReg-8 (`EDUREG8`)  
**Silicon Number:** `OS0014`  
**Technology:** SCL C1D 1.2 µm CMOS, 5 V  
**Active GDS (`v4` / `v0` copy):** `submission/OS0014_EDUREG8_28112026_v4.gds` (`~/EDUREG8_OS0014_TAPEOUT_SUBMISSION_PREPARATION/01_PORTAL_UPLOAD_FILES/OS0014_EDUREG8_28112026_v0.gds`)  
**Browser Inspection Note:** `chrome_devtools` was unavailable in this session, so the live eChipHub portal tabs/profile could not be read automatically. All locally verified values are populated below; portal-only account fields and unresolved foundry items are explicitly marked `USER INPUT REQUIRED` or `BLOCKED`.

---

## Master Field-by-Field Table (All 9 Sections)

| Section | Field | Recommended Value | Evidence Source | Status |
|---|---|---|---|---|
| **1. Personal Information** | Designer Name | *Do not fabricate* | Not stored locally; requires eChipHub profile | `USER INPUT REQUIRED` |
| **1. Personal Information** | Institution & Department | *Do not fabricate* | Not stored locally; requires eChipHub profile | `USER INPUT REQUIRED` |
| **1. Personal Information** | Team / Member Details | *Do not fabricate* | Not stored locally | `USER INPUT REQUIRED` |
| **1. Personal Information** | Email & Contact Details | *Do not fabricate* | Requires authorized eChipHub login | `USER INPUT REQUIRED` |
| **1. Personal Information** | eChipHub Account Login | *Same login used to download PDK & request `OS0014`* | `scl_procedure_extracted.txt` L4, L29 | `USER INPUT REQUIRED` |
| **2. Project Information** | Silicon Number | `OS0014` (portal receipt verification pending) | `OS0014.gds`, `stage10_silicon_number_verification.md` | `BLOCKED` (receipt) |
| **2. Project Information** | Submission Date | *Actual date of portal submission (`ddmmyyyy`)* | `scl_procedure_extracted.txt` L44 | `USER INPUT REQUIRED` |
| **2. Project Information** | Design Name | `EduReg-8` (`EDUREG8`) | `rtl/edureg8_top.v`, `STAGE11_POST_FILL_SIGNOFF_REPORT.md` | `VERIFIED` |
| **2. Project Information** | Technology | `SCL C1D 1.2 µm CMOS (5 V, 2-Poly / 2-Metal)` | `c1d_drc.drc`, `EduReg8_OS0014_Design_User_Manual_v1.0.pdf` | `VERIFIED` |
| **2. Project Information** | ASIC Type | `Digital CMOS` | `rtl/edureg8_chip.v`, `c1d_core_typ.lib` | `VERIFIED` |
| **2. Project Information** | Actual Operating Frequency | `1.0 MHz` (`1000.0 ns` period; max STA Fmax ~`11.6 MHz`) | `edureg8_core_eco.sdc`, `edureg8_top.v` L12-13 (`20 ms`/`250 ms @ 1 MHz`) | `VERIFIED` |
| **2. Project Information** | Intended Application | `8-bit register-based educational microprocessor trainer IC` | `rtl/edureg8_top.v`, `EduReg8_OS0014_Design_User_Manual_v1.0.pdf` | `VERIFIED` |
| **2. Project Information** | Project Introduction | *Use exact text in Section 2 below* | `rtl/*.v`, `STAGE11_POST_FILL_SIGNOFF_REPORT.md` | `VERIFIED` |
| **2. Project Information** | Design Workflow | *Use exact text in Section 3 below* | `scripts/*.tcl`, `logs/`, `STAGE11_POST_FILL_SIGNOFF_REPORT.md` | `VERIFIED` |
| **3. Physical Design Info** | Operating System | `Ubuntu 24.04.5 LTS (Noble Numbat), Linux 7.0.0-44-generic` | `/etc/os-release`, `uname -r` | `VERIFIED` |
| **3. Physical Design Info** | Layout / P&R Tool | `OpenROAD 26Q4-572-g0e9ae8c4fd` | `openroad -version`, `06_route.log` | `VERIFIED` |
| **3. Physical Design Info** | DRC Tool | `KLayout 0.30.5` | `klayout -v`, `logs/v4_drc_fullchip.log` | `VERIFIED` |
| **3. Physical Design Info** | DRC Rule File | `c1d_drc.drc (Version 1.1, 04-Sep-2026)` | `/labroot/pdk_c1d_overlay/sclc1d/libs.tech/klayout/tech/drc/c1d_drc.drc` | `VERIFIED` |
| **3. Physical Design Info** | Synthesis / STA / Sim | `Yosys 0.9`, `OpenSTA 3.1.0`, `Icarus Verilog 11.0` | `yosys -V`, `sta -version`, `iverilog -V` | `VERIFIED` |
| **4. Die Info & GDSII** | Die Width × Height | `5 mm × 5 mm` (`5000 µm × 5000 µm`) | `V4_GDS_HIERARCHY_AUDIT.md`, `klayout` bbox | `VERIFIED` |
| **4. Die Info & GDSII** | GDS Origin (Bottom-Left) | `(0, 0)` | `V4_GDS_HIERARCHY_AUDIT.md`, `scl_procedure_extracted.txt` L36 | `VERIFIED` |
| **4. Die Info & GDSII** | Top-Right Boundary | `5000, 5000` (in µm, matching `2000` for 2 mm; confirm form unit) | `scl_procedure_extracted.txt` L36 (`10100 µm` example) | `VERIFIED` (confirm unit) |
| **4. Die Info & GDSII** | Silicon No. Block Placement | `OS0014` characters at `x=756.300..844.109, y=409.300..434.450 µm` (from `(700, 380)` µm origin) | `klayout` hierarchy check on `v4` GDS | `VERIFIED` |
| **4. Die Info & GDSII** | GDS Top Cell | `OS0014` | `V4_GDS_HIERARCHY_AUDIT.md` | `VERIFIED` |
| **4. Die Info & GDSII** | Minimum Grid | `0.005 µm` (`DBU = 0.001 µm`, `0` off-5nm instances) | `V4_GDS_HIERARCHY_AUDIT.md` | `VERIFIED` |
| **4. Die Info & GDSII** | GDS File Size | `5,579,702 bytes` (`5.4 MiB`) | `stat -c%s OS0014_EDUREG8_28112026_v4.gds` | `VERIFIED` |
| **4. Die Info & GDSII** | GDS MD5 Checksum | `7b660d96d5c72b182a82bdd59399b357` | `MD5SUMS_RECALCULATED.txt` | `VERIFIED` |
| **4. Die Info & GDSII** | GDS SHA-256 Checksum | `100be4c8730188d706a749a24b5555a28a54177dab00ccd3cbdbf02268dc1bfa` | `SHA256SUMS_RECALCULATED.txt` | `VERIFIED` |
| **5. PDK Dataset Info** | PDK Name & Version | `SCL C1D 1.2 µm` (DRC `v1.1 04-Sep-2026`; Lib `rev 1.00`, SiliconSmart `Mar 09, 2026`) | `config.tcl`, `c1d_drc.drc`, `c1d_core_typ.lib` | `VERIFIED` |
| **5. PDK Dataset Info** | Standard-Cell Library | `core_c1d` (`USED`) | `core_c1d.lef`, `core_c1d.gds`, `v4` cell inventory | `VERIFIED` |
| **5. PDK Dataset Info** | I/O Library | `io_c1d` (`USED`: `26 OPAD04`, `18 IPAD00`, `4 PVDD01`, `4 PVSS01`) | `io_c1d.lef`, `io_c1d.gds`, `frame5mmx5mm_OS0014.gds` | `VERIFIED` |
| **5. PDK Dataset Info** | External Libraries | `None` (`0` external cells in `v4` GDS) | `klayout` full 47-cell inventory | `VERIFIED` |
| **6. CoB Package & Pins** | Package & Bond Map | `BLOCKED — SCL PACKAGE AND BOND MAP CONFIRMATION REQUIRED` (`JLCC-44` vs `52-pin DIP CoB`) | `stage10_package_selection.md` | `BLOCKED` |
| **7. Deliverable Option** | Delivery Option | `USER DECISION REQUIRED` (20+20 / 40 bare / 40 packaged) | `scl_procedure_extracted.txt` L60-63 | `USER INPUT REQUIRED` |
| **8. Final Dataset Transfer** | 4 Required Files | `v4`/`v0` GDS (`5,579,702 B`), DRC txt (`309 B`), MD5 txt, Signed Form | `01_PORTAL_UPLOAD_FILES/`, `02_OFFICIAL_FORM_PENDING/` | `PENDING` (signed form) |
| **9. Tapeout Checklist** | Checklist Rows | See Section 10 below (`YES` for technical GDS/DRC; `BLOCKED`/`PENDING` for foundry/form) | `STAGE11_POST_FILL_SIGNOFF_REPORT.md` | `PARTIAL` |

---

## 2. Exact Text to Paste — Project Introduction

> **EduReg-8 (OS0014)** is an 8-bit register-based educational microprocessor ASIC implemented in the **SCL C1D 1.2 µm 5 V CMOS** (2-Poly / 2-Metal) process on a **5 mm × 5 mm** die (`52` I/O and power pads: `26 × OPAD04`, `18 × IPAD00`, `4 × PVDD01`, `4 × PVSS01`). Designed to operate at **1.0 MHz** (`1000 ns` clock period), the processor accepts interactive pushbutton and 4-bit nibble inputs (`CLK`, `RESET_N`, `LOAD`, `ENTRY[3:0]`) through a 2-flip-flop synchronizer and hardware debounce unit (`20 ms` at `1 MHz`), sequences multi-nibble instruction entry via a finite-state machine (`instruction_fsm`) and decoder (`instruction_decoder`), and executes 16 arithmetic, logical, shift, compare, move, clear, and register-read operations across an 8×8-bit register file (`register_file_8x8`) and 8-bit ALU (`alu_8bit`). All internal register states, active data, execution step progress, and status flags are exposed directly on 26 front-panel LED indicator outputs (`REG_VALID[7:0]`, `LED_DATA[7:0]`, `STEP[4:0]`, `BUSY`, `ZERO`, `CARRY`, `OVERFLOW`, `ERROR`) for hands-on computer architecture and digital design education.

---

## 3. Exact Text to Paste — Design Workflow

> 1. **RTL Design & Functional Verification:** Modular Verilog-2001 RTL (`edureg8_top`, `synchronizer_debounce`, `input_capture`, `instruction_decoder`, `instruction_fsm`, `register_file_8x8`, `alu_8bit`, `writeback_unit`, `display_controller`, `edureg8_chip`) verified using **Icarus Verilog 11.0** across exhaustive ALU (`395,008` vectors), register-file, FSM/debounce, top-level, and continuous-stress testbenches.
> 2. **Synthesis & Physical Implementation:** Logic synthesis with **Yosys 0.9** targeting `c1d_core_typ.lib`, followed by floorplanning (`5 mm × 5 mm` standard padframe `frame5mmx5mm_OS0014`), power-grid generation, `15 µm`-padded placement (`1.2.2` Nwell spacing compliance), clock-tree synthesis (with `u_clk_iso` isolation), incremental fanout and transition closure (`MX201B + INVR01` ECO), 2-layer detailed routing (`metal1`–`metal2`), and `11,648` `FILLER1`–`FILLER4` insertion (`FILLER5` excluded) in **OpenROAD 26Q4-572-g0e9ae8c4fd**.
> 3. **Parasitic Extraction & Multi-Corner STA:** Post-fill RC extraction via **OpenROAD OpenRCX** (`scl_c1d.rcx.lib`) and static timing analysis via **OpenSTA 3.1.0** across `TYP`, `MAX`, `MIN`, and `15 pF` package corners (`WNS = 0.00 ns`, `TNS = 0.00 ns`, `0` core transition/capacitance/fanout violations).
> 4. **Physical, Connectivity & Post-Fill Regression:** **KLayout 0.30.5** streamout with integrated `OS0014` Silicon Number block (top cell `OS0014`), **0** Core and **0** Full-Chip DRC errors using official `c1d_drc.drc` (`v1.1`), Core LVS **PASS**, full-chip M1/V1/M2 power & 33-signal connectivity **PASS**, and `8/8` RTL + post-layout signal/power-aware simulations **PASS**.

---

## 4. Tool Names and Versions (Observed)

| Role | Tool | Exact Version | Evidence |
|---|---|---|---|
| Operating System | Ubuntu Linux | `Ubuntu 24.04.5 LTS (Noble Numbat)`, kernel `7.0.0-44-generic` | `/etc/os-release`, `uname -r` |
| Logic Synthesis | Yosys | `Yosys 0.9 (git sha1 1979e0b)` | `yosys -V` |
| P&R / Floorplan / CTS / RCX | OpenROAD | `26Q4-572-g0e9ae8c4fd` | `openroad -version` |
| Static Timing Analysis | OpenSTA | `3.1.0` | `sta -version` |
| Layout / Streamout / DRC / LVS | KLayout | `KLayout 0.30.5` | `klayout -v` |
| DRC Rule Deck | SCL C1D DRC | `c1d_drc.drc` (`Version 1.1`, `04-Sep-2026`) | `c1d_drc.drc` header |
| Simulation | Icarus Verilog | `11.0 (stable) (b2f2414)` | `iverilog -V` |

---

## 5. Die Coordinates and Units

- **Physical GDS Window:** `(0.0, 0.0)` to `(5000.0, 5000.0)` µm (`5 mm × 5 mm`, `DBU = 0.001 µm`, `0` off-5nm instances).
- **Portal Unit Discrepancy Note:** The SCL procedure (`scl_procedure_extracted.txt` L36) specifies integer micron coordinates (e.g. `10100 µm`), and the form's `2000` example for a `2 mm` die confirms integer µm entries despite the `MM` label. Enter **`0, 0`** (bottom-left) and **`5000, 5000`** (top-right) if the portal validates integer µm; verify in the live browser tooltip before saving.

---

## 6. GDS Filename, Byte Size, and Checksums

- **Stage 11 Active Filename:** `OS0014_EDUREG8_28112026_v4.gds` (byte-identical home copy: `OS0014_EDUREG8_28112026_v0.gds`)
- **Byte Size:** `5,579,702` bytes
- **MD5:** `7b660d96d5c72b182a82bdd59399b357`
- **SHA-256:** `100be4c8730188d706a749a24b5555a28a54177dab00ccd3cbdbf02268dc1bfa`
- **DRC Report:** `OS0014_EDUREG8_28112026_v4_drc.txt` (`309` bytes, MD5 `e73da735148782365e28fc3ef7f7ee61`, SHA-256 `e2090596304c03ed54f34b33d9aed5e9a4cac5ab737112e3bbe7c42044cafeb7`)

---

## 7. PDK Library Table

| Library | Role | Used? | Source |
|---|---|---|---|
| `core_c1d` | Standard-cell library (`ADNR01..XOR201`, `FILLER1..4`) | **YES** | `/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/` |
| `io_c1d` | I/O & power pads (`OPAD04`, `IPAD00`, `PVDD01`, `PVSS01`) | **YES** | `/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/` |
| `OS0014.gds` | SCL Silicon Number block (`OS_SCL_logo`, `char_I0/I1/I4`) | **YES** | `/home/echiphub/Downloads/OS0014.gds` |
| External Libraries | Third-party / non-SCL IP | **NONE** | Audited all 47 cells in `v4` GDS |

---

## 8. Package Resolution & 9. Delivery Option

- **Package Resolution:** **`BLOCKED — SCL PACKAGE AND BOND MAP CONFIRMATION REQUIRED`** (`EduReg8_OS0014_Design_User_Manual_v1.0.pdf` states `JLCC-44`, whereas SCL Procedure Annexure-I lists `52-pin DIP CoB` for a `5 mm × 5 mm`, `52`-pad die; no OS0014-specific SCL package assignment or bonding diagram exists locally).
- **Delivery Option:** **`USER DECISION REQUIRED`** — choose one of:
  1. `20 bare dies + 20 CoB packaged devices`
  2. `40 bare dies`
  3. `40 packaged devices`

---

## 10. Tapeout Checklist Status

| Checklist Item | Classification | Evidence / Reason |
|---|---|---|
| GDSII database provided | **YES** | `OS0014_EDUREG8_28112026_v4.gds` (`5,579,702` bytes) |
| Silicon Number block inserted (`OS0014`) | **YES** | `char_I0` (×2), `char_I1`, `char_I4` integrated unchanged |
| `0.005 µm` grid compliance | **YES** | `DBU = 0.001 µm`, `0` off-5nm instances |
| Top cell exactly `OS0014` | **YES** | `Top_cells: ['OS0014']` |
| Origin `(0,0)` & even top-right `(5000,5000)` | **YES** | `(0.0, 0.0)` to `(5000.0, 5000.0)` µm |
| Latest official DRC deck used (`c1d_drc.drc` v1.1) | **YES** | `0` Core / `0` Full-Chip DRC markers |
| Final DRC reports included | **YES** | `v4_core_drc.lyrdb`, `v4_fullchip_drc.lyrdb`, `*_drc.txt` |
| Core LVS & 33-signal connectivity PASS | **YES** | `V4_POST_FILL_LVS_REPORT.md` |
| Full-chip formal padframe CDL LVS | **BLOCKED** | Missing `frame5mmx5mm_OS0014.cdl` |
| Package selection & bonding diagram | **BLOCKED** | `JLCC-44` vs `52-pin DIP CoB` unresolved |
| `OPAD04` DC electrical approval | **BLOCKED** | Pending written SCL confirmation |
| `OS0014` portal allocation receipt | **BLOCKED** | Must be verified on eChipHub account |
| Dummy-metal density clarification | **PENDING** | No density rule in `c1d_drc.drc`; awaiting SCL reply |
| Official signed submission form | **PENDING** | Requires designer entry, delivery option, & signature |

---

## 11. Exact Unresolved Questions (For User & SCL)

### Questions for the User
1. **Section 1 (Personal Info):** Please provide your exact **Designer Name, Institution, Department, Email, Phone, and Team Member details** as registered on your eChipHub account.
2. **Section 2 (Submission Date):** What exact **submission date (`ddmmyyyy`)** should be entered on the form?
3. **Section 4 (Portal Coordinate Unit):** In your live eChipHub browser form, does the Die Information field accept `5000` (integer µm, matching `2000` for 2 mm) or `5` (mm)?
4. **Section 7 (Deliverable Option):** Which delivery option do you select: **(1) 20 bare dies + 20 CoB packaged devices**, **(2) 40 bare dies**, or **(3) 40 packaged devices**?

### Questions for SCL / NIELIT (via eChipHub)
1. **Padframe CDL:** Please provide the approved `frame5mmx5mm_OS0014.cdl` for formal full-chip GDS-vs-CDL LVS.
2. **Package & Bond Map:** Please confirm whether `OS0014` is assigned to **52-pin DIP CoB** or **JLCC-44**, and provide the official bonding diagram and CoB footprint.
3. **OPAD04 DC Specs:** Please provide DC `VOH`/`VOL`/`IOH`/`IOL` limits and confirm approval of `INVR04 -> OPAD04` driving `1.5 kΩ` LED loads.
4. **Allocation Receipt:** Please confirm the official `OS0014` Silicon Number allocation receipt for the designer's eChipHub account.
5. **Filler & Dummy-Metal Density:** Please confirm whether `FILLER1`–`FILLER4` (`11,648` instances, `FILLER5` excluded) satisfies 1.2 µm submission rules and whether any dummy-metal density fill or antenna check is required.

