# Stage 11 — EduReg-8 V4 Post-Fill Signoff Report

**Project:** EduReg-8 — OS0014  
**Technology:** SCL C1D 1.2 µm CMOS (5 V)  
**Active Release Candidate (Read-Only):** `submission/OS0014_EDUREG8_28112026_v4.gds` (`SHA-256: 100be4c8730188d706a749a24b5555a28a54177dab00ccd3cbdbf02268dc1bfa`, `MD5: 7b660d96d5c72b182a82bdd59399b357`)  
**Preserved V3 Baseline (Read-Only):** `submission/OS0014_EDUREG8_28112026_v3.gds` (`SHA-256: 2bd1c3fbc9f059da0387e47ca795fc3a765aab6cef3811cfbf91aa3b260466a6`, `MD5: e592dcc879cba81299589b8768e880d7`)  
**Final Stage 11 Verdict:** **B. TECHNICALLY VERIFIED — EXTERNAL APPROVAL PENDING**

---

## 1. Executive Summary

All post-fill technical verification checks on `OS0014_EDUREG8_28112026_v4.gds` (`11,648` `FILLER1`–`FILLER4` instances, `FILLER5 = 0`, top cell `OS0014`) **PASSED** with zero regressions relative to the Stage 9 baseline. However, external foundry approvals (`frame5mmx5mm_OS0014.cdl`, `JLCC-44` vs `52-pin DIP CoB` package/bond map, `OPAD04` DC specs, `OS0014` portal receipt, dummy-metal density clarification, and signed tapeout form) remain **BLOCKED / PENDING**; therefore, the design is not yet ready for portal upload.

---

## 2. Verification Matrix (Tasks A–F)

| Task | Check | Result | Details / Evidence |
|---|---|---|---|
| **A. GDS Audit** | Top cell `OS0014`, hierarchy, `0.005 µm` grid, `5×5 mm` | **PASS** | `reports/V4_GDS_HIERARCHY_AUDIT.md` (`Top_cells: ['OS0014']`, `0` `$`-renamed cells, `0` off-5nm insts, `11,648` `FILLER1`–`FILLER4`, `FILLER5 = 0`) |
| **DRC** | Official SCL C1D Core & Full-Chip DRC (`c1d_drc.drc`) | **PASS (`0` / `0`)** | `drc/v4_core_drc.lyrdb`, `drc/v4_fullchip_drc.lyrdb`, `submission/OS0014_EDUREG8_28112026_v4_drc.txt` |
| **B. Core LVS** | `edureg8_core_v4.gds` vs `edureg8_eco_route.cdl` | **PASS** | `INFO : Congratulations! Netlists match.` (`reports/V4_POST_FILL_LVS_REPORT.md`) |
| **B. Full-Chip CDL LVS** | `OS0014_EDUREG8_28112026_v4.gds` vs `frame5mmx5mm_OS0014.cdl` | **BLOCKED** | Approved `frame5mmx5mm_OS0014.cdl` not provided by SCL |
| **C. Power & I/O Connectivity** | `PVDD`, `PVSS`, `CVDD`, `CVSS`, & 33 active I/O signals | **PASS** | `PVDD=true`, `PVSS=true`, `CVDD=true`, `CVSS=true`, `SHORT=false`, `SIG_CONFLICTS=0` (`lvs/v4_power_connectivity_report.md`) |
| **D. Post-Fill RCX & STA** | Fresh OpenRCX + `TYP`/`MAX`/`MIN`/`15 pF` Pkg STA | **PASS (`MET`)** | `0` core `max_slew`/`max_cap`/`max_fanout`, `TYP` setup `+913.586 ns`, hold `+1.651 ns`, `WNS=0.00`/`TNS=0.00`, `71` classified pkg lines (`reports/V4_POST_FILL_STA_REPORT.md`) |
| **E. Functional Regression** | 5 RTL + `tb_stage6_board_io.v` + `tb_edureg8_stage3_pkg.v` (sig & pwr) | **PASS (`8/8`)** | `tb_alu_exhaustive.v` (`395008` vectors, `0` err), `tb_register_file.v` (`0` err), `tb_input_fsm.v` (`0` err), `tb_edureg8_top.v` (`22` assertions, `0` err), `tb_edureg8_continuous_stress.v` (`400` instr), `tb_stage6_board_io.v` (`PASS=22 FAIL=0`), `tb_edureg8_stage3_pkg.v` signal & power-aware (`PASS=27 FAIL=0` each) |
| **F. Submission Docs** | Checksums, manifest, `v3` preservation, tapeout checklist | **PASS / PENDING** | `reports/V4_RELEASE_CHECKSUM_MANIFEST.txt`, `reports/UPDATED_SUBMISSION_INDEX.md`, `submission/stage10_tapeout_form_checklist.md` |
| **External Approvals** | Package/bond map, `OPAD04` DC, `OS0014` receipt, density clarification | **BLOCKED / PENDING** | Consolidated requests in `foundry_requests/consolidated_scl_foundry_requests.md` |

