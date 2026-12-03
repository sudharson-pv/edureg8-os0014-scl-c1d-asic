// =============================================================================
// Module: display_controller (Optimized)
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Generates progress LED indicators (STEP[4:0]) with solid ON for
//              completed steps and blinking for the currently awaited input step.
// Optimization: Replaces 32-bit counter with log2-sized counter ($clog2), saving
//               14 flip-flops and 14 bits of comparator logic.
// =============================================================================

`timescale 1ns / 1ps

module display_controller #(
    parameter integer BLINK_CYCLES = 250000 // 250 ms at 1 MHz; override in testbench
)(
    input  wire       clk,
    input  wire       rst_n,
    input  wire [4:0] step_active,     // Which step is currently active (one-hot)
    input  wire [4:0] step_done,       // Which steps are completed (accumulated)
    output reg  [4:0] step_leds
);

    // Blink Clock-Enable Counter with optimal bit-width
    localparam integer CNT_WIDTH = (BLINK_CYCLES > 1) ? $clog2(BLINK_CYCLES) : 1;
    reg [CNT_WIDTH-1:0] blink_counter;
    reg                 blink_state;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            blink_counter <= {CNT_WIDTH{1'b0}};
            blink_state   <= 1'b0;
        end else begin
            if (blink_counter >= (BLINK_CYCLES - 1)) begin
                blink_counter <= {CNT_WIDTH{1'b0}};
                blink_state   <= ~blink_state;
            end else begin
                blink_counter <= blink_counter + 1'b1;
            end
        end
    end

    // LED multiplexing:
    // If step is done -> solid ON (1'b1)
    // If step is currently active -> blink_state
    // Otherwise -> OFF (1'b0)
    integer i;
    always @(*) begin
        for (i = 0; i < 5; i = i + 1) begin
            if (step_done[i]) begin
                step_leds[i] = 1'b1;
            end else if (step_active[i]) begin
                step_leds[i] = blink_state;
            end else begin
                step_leds[i] = 1'b0;
            end
        end
    end

endmodule
