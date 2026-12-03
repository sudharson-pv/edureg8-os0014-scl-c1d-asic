# V4 Post-Fill LVS & Connectivity Report — EduReg-8 (OS0014)

## 1. LVS Status

| Check | GDS | Reference Netlist | Result | Evidence |
|---|---|---|---|---|
| **Core LVS** | `eco_v4/edureg8_core_v4.gds` (`edureg8_core`) | `../EDUREG8_STAGE9_FINAL_RELEASE/lvs/edureg8_eco_route.cdl` | **PASS** (`INFO : Congratulations! Netlists match.`) | `lvs/v4_core_lvs.lvsdb`, `logs/v4_core_lvs.log` |
| **Full-Chip Formal Padframe LVS** | `submission/OS0014_EDUREG8_28112026_v4.gds` (`OS0014`) | `frame5mmx5mm_OS0014.cdl` (missing) | **BLOCKED** | Approved `frame5mmx5mm_OS0014.cdl` not provided by SCL |

## 2. Full-Chip Power & 33-Signal Connectivity (`lvs/v4_power_connectivity_report.md`)

- **All 4 `PVDD01` pads unified (`[26]`):** `true`
- **All 4 `PVSS01` pads unified (`[1]`):** `true`
- **Core VDD ring + Row0 + Row40 connected to `PVDD01`:** `true`
- **Core VSS ring + Row0 + Row40 connected to `PVSS01`:** `true`
- **VDD-to-VSS short anywhere on die:** `false`
- **All 33 active I/O signals (`CLK`, `RESET_N`, `LOAD`, `ENTRY[3:0]`, `LED_DATA[7:0]`, `REG_VALID[7:0]`, `STEP[4:0]`, `BUSY`, `ZERO`, `CARRY`, `OVERFLOW`, `ERROR`):** **`33/33` PASS** (`SIG_CONFLICTS = 0`, zero opens, zero shorts, zero floating power pins).
