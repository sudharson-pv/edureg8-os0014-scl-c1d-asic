# Stage 10 Read-Only Filler & Density-Fill Audit — EduReg-8 (OS0014)

**Release Candidate Audited (Unmodified):** `/home/echiphub/final_folder/EDUREG8_STAGE10_TAPEOUT_SUBMISSION/submission/OS0014_EDUREG8_28112026_v3.gds` (`SHA-256: 2bd1c3fbc9f059da0387e47ca795fc3a765aab6cef3811cfbf91aa3b260466a6`)  
**Matching DEF:** `/home/echiphub/final_folder/EDUREG8_STAGE9_FINAL_RELEASE/routing/edureg8_eco_route.def`  
**Audit Mode:** Strictly read-only (no GDS, DEF, ODB, or checksum files modified).

---

## 1. Release GDS & DEF Filler Inventory

| Master | In Release GDS? | GDS Instance Count | DEF `COMPONENTS` Count |
|---|---:|---:|---:|
| `FILLER1` | No (`False`) | `0` | `0` |
| `FILLER2` | No (`False`) | `0` | `0` |
| `FILLER3` | No (`False`) | `0` | `0` |
| `FILLER4` | No (`False`) | `0` | `0` |
| `FILLER5` | No (`False`) | `0` | `0` |

- DEF contains `41` `ROW`s (`y = 535.70 µm` to `4431.70 µm`) and `3,385` `COMPONENTS` (`VDDCON = 0`, `VSSCON = 0`).

---

## 2. Official SCL C1D Library Inspection (`core_c1d.lef` & `core_c1d.gds`)

All five filler masters (`FILLER1`–`FILLER5`) exist in both `/labroot/pdk_c1d_overlay/sclc1d/libs.ref/digital_c1d/lef/core_c1d.lef` and `core_c1d.gds`:

| Master | LEF `SIZE` (µm) | LEF `PIN VSS` `RECT` (µm) | LEF `PIN VDD` `RECT` (µm) | GDS `bbox` (µm) & Layers |
|---|---|---|---|---|
| `FILLER1` | `8.000 × 48.700` | `0.000 0.000 8.000 9.000` | `0.000 39.700 8.000 48.700` | `(-2.650,0.000)–(10.650,50.700)`; `1/0, 3/0, 5/0, 6/0, 8/0, 28/0` |
| `FILLER2` | `4.000 × 48.700` | `0.000 0.000 4.000 5.000` | `0.000 39.700 4.000 48.700` | `(-2.650,0.000)–(6.850,50.700)`; `1/0, 3/0, 5/0, 6/0, 8/0, 28/0` |
| `FILLER3` | `2.000 × 48.700` | `0.000 0.000 2.000 9.000` | `0.000 39.700 2.000 48.700` | `(-2.900,0.000)–(5.100,50.700)`; `1/0, 3/0, 5/0, 6/0, 8/0, 28/0` |
| `FILLER4` | `1.000 × 48.700` | `0.000 0.000 1.000 9.000` | `0.000 39.700 1.000 48.700` | `(-3.400,0.000)–(4.600,50.700)`; `1/0, 3/0, 5/0, 6/0, 8/0, 28/0` |
| `FILLER5` | **`0.01 × 48.700`** | **`0.000 0.000 0.050 9.000`** | **`0.000 39.700 0.050 48.700`** | `(-3.970,0.000)–(4.030,50.700)`; `1/0, 3/0, 5/0, 6/0, 8/0, 28/0` |

- **`FILLER5` Anomaly Confirmed:** `core_c1d.lef` declares `SIZE 0.01 BY 48.700` (`0.010 µm` width), whereas its `VDD` and `VSS` Metal1 pin rectangles extend to `0.050 µm` (`5×` the cell width), and its GDS bounding box is `8.000 µm` wide due to overhanging Nwell/Boron/M1 shapes. `FILLER5` must **not** be inserted without foundry clarification.

---

## 3. Metal1 Follow-Pin PDN Rail Continuity & Independent VDD/VSS Verification

- Inspection of `edureg8_core` layer `8/0` (Metal1) in `submission/OS0014_EDUREG8_28112026_v3.gds` found **`85` continuous horizontal Metal1 rails** (`> 3000 µm` wide; `4104.80 µm` to `4214.00 µm` across `x = [393.00, 4607.00] µm`), spanning **every** one of the `41` standard-cell rows (`y = 535.70 µm` to `4431.70 µm`) plus the top/bottom core power rings.
- Power and ground continuity is therefore **structurally complete via the PDN M1 follow-pin rails**, independent of standard-cell fillers.
- Cross-check with Stage 9/10 geometric connectivity (`verify_fullchip_connectivity.lvs`): `PVDD=true`, `PVSS=true`, `CVDD=true`, `CVSS=true`, `SHORT=false`, `SIG_CONFLICTS=0`.

---

## 4. DRC Deck, Density, Dummy-Fill, Tap, Endcap, and Decap Audit

1. **Official DRC Deck (`c1d_drc.drc`):**
   - Contains **no** metal-density, poly-density, dummy-metal-fill, or antenna rules.
   - Contains ERC welltap/subtap spacing checks (`GUIDELINE_5_SPAC_WELLTAP_PGATE_GT50` and `GUIDELINE_5_SPAC_SUBTAP_NGATE_GT50`), both passing with **`0` items** in Stage 10 Core and Full-Chip DRC.
2. **Separate 1.2 µm Density / Dummy-Fill Runset Search:**
   - Searched `/labroot/pdk_c1d_overlay/sclc1d` and `Comprehensive Procedure Document - SCL 1.2 micron Open PDK.docx`. No separate SCL C1D 1.2 µm density or dummy-metal-fill runset exists in the supplied PDK or submission collateral.
3. **Cell Category Distinction:**
   - **Standard-cell row fillers (`FILLER1`–`FILLER5`):** Listed in `openlane/digital_c1d/config.tcl` (`FP_FILL_CELL`) and `scripts_template/cts_c1d.tcl` (commented out in `placement_c1d.tcl`), **not** required by `c1d_drc.drc`, and deliberately omitted (while preserving `15 µm` placement padding for `1.2.2` Nwell `7.0 µm` spacing).
   - **Dummy-metal density fill:** Not present in `c1d_drc.drc` or any supplied 1.2 µm runset; however, foundry CMP/aggregation requirements during NIELIT/SCL incoming checks cannot be ruled out locally.
   - **Well/substrate taps:** Explicitly disabled in `openlane/digital_c1d/config.tcl` (`# Tap / Decap disabled (no tap/decap cells in C1D PDK)`); standard cells contain internal taps verified by `GUIDELINE_5` (`0` violations).
   - **Endcap cells:** Not present in `core_c1d.lef` / `core_c1d.gds`.
   - **Decap cells:** Not present in `core_c1d.lef` / `core_c1d.gds`.

---

## 5. Final Classification

- **Standard-cell row fillers (`FILLER1`–`FILLER5`):** **NOT REQUIRED by the verified applicable rules** (0 DRC/ERC violations, continuous M1 PDN follow-pin rails across all 41 rows, `PVDD/PVSS/CVDD/CVSS` verified; `FILLER5` LEF pin overhang must be clarified before any future use).
- **Dummy-metal density fill:** **BLOCKED pending written SCL clarification** (no density rule or runset exists in the supplied 1.2 µm PDK/procedure, so zero-DRC alone does not prove foundry CMP exemption; written SCL/NIELIT confirmation is required before modifying or finalizing the release GDS).

