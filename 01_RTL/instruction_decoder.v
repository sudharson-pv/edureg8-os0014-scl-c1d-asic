// =============================================================================
// Module: instruction_decoder
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Decodes the 4-bit opcode into required field control signals,
//              execution type, and register write enable.
// =============================================================================

`timescale 1ns / 1ps

module instruction_decoder (
    input  wire [3:0] opcode,
    output reg        needs_src_a,
    output reg        needs_src_b,
    output reg        needs_dest,
    output reg        needs_immediate, // LDI requires two 4-bit nibbles
    output reg        reg_write_en,
    output reg        is_nop,
    output reg        is_cmp,
    output reg        is_read,
    output reg        is_clr
);

    localparam [3:0] OP_NOP  = 4'b0000,
                     OP_LDI  = 4'b0001,
                     OP_MOV  = 4'b0010,
                     OP_ADD  = 4'b0011,
                     OP_SUB  = 4'b0100,
                     OP_AND  = 4'b0101,
                     OP_OR   = 4'b0110,
                     OP_XOR  = 4'b0111,
                     OP_NOT  = 4'b1000,
                     OP_INC  = 4'b1001,
                     OP_DEC  = 4'b1010,
                     OP_SHL  = 4'b1011,
                     OP_SHR  = 4'b1100,
                     OP_CMP  = 4'b1101,
                     OP_READ = 4'b1110,
                     OP_CLR  = 4'b1111;

    always @(*) begin
        // Defaults
        needs_src_a     = 1'b0;
        needs_src_b     = 1'b0;
        needs_dest      = 1'b0;
        needs_immediate = 1'b0;
        reg_write_en    = 1'b0;
        is_nop          = 1'b0;
        is_cmp          = 1'b0;
        is_read         = 1'b0;
        is_clr          = 1'b0;

        case (opcode)
            OP_NOP: begin
                is_nop = 1'b1;
            end

            OP_LDI: begin
                needs_dest      = 1'b1;
                needs_immediate = 1'b1;
                reg_write_en    = 1'b1;
            end

            OP_MOV: begin
                needs_src_a  = 1'b1;
                needs_dest   = 1'b1;
                reg_write_en = 1'b1;
            end

            OP_ADD, OP_SUB, OP_AND, OP_OR, OP_XOR: begin
                needs_src_a  = 1'b1;
                needs_src_b  = 1'b1;
                needs_dest   = 1'b1;
                reg_write_en = 1'b1;
            end

            OP_NOT, OP_INC, OP_DEC, OP_SHL, OP_SHR: begin
                needs_src_a  = 1'b1;
                needs_dest   = 1'b1;
                reg_write_en = 1'b1;
            end

            OP_CMP: begin
                needs_src_a = 1'b1;
                needs_src_b = 1'b1;
                is_cmp      = 1'b1;
            end

            OP_READ: begin
                needs_src_a = 1'b1;
                is_read     = 1'b1;
            end

            OP_CLR: begin
                needs_dest   = 1'b1;
                reg_write_en = 1'b1;
                is_clr       = 1'b1;
            end
        endcase
    end

endmodule
