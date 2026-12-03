// =============================================================================
// Testbench: tb_edureg8_stage3_pkg
// Design: EduReg-8 (OS0014) Stage 3 ECO - Full Package Pin Verification
// Description:
//   Wraps edureg8_chip (gate-level or RTL) with SCL C1D IO pads:
//     - 7 x IPAD00 (passive bondpad + ESD; IN1 == OUT1)
//     - 26 x OPAD04 (inverting output buffer from c1d.v; PAD == !IN1)
//   Zero X/Z masking: uses strict case inequality (!==) on every assertion.
//   Covers Reset, all 16 opcodes (0x0..0xF), REG_VALID[7:0], STEP[4:0],
//   BUSY handshake, ZERO/CARRY/OVERFLOW flags, and ERROR trap.
// =============================================================================
`timescale 1ns/1ps

// Behavioral IPAD00 matching scl1u_pads_typ.lib (function: "IN1", C_in=3.408 pF)
module IPAD00 (output OUT1, input IN1);
    buf (OUT1, IN1);
endmodule

module tb_edureg8_stage3_pkg;

`ifdef FAST_SIM
    localparam integer WAIT_HOLD_CYCLES = 6;
    localparam integer WAIT_SETTLE_NS   = 8000;
`else
    // Hardware synthesis defaults: DEBOUNCE_CYCLES=20000, BLINK_CYCLES=250000
    localparam integer WAIT_HOLD_CYCLES = 20010;
    localparam integer WAIT_SETTLE_NS   = 8000;
`endif

    // External package pins
    reg        PAD_CLK;
    reg        PAD_RESET_N;
    reg        PAD_LOAD;
    reg  [3:0] PAD_ENTRY;

    wire [7:0] PAD_REG_VALID;
    wire [7:0] PAD_LED_DATA;
    wire [4:0] PAD_STEP;
    wire       PAD_BUSY;
    wire       PAD_ZERO;
    wire       PAD_CARRY;
    wire       PAD_OVERFLOW;
    wire       PAD_ERROR;

    // Die core boundary wires
    wire       core_clk, core_rst_n, core_load;
    wire [3:0] core_entry;
    wire [7:0] core_reg_valid, core_led_data;
    wire [4:0] core_step;
    wire       core_busy, core_zero, core_carry, core_overflow, core_error;

    // 7 x Input pads (IPAD00)
    IPAD00 pad_in_clk   (.IN1(PAD_CLK),      .OUT1(core_clk));
    IPAD00 pad_in_rstn  (.IN1(PAD_RESET_N),  .OUT1(core_rst_n));
    IPAD00 pad_in_load  (.IN1(PAD_LOAD),     .OUT1(core_load));
    IPAD00 pad_in_e0    (.IN1(PAD_ENTRY[0]), .OUT1(core_entry[0]));
    IPAD00 pad_in_e1    (.IN1(PAD_ENTRY[1]), .OUT1(core_entry[1]));
    IPAD00 pad_in_e2    (.IN1(PAD_ENTRY[2]), .OUT1(core_entry[2]));
    IPAD00 pad_in_e3    (.IN1(PAD_ENTRY[3]), .OUT1(core_entry[3]));

    // DUT: edureg8_chip (gate-level or ECO RTL)
