# Section 4 Coordinate Unit Resolution — EduReg-8 (OS0014)

**Release GDS Inspected (Read-Only):** `submission/OS0014_EDUREG8_28112026_v4.gds`  
**Live Portal Inspection Status:** **UNABLE TO INSPECT** (`chrome_devtools` / browser tools are unavailable in this environment, so live HTML placeholders, tooltips, and JS unit-conversion/validation rules could not be read directly).

---

## 1. Independent GDS Geometry Verification (`klayout -zz`)

| Feature | Verified GDS Value (µm) | Equivalent Value (mm) | Evidence |
|---|---|---|---|
| **Die Origin (Bottom-Left)** | `(0, 0)` µm | `(0, 0)` mm | `OS0014` top cell `BBox_um: (0,0;5000,5000)` |
| **Die Top-Right** | `(5000, 5000)` µm | `(5, 5)` mm | `OS0014` top cell `BBox_um: (0,0;5000,5000)` |
| **Silicon Number Block Bottom-Left** | `(700, 380)` µm | `(0.70, 0.38)` mm | `OS0014_RO.gds` (`(0,0;270,60)`) placed at `(700.0, 380.0)` µm (`dbbox = (700,380;970,440)`); `char_I0` at `(756.300, 409.300)` µm (`700 + 56.3`, `380 + 29.3`) |

---

## 2. Unit Ambiguity Explanation

- **Observed Conflict:** The eChipHub form labels the fields `Die Coordinates (MM)` and `Silicon Number Block Bottom Left (MM)`, yet the portal's `2 mm` default die example displays `X max = 2000` and `Y max = 2000`.
- **Governing Procedure Evidence:** `Comprehensive Procedure Document - SCL 1.2 micron Open PDK.docx` (`scl_procedure_extracted.txt` L36) specifies integer **micrometre (µm)** coordinates (e.g., `10100 µm`), which explains why `2 mm` appears as `2000` in the portal.
- **Unresolved Portal Behavior:** Because live browser inspection is unavailable, we cannot confirm whether the form performs automatic µm/mm conversion or simply has a mislabeled `(MM)` header for µm inputs. **Do not guess** — verify the live input helper text/validation in your browser before saving.

---

## 3. Exact Recommended Entries for All Six Coordinate Fields

| Form Field | If Portal Expects µm *(matches `2000` example & SCL procedure)* | If Portal Expects mm *(matches `(MM)` label)* |
|---|---:|---:|
| **Die Coordinates — X min** | `0` | `0` |
| **Die Coordinates — Y min** | `0` | `0` |
| **Die Coordinates — X max** | `5000` | `5` |
| **Die Coordinates — Y max** | `5000` | `5` |
| **Silicon Number Block Bottom Left — X** | `700` | `0.7` |
| **Silicon Number Block Bottom Left — Y** | `380` | `0.38` |

