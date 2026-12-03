// =============================================================================
// Module: alu_8bit (Optimized)
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: 8-bit Arithmetic Logic Unit supporting 16 operations with explicit
//              zero, carry (no-borrow), and signed overflow flags.
// Optimization: Unified single 9-bit adder/subtractor datapath for ADD, SUB, CMP,
//               INC, and DEC. Eliminates separate subtractor, incrementer,
//               decrementer, and 5 discrete comparator networks.
// =============================================================================

`timescale 1ns / 1ps

module alu_8bit (
    input  wire [3:0] op,
    input  wire [7:0] a,
    input  wire [7:0] b,
    output reg  [7:0] result,
    output reg        zero,
    output reg        carry,
    output reg        overflow
);

    // Shared datapath operand conditioning
    reg [7:0] alu_b_in;
    reg       alu_sub;

    always @(*) begin
        case (op)
            4'b0011: begin // ADD
                alu_b_in = b;
                alu_sub  = 1'b0;
            end
            4'b0100, 4'b1101: begin // SUB, CMP
                alu_b_in = b;
                alu_sub  = 1'b1;
            end
            4'b1001: begin // INC
                alu_b_in = 8'd1;
                alu_sub  = 1'b0;
            end
            4'b1010: begin // DEC
                alu_b_in = 8'd1;
                alu_sub  = 1'b1;
            end
            default: begin
                alu_b_in = b;
                alu_sub  = 1'b0;
            end
        endcase
    end

    // Unified 9-bit adder/subtractor arithmetic core
    wire [7:0] eff_b     = alu_sub ? ~alu_b_in : alu_b_in;
    wire [8:0] arith_res = {1'b0, a} + {1'b0, eff_b} + {8'd0, alu_sub};
    wire       arith_ovf = (a[7] == eff_b[7]) && (arith_res[7] != a[7]);

    always @(*) begin
        // Default flag assignments
        result   = 8'h00;
        carry    = 1'b0;
        overflow = 1'b0;

        case (op)
            4'b0000: begin // NOP: values ignored by writeback
                result   = 8'h00;
                carry    = 1'b0;
                overflow = 1'b0;
            end

            4'b0001: begin // LDI: immediate passed in 'b'
                result   = b;
                carry    = 1'b0;
                overflow = 1'b0;
            end

            4'b0010: begin // MOV: copy 'a'
                result   = a;
                carry    = 1'b0;
                overflow = 1'b0;
            end

            4'b0011,        // ADD: a + b
            4'b0100,        // SUB: a - b (no-borrow carry convention)
            4'b1001,        // INC: a + 1
            4'b1010,        // DEC: a - 1 (no-borrow: 1 if a != 0)
            4'b1101: begin  // CMP: a - b (display diff, flags updated, no reg write)
                result   = arith_res[7:0];
                carry    = arith_res[8];
                overflow = arith_ovf;
            end

            4'b0101: begin // AND: a & b
                result   = a & b;
                carry    = 1'b0;
                overflow = 1'b0;
            end

            4'b0110: begin // OR: a | b
                result   = a | b;
                carry    = 1'b0;
                overflow = 1'b0;
            end

            4'b0111: begin // XOR: a ^ b
                result   = a ^ b;
                carry    = 1'b0;
                overflow = 1'b0;
            end

            4'b1000: begin // NOT: ~a
                result   = ~a;
                carry    = 1'b0;
                overflow = 1'b0;
            end

            4'b1011: begin // SHL: {a[6:0], 0}
                result   = {a[6:0], 1'b0};
                carry    = a[7];
                overflow = 1'b0;
            end

            4'b1100: begin // SHR: {0, a[7:1]}
                result   = {1'b0, a[7:1]};
                carry    = a[0];
                overflow = 1'b0;
            end

            4'b1110: begin // READ: display 'a'
                result   = a;
                carry    = 1'b0;
                overflow = 1'b0;
            end

            4'b1111: begin // CLR: 0
                result   = 8'h00;
                carry    = 1'b0;
                overflow = 1'b0;
            end
        endcase

        // Zero flag evaluates whether 8-bit result is 0
        zero = (result == 8'h00);
    end

endmodule
