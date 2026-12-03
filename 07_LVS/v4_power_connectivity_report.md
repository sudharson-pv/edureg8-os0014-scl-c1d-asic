# Stage 3 ECO Full-Chip Geometric & Power Connectivity Verification

**GDS Verified:** `/home/echiphub/final_folder/EDUREG8_STAGE10_TAPEOUT_SUBMISSION/submission/OS0014_EDUREG8_28112026_v4.gds`
**Top Cell:** `OS0014`

## 1. Power & Ground Pad-to-Core Connectivity (Defect B)

- **All 4 PVDD01 pads electrically unified:** `true` (cluster: `[26]`)
- **All 4 PVSS01 pads electrically unified:** `true` (cluster: `[1]`)
- **Core VDD ring + Row0 + Row40 connected to PVDD01:** `true`
- **Core VSS ring + Row0 + Row40 connected to PVSS01:** `true`
- **VDD-to-VSS short anywhere on die:** `false`

| Probe Location | Cluster IDs | Matches Target Rail |
|---|---|---|
| `PVDD01_S` | `[26]` | `PASS` |
| `PVDD01_N` | `[26]` | `PASS` |
| `PVDD01_W` | `[26]` | `PASS` |
| `PVDD01_E` | `[26]` | `PASS` |
| `PVSS01_S` | `[1]` | `PASS` |
| `PVSS01_N` | `[1]` | `PASS` |
| `PVSS01_W` | `[1]` | `PASS` |
| `PVSS01_E` | `[1]` | `PASS` |
| `CORE_VDD_W` | `[26]` | `PASS` |
| `CORE_VDD_S` | `[26]` | `PASS` |
| `CORE_VDD_ROW0` | `[26]` | `PASS` |
| `CORE_VDD_ROW40` | `[26]` | `PASS` |
| `CORE_VSS_W` | `[1]` | `PASS` |
| `CORE_VSS_S` | `[1]` | `PASS` |
| `CORE_VSS_ROW0` | `[1]` | `PASS` |
| `CORE_VSS_ROW40` | `[1]` | `PASS` |

## 2. All 33 Signal Pad-to-Core Connectivity & Short/Open Audit (Defects A, B, C)

- **Signal pin conflicts / shorts / opens:** `0`

| Signal Pin | Pad Probe (um) | Cluster ID | Isolation Status | Core Shapes |
|---|---|---|---|---|
| `BUSY` | `(304.9, 4392.525)` | `8002` | `PASS` | `M1=8, V1=5` |
| `CARRY` | `(304.9, 2642.525)` | `4579` | `PASS` | `M1=8, V1=5` |
| `CLK` | `(871.05, 304.9)` | `17` | `PASS` | `M1=9, V1=6` |
| `ENTRY[0]` | `(3671.05, 304.9)` | `22` | `PASS` | `M1=7, V1=5` |
| `ENTRY[1]` | `(4371.05, 304.9)` | `24` | `PASS` | `M1=7, V1=5` |
| `ENTRY[2]` | `(4695.1, 521.05)` | `44` | `PASS` | `M1=7, V1=5` |
| `ENTRY[3]` | `(4695.1, 1221.05)` | `983` | `PASS` | `M1=7, V1=5` |
| `ERROR` | `(304.9, 892.525)` | `834` | `PASS` | `M1=14, V1=9` |
| `LED_DATA[0]` | `(4695.1, 2642.525)` | `4605` | `PASS` | `M1=8, V1=5` |
| `LED_DATA[1]` | `(4695.1, 3692.525)` | `6513` | `PASS` | `M1=10, V1=5` |
| `LED_DATA[2]` | `(4695.1, 4392.525)` | `7774` | `PASS` | `M1=8, V1=5` |
| `LED_DATA[3]` | `(4742.525, 4695.1)` | `8022` | `PASS` | `M1=10, V1=7` |
| `LED_DATA[4]` | `(4392.475, 4695.1)` | `8166` | `PASS` | `M1=8, V1=5` |
| `LED_DATA[5]` | `(4042.525, 4695.1)` | `8163` | `PASS` | `M1=8, V1=5` |
| `LED_DATA[6]` | `(3692.575, 4695.1)` | `8161` | `PASS` | `M1=8, V1=5` |
| `LED_DATA[7]` | `(2992.525, 4695.1)` | `8154` | `PASS` | `M1=5, V1=3` |
| `LOAD` | `(2621.05, 304.9)` | `28` | `PASS` | `M1=7, V1=5` |
| `OVERFLOW` | `(304.9, 1592.525)` | `2303` | `PASS` | `M1=8, V1=5` |
| `REG_VALID[0]` | `(542.525, 304.9)` | `16` | `PASS` | `M1=5, V1=3` |
| `REG_VALID[1]` | `(1242.525, 304.9)` | `18` | `PASS` | `M1=8, V1=5` |
| `REG_VALID[2]` | `(2292.525, 304.9)` | `20` | `PASS` | `M1=8, V1=5` |
| `REG_VALID[3]` | `(2992.525, 304.9)` | `21` | `PASS` | `M1=8, V1=5` |
| `REG_VALID[4]` | `(4042.525, 304.9)` | `23` | `PASS` | `M1=8, V1=5` |
| `REG_VALID[5]` | `(4742.525, 304.9)` | `25` | `PASS` | `M1=8, V1=5` |
| `REG_VALID[6]` | `(4695.1, 892.525)` | `982` | `PASS` | `M1=8, V1=5` |
| `REG_VALID[7]` | `(4695.1, 1592.525)` | `2251` | `PASS` | `M1=8, V1=5` |
| `RESET_N` | `(1571.05, 304.9)` | `19` | `PASS` | `M1=4, V1=3` |
| `STEP[0]` | `(2642.575, 4695.1)` | `8152` | `PASS` | `M1=8, V1=5` |
| `STEP[1]` | `(2292.525, 4695.1)` | `8151` | `PASS` | `M1=8, V1=5` |
| `STEP[2]` | `(1592.575, 4695.1)` | `8149` | `PASS` | `M1=8, V1=5` |
| `STEP[3]` | `(1242.525, 4695.1)` | `8148` | `PASS` | `M1=8, V1=5` |
| `STEP[4]` | `(542.525, 4695.1)` | `8146` | `PASS` | `M1=5, V1=3` |
| `ZERO` | `(304.9, 3692.525)` | `6645` | `PASS` | `M1=8, V1=5` |
