// =============================================================================
// Module: input_capture
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Captures the 4-bit switch input ENTRY[3:0] on a valid load_event
//              and performs register address validation (ENTRY[3] == 0).
// =============================================================================

`timescale 1ns / 1ps

module input_capture (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [3:0] entry_in,
    input  wire       capture_en,
    input  wire       is_addr_field,
    output reg  [3:0] captured_data,
    output wire [2:0] reg_addr,
    output wire       addr_error
);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            captured_data <= 4'b0000;
        end else if (capture_en) begin
            captured_data <= entry_in;
        end
    end

    // Lower 3 bits correspond to register address R0-R7
    assign reg_addr = captured_data[2:0];

    // Address error if MSB is set while expecting an address field
    assign addr_error = is_addr_field && captured_data[3];

endmodule
