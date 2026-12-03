// =============================================================================
// Module: synchronizer_debounce (Optimized)
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: 2-FF synchronizer, parameterized debounce filter, and single-cycle
//              edge-detector pulse generation for the LOAD pushbutton.
// Optimization: Replaces 32-bit counter with log2-sized counter ($clog2), saving
//               17 flip-flops and 17 bits of arithmetic comparator logic.
// =============================================================================

`timescale 1ns / 1ps

module synchronizer_debounce #(
    parameter integer DEBOUNCE_CYCLES = 20000 // 20 ms at 1 MHz; override in testbench
)(
    input  wire clk,
    input  wire rst_n,
    input  wire btn_in,
    output wire btn_debounced,
    output wire btn_pulse
);

    // 2-Stage DFF Synchronizer
    reg sync_0;
    reg sync_1;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            sync_0 <= 1'b0;
            sync_1 <= 1'b0;
        end else begin
            sync_0 <= btn_in;
            sync_1 <= sync_0;
        end
    end

    // Parameterized Debounce Filter Counter with optimal bit-width
    localparam integer CNT_WIDTH = (DEBOUNCE_CYCLES > 1) ? $clog2(DEBOUNCE_CYCLES) : 1;
    reg [CNT_WIDTH-1:0] debounce_count;
    reg                 btn_state;
    reg                 btn_state_dly;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            debounce_count <= {CNT_WIDTH{1'b0}};
            btn_state      <= 1'b0;
        end else begin
            if (sync_1 != btn_state) begin
                if (debounce_count >= (DEBOUNCE_CYCLES - 1)) begin
                    btn_state      <= sync_1;
                    debounce_count <= {CNT_WIDTH{1'b0}};
                end else begin
                    debounce_count <= debounce_count + 1'b1;
                end
            end else begin
                debounce_count <= {CNT_WIDTH{1'b0}};
            end
        end
    end

    // Edge detector register
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            btn_state_dly <= 1'b0;
        end else begin
            btn_state_dly <= btn_state;
        end
    end

    // Pure single-cycle pulse: valid for exactly one posedge clk
    assign btn_pulse     = btn_state && !btn_state_dly;
    assign btn_debounced = btn_state;

endmodule
