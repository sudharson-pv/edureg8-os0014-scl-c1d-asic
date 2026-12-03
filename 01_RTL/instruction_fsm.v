// =============================================================================
// Module: instruction_fsm (Optimized)
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Multi-step instruction capture and execution controller FSM.
//              Uses fully-specified next-state and continuous assignments for
//              control flags to ensure zero synthesis don't-care optimizations.
// Optimization: Deduplicates opcode next-state decode table shared between
//               S_OPCODE and S_DONE states, reducing combinational gate count.
// =============================================================================

`timescale 1ns / 1ps

module instruction_fsm (
    input  wire       clk,
    input  wire       rst_n,
    input  wire       load_event,     // Single-cycle pulse from synchronizer
    input  wire [3:0] entry_in,       // Raw ENTRY[3:0] switches
    // Decoder inputs
    input  wire       needs_src_a,
    input  wire       needs_src_b,
    input  wire       needs_dest,
    input  wire       needs_immediate,
    input  wire       is_cmp,
    input  wire       is_read,
    // Datapath outputs
    output reg  [3:0] opcode_reg,
    output reg  [2:0] src_a_reg,
    output reg  [2:0] src_b_reg,
    output reg  [2:0] dest_reg,
    output reg  [7:0] immediate_reg,
    output wire       exec_pulse,
    output wire       busy,
    output wire       error,
    // Display controller controls
    output reg  [2:0] current_step_id,
    output reg  [4:0] step_active,
    output reg  [4:0] step_done
);

    // Explicit Binary State Encoding
    localparam [3:0] S_OPCODE   = 4'd0,
                     S_SRC_A    = 4'd1,
                     S_SRC_B    = 4'd2,
                     S_DEST     = 4'd3,
                     S_DATA_HI  = 4'd4,
                     S_DATA_LO  = 4'd5,
                     S_EXECUTE  = 4'd6,
                     S_DONE     = 4'd7,
                     S_ERROR    = 4'd8;

    (* fsm_encoding = "none", keep = 1 *) reg [3:0] state;
    (* keep = 1 *) reg [3:0] next_state;
    reg [3:0] imm_hi_reg;

    // FSM State Register
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state <= S_OPCODE;
        end else begin
            state <= next_state;
        end
    end

    // Shared Opcode Next-State Decoder (Eliminates duplication across S_OPCODE & S_DONE)
    reg [3:0] opcode_next_state;
    always @(*) begin
        case (entry_in)
            4'b0000: opcode_next_state = S_EXECUTE; // NOP
            4'b0001: opcode_next_state = S_DEST;    // LDI
            4'b0010: opcode_next_state = S_SRC_A;   // MOV
            4'b0011,
            4'b0100,
            4'b0101,
            4'b0110,
            4'b0111: opcode_next_state = S_SRC_A;   // ADD, SUB, AND, OR, XOR
            4'b1000,
            4'b1001,
            4'b1010,
            4'b1011,
            4'b1100: opcode_next_state = S_SRC_A;   // NOT, INC, DEC, SHL, SHR
            4'b1101: opcode_next_state = S_SRC_A;   // CMP
            4'b1110: opcode_next_state = S_SRC_A;   // READ
            4'b1111: opcode_next_state = S_DEST;    // CLR
            default: opcode_next_state = S_EXECUTE;
        endcase
    end

    // Fully-Specified Next State Logic (Zero Don't-Cares)
    always @(*) begin
        case (state)
            S_OPCODE: begin
                if (load_event) begin
                    next_state = opcode_next_state;
                end else begin
                    next_state = S_OPCODE;
                end
            end

            S_SRC_A: begin
                if (load_event) begin
                    if (entry_in[3]) begin
                        next_state = S_ERROR; // Address MSB must be 0
                    end else if (needs_src_b) begin
                        next_state = S_SRC_B;
                    end else if (needs_dest) begin
                        next_state = S_DEST;
                    end else begin
                        next_state = S_EXECUTE;
                    end
                end else begin
                    next_state = S_SRC_A;
                end
            end

            S_SRC_B: begin
                if (load_event) begin
                    if (entry_in[3]) begin
                        next_state = S_ERROR;
                    end else if (needs_dest) begin
                        next_state = S_DEST;
                    end else begin
                        next_state = S_EXECUTE;
                    end
                end else begin
                    next_state = S_SRC_B;
                end
            end

            S_DEST: begin
                if (load_event) begin
                    if (entry_in[3]) begin
                        next_state = S_ERROR;
                    end else if (needs_immediate) begin
                        next_state = S_DATA_HI;
                    end else begin
                        next_state = S_EXECUTE;
                    end
                end else begin
                    next_state = S_DEST;
                end
            end

            S_DATA_HI: begin
                if (load_event) begin
                    next_state = S_DATA_LO;
                end else begin
                    next_state = S_DATA_HI;
                end
            end

            S_DATA_LO: begin
                if (load_event) begin
                    next_state = S_EXECUTE;
                end else begin
                    next_state = S_DATA_LO;
                end
            end

            S_EXECUTE: begin
                next_state = S_DONE;
            end

            S_DONE: begin
                if (load_event) begin
                    next_state = opcode_next_state;
                end else begin
                    next_state = S_DONE;
                end
            end

            S_ERROR: begin
                if (load_event) begin
                    next_state = S_OPCODE;
                end else begin
                    next_state = S_ERROR;
                end
            end

            default: begin
                next_state = S_OPCODE;
            end
        endcase
    end

    // Datapath Field Capture Registers with Explicit Decoded Conditions
    wire load_opcode  = load_event && (state == S_OPCODE || state == S_DONE);
    wire load_src_a   = load_event && (state == S_SRC_A) && !entry_in[3];
    wire load_src_b   = load_event && (state == S_SRC_B) && !entry_in[3];
    wire load_dest    = load_event && (state == S_DEST)  && !entry_in[3];
    wire load_data_hi = load_event && (state == S_DATA_HI);
    wire load_data_lo = load_event && (state == S_DATA_LO);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            opcode_reg    <= 4'b0000;
            src_a_reg     <= 3'b000;
            src_b_reg     <= 3'b000;
            dest_reg      <= 3'b000;
            imm_hi_reg    <= 4'b0000;
            immediate_reg <= 8'h00;
        end else begin
            if (load_opcode)  opcode_reg    <= entry_in;
            if (load_src_a)   src_a_reg     <= entry_in[2:0];
            if (load_src_b)   src_b_reg     <= entry_in[2:0];
            if (load_dest)    dest_reg      <= entry_in[2:0];
            if (load_data_hi) imm_hi_reg    <= entry_in;
            if (load_data_lo) immediate_reg <= {imm_hi_reg, entry_in};
        end
    end

    // Deterministic Continuous Assignments for Control Flags (Zero ABC Synthesis Ambiguity)
    assign busy       = (state == S_EXECUTE);
    assign exec_pulse = (state == S_EXECUTE);
    assign error      = (state == S_ERROR);

    // Display Controller Controls
    always @(*) begin
        case (state)
            S_OPCODE: begin
                current_step_id = 3'd0;
                step_active     = 5'b00001; // OPCODE blinking
                step_done       = 5'b00000;
            end

            S_SRC_A: begin
                current_step_id = 3'd1;
                step_active     = 5'b00010; // SRC_A blinking
                step_done       = 5'b00001; // OPCODE solid ON
            end

            S_SRC_B: begin
                current_step_id = 3'd2;
                step_active     = 5'b00100; // SRC_B blinking
                step_done       = 5'b00011; // OPCODE & SRC_A solid ON
            end

            S_DEST: begin
                current_step_id = 3'd3;
                step_active     = 5'b01000; // DEST blinking
                if (needs_src_a && needs_src_b)
                    step_done = 5'b00111;
                else if (needs_src_a)
                    step_done = 5'b00011;
                else
                    step_done = 5'b00001;
            end

            S_DATA_HI, S_DATA_LO: begin
                current_step_id = 3'd3;
                step_active     = 5'b01000; // DATA blinking
                step_done       = 5'b00001; // OPCODE solid
            end

            S_EXECUTE: begin
                current_step_id = 3'd4;
                step_active     = 5'b10000; // RESULT active
                step_done       = 5'b01111;
            end

            S_DONE: begin
                current_step_id = 3'd4;
                step_active     = 5'b00000;
                step_done       = 5'b11111; // All steps solid ON including RESULT
            end

            S_ERROR: begin
                current_step_id = 3'd0;
                step_active     = 5'b00000;
                step_done       = 5'b00000;
            end

            default: begin
                current_step_id = 3'd0;
                step_active     = 5'b00001;
                step_done       = 5'b00000;
            end
        endcase
    end

endmodule
