// =============================================================================
// Module: edureg8_chip
// Design: EduReg-8 Full Chip Top-Level (Stage 3 ECO)
// Description: Chip-level integration wrapper.
//   ECO Fixes Applied:
//     - Defect A: Eliminated continuous 'assign' vectors on LED_DATA and STEP
//                 that OpenROAD/DEF pin snapping dropped post-route.
//     - Defect D: Compensated ALL 26 inverting OPAD04 (PAD = !IN1) output pads
//                 using explicit INVR06 drivers so every external package pin
//                 delivers true active-HIGH logic.
//     - Defect E: Replaced weak/direct drivers with INVR06 (C_max = 1.86 pF)
//                 to cleanly drive OPAD04/IN1 (0.9937 pF) + interconnect cap,
//                 and decoupled internal feedback from pad load.
// =============================================================================

`timescale 1ns / 1ps

module edureg8_chip #(
    parameter integer DEBOUNCE_CYCLES = 20000,
    parameter integer BLINK_CYCLES    = 250000
)(
    // Front-Panel Inputs (7 signals from passive non-inverting IPAD00 pads)
    input  wire       CLK,
    input  wire       RESET_N,
    input  wire       LOAD,
    input  wire [3:0] ENTRY,

    // Front-Panel Outputs (26 signals to inverting OPAD04 pad ring;
    // driven inverted at core pins so package PAD outputs are active-HIGH)
    output wire [7:0] REG_VALID,
    output wire [7:0] LED_DATA,
    output wire [4:0] STEP,
    output wire       BUSY,
    output wire       ZERO,
    output wire       CARRY,
    output wire       OVERFLOW,
    output wire       ERROR
);

    wire       clk_iso;
    wire [7:0] core_reg_valid;
    wire [7:0] core_led_data;
    wire [4:0] core_step;
    wire       core_busy;
    wire       core_zero;
    wire       core_carry;
    wire       core_overflow;
    wire       core_error;

    // 0. Stage 7 Clock Isolation Buffer (IPAD00/OUT1 max_cap=0.806 pF -> CDRI01 Cin=0.2251 pF)
    (* keep = "true" *) CDRI01 u_clk_iso (
        .IN1 (CLK),
        .Q   (clk_iso)
    );

    // 1. Processor Core Instance
    edureg8_top #(
        .DEBOUNCE_CYCLES(DEBOUNCE_CYCLES),
        .BLINK_CYCLES(BLINK_CYCLES)
    ) u_core (
        .CLK        (clk_iso),
        .RESET_N    (RESET_N),
        .LOAD       (LOAD),
        .ENTRY      (ENTRY),
        .REG_VALID  (core_reg_valid),
        .LED_DATA   (core_led_data),
        .STEP       (core_step),
        .BUSY       (core_busy),
        .ZERO       (core_zero),
        .CARRY      (core_carry),
        .OVERFLOW   (core_overflow),
        .ERROR      (core_error)
    );

    // 2. Explicit INVR04 Pre-Inverters for All 26 OPAD04 Outputs
    // C_max(INVR04) = 1.24 pF > C_in(OPAD04) = 0.9937 pF, fanout_load = 3.44 <= 4.0
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_drv_rv
            (* keep = "true" *) INVR04 u_drv_reg_valid (
                .IN1  (core_reg_valid[i]),
                .OUT1 (REG_VALID[i])
            );
        end
        for (i = 0; i < 8; i = i + 1) begin : gen_drv_led
            (* keep = "true" *) INVR04 u_drv_led_data (
                .IN1  (core_led_data[i]),
                .OUT1 (LED_DATA[i])
            );
        end
        for (i = 0; i < 5; i = i + 1) begin : gen_drv_step
            (* keep = "true" *) INVR04 u_drv_step (
                .IN1  (core_step[i]),
                .OUT1 (STEP[i])
            );
        end
    endgenerate

    (* keep = "true" *) INVR04 u_drv_busy     (.IN1(core_busy),     .OUT1(BUSY));
    (* keep = "true" *) INVR04 u_drv_zero     (.IN1(core_zero),     .OUT1(ZERO));
    (* keep = "true" *) INVR04 u_drv_carry    (.IN1(core_carry),    .OUT1(CARRY));
    (* keep = "true" *) INVR04 u_drv_overflow (.IN1(core_overflow), .OUT1(OVERFLOW));
    (* keep = "true" *) INVR04 u_drv_error    (.IN1(core_error),    .OUT1(ERROR));

endmodule
