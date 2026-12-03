// =============================================================================
// Module: register_file_8x8
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: 8x8-bit general-purpose register file with two read ports, one
//              write port, and per-register valid status tracking.
// =============================================================================

`timescale 1ns / 1ps

module register_file_8x8 (
    input  wire       clk,
    input  wire       rst_n,
    // Read Port A
    input  wire [2:0] raddr_a,
    output wire [7:0] rdata_a,
    // Read Port B
    input  wire [2:0] raddr_b,
    output wire [7:0] rdata_b,
    // Write Port
    input  wire [2:0] waddr,
    input  wire [7:0] wdata,
    input  wire       wen,
    // Register Validity Status
    output reg  [7:0] reg_valid
);

    // 8 Registers of 8 bits
    reg [7:0] registers [0:7];

    // Asynchronous Read Ports (Multiplexers)
    assign rdata_a = registers[raddr_a];
    assign rdata_b = registers[raddr_b];

    // Synchronous Write & Validity Tracking with Asynchronous Active-Low Reset
    integer i;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (i = 0; i < 8; i = i + 1) begin
                registers[i] <= 8'h00;
            end
            reg_valid <= 8'h00;
        end else if (wen) begin
            registers[waddr] <= wdata;
            reg_valid[waddr] <= 1'b1;
        end
    end

endmodule
