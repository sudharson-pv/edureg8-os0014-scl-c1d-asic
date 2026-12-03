// =============================================================================
// Testbench: tb_alu_exhaustive
// Design: EduReg-8 (SCL C1D 1.2 um CMOS)
// Description: Exhaustive self-checking testbench for alu_8bit.
//              Tests all 65,536 (A,B) combinations for ADD, SUB, AND, OR, XOR, CMP,
//              and all 256 A values for NOT, INC, DEC, SHL, SHR, CLR.
// =============================================================================

`timescale 1ns / 1ps

module tb_alu_exhaustive;

    reg  [3:0] op;
    reg  [7:0] a;
    reg  [7:0] b;
    wire [7:0] result;
    wire       zero;
    wire       carry;
    wire       overflow;

    // Golden model expected outputs
    reg [7:0] exp_res;
    reg       exp_z;
    reg       exp_c;
    reg       exp_v;

    integer i, j, k;
    integer err_count;
    integer test_count;

    alu_8bit u_dut (
        .op       (op),
        .a        (a),
        .b        (b),
        .result   (result),
        .zero     (zero),
        .carry    (carry),
        .overflow (overflow)
    );

    // Golden verification task
    task check_alu;
        input [3:0] t_op;
        input [7:0] t_a;
        input [7:0] t_b;
        reg [8:0] s9;
        reg [8:0] d9;
        reg a7, b7, r7;
        begin
            op = t_op;
            a  = t_a;
            b  = t_b;
            #1; // Wait for combinational settling

            s9 = {1'b0, a} + {1'b0, b};
            d9 = {1'b0, a} - {1'b0, b};
            a7 = a[7];
            b7 = b[7];

            case (t_op)
                4'h1: begin // LDI
                    exp_res = b;
                    exp_c   = 1'b0;
                    exp_v   = 1'b0;
                end
                4'h2: begin // MOV
                    exp_res = a;
                    exp_c   = 1'b0;
                    exp_v   = 1'b0;
                end
                4'h3: begin // ADD
                    exp_res = s9[7:0];
                    exp_c   = s9[8];
                    r7      = exp_res[7];
                    exp_v   = (a7 == b7) && (r7 != a7);
                end
                4'h4: begin // SUB
                    exp_res = d9[7:0];
                    exp_c   = (a >= b);
                    r7      = exp_res[7];
                    exp_v   = (a7 != b7) && (r7 != a7);
                end
                4'h5: begin // AND
                    exp_res = a & b;
                    exp_c   = 1'b0;
                    exp_v   = 1'b0;
                end
                4'h6: begin // OR
                    exp_res = a | b;
                    exp_c   = 1'b0;
                    exp_v   = 1'b0;
                end
                4'h7: begin // XOR
                    exp_res = a ^ b;
                    exp_c   = 1'b0;
                    exp_v   = 1'b0;
                end
                4'h8: begin // NOT
                    exp_res = ~a;
                    exp_c   = 1'b0;
                    exp_v   = 1'b0;
                end
                4'h9: begin // INC
                    exp_res = a + 8'd1;
                    exp_c   = (a == 8'hFF);
                    exp_v   = (a == 8'h7F);
                end
                4'hA: begin // DEC
                    exp_res = a - 8'd1;
                    exp_c   = (a != 8'h00);
                    exp_v   = (a == 8'h80);
                end
                4'hB: begin // SHL
                    exp_res = {a[6:0], 1'b0};
                    exp_c   = a[7];
                    exp_v   = 1'b0;
                end
                4'hC: begin // SHR
                    exp_res = {1'b0, a[7:1]};
                    exp_c   = a[0];
                    exp_v   = 1'b0;
                end
                4'hD: begin // CMP
                    exp_res = d9[7:0];
                    exp_c   = (a >= b);
                    r7      = exp_res[7];
                    exp_v   = (a7 != b7) && (r7 != a7);
                end
                4'hE: begin // READ
                    exp_res = a;
                    exp_c   = 1'b0;
                    exp_v   = 1'b0;
                end
                4'hF: begin // CLR
                    exp_res = 8'h00;
                    exp_c   = 1'b0;
                    exp_v   = 1'b0;
                end
                default: begin
                    exp_res = 8'h00;
                    exp_c   = 1'b0;
                    exp_v   = 1'b0;
                end
            endcase

            exp_z = (exp_res == 8'h00);

            test_count = test_count + 1;
            if (result !== exp_res || zero !== exp_z || carry !== exp_c || overflow !== exp_v) begin
                $display("ERROR at op=%h A=%h B=%h: got res=%h z=%b c=%b v=%b | exp res=%h z=%b c=%b v=%b",
                         t_op, t_a, t_b, result, zero, carry, overflow, exp_res, exp_z, exp_c, exp_v);
                err_count = err_count + 1;
            end
        end
    endtask

    initial begin
        $dumpfile("/labroot/OpenLane/designs/edureg8_c1d/verification/waveforms/tb_alu.vcd");
        $dumpvars(0, tb_alu_exhaustive);

        err_count  = 0;
        test_count = 0;
        $display("=================================================================");
        $display("Starting Exhaustive ALU Verification...");
        $display("=================================================================");

        // 1. Binary operations: ADD (0x3), SUB (0x4), AND (0x5), OR (0x6), XOR (0x7), CMP (0xD)
        // 6 ops * 256 * 256 = 393,216 vectors
        for (k = 3; k <= 7; k = k + 1) begin
            $display("Running exhaustive checks for op 0x%0h...", k);
            for (i = 0; i < 256; i = i + 1) begin
                for (j = 0; j < 256; j = j + 1) begin
                    check_alu(k[3:0], i[7:0], j[7:0]);
                end
            end
        end

        // CMP (0xD)
        $display("Running exhaustive checks for op 0xD (CMP)...");
        for (i = 0; i < 256; i = i + 1) begin
            for (j = 0; j < 256; j = j + 1) begin
                check_alu(4'hD, i[7:0], j[7:0]);
            end
        end

        // 2. Unary operations: NOT (0x8), INC (0x9), DEC (0xA), SHL (0xB), SHR (0xC), READ (0xE), CLR (0xF)
        // 7 ops * 256 = 1,792 vectors
        for (k = 8; k <= 15; k = k + 1) begin
            if (k != 4'hD) begin
                for (i = 0; i < 256; i = i + 1) begin
                    check_alu(k[3:0], i[7:0], 8'h00);
                end
            end
        end

        $display("=================================================================");
        $display("ALU Exhaustive Verification Complete!");
        $display("Total vectors evaluated: %0d", test_count);
        $display("Total errors:            %0d", err_count);
        if (err_count == 0) begin
            $display("STATUS: PASS - 100%% MATHEMATICAL ACCURACY");
        end else begin
            $display("STATUS: FAIL - MISMATCHES DETECTED");
        end
        $display("=================================================================");
        $finish;
    end

endmodule
