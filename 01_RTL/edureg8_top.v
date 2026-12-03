// =============================================================================
// Module: edureg8_top
// Design: EduReg-8 (SCL C1D 1.2 um Digital CMOS)
// Description: Top-level module of the 8-bit register-based educational processor.
//              Integrates synchronizer/debounce, instruction FSM, decoder,
//              8x8-bit register file, 16-operation ALU, writeback unit, and display.
// =============================================================================

`timescale 1ns / 1ps

module edureg8_top #(
    parameter integer DEBOUNCE_CYCLES = 20000, // Hardware default (20 ms @ 1 MHz)
    parameter integer BLINK_CYCLES    = 250000  // Hardware default (250 ms @ 1 MHz)
)(
    // Front-Panel Inputs (7 signals)
    input  wire       CLK,
    input  wire       RESET_N,
    input  wire       LOAD,
    input  wire [3:0] ENTRY,

    // Front-Panel Visual Indicators (26 signals)
    output wire [7:0] REG_VALID,
    output wire [7:0] LED_DATA,
    output wire [4:0] STEP,
    output wire       BUSY,
    output wire       ZERO,
    output wire       CARRY,
    output wire       OVERFLOW,
    output wire       ERROR
);

    // -------------------------------------------------------------------------
    // Internal Interconnect Nets
    // -------------------------------------------------------------------------
    wire       load_event;

    wire [3:0] opcode;
    wire [2:0] src_a_addr;
    wire [2:0] src_b_addr;
    wire [2:0] dest_addr;
    wire [7:0] immediate_data;

    wire       exec_pulse;
    /* verilator lint_off UNUSEDSIGNAL */
    wire [2:0] current_step_id;
    /* verilator lint_on UNUSEDSIGNAL */
    wire [4:0] step_active;
    wire [4:0] step_done;

    wire       needs_src_a;
    wire       needs_src_b;
    wire       needs_dest;
    wire       needs_immediate;
    wire       reg_write_en;
    wire       is_nop;
    wire       is_cmp;
    wire       is_read;
    wire       is_clr;

    wire [7:0] rf_rdata_a;
    wire [7:0] rf_rdata_b;
    wire [2:0] rf_waddr;
    wire [7:0] rf_wdata;
    wire       rf_wen;

    wire [7:0] alu_result;
    wire       alu_zero;
    wire       alu_carry;
    wire       alu_overflow;

    // -------------------------------------------------------------------------
    // 1. Pushbutton Synchronizer & Debounce Filter
    // -------------------------------------------------------------------------
    synchronizer_debounce #(
        .DEBOUNCE_CYCLES(DEBOUNCE_CYCLES)
    ) u_debounce (
        .clk           (CLK),
        .rst_n         (RESET_N),
        .btn_in        (LOAD),
        /* verilator lint_off PINCONNECTEMPTY */ .btn_debounced (), /* verilator lint_on PINCONNECTEMPTY */ // Unconnected internal wire
        .btn_pulse     (load_event)
    );

    // -------------------------------------------------------------------------
    // 2. Instruction Decoder
    // -------------------------------------------------------------------------
    instruction_decoder u_decoder (
        .opcode          (opcode),
        .needs_src_a     (needs_src_a),
        .needs_src_b     (needs_src_b),
        .needs_dest      (needs_dest),
        .needs_immediate (needs_immediate),
        .reg_write_en    (reg_write_en),
        .is_nop          (is_nop),
        .is_cmp          (is_cmp),
        .is_read         (is_read),
        .is_clr          (is_clr)
    );

    // -------------------------------------------------------------------------
    // 3. Instruction FSM Controller
    // -------------------------------------------------------------------------
    instruction_fsm u_fsm (
        .clk             (CLK),
        .rst_n           (RESET_N),
        .load_event      (load_event),
        .entry_in        (ENTRY),
        .needs_src_a     (needs_src_a),
        .needs_src_b     (needs_src_b),
        .needs_dest      (needs_dest),
        .needs_immediate (needs_immediate),
        .is_cmp          (is_cmp),
        .is_read         (is_read),
        .opcode_reg      (opcode),
        .src_a_reg       (src_a_addr),
        .src_b_reg       (src_b_addr),
        .dest_reg        (dest_addr),
        .immediate_reg   (immediate_data),
        .exec_pulse      (exec_pulse),
        .busy            (BUSY),
        .error           (ERROR),
        .current_step_id (current_step_id),
        .step_active     (step_active),
        .step_done       (step_done)
    );

    // -------------------------------------------------------------------------
    // 4. Register File (8 x 8-bit)
    // -------------------------------------------------------------------------
    register_file_8x8 u_regfile (
        .clk       (CLK),
        .rst_n     (RESET_N),
        .raddr_a   (src_a_addr),
        .rdata_a   (rf_rdata_a),
        .raddr_b   (src_b_addr),
        .rdata_b   (rf_rdata_b),
        .waddr     (rf_waddr),
        .wdata     (rf_wdata),
        .wen       (rf_wen),
        .reg_valid (REG_VALID)
    );

    // -------------------------------------------------------------------------
    // 5. 8-bit ALU
    // -------------------------------------------------------------------------
    wire [7:0] alu_in_b = (opcode == 4'b0001) ? immediate_data : rf_rdata_b;

    alu_8bit u_alu (
        .op       (opcode),
        .a        (rf_rdata_a),
        .b        (alu_in_b),
        .result   (alu_result),
        .zero     (alu_zero),
        .carry    (alu_carry),
        .overflow (alu_overflow)
    );

    // -------------------------------------------------------------------------
    // 6. Writeback & Visual Latching Unit
    // -------------------------------------------------------------------------
    writeback_unit u_writeback (
        .clk            (CLK),
        .rst_n          (RESET_N),
        .exec_pulse     (exec_pulse),
        .is_nop         (is_nop),
        .is_cmp         (is_cmp),
        .is_read        (is_read),
        .is_clr         (is_clr),
        .is_ldi         (opcode == 4'b0001),
        .reg_write_en   (reg_write_en),
        .dest_addr      (dest_addr),
        .alu_result     (alu_result),
        .immediate_data (immediate_data),
        .alu_zero       (alu_zero),
        .alu_carry      (alu_carry),
        .alu_overflow   (alu_overflow),
        .rf_waddr       (rf_waddr),
        .rf_wdata       (rf_wdata),
        .rf_wen         (rf_wen),
        .led_data       (LED_DATA),
        .flag_zero      (ZERO),
        .flag_carry     (CARRY),
        .flag_overflow  (OVERFLOW)
    );

    // -------------------------------------------------------------------------
    // 7. Progress Display Controller
    // -------------------------------------------------------------------------
    display_controller #(
        .BLINK_CYCLES(BLINK_CYCLES)
    ) u_display (
        .clk          (CLK),
        .rst_n        (RESET_N),
        .step_active  (step_active),
        .step_done    (step_done),
        .step_leds    (STEP)
    );

endmodule
