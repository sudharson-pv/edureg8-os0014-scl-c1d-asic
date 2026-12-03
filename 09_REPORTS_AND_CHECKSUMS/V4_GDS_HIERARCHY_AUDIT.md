# V4 GDS Hierarchy Audit — EduReg-8 (OS0014)

**Release Candidate Audited (Read-Only):** `submission/OS0014_EDUREG8_28112026_v4.gds`  
**Core GDS Audited (Read-Only):** `eco_v4/edureg8_core_v4.gds`  
**Audit Status:** **PASS**

## 1. Top-Level & Hierarchy Compliance

- **Top-Level Cell:** `OS0014` (`Top_cells: ['OS0014']` — single top cell, zero orphan top cells)
- **Die Size & Origin:** `(0.0, 0.0)` to `(5000.0, 5000.0)` µm (`5.0 mm × 5.0 mm`, even-integer top-right)
- **Database Unit (DBU) & Grid:** `DBU = 0.001 µm`; `edureg8_core_off_5nm_insts = 0` (`100%` `0.005 µm` grid compliant)
- **Duplicate / `$`-Renamed Cells:** `[]` (`0` duplicate or conflicting cell names; `47` unique cells total)
- **Direct Children of `OS0014`:**
  - `char_I0` (`2` instances)
  - `char_I1` (`1` instance)
  - `char_I4` (`1` instance)
  - `edureg8_core` (`1` instance)
  - `frame5mmx5mm_OS0014` (`1` instance)

## 2. Standard-Cell Filler Inventory

| Master | Count in `v4` GDS | Notes |
|---|---:|---|
| `FILLER1` | `10,752` | Placed inside `edureg8_core` |
| `FILLER2` | `295` | Placed inside `edureg8_core` |
| `FILLER3` | `305` | Placed inside `edureg8_core` |
| `FILLER4` | `296` | Placed inside `edureg8_core` |
| `FILLER5` | **`0`** | Excluded (`0.010 µm` LEF vs `8.000 µm` GDS defect) |
| **Total** | **`11,648`** | `0` Core DRC / `0` Full-Chip DRC |
