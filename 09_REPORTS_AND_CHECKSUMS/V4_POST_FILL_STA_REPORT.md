# V4 Post-Fill STA Report — EduReg-8 (OS0014)

**Parasitics:** Fresh OpenRCX extraction on `eco_v4/edureg8_v4.def` -> `eco_v4/edureg8_v4.spef` (`stage11_logs/v4_rcx.log`)  
**STA Log:** `stage11_logs/v4_sta.log` (`eco_v4/v4_sta.tcl`)

## 1. Stage 9 Baseline vs V4 Post-Fill Comparison

| Metric | Stage 9 Baseline (`v3`) | Stage 11 Post-Fill (`v4`) | Delta / New Violations |
|---|---:|---:|---|
| Core `max_slew` (`2.50 ns` limit) | `0` | **`0`** | `0` new |
| Core `max_capacitance` | `0` | **`0`** | `0` new |
| Core `max_fanout` | `0` | **`0`** | `0` new |
| Core `TYP` Setup Slack | `+913.586 ns` | **`+913.586 ns`** | `0.000 ns` (**MET**) |
| Core `TYP` Hold Slack | `+1.651 ns` | **`+1.651 ns`** | `0.000 ns` (**MET**) |
| Core `TYP` / `MAX` / `MIN` WNS & TNS | `0.00` / `0.00` | **`0.00` / `0.00`** | `0` (**MET**) |
| Clock Setup / Hold Skew | `+5.01 ns` / `-0.51 ns` | **`+5.01 ns` / `-0.51 ns`** | `0.00 ns` |
| Total Power (`TYP`) | `3.45 mW` (`3.45e-03 W`) | **`3.45 mW` (`3.45e-03 W`)** | `0.00 mW` |
| Package STA (`15 pF`) WNS / TNS | `0.00` / `0.00` (`PAD_STEP[1] +927.88 ns`) | **`0.00` / `0.00` (`PAD_STEP[1] +927.88 ns`)** | `0` (**MET**) |
| Package Electrical Report Lines | `71` (classified) | **`71`** (identical) | `0` new |

**Conclusion:** Inserting `11,648` `FILLER1`–`FILLER4` instances introduced **zero** new timing, slew, capacitance, or fanout violations.
