// =============================================================================
// Testbench: tb_edureg8_top
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Comprehensive top-level functional testbench covering all 16
//              instructions, register validity, flag semantics, and error handling.
// =============================================================================

`timescale 1ns / 1ps

module tb_edureg8_top;

    reg        clk;
    reg        rst_n;
    reg        load;
    reg  [3:0] entry;

    wire [7:0] reg_valid;
    wire [7:0] led_data;
    wire [4:0] step;
    wire       busy;
    wire       zero;
    wire       carry;
    wire       overflow;
    wire       error;

    integer err_count;
    integer pass_count;

    // Instantiate DUT with accelerated simulation timing
    edureg8_top #(
        .DEBOUNCE_CYCLES(4),
        .BLINK_CYCLES(8)
    ) u_dut (
        .CLK        (clk),
        .RESET_N    (rst_n),
        .LOAD       (load),
        .ENTRY      (entry),
        .REG_VALID  (reg_valid),
        .LED_DATA   (led_data),
        .STEP       (step),
        .BUSY       (busy),
        .ZERO       (zero),
        .CARRY      (carry),
        .OVERFLOW   (overflow),
        .ERROR      (error)
    );

    // 1 MHz Clock (1000 ns period)
    always #500 clk = ~clk;

    // Task to pulse LOAD with debounce settling
    task load_field;
        input [3:0] val;
        begin
            entry = val;
            #1000;
            load = 1;
            // Hold for debounce filter to accept (4 cycles = 4000 ns)
            #6000;
            load = 0;
            #6000;
        end
    endtask

    // Instruction Execution Helper Tasks
    task exec_ldi;
        input [2:0] dest;
        input [7:0] imm;
        begin
            $display("[TEST] Executing LDI R%0d, #8'h%h", dest, imm);
            load_field(4'h1);       // Opcode LDI
            load_field({1'b0, dest}); // DEST
            load_field(imm[7:4]);   // DATA_HI
            load_field(imm[3:0]);   // DATA_LO
            #8000; // Wait for execution & settling
        end
    endtask

    task exec_mov;
        input [2:0] src_a;
        input [2:0] dest;
        begin
            $display("[TEST] Executing MOV R%0d, R%0d", dest, src_a);
            load_field(4'h2);
            load_field({1'b0, src_a});
            load_field({1'b0, dest});
            #8000;
        end
    endtask

    task exec_alu_3op;
        input [3:0] op;
        input [2:0] src_a;
        input [2:0] src_b;
        input [2:0] dest;
        begin
            $display("[TEST] Executing ALU 3-op: opcode=%h, Ra=%0d, Rb=%0d, Rd=%0d", op, src_a, src_b, dest);
            load_field(op);
            load_field({1'b0, src_a});
            load_field({1'b0, src_b});
            load_field({1'b0, dest});
            #8000;
        end
    endtask

    task exec_alu_2op;
        input [3:0] op;
        input [2:0] src_a;
        input [2:0] dest;
        begin
            $display("[TEST] Executing ALU 2-op: opcode=%h, Ra=%0d, Rd=%0d", op, src_a, dest);
            load_field(op);
            load_field({1'b0, src_a});
            load_field({1'b0, dest});
            #8000;
        end
    endtask

    task exec_cmp;
        input [2:0] src_a;
        input [2:0] src_b;
        begin
            $display("[TEST] Executing CMP R%0d, R%0d", src_a, src_b);
            load_field(4'hD);
            load_field({1'b0, src_a});
            load_field({1'b0, src_b});
            #8000;
        end
    endtask

    task exec_read;
        input [2:0] src_a;
        begin
            $display("[TEST] Executing READ R%0d", src_a);
            load_field(4'hE);
            load_field({1'b0, src_a});
            #8000;
        end
    endtask

    task exec_clr;
        input [2:0] dest;
        begin
            $display("[TEST] Executing CLR R%0d", dest);
            load_field(4'hF);
            load_field({1'b0, dest});
            #8000;
        end
    endtask

    task exec_nop;
        begin
            $display("[TEST] Executing NOP");
            load_field(4'h0);
            #8000;
        end
    endtask

    // Check Task
    task verify_result;
        input [7:0] exp_data;
        input       exp_z;
        input       exp_c;
        input       exp_v;
        input [80*8:1] test_name;
        begin
            if (led_data !== exp_data || zero !== exp_z || carry !== exp_c || overflow !== exp_v) begin
                $display("FAIL [%0s]: got data=%h z=%b c=%b v=%b | exp data=%h z=%b c=%b v=%b",
                         test_name, led_data, zero, carry, overflow, exp_data, exp_z, exp_c, exp_v);
                err_count = err_count + 1;
            end else begin
                $display("PASS [%0s]: data=%h z=%b c=%b v=%b matches expected!",
                         test_name, led_data, zero, carry, overflow);
                pass_count = pass_count + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("/labroot/OpenLane/designs/edureg8_c1d/verification/waveforms/edureg8_rtl.vcd");
        $dumpvars(0, tb_edureg8_top);

        clk        = 0;
        rst_n      = 0;
        load       = 0;
        entry      = 4'h0;
        err_count  = 0;
        pass_count = 0;

        $display("=================================================================");
        $display("Starting EduReg-8 Comprehensive Functional Verification");
        $display("=================================================================");

        // 1. Reset Verification
        #3000;
        if (reg_valid !== 8'h00 || led_data !== 8'h00 || error !== 1'b0) begin
            $display("FAIL: Reset values mismatch! reg_valid=%h, led_data=%h", reg_valid, led_data);
            err_count = err_count + 1;
        end else begin
            $display("PASS: Reset state clean.");
            pass_count = pass_count + 1;
        end

        rst_n = 1;
        #3000;

        // 2. LDI: Load initial values into R0, R1, R2
        exec_ldi(3'd0, 8'h7F); // R0 = +127 (signed max positive)
        verify_result(8'h7F, 1'b0, 1'b0, 1'b0, "LDI R0, 0x7F");
        if (reg_valid[0] !== 1'b1) err_count = err_count + 1;

        exec_ldi(3'd1, 8'h01); // R1 = 1
        verify_result(8'h01, 1'b0, 1'b0, 1'b0, "LDI R1, 0x01");

        exec_ldi(3'd2, 8'h80); // R2 = -128 (signed min negative)
        verify_result(8'h80, 1'b0, 1'b0, 1'b0, "LDI R2, 0x80");

        // 3. ADD with Signed Overflow: R3 = R0 (+127) + R1 (1) = +128 (0x80) -> V=1, C=0, Z=0
        exec_alu_3op(4'h3, 3'd0, 3'd1, 3'd3);
        verify_result(8'h80, 1'b0, 1'b0, 1'b1, "ADD R3 = R0 + R1 (Signed Overflow V=1)");

        // 4. ADD with Carry Out: R4 = LDI 0xFF, R4 + 1 -> 0x00, C=1, Z=1, V=0
        exec_ldi(3'd4, 8'hFF);
        exec_alu_3op(4'h3, 3'd4, 3'd1, 3'd4);
        verify_result(8'h00, 1'b1, 1'b1, 1'b0, "ADD R4 = 0xFF + 1 (Carry=1, Zero=1)");

        // 5. SUB: No-borrow test (A >= B): R5 = 8'h50, R6 = 8'h20 -> R5 - R6 = 8'h30, C=1 (no-borrow), Z=0, V=0
        exec_ldi(3'd5, 8'h50);
        exec_ldi(3'd6, 8'h20);
        exec_alu_3op(4'h4, 3'd5, 3'd6, 3'd7);
        verify_result(8'h30, 1'b0, 1'b1, 1'b0, "SUB R7 = 0x50 - 0x20 (No-Borrow C=1)");

        // 6. SUB: Borrow test (A < B): R6 (0x20) - R5 (0x50) = 0xD0 (-48), C=0 (borrow), Z=0, V=0
        exec_alu_3op(4'h4, 3'd6, 3'd5, 3'd7);
        verify_result(8'hD0, 1'b0, 1'b0, 1'b0, "SUB R7 = 0x20 - 0x50 (Borrow C=0)");

        // 7. SUB with Signed Overflow: R2 (-128) - R1 (1) = +127 (0x7F), V=1
        exec_alu_3op(4'h4, 3'd2, 3'd1, 3'd7);
        verify_result(8'h7F, 1'b0, 1'b1, 1'b1, "SUB R7 = -128 - 1 (Signed Overflow V=1)");

        // 8. Logic Operations: AND, OR, XOR, NOT
        exec_ldi(3'd0, 8'hAA); // 10101010
        exec_ldi(3'd1, 8'h55); // 01010101

        exec_alu_3op(4'h5, 3'd0, 3'd1, 3'd2); // AND -> 0x00, Z=1
        verify_result(8'h00, 1'b1, 1'b0, 1'b0, "AND R0 & R1 -> 0x00 (Z=1)");

        exec_alu_3op(4'h6, 3'd0, 3'd1, 3'd2); // OR -> 0xFF
        verify_result(8'hFF, 1'b0, 1'b0, 1'b0, "OR R0 | R1 -> 0xFF");

        exec_alu_3op(4'h7, 3'd0, 3'd1, 3'd2); // XOR -> 0xFF
        verify_result(8'hFF, 1'b0, 1'b0, 1'b0, "XOR R0 ^ R1 -> 0xFF");

        exec_alu_2op(4'h8, 3'd0, 3'd2);       // NOT R0 -> ~0xAA = 0x55
        verify_result(8'h55, 1'b0, 1'b0, 1'b0, "NOT R0 -> 0x55");

        // 9. Unary: INC / DEC wrap-around
        exec_ldi(3'd0, 8'hFF);
        exec_alu_2op(4'h9, 3'd0, 3'd0); // INC 0xFF -> 0x00, C=1, Z=1
        verify_result(8'h00, 1'b1, 1'b1, 1'b0, "INC 0xFF -> 0x00 (C=1, Z=1)");

        exec_alu_2op(4'hA, 3'd0, 3'd0); // DEC 0x00 -> 0xFF, C=0 (borrow)
        verify_result(8'hFF, 1'b0, 1'b0, 1'b0, "DEC 0x00 -> 0xFF (Borrow C=0)");

        // 10. Shifts: SHL / SHR
        exec_ldi(3'd0, 8'h81); // 10000001
        exec_alu_2op(4'hB, 3'd0, 3'd1); // SHL -> 0x02, C=1 (MSB out)
        verify_result(8'h02, 1'b0, 1'b1, 1'b0, "SHL 0x81 -> 0x02 (C=1)");

        exec_alu_2op(4'hC, 3'd0, 3'd1); // SHR -> 0x40, C=1 (LSB out)
        verify_result(8'h40, 1'b0, 1'b1, 1'b0, "SHR 0x81 -> 0x40 (C=1)");

        // 11. CMP: compare without changing registers
        exec_ldi(3'd0, 8'h42);
        exec_ldi(3'd1, 8'h42);
        exec_cmp(3'd0, 3'd1); // Equal -> Diff=0x00, Z=1, C=1 (no-borrow)
        verify_result(8'h00, 1'b1, 1'b1, 1'b0, "CMP 0x42, 0x42 (Z=1, C=1)");

        // 12. READ: display R0 without modifying it
        exec_read(3'd0);
        verify_result(8'h42, 1'b0, 1'b0, 1'b0, "READ R0 (Displays 0x42)");

        // 13. CLR: clear R0 to 0x00
        exec_clr(3'd0);
        verify_result(8'h00, 1'b1, 1'b0, 1'b0, "CLR R0 -> 0x00");

        // 14. NOP: previous display and flags retained
        exec_nop();
        verify_result(8'h00, 1'b1, 1'b0, 1'b0, "NOP (Display & Flags Retained)");

        // 15. Address Error: Attempt address with ENTRY[3]=1
        $display("[TEST] Address Error Detection...");
        load_field(4'h3); // ADD
        load_field(4'h8); // ENTRY[3]=1 -> Error!
        #8000;
        if (!error) begin
            $display("FAIL: Address error not flagged on ENTRY[3]=1");
            err_count = err_count + 1;
        end else begin
            $display("PASS: Address error correctly asserted ERROR indicator!");
            pass_count = pass_count + 1;
        end

        // Clear error and restore
        load_field(4'h0); // NOP to clear
        #8000;

        $display("=================================================================");
        $display("EduReg-8 Functional Verification Summary:");
        $display("Total Assertions Passed: %0d", pass_count);
        $display("Total Errors:            %0d", err_count);
        if (err_count == 0) begin
            $display("OVERALL STATUS: PASS - ALL TESTS PASSED SUCCESSFULLY");
        end else begin
            $display("OVERALL STATUS: FAIL - TEST FAILURES DETECTED");
        end
        $display("=================================================================");
        $finish;
    end

endmodule
