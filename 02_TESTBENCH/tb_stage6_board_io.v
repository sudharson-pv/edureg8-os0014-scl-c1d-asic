`timescale 1ns / 1ps

module IPAD00 (output OUT1, input IN1);
    buf (OUT1, IN1);
endmodule

module tb_stage6_board_io;

    // 1 MHz external board clock (1000 ns period)
    reg        BOARD_CLK;
    reg        BOARD_RESET_N;
    reg        BOARD_LOAD_BTN;
    reg  [3:0] BOARD_ENTRY_SW;

    // Die-side wires from IPAD00
    wire       core_in_clk;
    wire       core_in_reset_n;
    wire       core_in_load;
    wire [3:0] core_in_entry;

    // Core-side wires to OPAD04 (inverted by INVR06 inside edureg8_chip)
    wire [7:0] core_out_reg_valid;
    wire [7:0] core_out_led_data;
    wire [4:0] core_out_step;
    wire       core_out_busy;
    wire       core_out_zero;
    wire       core_out_carry;
    wire       core_out_overflow;
    wire       core_out_error;

    // External Package / Board Connector Outputs (active-HIGH after OPAD04)
    wire [7:0] PAD_REG_VALID;
    wire [7:0] PAD_LED_DATA;
    wire [4:0] PAD_STEP;
    wire       PAD_BUSY;
    wire       PAD_ZERO;
    wire       PAD_CARRY;
    wire       PAD_OVERFLOW;
    wire       PAD_ERROR;

    // 7x IPAD00 Input Pads
    IPAD00 u_pad_clk     (.IN1(BOARD_CLK),         .OUT1(core_in_clk));
    IPAD00 u_pad_reset_n (.IN1(BOARD_RESET_N),     .OUT1(core_in_reset_n));
    IPAD00 u_pad_load    (.IN1(BOARD_LOAD_BTN),    .OUT1(core_in_load));
    IPAD00 u_pad_entry0  (.IN1(BOARD_ENTRY_SW[0]), .OUT1(core_in_entry[0]));
    IPAD00 u_pad_entry1  (.IN1(BOARD_ENTRY_SW[1]), .OUT1(core_in_entry[1]));
    IPAD00 u_pad_entry2  (.IN1(BOARD_ENTRY_SW[2]), .OUT1(core_in_entry[2]));
    IPAD00 u_pad_entry3  (.IN1(BOARD_ENTRY_SW[3]), .OUT1(core_in_entry[3]));

    // Post-Route Core Netlist (contains 26x INVR06 pre-drivers)
    edureg8_chip dut (
        .CLK       (core_in_clk),
        .RESET_N   (core_in_reset_n),
        .LOAD      (core_in_load),
        .ENTRY     (core_in_entry),
        .REG_VALID (core_out_reg_valid),
        .LED_DATA  (core_out_led_data),
        .STEP      (core_out_step),
        .BUSY      (core_out_busy),
        .ZERO      (core_out_zero),
        .CARRY     (core_out_carry),
        .OVERFLOW  (core_out_overflow),
        .ERROR     (core_out_error)
    );

    // 26x OPAD04 Output Pads
    genvar g;
    generate
        for (g = 0; g < 8; g = g + 1) begin : gen_opad_rv
            OPAD04 u_pad_rv (.IN1(core_out_reg_valid[g]), .PAD(PAD_REG_VALID[g]));
        end
        for (g = 0; g < 8; g = g + 1) begin : gen_opad_led
            OPAD04 u_pad_led (.IN1(core_out_led_data[g]), .PAD(PAD_LED_DATA[g]));
        end
        for (g = 0; g < 5; g = g + 1) begin : gen_opad_step
            OPAD04 u_pad_step (.IN1(core_out_step[g]), .PAD(PAD_STEP[g]));
        end
    endgenerate
    OPAD04 u_pad_busy     (.IN1(core_out_busy),     .PAD(PAD_BUSY));
    OPAD04 u_pad_zero     (.IN1(core_out_zero),     .PAD(PAD_ZERO));
    OPAD04 u_pad_carry    (.IN1(core_out_carry),    .PAD(PAD_CARRY));
    OPAD04 u_pad_overflow (.IN1(core_out_overflow), .PAD(PAD_OVERFLOW));
    OPAD04 u_pad_error    (.IN1(core_out_error),    .PAD(PAD_ERROR));

    // 1 MHz Clock
    initial BOARD_CLK = 1'b0;
    always #500 BOARD_CLK = ~BOARD_CLK;

    integer pass_cnt = 0;
    integer fail_cnt = 0;
    integer busy_pulses = 0;

    // Strict X/Z detector on all 26 outputs after reset release
    reg check_xz_en = 1'b0;
    always @(posedge BOARD_CLK) begin
        if (check_xz_en) begin
            if (^PAD_LED_DATA === 1'bx || ^PAD_REG_VALID === 1'bx || ^PAD_STEP === 1'bx ||
                PAD_BUSY === 1'bx || PAD_ZERO === 1'bx || PAD_CARRY === 1'bx ||
                PAD_OVERFLOW === 1'bx || PAD_ERROR === 1'bx) begin
                $display("FAIL [X/Z DETECTED] t=%0t led=%b rv=%b step=%b b=%b z=%b c=%b v=%b e=%b",
                         $time, PAD_LED_DATA, PAD_REG_VALID, PAD_STEP,
                         PAD_BUSY, PAD_ZERO, PAD_CARRY, PAD_OVERFLOW, PAD_ERROR);
                fail_cnt = fail_cnt + 1;
            end
            if (PAD_BUSY === 1'b1) busy_pulses = busy_pulses + 1;
        end
    end

    task press_load(input [3:0] nibble);
        begin
            BOARD_ENTRY_SW = nibble;
            repeat (3) @(posedge BOARD_CLK);
            BOARD_LOAD_BTN = 1'b1;
            // Hold >= DEBOUNCE_CYCLES (20000 in routed netlist)
            repeat (20005) @(posedge BOARD_CLK);
            BOARD_LOAD_BTN = 1'b0;
            repeat (20005) @(posedge BOARD_CLK);
        end
    endtask

    task check_state(
        input [255:0] label,
        input [7:0] exp_led,
        input [7:0] exp_rv,
        input       exp_z,
        input       exp_c,
        input       exp_v,
        input       exp_err
    );
        begin
            if (PAD_LED_DATA !== exp_led || PAD_REG_VALID !== exp_rv ||
                PAD_ZERO !== exp_z || PAD_CARRY !== exp_c ||
                PAD_OVERFLOW !== exp_v || PAD_ERROR !== exp_err ||
                PAD_BUSY !== 1'b0 || ^PAD_STEP === 1'bx) begin
                $display("FAIL [%0s]: got led=%h rv=%h z=%b c=%b v=%b err=%b busy=%b | exp led=%h rv=%h z=%b c=%b v=%b err=%b",
                         label, PAD_LED_DATA, PAD_REG_VALID, PAD_ZERO, PAD_CARRY, PAD_OVERFLOW, PAD_ERROR, PAD_BUSY,
                         exp_led, exp_rv, exp_z, exp_c, exp_v, exp_err);
                fail_cnt = fail_cnt + 1;
            end else begin
                $display("PASS [%0s]: led=%h rv=%h z=%b c=%b v=%b err=%b step=%b",
                         label, PAD_LED_DATA, PAD_REG_VALID, PAD_ZERO, PAD_CARRY, PAD_OVERFLOW, PAD_ERROR, PAD_STEP);
                pass_cnt = pass_cnt + 1;
            end
        end
    endtask

    initial begin
        BOARD_RESET_N = 1'b0;
        BOARD_LOAD_BTN = 1'b0;
        BOARD_ENTRY_SW = 4'h0;
        repeat (10) @(posedge BOARD_CLK);
        check_xz_en = 1'b1;
        check_state("Reset active", 8'h00, 8'h00, 1'b0, 1'b0, 1'b0, 1'b0);

        BOARD_RESET_N = 1'b1;
        repeat (10) @(posedge BOARD_CLK);
        check_state("Post-reset idle", 8'h00, 8'h00, 1'b0, 1'b0, 1'b0, 1'b0);

        // 0x1 LDI R0 = 0x7F
        press_load(4'h1); press_load(4'h0); press_load(4'h7); press_load(4'hF);
        check_state("0x1 LDI R0=0x7F", 8'h7F, 8'h01, 1'b0, 1'b0, 1'b0, 1'b0);

        // 0x1 LDI R1 = 0x01
        press_load(4'h1); press_load(4'h1); press_load(4'h0); press_load(4'h1);
        check_state("0x1 LDI R1=0x01", 8'h01, 8'h03, 1'b0, 1'b0, 1'b0, 1'b0);

        // 0x2 MOV R2 = R0
        press_load(4'h2); press_load(4'h0); press_load(4'h2);
        check_state("0x2 MOV R2=R0", 8'h7F, 8'h07, 1'b0, 1'b0, 1'b0, 1'b0);

        // 0x3 ADD R3 = R0 + R1 = 0x80 (Overflow=1)
        press_load(4'h3); press_load(4'h0); press_load(4'h1); press_load(4'h3);
        check_state("0x3 ADD R3=0x80 OV=1", 8'h80, 8'h0F, 1'b0, 1'b0, 1'b1, 1'b0);

        // 0x4 SUB R4 = R2 - R3 = 0x7F - 0x80 = 0xFF (Carry/Borrow=1, OV=1)
        press_load(4'h4); press_load(4'h2); press_load(4'h3); press_load(4'h4);
        check_state("0x4 SUB R4=0xFF", 8'hFF, 8'h1F, 1'b0, 1'b0, 1'b1, 1'b0);

        // 0x5 AND R5 = R1 & R3 = 0x00 (Z=1)
        press_load(4'h5); press_load(4'h1); press_load(4'h3); press_load(4'h5);
        check_state("0x5 AND R5=0x00 Z=1", 8'h00, 8'h3F, 1'b1, 1'b0, 1'b0, 1'b0);

        // 0x6 OR R6 = R1 | R3 = 0x81
        press_load(4'h6); press_load(4'h1); press_load(4'h3); press_load(4'h6);
        check_state("0x6 OR R6=0x81", 8'h81, 8'h7F, 1'b0, 1'b0, 1'b0, 1'b0);

        // 0x7 XOR R7 = R2 ^ R1 = 0x7E
        press_load(4'h7); press_load(4'h2); press_load(4'h1); press_load(4'h7);
        check_state("0x7 XOR R7=0x7E", 8'h7E, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b0);

        // 0x8 NOT R0 = ~R6 = 0x7E
        press_load(4'h8); press_load(4'h6); press_load(4'h0);
        check_state("0x8 NOT R0=0x7E", 8'h7E, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b0);

        // 0x9 INC R4 = 0xFF + 1 = 0x00 (C=1, Z=1)
        press_load(4'h9); press_load(4'h4); press_load(4'h4);
        check_state("0x9 INC R4=0x00 C=1 Z=1", 8'h00, 8'hFF, 1'b1, 1'b1, 1'b0, 1'b0);

        // 0xA DEC R4 = 0x00 - 1 = 0xFF
        press_load(4'hA); press_load(4'h4); press_load(4'h4);
        check_state("0xA DEC R4=0xFF", 8'hFF, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b0);

        // 0xB SHL R0 = 0x01 << 1 = 0x02 (R1=0x01 -> R0=0x02), or R6(0x81)<<1 = 0x02 C=1
        press_load(4'hB); press_load(4'h6); press_load(4'h0);
        check_state("0xB SHL R0=0x02 C=1", 8'h02, 8'hFF, 1'b0, 1'b1, 1'b0, 1'b0);

        // 0xC SHR R0 = R6(0x81) >> 1 = 0x40 C=1
        press_load(4'hC); press_load(4'h6); press_load(4'h0);
        check_state("0xC SHR R0=0x40 C=1", 8'h40, 8'hFF, 1'b0, 1'b1, 1'b0, 1'b0);

        // 0xD CMP R7, R7 (Z=1, C=1, led=00)
        press_load(4'hD); press_load(4'h7); press_load(4'h7);
        check_state("0xD CMP R7,R7 Z=1 C=1", 8'h00, 8'hFF, 1'b1, 1'b1, 1'b0, 1'b0);

        // 0xE READ R7 = 0x7E
        press_load(4'hE); press_load(4'h7);
        check_state("0xE READ R7=0x7E", 8'h7E, 8'hFF, 1'b0, 1'b0, 1'b0, 1'b0);

        // 0xF CLR R5 -> 0x00 (Z=1)
        press_load(4'hF); press_load(4'h5);
        check_state("0xF CLR R5=0x00", 8'h00, 8'hFF, 1'b1, 1'b0, 1'b0, 1'b0);

        // 0x0 NOP retain
        press_load(4'h0);
        check_state("0x0 NOP retain", 8'h00, 8'hFF, 1'b1, 1'b0, 1'b0, 1'b0);

        // Address error: LDI with ENTRY[3]=1 (0x8) -> ERROR=1
        press_load(4'h1); press_load(4'h8);
        check_state("Addr Error ERROR=1", 8'h00, 8'hFF, 1'b1, 1'b0, 1'b0, 1'b1);

        // Recovery via NOP -> ERROR=0
        press_load(4'h0);
        check_state("NOP clear ERROR=0", 8'h00, 8'hFF, 1'b1, 1'b0, 1'b0, 1'b0);

        if (busy_pulses !== 17) begin
            $display("FAIL [BUSY pulse count]: expected 17 one-clock pulses, got %0d", busy_pulses);
            fail_cnt = fail_cnt + 1;
        end else begin
            $display("PASS [BUSY pulse count]: observed %0d single-clock execution pulses", busy_pulses);
            pass_cnt = pass_cnt + 1;
        end

        $display("=================================================================");
        $display("STAGE 6 BOARD I/O VERIFICATION: PASS=%0d FAIL=%0d", pass_cnt, fail_cnt);
        $display("=================================================================");
        if (fail_cnt != 0) $finish_and_return(1);
        $finish;
    end

endmodule