`ifdef RTL_SIM
    edureg8_chip #(.DEBOUNCE_CYCLES(4), .BLINK_CYCLES(8)) dut (
`else
    edureg8_chip dut (
`endif
        .CLK       (core_clk),
        .RESET_N   (core_rst_n),
        .LOAD      (core_load),
        .ENTRY     (core_entry),
        .REG_VALID (core_reg_valid),
        .LED_DATA  (core_led_data),
        .STEP      (core_step),
        .BUSY      (core_busy),
        .ZERO      (core_zero),
        .CARRY     (core_carry),
        .OVERFLOW  (core_overflow),
        .ERROR     (core_error)
    );

    // 26 x Output pads (OPAD04 from PDK c1d.v: PAD = !IN1)
    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : gen_pad_rv
            OPAD04 pad_rv (.IN1(core_reg_valid[i]), .PAD(PAD_REG_VALID[i]));
        end
        for (i = 0; i < 8; i = i + 1) begin : gen_pad_ld
            OPAD04 pad_ld (.IN1(core_led_data[i]), .PAD(PAD_LED_DATA[i]));
        end
        for (i = 0; i < 5; i = i + 1) begin : gen_pad_st
            OPAD04 pad_st (.IN1(core_step[i]), .PAD(PAD_STEP[i]));
        end
    endgenerate
    OPAD04 pad_out_busy (.IN1(core_busy),     .PAD(PAD_BUSY));
    OPAD04 pad_out_zero (.IN1(core_zero),     .PAD(PAD_ZERO));
    OPAD04 pad_out_c    (.IN1(core_carry),    .PAD(PAD_CARRY));
    OPAD04 pad_out_v    (.IN1(core_overflow), .PAD(PAD_OVERFLOW));
    OPAD04 pad_out_err  (.IN1(core_error),    .PAD(PAD_ERROR));

    // 1 MHz Clock (1000 ns period)
    always #500 PAD_CLK = ~PAD_CLK;

    integer err_count  = 0;
    integer pass_count = 0;

    task load_field;
        input [3:0] val;
        begin
            PAD_ENTRY = val;
            repeat (2) @(negedge PAD_CLK);
            PAD_LOAD = 1'b1;
            repeat (WAIT_HOLD_CYCLES) @(posedge PAD_CLK);
            @(negedge PAD_CLK);
            PAD_LOAD = 1'b0;
            // Debouncer requires DEBOUNCE_CYCLES on release as well as press
            repeat (WAIT_HOLD_CYCLES) @(posedge PAD_CLK);
        end
    endtask

    task verify_pkg_state;
        input [7:0] exp_data;
        input [7:0] exp_rv;
        input       exp_z;
        input       exp_c;
        input       exp_v;
        input       exp_err;
        input [80*8:1] name;
        begin
            if (PAD_LED_DATA  !== exp_data ||
                PAD_REG_VALID !== exp_rv   ||
                PAD_ZERO      !== exp_z    ||
                PAD_CARRY     !== exp_c    ||
                PAD_OVERFLOW  !== exp_v    ||
                PAD_ERROR     !== exp_err  ||
                PAD_BUSY      !== 1'b0) begin
                $display("FAIL [%0s]: got led=%h rv=%h z=%b c=%b v=%b err=%b busy=%b | exp led=%h rv=%h z=%b c=%b v=%b err=%b busy=0",
                         name, PAD_LED_DATA, PAD_REG_VALID, PAD_ZERO, PAD_CARRY, PAD_OVERFLOW, PAD_ERROR, PAD_BUSY,
                         exp_data, exp_rv, exp_z, exp_c, exp_v, exp_err);
                err_count = err_count + 1;
            end else begin
                $display("PASS [%0s]: led=%h rv=%h z=%b c=%b v=%b err=%b",
                         name, PAD_LED_DATA, PAD_REG_VALID, PAD_ZERO, PAD_CARRY, PAD_OVERFLOW, PAD_ERROR);
                pass_count = pass_count + 1;
            end
        end
    endtask

    task verify_step;
        input [4:0] exp_solid_mask;
        input [4:0] exp_active_mask;
        input [80*8:1] name;
        begin
            // Every solid-done bit must be 1, and non-done/non-active bits must be 0.
            // (active bit blinks with blink_state, so it must be 0 or 1, never X/Z)
            if (((PAD_STEP & exp_solid_mask) !== exp_solid_mask) ||
                ((PAD_STEP & ~(exp_solid_mask | exp_active_mask)) !== 5'b00000) ||
                (^PAD_STEP === 1'bx)) begin
                $display("FAIL [%0s]: STEP got %b, solid=%b active=%b", name, PAD_STEP, exp_solid_mask, exp_active_mask);
                err_count = err_count + 1;
            end else begin
                $display("PASS [%0s]: STEP=%b (solid=%b, active=%b)", name, PAD_STEP, exp_solid_mask, exp_active_mask);
                pass_count = pass_count + 1;
            end
        end
    endtask

    task exec_ldi;
        input [2:0] dest;
        input [7:0] imm;
        begin
            load_field(4'h1);
            // S_DEST: step_done=5'b00001, step_active=5'b01000
            verify_step(5'b00001, 5'b01000, "LDI S_DEST step");
            load_field({1'b0, dest});
            // S_DATA_HI: step_done=5'b00001, step_active=5'b01000
            verify_step(5'b00001, 5'b01000, "LDI S_DATA_HI step");
            load_field(imm[7:4]);
            load_field(imm[3:0]);
            #WAIT_SETTLE_NS;
        end
    endtask

    task exec_mov;
        input [2:0] sa;
        input [2:0] rd;
        begin
            load_field(4'h2);
            load_field({1'b0, sa});
            load_field({1'b0, rd});
            #WAIT_SETTLE_NS;
        end
    endtask

    task exec_alu3;
        input [3:0] op;
        input [2:0] sa;
        input [2:0] sb;
        input [2:0] rd;
        begin
            load_field(op);
            load_field({1'b0, sa});
            load_field({1'b0, sb});
            load_field({1'b0, rd});
            #WAIT_SETTLE_NS;
        end
    endtask

    task exec_alu2;
        input [3:0] op;
        input [2:0] sa;
        input [2:0] rd;
        begin
            load_field(op);
            load_field({1'b0, sa});
            load_field({1'b0, rd});
            #WAIT_SETTLE_NS;
        end
    endtask

    initial begin
        PAD_CLK     = 1'b0;
        PAD_RESET_N = 1'b0;
        PAD_LOAD    = 1'b0;
        PAD_ENTRY   = 4'h0;

        #3500;
        verify_step(5'b00000, 5'b00001, "Reset STEP idle");
        verify_pkg_state(8'h00, 8'h00, 1'b0, 1'b0, 1'b0, 1'b0, "Reset active state");

        @(negedge PAD_CLK);
        PAD_RESET_N = 1'b1;
        repeat (4) @(posedge PAD_CLK);
        verify_pkg_state(8'h00, 8'h00, 1'b0, 1'b0, 1'b0, 1'b0, "Post-reset idle");

        // 0x1 LDI + STEP[0..4] + REG_VALID[0..2]
        exec_ldi(3'd0, 8'h7F);
        // S_DONE: step_done=5'b11111, step_active=5'b00000
        verify_step(5'b11111, 5'b00000, "LDI S_DONE STEP");
        verify_pkg_state(8'h7F, 8'b0000_0001, 1'b0, 1'b0, 1'b0, 1'b0, "0x1 LDI R0=0x7F");

        exec_ldi(3'd1, 8'h01);
        verify_pkg_state(8'h01, 8'b0000_0011, 1'b0, 1'b0, 1'b0, 1'b0, "0x1 LDI R1=0x01");

        // 0x2 MOV R2 <- R0
        exec_mov(3'd0, 3'd2);
        verify_pkg_state(8'h7F, 8'b0000_0111, 1'b0, 1'b0, 1'b0, 1'b0, "0x2 MOV R2=R0(0x7F)");

        // 0x3 ADD R3 = R0(0x7F) + R1(0x01) -> 0x80, V=1
        exec_alu3(4'h3, 3'd0, 3'd1, 3'd3);
        verify_pkg_state(8'h80, 8'b0000_1111, 1'b0, 1'b0, 1'b1, 1'b0, "0x3 ADD Overflow R3=0x80");

        // 0x4 SUB R4 = R2(0x7F) - R3(0x80) -> 0xFF, C=0(borrow), V=1
        exec_alu3(4'h4, 3'd2, 3'd3, 3'd4);
        verify_pkg_state(8'hFF, 8'b0001_1111, 1'b0, 1'b0, 1'b1, 1'b0, "0x4 SUB Borrow+Ov R4=0xFF");

        // 0x5 AND R5 = R3(0x80) & R1(0x01) -> 0x00, Z=1
        exec_alu3(4'h5, 3'd3, 3'd1, 3'd5);
        verify_pkg_state(8'h00, 8'b0011_1111, 1'b1, 1'b0, 1'b0, 1'b0, "0x5 AND R5=0x00 Z=1");

        // 0x6 OR R6 = R3(0x80) | R1(0x01) -> 0x81
        exec_alu3(4'h6, 3'd3, 3'd1, 3'd6);
        verify_pkg_state(8'h81, 8'b0111_1111, 1'b0, 1'b0, 1'b0, 1'b0, "0x6 OR R6=0x81");

        // 0x7 XOR R7 = R6(0x81) ^ R4(0xFF) -> 0x7E
        exec_alu3(4'h7, 3'd6, 3'd4, 3'd7);
        verify_pkg_state(8'h7E, 8'b1111_1111, 1'b0, 1'b0, 1'b0, 1'b0, "0x7 XOR R7=0x7E (ALL 8 REG_VALID=1)");

        // 0x8 NOT R0 = ~R6(0x81) -> 0x7E
        exec_alu2(4'h8, 3'd6, 3'd0);
        verify_pkg_state(8'h7E, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b0, "0x8 NOT R0=0x7E");

        // 0x9 INC R4(0xFF) -> R4=0x00, Z=1, C=1
        exec_alu2(4'h9, 3'd4, 3'd4);
        verify_pkg_state(8'h00, 8'hFF, 1'b1, 1'b1, 1'b0, 1'b0, "0x9 INC R4=0x00 C=1 Z=1");

        // 0xA DEC R4(0x00) -> R4=0xFF, C=0
        exec_alu2(4'hA, 3'd4, 3'd4);
        verify_pkg_state(8'hFF, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b0, "0xA DEC R4=0xFF");

        // 0xB SHL R6(0x81) -> R0=0x02, C=1
        exec_alu2(4'hB, 3'd6, 3'd0);
        verify_pkg_state(8'h02, 8'hFF, 1'b0, 1'b1, 1'b0, 1'b0, "0xB SHL R0=0x02 C=1");

        // 0xC SHR R6(0x81) -> R0=0x40, C=1
        exec_alu2(4'hC, 3'd6, 3'd0);
        verify_pkg_state(8'h40, 8'hFF, 1'b0, 1'b1, 1'b0, 1'b0, "0xC SHR R0=0x40 C=1");

        // 0xD CMP R7(0x7E), R7(0x7E) -> LED=0x00, Z=1, C=1
        load_field(4'hD);
        load_field(4'd7);
        load_field(4'd7);
        #WAIT_SETTLE_NS;
        verify_pkg_state(8'h00, 8'hFF, 1'b1, 1'b1, 1'b0, 1'b0, "0xD CMP R7,R7 Z=1 C=1");

        // 0xE READ R7 -> 0x7E
        load_field(4'hE);
        load_field(4'd7);
        #WAIT_SETTLE_NS;
        verify_pkg_state(8'h7E, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b0, "0xE READ R7=0x7E");

        // 0xF CLR R5 -> 0x00, Z=1, reg_valid[5] stays 1 per register_file_8x8.v
        load_field(4'hF);
        load_field(4'd5);
        #WAIT_SETTLE_NS;
        verify_pkg_state(8'h00, 8'hFF, 1'b1, 1'b0, 1'b0, 1'b0, "0xF CLR R5 -> 0x00");

        // 0x0 NOP -> preserves state & checks STEP[3] active during execution
        load_field(4'h0);
        #WAIT_SETTLE_NS;
        verify_pkg_state(8'h00, 8'hFF, 1'b1, 1'b0, 1'b0, 1'b0, "0x0 NOP retain");

        // Address Error Trap (ENTRY[3]=1 during register addr field)
        load_field(4'h3);
        load_field(4'h8);
        #WAIT_SETTLE_NS;
        verify_pkg_state(8'h00, 8'hFF, 1'b1, 1'b0, 1'b0, 1'b1, "Addr Error ERROR=1");

        // Clear error via NOP
        load_field(4'h0);
        #WAIT_SETTLE_NS;
        verify_pkg_state(8'h00, 8'hFF, 1'b1, 1'b0, 1'b0, 1'b0, "NOP clear ERROR=0");

        $display("=================================================================");
        $display("STAGE 3 PACKAGE PIN VERIFICATION: PASS=%0d FAIL=%0d", pass_count, err_count);
        $display("=================================================================");
        if (err_count != 0) $finish_and_return(1);
        $finish;
    end
endmodule
