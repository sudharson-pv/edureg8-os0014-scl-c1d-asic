// =============================================================================
// Module: writeback_unit (Optimized)
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Controls register writeback, latches output flags, and updates
//              the visible LED_DATA display register.
// Optimization: Eliminates two duplicate 8-bit 3:1 multiplexers by directly
//               routing alu_result, which already contains 8'h00 for CLR and
//               immediate_data for LDI.
// =============================================================================

`timescale 1ns / 1ps

module writeback_unit (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       exec_pulse,     // Single-cycle pulse from FSM upon execution
    input  wire       is_nop,
    input  wire       is_cmp,
    input  wire       is_read,
    input  wire       is_clr,         // Retained for interface compatibility
    input  wire       is_ldi,         // Retained for interface compatibility
    input  wire       reg_write_en,   // From decoder
    input  wire [2:0] dest_addr,
    input  wire [7:0] alu_result,
    input  wire [7:0] immediate_data, // Retained for interface compatibility
    input  wire       alu_zero,
    input  wire       alu_carry,
    input  wire       alu_overflow,
    // Register File Write Port Controls
    output reg  [2:0] rf_waddr,
    output reg  [7:0] rf_wdata,
    output reg        rf_wen,
    // Latched Output Indicators
    output reg  [7:0] led_data,
    output reg        flag_zero,
    output reg        flag_carry,
    output reg        flag_overflow
);

    // Register Write Logic - direct bypass from alu_result
    always @(*) begin
        rf_waddr = dest_addr;
        rf_wen   = exec_pulse && reg_write_en && !is_cmp && !is_read && !is_nop;
        rf_wdata = alu_result;
    end

    // Latched Visible Data and Flags
    // NOP explicitly retains previous LED_DATA and previous flag states
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            led_data      <= 8'h00;
            flag_zero     <= 1'b0;
            flag_carry    <= 1'b0;
            flag_overflow <= 1'b0;
        end else if (exec_pulse && !is_nop) begin
            led_data      <= alu_result;
            flag_zero     <= alu_zero;
            flag_carry    <= alu_carry;
            flag_overflow <= alu_overflow;
        end
    end

endmodule
