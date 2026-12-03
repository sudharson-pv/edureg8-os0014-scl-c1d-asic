# ==============================================================================
# Stage 3 ECO Core-Level SDC Constraints for EduReg-8 (OS0014)
# SCL C1D 1.2 um 5V CMOS | Clock: 1.0 MHz (1000.0 ns period)
# ==============================================================================

set_units -time ns -resistance kOhm -capacitance pF -voltage V -current mA

# 1. Primary Clock Definition (from passive IPAD00 CLK pad)
create_clock -name CLK -period 1000.0 -waveform {0.0 500.0} [get_ports CLK]

set_clock_uncertainty -setup 5.0 [get_clocks CLK]
set_clock_uncertainty -hold  0.5 [get_clocks CLK]
set_clock_transition 2.0 [get_clocks CLK]

# 2. Core Input Constraints (driven by passive IPAD00 pads + off-chip CMOS)
set_input_delay -clock CLK -max 30.0 [get_ports {RESET_N LOAD ENTRY[*]}]
set_input_delay -clock CLK -min 5.0  [get_ports {RESET_N LOAD ENTRY[*]}]
set_driving_cell -lib_cell INVR06 -pin OUT1 [get_ports {RESET_N LOAD ENTRY[*]}]
set_input_transition 2.0 [get_ports {RESET_N LOAD ENTRY[*]}]

# 3. Core Output Constraints (each core output drives 1x OPAD04/IN1 = 0.9937 pF)
set_output_delay -clock CLK -max 30.0 [get_ports {REG_VALID[*] LED_DATA[*] STEP[*] BUSY ZERO CARRY OVERFLOW ERROR}]
set_output_delay -clock CLK -min 5.0  [get_ports {REG_VALID[*] LED_DATA[*] STEP[*] BUSY ZERO CARRY OVERFLOW ERROR}]

# Real on-die capacitive load presented by OPAD04 input pin (scl1u_pads_typ.lib: 0.9937 pF)
set_load 0.9937 [get_ports {REG_VALID[*] LED_DATA[*] STEP[*] BUSY ZERO CARRY OVERFLOW ERROR}]

# 4. Asynchronous Reset Path
# Timing-false across clock launch->capture, while still enforcing max_fanout/cap/slew in P&R!
set_false_path -from [get_ports RESET_N]

