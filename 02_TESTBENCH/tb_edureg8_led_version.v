// =============================================================================
// Testbench: tb_edureg8_led_version
// Design: EduReg-8 (OS0014) LED Output Version - Package Pin & Pattern Check
// Description:
//   Tests 8-bit LED_DATA[7:0] output indicators through PDK OPAD04 (PAD = !IN1)
//   and IPAD00 (OUT1 = IN1) for all required LED patterns:
//     8'h00, 8'h01, 8'h03, 8'h0F, 8'h55, 8'hAA, 8'h80, 8'hFF
//   and all required ALU/Control instructions:
//     ADD, SUB, AND, OR, XOR, NOT, INC, DEC, CMP, CLR
//   Verifies active-HIGH package polarity (1=LED ON, 0=LED OFF) and zero X/Z.
// =============================================================================
`timescale 1ns/1ps

module IPAD00 (output OUT1, input IN1);
    buf (OUT1, IN1);
endmodule

module tb_edureg8_led_version;

    localparam integer WAIT_HOLD_CYCLES = 20010;
    localparam integer WAIT_SETTLE_NS   = 8000;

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

    wire       core_clk, core_rst_n, core_load;
    wire [3:0] core_entry;
    wire [7:0] core_reg_valid, core_led_data;
    wire [4:0] core_step;
    wire       core_busy, core_zero, core_carry, core_overflow, core_error;

    IPAD00 pad_in_clk   (.IN1(PAD_CLK),      .OUT1(core_clk));
    IPAD00 pad_in_rstn  (.IN1(PAD_RESET_N),  .OUT1(core_rst_n));
    IPAD00 pad_in_load  (.IN1(PAD_LOAD),     .OUT1(core_load));
    IPAD00 pad_in_e0    (.IN1(PAD_ENTRY[0]), .OUT1(core_entry[0]));
    IPAD00 pad_in_e1    (.IN1(PAD_ENTRY[1]), .OUT1(core_entry[1]));
    IPAD00 pad_in_e2    (.IN1(PAD_ENTRY[2]), .OUT1(core_entry[2]));
    IPAD00 pad_in_e3    (.IN1(PAD_ENTRY[3]), .OUT1(core_entry[3]));

    edureg8_chip dut (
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
    OPAD04 pad_out_cry  (.IN1(core_carry),    .PAD(PAD_CARRY));
    OPAD04 pad_out_ov   (.IN1(core_overflow), .PAD(PAD_OVERFLOW));
    OPAD04 pad_out_err  (.IN1(core_error),    .PAD(PAD_ERROR));

    always #500 PAD_CLK = ~PAD_CLK; // 1 MHz

    integer err_count = 0;
    integer pass_count = 0;

    task load_field;
        input [3:0] val;
        begin
            @(negedge PAD_CLK);
            PAD_ENTRY = val;
            PAD_LOAD  = 1'b1;
            repeat (WAIT_HOLD_CYCLES) @(posedge PAD_CLK);
            @(negedge PAD_CLK);
            PAD_LOAD  = 1'b0;
            repeat (WAIT_HOLD_CYCLES) @(posedge PAD_CLK);
            repeat (4) @(posedge PAD_CLK);
        end
    endtask

    task verify_led;
        input [7:0] exp_led;
        input       exp_z, exp_c, exp_v, exp_err;
        input [8*48-1:0] label;
        integer b;
        reg has_xz;
        begin
            has_xz = 1'b0;
            for (b = 0; b < 8; b = b + 1) begin
                if (PAD_LED_DATA[b] === 1'bx || PAD_LED_DATA[b] === 1'bz)
                    has_xz = 1'b1;
            end
            if (has_xz || PAD_LED_DATA !== exp_led || PAD_ZERO !== exp_z ||
                PAD_CARRY !== exp_c || PAD_OVERFLOW !== exp_v || PAD_ERROR !== exp_err) begin
                $display("FAIL [%0s]: PAD_LED_DATA=%02h (exp %02h) Z=%b(%b) C=%b(%b) V=%b(%b) ERR=%b(%b)",
                         label, PAD_LED_DATA, exp_led, PAD_ZERO, exp_z,
                         PAD_CARRY, exp_c, PAD_OVERFLOW, exp_v, PAD_ERROR, exp_err);
                err_count = err_count + 1;
            end else begin
                $display("PASS [%0s]: PAD_LED_DATA=0x%02h (%08b) Z=%b C=%b V=%b ERR=%b",
                         label, PAD_LED_DATA, PAD_LED_DATA, PAD_ZERO, PAD_CARRY, PAD_OVERFLOW, PAD_ERROR);
                pass_count = pass_count + 1;
            end
        end
    endtask

    task exec_ldi;
        input [2:0] rd;
        input [7:0] imm;
        begin
            load_field(4'h1);
            load_field({1'b0, rd});
            load_field(imm[7:4]);
            load_field(imm[3:0]);
            #WAIT_SETTLE_NS;
        end
    endtask

    task exec_alu3;
        input [3:0] op;
        input [2:0] sa, sb, rd;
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
        input [2:0] sa, rd;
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
        verify_led(8'h00, 1'b0, 1'b0, 1'b0, 1'b0, "Pattern 0x00 (Reset)");

        @(negedge PAD_CLK);
        PAD_RESET_N = 1'b1;
        repeat (4) @(posedge PAD_CLK);

        // Required LED Patterns via LDI
        exec_ldi(3'd0, 8'h01); verify_led(8'h01, 1'b0, 1'b0, 1'b0, 1'b0, "Pattern 0x01 (LED0 ON)");
        exec_ldi(3'd1, 8'h03); verify_led(8'h03, 1'b0, 1'b0, 1'b0, 1'b0, "Pattern 0x03 (LED0,1 ON)");
        exec_ldi(3'd2, 8'h0F); verify_led(8'h0F, 1'b0, 1'b0, 1'b0, 1'b0, "Pattern 0x0F (LED0..3 ON)");
        exec_ldi(3'd3, 8'h55); verify_led(8'h55, 1'b0, 1'b0, 1'b0, 1'b0, "Pattern 0x55 (LED0,2,4,6 ON)");
        exec_ldi(3'd4, 8'hAA); verify_led(8'hAA, 1'b0, 1'b0, 1'b0, 1'b0, "Pattern 0xAA (LED1,3,5,7 ON)");
        exec_ldi(3'd5, 8'h80); verify_led(8'h80, 1'b0, 1'b0, 1'b0, 1'b0, "Pattern 0x80 (LED7 ON)");
        exec_ldi(3'd6, 8'hFF); verify_led(8'hFF, 1'b0, 1'b0, 1'b0, 1'b0, "Pattern 0xFF (All LEDs ON)");

        // Required ALU Operations
        // XOR R3(0x55) ^ R4(0xAA) = 0xFF -> R7
        exec_alu3(4'h7, 3'd3, 3'd4, 3'd7); verify_led(8'hFF, 1'b0, 1'b0, 1'b0, 1'b0, "ALU XOR 0x55^0xAA=0xFF");
        // AND R3(0x55) & R4(0xAA) = 0x00, Z=1 -> R7
        exec_alu3(4'h5, 3'd3, 3'd4, 3'd7); verify_led(8'h00, 1'b1, 1'b0, 1'b0, 1'b0, "ALU AND 0x55&0xAA=0x00");
        // OR R3(0x55) | R4(0xAA) = 0xFF -> R7
        exec_alu3(4'h6, 3'd3, 3'd4, 3'd7); verify_led(8'hFF, 1'b0, 1'b0, 1'b0, 1'b0, "ALU OR 0x55|0xAA=0xFF");
        // NOT ~R3(0x55) = 0xAA -> R7
        exec_alu2(4'h8, 3'd3, 3'd7);       verify_led(8'hAA, 1'b0, 1'b0, 1'b0, 1'b0, "ALU NOT ~0x55=0xAA");
        // ADD R1(0x03) + R2(0x0F) = 0x12 -> R7
        exec_alu3(4'h3, 3'd1, 3'd2, 3'd7); verify_led(8'h12, 1'b0, 1'b0, 1'b0, 1'b0, "ALU ADD 0x03+0x0F=0x12");
        // SUB R2(0x0F) - R1(0x03) = 0x0C, C=1 -> R7
        exec_alu3(4'h4, 3'd2, 3'd1, 3'd7); verify_led(8'h0C, 1'b0, 1'b1, 1'b0, 1'b0, "ALU SUB 0x0F-0x03=0x0C");
        // INC R6(0xFF) = 0x00, Z=1, C=1 -> R7
        exec_alu2(4'h9, 3'd6, 3'd7);       verify_led(8'h00, 1'b1, 1'b1, 1'b0, 1'b0, "ALU INC 0xFF=0x00");
        // DEC R7(0x00) = 0xFF -> R7
        exec_alu2(4'hA, 3'd7, 3'd7);       verify_led(8'hFF, 1'b0, 1'b0, 1'b0, 1'b0, "ALU DEC 0x00=0xFF");
        // CMP R3(0x55), R3(0x55) -> 0x00, Z=1, C=1
        load_field(4'hD); load_field(4'd3); load_field(4'd3); #WAIT_SETTLE_NS;
        verify_led(8'h00, 1'b1, 1'b1, 1'b0, 1'b0, "ALU CMP R3==R3");
        // CLR R6 -> 0x00, Z=1
        load_field(4'hF); load_field(4'd6); #WAIT_SETTLE_NS;
        verify_led(8'h00, 1'b1, 1'b0, 1'b0, 1'b0, "ALU CLR R6->0x00");

        $display("=================================================================");
        $display("LED OUTPUT VERSION VERIFICATION: PASS=%0d FAIL=%0d", pass_count, err_count);
        $display("=================================================================");
        if (err_count != 0) $finish_and_return(1);
        $finish;
    end
endmodule

